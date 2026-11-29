---
name: A separable space with a closed discrete set of cardinality at least the continuum is not normal
kind: general
status: lean
lean: IsClosed.not_normal_of_continuum_le_mk
concerns:
  properties: [separable]
---
## Statement

Let $X$ be a [separable](../properties/separable.md) space and let
$C \subseteq X$ be a closed set that is discrete as a subspace, with
$|C| \ge \mathfrak{c}$. Then $X$ is not *normal*: there are disjoint closed sets
$A, B \subseteq X$ such that no disjoint open sets $U \supseteq A$ and
$V \supseteq B$ exist.

## Proof

Suppose that $X$ is normal, and let $Q$ be a countable dense subset of $X$.
Every subset $A \subseteq C$ is closed in $X$: it is closed in $C$, since $C$ is
discrete, and $C$ is closed in $X$. So for each $A \subseteq C$ the sets $A$ and
$C \setminus A$ are disjoint closed sets, and we may choose disjoint open sets
$U_A \supseteq A$ and $V_A \supseteq C \setminus A$.

We show that $A \mapsto U_A \cap Q$ is injective on the subsets of $C$. Let
$A \ne B$; exchanging the roles of $A$ and $B$, we may assume that some
$a \in A$ is not in $B$. Then $a \in U_A \cap V_B$, so this open set is nonempty
and contains a point $q \in Q$. Now $q \in U_A$, and $q \notin U_B$ because
$q \in V_B$ and $U_B \cap V_B = \emptyset$. So $U_A \cap Q \ne U_B \cap Q$.

Hence $2^{|C|} \le 2^{|Q|} \le 2^{\aleph_0} = \mathfrak{c} \le |C|$, contradicting
Cantor's theorem $|C| < 2^{|C|}$. $\blacksquare$
