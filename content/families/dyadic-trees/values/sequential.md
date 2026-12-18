---
property: sequential
value: true
when: [cofinite]
status: lean
lean: instance
lean_proof: 'by subst F; infer_instance'
---
Let $S$ be sequentially closed. If $p$ is outside $S$ then some
$T_N$ misses $S$, since otherwise choosing a point of $S$ in each
$T_N$ gives a sequence converging to $p$.

At any $(s,n)$ outside $S$, only finitely many labels can have a child
in $S$. Otherwise choose one such child for each of an increasing
sequence of labels. Every open neighbourhood of $(s,n)$ contains
all three children for all sufficiently large labels, so this sequence
converges to $(s,n)$. Thus the complement of $S$ is open. $\blacksquare$
