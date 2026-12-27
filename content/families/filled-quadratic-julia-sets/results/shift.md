---
name: 'Coding by the one-sided binary shift'
status: lean
lean: TopologyByExample.exists_conjugacy_filledJuliaSet_of_notMem
order: 2
when: [escaping]
---
## Statement

If $c\notin M$, there is a homeomorphism
$e:K_c\to\{0,1\}^{\mathbb N}$ with
$e(f_c(z))_n=e(z)_{n+1}$ for all $z\in K_c$ and $n\ge 0$.

## Proof

Choose $R>\max(2,|c|)$ different from the moduli of all iterates of $c$.
Take the first $n$ with $|f_c^n(c)|>R$ and put
$U=(f_c^n)^{-1}(B(0,R))$. Each earlier inverse image contains $c$,
so the [connected inverse image argument](connectedness.md) makes $U$
connected. The maximum modulus principle fills in the inside of every
simple closed curve in $U$, hence $U$ is simply connected.

We have $K_c\subset U$, $c\notin\overline U$ and
$f_c^{-1}(\overline U)\subset U$ by the escape estimate.
The two holomorphic branches of $\sqrt{z-c}$ on $U$ thus have disjoint
images with compact closure in $U$. In a conformal disc coordinate both
images lie in a disc of radius $r<1$ centred at $0$. Applying Schwarz–Pick
after dividing each branch by $r$ shows that each contracts hyperbolic
distance by a factor at most $r$.

Label the two branches by $0,1$. Each carries $K_c$ into itself and their
images partition $K_c$ into two clopen sets. Record which set contains
$f_c^j(z)$ at each $j$. Any finite word specifies a nonempty compact set,
the image of $K_c$ under the corresponding composition of inverse branches.
These sets nest along an infinite word and their hyperbolic diameters tend
to zero. Thus each word has a unique point and the continuous coding is
a homeomorphism by compactness. Iteration drops the first digit. $\blacksquare$
