---
value: true
status: lean
lean: TopologyByExample.Butterfly.hereditarilyLindelofSpace
---
Let $A \subseteq X$. We show that $A$ is Lindelöf. Write $A = (A \cap L) \cup (A \cap H)$.

The map $e(x) = (x, 0)$ is a continuous map from $\mathbb{R}$ to $X$, since
[the axis is a copy of the real line](results/axis-real-line.md), and $A \cap L$ is the image under
it of $S = \{x : (x, 0) \in A\}$. The real line is second countable, so the subspace $S$ is
Lindelöf, since [second countable spaces are hereditarily Lindelöf](../../theorems/second-countable-implies-hereditarily-lindelof.md),
and so $A \cap L$ is Lindelöf, since
[continuous images of Lindelöf spaces are Lindelöf](../../theorems/continuous-image-lindelof.md).
In the same way $A \cap H$ is the image of a subset of the second countable space $H$ (with its
Euclidean topology) under the inclusion, which is continuous because
[$H$ is a subspace of $X$ with its Euclidean topology](results/open-half-plane-euclidean.md); so
$A \cap H$ is Lindelöf.

The union of two Lindelöf subsets is Lindelöf: given a cover of $A$ by open sets of $X$, countably
many of them cover $A \cap L$ and countably many cover $A \cap H$. $\blacksquare$

As $X$ is also [regular](regular.md), it is perfectly normal, since
[regular hereditarily Lindelöf spaces are perfectly normal](../../theorems/regular-hereditarily-lindelof-implies-perfectly-normal.md).
