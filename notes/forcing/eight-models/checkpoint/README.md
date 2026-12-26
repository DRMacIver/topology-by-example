# Forcing checkpoint for PR 1776

## Verified results

The mixed iteration for 2 Q S is in
[QSetNoTree](../../../../lean/TopologyByExample/Forcing/Capture/Models/QSetNoTree.lean).
The target build with warnings as errors completed, and the compiled claim
checker accepted both `realised_capture_qset_noTree` and
`Pattern.uniform_capture_qset_noTree` with the specified profile.
Coverage reports 100 of 101 assignments proved. The remaining assignment
is 6 Q S. No result for that assignment is claimed here.

Start with [the Boolean forcing interface](../../../../lean/TopologyByExample/Forcing/Boolean.lean).
The product calculus lives in `Boolean/Product`. Use `Q.after hg` for
the ground order over the first extension, `Product.joint_iff` for mutual
genericity and `Product.commute` to identify the two orders of extension.
`Boolean/Minimality` gives definability of evaluation and minimality without
an import of the Souslin example. The product refactor at b0533c9c3 had
targeted Lean checks after the model check above. A full build ran out
of disk space. Rebuild and lint before treating the branch as validated.

## Continuing 6 Q S

The [stage argument](signed-stage.md), [fan argument](signed-fan.md)
and [cone argument](cone.md) explain the division into local orders.
Compare `CaptureWide.FanLabels` and `CaptureWide.ConeColumns`. For the
tree case, use a common high level deciding the input names, then prove
that passing to a higher level preserves the labels. The next integration
step is a uniform choice of the three kinds of label tables at each
successor. The final construction needs the signed preservation argument
at arbitrary cuts before applying `ColumnSetup.history`.

Three groups of unfinished Lean sources are parked under
`lean/TopologyByExample/Wip`. Their imports now refer to the main library
where earlier drafts have been integrated. Recheck these edits before
promotion. The notebooks below are historical research logs. They include
proposed arguments, superseded approaches and references to local logs.
The latest entries in each status file describe the handoff.

* [Fibre calculations](fibres/status.md) accompany `CaptureLetters`.
  Start with [the successor estimate](fibres/successor.md).
* [Projection and transfer](pure/status.md) accompany `Guided`.
  See [the transfer argument](pure/transfer.md).
* [Elementary models and support](smallmodel/status.md) accompany
  `SmallModel`. See [projected tests](smallmodel/projected.md) and
  [Borel variables](smallmodel/borel-variables.md).
* [Random forcing](random/README.md) records the measure representation
  argument for the earlier model with a Souslin tree.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
