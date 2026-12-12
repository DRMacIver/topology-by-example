---
property: contractible
value: true
when:
- continuum
status: lean
lean: TopologyByExample.HomotopyMore.cofinite
---
Choose an injection $g\colon [0,1]\to X$. Set $H(0,x)=x$ and $H(t,x)=g(t)$ for $t>0$. The inverse image of each point $y$ consists of $(0,y)$ together with at most one slice $\{t\}\times X$. This is closed, so $H$ is continuous for the cofinite topology and contracts $X$ to $g(1)$. $\blacksquare$
