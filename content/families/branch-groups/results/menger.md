---
name: 'The Menger game detects the list condition'
order: 17
status: lean
lean: TopologyByExample.ThinBranch.strategic_iff
---
## Statement

The second player has a winning strategy in the
[Menger game](../../../properties/strategically-menger.md)
on $G$ if and only if $B$ admits lists.

## Proof

*From lists to a strategy.* Use the [one-choice strategy](one-choice.md)
for ordinary open covers.

*From a strategy to lists.* Fix a winning strategy. Then $G$ is
Lindelöf by repeatedly playing any one cover, and $B$ is
[thin](covers.md). After a finite history $p$ of covers let
$K(p)$ be the intersection over all next covers of the closures
of the unions of the corresponding responses. This is
[compact](../../../theorems/menger-compact-image-cover.md)
and therefore [finite](../../../theorems/p-space-t1-implies-anticompact.md).
Say that $K(p)$ catches a branch $b\in B$ if some $y\in K(p)$
contains $P(b)$. Only countably many are caught, by
[countable traces](traces.md) on each such $y$.

For a node $t$ put $U(t)=\{x\in G:P(t)\subseteq x\}$.
When $U(t)$ misses $K(p)$, it is a closed Lindelöf set covered
by the complements of response closures at $p$. Retain countably
many one-step extensions of $p$ whose complements suffice for
$U(t)$. Otherwise retain none for this pair $(p,t)$.

For each $t$ begin with the empty history in $H(0,t)$. Let
$H(n+1,t)$ consist of the extensions retained for $(p,t)$ with
$p\in H(n,u)$ for any prefix $u$ of $t$. All these families are
countable. List at $t$ all branches caught by some $K(p)$ with
$p\in H(n,t)$ for some $n$.

Suppose $b\in B$ never appears on a list at its own prefixes.
At a history $p\in H(n,u)$ with $u$ a prefix of $b$, every
point of $K(p)$ misses some node of $P(b)$. By finiteness choose
a prefix $t$ extending $u$ long enough that $U(t)$ misses $K(p)$.
As $P(b)\in U(t)$, some retained extension has response missing
$P(b)$ and belongs to $H(n+1,t)$. Starting with the empty history
and iterating gives a play missing $P(b)$ throughout, a contradiction. $\blacksquare$
