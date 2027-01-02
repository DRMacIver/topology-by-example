---
name: 'Avoiding initial segments of members of an ideal'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.avoid_branches_of_selection
---
## Statement

Let $\mathcal G$ be a family of subsets of $\mathbb N$ and $J$
an [ideal](transversal-single-ideal.md) containing
$\mathcal G^{\perp\perp}$. Suppose that for each sequence of
infinite members of $\mathcal G^\perp$ some member of
$\mathcal G^\perp$ meets infinitely many terms.

Write $Q\restriction n=Q\cap\{i\mid i<n\}$. Given $E\notin J$
and sets $c_n\subseteq\mathbb N$,
there is an infinite $Z\subseteq E$ in $\mathcal G^\perp$ such that
for every $Q\in J$,
$$
 \{n\in Z\cap Q\mid c_n\restriction n=Q\restriction n\}
 \quad\text{is finite}.
$$

## Proof

For $Q\in J$ put
$$
 L_Q=\{n\in E\cap Q\mid c_n\restriction n=Q\restriction n\},
 \qquad
 \mathcal F=\{Q\in J\mid L_Q\notin\mathcal G^{\perp\perp}\}.
$$
For $Q\in J\setminus\mathcal F$, every $Z\in\mathcal G^\perp$
already meets $L_Q$ finitely.

*Finitely many members of $\mathcal F$.* Remove their union from
$E$. The remainder is outside $J$, hence outside
$\mathcal G^{\perp\perp}$. It therefore contains an infinite
$Z\in\mathcal G^\perp$, which misses $L_Q$ for all $Q\in\mathcal F$.

*Infinitely many members of $\mathcal F$.* In
[Cantor space](../spaces/cantor-set/index.md) take an accumulation
point $P$ of $\mathcal F$. For each $i$ choose $Q_i\in\mathcal F$
different from $P$ but agreeing with it below $i$. Choose a position
$d_i$ at which they differ. The set $L_{Q_i}$ contains an infinite
$W_i\in\mathcal G^\perp$, which we thin to numbers above both
$i$ and $d_i$.

Take $A\in\mathcal G^\perp$ meeting infinitely many $W_i$. For
each such $i$ pick $n_i\in A\cap W_i$. Their range $Z$ is infinite
since $n_i>i$, and lies in $\mathcal G^\perp$. The code $c_{n_i}$
differs from $P$ at $d_i<n_i$. For any other $Q$, fix $j$ at
which $Q$ differs from $P$. Whenever $i>j$, the code $c_{n_i}$
agrees with $P$ at $j<n_i$, so cannot agree with $Q$ below $n_i$.
This proves the required finiteness. $\blacksquare$

## Small families

The selection hypothesis holds whenever $|\mathcal G|$ is below
the [bounding number](bounding-dominating-splitting-numbers.md).
For infinite $W_i\in\mathcal G^\perp$, choose $g$ eventually
dominating all the functions
$$
 i\longmapsto\max\bigl(\{0\}\cup(W_i\cap C)\bigr),\qquad C\in\mathcal G.
$$
Choose $n_i\in W_i$ above $g(i)$. The range meets every $W_i$.
For each $C\in\mathcal G$, only finitely many $n_i$ can belong
to $C$ by the defining bound.
$\blacksquare$
