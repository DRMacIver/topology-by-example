---
name: Collapsing locally finite families independently
kind: general
concerns: {properties: [countable-endomorphisms]}
status: lean
lean: TopologyByExample.CutPointSpace.collapse_subfamilies
---
## Statement

Let $U_n$ be nonempty open sets in a space $X$ and let $q_n\notin U_n$
for $n\in\mathbb N$. Suppose the sets $K_n=U_n\cup\{q_n\}$ are closed,
pairwise disjoint and locally finite. Then there is an injection from
$\mathcal P(\mathbb N)$ into the continuous self-maps of $X$.

## Proof

For $S\subseteq\mathbb N$, define $f_S$ to carry each $U_n$ with
$n\in S$ to $q_n$ and to fix the remaining points. For every closed
set $C\subseteq X$,
$$
f_S^{-1}(C)=
\left(C\setminus\bigcup_{n\in S}U_n\right)
\cup\bigcup_{\substack{n\in S\\q_n\in C}}K_n.
$$
The first set is closed because the $U_n$ are open. The second is
closed by local finiteness. Thus $f_S$ is continuous. Its values
on any one point of each $U_n$ recover $S$, since $q_n\notin U_n$.
$\blacksquare$
