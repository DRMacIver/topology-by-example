---
value: true
status: lean
lean: instance
---
Let $x\in U^*$ with $U$ open in $Z$. Since $Z$ is regular, there is an open set $V$ with $x\subseteq V$ and $\overline V\subseteq U$. We show that the interior of $\overline{V^*}$ is contained in $U^*$. Let $W$ be open with $W^*\subseteq\overline{V^*}$. If $W\not\subseteq\overline V$, then $W\setminus\overline V$ is a nonempty open set, and it contains a point $z$ with $\sigma(z)\in W\setminus\overline V$. The point $\{z,\sigma(z)\}$ is in $W^*$, and its neighbourhood $(Z\setminus\overline V)^*$ is disjoint from $V^*$, a contradiction. So $W\subseteq\overline V\subseteq U$ and $W^*\subseteq U^*$. Thus each neighbourhood $U^*$ of $x$ contains the interior of the closure of a smaller open neighbourhood $V^*$ of $x$, which is an equivalent form of [semiregularity](../../properties/semiregular.md). $\blacksquare$
