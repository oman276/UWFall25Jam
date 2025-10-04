# smooth_node_shake.gd
# Attach this script to any Control node (like a TextureRect) to make it shake.
# It creates a constant, smooth, and subtle random shake effect.

extends TextureRect

# The maximum distance the node will move from its original position.
@export var shake_strength: float = 2.0

# How quickly the shake changes. Higher values are faster.
@export var shake_speed: float = 1.0

# Stores the initial position of the node.
var _initial_position: Vector2

# The FastNoiseLite resource generates smooth, pseudo-random noise.
var _noise := FastNoiseLite.new()
# An offset for the y-axis noise to get a different random stream.
var _noise_y_offset: float = 0.0
# A counter that progresses through the noise function over time.
var _time: float = 0.0


func _ready() -> void:
	# Store the starting position so we can shake around it.
	_initial_position = self.position

	# --- Configure the Noise Generator ---
	# We randomize the seed to ensure the shake pattern is different each time
	# the game starts.
	_noise.seed = randi()

	# Set the noise type. Simplex provides a good balance of performance and
	# natural-looking results.
	_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX

	# The frequency determines how quickly the noise value changes.
	# A lower frequency results in a smoother, slower shake.
	_noise.frequency = 0.5

	# Set a random offset for the Y-axis noise calculation.
	# This ensures that the horizontal and vertical shakes are not synchronized,
	# creating a more natural, non-linear movement.
	_noise_y_offset = randf_range(100.0, 1000.0)


func _process(delta: float) -> void:
	# Increment the time counter based on delta and the desired speed.
	_time += delta * shake_speed

	# --- Calculate the Shake Offset ---
	# Get a noise value between -1.0 and 1.0 for the X and Y axes.
	# We use the time counter to sample a point from the noise function.
	var noise_x = _noise.get_noise_1d(_time)
	var noise_y = _noise.get_noise_1d(_time + _noise_y_offset)

	# Apply the shake strength to the noise values to control the magnitude.
	var offset_x = noise_x * shake_strength
	var offset_y = noise_y * shake_strength

	# Apply the calculated offset to the node's initial position.
	# This makes the node shake around its starting point.
	self.position = _initial_position + Vector2(offset_x, offset_y)

