---
value: false
status: lean
lean: TopologyByExample.FinitePoset.SmallOrders.Seifert.infinite
---
The fundamental group has the presentation
$$
G=\langle a,b\mid aba=bab,\quad (ab)^3=a^7\rangle.
$$
We give the reduction and an action showing that the common power
$z=(ab)^3=a^7$ generates an infinite cyclic subgroup of infinite
index. The element $z$ commutes with $a$ and $ab$, so is central.

### Edge paths

Use the breadth-first spanning tree of the comparability graph from
vertex $66$, exploring neighbours in increasing numerical order.
Take one generator $e_{ij}$ for each $i<j$ in the order, listing
edges by $(j,i)$ lexicographically. The triangles give the relators
$e_{ij}e_{jk}e_{ik}^{-1}$ for $i<j<k$, listed by $(j,i,k)$.
Append the tree edges as one-letter relators, in order of their
child vertices.

Here is a reproducible elimination. Among relators having a generator
appearing just once, in either sign, choose a shortest one, breaking
ties by the original list order. Solve for the last such generator
in the edge ordering. Substitute in the other relators, freely and
cyclically reduce, and discard empty words. The surviving generators
are $a=e_{2,10}$ and $b=e_{7,10}$. The $52$ remaining relators fall into three
classes under cyclic permutation and inversion, represented by
$$
baBABa,\qquad BabAAbaBB,\qquad aaBAbbABa,
$$
where $A=a^{-1}$ and $B=b^{-1}$.

The first relator gives $aba=bab$. With this relation $Bab=abA$
and $baB=Aba$. Thus the second word reduces to $abA^5ba$. In the third,
$a^2(BAb)(bAB)a=a^2(aBA)(ABa)a=a^3BA^2Ba^2$.
Cycling the letters in each of these relators gives the same equation
$a^5=ba^2b$, or equivalently
$a^7=(aba)^2=(ab)^3$.

### An action on lattices

On $42$ copies of $\mathbb Z^2$ let each generator act by
$$
(i,x,y)\longmapsto(\pi(i),x+u_i,y+v_i x+w_i).
$$
For $a$ the cycles of $\pi$ are
$$
\begin{aligned}
&(0,6,5,4,3,2,1)(7,10,13,9,12,8,11)\\
&(14,16,18,20,15,17,19)(21,25,29,22,26,30,33)\\
&(23,27,31,34,24,28,32)(35,39,41,38,37,40,36).
\end{aligned}
$$
For $b$ they are
$$
\begin{aligned}
&(0,13,12,2,32,30,28)(1,29,10,36,35,8,25)\\
&(3,20,38,14,6,33,26)(4,17,5,34,41,37,27)\\
&(7,40,16,31,18,39,11)(9,21,24,19,15,23,22).
\end{aligned}
$$
The following table specifies all nonzero coefficients.

| Generator | Coefficient | Value | Indices |
| --- | --- | ---: | --- |
| $a$ | $u_i$ | $-2$ | 2, 12, 21 |
| $a$ | $u_i$ | $2$ | 1, 10, 29 |
| $a$ | $v_i$ | $-2$ | 0, 4, 12, 13, 16, 18, 22, 30, 31, 35, 36 |
| $a$ | $v_i$ | $2$ | 1, 3, 7, 11, 14, 20, 24, 25, 26, 37, 38 |
| $a$ | $w_i$ | $-4$ | 2, 21, 24 |
| $a$ | $w_i$ | $-2$ | 5, 17, 20 |
| $a$ | $w_i$ | $2$ | 3, 22, 23, 28, 30 |
| $a$ | $w_i$ | $4$ | 0, 1, 6, 7, 9, 10, 14, 15, 25, 27, 33, 37 |
| $b$ | $w_i$ | $4$ | 0, 1, 3, 4, 7, 9 |

Read words from right to left. Following a step $(u,v,w)$ by
$(u',v',w')$ on the new sheet gives
$(u+u',v+v',w+w'+v'u)$. On each starting sheet this gives the same
sheet and triple for $aba$ and $bab$. Both $(ab)^3$ and $a^7$
return to the starting sheet with triple $(0,0,4)$. Thus the
transformations define an action of $G$, and $z$ has infinite
order. The word $ab^3a^3b^3a^2$ preserves sheet zero and translates
it by $(2,16)$. Its powers therefore lie in distinct cosets of
$\langle z\rangle$. $\blacksquare$
