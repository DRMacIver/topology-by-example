---
name: 'Mutual membership in the lower power'
order: 2
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.mutual_pair
---
## Statement

Let $n\geq0$. For each $a<\Gamma$ take $x(a)\in X_n^n$ and a neighbourhood $U_a$ of $x(a)$. There are distinct $a,b<\Gamma$ with $x(a)\in U_b$ and $x(b)\in U_a$. The points need not be distinct.

## Proof

We first fix the sheet labels and the finitely many ordinary coordinates read in each neighbourhood. The spare sheet then allows a single colour comparison to cover every test, including a test at a point's own rank.

*Common finite data.* For each $a$ take a basic box about $x(a)$ contained in $U_a$. Require agreement with $x(a)$ on the sheet labels in every coordinate. Take the union of the finitely many sets of tested scale positions and the union of the finitely many sets of tested ranks. Requiring agreement at these positions and ranks in every coordinate still suffices for membership in $U_a$. Write $A_a\subseteq\mathbb N$ for the positions and $Z_a\subseteq\Gamma$ for the ranks.

Since $\mathfrak b$ is [uncountable](../../../theorems/bounding-number-bounds.md) and [regular](../../../theorems/bounding-number-regular.md), pass to a cofinal set of indices with fixed $A_a=A$ and $|Z_a|=m$. Indeed these data have only countably many possible values. Enumerate $Z_a$ as $(z_k(a))_{k<m}$. By the same argument pass to a cofinal subset $S$ on which the sheet labels and all scale entries at the positions in $A$ are fixed. For $a\in S$ write
$$
 x_i(a)=(s_i,\alpha_i(a))\qquad (i<n).
$$

*An unused sheet.* Choose $d\in\{0,\ldots,n\}$ missing from the $n$ labels $s_i$. Let $c_d$ agree with the original colouring $c$ off the diagonal and take the value $d$ on the diagonal. For any rank $\beta$ and $a\in S$,
$$
 t_\beta(x_i(a))=1
 \quad\Longleftrightarrow\quad
 c_d(\alpha_i(a),\beta)\bmod(n+1)\ne s_i .
$$
Indeed the formula holds by definition at unequal ranks, and at equal ranks both sides hold by the choice of $d$.

*Agreement of tests.* Apply the [matching theorem](../../../theorems/todorcevic-matching.md) to the combined tuples
$$
 \bigl((\alpha_i(a))_{i<n},(z_k(a))_{k<m}\bigr)
 \qquad (a\in S)
$$
using the chosen $d$. We get distinct $a,b$ for which each comparison between tuples agrees with both corresponding internal comparisons. In particular
$$
 c_d(\alpha_i(a),z_k(b))=c_d(\alpha_i(b),z_k(b)).
$$
Thus $x(a)$ agrees with $x(b)$ on every rank test used at $b$, and the earlier choices give agreement on all other prescribed coordinates. Hence $x(a)\in U_b$. Comparing $z_k(a)$ with $\alpha_i(b)$ and using symmetry of $c_d$ gives agreement on the tests at $a$, so $x(b)\in U_a$. For $n=0$ the tuples in $X_0^0$ are all empty and the same conclusion holds. $\blacksquare$
