---
name: Sets of isolated points in the coherent sheet
status: lean
lean: TopologyByExample.CoherentSheet.sheet_properties
order: 1
---
## Statement

The sets $A_\alpha$ and $B_\alpha$ have the following properties.

1. If $\beta\le\alpha$, then $A_\beta\setminus A_\alpha$ and $B_\beta\setminus B_\alpha$ are finite.
2. The set $A_\alpha\cap B_\beta$ is finite for all $\alpha$ and $\beta$.
3. If $\beta<\alpha$, then $A_\alpha\setminus A_\beta$ is infinite.
4. If $S\subseteq P$ meets every $B_\alpha$ in a finite set, then there is a countable ordinal $\beta$ with $\xi<\beta$ for all $(\xi,n)\in S$.

## Proof

*1.* Let $\beta<\alpha$. If $(\xi,n)$ belongs to one of the two sets, then $\xi<\beta$ and $h_\alpha(\xi)\ne h_\beta(\xi)$ and $n<\max(h_\alpha(\xi),h_\beta(\xi))$. There are only finitely many such points.

*2.* Let $\gamma=\max(\alpha,\beta)$. Since $A_\gamma\cap B_\gamma=\varnothing$, the set $A_\alpha\cap B_\beta$ is contained in the union of $A_\alpha\setminus A_\gamma$ and $B_\beta\setminus B_\gamma$.

*3.* The points $(\beta,n)$ with $n\ge h_\alpha(\beta)$ belong to $A_\alpha$ and not to $A_\beta$.

*4.* Suppose that for some $n$ the set of all $\xi$ with $(\xi,n)\in S$ is infinite. Choose a countably infinite subset $I$ of it. [Countable sets of countable ordinals are bounded](../../omega-one/results/countable-sets-bounded.md), so there is $\alpha<\omega_1$ with $I\subseteq\alpha$. We have $h_\alpha(\xi)>n$ for all but finitely many $\xi\in I$, and for these $\xi$ the point $(\xi,n)$ belongs to $S\cap B_\alpha$. This contradicts the assumption. So $S$ is countable, and the first coordinates of its points are bounded. $\blacksquare$
