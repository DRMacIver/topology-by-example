---
name: Deforming a space into both sides of a cut
kind: general
concerns:
  properties: [contractible, connected]
status: lean
lean: TopologyByExample.Dendroids.contractible_of_cut
---
## Statement

Let $X=A\cup B$ with $A,B$ closed and $A\cap B\subseteq\{p\}$
for some $p\in X$. If there are maps $f,g:X\to X$ homotopic to
the identity with $f(X)\subseteq A$ and $g(X)\subseteq B$, then
$X$ is contractible.

## Proof

Paste the identity on $A$ to the constant map with value $p$ on
$B$, obtaining $r:X\to X$. Then $f=r\circ f$ is homotopic to
$r\circ g$, which is constant. As $f$ is homotopic to the
identity, this gives a contraction. $\blacksquare$
