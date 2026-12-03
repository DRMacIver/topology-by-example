---
name: The original space embeds densely
status: lean
lean: TopologyByExample.RudinRealcompactification.isDenseEmbedding_inclusion
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
---
## Statement

The coordinate-preserving inclusion $X \hookrightarrow Y$ is a dense embedding.

## Proof

Intersecting any basic box $(a, b]$ of $Y$ with $X$ gives precisely the corresponding basic box $(a, b]$ of $X$, so the inclusion is an embedding.

To show density, let $x \in Y$ and consider any basic neighbourhood $(a, x]$ of $x$ in $Y$, where $a(n) < x(n)$ for every $n \ge 1$. Define $y$ by $y(n) = a(n) + \omega_1$ for every $n \ge 1$. Since $a(n) < x(n)$ and $\operatorname{cf}(x(n)) > \aleph_0$, we must have $a(n) + \omega_1 \le x(n)$ (otherwise $x(n) = a(n) + \alpha$ for some nonzero $\alpha < \omega_1$, which would force $x(n)$ to be a successor ordinal or have countable cofinality). Moreover, $\operatorname{cf}(y(n)) = \operatorname{cf}(\omega_1) = \aleph_1$ for every $n \ge 1$, so all coordinate cofinalities of $y$ are strictly below $\aleph_2$. Hence $y \in X \cap (a, x]$, proving that $X$ is dense in $Y$. $\blacksquare$
