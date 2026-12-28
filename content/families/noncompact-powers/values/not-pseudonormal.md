---
property: pseudonormal
value: false
status: lean
lean: TopologyByExample.WideDiscrete.not_pseudonormal
lean_proof: 'TopologyByExample.WideDiscrete.not_pseudonormal TopologyByExample.WideDiscrete.noncompact'
---
Put $J=\omega_1$. Take a closed copy of the discrete naturals
in $X$. Since $|J\times J|=\aleph_1$, the space
$\mathbb N^{J\times J}$ embeds as a closed subspace of $X^I$.
Pseudonormality passes to closed subspaces.

Choose a [dense sequence](../../../theorems/power-density-logarithm.md)
$d_n$ in $\mathbb N^J$. Make a matrix $r_n$ whose diagonal is
$d_n$. At $(i,j)$ with $i\ne j$ put $n+1$ if $d_n(i)=d_n(j)$
and zero otherwise. The countable set $F$ of these matrices is
closed. Indeed every diagonal repeats a value somewhere. Fixing
two equal diagonal entries and the corresponding off-diagonal
entry leaves at most one possible member of $F$. The closed set
$G$ of matrices vanishing off the diagonal misses $F$.

In any open neighbourhood $U$ of $F$, choose one basic cylinder
about each $r_n$. The indices involved in their restrictions
form a countable set $S\subset J$. Choose $y\in G$ whose diagonal
is injective on $S$. For a finite list of entries prescribed
by $y$, choose $d_n$ matching the diagonal of $y$ on all indices
in the list that belong to $S$. Wherever the list overlaps the
restrictions of the cylinder about $r_n$, the entries agree,
since no two distinct chosen indices in $S$ have equal values.
The cylinder therefore meets the prescribed neighbourhood of
$y$. Thus $y\in\overline U\cap G$, precluding disjoint open
neighbourhoods of $F$ and $G$. $\blacksquare$
