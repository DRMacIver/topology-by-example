---
name: 'The evaluation map onto the bidual'
order: 5
status: lean
lean: TopologyByExample.Leptin.duality
references:
  - source: galindo-recoder-tkachenko-2010
    locator: 'p. 2 and §3, pp. 4–5'
    note: 'For Leptin’s one-row case with the first uncountable ordinal as column set.'
---
## Statement

Give $\widehat{\widehat Y}$ the compact-open topology.
The evaluation map
$$
E:Y\longrightarrow\widehat{\widehat Y},\qquad E(x)(\chi)=\chi(x)
$$
is a discontinuous bijection. For finite $J$ the bidual is discrete.

## Proof

Evaluation at a fixed array is continuous since a singleton is
compact. The signs separate arrays, proving injectivity.
Let $\Phi\in\widehat{\widehat Y}$. For each $j$ define
$$
x_j=\{i:\Phi(s_{ji})=-1\}.
$$
A character on $\widehat Y$ takes only the values $1,-1$ since
each element of $\widehat Y$ squares to the identity.
The [signs in row $j$](signs.md) converge to the trivial character
along the cofinite filter. Thus $x_j$ is finite by continuity of
$\Phi$. This gives $x\in Y$, and $E(x)=\Phi$ by
[determination on signs](sign-determination.md).

In the bidual, prescribing agreement with $\Phi$ on the compact
set of row signs is open. Use the two compact sign fibres and
disjoint arcs as in the [active row argument](active-rows.md).
This prescribes the whole row $x_j$. For finite $J$ the
intersection over all rows isolates $\Phi$. Yet in $Y$ no
neighbourhood of zero forces even a single whole row to be zero,
since some column is untested. Hence $E$ is discontinuous. $\blacksquare$
