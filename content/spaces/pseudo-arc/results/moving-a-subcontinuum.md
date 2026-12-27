---
name: Moving a small subcontinuum away from itself
status: lean
lean: TopologyByExample.PseudoArcConstruction.moving_continuum
---
## Statement

Suppose continuous self-maps $f,g$ of the pseudo-arc $P$ both
move a point $x$, so $f(x)\ne x$ and $g(x)\ne x$. There are
$\eta>0$ and a subcontinuum $B$ containing two points at distance
greater than $8\eta$, with
$$
d(f(s),t)\ge\eta,\qquad d(g(s),t)\ge\eta
\qquad (s,t\in B).
$$

## Proof

Choose $r>0$ so that both $f(x)$ and $g(x)$ have distance greater
than $2r$ from $x$. There is a neighbourhood of $x$ in its open
$r$-ball on which both maps take values at distance greater than
$2r$ from $x$. Take a [nondegenerate subcontinuum](../../../theorems/local-subcontinuum.md)
$B$ through $x$ in this neighbourhood. The triangle inequality
gives both separations with $r$ in place of $\eta$. Choose $\eta$
positive and smaller than both $r$ and one eighth of the distance
between two distinct points of $B$. $\blacksquare$
