---
name: 'Interleaving paths on a diagonal defeats the partial dichotomy'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.UncountableCutoff.Model.not_partial_at
---
## Statement

Let $X$ be the [grid with interleaved paths](transversal-uncountable-grid.md)
with index set $I$ and origin $o$. Then $X^I$
[fails the partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
at the constant tuple $\bar o$ with value $o$.

## Proof

For every $z\in Z=2^{\mathbb N}$ the grid tests just one interleaving
$w(z)=d(a(z),z)$. We use coordinate $a(z)$ to recover a test at
$z$ itself.

*The diagonal.* For $i\in I$ send $(p,m)\in D$ to $u_i(p,m)\in X$
by interleaving the first $|p|$ bits of $b_i$ with $p$ and keeping
the height $m$. The resulting word has length $2|p|$ and its odd
bits recover $p$. Thus every $u_i$ is injective. Put
$$
 \delta(p,m)=(u_i(p,m))_{i\in I}.
$$
This too is injective, since $I$ contains $a(z)$ for any $z\in Z$.

For $A\subseteq D$ the image $\delta[A]$ converges to $\bar o$
exactly when every $u_i[A]$ converges to $o$. One direction follows
by projection. Conversely, a basic neighbourhood of $\bar o$
restricts only finitely many coordinates. Each such restriction
excludes finitely many values from $u_i[A]$, each occurring in
just one tuple of $\delta[A]$ by injectivity.

*Recovering each path.* For $i=a(z)$, reading the even and odd
bits gives
$$
 u_i(p,m)\in C(w(z),2n)
 \quad\Longleftrightarrow\quad (p,m)\in C(z,n).
$$
For $i\ne a(z)$, choose $j$ with $b_i(j)\ne b_{a(z)}(j)$.
The entire image of $u_i$ misses $C(w(z),2j+1)$ because the
even bit at position $2j$ would have to agree.

By the [convergence criterion](transversal-uncountable-grid.md),
it suffices to test the exceptional paths at even depths, since a
cone can always be made smaller. Consequently $\delta[A]$ converges
to $\bar o$ exactly when both of the following hold.

* At each $z$ outside $\{z_\xi:\xi<\mathfrak b\}$, the set $A$
  misses some cone at $z$, since $V_{w(z)}=\varnothing$.
* At each $z_\xi$, on some cone at $z_\xi$ all $(p,m)\in A$
  satisfy $m\le f_\xi(2|p|)=e_\xi(|p|)$.

These are the [two grid tests](transversal-path-tests.md) together
for the positive scale $(e_\xi)$. Indeed, each $z_\xi$ is the code
of $e_\xi$ and has infinitely many ones. The first test requires
avoidance at paths with finitely many ones. The second requires
avoidance at the remaining noncodes and the stated height bound
at each code. Applying the
[obstruction from the two tests](transversal-path-intersection.md)
to $\delta$ gives the failure at $\bar o$. $\blacksquare$
