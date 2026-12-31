---
value: true
status: lean
lean: TopologyByExample.PolishLineGap.countablyManyClopenSets
---
For $x\in X$ put
$$
C(x)=\{n\in\mathbb N:x<1/(n+1)\}.
$$
If $C(x)=C(y)$, the closed interval joining $x$ and $y$ contains no
deleted point. By connectedness a clopen set containing $x$ must
then contain $y$.

Consider a clopen set $U$ missing $0$. It misses the negative ray
by the same argument, and it misses a neighbourhood of zero since
it is closed. Thus $U\subseteq[\varepsilon,\infty)$ for some
$\varepsilon>0$. Choose $N$ with $1/(N+1)<\varepsilon$. Every
$C(x)$ for $x\in U$ is a subset of $\{0,\ldots,N-1\}$.

The collection of these $C(x)$ determines $U$, and there are only
finitely many such collections for each $N$. Hence there are
countably many possibilities for $U$. Taking complements accounts
for the clopen sets containing $0$. $\blacksquare$
