---
name: Hajnal’s free set theorem
kind: general
concerns: {properties: [locally-countable, countable-spread]}
status: lean
lean: TopologyByExample.Independence.free_set
---
## Statement

Let $\kappa$ be infinite and $|X|>\kappa$. If each $x\in X$ is assigned
a set $F(x)\subseteq X$ of size less than $\kappa$, there is a set
$D\subseteq X$ of size $|X|$ such that $y\notin F(x)$ for all distinct
$x,y\in D$.

## Proof

Take a maximal partial colouring using $\kappa$ colours so each colour
class is free. Its domain has full cardinality. Otherwise a point
outside the domain and outside every forbidden set of a coloured point
could be given a colour absent from its own forbidden set.

Suppose no free set has full cardinality. The cardinalities of the
colour classes $C_i$ are then unbounded in $|X|$. Indeed, a bound
$\kappa\leq\mu<|X|$ would bound the size of their union by
$\kappa\cdot\mu=\mu$. In particular some class has size at least
$\kappa^+$, so $\kappa^+<|X|$.

List the distinct cardinals $\max\{\kappa^+,|C_i|\}$ in increasing
order. There are at most $\kappa$ of them. By the
[regular row argument](regular-rows-free-sets.md), a single free set
has size at least every listed cardinal. This contradicts unboundedness. $\blacksquare$
