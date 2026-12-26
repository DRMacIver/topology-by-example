# Research logs for the capture models

These are the working notes from the search for Lean proofs of 2 Q S and 6 Q S,
the last two of the [eight capture models](../README.md). Both are now
[proved](../lean.md), and the proofs do not depend on anything here. The logs
include proposed arguments which were not used, superseded approaches, and
references to local files and to Lean modules which have since been removed or
renamed.

The [stage argument](signed-stage.md), [fan argument](signed-fan.md) and
[cone argument](cone.md) are early plans for the model for 6 Q S. The other
logs are grouped by subject.

* [Fibre calculations](fibres/status.md) accompany
  [`Signs/Letters`](../../../../lean/TopologyByExample/Forcing/Capture/Signs/Letters/).
  Start with [the successor estimate](fibres/successor.md).
* [Projection and transfer](pure/status.md) accompany
  [`Signs/Guided`](../../../../lean/TopologyByExample/Forcing/Capture/Signs/Guided/).
  See [the transfer argument](pure/transfer.md).
* [Elementary models and support](smallmodel/status.md) accompany
  [`Signs/Models`](../../../../lean/TopologyByExample/Forcing/Capture/Signs/Models/). See [projected tests](smallmodel/projected.md) and
  [Borel variables](smallmodel/borel-variables.md).
* [Random forcing](random/README.md) records the measure representation
  argument for the earlier model with a Souslin tree.

This note was written by Codex (OpenAI's AI model) and rewritten by Claude (Anthropic's AI
model), both working under the direction of David R. MacIver.
