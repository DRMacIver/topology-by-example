---
name: 'Enlarging the hit ideal while preserving the other two choice ideals'
kind: general
status: lean
lean: TopologyByExample.Alpha.RowGraphs.Presents.enlarge
---
## Statement

Suppose $F\subseteq\mathbb N^{\mathbb N}$
[presents $(B,H,T)$ by choices avoiding partial functions](alpha-row-choices.md).
Let $J$ be an [ideal](transversal-single-ideal.md) on $\mathbb N$
containing $T$. Then some $F'$ presents $(B,H,J)$.

## Proof

*Finitely many extra positions per row.* In row $n$ add one
position for each subset of $\{i\mid i<n\}$, including the
empty set. For $Q\in J$ let $P_Q$ select the position labelled
$Q\restriction n$ in each row $n\in Q$, where the restriction
keeps the elements below $n$. On the added positions forbid
all partial functions whose graphs meet every $P_Q$ finitely.
Thus $P_Q$ itself gives avoiding choices on $Q$.

Conversely, suppose avoiding choices include an added position
on each row of $E\notin J$. Pick one such position with label
$c_n$ on each of those rows and put $c_n=\varnothing$ elsewhere.
Apply [avoidance of initial segments](alpha-row-branches.md)
with $\mathcal G=\varnothing$. Its orthogonal is the full power
set and its double orthogonal consists of the finite sets, so the
hypotheses hold. We obtain an infinite $Z\subseteq E$ on which
the chosen positions meet each $P_Q$ only finitely. Their graph
on $Z$ is itself forbidden, contradicting avoidance.

*Combining the positions.* Number each enlarged row by $\mathbb N$
and use both the original and the extra forbidden partial functions
in their respective positions. A sequence avoids the combined
family exactly when each of its two parts avoids its own family.
Adding finitely many positions per row preserves the cofinite
and infinite requirements on the original positions. The labels
with a hit form the union of a member of $T$ and a member of $J$,
hence belong to $J$. Each $Q\in J$ is attained using $P_Q$ alone.
$\blacksquare$
