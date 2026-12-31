---
name: 'Star-finite refinements in radial $\alpha_4$ spaces under PFA'
kind: implication
hypotheses: [radial, alpha-4, countably-paracompact, k-menger]
conclusion: strongly-paracompact
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.stronglyParacompact
lean_proof: "@TopologyByExample.Bisequential.stronglyParacompact X t h1 h2 h3 h4 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [countably paracompact](../properties/countably-paracompact.md)
[radial](../properties/radial.md)
[$\alpha_4$](../properties/alpha-4.md)
[$k$-Menger](../properties/k-menger.md) space is
[strongly paracompact](../properties/strongly-paracompact.md).

## Proof

The space is [pseudoradial](radial-implies-pseudoradial.md)
and admits [eventual finite selections](pfa-radial-eventual-selections.md)
for $k$-covers. The [star-finite refinement argument](strategic-k-menger-countably-paracompact-pseudoradial-star-finite.md)
uses a winning strategy only to pass to a countable subcover and to choose
a diagonal. Here the initial cover reduces to a countable one by
[$k$-Lindelöfness](k-menger-implies-k-lindelof.md) and hence
[Lindelöfness](k-lindelof-implies-lindelof.md). The eventual selections
then give the diagonal along which the closed sets eventually miss
every compact set, so the same open exhaustion and star-finite
refinement follow. $\blacksquare$
