---
value: false
status: lean
lean: TopologyByExample.CountableSupportTop.not_pseudoradial
---
The set $D=X\setminus\{J\}$ of countable supports is dense, since
$F\in D\cap U_F$ for every finite $F\subseteq J$. It suffices to show
that no [transfinite sequence](../../properties/pseudoradial.md) in
$D$ converges to $J$.

Suppose $(A_t)_{t\in T}$ is such a sequence. For each $i\in J$, choose
$t_i\in T$ with $i\in A_t$ for every $t\ge t_i$, using the neighbourhood
$U_{\{i\}}$ of $J$. The stages $t_{\{\alpha\}}$ for $\alpha<\omega_1$
are [cofinal](../../glossary/ordinal-and-cofinality.md) in $T$. Indeed,
a common upper bound $t$ would force $A_t$ to contain all $\aleph_1$
singleton subsets of $\omega_1$.

For each $i\in J$ some $t_{\{\alpha\}}\ge t_i$, giving
$$J=\bigcup_{\alpha<\omega_1} A_{t_{\{\alpha\}}}.$$
This union has cardinality at most $\aleph_1$, whereas
$|J|=2^{\aleph_1}>\aleph_1$. $\blacksquare$
