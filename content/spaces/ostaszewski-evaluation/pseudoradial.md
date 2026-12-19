---
value: true
status: lean
lean: TopologyByExample.OstaszewskiEvaluation.pseudo
lean_proof: TopologyByExample.OstaszewskiEvaluation.pseudo required_pos_diamond
---
The [compact Hausdorff space $K$](../ostaszewski-compactification/index.md)
is sequentially compact and has weight at most the continuum. Since
[diamond implies CH](../../theorems/diamond-implies-ch.md), $K$ is
[pseudoradial](../../theorems/ch-small-weight-sequentially-compact-pseudoradial.md).

Let $A$ be radially closed in $B$. Every point of $\overline A$
over $O$ lies in $A$ by the [sequence criterion](results/sequences.md).
The projection of $\overline A$ is [compact](compact.md), hence
closed in $K$, so every point of $\overline{\pi(A)}$ in $O$
belongs to $\pi(A)$.

If $\pi(A)$ were not closed, some transfinite sequence in $\pi(A)$
would therefore converge to $\infty\notin\pi(A)$. Lift its terms
arbitrarily into $A$. Every coordinate is prescribed and constant
near $\infty$, so the lifted sequence converges to the unique point
over $\infty$. This contradicts radial closedness. Thus $\pi(A)$
is closed. If $\overline A$ contains the point over $\infty$,
then $\infty\in\pi(A)$, so that point too belongs to $A$.

It follows that $B$ is pseudoradial. This property passes to the
[double](../../theorems/double-pseudoradial.md). $\blacksquare$
