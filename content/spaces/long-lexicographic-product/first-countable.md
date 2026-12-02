---
value: false
status: lean
lean: TopologyByExample.LongLexicographicProduct.not_firstCountableTopology
---
## Proof

We show that $L^*$ is not first countable, which suffices: the map $y\mapsto((0,m),y)$ embeds $L^*$ as a subspace of $L\times L^*$, and
[subspaces of first countable spaces are first countable](../../theorems/subspace-first-countable.md).

Suppose that $L^*$ is first countable. The space $L$ has no greatest element, since for $(\alpha,x)\in L$ the point $(\alpha+1,m)$ is larger. A neighbourhood of $\infty$ contains a ray $(c,\infty]$ with $c\in L$, which meets $L$, so $\infty$ lies in the closure of $L$. As
[first countable spaces are Fréchet–Urysohn](../../theorems/first-countable-implies-frechet-urysohn.md), there is a sequence $(x_n)$ of points of $L$ converging to $\infty$. The ordinal coordinates of the $x_n$ are countably many countable ordinals, so they have an upper bound $\gamma<\omega_1$, and every $x_n$ lies below $b=(\gamma+1,m)$. Then $\{s : s>b\}$ is a neighbourhood of $\infty$ in $L^*$ containing no $x_n$, a contradiction. $\blacksquare$
