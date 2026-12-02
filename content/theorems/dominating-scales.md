---
name: Dominating scales
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.exists_dominating_scale
references:
- source: tsaban-2017-selection
  locator: Definition 1.8 and Lemma 1.9
---
## Statement

A *$\mathfrak d$-scale* is a dominating family $(f_\alpha)_{\alpha<\mathfrak d}$ of strictly increasing natural-valued functions such that
$$
\alpha<\beta\quad\Longrightarrow\quad f_\beta\not\leq^*f_\alpha.
$$
Here $\mathfrak d$ and $\leq^*$ are the [dominating number and eventual order](bounding-dominating-splitting-numbers.md).
There exists a $\mathfrak d$-scale.

## Proof

Enumerate a dominating family as $(u_\alpha)_{\alpha<\mathfrak d}$.
At stage $\alpha$, fewer than $\mathfrak d$ functions have been chosen.
They are not dominating, so there is a function $g_\alpha$ with $g_\alpha\not\leq^*f_\xi$ for every $\xi<\alpha$.
Choose a strictly increasing function $f_\alpha$ pointwise above both $g_\alpha$ and $u_\alpha$.
It cannot be eventually below an earlier $f_\xi$, since that would also eventually bound $g_\alpha$.
The completed family is dominating because it pointwise dominates the prescribed family $(u_\alpha)$. $\blacksquare$
