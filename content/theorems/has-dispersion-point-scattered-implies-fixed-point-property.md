---
name: Scattered spaces with a dispersion point have the fixed-point property
kind: implication
hypotheses: [has-dispersion-point, scattered]
conclusion: fixed-point-property
status: lean
lean: TopologyByExample.fixedPointProperty_of_scattered_dispersionPoint
---
## Statement

Every [scattered](../properties/scattered.md) space with a [dispersion point](../properties/has-dispersion-point.md) has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $p$ be a dispersion point of the scattered space $X$. Write $x\to y$ if $y\in\overline{\{x\}}$. Continuous maps preserve this relation. It has two further properties.

1. If $x\to y$ and $y\to x$, then $x=y$. Indeed, some neighbourhood of a point of $\{x,y\}$ contains no other point of $\{x,y\}$.
2. If $x\to y$ and neither point is $p$, then $x=y$. Indeed, $\{x\}\subseteq\{x,y\}\subseteq\overline{\{x\}}$, so $\{x,y\}$ is a connected subset of the totally disconnected space $X\setminus\{p\}$.

Suppose that a continuous map $f:X\to X$ has no fixed point, and put $c=f(p)\ne p$.

*Neither $c\to p$ nor $p\to c$.* If $c\to p$, then $f(c)\to c$. When $f(c)=p$, (1) gives $c=p$, and when $f(c)\ne p$, (2) gives $f(c)=c$. Both are impossible. If $p\to c$, then $c\to f(c)$. When $f(c)=p$ this says $c\to p$, which has been excluded, and when $f(c)\ne p$, (2) gives $f(c)=c$, which is impossible.

*If $\{x\}$ is open, then $f(x)=c$.* This is clear for $x=p$. If $x\ne p$ and $x\to p$ fails, then $\overline{\{x\}}=\{x\}$ by (2). So $\{x\}$ is a nonempty clopen set that omits $p$, contradicting that $X$ is connected. Therefore $x\to p$, and so $f(x)\to c$. Since $p\to c$ fails, $f(x)\ne p$, and (2) gives $f(x)=c$.

*The contradiction.* Every nonempty open set $U$ has a point isolated in $U$, and that point is open in $X$. Hence the open points are dense. Let $U$ be an open neighbourhood of $f(c)$. The open set $f^{-1}[U]$ contains $c$, so it contains an open point $x$, and $c=f(x)\in U$. Thus $c\to f(c)$. As before, $f(c)=p$ is excluded because $c\to p$ fails, and otherwise (2) gives $f(c)=c$. Both cases are impossible. $\blacksquare$
