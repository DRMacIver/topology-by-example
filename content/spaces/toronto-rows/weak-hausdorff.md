---
value: false
status: lean
lean: TopologyByExample.TorontoRows.not_weakHausdorffSpace
---
Let $(e_n)_{n \in \mathbb{N}}$ be an injective sequence of points in row $D_0$ (which has cardinality $\aleph_0$). Let $\mathbb{N} \cup \{\infty\}$ be the one-point compactification of the discrete space $\mathbb{N}$, and define $f : \mathbb{N} \cup \{\infty\} \to X$ by $f(n) = e_n$ and $f(\infty) = e_0$. Let $U \subseteq X$ be open. If $U = \emptyset$, then $f^{-1}(U) = \emptyset$ is open. If $U \neq \emptyset$, then $X \setminus U$ is row-finite, so $f^{-1}(U)$ omits only finitely many elements of $\mathbb{N}$; whether or not $\infty \in f^{-1}(U)$ (if $\infty \in f^{-1}(U)$ its complement is a finite, hence compact, subset of $\mathbb{N}$; if $\infty \notin f^{-1}(U)$ then $f^{-1}(U) \subseteq \mathbb{N}$ is open because $\mathbb{N}$ is discrete), $f^{-1}(U)$ is open in $\mathbb{N} \cup \{\infty\}$. Therefore $f$ is continuous.

The image $f(\mathbb{N} \cup \{\infty\})$ is an infinite subset of row $D_0$; it is neither row-finite nor all of $X$ (it omits row $D_1$). Hence it is not closed, contradicting the weak Hausdorff property for compact Hausdorff domains. $\blacksquare$
