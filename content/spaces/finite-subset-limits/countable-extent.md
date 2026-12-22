---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.CodedLimits.not_extent
---
Let $D=\{(\{i^-\},0):i\in I\}$, an uncountable set. We show that every point $p$ of $X$ has a
neighbourhood containing no point of $D$ other than $p$.

* If $p=\hat x$, take $\{p\}$.
* If $p=(x,a)$ with $a\ge1$, take the points $q\ge p$ together with all points $\hat y$. This set
  is open and contains no point of level $0$.
* If $p=(x,0)$, take all points $\hat y$, all points of positive level, and the points $(y,0)$
  such that $y$ contains the same left elements as $x$ and contains every right element of $x$.
  This set is open: use the finite set $N$ of all $n$ with $n^+\in x$ in condition 2. Suppose
  that it contains $(\{i^-\},0)$. Then $x$ has no right elements, and its left elements are those
  of $\{i^-\}$. So $x=\{i^-\}$. $\blacksquare$
