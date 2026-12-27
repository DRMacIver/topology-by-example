---
name: 'Countable powers and covers by Gδ sets'
order: 20
status: lean
lean: TopologyByExample.RankedSigma.powers
---
## Statement

Every cover of a countable power of $X_\sigma$ by $G_\delta$
sets has a subcover of size at most $\mathfrak c$. Each such
power with at least one factor has Lindelöf degree exactly
$\mathfrak c$. Every power with at least one factor, of any
size, fails the D property.

## Proof

For a countable index set $J$ use arrays of zeros and ones
indexed by $J\times L$, where $L$ is the set of all labels.
Require the set of ones in each row to belong to $X_\sigma$.
Give the arrays the topology of agreement on countable tests.

Apply the [cover bound](piece-cover.md) to the second projection.
The inverse image of a set of at most $\mathfrak c$ labels still
has size at most $\mathfrak c$. The projection of the set of
ones belongs to $X_\sigma$ by [countable unions](pieces.md).
Restriction to any set of labels preserves the row condition.

Reading the rows gives a continuous surjection onto the ordinary
power, since every test on a row is a test on the array.
The array space is a P-space by taking countable unions of tests.
Thus the inverse images of $G_\delta$ sets are open, giving
the asserted bound on subcovers.

Open sets are $G_\delta$. When $J$ is nonempty, projection
onto one factor gives the reverse bound on the Lindelöf degree
by the [degree calculation](degrees.md).

For any nonempty index set the constant functions form a closed
copy of $X_\sigma$, since the space is Hausdorff and evaluation
recovers the common value. The D property passes to closed
subspaces, while [$X_\sigma$ fails it](d-space.md). $\blacksquare$
