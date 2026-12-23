---
value: true
status: lean
lean: instance
---
Let $\pi\colon Y\to X$ be the first projection, and for $s\in X$ let $r_s\colon Y\to X$ be the map with $r_s(s,y)=y$ and $r_s(x,y)=b$ for $x\ne s$. For an open set $O\subseteq X$ the set $\pi^{-1}(O)=O\times X$ is open. The trace of $r_s^{-1}(O)$ on the tooth over $s$ is $O$. Its trace on the base and on each other tooth is the whole set if $b\in O$ and empty otherwise. So $\pi$ and $r_s$ are continuous.

These maps separate the points of $Y$. Indeed, let $(x,y)\ne(x',y')$. If $x\ne x'$, then $\pi$ separates the two points, and otherwise $r_x$ does. The space $X$ is [Urysohn](../dyadic-steps-roy-lattice-upper/index.md). So the images of the two points under one of these maps have open neighbourhoods with disjoint closures. Their preimages are open neighbourhoods of the two points with disjoint closures. $\blacksquare$
