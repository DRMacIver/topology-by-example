# Compact traces and the selection problem

The labelled ladders settle the negative direction under diamond. The aim here
is to understand how far compact coherence and finite selections constrain
countable traces, and which constructions can work without diamond.

## Analytic traces

Proposed proof, to be checked in Lean. Write J for the sets of indices of
a sequence whose values lie in a compactum. The existing single selection
and finite block results for J give positive diagonals of decreasing positive
sets. First choose a positive pseudointersection. Partition it into finite
intervals so each interval lies in all the required sets for points two
intervals earlier. Keep a positive parity and thin to one point per interval.
Successively deciding each colour class and taking a diagonal gives the
hereditary Ramsey property. Restrict to any positive set. The theorem on
tall analytic Ramsey ideals then gives an infinite subset meeting each
trace finitely.

Parametrise an analytic J continuously by Baire space. Call a family small
if countably many members of J cover it by inclusion. In any non-small
family the indices at which the subfamily containing the index is still
non-small form a positive set, by countability. Choose infinitely many of
these indices meeting each trace finitely. Split into these successor
families, also fixing one more coordinate of the parameter at each step.
Every branch is realised by continuity. Compact coherence makes the
complements of the unions of point closures of tails open. Each compact
set can therefore follow just finitely many successors at each node.
At depth n use open sets cutting off the successors at a common finite
bound throughout the first n levels of the bounded tree. A branch escaping
the finitely many bounds selected at each stage contradicts k-Menger.

## Further directions

Test countable one-point fans, the P-ideal dichotomy applied to compact-finite
sets, and the case where the bounding number is less than the dominating
number. Distinguish model hypotheses from consistency results.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
