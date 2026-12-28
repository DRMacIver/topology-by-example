---
name: 'Matching dense sets while preserving solvability'
order: 46
status: lean
lean: TopologyByExample.JonesAdditive.extend
---
## Statement

Let $f$ solve a countable [system of laws](linear-laws.md) $A$.
Let $D,E$ be countable dense subsets of the plane contained in the
graph of $f$. There is a motion $H$ taking $D$ onto $E$ such that
$A$ together with invariance under $H$ is solvable.

## Proof

The new solution can differ from $f$. The construction uses $f$
to control the equations at the inputs already matched.

*The stages.* Begin with the identity, no matches and an allowance
$\tau=1/2$. Keep a motion $(h,b)$ a [step](analytic-increments.md)
of size $1/2-\tau$ from the identity, mapping a finite subset
$K$ of $D$ into $E$. Mark the first coordinates of points of $K$.
Keep the whole action on these verticals in every later step.

List, with repetitions if needed, the requests to match each
point of $D$, to reach each point of $E$, and to pass every
[bounded test](compact-tests.md). There are only countably many
finite schemata since $A$ is countable. Take one request per step.
Use a step of size $\tau/2$ and a new positive allowance
$\tau'\le\tau/2$. The added bounds then keep the motion within
$1/2-\tau'$ of the identity.

*Matching requests.* A point of $D$ over a marked input already
lies in $K$ by uniqueness of heights in a graph. For any other
point choose a nearby target in $E$ close enough to the current
image for [marked interpolation](marked-interpolation.md), and add
the source to $K$.

For a target in $E$ take its preimage under the current motion.
If its first coordinate is marked, the corresponding point of $K$
maps to a point of $E$ with the same first coordinate as the target.
The two images coincide. Otherwise choose a point of $D$ sufficiently
close to the preimage. Apply marked interpolation to that source
and the prescribed target, then add the source to $K$.

*Test requests.* At every marked input $x$ the equation
$f(h(x))=h'(x)f(x)+b(x)$ holds because the matched pair lies in
the graph of $f$. Apply the [linear correction](linear-correction.md)
for this test with $d=\tau/2$. Keep $K$ unchanged and choose
$\tau'\le\delta$ for the resulting tolerance $\delta$.

*The limit.* After a stage with allowance $\tau$ the successive
increments in the horizontal map and vertical shift have bounds
at most $\tau 2^{-j-1}$ for $j=0,1,\ldots$. Their sums have bound
$\tau$ by uniform convergence of the holomorphic series on the
strip and addition of the Lipschitz bounds. From the initial
stage this gives a [motion](analytic-increments.md) $H$, and from
every later stage it places $H$ within the current allowance.
The derivative of each remaining horizontal displacement is
bounded in modulus by that allowance. Hence the whole plane
action converges pointwise. All marked matches persist, giving
$H[D]=E$.

The tolerances ensure that $H$ passes every test. If adding its
invariance law made the system unsolvable, a
[finite obstruction](linear-laws.md) would exist. Its finitely
many inputs and coefficients have a common integer bound,
contradicting the corresponding test. $\blacksquare$
