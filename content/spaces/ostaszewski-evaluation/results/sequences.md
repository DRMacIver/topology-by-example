---
name: Sequences over the original space
order: 3
status: lean
lean: TopologyByExample.OstaszewskiEvaluation.seq
---
## Statement

Let $A$ be a subset of the [split space](../index.md) $B$. Each point
$b\in\overline A$ with $\pi(b)\in O$ is the limit of a sequence in $A$.

## Proof

Put $x=\pi(b)$. Whenever $x\ne z_\alpha$ the $\alpha$th coordinate
is constant on the inverse image of some neighbourhood of $x$,
since $h_\alpha$ is locally constant there and we may exclude
$z_\alpha$. Thus to obtain convergence to $b$ we need only check
convergence of the projections to $x$ and, if $x=z_\alpha$ for some
$\alpha$, convergence of that single coordinate.

If $x$ is none of the $z_\alpha$, use first countability at $x$ to
choose a sequence in $A$ whose projections tend to $x$. Now suppose
$x=z_\alpha$ and write $v$ for the $\alpha$th coordinate of $b$.
Divide $A$ according to whether this coordinate equals $v$. If $b$
is in the closure of the part with value $v$, apply the same argument
to that part.

Otherwise $b$ is in the closure of the other part. Since
[$V$ is Fréchet–Urysohn](../../opc-rationals/frechet-urysohn.md),
we can choose a sequence in that part whose $\alpha$th coordinates
converge to $v$. Its projections converge to $x$. Indeed, outside any
neighbourhood of $x$, $h_\alpha$ takes only finitely many values.
Our sequence of coordinates avoids $v$ and eventually avoids each
of those other values by the $T_1$ property. $\blacksquare$
