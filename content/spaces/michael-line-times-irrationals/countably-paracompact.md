---
value: false
status: lean
lean: TopologyByExample.MichaelLineTimesIrrationals.not_countablyParacompactSpace
references:
  - {source: engelking, locator: "Exercise 5.2.C(f), p. 320"}
---
Let $e$ be the map of [the Engel series result](results/engel-series.md), and
for $n \in \mathbb{N}$ let
$$F_n = \{(q, f) : q \in \mathbb{Q},\ |q - e(f)| \le 1/(n + 1)\}.$$

*Each $F_n$ is closed.* It is the intersection of
$\mathbb{Q} \times \mathbb{N}^{\mathbb{N}}$, which is closed since
[$\mathbb{Q}$ is closed in $M$](../michael-line/results/rationals-closed-not-g-delta.md),
and the set where the function $(x, f) \mapsto |x - e(f)|$ is at most
$1/(n + 1)$; that function is continuous, since every Euclidean open set is
open in $M$ and $e$ is continuous.

*They decrease and have empty intersection.* By definition
$F_0 \supseteq F_1 \supseteq \cdots$. A point $(q, f)$ in every $F_n$ has
$q = e(f)$, which is impossible, since $q$ is rational and $e(f)$ is
irrational.

Suppose that the space is countably paracompact. By the theorem on
[decreasing closed sets with empty intersection in a countably paracompact space](../../theorems/countably-paracompact-decreasing-closed-sets.md)
there are open sets $G_n \supseteq F_n$ with
$\bigcap_n \overline{G_n} = \emptyset$. By
[the Baire category lemma](results/baire-category-lemma.md), for each $n$ the set
$S_n$ of $f$ with $(e(f), f) \notin \overline{G_n}$ is meagre, so
$\bigcup_n S_n$ is meagre. The space $\mathbb{N}^{\mathbb{N}}$ is nonempty and
completely metrizable, hence a Baire space (by
[completely metrizable spaces are Baire spaces](../../theorems/completely-metrizable-implies-baire.md))
and not meagre in itself (by
[nonempty Baire spaces are of second category](../../theorems/baire-nonempty-implies-second-category.md)).
So some $f$ lies in no $S_n$, and then $(e(f), f) \in \bigcap_n \overline{G_n}$,
a contradiction. $\blacksquare$
