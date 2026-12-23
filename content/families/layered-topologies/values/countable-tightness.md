---
property: countable-tightness
when: [not-countably-tight]
value: false
status: lean
lean: TopologyByExample.Layered.not_countablyTight
lean_proof: "TopologyByExample.Layered.not_countablyTight h_not_countably_tight"
---
Some $A\subseteq X$ has a point $x$ in its closure which is not in the closure of any countable subset of $A$. Let $H$ be the union of the closures in $X$ of the countable subsets of $A$. A countable subset of $H$ lies in the closure of a countable subset of $A$, so its
closure is contained in $H$. Moreover $A\subseteq H$, and so $x\in\overline H\setminus H$.

Let $E$ be the set of all $y\in H$ with $\ell(y)=\ell(x)$. We show that $x$ is in the closure of $E$ in $X_\ell$. Let $V$ be an open neighbourhood of $x$ in $X$ and let $N\subseteq V$ be a closed one. As $x\in\overline H\setminus H$, the set $N\cap H$ is infinite. A countably
infinite subset of $N\cap H$ has an accumulation point $y$ with $\ell(y)=\ell(x)$. Then $y\in N$, and $y\in H$ because $H$ contains the closures of its countable subsets. So $y\in V\cap E$.

The closure in $X$ of a countable subset of $E$ is contained in $H$ and does not contain $x$. So $x$ is not in the closure of such a set in the finer topology of $X_\ell$. $\blacksquare$
