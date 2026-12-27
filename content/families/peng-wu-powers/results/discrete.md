---
name: 'A closed discrete family of blocks'
order: 5
status: lean
lean: TopologyByExample.PengWuPowers.Blocks.closed_points
---
## Statement

In $G_n^{n+1}$ let
$d_\xi=(w_{b_{\xi,0}},\ldots,w_{b_{\xi,n}})$. Every subset of
this family is closed.

## Proof

At row $a_\xi$ some entry of $d_\xi$ is at least $1$ and all
earlier tuples vanish. Thus the tuples are distinct.

Fix a nonzero tuple $x$. Combine repeated columns in its expression
and discard zero coefficient vectors. Let $b$ be the largest remaining
column and $\xi$ its block. At the maximum of $a_\xi$ and all smaller
column indices in this expression, $x$ has nonzero value. Indeed
only $b$ contributes there, its entry is nonzero and
[evaluation is injective](coefficients.md) on $D$. The open condition
of being nonzero at this row excludes all $d_\eta$ with $\eta<\xi$.

At $a_{\xi+1}$ the tuple $x$ vanishes. Requiring all entries there
to be less than $1$ excludes all $d_\eta$ with $\eta>\xi$ by
[the choice of blocks](blocks.md). For the zero tuple use this
test at $a_0$ to exclude every block. Thus each point has a
neighbourhood meeting at most one block tuple. Singletons are
closed, so every subfamily is closed. $\blacksquare$
