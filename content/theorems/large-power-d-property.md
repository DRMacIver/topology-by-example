---
name: 'The D-property in uncountable powers'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.d_iff_compact
concerns:
  properties: [van-douwen-d-space, t1, compact]
references:
  - {source: hirata-yajima-2015-d-products, locator: 'The power of the discrete naturals, as reported in the next reference', note: 'The theorem for the discrete naturals. This paper was not read.'}
  - {source: barriga-acosta-gartside-2021-d-products, locator: 'Proposition 17, pp. 8–9', note: 'An analogous theorem for countable box topologies and exponents above the continuum. The proof here adapts its argument to the product topology and $\omega_1$ coordinates.'}
---
## Statement

For a [$T_1$](../properties/t1.md) space $X$ and an uncountable set $I$,
the power $X^I$ is a [D-space](../properties/van-douwen-d-space.md)
if and only if $X$ is [compact](../properties/compact.md).

## Proof

*Compactness suffices.* If $X$ is compact, then $X^I$ is compact and $T_1$.
For any neighbourhood assignment, finitely many of the neighbourhoods cover $X^I$,
and a finite subset of a $T_1$ space is closed and discrete.

*Reducing necessity to the naturals.* Suppose $X^I$ is a
D-space and $X$ is noncompact. A coordinate line is closed, so $X$
is itself a D-space. It cannot be countably compact, since then
each closed discrete kernel would be finite and any open cover
would have a finite subcover. Thus $X$ contains a closed discrete
copy of $\mathbb N$, and $\mathbb N^I$ is a closed subspace of $X^I$.
Fixing all but $\aleph_1$ coordinates, we see that
$\mathbb N^{\omega_1}$ is a D-space too.

*A closed subspace.* Let $F_\alpha$ consist of the $x\in\mathbb N^{\omega_1}$
that are injective and nonzero on $\alpha$ and zero from $\alpha$ on. It is
nonempty for every $\alpha<\omega_1$. Let $F=\bigcup_{\alpha<\omega_1}F_\alpha$.
In a limit point of $F$ no zero comes before a nonzero value, and the
nonzero values are distinct. The nonzero values then occur on an initial
segment that injects into $\mathbb N$, so $F$ is closed.

*A neighbourhood assignment.* For $x\in F_\alpha$ put
$N(x)=\{y\in F\mid y(\alpha)=0\}=\bigcup_{\beta\le\alpha}F_\beta$, an open
set containing $x$. If the sets $N(x)$ with $x\in E$ cover $F$, then $E$
meets $F_\alpha$ for arbitrarily large $\alpha$. We show that such an $E$
has an accumulation point in $F$, so it is not a closed discrete kernel.

*Closing off.* For every finite partial function $p$ from $\omega_1$ to
$\mathbb N$ that some member of $E$ extends, choose such a member and let
$f(p)$ be the $\alpha$ for which it lies in $F_\alpha$. Only countably many $p$ have
domain contained in a given countable ordinal. So there are countable ordinals
$\delta_0<\delta_1<\cdots$ such that $f(p)<\delta_{n+1}$ whenever $f(p)$ is defined and
the domain of $p$ is contained in $\delta_n$. Let $\delta=\sup_n\delta_n<\omega_1$. A finite
subset of $\delta$ is contained in some $\delta_n$, so $f(p)<\delta$ whenever $f(p)$ is
defined and the domain of $p$ is contained in $\delta$.
Take $x\in E\cap F_\alpha$ with $\alpha\ge\delta$, and let $z$
agree with $x$ below $\delta$ and vanish from $\delta$ on. Then $z\in F_\delta$.

Consider a neighbourhood of $z$ given by its values on a finite set $C$. The
restriction of $x$ to $C\cap\delta$ is extended by some
$y\in E\cap F_\beta$ with $\beta<\delta$. This $y$ agrees with $z$ on $C\cap\delta$,
and both vanish on $C\setminus\delta$. So $y$ is in the neighbourhood, and $y\ne z$ because $y(\beta)=0\ne z(\beta)$.
Thus $z\in F$ is an accumulation point of $E$, and $E$ is not closed and discrete.
Hence $F$ is not a D-space. Since $F$ is closed in $\mathbb N^{\omega_1}$, neither is
$\mathbb N^{\omega_1}$, a contradiction. $\blacksquare$
