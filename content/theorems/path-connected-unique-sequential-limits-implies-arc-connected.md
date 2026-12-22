---
name: Path-connected spaces with unique sequential limits are arc connected
kind: implication
hypotheses: [path-connected, unique-sequential-limits]
conclusion: arc-connected
status: lean
lean: TopologyByExample.arcConnectedSpace_of_uniqueSequentialLimitsSpace
---
## Statement

Every [path-connected](../properties/path-connected.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md) is
[arc connected](../properties/arc-connected.md).

## Proof

Let $x$ and $y$ be distinct points of $X$, and let $p : I \to X$ be a path from
$x$ to $y$. Form the quotient $Q = I / {\sim}$ where $s \sim t$ iff
$p(s) = p(t)$, with quotient map $q : I \to Q$ and induced continuous injection
$g : Q \to X$. Let $C \subseteq I$ be closed. To show $q^{-1}(q(C))$ is closed
in $I$, take a sequence $(u_n)$ in $q^{-1}(q(C))$ converging to $t \in I$, and
choose $c_n \in C$ with $p(c_n) = p(u_n)$. By compactness of $C$, a subsequence
$(c_{n_k})$ converges to some $a \in C$. Continuity of $p$ yields
$p(c_{n_k}) \to p(a)$ and $p(u_{n_k}) \to p(t)$, so $p(a) = p(t)$ by uniqueness
of sequential limits, giving $t \in q^{-1}(q(C))$. Thus $q$ is a closed
continuous surjection from the compact normal space $I$, so $Q$ is normal and
$T_1$, hence Hausdorff. The continuous path $q : I \to Q$ between the distinct
points $q(0)$ and $q(1)$ therefore contains an injective path $r : I \to Q$ from
$q(0)$ to $q(1)$, and $g \circ r$ is an injective path in $X$ from $x$ to $y$.
$\blacksquare$
