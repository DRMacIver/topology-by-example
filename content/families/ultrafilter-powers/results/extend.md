---
name: 'Adding a compact family while preserving infinite intersections'
order: 11
status: lean
lean: TopologyByExample.Canjar.extend
---
## Statement

Regard $C=2^{\mathbb N}$ as the space of subsets of $\mathbb N$.
Call a family *centred* if every finite intersection of its members is
infinite. Let $\mathcal L$ be a collection of fewer than
$\mathfrak d$ compact subsets of $C$ with $\bigcup\mathcal L$ centred.
Here $\mathfrak d$ is the least size of an eventually dominating family
in $\mathbb N^{\mathbb N}$.

Suppose $V_{i,j}\subseteq C$ are closed, indexed by $i,j\in\mathbb N$,
with $V_{i,j+1}\subseteq V_{i,j}$. There is a compact $K\subseteq C$
such that $\bigcup\mathcal L\cup K$ is centred and at least one of
the following holds.

1. There are $x\in K$ and $i$ with $\mathbb N\setminus x\in\bigcap_j V_{i,j}$.
2. There is $g:\mathbb N\to\mathbb N$ with $\bigcap_i V_{i,g(i)}\subseteq K$.

## Proof

Extend $\bigcup\mathcal L$ together with the cofinite sets to a
free ultrafilter $q$. If some $x\in q$ satisfies the first alternative,
take $K=\{x\}$. Otherwise $\bigcap_j V_{i,j}\subseteq q$ for every $i$,
since the complement of each point of this intersection lies outside $q$.

Fix a finite list $L_1,\ldots,L_s$ from $\mathcal L$, allowing
repetitions, and take $r,m\in\mathbb N$. For each $i$ there is a
$j$ such that every tuple in
$$
 L_1\times\cdots\times L_s\times V_{i,j}^{\,r}
$$
has some $k\ge m$ common to all its entries. Indeed, failing this
test is a closed condition on tuples, as each single $k$ gives a
clopen test. If no $j$ worked, compactness in $C^{s+r}$ and nesting
would give a failing tuple with all its entries in $q$, impossible.

The resulting thresholds $j=f(i)$ form a family of size less than
$\mathfrak d$, since the finite lists and pairs $(r,m)$ number at
most $\max(\aleph_0,|\mathcal L|)$. Choose $g$ eventually dominated
by none of the thresholds. Set $K=\bigcap_i V_{i,g(i)}$. This set is
compact. For any finite list of old entries, any $r$ new entries and
any bound $m$, choose $i$ with $g(i)\ge f(i)$ for the corresponding
test. Since $K\subseteq V_{i,f(i)}$, a common $k\ge m$ exists, giving
centredness. $\blacksquare$
