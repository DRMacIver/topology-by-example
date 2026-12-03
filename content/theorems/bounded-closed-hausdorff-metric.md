---
name: Nonempty bounded closed subsets carry the Hausdorff metric
kind: general
status: lean
lean: TopologyByExample.BoundedClosedHausdorff.dist_formula
references:
  - {source: steen-seebach-2e, locator: 'Example 138, pp. 154–155'}
---
## Statement

For a metric space $(X, d)$, let $\mathcal{H}(X)$ consist of all nonempty bounded closed subsets of $X$. For $A, B \in \mathcal{H}(X)$, put
$$g(A, B) = \sup_{a \in A} \inf_{b \in B} d(a, b).$$
Then
$$d_H(A, B) = \max\{g(A, B), g(B, A)\}$$
defines a metric on $\mathcal{H}(X)$. If $X$ is empty, then so is $\mathcal{H}(X)$.

## Proof

If $X$ is empty, it has no nonempty subsets, so $\mathcal{H}(X)$ is empty. Suppose now that $A, B, C \in \mathcal{H}(X)$.

*Well-definedness and nonnegativity.* Fix $a_0 \in A$ and $b_0 \in B$. For every $a \in A$,
$$0 \le \inf_{b \in B} d(a, b) \le d(a, b_0) \le d(a, a_0) + d(a_0, b_0).$$
Since $A$ is bounded, $d(a, a_0)$ is uniformly bounded for $a \in A$, so $g(A, B)$ is a finite nonnegative real number. Exchanging the roles of $A$ and $B$ shows that $g(B, A)$ is also finite and nonnegative, so $d_H(A, B) \in [0, \infty)$.

*Symmetry and separation.* Symmetry $d_H(A, B) = d_H(B, A)$ is immediate from the definition, and $d_H(A, A) = 0$ because $\inf_{b \in A} d(a, b) = 0$ for every $a \in A$. Conversely, if $d_H(A, B) = 0$, then $g(A, B) = 0$, so every $a \in A$ satisfies $\inf_{b \in B} d(a, b) = 0$. Hence $a \in \overline{B} = B$ because $B$ is closed, giving $A \subseteq B$. Exchanging the roles of $A$ and $B$ gives $B \subseteq A$, so $A = B$.

*Triangle inequality.* For any $a \in A$, $b \in B$, and $c \in C$, the triangle inequality in $X$ gives $d(a, c) \le d(a, b) + d(b, c)$. Taking the infimum over $c \in C$ yields
$$\inf_{c \in C} d(a, c) \le d(a, b) + \inf_{c \in C} d(b, c) \le d(a, b) + g(B, C).$$
Taking the infimum over $b \in B$ gives
$$\inf_{c \in C} d(a, c) \le \inf_{b \in B} d(a, b) + g(B, C) \le g(A, B) + g(B, C).$$
Taking the supremum over $a \in A$ then gives $g(A, C) \le g(A, B) + g(B, C) \le d_H(A, B) + d_H(B, C)$. Exchanging the roles of $A$ and $C$ yields $g(C, A) \le d_H(C, B) + d_H(B, A) = d_H(A, B) + d_H(B, C)$, and therefore $d_H(A, C) \le d_H(A, B) + d_H(B, C)$. $\blacksquare$
