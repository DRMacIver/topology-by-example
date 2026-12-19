---
name: Testing openness by successive cuts
order: 1
status: lean
lean: TopologyByExample.ScottTower.open_of_cuts
---
## Statement

An upper set $U$ is open if, for every level $n$ and code $x$,
membership of $(n,z_{c(x)})$ in $U$ implies membership of
$(n,x^{(k)})$ in $U$ for some $k\in\mathbb N$.

## Proof

Suppose a nonempty directed family has a supremum in $U$. Choose
a member $(n,x)$ whose level index is least. By directedness the
members above it are cofinal in the family, and these members must
be cuts of $x$ in level $n$. Consequently $(n,z_{c(x)})$ is an
upper bound and belongs to $U$. If the family has a largest element,
it is already in $U$. Otherwise the finite cut indices occurring
above $(n,x)$ are unbounded, so some member lies above a cut in
$U$. $\blacksquare$
