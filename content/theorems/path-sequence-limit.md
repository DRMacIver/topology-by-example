---
name: Convergence of a concatenation of countably many paths
kind: general
concerns: {properties: [path-connected]}
status: lean
lean: TopologyByExample.PathSequence.tendsto_iff
---
## Statement

Let $p_0,p_1,\ldots$ be points of $X$ and let $a_n$ be a
[path](../properties/path-connected.md) from $p_n$ to $p_{n+1}$.
Define $g:\mathbb R\to X$ by $g(t)=p_0$ for $t\leq0$ and
$g(n+s)=a_n(s)$ for $n\geq0$ and $0\leq s\leq1$.
Then $g$ is continuous. For any $x\in X$, $g(t)\to x$ as
$t\to+\infty$ if and only if every neighbourhood of $x$ contains
the images of all but finitely many of the paths.

## Proof

The formulas agree at each integer. The closed intervals
$[n,n+1]$ and the closed half-line $(-\infty,0]$ form a locally
finite cover, so the pasting lemma gives continuity.

*From convergence.* If $g(t)\in U$ for $t\geq T$, then every
path with index $n\geq T$ lies in $U$.

*To convergence.* If every path with index $n\geq N$ lies in
$U$, then $g(t)\in U$ for all $t\geq N$. Apply this to every
neighbourhood $U$ of $x$. $\blacksquare$
