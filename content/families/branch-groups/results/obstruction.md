---
name: 'Countable stability below the threshold'
order: 19
status: lean
lean: TopologyByExample.ThinBranch.obstruction
when: [thin]
---
## Statement

Suppose $B$ is thin and $|B|>|I|$. Then $G$ is Lindelöf and
[$\aleph_0$-stable](stability.md). It admits a continuous
bijection onto a Hausdorff space of weight at most $|I|$
although its network weight exceeds $|I|$.

## Proof

Use [Lindelöfness](covers.md) and the [P-space property](../values/p-space.md).
Every continuous map from $G$ to a second countable Hausdorff space
has open fibres and therefore countable range. If an image of $G$
admits a continuous bijection to such a space, the composite shows
that the image itself is countable. This proves countable stability.
The [indicator map](stability.md) gives the bijection and the
[network weight](sizes.md) is $|B|$. $\blacksquare$
