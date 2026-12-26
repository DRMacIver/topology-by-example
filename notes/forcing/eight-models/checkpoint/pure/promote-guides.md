# Guide successors handoff

Use the following modules from Wip.Guided. The three entries marked import-only describe how to replace local imports against an older compiled copy of CapturePure.TreeValue. Do not move the import-only source modules to the library. No theorem bodies require editing on promotion.

| Source module | Target module or import |
|---|---|
| Forward.Tags | CapturePure.Tags |
| Forward.GuideTag | CapturePure.GuideTag |
| Forward.GuideAnswers | CapturePure.GuideAnswers |
| Forward.TreeValue | CapturePure.TreeValue |
| Forward.OneStep | CapturePure.OneStep |
| Forward.BranchAnswers | CaptureBranch.Answers |
| Wide.Tags | CapturePure.Tags (import-only) |
| Wide.GuideTag | CapturePure.GuideTag (import-only) |
| Wide.LinkTags | CapturePure.TreeValue (import-only) |
| Wide.Detection | CaptureProjection.Detection |
| Wide.DetectCone | CaptureProjection.DetectCone |
| Wide.GuideDetection | CaptureProjection.GuideDetection |
| Wide.ProjectionSteps | CaptureProjection.Successors |
| Wide.Projects | CaptureLocate.GuideProjects |
| Wide.ProjectTrees | CaptureLocate.ProjectTrees |
| Wide.ProjectCone | CaptureLocate.ProjectCone |
| Wide.LocateSuccessors | CaptureLocate.Successors |
| Wide.Present | CaptureStep.Present |
| Wide.Successor | CaptureStep.Successor |
| Wide.GuideLink | CaptureWide.GuideLink |

Forward.Tags moves push_matches and Iter.push_matching out of TreeValue to prove DenseMap.value_iff for arbitrary guide-indexed covers. LastMap.guideTags is the comparison-table constructor. Forward.TreeValue and Forward.BranchAnswers instantiate it at the fan and marked tree. Forward.GuideTag instantiates it for arbitrary covers. Forward.OneStep and Forward.BranchAnswers invoke CaptureFan.System.decisions and CaptureBranch.Data.decisions followed by Answers.of_guides. All imports are upstream of the old CapturePure.OneStep except for the branch specialisation. Forward.BranchAnswers now supplies the branch-specific guideTags, so no LinkTags source file is needed in canonical.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
