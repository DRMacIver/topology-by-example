---
name: Separable if and only if there is a countable cofinal subset
status: lean
lean: Topology.IsUpper.separableSpace_iff
order: 11
---
## Statement

Let $X$ be a linearly ordered set with its right order topology. Then $X$ is separable if and only
if some countable subset $C \subseteq X$ is *cofinal*: every $x \in X$ has some $c \in C$ with
$x \le c$.

## Proof

*If $C$ is countable and cofinal.* Let $U$ be a nonempty open set and $u \in U$. There is $c \in C$
with $u \le c$, and $c \in U$ since [every open set is an upper set](open-sets-chain.md). So $C$
meets every nonempty open set, and it is dense.

*If $X$ is separable.* If $X$ has a greatest element $t$, then $\{t\}$ is countable and cofinal.
Otherwise let $D$ be a countable dense set. For $x \in X$ there is $y > x$, so the open ray
$(x, \to)$ is nonempty and meets $D$ in some $d > x$. So $D$ is cofinal. $\blacksquare$
