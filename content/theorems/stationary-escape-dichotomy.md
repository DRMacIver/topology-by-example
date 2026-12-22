---
name: 'Stationary escape contradicts the $P$-ideal dichotomy on $\omega_1$'
kind: general
status: lean
lean: TopologyByExample.LabelledLadders.StationaryEscape.not_dichotomy
---
## Statement

[Stationary escape](stationary-escape-bounding.md) implies failure of the
[$P$-ideal dichotomy](compact-finite-p-ideal-dichotomy.md) on $\omega_1$.

## Proof

Take the labels $B_x$, ladders $R_\alpha$ and endpoints from the
[finite approximations and prediction argument](stationary-escape-k-menger.md).
Their construction uses stationary escape alone. The bound on
$\mathfrak d$ enters only in the selection of finite subfamilies of covers.

Let $\mathcal I$ consist of the sets $D\subseteq\omega_1$ meeting
every $R_\alpha$ finitely. This is an ideal. Suppose $D\in\mathcal I$
is uncountable. For finite $t\subseteq\mathbb N$ put
$[t]=\{x:t\subseteq B_x\}$. Discard from $D$ all countable sets
$D\cap[t]$. There are only countably many such $t$, so some $x$ remains.
Now $D\cap[t]$ is uncountable for every finite $t\subseteq B_x$.
Prediction gives a ladder meeting $D$ infinitely often, a contradiction.

Given $D_n\in\mathcal I$, take a nonzero limit $\delta$ with empty
ladder above their countable union. List the ordinals below $\delta$
as $(\alpha_j)$. Put
$$
D=\bigcup_n\left(D_n\setminus\bigcup_{j\le n}R_{\alpha_j}\right).
$$
Each $D_n\setminus D$ is finite. Each earlier ladder meets $D$ finitely,
since only the finitely many terms preceding its index can contribute.
Every later ladder meets $\delta$ finitely. Thus $D\in\mathcal I$,
proving the $P$-ideal property.

If all countable subsets of $Y$ belong to $\mathcal I$, this applies to
$Y\cap R_\alpha$ for each $\alpha$. Hence $Y$ meets each ladder finitely
and is itself countable. This rules out the first alternative.

For the second, let $C$ be any uncountable set of countable ordinals.
For each $\beta$ choose a point of $C$ above $\beta$. Take a nonzero
limit $\delta$ such that $R_\delta=\emptyset$ and $f[\delta]\subseteq\delta$,
where $f$ is this choice function.
An increasing sequence in $C\cap\delta$ cofinal in $\delta$ meets
every earlier ladder finitely by cofinality and every later ladder
finitely by boundedness. Its infinite range belongs to $\mathcal I$.
Thus each set meeting all members of $\mathcal I$ finitely must be
countable, and countably many such sets cannot cover $\omega_1$.
$\blacksquare$
