# Which parts of the Sorgenfrey line are orderable?

[Question G11a](../sat-sampling/results/G-lpc-gdelta.md) suggested
two lemmas in the proof that the Sorgenfrey line is not linearly
orderable. The [original handback](../sat-sampling/batch-1/handbacks/V1.md)
used a direct argument. Both lemmas admit stronger forms.

A separable linearly ordered space with a Gδ diagonal is metrizable
by Lutzer's theorem and hence second countable. A countable base
bounds the number of jumps, since the lower endpoint of a jump is
the greatest element of some basic neighbourhood and the upper
endpoint is the least element of another. Allowing for the two
possible endpoints, only countably many points fail to be limits
on both sides. The two-sided points inherit second countability.

Every continuous map from a space with a countable network into the
Sorgenfrey line has countable range. For each attained value y take
a preimage x, then a network set containing x which maps into [y,∞).
The least value on this set recovers y.

Consequently a subspace of the Sorgenfrey line has a countable
network precisely when it is countable. A metrizable subspace is
second countable by hereditary Lindelöfness. An orderable subspace
is metrizable by Lutzer's theorem, since the ordinary real coordinate
is a continuous injection. Even local orderability or local
metrizability is enough, by a countable subcover. Conversely a
countable subspace is second countable by first countability, hence
metrizable by regularity. Herrlich's theorem supplies a compatible
order for this zero-dimensional space.

In particular a space with a countable network cannot contain an
uncountable subspace of the Sorgenfrey line.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
