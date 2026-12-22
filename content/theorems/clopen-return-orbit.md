---
name: Localising a homeomorphism when a clopen set returns
kind: general
concerns: {properties: [finitely-many-orbits, torsion-homeomorphism-group, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.IndependentProjection.localise_return
---
## Statement

Let $A$ be clopen in $Z$ and $h$ a self-homeomorphism of $Z$ with
$h^n(A)=A$ for some $n>0$. If $x,h(x)\in A$, then there is a
self-homeomorphism of $Z$ carrying $x$ to $h(x)$ and fixing $Z\setminus A$
pointwise.

## Proof

Suppose first that $h^i(x)\in A$ for every $i\geq 0$. The clopen set
$$
D=\bigcap_{i=0}^{n-1}h^{-i}(A)
$$
contains $x$ and is contained in $A$. It is invariant since
$h^{-n}(A)=A$. Use $h$ on $D$ and the identity elsewhere.

Otherwise choose $i\geq 1$ with $h^i(x)\in A$ and $h^{i+1}(x)\notin A$.
Then $P=h^{-i}(A)$ separates $x$ from $h(x)$. Set
$T=A\cap P\cap h^{-1}(A\setminus P)$. The disjoint clopen sets $T,h(T)$
both lie in $A$, and $x\in T$. Exchange them by $h$ and its inverse and
fix their complement. $\blacksquare$
