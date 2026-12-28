---
name: Density of the original space in the Katětov extension
kind: general
concerns: {operators: [katetov-extension]}
status: lean
lean: TopologyByExample.KatetovExtension.dense
---
## Statement

The original copy of $X$ is dense in its
[Katětov extension](../operators/katetov-extension.md).

## Proof

An open set containing an added point meets $X$ in a member
of the corresponding ultrafilter. This member is nonempty.
$\blacksquare$
