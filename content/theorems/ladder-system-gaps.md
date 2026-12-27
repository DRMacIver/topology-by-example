---
name: 'Separating bounded sets of tips by induction'
kind: general
concerns:
  properties: [metrizable]
status: lean
lean: TopologyByExample.LadderSystems.Ladders.separates_of_gaps
---
## Statement

For [ordinal ladders](ladder-system-ordinals.md) on $S\subseteq\Gamma$
suppose that for each $\gamma<\Gamma$ there is a cofinal
$C\subseteq\gamma$ with the following property. For all but finitely
many $\alpha\in S\cap\gamma$, some $b_\alpha<\alpha$ satisfies
$C\cap(b_\alpha,\alpha)=\varnothing$.
Then for every $\gamma<\Gamma$ the tips indexed by $\alpha\le\gamma$
admit pairwise disjoint tails.

## Proof

Argue by induction on $\gamma$. Set aside the finitely many
exceptional tips and $p_\gamma$ if present. For each of the other
tips below $\gamma$ put
$$
c_\alpha=\min\{c\in C:\alpha\le c\}.
$$
By induction we have, for each $c\in C$, a cutoff separating the
tips up to and including $c$. At $\alpha$ use the cutoff for
$c_\alpha$, increasing it if necessary to keep only nodes whose
first coordinate exceeds $b_\alpha$.

Suppose the chosen tails at $\alpha$ and $\beta$ meet at a node
with first coordinate $\xi$. Then
$b_\alpha<\xi<\beta\le c_\beta$. The gap below $\alpha$
forces $\alpha\le c_\beta$, so $c_\alpha\le c_\beta$.
Interchanging the two tips gives equality. Both tails were chosen
using the cutoff for this same bound, hence $\alpha=\beta$.
Now [adjoin the omitted tips](../families/ladder-systems/results/insert.md). $\blacksquare$
