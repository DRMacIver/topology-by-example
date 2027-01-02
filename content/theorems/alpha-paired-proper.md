---
name: 'Paired diagonals for iterated limits are invariant under proper surjections with first-countable fibres'
kind: general
concerns:
  properties: [alpha-4, first-countable, t2]
status: lean
lean: TopologyByExample.Alpha.pairedLimits_proper_iff
---
## Statement

Say that a space admits *paired diagonals for iterated limits* if
whenever $s(i,j)\to w_i$ as $j\to\infty$ and $w_i\to x$,
there is a strictly increasing $t:\mathbb N\to\mathbb N$ with
$$
 s(t(2n),t(2n+1))\longrightarrow x.
$$

Let $f:X\to Y$ be a proper surjection, meaning a continuous closed
surjection with compact fibres. If $X$ is Hausdorff and each fibre
is first countable, then $X$ admits paired diagonals for iterated
limits if and only if $Y$ does.

## Proof

We use a simple way of obtaining a paired diagonal. If one has
$s(i_n,j_n)\to x$ with $n\le i_n<j_n$, pass to a subsequence so
that $i_{n'}>j_n$ at successive retained indices. The retained pairs
now concatenate to a strictly increasing $t$.

*From $X$ to $Y$.* Lift every entry of a matrix in $Y$ to $X$.
By the [subsequence lifting lemma](alpha-proper-lift-sequence.md),
in row $i$ retain a subsequence converging to some $a_i$ with
$f(a_i)=w_i$. Trim away columns with original index at most $i$.
Since $f(a_i)\to x$, apply the lemma again to obtain a subsequence
of the $a_i$ tending to a point over $x$. Use the corresponding rows
in $X$ and take a paired diagonal. Its projection converges to $x$
and uses original indices $n\le i_n<j_n$. This suffices by the
first paragraph.

*From $Y$ to $X$.* Take a matrix in $X$. Use the decreasing neighbourhoods
$V_n$ at $x$ from the [same lemma](alpha-proper-lift-sequence.md).
Choose $i_n\ge n$ with $w_{i_n}\in V_n$. Trim row $i_n$ to a tail
entirely in $V_n$ with all original column indices greater than
$i_n$. Project the resulting matrix to $Y$ and take a paired
diagonal there. Its original terms $v_n$ lie in
$V_{t(2n)}\subseteq V_n$ and their images tend to $f(x)$.
Thus $v_n\to x$ by the lemma. The original indices again satisfy the
inequalities of the first paragraph. $\blacksquare$

In the ascent argument it is enough to solve this particular
projected matrix. In particular if $f$ identifies all the $w_i$ with
$x$, only the [common-limit property](alpha-4-subsequence-diagonal.md)
at the image point is needed.
