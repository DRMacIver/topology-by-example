---
name: Detecting a Lie ideal by a class in third homology
kind: general
status: lean
lean: TopologyByExample.MaltsevCompact.Lie.MatrixIdeal.detect
concerns:
  properties: [compact, connected, admits-topological-group-structure]
---
## Statement

Let $G$ be a connected closed subgroup of the unitary group $U(n)$. Write
$\mathfrak g$ for its real Lie algebra of skew-Hermitian matrices and
$L=\mathfrak g+i\mathfrak g$ for its complexification, with bracket
$[X,Y]=XY-YX$. Suppose the centre of $L$ is zero.
Let $I$ be a nonzero complex ideal of $L$, so $[L,I]\subseteq I$.
Write $D_I:G\to\mathrm{GL}(I)$ for conjugation on $I$.
There is a continuous map $a:\mathrm{SU}(2)\to G$ such that
$D_I\circ a$ induces an injection on third integral homology and $a(U)$
commutes with every matrix commuting with all of $I$, for each $U$.

## Proof

The exponential of $\mathfrak g$ contains a neighbourhood of the identity
by the closed subgroup theorem. Thus the exponentials generate $G$ by
connectedness. Each preserves $I$ by conjugation, since conjugation by
$\exp X$ acts as $\exp(\operatorname{ad}X)$, where
$\operatorname{ad}X(Y)=[X,Y]$. This justifies the definition of $D_I$.
We find a copy of the traceless two-by-two Lie algebra inside $I$ for
which the action on $I$ has only small summands, then compute their effects
on homology.

*A triple in the ideal.* Give matrices the inner product
$\langle X,Y\rangle=\operatorname{tr}(X^*Y)$. The adjoint of
$\operatorname{ad}X$ is $\operatorname{ad}(X^*)$, and $L$ is closed under
adjoints. Choose a maximal commuting real space $T$ of Hermitian matrices
in $L$. The commuting self-adjoint operators $\operatorname{ad}A$ for
$A\in T$ give simultaneous eigenspace decompositions of $L$ and $I$.
A *weight* is a real linear form $\alpha$ on $T$ for which some nonzero
$X$ satisfies $[A,X]=\alpha(A)X$ for every $A\in T$.

The zero weight space in $L$ is $T+iT$, by applying maximality to the
Hermitian parts of a matrix commuting with $T$. If $I$ were contained in
this abelian space, its brackets with every nonzero weight space would
belong both to $I$ and to that weight space, hence vanish. This would
put $I$ in the centre. There is therefore a nonzero weight on $I$.

For each such weight choose a nonzero vector $X\in I$ of weight $\alpha$.
The matrix $A=[X,X^*]$ lies in $I$ and is Hermitian of weight zero, so it
lies in $T$. Cyclicity of trace gives
$$
\operatorname{tr}(BA)=\alpha(B)\|X\|^2\qquad(B\in T).
$$
Thus $A\ne0$ and $\alpha(A)>0$. Rescale $X$ by a positive number to get
$e$ such that with $f=e^*$ and $h=[e,f]$,
$$
[h,e]=2e,\qquad [h,f]=-2f.
$$
In particular $f\in I$ since $h\in I$. Among these finitely many choices
take one with $\|h\|$ minimal. If $h_\beta$ is the matrix obtained for
another nonzero weight $\beta$ on $I$, the trace identity gives
$$
|\beta(h)|=\frac{2|\operatorname{tr}(h h_\beta)|}{\|h_\beta\|^2}
\le \frac{2\|h\|}{\|h_\beta\|}\le2.
$$

*From the triple to a map.* The standard upper and lower matrix units
and the diagonal matrix $\operatorname{diag}(1,-1)$ satisfy the same
brackets as $e,f,h$. Sending them to $e,f,h$ defines a Lie algebra map
on traceless matrices, respecting adjoints. To see how it exponentiates,
consider any three operators $P,Q,H$ satisfying these brackets with
$Q=P^*$ and $H=H^*$. For an eigenvector $v$ of largest eigenvalue $m$
of $H$, we have $Pv=0$. Induction using the brackets gives
$$
H Q^j v=(m-2j)Q^jv,\qquad
P Q^j v=j(m-j+1)Q^{j-1}v\quad(j\ge1).
$$
There is a last nonzero $Q^dv$, since the eigenvalues decrease strictly.
Applying the second formula with $j=d+1$ gives $m=d$. These vectors span
an invariant space. Its orthogonal complement is invariant too, so the
construction repeats.

On such a summand the formulas are precisely those on the $d$th symmetric
power of $\mathbb C^2$, the space spanned by the degree-$d$ monomials
in two basis vectors. Indeed the upper and lower units act by
$x\,\partial_y$ and $y\,\partial_x$ starting at $x^d$. Their iterates give
the same basis formulas. Acting on these symmetric powers by
$\mathrm{SU}(2)$ and transporting the action back gives a continuous
matrix action with the prescribed infinitesimal operators. On any
one-parameter subgroup the action is the exponential of its infinitesimal
operator, by differentiating the group law.

Apply this to $e,f,h$ on $\mathbb C^n$ to obtain $a$. Every element of
$\mathrm{SU}(2)$ is the exponential of a traceless skew-Hermitian matrix,
by unitary diagonalisation with eigenvalues $e^{it},e^{-it}$. Its image
under $a$ is the exponential of a skew-Hermitian element of $I$, hence
of $\mathfrak g$. This puts $a$ in $G$ and gives the required commutation
property.

*The summands on the ideal.* Apply the same decomposition to
$\operatorname{ad}e,\operatorname{ad}f,\operatorname{ad}h$ on $I$.
These are the infinitesimal operators for $D_I\circ a$. The bound on
weights gives $d\le2$ on every summand, and $d=2$ occurs since
$[h,e]=2e$. The three possibilities are the trivial action, the standard
action on $\mathbb C^2$, and conjugation on the traceless two-by-two
matrices. The last identification follows by starting at the upper
matrix unit and applying the same lowering formulas there. The
identifications intertwine the group actions since they intertwine
exponentials.

*Contributions on third homology.* Add one fixed complex line per
traceless summand, giving a map into some $\mathrm{GL}_N(\mathbb C)$.
It suffices to show injectivity after this enlargement. By the
[standard block calculation](special-unitary-block-third-homology.md),
$\mathrm{SU}(2)$ is a three-sphere and a standard block carries its
fundamental class to an infinite-order class $u$.
Every standard block gives the same class, since changes of basis act
by conjugations homotopic to the identity along paths in
$\mathrm{GL}_N(\mathbb C)$.

For two maps from $\mathrm{SU}(2)$ taking the identity to the identity,
pointwise multiplication adds the resulting homology classes. Indeed
the diagonal carries the fundamental class to the sum of the two axis
classes, as seen by projecting to each factor and using the
[sphere product formula](sphere-product-homology.md). Composing with
the two maps and multiplication gives the claim. Thus direct sums add
contributions by extending each action by the identity on the other
summands.

With the added scalar line, a traceless summand is conjugation on all
two-by-two matrices. Left multiplication by $U$ gives two standard
blocks by columns. Right multiplication by $U^{-1}$ gives two copies of
$\overline U$ by rows, each conjugate to $U$ by
$\left(\begin{smallmatrix}0&-1\\1&0\end{smallmatrix}\right)$.
Thus a traceless summand contributes $4u$. The total is $(b+4c)u$ for
$b$ standard and $c\ge1$ traceless summands. It has infinite order,
as required. $\blacksquare$
