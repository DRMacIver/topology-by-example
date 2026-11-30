---
name: Neighbourhoods
status: lean
lean: TopologyByExample.AlexandroffDuplicate.isOpen_singleton_outer_and_mem_nhds_inner_iff
order: 1
---
## Statement

Every point of the outer circle is open. A set $S \subseteq X$ is a neighbourhood of a point
$p \in C_1$ iff there is a neighbourhood $W$ of $p$ in $C_1$ such that $S$ contains every point of
$W \cup \rho(W)$ other than $\rho(p)$.

## Proof

The singleton $\{(y, 1)\}$ is one of the generating open sets. For $p \in C_1$, a set $S$ containing
the points of $W \cup \rho(W)$ other than $\rho(p)$, for a neighbourhood $W$ of $p$, contains
$(U \times \{0, 1\}) \cap (X \setminus \{\rho(p)\})$ for an open $U \ni p$ inside $W$, an open set
containing $p$; so $S$ is a neighbourhood of $p$.

Conversely, the finite intersections of generating sets containing $p$ form a base of
neighbourhoods of $p$. A generating set containing $p$ is $U \times \{0, 1\}$ with $U \ni p$ open,
or the complement of a singleton $\{\rho(z)\}$; it is never an outer singleton. If $z = p$ the
complement of $\{\rho(p)\}$ is allowed for in the description; if $z \ne p$, then $W = C_1 \setminus
\{z\}$ is a neighbourhood of $p$, since points of $C_1$ are closed, and every point over $W$ lies
outside $\{\rho(z)\}$. So a finite intersection of generating sets containing $p$ contains the
points over the intersection of finitely many neighbourhoods of $p$, other than $\rho(p)$.
$\blacksquare$
