---
name: 'Simultaneous jumps after finite segments of a scale'
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Scale.exists_split
references:
  - {source: fontanella-velickovic-2011, locator: "Section 4, Theorem 13, Claim 3", note: 'Simultaneous splitting for tuples. The cuts here may have equal lengths.'}
---
## Statement

Write $\Gamma$ for the least ordinal of cardinality the [bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$. Fix a [$\mathfrak b$-scale](bounding-scales.md) $(f_\alpha)_{\alpha<\Gamma}$. Let $I$ be finite and write $x_i(a)$ for the $i$th entry of a tuple of ranks in $\Gamma$ indexed by $a<\Gamma$. Put $F_{a,i}=f_{x_i(a)}$.

Let $S\subseteq\Gamma$ be cofinal. Suppose that each $x_i(a)$ tends to infinity along $S$, so for every $\gamma<\Gamma$ it exceeds $\gamma$ for all sufficiently large $a\in S$.

A *split* on $S$ consists of $a_*\in S$ and positive integers $m_i$ such that for every $M\in\mathbb N$ cofinally many $a\in S$ satisfy, simultaneously for all $i$,
$$
 F_{a,i}\!\upharpoonright m_i=F_{a_*,i}\!\upharpoonright m_i,
 \qquad F_{a,i}(m_i)>M.
$$
Here the restriction to $m$ includes exactly the entries indexed by $k<m$. For every $N\in\mathbb N$ there is a split on $S$ with every $m_i>N$.

## Proof

If $I$ is empty any $a_*\in S$ suffices. Otherwise we first find a position at which all the functions in a tuple can be made large together. We then locate the first such change in each coordinate.

*Recurrent initial segments.* For a fixed length $l$ there are only countably many possible tuples of initial segments of length $l$. Discard the indices for which some such tuple occurs only on a bounded subset of $S$. Over all lengths this removes only a countable union of bounded sets, which is bounded since $\mathfrak b$ is [uncountable](bounding-number-bounds.md) and [regular](bounding-number-regular.md). Every finite initial segment still represented occurs cofinally in $S$. Pass to a cofinal set $T$ of remaining indices with the same tuple of initial segments of length $N+1$.

*A common position.* For some $K\in\mathbb N$ the values
$$
 \min_{i\in I} F_{a,i}(K),\qquad a\in T,
$$
are unbounded in $\mathbb N$. Otherwise bound them by $g(K)$ for each $K$. For any $\gamma<\Gamma$ choose one $a\in T$ with all $x_i(a)>\gamma$. For every sufficiently large $K$ we have $f_\gamma(K)<F_{a,i}(K)$ for all $i$, by finiteness of $I$. This gives $f_\gamma(K)<g(K)$ eventually, contradicting unboundedness of the scale.

*The individual cuts.* For each $r\in\mathbb N$ choose $a_r\in T$ with every $F_{a_r,i}(K)>r$. Apply the [thinning lemma](todorcevic-thinning.md) on $\mathbb N$ to all the maps $r\mapsto F_{a_r,i}(k)$ for $i\in I$ and $k\leq K$. On the resulting infinite subset each map is constant or tends to infinity. For coordinate $i$ let $m_i$ be the first position where it tends to infinity. Position $K$ has this property, while positions through $N$ are constant. Thus $N<m_i\leq K$.

Choose any retained $a_r$ for $a_*$. All earlier entries before $m_i$ agree with those at $a_*$ for each coordinate $i$. For a given $M$ choose a retained $r$ so large that all entries in positions $m_i$ exceed $M$. The tuple of initial segments of length $K+1$ at $a_r$ occurs cofinally in $S$, so the same is true of the required agreements and inequalities. $\blacksquare$
