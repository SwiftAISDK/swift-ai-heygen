import SwiftAIProvider

/// Endpoint metadata from the published npm model catalog. No credentials are required.
public func heygenModelCapabilities(_ modelID: String) -> AIModelCapabilityDescription? {
    publishedModelCatalog.description(for: modelID)
}

// Source: @ai-sdk/heygen@3.0.32 published model capability lookup.
private let publishedModelCatalog = try! AIModelCapabilityCatalog(
    provider: "heygen",
    groupsJSON: #"""
    [
      {
        "endpoints": {
          "decision": {
            "capabilities": {
              "inputs": {
                "image": true
              },
              "maxChoiceOptions": 255,
              "maxImages": 4,
              "maxOutputTokens": false,
              "maxQuestions": 400,
              "maxScoreLevels": 10,
              "maxVideos": 1,
              "questionTypes": {
                "boolean": true,
                "box": false,
                "choice": true,
                "score": true
              },
              "reasoning": false,
              "supportedQuestionTypes": [
                "choice",
                "score",
                "boolean"
              ]
            },
            "operation": "decision"
          }
        },
        "modelIDs": [
          "heygen-decision-1",
          "heygen-decision-1-turbo"
        ]
      },
      {
        "endpoints": {
          "video": {
            "capabilities": {
              "aspectRatio": {
                "condition": "Supported outside reference-to-video mode."
              },
              "duration": true,
              "fps": {
                "condition": "Fixed at 24 fps."
              },
              "generateAudio": {
                "condition": "Audio is always generated; disabling it is unsupported."
              },
              "inputs": {
                "firstFrame": true,
                "image": true,
                "lastFrame": false,
                "referenceImage": true,
                "referenceVideo": true,
                "text": true
              },
              "maxVideosPerCall": 1,
              "resolution": {
                "condition": "Supported outside reference-to-video mode."
              },
              "seed": true
            },
            "operation": "video",
            "providerOptions": {
              "image": {
                "description": "First frame, including an existing HeyGen asset. Cannot be combined with a standard image.",
                "support": "unknown"
              },
              "mode": {
                "description": "Inferred from the supplied image and references when omitted.",
                "support": "unknown"
              },
              "promptEnhancement": {
                "description": "Defaults to quality. Use disabled to preserve the original prompt.",
                "support": "unknown"
              },
              "referenceAudio": {
                "description": "referenceAudio",
                "support": "unknown"
              },
              "referenceImages": {
                "description": "Additional references, appended after standard inputReferences of the same kind.",
                "support": "unknown"
              },
              "referenceVideos": {
                "description": "referenceVideos",
                "support": "unknown"
              },
              "resolution": {
                "description": "Output size class. Takes precedence over the standard resolution option.",
                "support": "unknown"
              }
            }
          }
        },
        "modelIDs": [
          "heygen-video-1"
        ]
      }
    ]
    """#
)
