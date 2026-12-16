---
name: Continuous real functions on the finite words
kind: general
concerns: {properties: [functionally-hausdorff, cozero-complemented]}
status: lean
lean: TopologyByExample.BlockWords.Block.same
---
## Statement

In the [space of words](block-words.md) every continuous real-valued
function has the same value on all the finite words.

## Proof

For any word $w$, map $B$ to the word space by sending $p$ to $w$,
$q$ to $o$ and each letter $a$ to $aw$. The open sets of letters
in the definition give continuity at each letter, since the ends
are closed. At $p$ and $q$, continuity follows respectively from
the positive and negative tail conditions.

Composing a continuous real function with this map gives a continuous
real function on $B$. Its values at the two ends agree, so the original
function agrees at $w$ and $o$. $\blacksquare$
