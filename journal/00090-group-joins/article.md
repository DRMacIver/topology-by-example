A sequence can approach a point in one topology and miss it completely
in another. Suppose each topology lets you approach any prescribed point
of a closure by a sequence. If the point stays in the closure when you
require **both** sets of neighbourhood conditions at once, can you find a
sequence that works for both?

This is the Fréchet–Urysohn part of Arhangel’skii and Tkachenko’s
Open Problem 1.6.1 for Hausdorff group topologies, TBE-OP-1116.
Even if the two topologies are carried to one another by a group
automorphism, there need not be a sequence. There need not even be
a countable subset witnessing the closure.

## A sequence with two kinds of evidence

Consider a sequence of letters in an abelian group $L$ that eventually
becomes constant. There are two ways to examine it.

* Ask for the exact letters in finitely many positions.
* Take the eventual letter $\ell$, apply a homomorphism $h:L\to G$,
  and ask for $h(\ell)$ to lie in an open set of $G$.

The first kind of question alone gives a first-countable Hausdorff
topology. All the letters together determine the eventual value.
Yet after **any finite** inspection, that value is still completely
free. This is why the second kind of question makes such a difference.

Take $G$ from [the paper on Fréchet–Urysohn group squares](https://topologybyexample.com/journal/00017/).
It is Fréchet–Urysohn and its square fails countable tightness.
Adding any one test $h$ to the finite inspections preserves the
Fréchet–Urysohn property. The resulting space sits inside a product
of $G$ with a first-countable space.

## Making each pair see a square

To get many tests, label them by subsets of a set $I$. A letter has
a free coordinate in $G$ and finitely many additional contributions.
Each contribution has a finite list of elements of $I$ required to be
present and another list required to be absent. The test for $A$
adds the contributions whose requirements $A$ meets to the free coordinate.

In a finite list of distinct tests we can single out any one of them.
For each rival, choose a point where the two subsets differ and require
the answer given by the chosen test. A contribution with these
requirements changes just that one answer on the list.

Now keep two distinct tests. The **join** is the topology generated
by their two topologies. The pair of answers maps the group continuously
and openly onto $G\times G$. Even if we keep many more tests, each
neighbourhood contains a basic one restricting only finitely many
answers and sequence entries. Within this smaller neighbourhood we
can vary the chosen pair independently over the two allowed open sets.
So the map stays open, and the failure of countable tightness in
the square remains visible.

For each uncountable $\kappa$ this gives a group of size $\kappa$
carrying $2^\kappa$ isomorphic topologies. Every subfamily can be recovered from its join.
To tell whether a test was included, ask whether its answer depends
continuously on the sequence.

There is also a short reason why the family cannot be larger. Removing
any one topology changes the join, so that topology contributes an open
set missing from the join of all the others. No two members can use the
same set. We have used as many topologies as there are subsets of the
group.
