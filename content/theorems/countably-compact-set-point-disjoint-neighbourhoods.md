---
name: A countably compact set and a point with a countable neighbourhood base, separated from each point of the set, have disjoint neighbourhoods
kind: general
status: lean
lean: IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint
concerns:
  properties: [first-countable, countably-compact, regular]
---
## Statement

Let $X$ be a space, $x \in X$ a point with a countable neighbourhood base, and
$K \subseteq X$ a set such that every sequence in $K$ has a cluster point in $K$.
Suppose that $x$ and each point $y \in K$ have disjoint neighbourhoods. Then $x$
and $K$ have disjoint neighbourhoods: there are disjoint open sets $U \ni x$ and
$V \supseteq K$.

## Proof

Choose open neighbourhoods $W_0 \supseteq W_1 \supseteq \cdots$ of $x$ forming a
neighbourhood base (intersect the first $n + 1$ members of a countable
neighbourhood base and take interiors). It suffices to find $n$ with
$\overline{W_n} \cap K = \emptyset$: then $U = W_n$ and
$V = X \setminus \overline{W_n}$ are as required.

Suppose instead that every $\overline{W_n}$ meets $K$, and choose
$y_n \in \overline{W_n} \cap K$. Some point $z \in K$ is a cluster point of
$(y_n)$. By hypothesis there are disjoint neighbourhoods of $x$ and $z$; the first
contains some $W_m$, and the interior $G$ of the second is an open set containing
$z$ and disjoint from $W_m$. Since $G$ is open, it is also disjoint from
$\overline{W_m}$, and so from $\overline{W_n}$ for every $n \ge m$. But $z$ is a
cluster point of $(y_n)$, so $y_n \in G$ for some $n \ge m$, while
$y_n \in \overline{W_n}$. This is a contradiction. $\blacksquare$

The hypothesis forces $x \notin K$, since $x$ and $x$ have no disjoint
neighbourhoods. In a Hausdorff space it says exactly that $x \notin K$.
