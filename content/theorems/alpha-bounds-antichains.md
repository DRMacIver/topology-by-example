---
name: 'Closing one list under the supports of a family of antichains'
kind: general
status: lean
lean: TopologyByExample.Forcing.RowBounds.System.Codes.exists_closed
---
## Statement

Let $M$ be a transitive model of ZFC, $\kappa=\omega_2^M$ and
$e:\kappa\times\omega\to\kappa$ a map in $M$.
Write $L_i=e_i[\omega]$ and put
$X=\omega\times[\kappa]^{<\omega}$.

Consider a family $F$ in $M$ assigning an
[antichain](../glossary/forcing.md) $F(t,a)$ of the
[comparison forcing](alpha-bounds-forcing.md) $P(e)$ to each
$(t,a)\in X\times\omega$. Call $i<\kappa$ *closed for $F$* if
$\omega\subseteq L_i$, $i\notin L_i$, and
$$
 \operatorname{supp}p\subseteq L_i
 \quad\text{whenever}\quad
 n,a<\omega,\quad A\in[L_i]^{<\omega},\quad p\in F((n,A),a).
$$

If $e$ has the [closure property](alpha-bounds-closure.md)
in $M$, then some index $i$ is closed for $F$.

## Proof

Work in $M$. For $t\in X$ put
$$
 R_t=\bigcup_{a<\omega}\ \bigcup_{p\in F(t,a)}
          \operatorname{supp}p.
$$
Each antichain is countable by the
[countable chain condition](alpha-bounds-ccc.md). Each support
is finite, so $R_t$ is a countable subset of $\kappa$.
The relation $s\in R_t$ is definable from $F$.

The closure property supplies $i$ with $\omega\subseteq L_i$ and
$i\notin L_i$ such that $R_{(n,A)}\subseteq L_i$ for every $n$
and every finite $A\subseteq L_i$. This includes the supports for
all possible $a$ at once. $\blacksquare$
