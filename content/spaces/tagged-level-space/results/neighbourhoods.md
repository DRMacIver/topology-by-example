---
name: 'Neighbourhoods of the origin'
order: 2
status: lean
lean: TopologyByExample.TaggedLevels.Space.open_iff
---
## Statement

A set $V\subseteq\mathbb N$ containing $0$ is open if and only if
$\mathbb N\setminus V$ is covered by finitely many traces $C_f$ and
a finite set of additional points.

## Proof

*Sufficiency.* Every set $A$ meeting each $C_f$ in a finite set
also meets the given finite union in a finite set. Thus $A\setminus V$
is finite, as required by the definition of the topology.

*Necessity.* Suppose $V$ is open. In the
[tagged level compactum](../../tagged-level-compactum/index.md),
$\infty$ cannot belong to the closure of $\mathbb N\setminus V$.
Otherwise, by the [Fréchet–Urysohn property](../../tagged-level-compactum/strongly-frechet-urysohn.md)
a sequence of integers outside $V$ converges to $\infty$. Its range
is infinite since finite sets are [closed](../../tagged-level-compactum/t2.md).
That range [meets each trace finitely](../../tagged-level-compactum/results/convergence.md),
contradicting openness of $V$ at $0$.

Thus $\mathbb N\setminus V$ lies in a compact subset of the punctured
space. The [finite cover argument](../../tagged-level-compactum/results/convergence.md)
covers it by finitely many traces and finitely many additional integers.
$\blacksquare$
