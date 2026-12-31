---
name: A perfect fibre product of two triangle groups
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.Letters.gamma_perfect
---
## Statement

Take the even subgroups $D_1,D_2$ of the
[triangle groups](triangle-group-reduction.md) with respective triples
$(2,17,55)$ and $(3,7,13)$. Map each to $A_{17}$ by sending the
first two rotations $r_0=s_1s_2$ and $r_1=s_2s_0$ to the following
pairs $(a,b)$ and $(c,d)$, with permutations composed right to left.
$$
\begin{aligned}
a&=(0\ 3)(7\ 11),& b(i)&=i+13\pmod{17},\\
c&=(0\ 1\ 12)(3\ 7\ 10)(4\ 13\ 11)(5\ 9\ 16)(8\ 15\ 14),\\
d&=(0\ 13\ 11\ 2\ 16\ 9\ 5)(1\ 6\ 15\ 4\ 10\ 7\ 12).
\end{aligned}
$$
Writing $f,g$ for these maps, the group
$$
\Gamma=\{(x,y)\in D_1\times D_2:f(x)=g(y)\}
$$
is perfect.

## Proof

**The two quotient maps.** For either pair $(u,v)$ the orders of
$u,v,uv$ are precisely the three entries of its triple, by following
the cycles. The assignment therefore gives a homomorphism.
For an explicit construction, let the three reflections exchange two
copies of $A_{17}$. From the positive copy to the negative use left
multiplication by $v, u^{-1},1$ for $s_0,s_1,s_2$, respectively,
and on the return use the inverses. The relations hold on both copies,
and on the positive copy the first two rotations act by $u,v$.

Both maps are onto. In the first pair $b^4$ is the cyclic successor
and $(b^{-4}a)^{20}=(0\ 1\ 2)$. In the second the corresponding
words are $(cdcdc^{-1}d)^5$ and $(dcdc^{-1})^{13}$. Conjugating
the three-cycle by powers of the successor gives all consecutive
three-cycles. These generate the alternating group by induction.
When a new letter is added, the last consecutive cycle and its
inverse give, by conjugation by the earlier alternating group,
the three-cycles involving that letter. For three earlier letters
use cyclic permutations and both orders of the pair, and from
four earlier letters on use double transitivity.

**Passing to the fibre product.** Each $D_i$ is perfect, since
in its abelianization the three rotations multiply to one and
their orders are pairwise coprime. Put $N=\ker f$. The quotient
$E=D_1/[D_1,N]$ is perfect and maps onto $A_{17}$ with central
kernel $N/[D_1,N]$. The involution $r_0$ supplies an involutory
lift of $a$. The [central extension test](triangle-central-extension.md)
therefore gives $N=[D_1,N]$.

Each commutator $[u,n]$ with $u\in D_1$ and $n\in N$ lifts to
$[(u,v),(n,1)]=([u,n],1)$ in $\Gamma$ by taking $g(v)=f(u)$.
Thus $N\times\{1\}$ lies in the commutator subgroup of $\Gamma$.
The quotient by $N\times\{1\}$ is the perfect group $D_2$,
so the commutator subgroup is all of $\Gamma$. $\blacksquare$
