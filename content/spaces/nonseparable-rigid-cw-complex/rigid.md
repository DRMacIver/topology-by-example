---
value: true
status: lean
lean: instance
---
For a point $p$, call the set of points lying above one of the cells attached at $p$ a *branch*
at $p$. There are $\kappa(p)$ branches at $p$; they are disjoint, none is closed, and each becomes
closed when $p$ is adjoined.

Conversely, let $\mathcal{U}$ be a disjoint family of sets that are not closed but become closed
when $p$ is adjoined. For $U \in \mathcal{U}$ some characteristic map pulls $U$ back to a set that
is not closed, while it pulls $U \cup \{p\}$ back to a closed set; so that map takes the value
$p$, and its image meets $U$. The maps taking the value $p$ are the characteristic map of the
cell containing $p$ and those of the cells attached at $p$, and the union of their images has at
most $\mathfrak{c} + \kappa(p) \cdot \mathfrak{c} = \kappa(p)$ points. Choosing for each
$U \in \mathcal{U}$ a point of $U$ in this union gives an injection, so $\mathcal{U}$ has at most
$\kappa(p)$ members.

So $\kappa(p)$ is the largest size of such a family, which the topology determines. A
homeomorphism $h$ therefore satisfies $\kappa(h(p)) = \kappa(p)$, and since the labels are
injective, $h(p) = p$ for every $p$. $\blacksquare$
