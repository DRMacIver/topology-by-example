---
name: 'Hausdorff symmetrizable Fréchet–Urysohn spaces are semimetrizable'
kind: implication
hypotheses: [frechet-urysohn, symmetrizable, t2]
conclusion: semimetrizable
status: lean
lean: TopologyByExample.SatD.frechet_t2_symmetrizable_semi
---
## Statement

Every [Fréchet–Urysohn](../properties/frechet-urysohn.md) [Hausdorff](../properties/t2.md) [symmetrizable](../properties/symmetrizable.md) space is [semimetrizable](../properties/semimetrizable.md). In particular it is first countable.

## Proof

Let $d$ be a symmetric distance such that a set is open exactly when it contains a ball about each of its points, and write $B(x,r)=\{y:d(x,y)<r\}$.

*Claim: if $x_k\to x$ then $d(x_k,x)\to0$.* Suppose not. Then for some $r>0$ there is a subsequence $(y_k)$ with $d(y_k,x)\ge r$ for all $k$; it still converges to $x$. Let $A=\{y_k:k\in\mathbb N\}$. The set $A\cup\{x\}$ is compact, hence closed, since $X$ is Hausdorff. We show that $X\setminus A$ is open. The point $x$ lies outside $A$, because $d(y_k,x)\ge r>0$ forces $y_k\ne x$, and the ball $B(x,r)$ misses $A$. A point $z\notin A\cup\{x\}$ lies in the open set $X\setminus(A\cup\{x\})$, so some ball about $z$ lies in it, and so misses $A$. Hence $A$ is closed. But $x\in\overline A$ and $x\notin A$, a contradiction.

*Balls are neighbourhoods.* Fix $x$ and $n$, and suppose $B(x,1/n)$ is not a neighbourhood of $x$. Then $x$ lies in the closure of $X\setminus B(x,1/n)$, and since $X$ is Fréchet–Urysohn there is a sequence in $X\setminus B(x,1/n)$ converging to $x$. This contradicts the claim.

Every neighbourhood of $x$ contains the interior of itself, an open set, hence a ball about $x$. So the balls $B(x,1/n)$ form a neighbourhood base at each point, and $X$ is semimetrizable. $\blacksquare$
