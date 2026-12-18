---
value: true
status: lean
lean: TopologyByExample.SlalomChain.ccc
---
In each nonempty open set choose a point $p_B$ and a basic neighbourhood
of it inside the open set. For each prescribed negative inclusion test
$A_\alpha\not\subseteq B$ choose a coordinate witnessing the failure.
Choose $N$ beyond these finitely many coordinates and the prescribed
membership coordinates, large enough that $2|B(n)|\le n$ for $n\ge N$.

Assign the open set the label $(N,B(0),\ldots,B(N-1))$. If two labels
agree, the pointwise union of the two slaloms is a small slalom. Indeed,
they agree below $N$ and each uses at most half the allowed width thereafter.
The point of this union belongs to both neighbourhoods. All positive
inclusions persist, and the common initial segment preserves the prescribed
memberships and witnesses to failed inclusions. Thus disjoint open sets
have distinct labels, of which there are only countably many. $\blacksquare$
