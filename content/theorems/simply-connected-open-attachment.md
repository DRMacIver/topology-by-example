---
name: Adjoining a simply connected open set along a simply connected intersection
kind: general
concerns: {properties: [simply-connected, path-connected, locally-path-connected]}
status: lean
lean: TopologyByExample.SimplyConnectedAttachment.bijective
---
## Statement

Let $X=U\cup V$ be an open cover. Suppose $U$ is path connected,
locally path connected and covered by simply connected open sets.
If $V$ and $U\cap V$ are simply connected, then inclusion induces
an isomorphism $\pi_1(U,x)\to\pi_1(X,x)$ for each $x\in U$.

## Proof

By subdivision a loop at $x$ travels through finitely many pieces
in $U$ or $V$. Replace each excursion through $V$ by a path in
$U\cap V$ joining its endpoints. This does not change its class
since $V$ is simply connected, giving surjectivity.

For injectivity take the universal cover of $U$. It exists under
the local hypotheses. It is trivial over the simply connected open
overlap $U\cap V$. Choose a trivialisation there, and glue this
cover to the trivial cover of $V$ with the same fibre. The
trivialisation makes the result a covering over $X$ restricting
to the original cover over $U$. Any loop in $U$ nullhomotopic
in $X$ lifts to a closed loop in the new cover, hence to a closed
loop in the universal cover of $U$. Contract there and project
back to $U$. $\blacksquare$
