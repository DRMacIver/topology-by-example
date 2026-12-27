---
name: Compatible indices along proper maps
kind: general
concerns:
  properties: [compact]
status: lean
lean: TopologyByExample.HasCompatibleIndices.on_fibres
---
## Statement

Let $p:Y\to X$ be a proper map, meaning a continuous closed map with
compact fibres. If $X$ [admits compatible indices](weak-dimension-compatible-indices.md),
then so does $Y$. More precisely, for each sequence of increasing open
covers $(E_{ij})_j$ of $Y$ there are continuous $u_i:X\to[0,1]$ such
that each $x$ has $u_i(x)=1$ for arbitrarily large $i$, and
$$
i<j,\quad u_i(x),u_j(x)>0\quad\Longrightarrow\quad
p^{-1}(\{x\})\subseteq E_{ij}.
$$

## Proof

For fixed $i$, the sets $D_{ij}=X\setminus p(Y\setminus E_{ij})$
are open by closedness of $p$ and increase with $j$. They cover $X$
because each compact fibre lies in some member of the increasing cover
$(E_{ij})_j$. Choose compatible indices on $X$ for $(D_{ij})$.
The resulting $u_i$ have the required property, and $u_i\circ p$
give compatible indices on $Y$. $\blacksquare$
