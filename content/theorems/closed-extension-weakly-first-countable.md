---
name: Weak first countability of closed extensions
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.weakly-first-countable, result.weakly-first-countable]
status: lean
lean: TopologyByExample.RadialMore.weak_closedExtension
lean_proof: "fun _ ↦ TopologyByExample.RadialMore.weak_closedExtension"
---
## Statement

If $X$ is [weakly first countable](../properties/weakly-first-countable.md), so is its [closed
extension](../operators/closed-extension.md) $X^+$.

## Proof

Let $p$ be the added point, and let $V_n(x)$ be the sets witnessing weak first countability of $X$.
Put $V_n^+(p)=\{p\}$ and $V_n^+(x)=V_n(x)\cup\{p\}$. These are decreasing sequences of sets
containing the given points. Let $U\subseteq X^+$.

If $U$ is open and $x\in U\cap X$, then $U\cap X$ is open in $X$ and $p\in U$, so
$V_n(x)\cup\{p\}\subseteq U$ for some $n$. For $x=p$ there is nothing to show.

Conversely, suppose that every point of $U$ has some $V_n^+$ contained in $U$. If $U$ is nonempty,
then $p\in U$. For each $x\in U\cap X$ some $V_n(x)$ is contained in $U\cap X$, so $U\cap X$ is open
in $X$. Hence $U$ is open. $\blacksquare$
