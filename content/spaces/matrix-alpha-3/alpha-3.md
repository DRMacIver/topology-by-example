---
value: true
status: lean
lean: TopologyByExample.Alpha.Matrix.three_yes
lean_proof: TopologyByExample.Alpha.Matrix.three_yes required_pos_ch
---
Consider infinite sets $S_i$. If infinitely many have finite
intersection with each row, take from each such $S_i$ its points on
rows with index at least $i$. Their union meets each row finitely and
each selected $S_i$ infinitely.

Otherwise, for each of the infinitely many remaining $S_i$ pick an
index $n_i$ with $S_i\cap R_{n_i}$ infinite. There is a set $K$ of row
indices outside the ultrafilter containing $n_i$ for infinitely many
$i$. If the range of the indices is finite, take that range. If it is
infinite, split it into two infinite parts and take one outside the
ultrafilter. Restricting $\bigcup_i S_i$ to the rows indexed by $K$
gives the required amalgamation in the ideal.

Under the continuum hypothesis, the
[matrix separation theorem](../../families/alpha-matrices/results/separation.md)
gives a convergent amalgamation of the required kind. $\blacksquare$
