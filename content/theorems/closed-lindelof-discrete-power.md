---
name: 'A closed embedding into a power of the discrete naturals'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.into_power
concerns:
  properties: [lindelof]
---
## Statement

Let $|D|\le\mathfrak c\le |I|$. If a [Lindelöf](../properties/lindelof.md)
space $L$ embeds into $\mathbb N^D$, then $L$ embeds as a closed
subspace of $\mathbb N^I$. The naturals have the discrete topology.

## Proof

Identify $L$ with its image. For every sequence
$t=((d_n,k_n))_{n\in\mathbb N}$ of coordinate prescriptions
with no simultaneous solution in $L$, add the coordinate
$$
u_t(x)=\min\{n:x(d_n)\ne k_n\}.
$$
This is continuous since only finitely many values are needed to
verify any particular answer. Keeping the old coordinates gives an
embedding.

Suppose a point in the closure projects to $z\notin L$. The sets
$\{x\in L:x(d)\ne z(d)\}$ cover $L$. Take a countable subcover.
For nonempty $L$ it gives a test prescribing $k_n=z(d_n)$, with
repetitions allowed. If the putative limit has value $m$ on this
test, no point in the image can match it both there and at $d_m$.
If $z\in L$, continuity forces each added value to equal $u_t(z)$.
Thus the image is closed. The empty case is immediate.

There are at most $\mathfrak c$ tests, and fixing all unused
coordinates at zero gives the required embedding. $\blacksquare$
