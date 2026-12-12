---
name: Para-Lindelöf spaces are meta-Lindelöf
kind: implication
hypotheses: [para-lindelof]
conclusion: meta-lindelof
status: lean
lean: TopologyByExample.meta_of_para
---
## Statement

Para-Lindelöf spaces are meta-Lindelöf.

## Proof

For each point $x$, take a neighbourhood meeting at most countably many members of the refinement. Every member containing $x$ meets this neighbourhood. $\blacksquare$
