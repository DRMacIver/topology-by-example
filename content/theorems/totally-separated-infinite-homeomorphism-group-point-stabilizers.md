---
name: Point stabilizers in totally separated spaces with infinitely many homeomorphisms
kind: implication
hypotheses: [totally-separated, ~finite-homeomorphism-group]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.PointStabilizers.of_totallySeparated
---
## Statement

A [totally separated](../properties/totally-separated.md) space with
[infinitely many homeomorphisms](../properties/finite-homeomorphism-group.md)
has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

If $x$ has trivial stabilizer, any nonidentity homeomorphism moves $x$.
Total separation gives a clopen set containing its image and missing $x$.
Then the group has [only two elements](trivial-stabilizer-crossing-clopen.md),
a contradiction. $\blacksquare$
