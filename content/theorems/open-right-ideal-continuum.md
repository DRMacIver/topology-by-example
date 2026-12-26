---
name: Approaching a unit through an open right ideal
kind: general
concerns:
  properties: [compact, connected, first-countable]
status: lean
lean: TopologyByExample.UnstablePoint.connected_right_ideal
---
## Statement

Let $M$ have a continuous multiplication and a two-sided unit $e$
with a countable neighbourhood base. An *open right ideal* is an
open subset $A$ of $M$ with $xy\in A$ whenever $x\in A$ and $y\in M$.

Suppose every neighbourhood of $e$ contains a compact connected set
through $e$ meeting $A$. Then some connected $P\subseteq A$ satisfies
$e\in\overline P$ and $P\cup\{e\}$ is compact.

## Proof

Take a decreasing neighbourhood base $(U_n)$ at $e$. Choose compact
connected sets $K_n\subseteq U_n$ with $e\in K_n$ and points
$f_n\in K_n\cap A$. At each step require also $K_{n+1}f_n\subseteq A$.
This is possible since $\{x:xf_n\in A\}$ is a neighbourhood of $e$.

Put
$$
B_n=K_{n+1}f_n\ \cup\ f_{n+1}K_n.
$$
Both sets lie in $A$, the first by construction and the second by
the right ideal property. They are compact and connected and have
$f_{n+1}f_n$ in common. Their union contains both $f_n$ and $f_{n+1}$.

Thus $P=\bigcup_n B_n$ is connected. By continuity at $(e,e)$,
every neighbourhood of $e$ contains all but finitely many $B_n$.
In particular $e\in\overline P$. In any open cover of $P\cup\{e\}$,
one member covers the tail, leaving only finitely many compact sets
to cover. $\blacksquare$
