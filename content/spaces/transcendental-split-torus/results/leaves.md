---
name: Continuous maps carry leaves to leaves
order: 1
status: lean
lean: TopologyByExample.TranscendentalSplitTorus.leaves
---
## Statement

Let $f\colon X\to X$ be continuous, let $(z,i)\in X$ and $f(z,i)=(w,j)$. There is a continuous function $\theta\colon\mathbb R\to\mathbb R$ with $\theta(0)=0$ and
$$
f(z+v(s),i)=(w+v(\theta(s)),j)\qquad(s\in\mathbb R).
$$

## Proof

We use two facts about $T$. Let $\|z\|$ be the larger of the distances of the two coordinates of $z\in T$ from $\mathbb Z$.

1. *Every $z\in T$ has the form $v(s)+u(t)$ with $|s|\le\|z\|$ and $|t|\le2\|z\|$.* Choose representatives $a$ and $b$ of the coordinates with $|a|,|b|\le\|z\|$. Put $s=a$ and $t=b-\alpha a$.
2. *If $v(s)+u(t)=0$ and $|s|+|t|<1$, then $s=t=0$.* The first coordinate shows that $s$ is an integer, so $s=0$. Then $t$ is an integer, so $t=0$.

The map $s\mapsto(z+v(s),i)$ is continuous. So it suffices to show that for every continuous map $c\colon\mathbb R\to X$, $c(r)=(z(r),i(r))$, there is a continuous function $\theta$ with $\theta(0)=0$, $z(r)=z(0)+v(\theta(r))$ and $i(r)=i(0)$ for all $r$.

Lift the path $z(r)-z(0)$ to $\mathbb R^2$. This gives continuous functions $s,t\colon\mathbb R\to\mathbb R$ with $s(0)=t(0)=0$ and
$$
z(r)=z(0)+v(s(r))+u(t(r)).
$$
Let $r\in\mathbb R$, and let $i(r)=+$. For $r'$ near $r$ we have $c(r')\in B_{1/8}(c(r))$, and $s$ and $t$ change by less than $\frac18$. So $z(r')=z(r)+v(s')+u(x)$ with $|s'|<\frac18$ and $0\le x<\frac18$. By fact 2 we get $t(r')-t(r)=x\ge0$. Similarly $t(r')-t(r)\le0$ for $r'$ near $r$ if $i(r)=-$.

Thus $t$ has a local extremum at every $r$. The value $t(r)$ is the minimum or the maximum of $t$ on some interval with rational endpoints. So $t$ has only countably many values, and a continuous function with this property is constant. Hence $t=0$. Now $x=0$ in the
argument above, and so $i(r')=i(r)$ for $r'$ near $r$. Hence $i$ is constant, and we can take $\theta=s$. $\blacksquare$
