---
name: Countable spread gives almost hereditary Lindelöfness under PFA
kind: implication
hypotheses: [countable-spread]
conclusion: almost-hereditarily-lindelof
axioms: [pfa]
status: lean
lean: TopologyByExample.NoS.pfa_almostHereditarilyLindelof
lean_proof: "TopologyByExample.NoS.pfa_almostHereditarilyLindelof (TopologyByExample.SetTheory.PFAFor.base a1)"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every space of
[countable spread](../properties/countable-spread.md) is
[almost hereditarily Lindelöf](../properties/almost-hereditarily-lindelof.md).

## Proof

Suppose no countable subfamily of an open family has closures covering
the union. For $i<\omega_1$ choose a member $V_i$ and a point $x_i\in V_i$
outside all earlier closures. Let $F_i$ be finite subsets of $\omega_1$
with each finite set occurring uncountably often. Put
$$
 W_i=\overline{V_i\setminus
      \bigcup_{j\in F_i,\,j<i}\overline{V_j}},
 \qquad U_i=\{j:x_j\in W_i\}.
$$
Each $W_i$ is a closed neighbourhood of $x_i$ missing all later points.
For $j\in F_i$ with $j<i$, the open set $V_j$ misses the set whose closure
defines $W_i$. Hence $W_i$ misses $x_j$ too.

This gives the two conditions of the
[free set argument for regular spaces](pfa-regular-spread-hereditarily-lindelof.md).
Arbitrarily late $U_i$ miss any prescribed finite set. Moreover, each
uncountable set of indices has a countable subset escaping every finite
union of the $U_i$. Otherwise we could recursively choose $\omega_1$
points from it, each above the indices of finitely many $W_i$ covering
all its predecessors and above every earlier choice. Each point would
then be isolated among the chosen points by the interior of its own
closed neighbourhood minus that finite union, contradicting countable
spread.

The free set argument gives an uncountable $D\subseteq\omega_1$ such
that $i\notin U_j$ for $i<j$ in $D$. The interiors of the $W_i$ for
$i\in D$ now isolate the corresponding points, again contradicting
countable spread. $\blacksquare$
