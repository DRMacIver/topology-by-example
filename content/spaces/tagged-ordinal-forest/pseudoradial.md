---
value: true
status: lean
lean: TopologyByExample.TaggedForest.pseudo
---
## Proof

Let $C$ contain all limits of well-ordered nets of its points. This
holds also for its traces on $K$ and $T$. The former is closed in
$K$ by [pseudoradiality of the forest extension](../ordinal-forest-chain/pseudoradial.md)
and the latter in $T$ by first countability.

Constant sequences force $a_x\in C$ whenever $x\in C\cap K$, and
$c_{xy}\in C$ whenever $x\le y$ and either $a_x\in C$ or $b_y\in C$.
They also force $L\subseteq C$ if $C$ meets $T$. Thus $X\setminus C$
satisfies the [openness conditions](index.md). $\blacksquare$
