---
value: true
status: lean
lean: instance
---
## Proof

Let $A \subseteq X$ be any infinite subset, and choose a countably infinite subset $B \subseteq A$. By construction, $B = B_\alpha$ for some $\alpha < \kappa$, so $p_\alpha \in P \subseteq X$ lies in $\overline{B} \setminus B$ (closure in $\beta\mathbb{N}$). Every neighbourhood of $p_\alpha$ in $X$ has the form $U \cap X$ for a neighbourhood $U$ of $p_\alpha$ in $\beta\mathbb{N}$, and $U$ meets $B \subseteq A$ at a point different from $p_\alpha$. Thus $p_\alpha$ is an accumulation point of $A$ in $X$. This shows that $X$ is limit point compact. Since $X$ is [Hausdorff](t2.md) (hence T₁) and [T₁ limit point compact spaces are countably compact](../../theorems/t1-limit-point-compact-implies-countably-compact.md), $X$ is countably compact. $\blacksquare$
