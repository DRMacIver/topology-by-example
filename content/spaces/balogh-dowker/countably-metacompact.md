---
value: false
status: lean
lean: TopologyByExample.Balogh.not_countablyMetacompactSpace
---
## Proof

Suppose the cover by initial unions of levels has a point-finite open refinement. The closed tails $F_n=I\times\{n,n+1,\ldots\}$ then have open supersets $G_n$ with empty intersection. Indeed, take for each $G_n$ the union of refining members meeting $F_n$. Every refining member has bounded height, and every point belongs to only finitely many members.

For each $a$ choose $n(a)$ with $(a,0)\notin G_{n(a)}$. Since $F_{n(a)}\subseteq G_{n(a)}$, there is a $k(a)$ with $(a,k(a))\notin G_{n(a)}$ and $(a,k(a)+1)\in G_{n(a)}$. Openness at the latter point yields finitely many tests $g(a)$ and finitely many excluded indices $h(a)$ such that any $b\notin h(a)$ passing those tests satisfies $(b,k(a))\in G_{n(a)}$. Apply the [diagonal condition](index.md) with the pair $(n(a),k(a))$ encoded by a natural number. The resulting $a,b$ have the same pair, yet $(b,k(b))$ both belongs and does not belong to $G_{n(b)}$. $\blacksquare$
