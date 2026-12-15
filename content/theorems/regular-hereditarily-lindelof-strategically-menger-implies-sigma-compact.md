---
name: A space that is regular and is hereditarily Lindelöf and is strategically Menger is σ-compact
kind: implication
hypotheses:
- regular
- hereditarily-lindelof
- strategically-menger
conclusion: sigma-compact
status: lean
lean: TopologyByExample.ForbiddenTriples.k8_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k8_1 _ _ inferInstance inferInstance h3 hn)
---
## Statement

If a space $X$ [is regular](../properties/regular.md), [is hereditarily Lindelöf](../properties/hereditarily-lindelof.md), and [is strategically Menger](../properties/strategically-menger.md), then $X$ [is σ-compact](../properties/sigma-compact.md).

## Proof

If $X$ is empty, it is compact. Otherwise fix a winning strategy for the
second player in the Menger game. We associate a compact set to each
finite history and show that countably many of these compact sets cover $X$.

*Compact sets from the strategy.* For a finite sequence $s$ of covers
already played, let $R(s,\mathcal U)$ be the union of the finitely many
sets selected by the strategy when the next cover is $\mathcal U$.
Put
$$
K_s=\bigcap_{\mathcal U}\overline{R(s,\mathcal U)},
$$
where $\mathcal U$ ranges over all open covers of $X$.

To prove compactness, take a cover of $K_s$ by open sets of $X$. Adjoin
$X\setminus K_s$, which is open, to obtain a cover of $X$. By
[regularity](../properties/regular.md) each point has an open neighbourhood
whose closure lies in a member of this enlarged cover. Play the cover
$\mathcal U$ of all these neighbourhoods after $s$. The closures of
the finitely many selected neighbourhoods cover $K_s$, since their union
is $\overline{R(s,\mathcal U)}$. Take one member of the enlarged cover
containing each such closure. Discarding $X\setminus K_s$ leaves a finite
subcover of $K_s$.

*A countable tree of histories.* Start with the empty history. At each
history $s$, the sets $X\setminus\overline{R(s,\mathcal U)}$ cover
$X\setminus K_s$. This subspace is Lindelöf, so countably many of these
sets suffice. Retain as children of $s$ the histories obtained by playing
one of the corresponding covers $\mathcal U$. Each level of the tree is
countable by induction, so the tree is countable.

If a point $x$ belonged to none of the $K_s$ on this tree, then at every
history in the tree some retained move would give a response missing
$x$. Following such moves would give a play in which the strategy loses.
Thus the compact sets on the tree cover $X$. $\blacksquare$
