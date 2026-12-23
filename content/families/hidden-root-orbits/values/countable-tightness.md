---
property: countable-tightness
value: false
status: lean
lean: TopologyByExample.HiddenValues.Swap.not_countablyTightSpace
---
Let $z$ be the point with the root values $0,0$ whose pairs are all equal to $(0,0)$. It is regular at all $t\in T$. For a countable set $A\subseteq T$ let $z_A$ be the point with the root values $\mathbf 1,\mathbf 1$ that has the pair $(0,0)$ at all $t\in A$ and is regular outside $A$. Its pairs at the sequences of length one outside $A$ are equal to $(\mathbf 1+\mathbf 1,\mathbf 1)=(0,\mathbf 1)$. So all its pairs have the first member $0$, and $\sigma(z_A)=z_A$. Moreover $\sigma(z)=z$ and $\ell(z)=\bot$.

Let $G^*$ be a basic neighbourhood of the orbit of $z$. Since $\bot$ is the least label, $G$ is a neighbourhood of $z$ in $X$. So it contains $z_A$ for some finite set $A\subseteq T$. Hence the orbit of $z$ is in the closure of the set of the orbits of all points $z_A$.

Let $\mathcal A$ be a countable set of countable subsets of $T$. There is a sequence $t\in T$ of length one at which all points $z_A$ with $A\in\mathcal A$ are regular, so that $\beta_t(z_A)=\mathbf 1$. Let $G$ be the open set of all $y\in X$ with $\beta_t(y)\ne\mathbf 1$. Then $G^*$ is a neighbourhood of the orbit of $z$ that contains none of the orbits of the points $z_A$ with $A\in\mathcal A$. $\blacksquare$
