---
name: Testing ω-covers of co-countable extensions on countably many copies
kind: general
concerns: {properties: [omega-lindelof]}
status: lean
lean: TopologyByExample.CocountableExtension.omega_test
---
## Statement

Let $X$ be nonempty and let $S=X\sqcup N$ be
[ω-Lindelöf](../properties/omega-lindelof.md). Given an open $\omega$-cover
$\mathcal U$ of the [co-countable extension](../operators/cocountable-extension.md)
$C(X,N)$, there is a map $q:C(X,N)\to S\times\mathbb N$, with
$\mathbb N$ discrete, such that the open sets $V$ with
$q^{-1}(V)\subseteq U$ for some $U\in\mathcal U$ form an $\omega$-cover of
$S\times\mathbb N$.

## Proof

Fix finitely many copies $G$ of $N$. As in the
[cover game proof](cocountable-extension-cover-games.md), say that
$U\in\mathcal U$ catches an open set $W\sqcup O$ in $S$ when it contains
$W$, contains the trace $O$ in every copy in $G$ and, if $W\ne\varnothing$,
contains all but countably many copies over $W$ in full. Every finite subset
of $S$ lies in a caught set. Indeed, put its $X$-part together with the
copies of its $N$-part in all marked copies into a single member of
$\mathcal U$. The neighbourhoods at the finitely many base points give $W$,
while the intersection of the traces on the marked copies gives $O$.

Retain a countable family $\mathcal V_G$ of caught sets covering every
finite subset of $S$, using ω-Lindelöfness or just $S$ if it is caught.
For each retained set fix a catching member. Let $D(G)$ be the countable
union of their exceptional copies, taking no exceptions when $W$ is empty.

Build a countable set $B$ of copies with $D(G)\subseteq B$ for every finite
$G\subseteq B$. Start with no copies and at each stage adjoin all the
$D(G)$ for finite subsets of the current set. The union over countably many
stages works, since any finite subset is present at a single stage.

Give the copies in $B$ distinct labels $r(j)\in\mathbb N$ and fix
$x_0\in X$. Send every base point $x$ to $(x,0)$ and each point $y$ in a
copy $j\in B$ to $(y,r(j))$. Send every remaining copy belonging to $x$
to $(x,0)$ and every remaining free copy to $(x_0,0)$.

For a finite subset of $S\times\mathbb N$ choose $n$ at least as large
as its second coordinates. Mark the finitely many copies in $B$ with
labels at most $n$. Choose $V\in\mathcal V_G$ containing all the first
coordinates. The preimage of $V\times\{0,\ldots,n\}$ lies in its catching
member, since every exceptional copy belongs to $B$ and every copy in $B$
contributing points to the preimage is marked. The test sets therefore
cover every finite subset. They are proper since all members of
$\mathcal U$ are proper. $\blacksquare$
