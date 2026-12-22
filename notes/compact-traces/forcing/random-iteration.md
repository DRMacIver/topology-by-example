# Escape in the finite-support random iteration

## Status

The [finite-change proof](../model-a/research.md) now establishes the
joint conclusion in Lean. This note records the alternative informal
argument using subiterations for extending the prediction result to
[Model A](../../../content/theorems/fs-iterated-random-model.md).
The Cohen proof is checked in Lean. The argument here additionally uses
complete embeddings of subiterations and preservation of unboundedness
over the smaller extension. Those steps have no Lean certificate here.

A [second approach by changes of coordinates](../model-a/research.md) avoids
subiterations. Its symmetry step is checked in Lean, and the rest is informal.

The aim is the [finite observation condition](../../../content/theorems/cohen-finite-tests.md).
It supplies stationary escape together with both category invariants
above ℵ₁ and hence without a Luzin set.

## Omitting a block

Work with the finite-support iteration of random forcing of length
$\kappa=\omega_2$. Use the preorder of codes for positive Borel sets
ordered by inclusion modulo null sets. At each step take all such
codes in the current extension. Write
$P_\delta$ for the initial iteration up to $\delta$, and $Q_\delta$ for
the iteration along a ground set $A\cap\delta$ of retained coordinates.
Use the trivial forcing at omitted coordinates. If $G$ is generic for
the full iteration, write $G_\delta$ and $H_\delta$ for the induced
filters on the two iterations.

Two facts about this presentation are useful.

1. The natural maps $Q_\delta\to P_\delta$ are complete embeddings.
   At a retained successor reinterpret the positive Borel codes of the
   smaller extension in the larger one. Order and incompatibility are
   absolute. Every maximal antichain belonging to the smaller extension
   is countable there with union of measure one. Its union still has
   measure one in the larger extension, so the antichain remains maximal
   in the larger random forcing. Only antichains belonging to the smaller
   extension are needed for the two-step iteration to preserve the
   complete embedding. At an omitted step only the larger iteration
   changes. At a limit, compatibility of two smaller conditions is decided
   at a common earlier stage containing their finite supports. For
   predensity of a smaller maximal antichain, take a larger condition
   $p$ and an earlier stage containing its support. The restrictions of
   the antichain are predense in the smaller initial segment, hence also
   in the larger one. Extend $p$ there compatibly with one restriction
   and append the remaining part of that antichain member.
2. Each name for a bit can be read on a countable ground set of
   coordinates, simultaneously for every retained set containing those
   coordinates. This uses the dependencies of the names in conditions
   as well as their finite domains. Inductively construct a dense set of
   conditions with countable supports such that each condition translates
   to every subiteration containing its support and maps back to an
   equivalent full condition. The finite-support iteration theorem gives
   the countable chain condition at every length.

   At a successor normalise the name for the random condition to a
   real coding a positive set, using the full space off the cone of
   the initial condition. Decide each bit of this code by a countable
   maximal antichain of earlier conditions that already have countable
   supports in this sense. Take the union of their supports, that of
   the initial condition, and the current coordinate. In each subiteration
   containing the union the translated antichains are still maximal.
   Compatibility is reflected by the embedding, so every condition
   there is compatible with a translated member, and distinct members
   are incompatible. Thus the antichains read the same code, whose
   positivity is absolute. At a limit every condition belongs to an
   earlier segment, so the induction applies there too. A countable
   maximal antichain from this dense set deciding the requested bit
   proves the assertion.

Fix a name for the rule. Its possible records form a ground set of
size ℵ₁. By the second fact and regularity of $\omega_2$ an initial
segment contains a reading of the whole rule. Beyond this segment reserve
successive disjoint blocks $B_\alpha$ of length $\omega$, one per
$\alpha<\omega_1$. The first bits of the random reals in a block form
a Cohen real over the extension before that block. Indeed, a condition
uses only finitely many stages, so any prescribed finite extension
beyond them can be imposed by half-space conditions. To meet a named
dense open set of strings, first decide the initial string through the
last used stage in the block, then decide a longer string in the dense
set using the forcing before the block, and append the specified bits.
Take $g_\alpha$ to be its column gaps. This real is unbounded over the
extension before the block.

## The preservation step

Fix $\alpha$, omit just $B_\alpha$ and let $\eta$ be its right endpoint.
For every $\delta\ge\eta$ in the iteration, in the larger extension
$V[G_\delta]$ we have
$$
  g_\alpha\not\le^* h\qquad
  \text{for every }h\in\omega^\omega\cap V[H_\delta].
$$

At $\eta$ this is the preceding Cohen argument. At a successor the
smaller extension adds a random real. Each of its functions is eventually
bounded by some function in the preceding smaller extension. For each
$n$ choose a bound making the probability of exceeding it less than
$2^{-n}$, then use summability. The induction hypothesis applies to
that bound and comparisons of these fixed functions are absolute.

At a limit take a smaller name forced to be a total function $h$, a
threshold $N$, and a larger condition $p$. In the ground model choose
for each $n$ a maximal antichain $A_n$ in the smaller iteration deciding
$h(n)$ and label each member by its answer. Choose $\gamma\ge\eta$ below
the limit containing the whole support of $p$. In $V[H_\gamma]$ let
$v(n)$ be the least label of a $q\in A_n$ with
$q\upharpoonright\gamma\in H_\gamma$. The restrictions are predense,
so $v$ is a total function there.

By induction extend $p$ in the larger initial segment to force
$g_\alpha(n)>v(n)$ for some fixed $n\ge N$, deciding $v(n)$ and a
witness $q$. The stronger condition forces the restriction of $q$
into the induced filter, so it is compatible with the image of that
restriction. Take a common extension and append the translated tail
of $q$. This forces $g_\alpha(n)>h(n)$. Density gives the limit step.

## Applying the preservation step

Take an arbitrary $X\subseteq\omega_1$ in the final model. For each
$i<\omega_1$ choose a countable support for its membership question
in one ground sequence of readings. Let $b(i)$ strictly bound the
indices of the reserved blocks it meets. If $b[\alpha]\subseteq\alpha$,
the model omitting $B_\alpha$ contains $X\cap\alpha$ and the rule.
Whenever there is an offer at each input, its least value at each
input defines a function in this smaller extension. Existence and
values of offers are absolute, since the records use only finite sets
of ordinals. The preservation step shows that $g_\alpha$ beats this
function infinitely often. This gives the desired conclusion for every
such $\alpha$ and completes the informal argument.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
