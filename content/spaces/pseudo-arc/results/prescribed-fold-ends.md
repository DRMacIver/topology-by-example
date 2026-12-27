---
name: Placing the ends of a local fold
status: lean
lean: TopologyByExample.PseudoArcConstruction.LocalFold.exists_near
---
## Statement

Let $s,t$ be points of a subcontinuum $B$ of the pseudo-arc. If
$0<\delta\le\eta$ and $d(s,t)>3\eta+2\delta$, there is a
[local fold](local-fold.md) in $B$ at these scales whose left
endpoint $p$ and right endpoint $q$ satisfy
$$
d(p,s)<\delta,\qquad d(q,t)<\delta.
$$

## Proof

Take a [chart](arc-like.md) $w:P\to[0,1]$ with fibres of diameter
less than $\delta$. Replacing $w$ by $1-w$ if necessary gives
$\alpha=w(s)<w(t)=\beta$.

First take the component $A$ through $s$ of $B\cap\{w\le\beta\}$.
As in the [local fold construction](local-fold.md), this component
contains a point $q$ at level $\beta$. Now take the component $K$
through $q$ of $A\cap\{w\ge\alpha\}$. The same argument applied to
$-w$ gives a point $p\in K$ at level $\alpha$. The fibre bound gives
the stated distances, hence $d(p,q)>3\eta$.

On $K$ the values of $w$ lie in $[\alpha,\beta]$. Use the rescaling
$u=(w-\alpha)/(\beta-\alpha)$ on all of $P$. Compactness gives
$0<a<1/2$ so small that $|u(x)-u(y)|\le5a$ implies $d(x,y)<\delta$.
Fold $u$ at these ends by the same construction. $\blacksquare$
