---
name: 'One ordinal decides all hereditary incidence tests at a point'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1]
status: lean
lean: TopologyByExample.Alpha.Overlap.Critical.test
---
## Statement

Let $x$ have [critical ordinal](alpha-incidence-critical.md)
$\kappa$. Let $\mathcal R$ be a hereditary family of finite
subsets of $\mathbb N$ containing $\varnothing$.

Say $\mathcal R$ is *persistent at $\kappa$* if it has
[lower bound $\kappa$](alpha-incidence-embedding.md) on some
infinite set of labels. Thus every further infinite restriction
there has rank at least $\kappa$ or admits no ordinal ranking.

The [test for $\mathcal R$](alpha-incidence-labels.md) holds at
$x$ if and only if $\mathcal R$ is not persistent at $\kappa$.

## Proof

*Absence of persistence suffices.* Take any array with allowed
injective labels. Some infinite subset of the used labels gives a
restriction of $\mathcal R$ admitting a ranking with root value
$\beta<\kappa$. Keep just the corresponding rows. Pulling back the
ranking gives their nerve rank at most $\beta$, hence their
[incidence rank](alpha-incidence-nerve.md) is at most $\beta$.
The test at $\beta$ holds by the definition of the critical ordinal,
including at the endpoint by the
[countable rank criterion](alpha-incidence-all-countable.md).
A successful selection on these rows suffices.

*Persistence forces failure below $\omega_1$.* Suppose $\kappa$
is the first failing rank and take an array witnessing failure.
Its nerve has rank at most $\kappa$. Persistence allows this
nerve to [embed into $\mathcal R$](alpha-incidence-embedding.md).
The resulting labels give a failing array for the family test.

*Persistence forces failure at $\omega_1$.* In this case some
infinite set of labels has every finite subset in $\mathcal R$.
Indeed, if there were no such set, take the members of $\mathcal R$
as points and put a member in row $n$ if it contains $n$. The nerve
is $\mathcal R$ by heredity. Any ultrafilter containing infinitely
many rows would give infinitely many labels every finite subset of
which is in $\mathcal R$. Thus the array has compact incidence, so
the nerve has [countable rank](alpha-incidence-compact-rank.md),
contrary to persistence at $\omega_1$.

Label any array by the infinite set just obtained. If the family
test held, take an arbitrary sequence of countably infinite sets
$S_n$ converging to $x$ and apply the test to
$T_n=\bigcup_{i\le n}S_i$. These are countably infinite and converge
to $x$. Capturing infinitely many $T_n$ cofinitely captures every
$S_i$ cofinitely. Intersecting the witness with $\bigcup_i S_i$
would give [$\alpha_1$](../properties/alpha-1.md) at $x$, a
contradiction. $\blacksquare$
