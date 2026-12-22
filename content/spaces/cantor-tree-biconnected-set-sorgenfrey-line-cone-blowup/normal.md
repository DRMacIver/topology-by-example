---
value: true
status: lean
lean: TopologyByExample.LiphamCone.SorgenfreyCone.normalSpace
---
## Proof

The fibre, the Sorgenfrey line, is regular and Lindelöf, hence
[normal](../../theorems/regular-lindelof-implies-normal.md). We show that $X$ is normal whenever $F$ is.

Let $A, B$ be disjoint closed subsets of $X$. Their traces on $\Phi \cong F$ lie in disjoint open sets
$U_A, U_B$ of $F$. For each point of $A \cap \Phi$, with fibre coordinate $f$, choose a basic
neighbourhood $N(V_f, \varepsilon_f)$ that misses $B$, with $V_f \subseteq U_A$ and
$\varepsilon_f < 1/2$, and let $G_A$ be the union of the sets $N(V_f, \varepsilon_f / 2)$. Define $G_B$
in the same way. These are disjoint open sets covering $A \cap \Phi$ and $B \cap \Phi$.

No point $z = (x, \gamma(s))$ of $B \cap G$, where $s = d(x, p)$, lies in $\overline{G_A}$. Suppose it
did. Since the points of $G_A$ have $d(\cdot, p) \le 1/4$ and cone height at least $3/4$, so does $z$;
in particular $s$ is interior to some $I_k$, and near $z$ the curve has the constant fibre coordinate
$f_{n_k}$. Let $h \ge 3/4$ be the height of $\gamma(s)$. Arbitrarily near $z$ there is a point of $G_A$
whose distance from $p$ exceeds $s/2$ and, if $h < 1$, whose height is less than $(1 + h)/2$. It lies
in some $N(V_f, \varepsilon_f / 2)$, so $f_{n_k} \in V_f$, $s < \varepsilon_f$ and
$h > 1 - \varepsilon_f$. Thus $z \in N(V_f, \varepsilon_f)$, which misses $B$. Similarly no point of
$A \cap G$ lies in $\overline{G_B}$.

Finally, $G$ is metrizable, so the separated sets $A \cap G$ and $B \cap G$ have disjoint open
neighbourhoods $O_A, O_B$ in $G$. Then $G_A \cup (O_A \setminus \overline{G_B})$ and
$G_B \cup (O_B \setminus \overline{G_A})$ are disjoint open sets containing $A$ and $B$. $\blacksquare$
