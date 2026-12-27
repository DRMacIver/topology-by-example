---
name: 'Inclusion determines the mark up to sign'
status: lean
lean: TopologyByExample.frontier_markedMandelbrotSet_subset_iff
order: 3
---
## Statement

For any two marks $z,w$,
$$
 \partial M_z\subseteq M_w\quad\Longleftrightarrow\quad z=w\text{ or }z=-w.
$$

## Proof

After a single step the two orbits start at the monic linear
polynomials $c+z^2$ and $c+w^2$. Apply
[polynomial rigidity](../../../theorems/polynomial-locus-rigidity.md)
with $d=2$ and $P(c)=Q(c)=c$. The boundary inclusion gives
$z^2=w^2$. Conversely this equality makes the orbits agree from the
first step. Thus in this case $M_z=M_w$. Since $M_z$ is closed,
any inclusion $M_z\subseteq M_w$ already gives the boundary inclusion
and hence equality. $\blacksquare$
