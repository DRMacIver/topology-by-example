---
name: 'The cofinality spectrum theorem'
kind: general
status: lean
lean: TopologyByExample.CofinalitySpectrum.spectrum_empty
references:
  - source: malliaris-shelah-2015-cofinality
    locator: 'Definitions 2.3 and 2.8–2.10, Convention 2.6 and Theorem 9.1'
    note: 'Words include the empty word and have positions strictly below their length. This is the convention used for sequences in §3.'
---
## Statement

Consider the nontrivial distinguished orders and their word trees in a
cofinality spectrum problem $s$, as in
[interpolation below the treetop cardinal](cofinality-spectrum-interpolation.md).
Let $\mathfrak t_s$ be the least infinite regular length of a strictly
increasing sequence in one of the trees with no upper word.

A $(\kappa,\mu)$-cut is a partition of one of the orders into a lower
part of cofinality $\kappa$ and an upper part of coinitiality $\mu$,
where both cardinals are infinite and regular. Write $C(s,\theta)$ for
the set of such pairs with $\kappa+\mu<\theta$. Then
$$
C(s,\mathfrak t_s)=\varnothing.
$$

## Proof

If a cut gave a pair in this set, take a strictly increasing cofinal
sequence in the lower part and a strictly decreasing coinitial sequence
in the upper part, of lengths $\kappa$ and $\mu$ respectively. The
[interpolation theorem](cofinality-spectrum-interpolation.md) gives
a point above or equal to all terms of the first sequence and below or
equal to all terms of the second. Neither sequence has a last term, so
the point lies strictly between the two parts. This contradicts their
covering the order. $\blacksquare$
