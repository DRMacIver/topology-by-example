---
name: 'The closed relation for a product'
order: 5
status: lean
lean: TopologyByExample.MichaelScale.Family.countable_dominated
---
## Statement

Let $f:X\to\mathbb N^{\mathbb N}$ have open sublevel sets
$\{x:f(x)(n)\leq k\}$ for every $n,k$. If $X\times M(A)$ is Lindelöf,
only countably many $a\in A$ have increasing enumeration bounded
pointwise by some $f(x)$.

## Proof

Take the pairs $(x,a)$ with at least $n+1$ members of $a$ at most
$f(x)(n)$ for all $n$. A failure at $n$ persists when the initial
segment of $a$ is fixed up to that cutoff and $f(x)(n)$ does not
increase. Thus the relation is closed. It misses the finite sets,
so its second projection is a discrete Lindelöf space. $\blacksquare$
