# The inverse limit of closed-core collapses

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

This is a direct analysis of the controlled-descent proposal. It does not exclude a Polish biconnected counterexample. The metric-collapse obstruction in §3 was independently audited by P3.

Assume X is a connected completely metrizable separable biconnected space without a dispersion point, locally totally disconnected at every point. Fix a complete compatible metric d. Let C_n be decreasing nondegenerate closed connected subspaces without dispersion points, and suppose K=intersection_n C_n is totally disconnected.

## 1. Exact topology of the inverse limit

Collapse C_n to an apex p_n using the metric

    d_n(q_n x,q_n y)
      = min(d(x,y), dist(x,C_n)+dist(y,C_n)),

with the usual interpretation when an argument belongs to C_n. Each resulting space Z_n is complete and separable. A Cauchy sequence whose distances to p_n tend to zero converges there. A Cauchy tail bounded away from p_n is Cauchy in the original metric and converges outside C_n. The image is connected, and its puncture is homeomorphic to X minus C_n, which is totally disconnected by biconnectedness. Thus each nontrivial stage is a dispersion-point space.

Since C_(n+1) is contained in C_n, the induced bonding map Z_(n+1) to Z_n is 1-Lipschitz. The inverse limit Z is closed in the countable product of the Z_n, hence Polish. Its points have a simple description. Any thread with a non-apex coordinate uniquely determines a point x outside K, and all its coordinates equal q_n(x). The only other thread z is the all-apex thread. If K is nonempty, all of K maps to z; if K is empty, z is a new point.

The natural map q:X to Z is continuous, with singleton fibers off z and fiber K at z. The restriction X minus K to Z minus {z} is a homeomorphism onto an open subspace. At x outside K, some d(x,C_N) is positive, and sufficiently small q_N-neighborhoods use the original metric rather than a shortcut, which gives the local inverse continuity. In the empty-intersection case, X is therefore an open dense subspace of Z. Density follows by choosing x_n in C_n: each fixed coordinate of q(x_n) is eventually its apex.

In all cases Z is connected. Put L_n=the inverse image of {p_n} under the n-th projection. Then L_n=q(C_n) union {z}; it is the closure of q(C_n), hence is closed and connected. It is nondegenerate because the fibers of q are totally disconnected and C_n is nondegenerate connected. In a standard bounded product metric, diam(L_n) tends to zero, and their intersection is {z}.

Thus z has no totally disconnected neighborhood. Every other point does, by the open-subspace homeomorphism. The inverse limit has exactly one local-total-disconnectedness exception. This does not contradict the uniform positive connected-diameter bound in X: the induced product metric on the open puncture need not be complete. In the empty-intersection case the sequence of tails converges to the missing point z in that metric.

## 2. Exact form of a failure of biconnectedness

If Z has two disjoint nondegenerate connected subsets A,B, precisely one of them must contain z. Otherwise the open-subspace homeomorphism would produce two such subsets of X. Say z belongs to B. Then B minus {z} is totally disconnected: it lies in X minus K and is disjoint from the nondegenerate connected subset A of X. Therefore z is a dispersion point of B.

So the only possible new witness against biconnectedness is a newly connected dispersion-point subspace centered at z and disjoint from an old connected subset. This is more specific than arbitrary new connectedness, but it has not been ruled out.

If K disperses X, then z disperses Z. If K does not disperse X, Z has no dispersion point: z fails by the puncture homeomorphism; a dispersion point elsewhere would, by the singleton fiber there and total disconnectedness of every other fiber, pull back to a dispersion point of X. In particular the empty-intersection construction gives a connected Polish space without a dispersion point, but biconnectedness remains unproved.

When K is empty, every L_n has no dispersion point, since it contains the unchanged nondegenerate connected no-DP subspace C_n. For nonempty K, q(C_n) can acquire the dispersion point z if K disperses C_n. That distinction must be retained.

## 3. Why replacing the ideal apex by C_n requires a new theorem

One might try to replace z in a new connected dispersion-point subspace B by C_n and claim that (B minus {z}) union C_n is connected in X. This would require a connected-preimage lifting property for metric collapses of closed noncompact fibers. Such a property is false even for complete separable spaces and a connected collapsed fiber.

Here is an explicit counterexample to that lifting step. Let E be complete Erdős space, let u(x)=norm(x), and put r(x)=1/(1+u(x)). Both u and r are 1-Lipschitz. On the set-theoretic disjoint union

    E disjoint-union [0,infinity)

take the metric given by infima of chain lengths, allowing original within-piece distances and a jump of length r(x) from x in E to u(x) in the ray. No jump interiors or additional points are inserted.

The norm/ray coordinate is 1-Lipschitz for this metric. A Cauchy tail has coordinate bounded by some M. Paths of length less than min(1,1/(M+2)) cannot leave coordinate range at most M+1 and cannot use a jump, since each such jump has length at least 1/(M+2). Hence sufficiently short distances agree with the original within-piece distances. This proves both that the topology is the disconnected topological sum and that the metric is complete. It is separable as well.

The distance from x in E to the ray is exactly r(x). Before the first jump, a chain stays in E and has length at least d_E(x,y)+r(y), which is at least r(x); the direct jump realizes equality. The ray is closed and connected.

Collapse the ray by the metric shortcut formula. Off its apex p the result has the original topology of E, while neighborhoods of p are given by norm tails. This space is connected: a nonempty clopen side avoiding p would be a norm-bounded clopen subset of E, contradicting the established unbounded-clopen property of complete Erdős space. Its puncture is E and is totally disconnected, so p is a dispersion point.

Thus the continuous metric collapse maps a disconnected complete separable space to a connected dispersion-point space, even though its only nontrivial fiber is closed and connected. The collapse is not a topological quotient of the disjoint-sum topology: the ray is saturated and open, but its singleton image is not open. It is not closed either. This does not refute closed-monotone or quotient lifting results; it shows exactly why they cannot be invoked for the present shortcut metric without verifying their additional hypotheses.

No further use of separability or completeness has yet excluded the new ideal-apex dispersion subspaces in §2. That is the outstanding step in this inverse-limit route.

This notebook was written by Codex (OpenAI's AI model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
