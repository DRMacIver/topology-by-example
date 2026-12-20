---
value: true
status: lean
lean: TopologyByExample.CWGTwo.compact
---
We identify $G_2$ with a closed set of triples of unit vectors.
A *Cayley frame* is an orthonormal triple $(i,j,k)$ of imaginary
octonions with $k\perp ij$. The [reference triple](index.md) $(p,q,r)$
is such a frame, since $pq=(\mathbf k,0)$.

*Multiplication in a frame.* The octonion norm is multiplicative.
In the sum of the squared norms of $ac-\bar d b$ and $da+b\bar c$
the cross terms cancel since
$\operatorname{Re}(ac\bar b d)=\operatorname{Re}(dac\bar b)$.
This uses $\operatorname{Re}(uv)=\operatorname{Re}(vu)$ for
quaternions, which follows by expanding in the quaternion basis.
The four remaining terms sum to
$(|a|^2+|b|^2)(|c|^2+|d|^2)$.

Polarisation gives
$\langle ax,ay\rangle=|a|^2\langle x,y\rangle$ for octonions,
and the same identity for right multiplication. Replacing $a$ by
$a+e$ and subtracting the two diagonal terms shows that left
multiplication $L_a$ by an imaginary $a$ is skew-adjoint. Thus
$L_a^2=-|a|^2\mathrm{id}$. Applying this to $a+b$ gives
$L_aL_b=-L_bL_a$ for perpendicular imaginary $a,b$.
In particular $ab=-ba$. If $a,b$ are orthonormal and imaginary,
$ab$ is a unit perpendicular to $e,a,b$ by skew-adjointness and
the two inner product identities. Also $a(ab)=-b$ and $b(ab)=a$.

For a frame, put $d=ij$. The vectors $e,i,j,d$ form an orthonormal
basis of a subspace closed under multiplication by the preceding
identities. Right multiplication by $k$ gives a second orthonormal
list $k,ik,jk,dk$ perpendicular to the first. Indeed $k$ is
perpendicular to the first subspace, and for $b=i,j,d$ and $a$
in that subspace, $\langle a,bk\rangle=-\langle ba,k\rangle=0$.

Number the resulting basis $e,i,j,d,k,ik,jk,dk$ from $0$ to $7$.
The products of the seven imaginary vectors are given by the oriented
triples
$$
123,\quad145,\quad246,\quad347,\quad257,\quad176,\quad365.
$$
Each triple means that the first two vectors multiply to the third,
also in cyclic order. Reversing the order negates the product and
each square is $-e$. The first four triples follow by definition.
For the others use
$$
i(jk)=-i(kj)=k(ij)=-dk,\qquad j(ik)=-i(jk)=dk,
\qquad d(jk)=-j(dk)=ik.
$$

*The space of frames.* An element of $G_2$ sends $(p,q,r)$ to a
frame. Conversely the linear map taking the reference basis to the
basis of any given frame is an isometry preserving the unit and all
basis products. Bilinearity gives multiplicativity on all of
$\mathbb O$. The three images determine all eight basis images, so
this is the inverse to evaluation on $(p,q,r)$. Evaluation is
continuous, and its inverse is continuous since each basis image
depends continuously on the frame.

The frame equations are closed conditions on a product of three
compact unit spheres. Thus the frame space, and hence $G_2$, is
compact. $\blacksquare$
