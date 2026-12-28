---
name: 'The threshold for copies of $\beta\mathbb N$'
status: lean
lean: TopologyByExample.SplitPower.SplitSet.beta_iff
order: 24
---
## Statement

The power $X^I$ contains a copy of
[$\beta\mathbb N$](../../../spaces/stone-cech-naturals/index.md)
if and only if $|I|\geq\mathfrak c$.

## Proof

*At least continuum many coordinates.* The continuum power has
a [countable dense set with Stone–Čech subsequence closures](../../../theorems/continuum-power-dense-beta.md).
This set is infinite since the power is infinite Hausdorff. An
injective enumeration gives a subsequence whose closure is the
required copy. For larger $I$, composing tuples with a surjection
$I\to\mathbb R$ embeds the continuum power into $X^I$.

*Necessity.* The tightness of $\beta\mathbb N$ is at least
$\mathfrak c$. Indeed, the binary cube on $\mathbb R$ has a
[countable dense sequence](../../../theorems/powers-countable-prefix-density.md).
Extending it to $\beta\mathbb N$ gives a continuous surjection
by compactness. The cube has tightness at least $\mathfrak c$,
as the constant one tuple lies in the closure of the finitely
supported tuples, but no smaller family than $\mathfrak c$
of those tuples uses every coordinate.

A closed continuous surjection cannot increase tightness. If
a point is in the closure of a set, some preimage lies in
the closure of the inverse image of the set, by closedness.
Take a small witness there and project it down. This applies to
the map from $\beta\mathbb N$ by compactness. Finally tightness
passes to subspaces, while the [tightness of $X^I$](character.md)
is $\max(\aleph_0,|I|)$. This forces $|I|\geq\mathfrak c$. $\blacksquare$
