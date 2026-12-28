---
name: The Rothberger game on nodec Lindelöf Σ-spaces
kind: implication
hypotheses: [nodec, lindelof-sigma]
conclusion: strategically-rothberger
status: lean
lean: TopologyByExample.NodecSpace.strategic
---
## Statement

Every [nodec](../properties/nodec.md)
[Lindelöf Σ-space](../properties/lindelof-sigma.md) is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

Choose a hyperconnected open neighbourhood $P_x$ at each point
$x$ admitting one. Put $P_x=\varnothing$ at the
[countably many remaining points](nodec-lindelof-sigma-hyperconnected.md).

For any open neighbourhood $V$ of $x$, if $P_x$ is nonempty
then $V\cap P_x$ is dense in $P_x$. Thus $P_x\setminus V$
lies in the boundary of $V$. This boundary is nowhere dense,
hence closed and [discrete](nodec-iff-nowhere-dense-discrete.md)
and therefore countable by
[Lindelöfness](lindelof-sigma-implies-lindelof.md).
The [strategy using these open sets](lindelof-sigma-strategic-rothberger-pieces.md)
now applies. $\blacksquare$
