---
name: 'Partial lifts and locally free groups'
kind: general
concerns:
  properties: [partial-lifts]
status: lean
lean: TopologyByExample.partialLifts_iff_locallyFree
---
## Statement

Let $G$ be a group, let $F(G)$ be the free group on its underlying set and
let $q:F(G)\to G$ send the generator labelled by $g$ to $g$. Say that $G$
admits *partial lifts* if for every finite $S\subseteq G$ there is a
function $\ell:G\to F(G)$ with
$$
q(\ell(a))=a\quad(a\in S),\qquad
\ell(ab)=\ell(a)\ell(b)\quad(a,b,ab\in S).
$$
Then $G$ admits partial lifts if and only if it is *locally free*, meaning
that each finitely generated subgroup is free.

## Proof

*From local freeness to partial lifts.* Suppose $G$ is locally free. For finite $S\subseteq G$
choose a free basis of $H=\langle S\rangle$. Send each basis element
to the corresponding letter of $F(G)$ and extend by freeness to a
homomorphism $H\to F(G)$. Its composite with $F(G)\to G$ is the
inclusion. Extend the function arbitrarily outside $H$.

*From partial lifts to local freeness.* Suppose $G$ admits partial lifts. Fix a finitely
generated subgroup $H$. Among the free groups of finite rank that
surject onto $H$, choose one of least rank, with epimorphism
$p:F\to H$. If $w$ is a nonidentity reduced word in its kernel,
take a partial lift on a finite set containing the images in $G$
of the basis, its inverses, the identity and all prefixes of $w$.
Sending the basis to the lifted images gives a homomorphism
$u:F\to F(G)$ lifting $p$. The specified multiplication rules give
$u(w)=1$, since they force the identity to lift to the identity and
inverses to lift to inverses.

By Nielsen–Schreier the image of $u$ is free. Its rank is at most
that of $F$ by abelianisation and at least that of $F$ by minimality,
since it surjects onto $H$. A surjection between free groups of the
same finite rank is injective by the Hopfian property of finitely
generated free groups. This contradicts $u(w)=1$. Thus $p$ is an
isomorphism. $\blacksquare$

Applied to each fundamental group, this says that a space
[admits partial lifts of its fundamental groups](../properties/partial-lifts.md)
if and only if those groups are locally free.
