---
name: Finite stabilisers and invariant sets with isolated points allowed
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.isOpen_off
references:
  - {source: van-mill-2013-n-homogeneity, locator: 'Corollary 3.3', note: 'The related result for weak countable dense homogeneity assumes no isolated points.'}
---
## Statement

Let $X$ be [separable](../properties/separable.md) and
[countable dense homogeneous](../properties/countable-dense-homogeneous.md).
For a finite subset $F$ let $G_F$ consist of all self-homeomorphisms
fixing $F$ pointwise. If $B$ is invariant under $G_F$, then $B\setminus F$
is open in $X$.

## Proof

The complement $W=X\setminus F$ is open because
[singletons are closed](separable-cdh-implies-t1.md).
Choose a countable dense $D$ in $X$ and put $E=D\cap B\cap W$.
Then $A=E\cup(D\setminus\overline E)$ is countable dense, since its
closure contains $D$. If $x\in\overline E\cap W$, some $g\in G_F$
[sends](cdh-finite-stabiliser-countable-sets.md) $E\cup\{x\}$ into $A$.
Invariance gives $g(E)\subseteq A\cap B\cap W=E$. Hence
$g(x)\in\overline E\cap A=E$, so $x\in B$.

Apply the same reasoning to the complement of $B$. The two closures
in $W$ cover $W$ since $D\cap W$ is dense there. Thus they coincide
with $B\cap W$ and $W\setminus B$, so both are clopen in $W$. $\blacksquare$
