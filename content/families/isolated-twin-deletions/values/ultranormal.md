---
property: ultranormal
when: [selective]
value: true
status: lean
lean: TopologyByExample.IsolatedTwins.Data.ultranormal
lean_proof: 'TopologyByExample.IsolatedTwins.Data.ultranormal D h_selective'
---
For disjoint closed sets $F,G$ take a
[countable clopen refinement](../results/refinement.md) of
the cover by their complements. Enumerate the refinement and
subtract the finitely many earlier members from each term.
The resulting clopen pieces partition $K$. The union of the
pieces missing $G$ contains $F$ and has open complement. $\blacksquare$
