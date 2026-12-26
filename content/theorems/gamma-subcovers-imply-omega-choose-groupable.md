---
name: γ-subcovers give groupable ω-subcovers
kind: implication
hypotheses: [gamma-space]
conclusion: omega-choose-groupable
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_omegaGamma
---
## Statement

Suppose every open $\omega$-cover of $X$ contains a $\gamma$-cover,
an infinite family of proper open sets with each point lying in all
but finitely many of them. Then $X$ has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Choose countably many distinct members of a $\gamma$-subcover and
put them in singleton blocks. Each point of a finite set belongs to
all but finitely many of the chosen members. Thus the whole set is
contained in all but finitely many of them. $\blacksquare$
