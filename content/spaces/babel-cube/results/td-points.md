---
name: The $T_D$ points
status: lean
lean: TopologyByExample.BabelCube.isLocallyClosed_singleton_iff
order: 12
---
## Statement

For a point $x \in \mathcal{B}$, the singleton $\{x\}$ is locally closed if and only if, for all
but finitely many $X \in \mathcal{F}$, the coordinate $x_X$ is a closed point of $X$.

A set is *locally closed* if it is the intersection of an open set and a closed set.

## Proof

For a point $a$ of a finite space $X$ let $N_a$ be its smallest open neighbourhood, the
intersection of its finitely many open neighbourhoods. If $X$ is T₀ then
$N_a \cap \overline{\{a\}} = \{a\}$: a point $b$ of the intersection lies in every open set
containing $a$, and $a$ lies in every open set containing $b$, since $b \in \overline{\{a\}}$; so
$a$ and $b$ have the same open neighbourhoods, and $b = a$. In the product, the closure of $\{x\}$
is $\prod_{X} \overline{\{x_X\}}$.

*If $x_X$ is a closed point for every $X$ outside a finite set $E$.* Let
$U = \{y : y_X \in N_{x_X} \text{ for } X \in E\}$, an open set containing $x$. A point
$y \in U \cap \overline{\{x\}}$ has $y_X \in N_{x_X} \cap \overline{\{x_X\}} = \{x_X\}$ for
$X \in E$, and $y_X \in \overline{\{x_X\}} = \{x_X\}$ for $X \notin E$. So
$\{x\} = U \cap \overline{\{x\}}$ is locally closed.

*If $x_X$ is not a closed point for infinitely many $X$.* Suppose that $\{x\} = U \cap F$ with
$U$ open and $F$ closed; then $\overline{\{x\}} \subseteq F$, so
$U \cap \overline{\{x\}} = \{x\}$. The open set $U$ contains a basic open set around $x$ that
restricts only the coordinates in a finite set $E$. Choose $X \notin E$ such that $x_X$ is not
closed, and a point $d \in \overline{\{x_X\}}$ with $d \neq x_X$. The point $y$ that agrees with
$x$ except for $y_X = d$ lies in the basic open set, so in $U$, and in
$\prod_{X'} \overline{\{x_{X'}\}} = \overline{\{x\}}$, but $y \neq x$. This contradiction shows
that $\{x\}$ is not locally closed. $\blacksquare$

Every nonempty finite T₀ space $X$ has a closed point: choose $a \in X$ with $\overline{\{a\}}$
minimal under inclusion; for $b \in \overline{\{a\}}$ minimality gives
$\overline{\{b\}} = \overline{\{a\}}$, so $a$ and $b$ have the same open neighbourhoods and
$b = a$. So some points of $\mathcal{B}$ have all their coordinates closed, and their singletons
are locally closed, while the singletons of [some other points are not](../t-d.md).
