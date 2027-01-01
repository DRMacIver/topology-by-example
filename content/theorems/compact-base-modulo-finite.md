---
name: "A neighbourhood base modulo finite sets from a compact set"
kind: general
concerns:
  properties: [compact, pointwise-countable-type, alpha-1]
status: lean
lean: TopologyByExample.Alpha.baseModFinite_of_compact
---
## Statement

An *outer base* for $K\subseteq X$ is a family of neighbourhoods of
$K$ such that every neighbourhood of $K$ contains a member of the family.

Let $x$ belong to a compact $K\subseteq X$ with an outer base of size
at most an infinite cardinal $\kappa$. Suppose $(F_i)_{i\in I}$ is a
family of closed neighbourhoods of $x$ with $|I|\le\kappa$ and
$$
K\cap X'\cap\bigcap_{i\in I}F_i\subseteq\{x\},
$$
where $X'$ is the set of nonisolated points of $X$. Then $x$ has a
[neighbourhood base modulo finite sets](base-modulo-finite-alpha-1.md)
of size at most $\kappa$.

## Proof

Let $\mathcal B$ be the given outer base. Use the neighbourhoods
$$
B\cap F_J,\qquad B\in\mathcal B,\qquad
F_J=\bigcap_{i\in J}F_i
$$
for finite $J\subseteq I$, with $F_\varnothing=X$. There are at most
$\kappa$ such neighbourhoods since $\kappa$ is infinite.

Fix an open neighbourhood $U$ of $x$. The set $X'$ is closed since
each isolated point is open. Hence $(K\cap X')\setminus U$ is compact.
The sets $X\setminus F_i$ cover it. Choose finitely many that suffice,
with index set $J$. The compact set
$$
E=(K\cap F_J)\setminus U
$$
consists entirely of isolated points of $X$. Their singletons form
an open cover of $E$, so $E$ is finite and open.

Now $(X\setminus F_J)\cup U\cup E$ is an open neighbourhood of $K$.
Choose $B\in\mathcal B$ inside it. Then $(B\cap F_J)\setminus U$
is contained in $E$. This suffices since every neighbourhood of $x$
contains an open one. $\blacksquare$
