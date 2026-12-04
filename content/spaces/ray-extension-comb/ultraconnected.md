---
value: true
status: lean
lean: TopologyByExample.RayExtensionComb.ultraconnectedSpace
---
## Proof

We show that for any two points $p, q \in Y$, the closures $\overline{\{p\}}$ and $\overline{\{q\}}$ meet.

First, for every $x \in X$ and every $r \in \mathbb{R}$, we have $\iota_2(r) \in \overline{\{\iota_1(x)\}}$: any open neighbourhood $W$ of $\iota_2(r)$ has nonempty intersection with $\iota_2(\mathbb{R})$, hence satisfies $\iota_1(X) \subseteq W$, so $\iota_1(x) \in W$. Second, for any $r, s \in \mathbb{R}$ with $r \le s$, we have $\iota_2(r) \in \overline{\{\iota_2(s)\}}$: any open neighbourhood $W$ of $\iota_2(r)$ has $\iota_2^{-1}(W)$ upward closed in $\mathbb{R}$, so $\iota_2(s) \in W$.

Now take $p, q \in Y$. If $p = \iota_1(x)$ and $q = \iota_1(y)$, then $\iota_2(0) \in \overline{\{p\}} \cap \overline{\{q\}}$. If $p = \iota_1(x)$ and $q = \iota_2(s)$, then $\iota_2(s) \in \overline{\{p\}} \cap \overline{\{q\}}$, and exchanging the roles of $p$ and $q$ handles $p = \iota_2(r)$ and $q = \iota_1(y)$. If $p = \iota_2(r)$ and $q = \iota_2(s)$, then $\iota_2(\min(r, s)) \in \overline{\{p\}} \cap \overline{\{q\}}$. Thus $Y$ is ultraconnected. $\blacksquare$

Since [ultraconnected spaces are normal](../../theorems/ultraconnected-implies-normal.md), [ultraconnected spaces are strongly connected](../../theorems/ultraconnected-implies-strongly-connected.md), and [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md), the space $Y$ is normal, strongly connected, and path connected. Moreover, as $Y$ is [T₀](t0.md) with at least two points, [an ultraconnected R₀ space is indiscrete](../../theorems/ultraconnected-r0-implies-indiscrete.md) implies that $Y$ is not R₀.
