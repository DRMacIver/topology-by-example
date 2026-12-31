---
value: false
status: lean
lean: TopologyByExample.DiscRealProdCantorIntervals.not_hSpace
---
The intervals $I_w$ are pairwise disjoint. At a given stage they lie
inside distinct surviving intervals, and each later closed middle third
lies strictly inside an interval surviving the earlier deletion. Any
connected subset of $X$ projects to at most one point in the discrete
factor. If its second projection met two different $I_w$, it would
contain a compact interval joining points in them. The intersections of
the $I_w$ with this interval would give a countable disjoint closed cover
with two nonempty members, contrary to
[Sierpiński's theorem](../../theorems/sierpinski-theorem.md).
Thus the components are precisely the connected slices $\{r\}\times I_w$.

Suppose $X$ admits an H-space multiplication $\mu : X \times X \to X$ with homotopy unit $e = (r_0, y_0) \in \{r_0\} \times I_{w_0}$, and set $a = (r_0, l_{w_0})$ and $b = (r_0, r_{w_0})$, where $I_{w_0} = [l_{w_0}, r_{w_0}]$. For any $p \in \{r_0\} \times I_w$, the right unit homotopy joins $p$ to $\mu(p, e)$, forcing $\mu(p, e) \in \{r_0\} \times I_w$; then connectedness of $\{r_0\} \times I_{w_0}$ forces $\mu(p, b) \in \{r_0\} \times I_w$. Symmetrically, $\mu(a, p) \in \{r_0\} \times I_w$.

Approaching $a$ from the left via the sequence $x_n = (r_0, l_{w_0 \cdot 0 \cdot 1^n}) \in \{r_0\} \times I_{w_0 \cdot 0 \cdot 1^n}$, the points $\mu(x_n, b) \in \{r_0\} \times I_{w_0 \cdot 0 \cdot 1^n}$ have their second coordinates in $I_{w_0 \cdot 0 \cdot 1^n} \subseteq [l_{w_0 \cdot 0 \cdot 1^n}, l_{w_0}]$. Since $l_{w_0 \cdot 0 \cdot 1^n} \to l_{w_0}$, continuity and the Hausdorff property of $X$ force $\mu(a, b) = a$. Approaching $b$ from the right via $y_n = (r_0, r_{w_0 \cdot 1 \cdot 0^n})$ symmetrically gives $\mu(a, b) = b$, contradicting $l_{w_0} < r_{w_0}$. $\blacksquare$
