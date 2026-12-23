---
value: true
status: lean
lean: TopologyByExample.LadderTree.omegaRothberger
---
For a countable ordinal $\delta$ let $Y_\delta$ consist of the nodes with all terms below $\delta$ and the branches
$b_\varepsilon$ with $\varepsilon<\delta$. This set is countable.

*Claim.* For each finite $G\subseteq X$ and $n\in\mathbb N$ let $W(G,n)$ be an open set containing $G$. Then there is a
countable family $\mathcal G$ of finite subsets of $X$ such that every finite $F\subseteq X$ has some $G\in\mathcal G$
with $F\subseteq W(G,n)$ for all $n$.

For a node $t\in W(G,n)$ let $S(G,n,t)$ be a finite set of ordinals such that $[t\alpha]\subseteq W(G,n)$ for
$\alpha\notin S(G,n,t)$. For each $\beta<\omega_1$ there are countably many finite sets $G\subseteq Y_\beta$ and nodes
$t\in Y_\beta$. So there is $f(\beta)<\omega_1$ above all elements of the sets $S(G,n,t)$ for these $G$ and $t$ and all
$n$. The limit ordinals $\delta>0$ with $f(\beta)<\delta$ for all $\beta<\delta$ are unbounded in $\omega_1$. Let
$\delta_0,\delta_1,\dots$ be distinct ordinals of this kind, and let $\mathcal G$ consist of all finite subsets of the
sets $Y_{\delta_i}$.

Let $F\subseteq X$ be finite. Choose $i$ with $b_{\delta_i}\notin F$ and put $\delta=\delta_i$. For $x\in F$ define
$\pi(x)\in Y_\delta$ as follows. If $x\in Y_\delta$, then $\pi(x)=x$. Otherwise $x$ has a term that is at least $\delta$.
This is clear for a node, and for a branch $b_\varepsilon$ it holds because $\varepsilon>\delta$. Let $\pi(x)$ be the
longest initial segment of $x$ with all terms below $\delta$.

Put $G=\{\pi(x):x\in F\}$. Then $G\in\mathcal G$. As $\delta$ is a limit ordinal and $G$ is finite,
$G\subseteq Y_\beta$ for some $\beta<\delta$. Let $x\in F$ and $n\in\mathbb N$. If $\pi(x)=x$, then $x\in W(G,n)$.
Otherwise $t=\pi(x)$ is a node in $W(G,n)$, and $x\in[t\alpha]$ for some $\alpha\ge\delta$. The elements of $S(G,n,t)$ are
below $f(\beta)<\delta$, so $\alpha\notin S(G,n,t)$ and $x\in W(G,n)$. This proves the claim.

*Selection.* Let $(\mathcal U_n)$ be a sequence of open ω-covers. For each finite $G$ and each $n$ choose
$W(G,n)\in\mathcal U_n$ containing $G$. Take $\mathcal G$ as in the claim. It is nonempty, as the claim applies to
$F=\varnothing$. Enumerate it as $G_0,G_1,\dots$, possibly with repetitions. Then $W(G_n,n)\in\mathcal U_n$, and each
finite set is contained in some $W(G_n,n)$. $\blacksquare$
