---
name: The dense convex set has at most $\mathfrak c$ points
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Sweep30E1.PCompactConvex.cardinalMk_le
order: 10
---
## Statement

The set $C$ has at most $\mathfrak c$ points.

## Proof

We define sets $C_\alpha\subseteq Q$ by recursion on $\alpha<\omega_1$. Let $B_\alpha=\bigcup_{\beta<\alpha}C_\beta$. The set $C_\alpha$ consists of the points of $D$ and of $B_\alpha$, all convex combinations of two points of $B_\alpha$, and the $\mathcal U$-limits of all sequences in $B_\alpha$.

If $B_\alpha$ has at most $\mathfrak c$ points, then so has $C_\alpha$, since there are at most $\mathfrak c$ sequences in a set with at most $\mathfrak c$ points. By induction every $C_\alpha$ has at most $\mathfrak c$ points. So has the union $C'$ of the sets $C_\alpha$, because $\aleph_1\le\mathfrak c$.

The set $C'$ contains $D$. The sets $C_\alpha$ increase with $\alpha$. Any countable subset of $C'$ lies in some $B_\alpha$ with $\alpha<\omega_1$, because [countable sets of countable ordinals are bounded](../../omega-one/results/countable-sets-bounded.md). So $C'$ is convex and contains the $\mathcal U$-limits of its sequences. Hence $C\subseteq C'$. $\blacksquare$
