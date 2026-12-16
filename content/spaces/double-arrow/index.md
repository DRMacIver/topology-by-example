---
name: Double arrow space
aliases: [Alexandroff double arrow, split interval, weak parallel line topology]
cross_ids:
  steen-seebach: [95]
  pi-base: S000093
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleArrow
  module: TopologyByExample.Spaces.CompactHausdorff.Bundle01
references:
  - {source: steen-seebach-2e, locator: "Example 95", note: "as the weak parallel line topology"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 1 (Hodel), Example 14.4, p. 51", note: "the double arrow space of Alexandroff and Urysohn, there with the two isolated points included"}
forms:
  subject: the double arrow space
---
## Definition

The underlying set is
$$D = \big((0, 1] \times \{0\}\big) \cup \big([0, 1) \times \{1\}\big),$$
two copies of the unit interval, the *lower arrow* $(0, 1] \times \{0\}$ and the
*upper arrow* $[0, 1) \times \{1\}$, each missing one endpoint. It is ordered
lexicographically: $(x, i) < (y, j)$ iff $x < y$, or $x = y$ and $i < j$. The
topology is the order topology, with subbase the open rays $\{s : s < q\}$ and
$\{s : s > q\}$ for $q \in D$.

For $0 < x < 1$ the points $(x, 0) < (x, 1)$ have no point of $D$ strictly
between them. The least point of $D$ is $(0, 1)$ and the greatest is $(1, 0)$.
Write $\pi : D \to [0, 1]$, $\pi(x, i) = x$, for the projection.

Some authors take all of $[0, 1] \times \{0, 1\}$ with the lexicographic order.
The two further points $(0, 0)$ and $(1, 1)$ are then isolated, since
$\{(0, 0)\} = \{s : s < (0, 1)\}$ and $\{(1, 1)\} = \{s : s > (1, 0)\}$.

## Description

The space is the order topology of a
[complete linear order](complete-linearly-orderable.md), so it is compact, since
[completely linearly orderable spaces are compact](../../theorems/complete-linearly-orderable-implies-compact.md),
and Hausdorff, since it is
[linearly orderable](../../theorems/complete-linearly-orderable-implies-linearly-orderable.md)
and [linearly orderable spaces are Hausdorff](../../theorems/linearly-orderable-implies-t2.md).
It is [first countable](first-countable.md) and [separable](separable.md), but
[not second countable](second-countable.md). So it is not metrizable, since
[separable metrizable spaces are second countable](../../theorems/separable-metrizable-implies-second-countable.md):
a compact, separable, first countable Hausdorff space need not be metrizable.
Being compact and first countable it is also sequentially compact, since
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md),
[Fréchet–Urysohn spaces are sequential](../../theorems/frechet-urysohn-implies-sequential.md),
[compact spaces are countably compact](../../theorems/compact-implies-countably-compact.md)
and
[sequential countably compact spaces are sequentially compact](../../theorems/sequential-countably-compact-implies-sequentially-compact.md).

The projection $\pi$ is a
[continuous surjection onto $[0, 1]$, two-to-one over $(0, 1)$](results/projection.md).
The space is moreover [hereditarily Lindelöf](hereditarily-lindelof.md) and
[totally separated](totally-separated.md), and so zero-dimensional, since
[weakly locally compact, totally disconnected Hausdorff spaces are zero-dimensional](../../theorems/t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).
It is neither connected nor locally connected, since
[connected, totally disconnected spaces are discrete](../../theorems/connected-totally-disconnected-implies-discrete.md),
[locally connected, totally disconnected spaces are discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md)
and it is not discrete, since it is not metrizable and
[discrete spaces are metrizable](../../theorems/discrete-implies-metrizable.md).
