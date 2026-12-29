---
name: The coefficient module from the third plane
order: 11
status: lean
lean: TopologyByExample.TriangleGroups.Trifold.lattice
---
## Statement

For $K=\ker\mu$, let $F$ be the integral chain complex on
$K$-orbits of the cells in the last plane. Use the
[triangle boundaries](../../../theorems/triangle-product-homology.md)
$\partial w=\sum_i e_i(w)$ and
$\partial e_i(w)=v_{i+2}(w)-v_{i+1}(w)$, where $w$ is a
chamber, $e_i$ its edge of type $i$ and $v_i$ the opposite vertex.

Then $V=H_1(F)$ is a finitely generated free abelian group.
The action of $D'$ on $V$ has the following properties.

* The coinvariants $V_{D'}$ vanish.
* The fixed group $(V/mV)^{D'}$ vanishes for every integer $m$.
* For each vertex rotation $r$ of order $n$ among $x,y,(xy)^{-1}$,
  $V^r=N_r V$ where $N_r=1+r+\cdots+r^{n-1}$.

## Proof

Use the [exact complex upstairs](../../../theorems/triangle-product-homology.md)
on the last plane before taking orbits. Taking orbits preserves
the vertex augmentation sequence, since differences of vertices
are boundaries of paths. The [finite index](labels.md) of $K$
makes all $F_i$ finite free, hence $V$ is finitely generated.

**Periods.** Read a cycle $a\in F_1$ as a $K$-invariant function
on edges upstairs. Write $\epsilon(w)$ for the chamber parity
sign and $s_i$ for the wall reflection of type $i$ in this plane.
There is a function $p$ on chambers with
$$
p(w)-p(ws_i)=\epsilon(w)a(e_i(w)).
$$
Indeed the right side changes sign under reversal. Around a
vertex the signed sum is the vertex coefficient of $\partial a$
up to sign, hence zero. Here the orbit boundary reads correctly
on individual lifts since $K$ acts freely on the cells. Apply
[chamber integration](../../../theorems/triangle-group-chamber-potentials.md).

Such a potential is unique up to a constant. For $k\in K$,
$p(kw)-p(w)$ is independent of $w$, giving a homomorphism
$K\to\mathbb Z$. If $a=\partial b$, the function
$w\mapsto\epsilon(w)b(w)$ is a potential with zero periods.
Conversely if all periods vanish then $\epsilon p$ is a chamber
chain downstairs with boundary $a$. The period map embeds $V$
in $\operatorname{Hom}(K,\mathbb Z)$, so $V$ is torsion-free
and hence free.

If the periods vanish modulo $m\ne0$, then $\epsilon p$ is
$K$-invariant modulo $m$. Lift its values on the chamber orbits
to integers. Subtracting the boundary of this lift from $a$ leaves
a multiple of $m$, whose quotient by $m$ is still a cycle since
$F_0$ is torsion-free. Thus the period map modulo $m$ is also
injective on $V/mV$. Translation of a cycle acts on its periods
by conjugation of $K$, so a fixed class gives a character
vanishing on $[D',K]$. This is [all of $K$](kernel.md), proving
the second assertion, including $m=0$ by integral injectivity.

**Coinvariants.** Join a vertex $v$ upstairs to $kv$ by an edge
chain and project it to $F$. Its class $\ell(k)$ is independent
of the chain by exactness upstairs. It is independent of $v$ as
well, since changing $v$ adds a path and the negative of its
$k$-translate. Concatenation makes $\ell$ additive on $K$, and
$\ell(gkg^{-1})=g\ell(k)$ for $g\in D'$.

These classes generate $V$. Lift a cycle to an edge chain upstairs.
Its boundary sums to zero in each vertex orbit, hence is a sum
of differences $kv-v$. Subtract chains joining those pairs.
The remaining cycle bounds upstairs. Passing to coinvariants,
$\ell$ kills $[D',K]=K$, so the coinvariants vanish.

**The norm.** Let $r$ fix the class of $a$, say
$ra-a=\partial b$. The functions
$p(r^{-1}w)-p(w)$ and $\epsilon(w)b(w)$ are potentials for this
difference. They agree up to a constant. The signed chamber sum
$\Omega$, of coefficient $\epsilon(w)$ at $w$, is a cycle,
so we can add a multiple of $\Omega$ to $b$ to make them equal.
Then $N_r b=0$ by telescoping.

In a free abelian group on a permuted basis, the kernel of
$N_r$ equals the image of $r-1$. On each cyclic orbit, the norm
vanishes exactly when the sum of the coefficients is zero, and
successive differences generate this subgroup. Write
$b=(r-1)c$. Then $a-\partial c$ is fixed. Each orbit of $r$ on
the edge basis has size $n$, since edge stabilisers in $D'$ are
trivial and $\mu$ preserves the order of $r$. Thus
$a-\partial c=N_r w$ for some $w\in F_1$.

We have $N_r\partial w=0$, so $\partial w=(r-1)v$ for some
$v\in F_0$. Subtract a multiple of the vertex fixed by $r$ to
arrange that $v$ has augmentation zero. Write $v=\partial e$.
Now $w-(r-1)e$ is a cycle whose norm represents the required
class. Every norm is fixed, proving equality. $\blacksquare$
