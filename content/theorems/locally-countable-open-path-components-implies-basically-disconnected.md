---
name: Locally countable spaces with open path components are basically disconnected
kind: implication
hypotheses: [locally-countable, open-path-components]
conclusion: basically-disconnected
status: lean
lean: TopologyByExample.LocallyCountableSpace.basicallyDisconnected_of_openPaths
---
## Statement

Every locally countable space with open path components is basically disconnected.

## Proof

The image of a path is compact, so finitely many countable open sets cover it.
A continuous real-valued function maps the path image to a countable connected
subset of the real line, hence to a singleton. The function is therefore
constant on each path component. Since these components are open, the zero
set and the cozero set are both open. In particular the cozero set is its
own closure. $\blacksquare$
