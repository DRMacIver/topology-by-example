---
value: true
status: lean
lean: TopologyByExample.ReverseNatExtensionOmegaOne.ultraconnectedSpace
---
## Proof

We show that for any two points $p, q \in Y$, the closures $\overline{\{p\}}$ and $\overline{\{q\}}$ meet.

For every $x \in X$ and every $n \in \mathbb{N}$, we have $\iota_2(n) \in \overline{\{\iota_1(x)\}}$: any open neighbourhood $W$ of $\iota_2(n)$ meets $\iota_2(\mathbb{N})$, hence contains $\iota_1(X)$ and in particular $\iota_1(x)$. For any $m, n \in \mathbb{N}$ with $m \le n$, we have $\iota_2(n) \in \overline{\{\iota_2(m)\}}$: any open neighbourhood $W$ of $\iota_2(n)$ has $\iota_2^{-1}(W)$ downward closed in $\mathbb{N}$, so $\iota_2(m) \in W$.

Now take $p, q \in Y$. If $p = \iota_1(x)$ and $q = \iota_1(y)$, then $\iota_2(0) \in \overline{\{p\}} \cap \overline{\{q\}}$. If $p = \iota_1(x)$ and $q = \iota_2(n)$, then $\iota_2(n) \in \overline{\{p\}} \cap \overline{\{q\}}$, and exchanging the roles of $p$ and $q$ handles $p = \iota_2(m)$ and $q = \iota_1(y)$. If $p = \iota_2(m)$ and $q = \iota_2(n)$, then $\iota_2(\max(m, n)) \in \overline{\{p\}} \cap \overline{\{q\}}$. Thus $Y$ is ultraconnected. $\blacksquare$

Since [ultraconnected spaces are normal](../../theorems/ultraconnected-implies-normal.md), [ultraconnected spaces are strongly connected](../../theorems/ultraconnected-implies-strongly-connected.md), and [ultraconnected spaces are path connected](../../theorems/ultraconnected-implies-path-connected.md), the space $Y$ is normal, strongly connected, and path connected. Moreover, because $Y$ is [scattered](scattered.md) (hence T₀ by [scattered spaces are T₀](../../theorems/scattered-implies-t0.md)) and has at least two points, [an ultraconnected R₀ space is indiscrete](../../theorems/ultraconnected-r0-implies-indiscrete.md) implies that $Y$ is not R₀.
