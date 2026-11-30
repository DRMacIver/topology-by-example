---
name: Regular Lindelöf spaces are paracompact
kind: implication
hypotheses: [regular, lindelof]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_regularSpace_of_lindelofSpace
cross_ids:
  pi-base: [T000030, T000343]
references:
  - {source: willard, locator: "20.8", note: "for regular Lindelöf T₁ spaces"}
---
## Statement

Every [regular](../properties/regular.md) [Lindelöf](../properties/lindelof.md)
space is [paracompact](../properties/paracompact.md).

## Proof

Let $X$ be regular and Lindelöf, and let $\mathcal{U}$ be an open cover of $X$.
If $X$ is empty, the empty family is a locally finite open refinement of
$\mathcal{U}$ covering $X$; otherwise we argue as follows.

*Small neighbourhoods.* For each $x \in X$ choose $U_x \in \mathcal{U}$
containing $x$. By the [equivalent form of regularity](../properties/regular.md)
there is an open set $V_x \ni x$ with $\overline{V_x} \subseteq U_x$. The sets
$V_x$ cover $X$, so, $X$ being Lindelöf, countably many of them cover $X$. Since
$X$ is nonempty there is at least one, and we may list them, with repetitions, as
$V_0, V_1, V_2, \dots$, with the corresponding members $U_0, U_1, U_2, \dots$ of
$\mathcal{U}$, so that $\overline{V_n} \subseteq U_n$ for every $n$.

*The refinement.* Put
$$A_n = U_n \setminus \bigl(\overline{V_0} \cup \dots \cup \overline{V_{n-1}}\bigr)$$
(so $A_0 = U_0$). Each $A_n$ is open, as an open set minus a finite union of
closed sets, and $A_n \subseteq U_n \in \mathcal{U}$.

*The $A_n$ cover $X$.* Let $y \in X$. Some $\overline{V_n}$ contains $y$, since
the $V_n$ cover $X$; let $n$ be the least such index. Then
$y \in \overline{V_n} \subseteq U_n$ and $y \notin \overline{V_i}$ for $i < n$, so
$y \in A_n$.

*The family $(A_n)$ is locally finite.* Let $y \in X$ and choose $m$ with
$y \in V_m$. The open set $V_m$ is a neighbourhood of $y$, and for $n > m$ it is
disjoint from $A_n$, since $A_n$ excludes $\overline{V_m} \supseteq V_m$. So $V_m$
meets at most the $m + 1$ sets $A_0, \dots, A_m$.

So $\{A_n : n \in \mathbb{N}\}$ is a locally finite open refinement of
$\mathcal{U}$ covering $X$. $\blacksquare$
