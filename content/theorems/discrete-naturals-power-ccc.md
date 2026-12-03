---
name: Every power of the discrete naturals satisfies the countable chain condition
kind: general
status: lean
lean: TopologyByExample.DiscreteNaturalsPower.countableChainCondition
concerns:
  properties: [countable-chain-condition]
---
## Statement

For every index set $J$, the product $\mathbb{N}^J$ of discrete copies of
$\mathbb{N}$ satisfies the
[countable chain condition](../properties/countable-chain-condition.md).

## Proof

Suppose for contradiction that $\mathcal{U}$ is an uncountable family of
pairwise disjoint nonempty open subsets of $\mathbb{N}^J$. Inside each
$U \in \mathcal{U}$, choose a nonempty basic cylinder $C_U \subseteq U$,
specified by a finite set $E_U \subseteq J \times \mathbb{N}$ of
coordinate-value pairs (at most one pair per coordinate). Applying the
[finite-kernel lemma](finite-support-kernel.md) to the family
$(E_U)_{U \in \mathcal{U}}$ yields a finite set $R \subseteq J \times \mathbb{N}$
such that, for every countable subfamily $\mathcal{B} \subseteq \mathcal{U}$
and every countable set $S \subseteq J \times \mathbb{N}$, some
$V \in \mathcal{U} \setminus \mathcal{B}$ satisfies $R \subseteq E_V$ and
$E_V \cap S \subseteq R$.

Taking $\mathcal{B} = \emptyset$ and $S = \emptyset$ gives some
$U \in \mathcal{U}$ with $R \subseteq E_U$. Let $F \subseteq J$ be the finite
set of coordinates appearing in $E_U$. Now apply the kernel property with
$\mathcal{B} = \{U\}$ and the countable set $S = F \times \mathbb{N}$ to obtain
$V \in \mathcal{U} \setminus \{U\}$ such that $R \subseteq E_V$ and
$E_V \cap (F \times \mathbb{N}) \subseteq R$.

Every coordinate restricted by both $E_U$ and $E_V$ lies in $F$, so its pair in
$E_V$ belongs to $E_V \cap (F \times \mathbb{N}) \subseteq R \subseteq E_U$.
Since $E_U$ prescribes a single value for each coordinate it restricts, $E_U$
and $E_V$ agree on every shared coordinate. Extending $E_U \cup E_V$ to a
function in $\mathbb{N}^J$ (assigning $0$ to all remaining coordinates) produces
a point in $C_U \cap C_V \subseteq U \cap V$, contradicting the disjointness of
$\mathcal{U}$. $\blacksquare$
