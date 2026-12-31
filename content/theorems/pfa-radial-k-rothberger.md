---
name: 'From $k$-Menger to $k$-Rothberger in radial $\alpha_4$ spaces under PFA'
kind: implication
hypotheses: [radial, alpha-4, k-menger]
conclusion: k-rothberger
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.kRothberger
lean_proof: "@TopologyByExample.Bisequential.kRothberger X t h1 h2 h3 a1"
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md).
Every [radial](../properties/radial.md)
[$\alpha_4$](../properties/alpha-4.md)
[$k$-Menger](../properties/k-menger.md) space is
[$k$-Rothberger](../properties/k-rothberger.md).

## Proof

Given $k$-covers $\mathcal U_n$, enumerate a
[common $k$-cover refinement](pfa-radial-common-refinement.md)
as $(W_n)_{n\in\mathbb N}$. Choose from $\mathcal U_n$ a member
containing $W_n$. Each compact set lies in some $W_n$, hence in
the corresponding choice. $\blacksquare$
