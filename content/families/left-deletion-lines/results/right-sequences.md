---
name: 'Approach by sequences from above'
order: 4
status: lean
lean: TopologyByExample.LeftDeletion.Line.from_right
---
## Statement

For every $x$ there is a sequence of points strictly above $x$
converging to $x$ in $X_{\mathcal I}$.

## Proof

Choose an ordinary decreasing sequence with limit $x$ and all terms
strictly larger than $x$. It eventually lies in every $[x,b)$ with
$b>x$, so the [right-hand neighbourhood condition](neighbourhoods.md)
gives convergence in the refinement. $\blacksquare$
