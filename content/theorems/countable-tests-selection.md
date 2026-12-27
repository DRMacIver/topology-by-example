---
name: 'Selecting indices with a common eventual bound'
kind: general
status: lean
lean: TopologyByExample.Forcing.PropertyDCohen.Principle.selection
---
## Statement

Assume the [countable test principle](cohen-countable-tests.md).
Let $p$ be any relation on $\mathbb N$, and let
$b\colon\mathbb N\to\mathbb N$. For a function $a\colon\mathbb N\to
\mathbb N$ write
$$
D(a)=\{n:\ \forall r<n,\ p(r,n)\ \text{or}\ n\le a(r)\}.
$$
There is a family of functions $(a_i)_{i\in I}$ such that, for every
family of functions $t_i\colon\mathbb N\to\mathbb N$, some function
$g\ge b$ has the following property. Whenever $s_j\to\infty$ and
$p(r,s_j)$ holds eventually for each fixed $r$, there is an $i$ with
$$
s_j\in D(a_i),\qquad t_i(s_j)\le g(s_j)
$$
simultaneously for infinitely many $j$.

## Proof

Take the array $(R_i)$ of the principle and choose $a_i(r)\in R_i$
above $r$. Given the $t_i$, code pairs of integers by integers and put
$$
X_i=\{(n,t_i(n)): n\in D(a_i)\}.
$$
Apply the principle to this array, obtaining $\mathcal L$. For each
$B\in\mathcal L$ and $n$ choose one value $m_B(n)$ with
$(n,m_B(n))\in\bigcup_{i\in B}X_i$ if possible, and zero otherwise.
Number the members of $\mathcal L$ by distinct natural numbers.
Let $g(n)$ be the maximum of $b(n)$ and the values $m_B(n)$
for the finitely many $B$ numbered at most $n$. Thus $g$ eventually
dominates each $m_B$.

For a sequence as in the statement put
$Z=\{(s_j,m):m\le g(s_j)\}$. Fix $B\in\mathcal L$ and let $k$ be its
gap threshold. For all sufficiently large $j$ we have
$m_B(s_j)\le g(s_j)$ and $p(r,s_j)$ for every $r<k$. Choose $i\in B$
with $R_i\cap[k,s_j)=\varnothing$. For $k\le r<s_j$ this forces
$a_i(r)\ge s_j$. Consequently $s_j\in D(a_i)$, and
$(s_j,m_B(s_j))$ belongs to both the test union and $Z$. The first
coordinates tend to infinity, so their intersection is infinite.

Now $Z$ meets some $X_i$ infinitely. Since $X_i$ has at most one
pair with any fixed first coordinate, the required inequalities hold
for infinitely many $j$. $\blacksquare$
