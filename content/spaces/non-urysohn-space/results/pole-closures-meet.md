---
name: The closures of neighbourhoods of the two poles meet
status: lean
lean: TopologyByExample.NonUrysohn.closure_inter_closure_nonempty
order: 1
---
## Statement

If $S$ is a neighbourhood of $a$ and $T$ a neighbourhood of $b$, then
$\overline{S} \cap \overline{T}$ is nonempty.

## Proof

Choose $N$ and $N'$ with $A_N \subseteq S$ and $B_{N'} \subseteq T$, and let
$n = \max(N, N')$. Every basic neighbourhood $C_{n,M}$ of $c_n$ contains
$x_{n,M} \in A_N$ and $y_{n,M} \in B_{N'}$. So $c_n$ lies in $\overline{A_N}$ and
in $\overline{B_{N'}}$, and hence in $\overline{S} \cap \overline{T}$.
$\blacksquare$
