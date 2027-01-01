---
name: 'Preserving convergence on almost disjoint copies of the natural numbers'
kind: general
concerns:
  properties: [full-transversal-dichotomy, countably-infinite]
status: lean
lean: TopologyByExample.Alpha.Transversal.Reduction.Branches.converges_code_iff
---
## Statement

Fix topologies $\tau_i$ on $\mathbb N$ for $i\in I$ and
$a\in\mathbb N$. For each $i$ let $e_i$ inject $\mathbb N$ into
the positive integers. Call its range $B_i$ a *branch*. Assume
that $B_i\cap B_j$ is finite whenever $i\ne j$.

A set *converges* to a point if every neighbourhood of the point
contains all but finitely many members of the set. Prescribe the
family
$$
 \mathcal P=\{e_i[A]\mid i\in I,\ A\to_{\tau_i}a\}.
$$
Give $\mathbb N$ the topology in which positive integers are
isolated and a set containing $0$ is open if it contains all but
finitely many members of each set in $\mathcal P$. Denote the
resulting space by $Z$.

For every $i\in I$ and $A\subseteq\mathbb N$,
$$
 e_i[A]\to 0\text{ in }Z
 \quad\Longleftrightarrow\quad A\to_{\tau_i}a.
$$

## Proof

The rule at $0$ is preserved by enlargement and finite intersection,
so it gives a topology.

*From $\tau_i$ to $Z$.* When $A\to_{\tau_i}a$, the set $e_i[A]$
belongs to $\mathcal P$. Every neighbourhood of $0$ therefore
contains all but finitely many of its points.

*From $Z$ to $\tau_i$.* Define $p_i:\mathbb N\to\mathbb N$ by
$p_i(e_i(n))=n$ and $p_i(m)=a$ for $m\notin B_i$. In particular
$p_i(0)=a$. For a $\tau_i$-neighbourhood $U$ of $a$, the set
$p_i^{-1}(U)$ is open in $Z$. It contains almost all of each
prescribed set from branch $i$ by convergence in $\tau_i$.
On each other branch it can miss only points of the finite
intersection with $B_i$.

If $e_i[A]\to 0$, only finitely many points of $e_i[A]$ lie
outside $p_i^{-1}(U)$. These points are precisely $e_i[A\setminus U]$.
Injectivity makes $A\setminus U$ finite. $\blacksquare$

## Testing a finite union of branches

Let $\sigma_i$ be the topology [induced](transversal-row-lift.md)
by $p_i$ from $\tau_i$. The preceding neighbourhood calculation
shows that any set converging to $0$ in $Z$ also converges to $0$
in $\sigma_i$.

Conversely, suppose $S\to 0$ in $\sigma_i$ for every $i$ in a
finite set $F$. For $i\in F$ the same inverse image calculation
gives $e_i^{-1}(S)\to_{\tau_i}a$. Hence $S\cap B_i$ converges
to $0$ in $Z$. A finite union of these sets still converges to
$0$, so
$$
 S\cap\bigcup_{i\in F}B_i\longrightarrow 0
 \quad\text{in } Z.
$$
This includes the empty union. $\blacksquare$
