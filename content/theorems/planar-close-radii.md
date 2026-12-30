---
name: 'A separate collar area contribution from closely spaced radii'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.Displacement.fine_area
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
and let $f:K\to K$ be continuous without fixed points. Suppose
[displacement data](planar-displacement-scale.md) $a,R,A$ exist.
Write $U_t$ for the open $t$-neighbourhood of $K$ and $|B|$ for
planar area.

Take $\delta>0$ and an integer $n\ge0$ with
$4\delta\le R$ and $64n\delta\le a$. Suppose $(r_i)$ is
nondecreasing with $2\delta\le r_0$ and $r_n\le4\delta$.
For each $i<n$ suppose $r_i<t_i\le r_{i+1}$ and
$$
 |x-y|<2t_i\quad\Longrightarrow\quad |f(x)-f(y)|<2r_{i+1}
 \qquad(x,y\in K).
$$
Then
$$
 |U_{3\delta}\setminus U_\delta|\ge n\pi a\delta/8.
$$

## Proof

For $n=0$ this is nonnegativity. Write $E_t$ for the
[exterior](planar-exterior-component.md) of $U_t$ and use the
same [normalised arguments](planar-exterior-arguments.md) $L_p$
outside $U_\delta$ at every index.

*The tests.* For $i<n$ apply the [radial test](planar-radial-test.md)
with $\eta=\delta$, $r=r_i$, $t=t_i$. Its two image centres $p_i,q_i$
satisfy $|p_i-q_i|<2r_{i+1}\le8\delta$. Thus the function
$$
 g_i(z)=|L_{p_i}(z)-L_{q_i}(z)|-1/4
$$
satisfies the test conditions with $b=8\delta$. In particular
$g_i(z)\ne0$ outside $U_\delta$ if $|z-p_i|\ge8\delta$.

*Starting signs.* Fix $j<n$. From $[2a,3a]$ omit the open intervals
of radius $16\delta$ about $|p_i-p_j|$ for $i<j$. Their total
length is at most $32j\delta\le a/2$. On each remaining circle
about $p_j$ of radius $\rho$ choose $w\in E_{r_j}$ with $g_j(w)>0$.
For $i<j$ we have
$$
 |w-p_i|\ge16\delta,\qquad |p_i-q_i|<2r_{i+1}\le2r_j.
$$
Hence $g_i(w)<0$ by the [short segment test](planar-overlap-sign.md)
at $s=r_j$, $b=8\delta$. The normalising point is farther than
$8\delta$ from $K$ because $4\delta\le R\le a/16$ and
$8a\le\operatorname{diam}K$.

*Counting discs.* Follow the circle towards a point of $K$ until
the distance to $K$ first reaches $2\delta$ at $v$. This is
possible since the distance at $w$ is at least $r_j\ge2\delta$.
The initial arc together with $B(v,\delta)$ stays outside
$U_\delta$, at distance greater than $8\delta$ from every $p_i$
for $i<j$ and at least $a$ from $p_j$. Thus all the starting signs
persist by continuity. The disc lies in $U_{3\delta}\setminus U_\delta$,
and discs for different indices are disjoint since the signs
disagree at the earlier index.

For a fixed $j$, use the [packing argument](planar-area-per-scale.md)
on the remaining radii. It gives at least $a/(8\delta)$ discs
of radius $\delta$ with disjoint interiors. Their combined area
is at least $\pi a\delta/8$. Sum over $j<n$. $\blacksquare$
