---
name: 'Network weight'
order: 9
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.networkWeight
---
## Statement

For $n\geq0$ the network weight of $X_n$ is $\mathfrak b$. This is the least infinite cardinal bounding the size of some [network](../../../glossary/network-and-pi-base.md) for $X_n$.

## Proof

The singleton sets form a network of [size $\mathfrak b$](cardinality.md). For the reverse inequality take any network $\mathcal N$. For each $\alpha<\Gamma$ and $0\leq i\leq n$ choose $N_i(\alpha)\in\mathcal N$ with
$$
 (i,\alpha)\in N_i(\alpha)\subseteq\{x:t_\alpha(x)=1\}.
$$
This is possible since the test defines an open neighbourhood of $(i,\alpha)$.

For $\alpha\ne\beta$ take $i=c_n(\beta,\alpha)$. Then $(i,\beta)$ fails the test at $\alpha$, so $N_i(\alpha)\ne N_i(\beta)$. The tuples $(N_i(\alpha))_{i=0}^n$ are therefore pairwise distinct. Hence $\mathfrak b\leq|\mathcal N|^{n+1}$. This forces $\mathcal N$ to be infinite, and since $n+1$ is finite and positive the right side equals $|\mathcal N|$. $\blacksquare$
