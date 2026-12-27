---
name: 'Countable homology from local contractions'
kind: general
concerns: {properties: [locally-contractible, hereditarily-lindelof]}
status: lean
lean: TopologyByExample.CountableHomology.countable
---
## Statement

Let $X$ be [hereditarily Lindelöf](../properties/hereditarily-lindelof.md).
Suppose that every neighbourhood $U$ of each point $x$ contains
a neighbourhood $V$ of $x$ whose inclusion into $U$ is nullhomotopic.
In particular, a [base of contractible open sets](../properties/locally-contractible.md)
suffices for this neighbourhood condition.
For every countable commutative ring $R$ and every $n\ge0$,
the singular homology $H_n(X;R)$ is countable.

## Proof

Induct on $n$ for all such spaces at once. Cover $X$ by countably
many open sets whose inclusions in $X$ are nullhomotopic. The image
of each one's homology in $H_n(X;R)$ is countable, since the map
factors through the homology of a point.

Suppose two open sets $U,V$ have this countable image property.
By Mayer–Vietoris the cokernel of
$$
H_n(U;R)\oplus H_n(V;R)\longrightarrow H_n(U\cup V;R)
$$
embeds in $H_{n-1}(U\cap V;R)$ for $n>0$, and is zero for $n=0$.
In positive degree apply induction to the open subspace $U\cap V$,
which inherits both hypotheses. The image from $U\cup V$ is therefore
a countable union of translates of a countable subgroup.

This handles all finite subunions of the cover. Every singular cycle
is carried by the compact union of the images of its finitely many
simplices. Thus the countably many images from these finite subunions
cover the group. $\blacksquare$
