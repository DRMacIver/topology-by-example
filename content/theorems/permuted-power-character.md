---
name: A sign character on the stabiliser of a letter
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.detected
---
## Statement

Use the [triangle fibre product](triangle-fibre-product-perfect.md)
$\Gamma=D_1\times_{A_{17}}D_2$ and let $\rho\colon\Gamma\to A_{17}$
give the common permutation. Put $K=\{u\in\Gamma:\rho(u)1=1\}$.

On the seventeen letters, give each letter two signs. Lift the
first pair of permutations $a,b$ to the signed letters by letting
$b$ preserve signs and $a$ change signs at $1,2$ only. This gives
an action of $D_1$. The action through the first projection of $K$
on the two signs at letter $1$ defines a character
$\epsilon\colon K\to\{1,-1\}$.

There are elements $t,s\in K$ such that
$$
\epsilon(t)\ne 1,\qquad sts^{-1}=t^{-1}.
$$

## Proof

The lifted permutations have orders two and seventeen since
$a$ fixes $1,2$. In $ab$ the cycle through $1$ is
$$
(1\ 14\ 10\ 6\ 2\ 15\ 7\ 0\ 13\ 9\ 5).
$$
It encounters both sign changes in one circuit and the other
cycles encounter neither. Thus the product raised to the
fifty-fifth power is the identity. The
[triangle relations](triangle-fibre-product-perfect.md)
give the action, and elements of $K$ act on the signs over $1$.

Let $x$ be the first rotation of $D_1$. Take $z\in D_1$ with
label $(9\ 1\ 13)$, which commutes with $a$. Then $x'=zxz^{-1}$
also has label $a$, so $t=(x'x,1)$ belongs to $K$.
On the two signs of $1$, the action of $x'$ is conjugate to
the action of $x$ over $9$, hence trivial. Since $x$ exchanges
the signs over $1$, we have $\epsilon(t)=-1$.

Take $y\in D_2$ with label $a$ and set $s=(x,y)$.
Both choices of labels are possible by surjectivity.
We have $s\in K$ since $a$ fixes $1$. Conjugation by $x$
takes $x'x$ to $xx'=(x'x)^{-1}$ since both rotations have order two.
Thus $sts^{-1}=t^{-1}$. $\blacksquare$
