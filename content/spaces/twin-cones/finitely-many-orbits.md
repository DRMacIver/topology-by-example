---
value: true
status: lean
lean: TopologyByExample.TwinCone.finitelyManyOrbits
---
## Proof

Consider a diffeomorphism $f$ of the plane fixing $0$ and preserving
the closed disk $D$ and its punctured interior $L$ setwise. It lifts
to a homeomorphism of the [split disk](index.md) $F$. Move the
projection $z$ to $f(z)$. Over a split point $p$, send the direction
$u(p)$ to the unit vector along $Df(p)u(p)$.

Indeed, for the new direction coordinate at $f(p)$, normalise
the vector
$$
\begin{cases}
(f(z)-f(p))/|z-p| & z\ne p,\\
Df(p)u(p) & z=p.
\end{cases}
$$
It never vanishes. Its difference from $Df(p)u(p)$ tends to zero as
$z\to p$, by differentiability and the equation $|z-p|u(p)=z-p$.
Thus each coordinate is continuous. The chain rule shows that the
lift of $f^{-1}$ is inverse to the lift of $f$.

Rotations suffice to move any boundary point to $1$. They also
move the projection of a split point to a positive real $r<1$.
To send $r$ to $\frac12$, put $c=(r+\frac12)/2$. Choose a ball about
$c$ of radius strictly between $|r-\frac12|/2$ and $\min(c,1-c)$.
Inside it make a half turn about $c$, tapering the angle smoothly
to zero before the boundary of the ball. More precisely, use
$$
z\longmapsto c+\exp(i\theta\beta(|z-c|^2))(z-c),
$$
where $\theta=\pi$ and $\beta$ is smooth. Choose $\beta$ so that
$z\mapsto\beta(|z-c|^2)$ equals one on a smaller closed ball
containing both points and zero outside the larger ball.
The radius is unchanged, so negating the angle gives the inverse.
Another such turn centred at $\frac12$ with a suitable angle fixes
the projection and rotates the direction to $1$. Thus three representatives suffice
on $F$, including the centre $o$.

These homeomorphisms fix $o$. Combine them with increasing
homeomorphisms of the height interval, which have three orbits.
The product maps descend to the cone, as do their inverses, and
fix the base centre. Apply them independently to the two cones.
The resulting maps agree at the common point and give finitely many
orbits on the union. $\blacksquare$
