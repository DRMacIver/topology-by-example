# Mixed-order assembly and uniform localization handoff

Source modules are under Wip.Guided.Wide. Prior group promotion details are in promote-guides.md.

| Source module | Target module |
|---|---|
| GoodOrder | CaptureWide.GoodOrder |
| GoodFan | CaptureWide.GoodFan |
| GoodTree | CaptureWide.GoodTree |
| GoodCone | CaptureWide.GoodCone |
| Guides | CaptureWide.Guides |
| UniformGround | CaptureGlobal.UniformGround |
| ScalarGlobal | CaptureWords.ScalarGlobal |
| Ground | CaptureWide.GroundLists (replace existing) |

If not already switched at promotion, replace imports of Wip.SmallModel.FanDetection by CaptureProjection.FanDetection, Wide.Induction by CaptureWide.Localizing, and Wide.{Detection,Projects,DetectCone,ProjectCone,ProjectTrees,GuideLink} by CaptureProjection.Detection, CaptureLocate.GuideProjects, CaptureProjection.DetectCone, CaptureLocate.ProjectCone, CaptureLocate.ProjectTrees and CaptureWide.GuideLink respectively. The new Good* and Guides modules depend only on the preceding promoted guides group and FanDetection. They have no dependency on UniformGround, ScalarGlobal or Ground.

The wide-row step is `CaptureWide.Localizing.guides h p B ho`. `ho G hg` may take any iterand in that prefix extension with `GoodOrder`, using the exact guide family evaluated there. `GoodOrder.fan` assumes a numbering in the extension and the whole set of natural numbers among the indices. `GoodOrder.tree` uses the tree data record and the extra trace chain condition. `GoodOrder.cone` requires just a panel and the previous full trace properties on a set of reals.

`CaptureWords.Global.of_ground` makes a simultaneous slalom for one family of names uniform across all generics. `CaptureWide.Localizing.global` gives this estimate for every wide iteration satisfying the induction hypotheses. `CaptureWide.Localizing.uniform_ground_list` gives the same estimate with the slalom in the ground before preparation for each old alphabet and budget. `CaptureWords.global_empty_iff` identifies ordinary localization with the entirely uniform scalar version. `CaptureWords.WideSteps.global` uses the latter at an arbitrary interval with a localizing initial segment.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
