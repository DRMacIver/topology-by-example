---
name: The Gerlits–Nagy δ property in finite powers
kind: general
concerns: {properties: [delta-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.GerlitsNagyDelta.pi
---
## Statement

If $X$ has the [Gerlits–Nagy δ property](../properties/delta-space.md),
then so does $X^I$ for every finite $I$.

## Proof

Let $\mathcal U$ be an open $\omega$-cover of $X^I$ and $\mathcal L$ a family
containing it and closed under lower limits. As in the
[finite power argument for γ-spaces](gamma-finite-powers.md), the open $V\subseteq X$
for which some member of $\mathcal U$ contains $V^I$ form an $\omega$-cover of $X$.

Consider all $A\subseteq X$ for which some $B\in\mathcal L$ contains $A^I$.
This family contains the new cover. It is closed under lower limits, since
$A_n^I\subseteq B_n$ implies $(\liminf_n A_n)^I\subseteq\liminf_n B_n$.
Indeed, a tuple has only finitely many coordinates, so eventual membership
of each implies eventual membership of all at once. The δ property gives
$X$ in this family, hence $X^I\in\mathcal L$. $\blacksquare$
