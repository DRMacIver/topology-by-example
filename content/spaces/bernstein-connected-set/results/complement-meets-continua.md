---
name: Every nondegenerate closed connected set meets the complement
status: lean
lean: TopologyByExample.BernsteinPlane.meets_compl
---
## Statement

Every nondegenerate closed connected subset of $\mathbb{R}^2$ meets $\mathbb{R}^2 \setminus A$.

## Proof

Every such set appears in the enumeration as $C_\alpha$ for some $\alpha < \mathfrak{c}$, and by construction $b_\alpha \in C_\alpha$. We verify that $b_\alpha \ne a_\beta$ for every $\beta < \mathfrak{c}$, using the [fresh-pairs property](fresh-pairs.md): if $\beta < \alpha$, then $b_\alpha$ was chosen distinct from $a_\beta$; if $\beta = \alpha$, then $b_\alpha \ne a_\alpha$; and if $\beta > \alpha$, then $a_\beta$ was chosen distinct from $b_\alpha$. Hence $b_\alpha \in C_\alpha \cap (\mathbb{R}^2 \setminus A)$. $\blacksquare$
