---
name: A paracompact σ-relatively compact space is σ-compact
kind: implication
hypotheses: [paracompact, sigma-relatively-compact]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.sigmaCompact_of_paracompact_sigmaRelative
---
## Statement

Every [paracompact](../properties/paracompact.md)
[σ-relatively compact](../properties/sigma-relatively-compact.md) space is
[σ-compact](../properties/sigma-compact.md).

## Proof

Suppose that every open cover of $X$ has a finite subfamily covering $A$.
We show that $\overline A$ is compact. Given a cover of $\overline A$ by
open sets of $X$, add $X\setminus\overline A$ and take a locally finite
open refinement covering $X$. Cover $X$ by open neighbourhoods each
meeting only finitely many members of the refinement. Finitely many of
these neighbourhoods cover $A$, so only finitely many members of the
refinement meet $A$. Every member meeting $\overline A$ meets $A$ by
openness. The corresponding members of the original cover therefore
give a finite subcover of $\overline A$.

Taking closures in a countable cover by such sets $A$ gives the result. $\blacksquare$
