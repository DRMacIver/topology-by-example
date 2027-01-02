---
name: 'Cofinal coverage by lists survives ccc forcing'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.covers_extension
---
## Statement

Let $M$ be a countable transitive model of ZFC, let $P$ be a
[forcing poset with the countable chain condition](../glossary/forcing.md)
in $M$, and let $G$ be $P$-generic over $M$.
Put $\kappa=\omega_2^M$ and fix an array $(e_i(j))_{i<\kappa,\ j<\omega}$.
Write $L_i=\{e_i(j):j<\omega\}$.

Suppose that for every $u:\omega\to\kappa$ in $M$ and every
$a<\kappa$, some $i$ with $a<i<\kappa$ satisfies $u[\omega]\subseteq L_i$.
Then the same holds for every $u:\omega\to\kappa$ in $M[G]$.

## Proof

Take $u$ in $M[G]$. Apply the
[covering theorem for countable sections](alpha-bounds-sections.md)
to the relation on $\{0\}\times\kappa$ with sole section $u[\omega]$.
It gives a set $B\subseteq\kappa$ in $M$, countable there, with
$u[\omega]\subseteq B$.

Since $u(0)\in B$, there is a sequence $v:\omega\to\kappa$ in $M$
with range $B$, allowing repetitions. Given $a<\kappa$, choose
$i>a$ as in the hypothesis for $v$. Then
$u[\omega]\subseteq B=v[\omega]\subseteq L_i$. $\blacksquare$
