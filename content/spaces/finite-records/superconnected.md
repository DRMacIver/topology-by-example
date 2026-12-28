---
value: true
status: lean
lean: instance
---
## Proof

Take a nonempty finite family of nonempty open sets and choose
$B(x_j,n_j)$ inside its $j$th member. Choose a point $w$ of rank
larger than all the $r(x_j)$ and $n_j$, with
$$
M(w)=\{w\},\qquad A(w)=\{w\}\cup\bigcup_j M(x_j).
$$
Fix $j$ and $m$. At a rank larger than both $r(w)$ and $m$ choose
a point $z$ with
$$
M(z)=A(z)=\{z,w\}\cup M(x_j).
$$
Then $z\in B(w,m)$ because all its allowed points except $z$ lie
in $A(w)$. Also $z\in B(x_j,n_j)$ because $w$ and $z$ have ranks
greater than $n_j$. Thus $w$ lies in every $\overline{B(x_j,n_j)}$
and hence in the closures of all the given open sets. $\blacksquare$
