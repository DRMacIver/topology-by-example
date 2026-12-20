---
name: Compact inverse images from the coloured ladder fan
order: 2
status: lean
lean: TopologyByExample.PrefixTips.compact_preimage
---
## Statement

For the [projection](compact-images.md) $q$ to the coloured ladder
fan, the inverse image of any compact set is compact.

## Proof

For each open $U$ of the fan with binary tips, write
$$
U^*=\{z:q^{-1}(\{z\})\subseteq U\}.
$$
This is open in the coloured ladder fan. Indeed if $p_n\in U^*$,
then $U$ contains every tip of length $n$. Each support of colour
$n$ splits into finitely many portions according to the prefix of
length $n$. By the [definition](../index.md), $U$ contains all but
finitely many points from each portion.

Let $L$ be compact and let $\mathcal U$ be an open cover of
$q^{-1}(L)$. Each fibre is finite, so the sets $U^*$ for finite
unions $U$ of members of $\mathcal U$ cover $L$. Finitely many
suffice. The original members used in those unions give a finite
subcover of $q^{-1}(L)$. $\blacksquare$
