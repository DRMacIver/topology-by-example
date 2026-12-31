---
name: 'Finitely generated fundamental groups with partial lifts through a free group are free'
kind: general
concerns:
  properties: [finitely-generated-fundamental-group, torsion-free-fundamental-group]
status: lean
lean: TopologyByExample.LiftedGroups.isFreeGroup_fundamental_of_fg
---
## Statement

Suppose the fundamental groups of $X$ admit
[partial lifts through a free group](order-two-partial-lifts.md).
If $x\in X$ and $G=\pi_1(X,x)$ is finitely generated, then $G$ is free.

## Proof

Fix an epimorphism $q:F\to G$ from a free group of finite rank.
Among the normal subgroups $N\subseteq\ker q$ for which $F/N$ is
free, choose one minimising the rank of $F/N$. The trivial subgroup
is a candidate. Write $P=F/N$ and let $p:P\to G$ be the induced map.

Suppose a nontrivial word $w$ in a free basis of $P$ belongs to
$\ker p$. Take a partial lift into the free group $F(G)$ on the
underlying set of $G$, including the images under $p$ of all basis
elements, their inverses, the identity and each prefix of $w$.
The lifted images of the basis determine a homomorphism
$u:P\to F(G)$ projecting to $p$. The finite product identities
ensure that inverses lift to inverses and that $u(w)=1$.

By Nielsen–Schreier, the image of $u$ is free. It is a quotient of
$F$ through which $q$ factors, so it has rank at least that of $P$.
Its generators coming from the basis of $P$ give the reverse inequality,
by abelianisation. Thus $u$ is a surjection onto a free group of the
same finite rank. Finitely generated free groups are Hopfian, so $u$
is injective, a contradiction. Hence $p$ is an isomorphism.
$\blacksquare$
