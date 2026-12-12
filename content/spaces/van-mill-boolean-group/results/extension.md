---
name: Countable-to-one maps after countable deletions
status: lean
lean: TopologyByExample.VanMill.extend
order: 20
references:
- {source: van-mill-1983-translations, locator: "§3.3"}
---
## Statement

Let $A\subseteq H$ be countable. If $f:H\setminus A\to H$ is continuous
and every fibre is countable, then $f(x)=x+a$ on its domain for some $a\in H$.

## Proof

Take $S$ from the [construction](construction.md). The set
$D=A\cup f^{-1}(S)$ has size less than $\mathfrak c$, since it is a union
of at most $|S|+\aleph_0$ countable sets. The [rectangle argument](../locally-connected.md)
shows that $H\setminus D$ is connected and dense in $H$.

On this remainder the continuous function $x\mapsto f(x)+x$ takes values
in $S$. A connected metric space containing two distinct points has size at
least $\mathfrak c$, by taking distances from one of them. Hence $f(x)+x$
is constant, say $a$, on the remainder and by continuity on $H\setminus A$.
Adding $x$ gives the conclusion. $\blacksquare$
