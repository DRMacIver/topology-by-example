---
value: true
status: lean
lean: TopologyByExample.PairTails.stronglyTwoHomogeneous
---
We show that $X$ is homogeneous. As $X$ is Hausdorff and [zero-dimensional](zero-dimensional.md), it is totally separated,
and [homogeneous totally separated spaces are strongly
2-homogeneous](../../theorems/homogeneous-totally-separated-implies-strongly-2-homogeneous.md).

Let $p,q\in X$. For $x\in S$ define $T(x)\in S$ by
$$
T(x)_n=\begin{cases}x_n+q_n-p_n&\text{if }x_m=p_m\text{ for all }m<n,\\x_n&\text{otherwise.}\end{cases}
$$
Then $T(p)=q$. By induction on $n$, the sequence $T(x)$ agrees with $q$ in the first $n$ places if and only if $x$ agrees
with $p$ in the first $n$ places. Hence the map defined in the same way with $p$ and $q$ exchanged is
inverse to $T$. The term $T(x)_n$ depends only on $x_0,\dots,x_n$, so $T$ is continuous, and so is its inverse.

If $x\ne p$, then $T(x)$ and $x$ differ in only finitely many places, so $T(x)\in X$ if and only if $x\in X$. Also $T(p)=q\in X$.
So $T$ maps $X$ into $X$, and the same is true for its inverse. Thus $T$ restricts to a homeomorphism of
$X$ that takes $p$ to $q$. $\blacksquare$
