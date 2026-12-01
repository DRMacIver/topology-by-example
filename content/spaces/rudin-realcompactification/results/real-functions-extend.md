---
name: Continuous real functions extend uniquely
status: lean
lean: TopologyByExample.RudinRealcompactification.exists_unique_real_extension
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Statement

Every continuous function $f:X\to\mathbb R$ has a unique continuous extension $\bar f:Y\to\mathbb R$.

## Proof

Since $X$ is a [P-space](../../rudin-dowker-space/p-space.md), $f$ is locally constant: the fibre through $x$ is the intersection of the open inverse images of $(f(x)-1/j,f(x)+1/j)$ for positive integers $j$.

Fix $t\in Y$. Apply the [cone separation theorem](../../rudin-dowker-space/results/cone-separation.md) to pairs $(x,y)$ with $f(x)\ne f(y)$ below $t$. Each point of $X$ has a neighbourhood containing no such pair. The theorem therefore gives a lower bound $a<t$ such that $f$ is constant on $X\cap(a,t]$. Define $\bar f(t)$ to be this constant value; the intersection is nonempty by [density](dense-inclusion.md).

If $z\in(a,t]$, choose a constant cone for $f$ below $z$. Its intersection with $(a,t]$ contains an original point, again by density. The two constant values agree, giving $\bar f(z)=\bar f(t)$. Thus $\bar f$ is locally constant and continuous. At original points it agrees with $f$. Two continuous extensions into the Hausdorff real line agree on a dense set and hence everywhere. $\blacksquare$
