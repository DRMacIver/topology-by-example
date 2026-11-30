---
value: true
status: lean
lean: TopologyByExample.FortissimoSierpinski.paracompactSpace
---
Let $\mathcal{U}$ be an open cover of $X$, and choose $U_0 \in \mathcal{U}$ containing $p$. Assign
to each point $x$ a member $U(x) \in \mathcal{U}$ containing it: $U(x) = U_0$ if $x \in U_0$, and
otherwise any member containing $x$. For $U \in \mathcal{U}$ let
$W_U = \{x \in X : U(x) = U\}$. Then $W_U \subseteq U$, the sets $W_U$ cover $X$, and they are
pairwise disjoint.

Each $W_U$ is open. If $p \notin W_U$ this holds because every set not containing $p$ is open.
If $p \in W_U$, then $U = U(p) = U_0$, and $W_{U_0}$ contains $U_0$, which contains $q$ and all
but countably many elements of $\omega_1$; so $W_{U_0}$ is open.

The family $\{W_U : U \in \mathcal{U}\}$ is locally finite: a point $x$ lies in $W_{U(x)}$, an open
neighbourhood of $x$ that meets no other member of the family, since the members are pairwise
disjoint. So it is a locally finite open refinement of $\mathcal{U}$ that covers $X$, and $X$ is
[paracompact](../../properties/paracompact.md). $\blacksquare$
