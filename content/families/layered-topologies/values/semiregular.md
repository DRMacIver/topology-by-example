---
property: semiregular
when: [separative]
value: true
status: lean
lean: TopologyByExample.Layered.semiregular
lean_proof: "TopologyByExample.Layered.semiregular h_separative"
---
Let $x\in X$, let $p=\ell(x)$ and let $V$ be an open neighbourhood of $x$ in $X$. Choose an open $W\ni x$ whose closure in $X$ is contained in $V$. Let $O$ be the interior of the closure of $W\cap X_{\ge p}$ in $X_\ell$.
It is a regular open set containing $x$. We show that $O\subseteq V\cap X_{\ge p}$.

Let $y\in O$ and $q=\ell(y)$. Then $y$ is in the closure of $W$ in $X$, so $y\in V$. Suppose that $p\not\le q$ and choose $r\ge q$ incompatible with $p$. The neighbourhood $O$ of $y$ contains a
point $z\in X_r$. As $z$ is in the closure of $X_{\ge p}$, its neighbourhood $X_{\ge r}$ meets $X_{\ge p}$. Then $p$ and $r$ are compatible, a contradiction. $\blacksquare$
