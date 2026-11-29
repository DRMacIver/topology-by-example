---
value: false
status: lean
lean: TopologyByExample.ArensFort.not_sequentialSpace
---
## Proof

We show that $A = X \setminus \{p\}$ is sequentially closed but not closed.

*$A$ is sequentially closed.* Let a sequence of points of $A$ converge to $y$.
Since [no sequence of points of $A$ converges to $p$](results/no-sequence-converges-to-p.md),
$y \ne p$, so $y \in A$.

*$A$ is not closed.* Its complement $\{p\}$ is not open, since it contains $p$
while $C_m \setminus \{p\} = C_m$ is infinite for every $m \ge 1$. $\blacksquare$

Since [Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md),
the space is not Fréchet–Urysohn, and since
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md),
it is not first countable.
