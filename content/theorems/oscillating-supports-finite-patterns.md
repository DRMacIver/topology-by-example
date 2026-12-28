---
name: "Finite patterns on admitted labels"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [zero-dimensional]
status: lean
lean: TopologyByExample.OscillatingSupports.finite_pattern
---
## Statement

On any finite set of admitted labels every binary assignment occurs in
the [space of oscillating supports](../spaces/oscillating-supports/index.md).

## Proof

Choose a countable rank $\alpha$ above all the given ranks. On each
of the finitely many ranks in question, cover the finitely many
specified codes by pairwise disjoint clopen cylinders. On each
cylinder write the prescribed bit and use zero on the rest of that
rank. At all other earlier ranks use the baseline $b_\alpha$.
The resulting bits are locally constant in each earlier rank, so they
can be encoded. They differ from the baseline on only finitely many
ranks, which suffices for admission. $\blacksquare$
