---
name: Left limits in continuous images in W-groups
kind: general
concerns: {properties: [embeds-in-w-group, w-space, countable-extent]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.reflect
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space in which any two
uncountable closed sets meet. Let $f:X\to Y$ be continuous, where
$Y$ [embeds in a $W$-group](../properties/embeds-in-w-group.md).
Let $L$ be a linear order with no last point, with the order topology. Suppose
that each proper initial segment is countable, every countable
set is bounded above and every nonempty bounded above set has a
supremum.

For any injection $a:L\to X$ there is a closed cofinal $C\subseteq L$
such that whenever $c\in C$ and $p\in\bigcap_{b<c}\overline{a[(b,c)]}$,
we have $f(a(z))\to f(p)$ as $z$ approaches $c$ from the left.
Explicitly, every neighbourhood of $f(p)$ contains $f(a(z))$ for
all $z$ in some $(b,c)$ with $b<c$.

## Proof

Identify $Y$ with a subspace of a $W$-group $G$. Write
$g=f\circ a$. By [small oscillation off a countable
set](intersecting-closed-sets-uniformity.md) for the right uniformity
of $G$, the differences $g(y)g(x)^{-1}$ tend to $1$ as $\min(x,y)$
increases. Indeed the exceptional points have countable preimage
under $a$, hence bounded preimage.

[Reflect convergence to initial segments](w-space-convergence-on-initial-segments.md)
using the ranks $\min(x,y)$ and $\max(x,y)$. At each resulting cut
$c$, given a neighbourhood $U$ of $f(p)$ in $G$, choose
neighbourhoods $V$ of $1$ and $B$ of $f(p)$ with $VB\subseteq U$.
On some $(b,c)$ all differences lie in $V$. Since $p$ belongs to
the closure of $a[(b,c)]$ we can choose $x$ there with $g(x)\in B$.
Now $g(y)=(g(y)g(x)^{-1})g(x)\in U$ for all $y\in(b,c)$. $\blacksquare$
