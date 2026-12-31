---
name: 'Locally separable semiregular W-spaces are first countable'
kind: implication
hypotheses: [w-space, locally-separable, semiregular]
conclusion: first-countable
status: lean
lean: TopologyByExample.WSpace.first_semiregular
---
## Statement

Every [locally separable](../properties/locally-separable.md)
[semiregular](../properties/semiregular.md)
[$W$-space](../properties/w-space.md) is
[first countable](../properties/first-countable.md).

## Proof

Each neighbourhood contains a regular open neighbourhood of the same
point by semiregularity. Thus the
[countable family of regular open neighbourhoods](w-space-locally-separable-regular-open.md)
is a neighbourhood base. $\blacksquare$
