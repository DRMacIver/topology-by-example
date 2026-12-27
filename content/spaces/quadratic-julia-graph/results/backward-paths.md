---
name: 'Following a backward orbit to the interval'
status: lean
lean: TopologyByExample.exists_juliaSection_pathComponent
order: 11
---
## Statement

Suppose $A\subseteq M$ is path connected and contains $-2$.
Let $R\subseteq\mathbb C^2$ contain every $\{c\}\times J_c$ for $c\in A$.
There is a continuous choice $s(c)\in J_c$ of fixed point on $A$
such that all $(c,z)$ with $c\in A$ and $f_c^n(z)=s(c)$ for some
$n\ge0$ belong to the path component of $(-2,0)$ in $R$.

## Proof

Restrict the [right fixed point](../../mandelbrot-set/results/right-fixed-point.md)
to $A$. Take a path $p$ from $c$ to $-2$ in $A$ and
[lift](../../../theorems/quadratic-path-lifting.md) the path $s\circ p$
through the moving $n$th iterate, starting at $z$.
Every lift value lies in $J_{p(t)}$ by complete invariance.
Following the graph of this lift takes $(c,z)$ into the
[interval fibre](../../../families/quadratic-julia-sets/results/interval.md).
A segment there completes the path. $\blacksquare$
