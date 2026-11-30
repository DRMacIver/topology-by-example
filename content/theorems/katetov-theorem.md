---
name: Katětov's theorem on completely normal products
kind: general
status: lean
lean: TopologyByExample.isGδ_of_completelyNormalSpace_prod
concerns:
  properties: [completely-normal, perfectly-normal, t1]
  operators: [product]
references:
  - {source: encyclopedia-general-topology, locator: "Article d-2, pp. 160–161", note: 'Katětov''s theorem: if $X \times Y$ is hereditarily normal, then $X$ is perfectly normal or every countable subset of $Y$ is closed and discrete'}
---
## Statement

Let $X$ and $Y$ be spaces such that $X \times Y$ is
[completely normal](../properties/completely-normal.md), and suppose that $Y$ is
[T₁](../properties/t1.md) and has a sequence $(y_n)$ converging to a point $y_0$
with $y_n \ne y_0$ for every $n$. Then every closed subset of $X$ is the
intersection of countably many open sets.

This is a special case of a theorem of Katětov on completely normal products.

## Proof

Let $F \subseteq X$ be closed, and put $A = (X \setminus F) \times \{y_0\}$ and
$B = F \times \{y_n : n \in \mathbb{N}\}$. These sets are separated. The closure of
$A$ is $\overline{X \setminus F} \times \{y_0\}$, since $\{y_0\}$ is closed, and it
misses $B$, since no $y_n$ equals $y_0$. The closure of $B$ lies in
$F \times Y$, since $F$ is closed, and so misses $A$. By complete normality there
are disjoint open sets $U \supseteq A$ and $V \supseteq B$.

For $m \in \mathbb{N}$ let $G_m$ be the set of $x \in X$ with $(x, y_n) \in V$ for
some $n \ge m$. Each $G_m$ is open, as a union of preimages of $V$ under the
continuous maps $x \mapsto (x, y_n)$. We show that $F = \bigcap_m G_m$. If
$x \in F$, then $(x, y_m) \in B \subseteq V$, so $x \in G_m$ for every $m$. If
$x \notin F$, then $(x, y_0) \in A \subseteq U$. The map $y \mapsto (x, y)$ is
continuous and $y_n \to y_0$, so $(x, y_n) \in U$ for all $n$ beyond some $m$, and
then $(x, y_n) \notin V$ for $n \ge m$, so $x \notin G_m$. $\blacksquare$
