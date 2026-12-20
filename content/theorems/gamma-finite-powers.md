---
name: The γ-property in finite powers
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.pi
---
## Statement

If each open [$\omega$-cover](gamma-and-omega-covers.md) of $X$ contains a
$\gamma$-cover, the same holds for $X^I$ for every finite $I$.

## Proof

For $I$ empty the power has one point and admits no $\omega$-cover.
Otherwise fix an open $\omega$-cover of $X^I$. Form the family of open
$V\subseteq X$ such that $V^I$ is contained in one cover member.
All are proper. For a finite $F\subseteq X$, put $F^I$ inside a cover
member and choose in it an open box around each tuple of $F^I$. For each
$x\in F$ intersect all coordinate neighbourhoods used at occurrences of
$x$. Their intersections, one for each $x$, have open union $V$ containing
$F$. Each tuple in $V^I$ lies in a chosen box, by picking one witnessing
$x$ for each coordinate.

This gives an open $\omega$-cover of $X$. Choose distinct $V_n$ from a
$\gamma$-subcover and choose original members $U_n$ containing $V_n^I$.
Every tuple lies in all sufficiently late $U_n$ by finiteness of $I$.
No proper member can repeat infinitely often, so the range is a
$\gamma$-cover. $\blacksquare$
