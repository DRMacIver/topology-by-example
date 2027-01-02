---
name: The homeomorphisms preserve the summands
order: 1
status: lean
lean: TopologyByExample.SharpGraphs.ReflectedGraphSum.homeomorphisms
---
## Statement

Every homeomorphism $f$ of $R_n$ satisfies $f^6=\mathrm{id}$. The spaces $R_n$ are pairwise not homeomorphic.

Every homeomorphism $f$ of $X$ satisfies $f(R_n)=R_n$ for all $n\in\mathbb N$. So the homeomorphisms of $X$ are exactly the unions of homeomorphisms of
the summands.

## Proof

By the description of the [homeomorphisms](../../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md) of $R_n$, every homeomorphism of $R_n$ acts on the coordinate $\pi_k$ as a map
$v\mapsto\varepsilon_kv+c_k$ with a sign $\varepsilon_k=\pm1$, where $\varepsilon_*=1$. The coordinates $\pi_k$ determine the points of $R_n$. Call the signs $\varepsilon_j$ for $j\in J$ the *signs* of the homeomorphism.
The homeomorphism determines them. For $\pi_j$ has the values $0$ and $\theta$, and if $v\mapsto v+c$ and $v\mapsto-v+c'$ agree at $0$ and $\theta$, then $c=c'$ and $2\theta=0$. This is false, since $F$ has characteristic $3$ and $\theta\ne0$.

*Claim: two homeomorphisms $f$ and $g$ of $R_n$ have the same signs if and only if $(f^{-1}g)^3=\mathrm{id}$.* If they have the same signs, then $f^{-1}g$ acts on each $\pi_k$ as a translation by a vector $v_k$, and
$3v_k=0$. Otherwise there is a $j\in J$ for which $f^{-1}g$ acts on $\pi_j$ as $v\mapsto-v+c$. This map is its own inverse, so $(f^{-1}g)^3$ acts in the same way. If $(f^{-1}g)^3$ were the identity, then
$-v+c=v$ for all values $v$ of $\pi_j$. The coordinate $\pi_j$ has the values $0$ and $\theta$. So we would have $c=0$ and $2\theta=0$, which is false.

*The exponent.* For every homeomorphism $f$ all signs of $f^2$ are $1$. The claim for $\mathrm{id}$ and $f^2$ gives $f^6=\mathrm{id}$.

*The spaces are pairwise not homeomorphic.* By the claim the relation $(f^{-1}g)^3=\mathrm{id}$ is an equivalence relation on the homeomorphism group of $R_n$, and there are at most $2^n$ classes. All combinations of signs occur. Indeed, for
$I\subseteq J$ there is a point $x\in R_n$ with $\pi_j(x)=\theta$ for $j\in I$, and with all other coordinates $\pi_k$ equal to $0$. The homeomorphism that maps $0$ to $x$ has the sign
$-1$ exactly for $j\in I$. So there are exactly $2^n$ classes. This number depends only on the group, so it is a topological invariant.

*The sum.* The graphs $R_n$ are [connected](../../../theorems/transversal-graph-no-cut-points.md). So the claim on $X$ follows from the theorem on
[sums of pairwise nonhomeomorphic connected spaces](../../../theorems/sum-nonhomeomorphic-connected-pieces.md). $\blacksquare$
