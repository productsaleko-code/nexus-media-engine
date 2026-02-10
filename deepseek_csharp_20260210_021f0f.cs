[FunctionName("MauuInference")]
public static async Task<IActionResult> Run(
    [HttpTrigger(AuthorizationLevel.Function, "post")] HttpRequest req,
    ILogger log)
{
    var inference = await _inferenceService.AnalyzeVideoAsync(videoId);
    return new OkObjectResult(inference);
}