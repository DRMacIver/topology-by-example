---
value: false
status: lean
lean: TopologyByExample.ProximalTree.not_embeds
---
Suppose $f:X\to G$ embeds $X$ in a topological
[$W$-group](../../properties/embeds-in-w-group.md).
Write $d(x,y)=f(x)^{-1}f(y)$.

*Choosing a branch.* We construct $b$ by recursion so that for each
$\alpha<\omega_1$ there is a neighbourhood $W_\alpha$ of the identity with
$$
d(q_{b,n},r_{b,n,e_\alpha(n)})\notin W_\alpha
\qquad(n\in\mathbb N).
$$
Once $b$ is defined below $\alpha$, the set
$A=\{j_\beta(b):\beta\le\alpha\}$ is determined.
The points whose supports contain $j_\alpha(b)$ form an open
neighbourhood of $p_A$. Since $f$ is an embedding and multiplication
is continuous, there are a basic neighbourhood $N$ of $p_A$ and an
identity neighbourhood $W_\alpha$ such that
$x\in N$ and $d(x,y)\in W_\alpha$ imply $j_\alpha(b)\in S(y)$.
Indeed, take a product neighbourhood of $(f(p_A),1)$ whose products
lie in an open set inducing this support condition.

For each coordinate defining $N$ take the branch $c$ indexing it,
using the second entry $c$ for a node $(\beta,c)$. Choose $b(\alpha)$
different from the finitely many values $c(\alpha)$. Then every
$q_{b,n}$ agrees with $p_A$ on those coordinates, whatever the later
digits of $b$. In particular no specified node above $\alpha$ can be
on $b$. Since $r_{b,n,e_\alpha(n)}$ misses $j_\alpha(b)$, the required
exclusions follow.

*Defeating the neighbourhood strategy.* Fix a winning strategy at $1$
and write $d_{n,t}=d(q_{b,n},r_{b,n,t})$.
For fixed $n$, all but finitely many $t$ have $r_{b,n,t}$ in any
given neighbourhood of $q_{b,n}$, since each coordinate rules out at
most one label. Thus every identity neighbourhood contains $d_{n,t}$
for all $n$ simultaneously for all but countably many $t$.

For each finite history of pairs $(n,t)$, choose a label $t'$ such
that all $d_{n,t'}$ belong to the strategy's next neighbourhood after
the corresponding history of differences. Starting from the empty
set, repeatedly adjoin all labels chosen for histories using the
available labels, including the empty history. The union $M$ after
countably many stages is countable and closed under these choices.

Choose $\alpha<\omega_1$ bounding $M$. At each round take the chosen
$t'\in M$ and any $n$ with $e_\alpha(n)=t'$. This gives a legal play
of differences all outside $W_\alpha$, contradicting convergence to
the identity. $\blacksquare$
