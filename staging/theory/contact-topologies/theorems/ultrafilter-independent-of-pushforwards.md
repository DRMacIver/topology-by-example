---
name: 'An ultrafilter on the naturals not obtained from a given ultrafilter'
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.ContactRigid.independent
---
## Statement

Let $p$ be an ultrafilter on a countably infinite set $X$. There is a free
ultrafilter $q$ on $\mathbb N$ with the following property. If
$f:\mathbb N\to X$ is injective on $\{n:n\ge N\}$ for some $N$, then the
image $f_*q$ is free, and $f_*q\ne h_*p$ for every $h:X\to X$.

## Proof

There are [$2^{\mathfrak c}$ ultrafilters on $\mathbb N$](../spaces/stone-cech-naturals/results/cardinality.md)
and only $\mathfrak c$ maps $X\to\mathbb N$. So some ultrafilter $q$ on
$\mathbb N$ is not $k_*p$ for any $k:X\to\mathbb N$. Every principal
ultrafilter is the image of $p$ under a constant map, so $q$ is free.

Let $f$ be injective on $\{n:n\ge N\}$. There is $k:X\to\mathbb N$ with
$k(f(n))=n$ for $n\ge N$, and then $k_*f_*q=q$. If $f_*q=h_*p$, then
$q=(k\circ h)_*p$, a contradiction. In particular $f_*q$ is not the image
of $p$ under a constant map, so $f_*q$ is free. $\blacksquare$
