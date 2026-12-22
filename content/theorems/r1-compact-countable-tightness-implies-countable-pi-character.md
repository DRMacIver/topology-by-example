---
name: 'Countable tightness and π-character in compact R₁ spaces'
kind: implication
hypotheses: [r1, compact, countable-tightness]
conclusion: countable-pi-character
status: lean
lean: TopologyByExample.pi_of_compact_r1
cross_ids:
  pi-base: [T000905]
---
## Statement

Every compact $R_1$ space of countable tightness has countable $\pi$-character.

## Proof

Identify topologically indistinguishable points. The quotient is
compact Hausdorff. It has countable tightness since the quotient map
is open, so taking inverse images commutes with closure. For a closure
point downstairs, lift it, take a countable witness upstairs and
project that witness back.

By the compact Hausdorff π-character bound, each quotient point has
a countable local $\pi$-base. Pull its members back to obtain a local
$\pi$-base at any representative, since every open set upstairs is
the full inverse image of its open image.
$\blacksquare$
