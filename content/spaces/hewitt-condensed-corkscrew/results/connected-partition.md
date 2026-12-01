---
name: A partition into two strongly connected subspaces
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.exists_partition_stronglyConnected
order: 70
---
## Statement

The space $X$ can be partitioned into two strongly connected
subspaces, each containing at least two points.

## Proof

Colour the copy indices red and blue so as to arrange the following:
for every $x,y\in X$ and either colour $c$, there is a point $z$ whose
own copy index, $\Gamma(x,z)$ and $\Gamma(y,z)$ all have colour $c$.

To construct the colouring, fix one ordinary point $z_j$ in each copy
$j$ and enumerate the pairs $(x,y)$ in order type $\omega_1$. At each
stage only countably many indices have been coloured. For a given pair
choose $j$ so that $j,\Gamma(x,z_j),\Gamma(y,z_j)$ all avoid the indices
used thus far. This is possible since each of the three functions of $j$
is injective. Colour these indices red. Repeat the choice avoiding the
newly used indices as well, and colour the second triple blue. After
all stages, assign any remaining indices blue.

For each colour take the ordinary points of all copies with that
colour. Given $x,y$ in this part, choose $z$ as above. The entire map
$q_{\Gamma(x,z)}$ has image in the part, since all its ordinary points
have the chosen colour and its attached points are $x,z$. The same holds
for $q_{\Gamma(y,z)}$. A continuous real function on the part has equal
values at $x,z$ and at $y,z$ by the [equal-end property](../../tychonoff-corkscrew/results/ideal-values.md).
It is therefore constant. Each colour has a copy index and hence contains
at least two ordinary points. $\blacksquare$
