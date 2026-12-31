# A nonhomogeneous factor of the Hilbert cube

[Longer arguments](README.md) · [Mathematical notes](../README.md)

**Proposed counterexample with an external dependency.** This is an informal note.

Suppose X is a compact metric space and X × X is homeomorphic to the Hilbert cube [0,1]^ℕ. Must X be homogeneous?

Both products have the product topology. Homogeneous means that for any x,y in X there is a homeomorphism h from X onto itself with h(x)=y.

## Review of the argument

Puncturing the cone distinguishes its apex. The proposed base is acyclic by the determinant computation, and the permutation representation detects a nontrivial fundamental group. In the square the relevant join becomes contractible. Moving off the pair of vertices allows disjoint perturbations using high cube coordinates. The exact hypotheses of Toruńczyk's Hilbert cube characterisation still need checking.

## Working argument

**No.** Write $Q=[0,1]^{\mathbb N}$ and take the cone convention

$$
CY=(Y\times[0,1])/(Y\times\{0\}).
$$

We will take $X=C(K\times Q)$ for a connected acyclic finite polyhedron $K$ with nontrivial fundamental group. The point of acyclicity is that the join $K*K$ is contractible. This allows a small perturbation of the identity on the square that misses the pair of cone points.

##### The polyhedron and the two kinds of points

Take the presentation complex of

$$
\langle a,b\mid a^2=b^3=(b^{-1}a)^5\rangle .
$$

Specifically, attach two disks to a bouquet of two circles by the words $a^2b^{-3}$ and $a^2(b^{-1}a)^{-5}$. This is a finite polyhedron, as one can use polygonal word maps, attach their mapping cylinders to the graph and cap the two outer circles by disks. The cellular boundary from degree two to degree one has columns $(2,-3)$ and $(-3,5)$. Its determinant is $1$, so all reduced integral homology vanishes. On the other hand, with permutations composed right to left,

$$
a\longmapsto (1\,2)(3\,4),\qquad b\longmapsto (1\,3\,5)
$$

gives a nontrivial homomorphism from the fundamental group to $A_5$, since the image of $b^{-1}a$ is $(1\,2\,5\,3\,4)$.

Set $B=K\times Q$, and let $v$ be the vertex of $X=CB$. The complement of $v$ is $B\times(0,1]$, homotopy equivalent to $K$. By contrast, deleting any single point at height one leaves a space contractible to $v$ by multiplying heights by $1-t$ for $0\le t\le1$. No homeomorphism can carry $v$ to such a point.

##### The absolute retract condition

We use the Hilbert cube characterization theorem of Toruńczyk in the following form. A compact metrizable absolute retract is homeomorphic to $Q$ if, for every finite $n$, any two maps from $[0,1]^n$ into it admit arbitrarily close uniform approximations with disjoint images. We will obtain the stronger approximation property for two copies of the identity map, which suffices by composition.

First, $P=CK$ is a contractible finite polyhedron, hence a compact metric absolute retract. Indeed a finite polyhedron is a neighborhood retract in a Euclidean space, and a contraction allows one to turn a neighborhood retraction into a global retraction by contracting its values to a fixed point outside a smaller neighborhood. Let $h:P\to[0,1]$ be the height. The map

$$
[(k,q),s]\longmapsto ([k,s],sq)
$$

identifies $X$ homeomorphically with the subspace of $P\times Q$ consisting of $(p,u)$ with $u_i\le h(p)$ for all $i$. It is a continuous bijection from a compact space to a Hausdorff space. This subspace is a retract by replacing each $u_i$ by $\min(u_i,h(p))$. Since $Q$ is an absolute retract by coordinatewise extension, and products and retracts preserve this property, $X$ and $X\times X$ are compact metrizable absolute retracts.

##### Moving off the pair of vertices

There is a homeomorphism $X\times X\cong CL$, where $L=B*B$. To see it, use radius equal to the maximum of the two cone heights. The radius-one level is the join. Explicitly, for a join parameter $w\in[0,1]$ and radius $r$, give the two $B$-coordinates heights

$$
\frac{r(1-w)}{\max(1-w,w)},\qquad \frac{rw}{\max(1-w,w)}.
$$

At each end the zero-height coordinate is forgotten, and at zero radius everything is identified. This defines a continuous bijection from $CL$ to the square, hence a homeomorphism.

Contracting the cube coordinates gives a deformation retraction of $L$ onto $K*K$. This latter join is covered by the open regions $w<2/3$ and $w>1/3$, each retracting by deformation to one copy of $K$, with intersection homotopy equivalent to $K\times K$. The inclusion maps correspond up to homotopy to the two projections. By van Kampen, the fundamental group of the join is trivial, since each loop from either factor is identified with a constant loop in the other. The intersection is acyclic by Künneth, so the join is acyclic by Mayer–Vietoris. As a simply connected acyclic finite polyhedron it is contractible by Hurewicz and Whitehead. Thus $L$ is contractible.

Choose a contraction $H(z,t)$ of $L$ starting at the identity and ending at a constant. For $0<\delta<1$, map $CL$ into itself by

$$
p_\delta([z,r])=
\begin{cases}
[H(z,1-r/\delta),\delta],&0\le r\le\delta,\\
[z,r],&r\ge\delta.
\end{cases}
$$

This is continuous, including at zero because the value there is independent of $z$. It misses the vertex and tends uniformly to the identity since the subcone of radius at most $\delta$ has diameter tending to zero.

##### Disjoint approximations

For $c\in\{0,1\}$, let $M_{j,c}$ on $X\times X$ set the $j$-th cube coordinate in each cone factor to $c$, leaving the heights and $K$-coordinates alone. This descends continuously through the cone identifications. In the model inside $(P\times Q)^2$ it replaces the $j$-th entry of each scaled cube vector by its corresponding height times $c$. Thus these maps converge uniformly to the identity as $j\to\infty$, using the usual summable weights on cube coordinates.

Now $M_{j,0}\circ p_\delta$ and $M_{j,1}\circ p_\delta$ have disjoint images. Every image point has a positive height in at least one factor, and in that factor its unscaled $j$-th cube coordinate determines which of the two maps produced it. Taking $\delta$ small and $j$ large gives the required approximations. The characterization theorem gives $X\times X\cong Q$, while the punctured spaces above show that $X$ is not homogeneous.

Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
