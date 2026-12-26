# Extending Tychonoff spaces

Consider Question 3.9 of Bardyla, Nyikos and Zdomskyy. Suppose
𝔟 = 𝔰 = 𝔠. Every first-countable Tychonoff space of weight less
than 𝔠 embeds densely in a first-countable countably compact Tychonoff
space. This argument uses the recursion from the regular extension
theorem, with a different invariant.

## The invariant

Work as before in the ambient space of proper countably generated
filters with bases of open sets of X. A stage is a set Y of these
filters, containing the neighbourhood filters of X, together with a
family D of fewer than 𝔠 functions from X to [0,1]. Require

- Every f in D has a limit along every p in Y.
- For every U in p there is f in D whose support is contained in U
  and such that the level set {f = 1} belongs to p.

At an increasing union the two conditions persist, since any one
filter and function occur together at some stage. The second condition
bounds the weight of Y by the size of D. Each f has a continuous
extension to Y by taking limits. Indeed, for a neighbourhood of the
value at p take a smaller closed neighbourhood C and the corresponding
open patch of filters containing the inverse image of C. The extensions
separate points from closed sets. To separate p from the complement of
a basic patch U take the function refining U. Its limit at p is one and
its limit at a filter omitting U must be zero. Thus Y is Tychonoff.

Initially, fix a base of X of size less than 𝔠 and choose one continuous
function per pair of basic sets whenever possible, equal to one on
the first and vanishing outside the second. This suffices by complete
regularity. Inside a given neighbourhood of x choose a basic neighbourhood
V of x and a continuous unit-interval-valued function f with f(x) = 0
and f equal to one outside V. Then min(1,2(1−f)) equals one on a
neighbourhood of x and vanishes outside V.

## Adding a limit

Suppose the sequence u in Y lacks a cluster point. For every f in D
and each member V of a fixed countable base of the interval consider the
set of n for which the filter u(n) contains the inverse image of V.
By 𝔰 = 𝔠 pass to a subsequence v on which each test is eventually
constant. For each n take a decreasing open base B(n,i) of v(n) and
functions f(n,i) in D with support inside B(n,i) and value one on
B(n,i+1). Obtain these by successive refinements using the invariant.
By 𝔟 = 𝔠 shift the starting index of each row by a common choice of
offsets, so each eventually positive test has B(n,0) contained in the
corresponding inverse image for all sufficiently large n.

Let p have open base W(i) formed by the union of B(n,i) for n ≥ i.
Then v converges to p. Every f in D has a limit at p. Indeed choose
a subsequential limit of the values at v(n). Each basic neighbourhood
of that limit gives a test positive infinitely often, hence eventually,
so contains the image of an entire W(i).

The first sets B(n,0) are locally finite along each old filter q.
Choose U in q which is eventually omitted by v(n), using the absence
of a cluster point. Take f refining U as in the invariant. Its limit
at v(n) is eventually zero. For a basic neighbourhood of zero excluding
one, the test is therefore eventually positive. All late B(n,0)
miss the set {f = 1} in q.

Adjoin to D the countably many pointwise suprema h(i) of f(n,i)
over n ≥ i. Each has support inside W(i) and value one on W(i+1),
so these give limits and refinements at p. At any old q each h(i)
agrees on a member of q with a finite maximum of old functions by
local finiteness, hence has a limit. This restores the invariant.
Iterate with the same enumeration of countable sequences and stage
size bounds as for the regular theorem. The final union is dense
over X, first-countable and countably compact, as required.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
