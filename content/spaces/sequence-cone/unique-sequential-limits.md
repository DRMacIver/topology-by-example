---
value: true
status: lean
lean: instance
---
The cone $K$ is [Hausdorff](../../theorems/uniform-cone-t2.md) since
$B$ is [Hausdorff](../stone-cech-naturals/t2.md). A sequence converging
to a point of $K$ is eventually in $K$, so cannot have two distinct
limits there.

Suppose a sequence converges both to $p$ and to a point of $K$.
The height function on $K$ extends continuously by giving $p$ height
one, since every $s_n$ has height one. Thus the other limit has the
form $(b,1)$. The sequence is eventually in the open cylinder, where
its first coordinates converge to $b$.

Now $B$ is [extremally disconnected](../stone-cech-naturals/extremally-disconnected.md)
and Hausdorff, hence [sequentially discrete](../../theorems/extremally-disconnected-t2-implies-sequentially-discrete.md).
The first coordinates must eventually equal $b$. But the set
$$
\{p\}\cup\bigl((B\setminus\{b\})\times(0,1]\bigr)
$$
is an open neighbourhood of $p$, as it omits at most one $s_n$.
This contradicts convergence to $p$. $\blacksquare$
