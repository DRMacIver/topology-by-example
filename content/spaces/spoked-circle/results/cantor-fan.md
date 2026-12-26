---
name: A continuous image of the Cantor fan
status: lean
lean: TopologyByExample.SpokedCircle.cantorFanImage
order: 1
---
## Statement

There is a continuous surjection from the
[Cantor fan](../../../theorems/cantor-fan-uniform-paths.md) onto $X$.

## Proof

The family $\Phi$ has [compact parameter space](../compact.md) $D$,
and $D$ is metrizable as a subspace of a product of an interval with
a countable power of the two-point discrete space. For any $x,y\in X$
choose [paths](../path-connected.md) from $x$ to $o$ and from $o$ to
$y$. Insert between these paths a trip out and back along
$\Phi(d,\cdot)$, giving a quarter of the time to each part. As $d$
varies these paths cover $X$.

The parametrisation is continuous on $D\times I$ by pasting on the
four closed quarters. By uniform continuity, for every $\varepsilon>0$
a single sufficiently fine subdivision of $I$ works for every path,
giving images of diameter less than $\varepsilon$ on each piece. Thus
the [compact](../compact.md) [metrizable](../metrizable.md) space $X$
is uniformly pathwise connected. The
[characterisation of images of the Cantor fan](../../../theorems/cantor-fan-uniform-paths.md)
now gives the surjection. $\blacksquare$
