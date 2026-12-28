---
name: 'Countable extent of the square'
order: 14
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.Carrier.square
---
## Statement

Every uncountable subset of $K^2$ has an accumulation point
in $K^2$.

## Proof

We first prove this on $X^2$. Let $H\subseteq X^2$ be uncountable.
If it has uncountable intersection with the diagonal or with some
horizontal or vertical line, use the [sequence lemma](sequences.md)
on that copy of $X$. Otherwise take an uncountable subset off the
diagonal with a fixed pair of labels, possible since $Y$ is
countable. Its set of code pairs has countable horizontal and
vertical sections.

If the labels coincide, the two codes in each pair differ.
Restrict to an uncountable subset where they differ in one fixed
position. This condition is closed, so the pairs stay off the
diagonal over the closure of the code pairs. When the labels differ,
that conclusion holds already. The [paired limit lemma](paired.md)
now applies. Finally $K^2$ is closed in $X^2$, so an accumulation
point of a subset of $K^2$ belongs to $K^2$. $\blacksquare$
