---
name: Compact homogeneous spaces with the homeomorphism fixed-point property are connected
kind: implication
hypotheses: [compact, homeomorphism-fixed-point-property, homogeneous]
conclusion: connected
status: lean
lean: TopologyByExample.HomeoGroups.preconnectedSpace_of_compact_homogeneous_homeomorphismFixedPointProperty
---
## Statement

Every [compact](../properties/compact.md) [homogeneous](../properties/homogeneous.md)
space with the [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
is [connected](../properties/connected.md).

## Proof

*An orbit in one quasi-component.* The *quasi-component* of $x$ is the
intersection of all its clopen neighbourhoods. In any compact space $X$
with the homeomorphism fixed-point property, some point $x$ has its whole
homeomorphism orbit in its quasi-component.

Suppose otherwise. For each $x$ choose a clopen neighbourhood $U$ and a
homeomorphism $g$ of $X$ with $g(x)\notin U$. Then $B=U\setminus g^{-1}(U)$
is a clopen neighbourhood of $x$ disjoint from $g(B)$. Finitely many such
sets $B$ cover $X$.

Start with the identity and process the sets of this finite cover in turn.
Suppose the current homeomorphism $f$ has clopen fixed-point set $F$.
For the next set $B$ and its associated $g$, put $A=B\cap F$.
Let $s$ act by $g$ on $A$, by $g^{-1}$ on $g(A)$ and by the identity
elsewhere. These pieces are clopen and disjoint, so $s$ is a continuous
involution.

For $x\in A$, injectivity of $f$ gives $f(g(x))\ne f(x)=x$.
For $x\in g(A)$, we have $f(g^{-1}(x))=g^{-1}(x)\ne x$.
Thus $f\circ s$ has clopen fixed-point set $F\setminus(A\cup g(A))$.
This removes all fixed points in $B$ and creates none. After the last
step the fixed-point set is empty, a contradiction.

*Homogeneity.* The orbit just found is all of $X$. Hence every clopen
neighbourhood of $x$ is $X$, and every clopen set missing $x$ is empty
by taking complements. Thus $X$ is connected. $\blacksquare$
