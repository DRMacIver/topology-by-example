---
value: true
status: lean
lean: TopologyByExample.PointGames.sigma_proximal
---
Use the uniformity inherited from the product. For every $x\in G$ choose
increasing finite sets $F_n(x)$ whose union is its support. Before the
point player chooses $x_n$, put
$$
S_n=\bigcup_{k<n}F_n(x_k)
$$
and play the entourage requiring two points to differ by less than
$1/(n+1)$ at each coordinate in $S_n$.

If the resulting balls have empty intersection the entourage player wins.
Otherwise take $z$ in their intersection. Define $y$ to agree with $z$ on
the union of the supports of all $x_k$ and to vanish elsewhere. Then
$y\in G$. Each coordinate in this union belongs to $S_n$ for all
sufficiently large $n$, so $x_n$ converges to $y$ there. Outside the
union all the values are zero. Coordinatewise convergence is convergence
in the product, so the entourage player wins in this case too.
$\blacksquare$
