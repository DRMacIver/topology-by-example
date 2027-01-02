Start with a family of strictly increasing sequences of integers. For a test
sequence $f$, discard the members eventually bounded by $f$. Suppose
there are only countably many to discard. Can we now divide the integers
into consecutive finite intervals so that each remaining sequence exceeds
$f$ somewhere on every sufficiently late interval?

The intervals must work for the whole remaining family at once. The
starting interval may depend on the sequence. In
[Problem 4.1](https://arxiv.org/abs/2310.03864v2), Haberl, Szewczak and
Zdomskyy ask whether it is consistent to do this for every $f$, with
both requirements, on a family of more than $\aleph_1$ sequences.
We give an affirmative consistency answer.

### From missed intervals to hits

The construction uses the [row bounds hypothesis](https://topologybyexample.com/journal/00132/).
It gives a family of size $\aleph_2$ with a seemingly opposite property.
Given a partition into finite intervals, one can select infinitely many of
them that the ranges of almost all the sequences eventually miss. Here
“almost all” allows countably many exceptions. This is an
$\aleph_1$-generalized tower.

Missing a long interval forces the increasing enumeration to jump. Put
sufficiently long intervals at carefully chosen places and these jumps
produce common lower bounds. The lower bounds give the required hits.
They also provide enough control to prescribe the three
[row ideals](https://topologybyexample.com/journal/00122/) of an array
of convergent sequences when each of the first two ideals is analytic
or coanalytic. The criterion involves nesting and a closure condition
on the first ideal alone.

### What changes when we delete the finite sets?

Regard the ranges as binary sequences, with a one at each occupied
position. Add all sequences with only finitely many ones. For each label
in this enlarged set, make the successive finite prefixes converge to a
new point. Finally take the one-point compactification.

Collapse the points corresponding to the finite sets onto infinity. The
only nontrivial fibre is a convergent sequence together with its limit.
Here is what happens in the two compact spaces.

| | Before | After |
| --- | --- | --- |
| Strongest $\alpha$-property | $\alpha_2$ | $\alpha_3$ |
| Full transversal dichotomy | Fails | Fails |
| Partial transversal dichotomy | Holds | Holds |
| Pseudonormal after removing infinity | No | Yes |

One array witnesses both failures of the full dichotomy and works even
if only some of the finite labels are removed. Its $n$th row
consists of all the finite words ending in their $(n+1)$st one. After
the collapse we can still take one point per row from any thinning and
have the choices converge to infinity. The omitted intervals tell us
how to make the choices.

We can force the row bounds together with
$\operatorname{non}(\mathcal M)=\aleph_1<\operatorname{cov}(\mathcal M)$
for the meagre ideal $\mathcal M$. A second forcible hypothesis gives
the same values throughout Cichoń’s diagram. Under it, every family passing
the two interval tests has size at most $\aleph_1$. Either positive result
about $\alpha_2$ or pseudonormality in the table also forces the label
set to have size at most $\aleph_1$.
