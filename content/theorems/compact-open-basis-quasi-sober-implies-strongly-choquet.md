---
name: 'Quasi-sober spaces with a basis of compact open sets are strongly Choquet'
kind: implication
hypotheses: [compact-open-basis, quasi-sober]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.SatM.stronglyChoquetSpace_of_prespectral_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) space with a
[basis of compact open sets](../properties/compact-open-basis.md) is
[strongly Choquet](../properties/strongly-choquet.md). In particular so is every spectral space.

## Proof

Whenever Player I plays a point $x_n$ and a neighbourhood $U_n$ of it, let Player II answer with a compact open
set $V_n$ satisfying $x_n \in V_n \subseteq U_n$. If the play continues with neighbourhoods
$U_{n+1} \subseteq V_n$, then $V_{n+1} \subseteq U_{n+1} \subseteq V_n$, so $V_0 \supseteq V_1 \supseteq \cdots$
is a decreasing sequence of nonempty compact open sets. It suffices to find a point in all of the $V_n$, since
$V_n \subseteq U_n$.

Consider the closed sets $F$ with $F \cap V_n \ne \emptyset$ for every $n$; the whole space is one. Ordered by
inclusion, every chain of them has a lower bound: the intersection $\bigcap \mathcal C$ of a nonempty chain
$\mathcal C$ is closed, and for each $n$ the sets $F \cap V_n$ with $F \in \mathcal C$ form a chain of nonempty
closed subsets of the compact space $V_n$, so they have a common point. By Zorn's lemma there is a minimal such
set $F$.

The set $F$ is irreducible. It is nonempty. Suppose open sets $u$ and $v$ meet $F$ but $F \cap u \cap v = \emptyset$.
Then $F \setminus u$ is a closed set properly contained in $F$, so by minimality it misses some $V_a$; likewise
$F \setminus v$ misses some $V_b$. With $m = \max(a, b)$ we have $V_m \subseteq V_a \cap V_b$, and every point
of $F$ lies outside $u$ or outside $v$. Hence $F \cap V_m = \emptyset$, a contradiction.

By quasi-sobriety $F = \overline{\{x\}}$ for some point $x$. For each $n$ the open set $V_n$ meets
$\overline{\{x\}}$, and therefore contains $x$. So $x \in \bigcap_n V_n$. $\blacksquare$
