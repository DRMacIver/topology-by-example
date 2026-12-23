---
property: sequentially-discrete
value: true
status: lean
lean: TopologyByExample.LayeredPairing.sequentiallyDiscreteSpace
lean_proof: "TopologyByExample.LayeredPairing.sequentiallyDiscreteSpace R"
---
Let $(q_n)$ be a sequence of orbits that converges to the orbit $q=\{c,\sigma(c)\}$. Let $E\subseteq X$ be the union of all orbits $q_n$ that are different from $q$. If $U\subseteq X$ is an open set that contains $c$ and $\sigma(c)$, then $U^*$ contains $q_n$ for all large $n$, so $E\setminus U$ is finite.

Suppose that $E$ is infinite. By the first property of a layered pairing for an injective sequence in $E$, there is an accumulation point $z$ of $E$ with $z\notin\{c,\sigma(c)\}$. It has a closed neighbourhood $N$ in $X$ that contains neither $c$ nor $\sigma(c)$, and $N\cap E$ is infinite. This contradicts the first paragraph for $U=X\setminus N$. So $E$ is finite. For $U=X\setminus E$ we get $q_n\in U^*$ for all large $n$, and then $q_n=q$. $\blacksquare$
