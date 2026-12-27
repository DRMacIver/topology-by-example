---
name: 'Tightness and cellularity'
order: 17
status: lean
lean: TopologyByExample.Leptin.counts
---
## Statement

The tightness and cellularity of $Y$ are both $\aleph_1$.

## Proof

*Lower bounds.* For each $i\in I$ take the array with column $i$
occupied in every row and all other cells empty. The zero array
lies in their closure, since every basic neighbourhood leaves some
column untested. A countable subfamily misses a neighbourhood
testing its columns in a fixed row.

For cellularity choose $\aleph_1$ columns ordered in type $\omega_1$
in one row. For each $\alpha<\omega_1$ require that column $\alpha$
be the first occupied column among them. These conditions give
pairwise disjoint nonempty open sets.

*Upper bound for tightness.* Suppose $x$ is in the closure of a set
of arrays $x^d$. In the [representative lemma](representatives.md)
take $L_d$ to include all columns occupied by $x$ or by $x^d$.
These sets are countable. Each neighbourhood $W(x,R,A)$ contains
some $x^d$. Match it on $R\times(A\cap M)$ by a representative
$x^e$. Both $x$ and $x^e$ vanish outside $M$, so $x^e$ belongs
to the neighbourhood. If there are any arrays, there is at least one
representative, ensuring that $M$ contains the columns of $x$.

*Upper bound for cellularity.* Given a disjoint family of nonempty
opens, choose a basic set $W(x^d,R_d,L_d)$ in each.
Apply the same lemma. For each $d$ choose $e$ matching $x^d$
on $R_d\times(L_d\cap M)$. Use $x^e$ on $M$ and $x^d$ elsewhere.
This array still has finite rows and lies in both basic sets, so
$d=e$. Thus every index was chosen. $\blacksquare$
