---
name: 'Matching the colours within and between two tuples'
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Scale.matching
---
## Statement

Let $c$ be the [matrix colouring](todorcevic-matrix-colouring.md) on ranks below the initial ordinal $\Gamma$ of cardinality $\mathfrak b$. For a prescribed $d\in\mathbb N$ extend it to all pairs by
$$
 c_d(\alpha,\beta)=
 \begin{cases}
 c(\alpha,\beta) & \alpha\ne\beta,\\
 d & \alpha=\beta .
 \end{cases}
$$

Let $I$ be finite, $S\subseteq\Gamma$ cofinal and $(x_i(a))_{i\in I}$ a tuple of ranks for every $a\in S$, allowing repetitions. There are distinct $a,b\in S$ such that for every $i,j\in I$,
$$
 c_d(x_i(a),x_j(b))
 =c_d(x_i(a),x_j(a))
 =c_d(x_i(b),x_j(b)).
$$

## Proof

*Fixed comparisons.* There are only countably many possible equality patterns and internal colour matrices on the finite set $I$. By [regularity](bounding-number-regular.md) and [uncountability](bounding-number-bounds.md) of $\mathfrak b$, pass to a cofinal subset with both constant. Apply the [thinning lemma](todorcevic-thinning.md) to pass to a further cofinal subset $T$ on which each coordinate is constant or tends to infinity.

If coordinate $i$ is constant then the comparison across $a,b\in T$ is the internal comparison at $b$. If coordinate $j$ is constant it is the internal comparison at $a$. The two internal comparisons already agree.

*Varying coordinates.* Among the coordinates tending to infinity retain one representative of each class of equal coordinates. The retained tuple has distinct entries at every index in $T$. Its internal $c_d$-matrix $u$ is fixed, including the entries $d$ on the diagonal.

If there are no such coordinates choose any two distinct indices of $T$. Otherwise apply the [matrix colouring theorem](todorcevic-matrix-colouring.md) to the retained tuples with prescribed matrix $u$. It supplies $a,b\in T$ with all retained ranks at $a$ below all retained ranks at $b$, so $a\ne b$. Between these tuples $c_d$ agrees with $c$, and hence gives the required internal matrix. Replacing each representative by any member of its class preserves each equality. $\blacksquare$
