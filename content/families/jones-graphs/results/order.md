---
name: 'Monotonicity of self-homeomorphisms'
order: 15
status: lean
lean: TopologyByExample.JonesGraph.Example.orientation
---
## Statement

Each self-homeomorphism of $X$ either preserves or reverses the
horizontal order.

## Proof

Let $u$ be the first coordinate of the homeomorphism, a continuous
injection into $\mathbb R$. Write $a<b$ for the horizontal order.
Suppose $x<y$ with $u(x)>u(y)$. Every point to the right of $x$
has value less than $u(x)$ since the [connected right ray](intervals.md)
contains $y$ and omits $x$. Similarly every point to the left of $y$
has value greater than $u(y)$.

For arbitrary $a<b$ choose $c$ to the left of $x$ and $a$.
The left ray at $y$ gives $u(c)>u(y)$. Apply the right ray argument
to $c<y$ to get $u(c)>u(b)$, then the left ray argument to $c<b$
to get $u(a)>u(b)$. Thus a single inversion forces reversal everywhere.
If there is no inversion, injectivity gives preservation of order. $\blacksquare$
