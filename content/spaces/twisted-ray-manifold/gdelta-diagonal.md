---
value: true
status: lean
lean: TopologyByExample.ChartDiagonal.gdelta
lean_proof: TopologyByExample.ChartDiagonal.gdelta required_pos_ch
---
Write $P=(x,u,t)$ and $Q=(x',v,s)$. For each positive integer $n$
test the implication
$$
c_X(P)=c_X(Q),\quad u\le v
\quad\Longrightarrow\quad
s-t+n(v-u)<1/n .
$$
Let $W_n$ be the interior in $X^2$ of the set of pairs passing the
test in both orders.

*Each $W_n$ contains the diagonal.* Around a fixed point take a
chart $i$. Restrict the base neighbourhood to one on which the
[translation estimate](../../theorems/twisted-ray-translations.md)
holds with $N=n$ and $\varepsilon=1/(2n)$. Restrict the translated
coordinate to an open interval of length $1/(2n)$. For any two
points here with equal collapsed coordinates and $u\le v$, one has
$x=x'$. If $u<0$ then $u=v$, and the inequality follows from the
interval restriction. For $u\ge0$ the estimate gives
$$
s-t+n(v-u)
\le (s+g_i(x,v))-(t+g_i(x,u))+\frac1{2n}<\frac1n .
$$
Thus the square of this neighbourhood passes both tests.

*The tests distinguish points with equal collapsed coordinates.*
If $u<v$, the left side tends to infinity, and if $v<u$ the reverse
test fails for large $n$. When $u=v$, passing both tests for all $n$
forces $s=t$. Hence
$$
\Delta_X=\{(P,Q):c_X(P)=c_X(Q)\}\cap\bigcap_{n\ge1}W_n .
$$
The first set is a $G_\delta$ as the continuous preimage of the
diagonal of the Euclidean plane. $\blacksquare$
