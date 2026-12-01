---
value: true
status: lean
lean: instance
---
First, $X$ is connected. Let $U$ be a clopen subset of $X$ omitting $p$.
Some ball of radius $r>0$ about $p$ misses $U$. Since
$$d(F(x),p)=h(x)=\frac1{1+\lVert x\rVert},$$
every $x\in F^{-1}[U]$ satisfies $\lVert x\rVert\le r^{-1}$.
The inverse image is clopen in $E_d$. The theorem that
[every nonempty clopen subset of $E_d$ is unbounded](../dyadic-erdos-space/index.md#result-clopen-unbounded)
therefore makes it empty. As $p\notin U$, this implies $U=\varnothing$.
If a clopen subset contains $p$, its complement is empty by the same argument.
Hence the only clopen subsets are $\varnothing$ and $X$.

On $X\setminus\{p\}$, the map $(u,t)\mapsto t^{-2}u$ is continuous and
injective into the [totally separated space $E_d$](../dyadic-erdos-space/totally-separated.md).
The image of a connected subset is connected and therefore has at most one
point. Injectivity gives the same conclusion for the original subset.
Thus $X\setminus\{p\}$ is totally disconnected, making $p$ a dispersion
point. $\blacksquare$
