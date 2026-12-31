---
name: Lifting the third label through a central extension
order: 2
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.rigid_extension
---
## Statement

Suppose a perfect group $H$ maps onto $A_{17}$ with central
kernel $Z$. If the [label $\mu$](labels.md) lifts to a
homomorphism $D'\to H$, then $Z$ is trivial.

## Proof

**A common square.** The proof of the
[involution test](../../../theorems/triangle-central-extension.md)
shows that $Z$ has exponent dividing two. Hence changing a lift
preserves its square. All double transpositions are conjugate in
$A_{17}$, so every lift of every double transposition has the same
square $z\in Z$. An element of odd order $n$ has a unique lift of
order $n$. Indeed, multiplying a lift by its $n$th power makes the
new $n$th power trivial. A lift of an odd-order element commutes
with any lift of an element commuting with it, by conjugating the
unique odd-order lift.

**A chain of double transpositions.** Take the thirteen letters
$$
(a_0,\ldots,a_{12})=(16,11,10,14,9,13,8,3,7,2,1,5,4)
$$
and let $s_i$ lift $(a_{i-1}\,a_i)(0\,6)$ for $1\le i\le12$.
Choose the lifts successively so that $(s_i s_{i+1})^3=z$.
This is possible since the cube lies in $Z$ and multiplying the
next lift by any element of $Z$ multiplies the cube by that element.
Now $s_i^2=z$ gives
$$
s_i s_{i+1}s_i=s_{i+1}s_i s_{i+1}.
$$
For $|i-j|>1$ the product downstairs is another double
transposition, so $(s_i s_j)^2=z$ and $s_i s_j=z s_j s_i$.

Put $P_r=s_1\cdots s_r$ and $P_0=1$. Moving $s_i$ past the
distant factors and using the braid relation gives
$P_r s_i=z^{r-2}s_{i+1}P_r$ for $1\le i<r$.
For $2\le r\le 12$ it follows that
$$
P_r^k=z^{(r-2)\binom{k}{2}}P_{r-1}^k s_r s_{r-1}\cdots s_{r-k+1}
\qquad(0\le k\le r).
$$
Indeed, right multiplication by $P_r$ moves it left past the
$k$ final factors at a cost of $z^{(r-2)k}$ and decreases their
indices by one. Write the moved $P_r$ as $P_{r-1}s_r$.
For $k=r$, one further multiplication cancels the entire
descending string at a cost of $z^r$. Thus
$$
P_r^{r+1}=z^{r+(r-2)\binom r2}P_{r-1}^r.
$$
Starting at $P_1^2=z$ gives $P_6^7=1$ and $P_{12}^{13}=z$.
The last six factors likewise have product of seventh power one.

**Conjugating two seven-cycles to make them overlap.** Write
$$
\begin{aligned}
C_1&=(12\,16\,15\,10\,14\,9\,13), & T_1&=(12\,8)(15\,11),\\
C_2&=(6\,1\,0\,4\,8\,3\,7), & T_2&=(6\,2)(0\,5).
\end{aligned}
$$
Let $c_i$ be the lifts of order seven of $C_i$, let $t_i$ lift
$T_i$, and set $u_i=t_i c_i t_i^{-1}c_i^{-1}$. The even permutation
$$
(0\,9\,3\,12\,6\,15)(1\,10\,4\,13\,7\,16)(2\,11\,5\,14\,8)
$$
takes $(C_1,T_1)$ to $(C_2,T_2)$ by conjugation. Thus $u_1,u_2$
are conjugate because central changes of lifts leave commutators
unchanged. Their images are disjoint products of two three-cycles
whose product is $A$. In particular $u_1,u_2$ commute, and their
cubes agree in $Z$. Hence $u_1u_2$ is the lift of order three of
$A$. Also $c_1c_2$ is the lift of order seven of $C=C_1C_2$.

The images of $c_1$ and $u_2$ commute. Consequently
$$
(u_1u_2)(c_1c_2)=(t_1 c_1 t_1^{-1})(t_2 c_2 t_2^{-1}).
$$
The two factors on the right lift the seven-cycles on the first
and last seven letters of the displayed list, respectively.
By uniqueness they equal $s_1\cdots s_6$ and $s_7\cdots s_{12}$.
The thirteenth power of the product is therefore $z$. A lift of
$\mu$ must send $x,y$ to the indicated odd-order lifts and satisfy
$(xy)^{13}=1$, forcing $z=1$. The involution test now gives $Z=1$. $\blacksquare$
