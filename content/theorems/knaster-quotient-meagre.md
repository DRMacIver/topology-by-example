---
name: 'Meagreness of quotient fans'
kind: transfer
operator: knaster-quotient
clauses:
  - [~result.second-category, arg1.second-category]
status: lean
lean: TopologyByExample.KnasterQuotient.meagre
lean_proof: "fun h hm ↦ h (TopologyByExample.KnasterQuotient.meagre hm)"
---
## Statement

The [Knaster–Kuratowski quotient fan](../operators/knaster-quotient.md)
over a meagre space is meagre.

## Proof

Off the tip the quotient is the open product $X\times(K\setminus\{p\})$,
where $p$ is the apex of $K$. The inverse images of a countable nowhere
dense cover of $X$ under the open continuous projection are nowhere
dense in this product, hence also nowhere dense in the quotient.

If $X$ is nonempty the tip is a closed singleton. Were it open,
its inverse image on any copy of $K$ would make $p$ isolated,
contrary to connectedness of the nontrivial T₁ fan. Thus the tip adds
at most one nowhere dense set to the cover. $\blacksquare$
