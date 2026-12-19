---
name: A sufficient condition for Borel’s conjecture by agreement of sequences
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.SparseAgreement.borelConjecture
---
## Statement

Consider families $(x_\alpha)_{\alpha<\omega_1}$ of functions
$\mathbb N\to\mathbb N$ with $x_\alpha(i)\le i$ for all $\alpha,i$.
Require also that for each $\alpha\ne\beta$ some $k$ satisfies
$$
x_\gamma(k)=x_\alpha(k),\quad x_\delta(k)=x_\beta(k)
\quad\Longrightarrow\quad x_\gamma(i)\ne x_\delta(i)
\quad\text{for every }i\ge k
$$
for all $\gamma,\delta<\omega_1$.

Suppose that for every such family there is a function
$f:\mathbb N\to\mathbb N$ such that for each
$g:\mathbb N\to\mathbb N$ the set
$$
\{\alpha<\omega_1:x_\alpha(f(n))=g(n)
   \text{ for infinitely many }n\}
$$
is countable.

Then Borel’s conjecture holds. Every subset of the real line of
[strong measure zero](delta-strong-measure-zero.md) is countable.

## Proof

Let $S\subseteq\mathbb R$ have strong measure zero. If $S$ is
uncountable, so is $S\cap[z,z+1]$ for some integer $z$. Choose
distinct points $t_\alpha$ of this intersection for $\alpha<\omega_1$.
Put
$$
x_\alpha(i)=\lfloor i(t_\alpha-z)\rfloor.
$$
The values lie between $0$ and $i$. Given distinct indices
$\alpha,\beta$, choose $k$ with $k|t_\alpha-t_\beta|>3$.
If $x_\gamma(k)=x_\alpha(k)$ and $x_\delta(k)=x_\beta(k)$,
then $k|t_\gamma-t_\alpha|<1$ and $k|t_\delta-t_\beta|<1$.
Thus $i|t_\gamma-t_\delta|>1$ for every $i\ge k$, so
$x_\gamma(i)\ne x_\delta(i)$. The hypothesis gives $f$.

Choose centres $c_n$ so that the balls of radii
$r_n=1/(4(f(n)+1))$ [cover each point infinitely often](strong-measure-zero-repeated-cover.md).
Define
$$
g(n)=\max\bigl(0,\lfloor f(n)(c_n-z-r_n)\rfloor\bigr).
$$
Whenever $t_\alpha$ belongs to the $n$th ball, the number
$f(n)(t_\alpha-z)$ exceeds or equals $f(n)(c_n-z-r_n)$ by less
than one, since $2f(n)r_n<1$. Taking floors and using nonnegativity
gives
$$
x_\alpha(f(n))\in\{g(n),g(n)+1\}.
$$
Thus for each $\alpha$ one of these two alternatives occurs infinitely
often. The hypothesis applied to $g$ and to $n\mapsto g(n)+1$ makes
$\omega_1$ a union of two countable sets, a contradiction.
$\blacksquare$
