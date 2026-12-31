---
name: Meagre sets and images of lower powers
status: lean
lean: TopologyByExample.LuzinBoolean.meagre_decomposition
order: 5
---
## Statement

For $n\in\mathbb N$ and every meagre $M\subseteq K^{n+1}$ there is a
countable family of continuous maps $f:K^n\to K^{n+1}$ such that
$$
G^{n+1}\cap M\subseteq \bigcup_f f(G^n).
$$

## Proof

Induct on $n$. At each step it suffices to treat a closed nowhere dense
$M$, since countably many such sets cover a meagre set.

Choose a position $j$ among the $n+1$ coordinates and a subset $P$ of
the remaining positions. Form a homeomorphism
$T:K^n\times K\to K^{n+1}$ by inserting the last argument $t$ at $j$
and adding $t$ at the positions of $P$. Apply condition 4 of the
[definition](../index.md) to $T^{-1}(K^{n+1}\setminus M)$.
Write $E_T$ for its meagre exceptional set. Take a common bound $b$
for these finitely many choices of $T$.

Tuples in $G_{b+1}^{n+1}$ form a countable set covered by constant maps.
For any other $x\in G^{n+1}\cap M$, choose its largest row index
$\alpha>b$. Use a coordinate containing $r_\alpha$ as the pivot $j$
and take $P$ to consist of the other coordinates containing $r_\alpha$.
Then
$$
x=T(y,t),\qquad t\in r_\alpha+G_\alpha,\qquad y\in G_\alpha^n.
$$
Indeed, subtracting the pivot at positions in $P$ cancels the last row.
Since $x\in M$, condition 4 forces $y\in E_T$.

For $n=0$ this is impossible because $K^0$ is a singleton.
For $n>0$ the induction hypothesis covers $G^n\cap E_T$ by countably
many images $g(G^{n-1})$. Use the continuous maps
$(z,t)\mapsto T(g(z),t)$ from $K^{n-1}\times K$. Taking all the finitely
many choices of $T$ finishes the proof. $\blacksquare$
