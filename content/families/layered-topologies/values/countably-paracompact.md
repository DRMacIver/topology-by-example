---
property: countably-paracompact
when: [finitely-compatible]
value: true
status: lean
lean: TopologyByExample.Layered.value_countablyParacompact
---
For each $p$ the subspace $X_{\ge p}$ is countably compact, since an infinite subset of it has an accumulation point $x$ in $X$ with $\ell(x)=p$, and the neighbourhoods $U\cap X_{\ge p}$ of $x$ show that $x$ is an accumulation point in $X_\ell$.

Let $\mathcal U$ be a countable open cover of $X_\ell$ and let $D$ be the set in the hypothesis. For $p\in D$ choose a finite $\mathcal F_p\subseteq\mathcal U$ which covers $X_{\ge p}$. The sets
$W\cap X_{\ge p}$ with $p\in D$ and $W\in\mathcal F_p$ are open and refine $\mathcal U$, and they cover the space because every element of $P$ lies above an element of $D$. The neighbourhood $X_{\ge q}$ of a point of $X_q$ meets $X_{\ge p}$ only if $p$ and $q$ are
compatible. This holds for only finitely many $p\in D$, and each family $\mathcal F_p$ is finite, so the refinement is locally finite. $\blacksquare$
