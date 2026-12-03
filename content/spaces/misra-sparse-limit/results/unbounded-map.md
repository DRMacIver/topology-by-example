---
name: An unbounded continuous real function
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.unbounded_map
---
## Statement

There is a continuous map $g : X_\omega \to \mathbb{R}$ whose range contains every natural number.

## Proof

Let $C \subseteq \omega_1$ be the smallest subset containing $0$ that is closed under the successor map $\beta \mapsto \beta + 1$, the map $e$, and their partial inverses. Since both successor and $e$ are injective, each closure step adds at most countably many ordinals, so $C$ is countable, and membership in $C$ agrees on every pair $(\beta, \beta + 1)$ and $(e(\beta), \beta)$.

Define $f_0 : X_0 \to \mathbb{R}$ on $X_0 = E_0$ by setting $f_0(a_{n,\beta}) = n$ for every finite ordinal $n \in \mathbb{N}$ and every $\beta \in C$, and $f_0(x) = 0$ at all other points of $E_0$. The set $S = \{a_{n,\beta} : n \in \mathbb{N},\ \beta \in C\}$ is countable, so it is closed in the [Hausdorff](../../misra-e0/t2.md) [P-space](../../misra-e0/p-space.md) $E_0$ because [countable subsets of T₁ P-spaces are closed](../../../theorems/p-space-countable-closed.md). Every point of $E_0$ therefore has an open neighbourhood on which $f_0$ is constant (the isolated singleton $\{x\}$ for $x \in S$, and the open set $E_0 \setminus S$ for $x \notin S$), so $f_0$ is continuous. By invariance of $C$, $f_0$ takes the same value at both endpoints of every attachment pair in $X_0$: for a cell strand $(a_{n,\beta})_{\beta < \omega_1}$ with $n \in \mathbb{N}$ both endpoints are in $C$ or both are outside $C$, while on every other strand $f_0$ is identically $0$.

Inductively extend $f_k : X_k \to \mathbb{R}$ to $f_{k+1} : X_{k+1} \to \mathbb{R}$ by assigning to every point of each newly attached copy of $E_0$ the common value of $f_k$ at its two attachment endpoints. Each $f_{k+1}$ is continuous in the quotient topology on $X_{k+1}$ and is constant on every designated copy of $X_{k+1}$, so it automatically agrees on all attachment pairs at the next step. Since $f_{k+1} \circ i_k = f_k$ for all $k \in \mathbb{N}$, these continuous maps descend to a continuous map $g : X_\omega \to \mathbb{R}$ satisfying $g(j_0(a_{n,0})) = f_0(a_{n,0}) = n$ for every $n \in \mathbb{N}$. $\blacksquare$
