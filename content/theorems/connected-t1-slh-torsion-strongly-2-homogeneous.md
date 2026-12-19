---
name: "Connected strongly locally homogeneous $T_1$ spaces with torsion homeomorphism group are strongly 2-homogeneous"
kind: implication
hypotheses: [connected, t1, strongly-locally-homogeneous, torsion-homeomorphism-group]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.HomeoGroups.stronglyTwoHomogeneous_of_torsion
---
## Statement

Let $X$ be a [connected](../properties/connected.md) [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
[$T_1$](../properties/t1.md) space whose homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md).
Then $X$ is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

If $X$ is empty there are no ordered pairs to consider. Otherwise, by the [cut-point criterion](connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous.md) it is enough to
find a point $x$ that does not disconnect $X$. In fact no point does. Suppose that
$X \setminus \{x\} = A \cup B$ with $A$ and $B$ disjoint, nonempty and open in $X \setminus \{x\}$, hence open in $X$
because $\{x\}$ is closed.

*Connectedness of the two sides with $x$ restored.* The set $A \cup \{x\} = X \setminus B$ is connected. Indeed, suppose that open sets $U \ni x$ and $V$ in $X$ have disjoint nonempty traces covering $X \setminus B$.
The trace on $V$ equals $A \cap V$, so it is open in $X$. It also equals $(X \setminus B) \setminus U$, so it is closed in $X$. A nonempty open and closed proper subset of $X$ is
impossible. Likewise $B \cup \{x\}$ is connected. Consequently a connected subset of $X \setminus \{x\}$ lies in
$A$ or in $B$.

*A homeomorphism of infinite order.* Choose $a \in A$ and $b \in B$. The point $x$ is not isolated, since $\{x\}$ is closed and $X$ is connected with
more than one point. Strong local homogeneity inside the open set $X \setminus \{a, b\}$ gives a homeomorphism $h$
fixing $a$ and $b$ with $h(x) = y \neq x$. Exchanging the roles of $A$ and $B$ if necessary, $y \in A$.
The connected set $h(B \cup \{x\})$ contains $b \in B$ and $y \in A$, so it contains $x$, and therefore
$x \notin h(A)$. Then $h(A \cup \{x\})$ is a connected subset of $X \setminus \{x\}$ containing $a$, so
$h(A) \subseteq A$. Since $y = h(x)$ is in $A$ but not in $h(A)$, every power $h^n$ with $n \geq 1$ maps $A$
into $h(A)$, a set that misses $y \in A$. Hence no positive power of $h$ is the identity, contradicting the
hypothesis. $\blacksquare$
