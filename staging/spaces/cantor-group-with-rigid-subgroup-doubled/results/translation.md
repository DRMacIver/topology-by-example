---
name: Continuous injections are translations over some cylinder
order: 5
status: lean
lean: TopologyByExample.RigidSplit.exists_translation
---
## Statement

Let $C\subseteq S$ be a nonempty open and closed set, and let $u\colon C\to S$ be continuous and injective. There are a cylinder $K\subseteq C$ and an $a\in X$ with
$$
\pi(u(q))=\pi(q)+a\qquad(q\in K).
$$

## Proof

Every nonempty open set contains a [cylinder](convergent-sets.md). So we may assume that $C$ is a cylinder. We use the countable sets $N$ and $A$, the set $T=\pi(C)\setminus N$ and the function $g$ in the [proof on the measure](measure.md). The set $\pi(C)$ is open and closed in $X$, so $T$ is a nonempty completely metrizable space. It is the union of the countably many closed sets
$$
\{t\in T:t=a\text{ or }g(t)=a\text{ or }t+g(t)=a\}\qquad(a\in A).
$$
By the Baire category theorem one of them has an interior point in $T$. So there are $a\in A$ and a cylinder $K\subseteq C$ such that every $t\in\pi(K)\setminus N$ satisfies $t=a$, $g(t)=a$ or $t+g(t)=a$. The set $\{t\in T:g(t)=a\}$ is countable. So there is a countable set $E\supseteq N$ with $g(t)=t+a$ for all $t\in\pi(K)\setminus E$. Hence
$$
\pi(u(q))=\pi(q)+a\qquad\text{for all }q\in K\text{ with }\pi(q)\notin E .
$$
Every nonempty open subset of $K$ contains a cylinder. This cylinder has an uncountable projection, so it contains points $q$ with $\pi(q)\notin E$. So the equation holds on a dense subset of $K$, and by continuity it holds on $K$. $\blacksquare$
