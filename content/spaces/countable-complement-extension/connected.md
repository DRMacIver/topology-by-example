---
value: true
status: lean
lean: TopologyByExample.CountableComplementExtension.preconnectedSpace
---
Let $A$ be a set that is open and closed; we show that $A = \emptyset$ or $A = \mathbb{R}$. By the
description of the [open sets](results/open-sets.md), $A = U \setminus C$ and
$\mathbb{R} \setminus A = V \setminus D$ with $U$, $V$ Euclidean open and $C$, $D$ countable.

A point of $U \cap V$ lies in $A$ or in its complement; if it lies in $A$ it is not in
$V \setminus D$, so it is in $D$, and otherwise it is in $C$. So $U \cap V \subseteq C \cup D$.
A nonempty Euclidean open set is uncountable, so $U \cap V = \emptyset$. Also
$U \cup V \supseteq A \cup (\mathbb{R} \setminus A) = \mathbb{R}$. So $U$ and $V$ are disjoint
Euclidean open sets covering $\mathbb{R}$, and since the Euclidean line is connected, one of them
is empty. If $U = \emptyset$, then $A = \emptyset$; if $V = \emptyset$, then
$\mathbb{R} \setminus A = \emptyset$ and $A = \mathbb{R}$. $\blacksquare$
