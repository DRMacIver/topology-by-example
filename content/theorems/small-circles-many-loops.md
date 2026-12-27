---
name: 'A continuum of distinguishable loops in each neighbourhood'
kind: general
concerns: {properties: [normal, t2, first-countable, locally-path-connected, dim-at-most-one, semilocally-simply-connected]}
status: lean
lean: TopologyByExample.exists_integer_separated_loops_in_of_small_circles
---
## Statement

Suppose $X$ is first countable, locally path connected and normal
Hausdorff of dimension at most one. Suppose each neighbourhood of
$x\in X$ contains an embedded circle. In any given neighbourhood $U$
of $x$ there are loops $p_b$ at $x$, indexed by all binary sequences
$b$, with images in $U$. For $b\ne b'$ some homomorphism
$\pi_1(X,x)^{\mathrm{ab}}\to\mathbb Z$ takes different values on
the classes of $p_b$ and $p_{b'}$.

## Proof

Choose a decreasing countable basis at $x$ of path connected open sets
inside $U$. In its first member choose a circle and a path from $x$
to it. Follow the path, traverse the circle once and return by the
reverse path. This gives a loop $\ell_0$. The inverse parametrisation
of the circle [extends over $X$](circle-extension-dimension-one.md)
to a map $g_0:X\to S^1$, so $g_0\ell_0$ has winding number one.

At step $n$ choose a strictly later basis member whose image under
each earlier $g_i$ is contained in an open semicircle. Use it to
construct $\ell_n$ and $g_n$ as before. For $b=(b_n)_{n\ge0}$ put
$\ell_n$ in the $n$th time interval of length $2^{-n-1}$ if $b_n=1$,
and stay at $x$ on that interval otherwise. The resulting path $p_b$
extends continuously to time $1$ with value $x$ because the basis
members shrink to $x$.

If the first disagreement occurs at $n$, compose the two loops with
$g_n$. The common initial pieces have equal winding number. The
entire remaining tails after the $n$th piece stay in an open semicircle
and contribute zero. The winding numbers therefore differ by one.
Winding number after composition with $g_n$ is a homomorphism on
the ambient fundamental group and factors through its abelianisation. $\blacksquare$
