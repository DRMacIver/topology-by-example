---
name: 'A countable dense set in a power with at most continuum many coordinates'
kind: general
concerns: {properties: [separable]}
status: lean
lean: TopologyByExample.SplitPower.power_separable
---
## Statement

Let $X$ be a nonempty [separable](../properties/separable.md)
space and $|I|\leq\mathfrak c$. Then $X^I$ is separable.

## Proof

Give each $i\in I$ a distinct infinite binary sequence $b_i$.
Fix a countable dense set $D\subseteq X$. For each $k<\omega$
and every assignment $f$ of members of $D$ to binary words of
length $k$, take the tuple with entry $f(b_i\upharpoonright k)$
at $i$. This gives a countable set. In any nonempty basic open
box choose $k$ large enough that all its finitely many restricted
coordinates have distinct prefixes. Assign an element of $D$
meeting the restriction at each such prefix and any element of
$D$ elsewhere. The resulting tuple belongs to the box. $\blacksquare$
