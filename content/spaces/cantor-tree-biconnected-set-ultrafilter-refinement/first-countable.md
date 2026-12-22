---
value: false
status: lean
lean: TopologyByExample.LiphamRefined.UltrafilterRefinement.not_firstCountableTopology
---
## Proof

We show that $p$ has no countable base of neighbourhoods. Suppose that
$N_0, N_1, \dots$ is one, with all $N_n$ open. Each intersection
$N_0 \cap \dots \cap N_n$ contains a set of the form
$V \setminus (S \setminus A)$, so it contains infinitely many points of $S$.
Choose distinct points $a_0, b_0, a_1, b_1, \dots$ of $S$ with
$a_n, b_n \in N_0 \cap \dots \cap N_n$.

The sets $\{a_n\}$ and $\{b_n\}$ are disjoint, so at least one of them, call it
$E$, does not belong to $\mathcal{U}$. Then $S \setminus E \in \mathcal{U}$, so
$M \setminus E$ is a neighbourhood of $p$ in $R$. It contains no $N_n$, since
$N_n$ contains $a_n$ and $b_n$. $\blacksquare$
