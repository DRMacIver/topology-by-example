---
value: false
status: lean
lean: TopologyByExample.ChainDeletion.not_lindelofSigma
---
Suppose $(N_i)$ is a countable network modulo a compact cover. We
construct a strictly increasing sequence of nodes $t_j$ and a strictly
decreasing sequence of real numbers $b_j$. The domain of $t_j$ must
have an upper bound strictly below $b_j$. Start with the empty node
and $b_0=1$.

Visit each $i$ infinitely often. At stage $j$ visiting $i$, take a
proper extension $t_{j+1}$ of $t_j$ whose domain still has an upper
bound strictly below $b_j$. Take one belonging to $N_i$ if possible.
There is always some proper extension, since we may add one argument
between the old upper bound and $b_j$. Choose $b_{j+1}$ strictly
between an upper bound for the new domain and $b_j$.

The union $t$ of the functions $t_j$ is a node. Its domain is well
ordered because the old domains are initial segments, and it is
bounded above by $b_{j+1}$ for every $j$. Thus $t$ itself would
have been eligible at every step. Whenever $t\in N_i$, the set
$N_i$ contains infinitely many of the chosen nodes.

Take a compact member $K$ of the cover containing $t$. Its intersection
with the chain of all predecessors of $t$, including $t$, is finite,
since this chain is closed and discrete. Remove from the space all
nodes of the chain outside $K$. This gives an open neighbourhood of
$K$ containing no $N_i$ with $t\in N_i$, a contradiction. $\blacksquare$
