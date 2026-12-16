---
name: 93-point presentation space
construction: base
lean:
  type: TopologyByExample.FinitePoset.Pi1Cert.Examples.sample22851dffSpaceCode.Space
  module: TopologyByExample.Spaces.FinitePresentation22851dff
forms:
  subject: the 93-point presentation space
---
## Definition

Let $X = \{0,\ldots,92\}$. Give $X$ the upper-set topology for the partial order specified by
the following lower covers. Points $0$ through $19$ and $40$ through $61$ have no lower covers.
For $0 \le i < 20$, the lower covers of $20+i$ are $i$ and $i+1$ taken modulo $20$.
For $0 \le i < 22$, the lower covers of $62+i$ are $40+i$ and $40+((i+1) \bmod 22)$.

| Point | Lower covers |
| --- | --- |
| $84$ | Even points from $0$ through $18$ and from $40$ through $60$ |
| $85$ | $1,7,11,13,19,41,43,45,51,55,59$ |
| $86$ | $21,27,31,33,39,63,65,67,73,77,80,84,85$ |
| $87$ | $20,26,30,32,38,62,64,66,72,76,81,84,85$ |
| $88$ | $3,5,9,15,17,47,49,53,57,61$ |
| $89$ | $22,24,28,35,37,68,70,75,78,83,84,88$ |
| $90$ | $23,25,29,34,36,69,71,74,79,82,84,88$ |
| $91$ | All points from $20$ through $39$ |
| $92$ | All points from $62$ through $83$ |

## Description

The space is [path connected](path-connected.md) and [acyclic](acyclic.md). Write $A=a^{-1}$
and $B=b^{-1}$. Its fundamental group has presentation
$$\langle a,b \mid AbbAbAABBA,\ AAAbbABAbaB \rangle.$$
The questions of [simple connectedness](../../problems/finite-presentation-22851dff-simple-connectedness.md),
[asphericity](../../problems/finite-presentation-22851dff-asphericity.md),
[finiteness of the fundamental group](../../problems/finite-presentation-22851dff-fundamental-group-finiteness.md)
and [torsion in the fundamental group](../../problems/finite-presentation-22851dff-fundamental-group-torsion.md)
remain open.
