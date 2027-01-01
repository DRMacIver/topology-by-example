---
name: 'Every first-countable completely Baire $T_D$ space is sober'
kind: implication
hypotheses: [first-countable, t-d, completely-baire]
conclusion: sober
status: lean
lean: TopologyByExample.soberSpace_of_tdSpace_completelyBaire
---
## Statement

Every [first-countable](../properties/first-countable.md)
[completely Baire](../properties/completely-baire.md)
[$T_D$](../properties/t-d.md) space is [sober](../properties/sober.md).

## Proof

In any irreducible closed set $A$, every countable family of points
has a common upper bound in $A$ for the
[specialisation order](../glossary/specialisation-preorder.md).
Indeed, take countable open neighbourhood bases at all these points.
Each basic neighbourhood meets $A$ in a dense relatively open set by
irreducibility. Since $A$ is Baire, some point of $A$ lies in all
these neighbourhoods, as required.

Suppose $x_0<x_1<\cdots$ were a strictly increasing sequence.
Its closure is irreducible, since any two open sets meeting the
sequence contain a common term. Thus its closure contains an upper
bound $z$ for the sequence. By $T_D$ there is an open neighbourhood
$U$ of $z$ meeting $\overline{\{z\}}$ only in $z$. All the terms lie
in $\overline{\{z\}}$ and some term lies in $U$, so that term equals
$z$, contradicting strict increase.

Now every irreducible closed set $A$ is directed by the first paragraph.
If it had no greatest element, then for each $x\in A$ one could choose
$y\in A$ with $y\not\le x$ and an upper bound in $A$ for $x,y$ strictly
above $x$. Iteration would give a strictly increasing sequence. Thus
$A$ has a greatest element $p$, so $A=\overline{\{p\}}$. The generic
point is unique since $T_D$ implies $T_0$. $\blacksquare$
