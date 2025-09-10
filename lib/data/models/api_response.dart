class ApiResponse<T> {
  final T? data;
  final String? error;
  final bool isLoading;
  final bool hasData;

  ApiResponse({
    this.data,
    this.error,
    this.isLoading = false,
    this.hasData = false,
  });

  ApiResponse.loading() : this(isLoading: true);

  ApiResponse.success(T data) : this(data: data, hasData: true);

  ApiResponse.error(String error) : this(error: error, hasData: false);

  bool get isSuccess => error == null && hasData && !isLoading;
  bool get isError => error != null;
  bool get isEmpty => !hasData && !isLoading && error == null;
}
