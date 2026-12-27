---
name: A cofinal family below the finite alephs
kind: general
status: lean
lean: TopologyByExample.KojmanShelah.exists_cofinal_family
references:
- {source: kojman-pcf, locator: "§§2–4, club guessing, approachability and exact upper bounds"}
---
## Statement

There is an infinite $S\subseteq\{2,3,\ldots\}$ for which
$\prod_{k\in S}\omega_k$ has a family of length $\omega_{\omega+1}$
cofinal for strict eventual domination. Thus each $x$ in the product is
strictly below some member of the family at all but finitely many coordinates.

## Proof

Put $\lambda=\omega_{\omega+1}$ and take a
[chain with increasing tails](kojman-shelah-long-chain.md)
$(f_\alpha)_{\alpha<\lambda}$ in $\prod_{n<\omega}\omega_{n+1}$.
An upper bound $h$ of this chain is an ordinal-valued function on $\omega$
with $f_\alpha<^* h$ for every $\alpha$. Write $u\le^* v$ when
$u(n)\le v(n)$ for all sufficiently large $n$.

**Rounding.** Fix $m<\omega$. At each $n$ let $S_n$ be a set of at most
$\aleph_m$ ordinals containing $\omega_{n+1}$. Write $r_\alpha(n)$ for
the least member of $S_n$ at least $f_\alpha(n)$. Some $r_\alpha$ is an
upper bound. Otherwise, for each $\alpha$ there is $b(\alpha)<\lambda$
with $f_{b(\alpha)}(n)\ge r_\alpha(n)$ infinitely often. Choose
$(\alpha_i)_{i<\omega_{m+1}}$ as in the chain property. Since
$b(\alpha_i)<\alpha_{i+1}$, there is $n_i>m$ with
$$
 r_{\alpha_i}(n_i)\le f_{b(\alpha_i)}(n_i)<f_{\alpha_{i+1}}(n_i).
$$
At each coordinate above $m$, the $f_{\alpha_i}$ increase and their
roundings never decrease. Thus $i\mapsto(n_i,r_{\alpha_i}(n_i))$ is an
injection into a set of size at most $\aleph_m$, a contradiction.

**A least bound.** If there is no $\le^*$-least upper bound, construct
upper bounds $u_i$ for $i<\omega_1$. At stage $i$ round into the sets
$\{\omega_{n+1}\}\cup\{u_j(n):j<i\}$ and choose a rounded upper bound
$r^i_{\alpha_i}$. Choose $u_i$ with $r^i_{\alpha_i}\not\le^* u_i$.
Now take $\beta<\lambda$ above all $\alpha_i$ and round $f_\beta$
using all the $u_i$ at once. Only countably many $u_i$ are needed to
achieve these minima. For some $i$ they have all appeared before stage
$i$, so this rounding is $r^i_\beta$. Since $f_\beta<^*u_i$, we get
$r^i_{\alpha_i}\le^*r^i_\beta\le^*u_i$, a contradiction.

Take a least upper bound $h$, truncating each coordinate at $\omega_{n+1}$.
If $v<^*h$, round with the two choices $v(n)$ and $\omega_{n+1}$.
A rounded upper bound is at least $h$ eventually. Hence the corresponding
$f_\alpha$ exceeds $v$ eventually. Also, for each $m$ there are infinitely
many $n$ with $\operatorname{cf}h(n)>\aleph_m$. Otherwise, at almost all
coordinates use a cofinal subset of $h(n)$ of size at most $\aleph_m$
together with $\omega_{n+1}$, taking just the endpoint elsewhere.
The rounded upper bound would be strictly below $h$ eventually.

**Changing coordinates.** Choose increasing $n_i$ with
$\operatorname{cf}h(n_i)=\aleph_{k_i}$ for strictly increasing integers
$k_i>1$. Put $S=\{k_i:i<\omega\}$ and take strictly increasing cofinal
maps $e_i:\omega_{k_i}\to h(n_i)$. At coordinate $k_i$ replace
$f_\alpha(n_i)$ by the least $\xi$ with $e_i(\xi)\ge f_\alpha(n_i)$,
using zero if none exists. Given $x$ in the stated product, put
$v(n_i)=e_i(x(k_i))$ and take $v=0$ elsewhere. Since $0<^*h$, we have
$v<^*h$. Some $f_\alpha$ eventually exceeds $v$ and is eventually
strictly below $h$, so its replacement eventually exceeds $x$. $\blacksquare$
