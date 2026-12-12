---
property: h-space
value: true
when: [infinite]
status: lean
lean: TopologyByExample.cofiniteTopology_admitsHSpace
---
Fix a point $e$ of the infinite set $X$ and a bijection $f\colon X \times X \to X$. Define a multiplication by $m(e,x)=m(x,e)=x$ and set $m(x,y)=f(x,y)$ when neither argument is $e$.

Each fibre over $z$ is contained in $\{(e,z),(z,e),f^{-1}(z)\}$. Hence the preimage of every proper closed set is finite and therefore closed in the $T_1$ product. The multiplication is continuous, and the identity laws hold exactly, so constant homotopies suffice. $\blacksquare$
