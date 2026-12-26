---
name: Countable paracompactness and σ-locally finite networks
kind: implication
hypotheses:
- countably-paracompact
- sigma-locally-finite-network
conclusion: submetacompact
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.submetacompact_of_countablyParacompact
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
space with a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [submetacompact](../properties/submetacompact.md).

## Proof

Write the network as a union of locally finite families $\mathcal B_n$.
For $x\in X$ let $E_n(x)$ be the intersection of all members through $x$
in the layers with indices $i\le n$, taking the empty intersection to be $X$. These
sets decrease and eventually lie in any given neighbourhood of $x$. For
fixed $n$ the distinct $E_n(x)$ form a locally finite family. Indeed each
point has a neighbourhood meeting only finitely many members of the layers
with $i\le n$, so only finitely many intersections can meet it.

We claim that for each $x$ and open cover, some $\overline{E_n(x)}$
is covered by finitely many members. First let $U_i$ be countably many
open sets covering $K=\bigcap_n\overline{E_n(x)}$. The closed sets
$F_n=\overline{E_n(x)}\setminus\bigcup_{i\le n}U_i$ decrease to the
empty set. By [countable paracompactness](countably-paracompact-decreasing-closed-sets.md)
take open $G_n\supseteq F_n$ whose closures have empty intersection.
Choose $n$ with $x\notin\overline{G_n}$, then $m\ge n$ such that
$E_m(x)$ misses $\overline{G_n}$. Thus $\overline{E_m(x)}$ misses
$F_n$, so the sets $U_i$ with $i\le n$ cover it.

This proves that $K$ is countably compact. It inherits a σ-locally finite
network, hence has a
[countable network](countably-compact-sigma-locally-finite-network-implies-countable-network.md).
Thus it is Lindelöf and compact. For an arbitrary open cover of $X$,
cover $K$ by finitely many members and apply the preceding argument
to their union. This proves the claim.

Fix an open cover $\mathcal U$. For each set $E=E_n(x)$ whose closure
admits a finite subcover from $\mathcal U$, fix one such subcover
$\mathcal F_E$. For each pair $n,m$ form an open refinement as follows.
At $z$ choose a label $U_z\in\mathcal U$ containing $z$, from a family
$\mathcal F_E$ with $E$ at level $n$ and $z\in\overline E$ whenever
possible. For each level $m$ set $E$ with $z\notin\overline E$, remove
$\overline E$ from $U_z$. The union of these closures is closed by local
finiteness. Group the resulting open
neighbourhoods by taking unions for each label.

Given $y$, choose $n$ so that $\mathcal F_{E_n(y)}$ exists. Cover $X$
by open sets each meeting only finitely many level $n$ closures. By the
claim choose $m\ge n$ so that $\overline{E_m(y)}$ meets only finitely
many level $n$ closures. If the neighbourhood at $z$ contains $y$, then
$z\in\overline{E_m(y)}\subseteq\overline{E_n(y)}$. Its label therefore
belongs to one of just finitely many finite families $\mathcal F_E$.
After grouping, the refinement has finite order at $y$. The countably many
pairs $n,m$ suffice.
$\blacksquare$
