---
name: 'Density in the ambient real product'
order: 8
status: lean
lean: TopologyByExample.PengWuPowers.Blocks.dense_rows
---
## Statement

For any choice of the blocks the row arrays of $G_n^k$ are dense
in $(\mathbb R^k)^{\omega_1}$.

## Proof

To hit a basic open set select the first column $w$ of a block
beyond all the finitely many prescribed rows. All its entries on
these rows are nonzero. For each of the $k$ factors divide the
target values there by the corresponding entries of $w$. By
[density of the coefficient group](coefficients.md) we can choose
$c_i\in D$ close enough to the resulting values that
$(c_1 w,\ldots,c_k w)$ hits the open set. $\blacksquare$
