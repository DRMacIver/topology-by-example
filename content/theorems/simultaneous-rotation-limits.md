---
name: 'Prescribing two limits for the same sequence of powers'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.Simultaneous.interpolate
concerns:
  properties: [first-countable]
  spaces: [circle]
---
## Statement

Let $t$ generate a [first countable](../properties/first-countable.md)
topological group $G$ densely. Write $\mathbb T=\mathbb R/\mathbb Z$
for the [circle](../spaces/circle/index.md). Suppose that for each
sequence $(\alpha_j)$ in $\mathbb T$ there are integers $u_k$ with
$$
       t^{u_k}\longrightarrow t,\qquad
       u_k\alpha_j\longrightarrow 0\quad\text{for all }j.
$$
Then for each such sequence, any $g\in G$ and any $m\in\mathbb Z$
there are integers $v_k$ with
$$
       t^{v_k}\longrightarrow g,\qquad
       v_k\alpha_j\longrightarrow m\alpha_j\quad\text{for all }j.
$$

## Proof

For $g=t^r$, take $v_k=m+(r-m)u_k$. Thus the closure of
$$
       \{(t^n,(n\alpha_j)_j):n\in\mathbb Z\}
           \subseteq G\times\mathbb T^{\mathbb N}
$$
contains $(t^r,(m\alpha_j)_j)$ for every $r$. Keeping the second
coordinate fixed, the set of admissible first coordinates is closed.
By density it is $G$. First countability of the product gives the
required sequence. $\blacksquare$
