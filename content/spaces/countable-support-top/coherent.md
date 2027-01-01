---
value: true
status: lean
lean: TopologyByExample.CountableSupportTop.coherent
---
The union of two points belongs to $X$, since the union of two countable
sets is countable. The map $(A,B)\mapsto A\cup B$ is continuous.
The inverse image of $U_{\{i\}}$ is the union of the open sets where
$i\in A$ and where $i\in B$, and finite intersections give the inverse
images of all basic opens.

Let $K,L$ be compact saturated sets. They are upper sets for
[inclusion](results/order.md), so the image of $K\times L$ under
union lies in $K\cap L$. Every point of $K\cap L$ is its own union
with itself. Thus the image is $K\cap L$, which is compact.
$\blacksquare$
