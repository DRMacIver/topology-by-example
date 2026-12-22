---
name: Paracompact hereditarily Lindelöf strategically Menger spaces are σ-compact
kind: implication
hypotheses: [strategically-menger, paracompact, hereditarily-lindelof]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.SatE.sigmaCompact_of_paracompact_hereditarilyLindelof_strategicallyMenger
---
## Statement

Every [paracompact](../properties/paracompact.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[strategically Menger](../properties/strategically-menger.md) space
is [σ-compact](../properties/sigma-compact.md).

## Proof

Fix a winning strategy for the second player. After each finite
history $h$ of covers, let $R(h,\mathcal U)$ be the union of the
finitely many sets selected in response to the next cover $\mathcal U$.
Form the closed set
$$K_h=\bigcap_{\mathcal U}\overline{R(h,\mathcal U)}.$$

To see that $K_h$ is compact, cover it by open sets of $X$, add
$X\setminus K_h$ and take a locally finite open refinement covering
$X$. Play as $\mathcal U$ the family of all open sets meeting only
finitely many members of the refinement. This is a cover, and the
response meets only finitely many members. Every member meeting $K_h$
meets the response, since it is open. Hence finitely many members
of the original cover suffice.

The complements of the response closures cover $X\setminus K_h$,
which is Lindelöf. Choose countably many next covers whose response
closures still intersect in $K_h$. Starting at the empty history and
retaining these choices at each step gives a countable tree of finite
histories. Their compact sets cover $X$, since a point outside all
of them would allow the first player to choose at every step a cover
whose response misses that point, defeating the strategy. $\blacksquare$
