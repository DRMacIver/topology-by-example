---
name: 'A colouring realising every finite matrix on a scale'
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Scale.color_matrix
references:
  - {source: fontanella-velickovic-2011, locator: "Section 4, Lemmas 7–8 and Theorem 14", note: 'The method of coding a table by oscillation. The numerical code here uses a pairing function.'}
---
## Statement

Let $\Gamma$ be the least ordinal of cardinality the [bounding number](bounding-dominating-splitting-numbers.md) $\mathfrak b$ and fix a [$\mathfrak b$-scale](bounding-scales.md) $(f_\alpha)_{\alpha<\Gamma}$. We define a symmetric colouring $c$ of distinct pairs of ranks by natural numbers.

*The numerical code.* Use the bijection $P\colon\mathbb N^2\to\mathbb N$ given by
$$
 P(r,b)=
 \begin{cases}
 b^2+r & r<b,\\
 r^2+r+b & r\geq b.
 \end{cases}
$$
Indeed the pairs with maximum entry $d$ give exactly the integers from $d^2$ to $(d+1)^2-1$, once each. If $P(r,b)=k$ and $P(m,l)=b$, put $q(k)=m$.

*The tables.* A table has a length $p\in\mathbb N$ and finitely many entries $(s,t,v)$ with $s,t\in\mathbb N^p$ and $v\in\mathbb N$. Enumerate all tables as $(T_m)_{m\in\mathbb N}$. They form a countably infinite set. To read a table on the ordered pair of strings $s,t$, take the value $v$ of a matching entry. Fix a choice in advance in case of a tie, and return $0$ if there is no match.

*The colouring.* For $\alpha<\beta$, let $T_m$ be the table with index
$$
 m=q\bigl(\operatorname{osc}(f_\alpha,f_\beta)\bigr),
$$
where [oscillation](todorcevic-oscillation-matrix.md) counts upward crossings. If $T_m$ has length $p$, let $c(\alpha,\beta)=c(\beta,\alpha)$ be its value on $f_\alpha\!\upharpoonright p,f_\beta\!\upharpoonright p$ in that order.

Let $I$ be finite and $S\subseteq\Gamma$ cofinal. For each $a\in S$ let $(x_i(a))_{i\in I}$ be a tuple of distinct ranks in $\Gamma$. Assume that for each $i$ and each $\gamma<\Gamma$ we have $x_i(a)>\gamma$ for all sufficiently large $a\in S$. For every $u\colon I\times I\to\mathbb N$ there are $a,b\in S$ such that
$$
 x_i(a)<x_j(b),\qquad c(x_i(a),x_j(b))=u(i,j)
 \quad(i,j\in I).
$$

## Proof

If $I$ is empty take any $a,b\in S$. Otherwise we arrange that all pairs read the same table, with the strings identifying which entry to use.

*Fixing the strings.* Distinct ranks give distinct scale functions. At each $a\in S$ there is therefore a length $p$ at which the initial segments of the finitely many functions $f_{x_i(a)}$ are pairwise distinct. There are only countably many choices of a length and a tuple of strings of that length. Since $\mathfrak b$ is [uncountable](bounding-number-bounds.md) and [regular](bounding-number-regular.md), some one choice $(p,(s_i)_{i\in I})$ works on a cofinal $S'\subseteq S$. Choose $m$ so that $T_m$ has length $p$ and consists of the entries $(s_i,s_j,u(i,j))$ for $i,j\in I$. The pair of strings determines the value uniquely.

*Fixing the table.* Apply the [oscillation matrix theorem](todorcevic-oscillation-matrix.md) to $S'$ and bound all its offsets $h(i,j)$ by $L$. Put $b_0=P(m,L+1)$, so $b_0\geq L+1$. For every $0\leq r\leq L$ we have
$$
 b_0^2+r=P(r,b_0),\qquad q(b_0^2+r)=m.
$$
Take the two tuples supplied by the theorem for the common increment $b_0^2$. Each rank on the left is smaller than each rank on the right. Hence each comparison uses $T_m$ with the left string first, giving precisely the prescribed value $u(i,j)$. $\blacksquare$
