---
name: An even square root obstructs a homotopy to squaring
kind: general
concerns:
  properties: [simply-connected, contractible]
  spaces: [circle, rigid-parameter-space]
status: lean
lean: TopologyByExample.GateRigid.not_homotopic_even_square
---
## Statement

Let $a:S^1\to S^1$ and $g:S^1\to\mathbb C$ be continuous with
$g(-z)=g(z)$ and $a(z)=g(z)^2$. Then $a$ is not homotopic to the
squaring map on the circle.

## Proof

If it were, $a(z)/z^2$ would be nullhomotopic, and lifting a
homotopy from the constant map at one through the exponential
covering would give a continuous real argument $L$. Then
$r(z)=z\exp(iL(z)/2)$ is a square root of $a$.

The function $L(z)-L(-z)$ changes sign at antipodes. By connectedness
it vanishes somewhere, so $r(-z)=-r(z)$ for some $z$.
But $g/r$ is continuous with values in $\{1,-1\}$ and hence
constant. The evenness of $g$ forces $r$ to be even, a contradiction.
$\blacksquare$
