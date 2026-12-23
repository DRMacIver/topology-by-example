---
value: true
status: lean
lean: instance
---
Let $x=\{a,\sigma(a)\}\in U^*$ with $U$ open. Let $A,A'\subseteq U$ be open discs with centres $a$ and $\sigma(a)$, and let $V=A\cup A'$. Then $V^*$ is an open neighbourhood of $x$ that is contained in $U^*$. We show that every $y\in V^*$ is joined to $x$ by a path in $V^*$.

The point $y$ meets one of the two discs. Let $D$ be this disc, and choose $w\in D$ with $\sigma(w)=w$. Since the centre of $D$ is an element of $x$, both $x$ and $y$ meet $D$. By the result on [paths in $X$](results/paths.md) they can be joined to $\{w\}$ by paths in $D^*\cup\{x\}$ and $D^*\cup\{y\}$. These sets are contained in $V^*$. $\blacksquare$
