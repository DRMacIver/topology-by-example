# Motion of the evaluations

Use the [finite-range space](bing-functions.md) for an arbitrary set
$A$ of labels. Write $D$ for its principal evaluations. The following
argument sharpens the cardinal bound for second countable parameter
spaces and leads to a classification of maps up to homotopy.

## The upper bound

Let $H$ be continuous on $P\times X$ and equal to the identity at a
parameter $p_0$, with $P$ connected and second countable. At every
moved evaluation $e_a$ the closed set of times at which $e_a$ is fixed
is nonempty and proper. Choose a boundary point $p_a$. The evaluation
is fixed at $p_a$, and the parameter values taking it outside $D$
accumulate there, since no other evaluation is near it.

Restrict to the binary vectors, with product cylinders, independently
of their subspace topology. For each time $t$ in a countable dense set
choose a maximal disjoint family of cylinders on which $H_t$ has
uniform image diameter at most $1/8$. Each family is countable by
Bing's compatibility lemma. Collect the coordinates used in all
these cylinders in a countable set $C$.

For each moved evaluation use continuity at $(p_a,e_a)$. Take an
open neighbourhood $V$ of $p_a$ and a cylinder $W$ about $e_a$
on whose product the output in coordinate $\{a\}$ exceeds $3/4$.
Suppose another moved evaluation $e_b$ agrees with $e_a$ on the
coordinates of $W$ belonging to $C$, and $p_b\in V$. Choose a dense
time $t\in V$ taking $e_b$ outside $D$ and with output less than
$1/4$ in coordinate $\{a\}$. This is possible since $b\ne a$.

At $e_b$ take an input cylinder $U$ on which outputs at $t$ have
uniform distance less than $1/16$ from $H_t(e_b)$. Intersect with the
restrictions of $W$ on $C$. This still contains $e_b$, so a cylinder
in the chosen family meets that intersection. The chosen cylinder
uses only coordinates of $C$ and therefore also meets $W$. Two outputs
from this cylinder differ by more than $1/8$ in coordinate $\{a\}$,
a contradiction. Thus the pairs $(p_a,e_a|_C)$ are isolated from one
another, giving countability in a second countable space.

## The converse

An evaluation is not a $G_\delta$ point when $A$ is infinite. A countable
family of tubes leaves some coordinate unconstrained. Every other point
is a $G_\delta$ in the open metrizable complement. Thus homeomorphisms
preserve $D$. Consider two homeomorphisms agreeing off a countable
subset of $D$ on $D$. Their common exceptional images form a countable
closed discrete subset. Expand these images into a discrete family of
open sets, each containing just the specified evaluation from $D$.
For instance use countable paracompactness to get a locally finite
expansion and normality to separate countably many points. More
explicitly, index them by distinct natural numbers and use the open
conditions that the singleton coordinate of the label exceed $3/4$
and the finitely many earlier singleton coordinates be less than $1/4$.
Require in addition that the coordinate of the whole countable set
exceed $3/4$. At all other evaluations this last test excludes the
family locally. On the uniform part distinct members are at distance
at least $1/2$.

Using continuous cutoffs, deform the identity into a map constant
with value the indicated evaluation near each exceptional image,
fixing all evaluations. On each patch use linear interpolation toward
its centre. The final map is continuous into the uniform topology at
all nonprincipal inputs. Postcompose the two given homeomorphisms
with it. Straight interpolation between the resulting maps is now
continuous. At nonprincipal inputs and exceptional evaluations both
maps are continuous into the uniform topology. At each remaining
evaluation the maps agree there with principal value, and coordinatewise
continuity suffices. This proves sufficiency. Necessity follows from
the upper bound by composing with the inverse homeomorphism.

## All continuous maps

There is a stronger statement. Write $X_A$ and $X_B$ for spaces with
label sets $A$ and $B$. For any two continuous maps $f,g:X_A\to X_B$ put
$$
E(f,g)=\{ b\in B : \exists a\in A,\ f(e_a)=e_b\ne g(e_a)\}.
$$
Then $f$ and $g$ are homotopic exactly when $E(f,g)$ and $E(g,f)$ are
countable. The upper bound argument works without change if we index
by distinct departing **output** labels $b$, choosing one witnessing
input $a$ for each. The cylinders concern the inputs and the separating
singletons concern the outputs.

For sufficiency flatten both maps near the exceptional outputs using
one countable family of patches in the target as above. In fact for
pairwise disjoint open sets covering the designated closed set, it
suffices to take a single cutoff supported in the union and equal to
one near that closed set. Normality supplies the cutoff. The two maps
now have the following property. Whenever they differ on an evaluation,
each is continuous there into the uniform topology. This follows by
local constancy for principal values and by the topology for other
values. They retain their original values at evaluations with principal
images. A patch can also change a nonprincipal image. In that case
continuity into the uniform topology still holds, since on each patch
the formula is linear interpolation with a continuous coefficient.

To regularise a map $f$ on the rest of the domain, precompose with the
coordinatewise rounding map $r$ which clips $2t-1/2$ to $[0,1]$. It fixes
all evaluations and is homotopic to the identity by straight interpolation.
Work temporarily with the uniform metric on the whole domain. The closed
set
$$
F=\{x:f(r(x))\in D_B\}
$$
is the disjoint topological sum of its closed fibres $F_b$ over $e_b$.
Expand these to disjoint open sets $V_b$ in the uniform metric, each
within $1/8$ of $F_b$. Use one cutoff as before, equal to one near $F$
and supported in the union. On each patch deform $f r$ toward $e_b$ by
the cutoff, retaining $f r$ elsewhere. In the uniform source topology,
at a point of $F$ the homotopy is continuous in each coordinate and
fixes the image. Off $F$ it is continuous in norm. The end map is
locally constant near $F$, hence continuous into the uniform topology
on the entire uniformly topologised domain.

The same patch construction works on every collectionwise normal
source with no change of topology, expanding the closed discrete family
of fibres over the evaluations. The end map is continuous into the norm
topology and therefore contracts by interpolation with a constant. Thus
every map from a collectionwise normal space to any of these spaces
is nullhomotopic.

Here is why the construction is continuous for the actual topology at
each $e_a$. As $x$ approaches $e_a$, **every** $y$ within uniform distance
$1/8$ of $x$ has $r(y)$ approaching $e_a$, uniformly in the choice of
$y$. Indeed on any prescribed finite set of coordinates one eventually
has exact equality to $e_a$. Thus the possible patch targets $e_b$ near
$e_a$, which by construction equal $f(r(y))$ for such $y$, tend to
$f(e_a)$ in each coordinate. They tend in norm whenever $f$ is continuous
into the uniform topology at $e_a$. This proves continuity there throughout
the deformation and preserves norm continuity at all evaluations where it
was already available. The values on evaluations do not change during
regularisation. Straight interpolation between the two regularised maps
now works everywhere.

For nonempty $B$, every map is therefore homotopic to reindexing by
a function $\phi:A\to B$, sending $x$ to $S\mapsto x(\phi^{-1}S)$.
Choose $\phi(a)$ to record the value on $e_a$ whenever principal, and
use one default label otherwise. Two functions represent the same
class exactly when the images of their set of disagreements under both
functions are countable. Composition agrees with function composition.
In particular the homotopy types are classified by the cardinal of the
label set, identifying all countable sets. The space with no labels is
contractible by the same argument. For an uncountable label set, the
self-equivalences come from permutations up to homotopy. A pair of
homotopy inverses gives an inverse pair of partial bijections after
discarding countably many labels. Set aside a further countably infinite
subset of matched pairs to complete the bijection.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
