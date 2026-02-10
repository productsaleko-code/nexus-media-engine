import json
import boto3
import torch

def lambda_handler(event, context):
    # Load PyTorch model
    model = torch.load('scene_analysis.pth')
    
    # Analyze video frames
    analysis = analyze_video(event['videoId'], model)
    
    return {
        'statusCode': 200,
        'body': json.dumps(analysis)
    }