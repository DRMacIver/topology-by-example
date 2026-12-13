---
value: true
status: lean
lean: TopologyByExample.OpenProblemSpacesMainClosures.mooreZfcLSpace_frechetUrysohn
---
The topology on $\omega_1$ is induced by an embedding $w : \omega_1 \to (\mathbb{R}/\mathbb{Z})^{\omega_1}$ in which every point $\beta < \omega_1$ has countable support contained in $[0, \beta)$. Given $x \in \overline{A}$, choose inductively a sequence $(a_n)_{n \in \mathbb{N}}$ in $A$ as follows: enumerate $[0, x)$ and each $[0, a_k)$ ($k < n$), form the finite set $F_n$ consisting of the first $n + 1$ elements of each of these enumerations, and pick $a_n \in A$ with $d(w(a_n)_\alpha, w(x)_\alpha) < 1 / (n + 1)$ for all $\alpha \in F_n$. Then for every coordinate $\alpha$ in $[0, x) \cup \bigcup_{k \in \mathbb{N}} [0, a_k)$, we have $\alpha \in F_n$ for all sufficiently large $n$ and hence $w(a_n)_\alpha \to w(x)_\alpha$; for every coordinate $\alpha$ outside this countable union, $w(a_n)_\alpha = 0 = w(x)_\alpha$ for all $n$. Thus $w(a_n) \to w(x)$ coordinatewise, so $a_n \to x$ and the space is [Fréchet–Urysohn](../../properties/frechet-urysohn.md). $\blacksquare$
