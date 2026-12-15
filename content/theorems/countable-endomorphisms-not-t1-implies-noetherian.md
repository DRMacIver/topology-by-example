---
name: A space with countably many continuous self-maps is T₁ or Noetherian
kind: implication
hypotheses: [countable-endomorphisms, ~t1]
conclusion: noetherian
status: lean
lean: TopologyByExample.CountableEndomorphisms.noetherian
---
## Statement

If a space with [countably many continuous self-maps](../properties/countable-endomorphisms.md)
fails the $T_1$ axiom, it is [Noetherian](../properties/noetherian.md).

## Proof

Write $a\succeq b$ if $b\in\overline{\{a\}}$, so every open set
containing $b$ contains $a$. There are distinct $a\succeq b$ since
$X$ fails $T_1$. For every open set $U$ the map taking value $a$ on $U$
and $b$ elsewhere is continuous. Thus there are only countably many
open sets.

Suppose $U_0\subsetneq U_1\subsetneq\cdots$ are open. Choose
$x_n\in U_{n+1}\setminus U_n$. For $i<j$ we have $x_j\not\succeq x_i$,
as witnessed by $U_j$. By the infinite Ramsey theorem, pass to a
subsequence on which either no two terms are comparable or
$x_i\succeq x_j$ whenever $i<j$.

*Incomparable terms.* Each term has a neighbourhood missing every later
term, inherited from the original sequence. Remove the closures of the
finitely many preceding terms to isolate it in the subsequence. The
resulting infinite discrete subspace would give uncountably many
distinct traces of open sets.

*Comparable terms.* Renumber the subsequence as $x_0,x_1,\ldots$ and
put $V_n=X\setminus\overline{\{x_{n+1}\}}$. These open sets increase,
and $x_n$ belongs to $V_n$ and to no earlier $V_j$. Choose independently
$m_n\in\{2n,2n+1\}$. Send each point in the union to $x_{m_n}$ for the
first $n$ with the point in $V_n$. If any points remain, choose one of
them, $p$, and send all of them to $p$.

An open set containing $p$, when $p$ exists, contains all the $x_i$.
For any other open set $W$ the indices with $x_{m_n}\in W$ form an
initial segment, so its preimage is the union of the corresponding
$V_n$. These maps are therefore continuous, and their values at $x_n$
recover all the choices. This again contradicts countability.
$\blacksquare$
