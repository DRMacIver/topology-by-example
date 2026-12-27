---
name: 'Products of free groups as quotients'
status: lean
lean: TopologyByExample.escape_free_quotients
order: 50
---
## Statement

For every $k\ge0$ and every base point, $\pi_1(\mathcal E)$ maps
onto the direct product of $k$ copies of the free group $F_2$.

## Proof

The empty product is trivial. For $k\ge1$ use the sums $p_0,\ldots,p_{k-1}$ as maps to the
[twice-punctured plane](../../twice-punctured-plane/results/fundamental-group.md).
For the $n$th sum prescribe $z_n=R$ and $c=p-R^2-R$ using
the continuous radius from the [chord construction](chords.md).
Then $\operatorname{Re}c<0$. Taking $n$ inverse steps by the
principal branch $w\mapsto\sqrt{w-c}$ stays in the right half-plane.
The resulting orbit escapes and $p_n=p$. Each earlier sum lies
in that half-plane, so the section acts trivially on each earlier
fundamental group.

At the chosen base point, join to the section by a path. Conjugation
along its projections preserves surjectivity on the chosen factor
and triviality on earlier factors. Prescribe the factors successively,
multiplying at each stage by a loop that corrects the next coordinate. $\blacksquare$
