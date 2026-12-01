---
name: Locally finite open families in pseudocompact spaces
kind: general
status: lean
lean: TopologyByExample.finite_nonempty_locallyFinite_open
---
## Statement

Let $X$ be completely regular and pseudocompact, and let $(U_i)_{i\in I}$ be a locally finite indexed family of open subsets of $X$. Only finitely many indices $i$ have $U_i\ne\varnothing$.

## Proof

Otherwise choose distinct indices $i_n$ and points $x_n\in U_{i_n}$. Complete regularity gives continuous functions $f_n:X\to[0,n]$ with $f_n(x_n)=n$ and $f_n=0$ outside $U_{i_n}$. Local finiteness of their supports makes $\sum_n f_n$ continuous. All summands are nonnegative, so its value at $x_n$ is at least $n$, contradicting pseudocompactness. $\blacksquare$
