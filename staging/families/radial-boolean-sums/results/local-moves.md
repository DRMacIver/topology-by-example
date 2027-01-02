---
name: Moving a point inside an open set
order: 1
status: lean
lean: TopologyByExample.RadialTopology.BooleanSum.exists_supported_move
---
## Statement

Let $U\subseteq X$ be open in the product topology and $a,b\in U$. There is a homeomorphism $e$ of $X$ with $e(a)=b$ and $e(x)=x$ for all $x\in X\setminus U$.

## Proof

Say that $x$ and $y$ *agree* on a set $r\subseteq I$ if $x_i=y_i$ for all $i\in r$. Choose a finite set $r\subseteq I$ that contains the supports of $a$ and $b$ and is so large that every $x\in X$ that agrees with $a$ or with $b$ on $r$ belongs to $U$. Let $d=a+b$. Define
$$
e(x)=\begin{cases}x+d&\text{if }x\text{ agrees with }a\text{ or with }b\text{ on }r,\\x&\text{otherwise.}\end{cases}
$$

If $x$ agrees with $a$ on $r$, then $x+d$ agrees with $b$ on $r$, and conversely. So $e(e(x))=x$.

*The values belong to $X$.* Suppose $x+d=0$, where $x$ agrees with $a$ on $r$. Then $b$ vanishes on $r$, which contains its support. So $x+d=0=b\in X$. The other case is the same with $a$ and $b$ exchanged.

*The map $e$ is continuous.* Let $F\ne X$ be closed. Since $r$ is finite, $e$ is continuous in the product topology, and so $e^{-1}(F)$ is closed in the product topology. We have $e^{-1}(F)\subseteq F\cup F'$ with
$F'=\{x\in X:x+d\in F\}$. The set $F'$ has small traces, because $R_s(s_n+v,F')\subseteq R_s(s_n+(v+d),F)$. So $e^{-1}(F)$ has small traces.

As $e$ is its own inverse, it is a homeomorphism. It satisfies $e(a)=b$, and by the choice of $r$ it fixes all points outside $U$. $\blacksquare$
