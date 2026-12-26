# Binary chevron trees and TBE-OP-10742

[Nyikos, *Various topologies on trees*](https://arxiv.org/abs/math/0412554)
describes the full tree and the chevron topology in Definition 1.5 and §2,
Example 3. See also the compactness discussion in §3 and the related wedge
topologies in Theorem 3.7. For the full trees used here the chevron
topology coincides with his hybrid wedge topology, so its compactness and
sequential compactness are his. We compare two ways to specify a neighbourhood
on the [full binary tree](../../content/families/binary-chevron/index.md).
In both cases omit the strict extensions of the node. In the first case a
test at a coordinate prescribes the whole prefix through that coordinate.
In the second case it prescribes only the bit there. The second choice is
a modification for the catalogue problem.

Take a sequence of nodes. There are only countably many first differences
of pairs of terms. Thin the sequence so that the bit or blank at every
such coordinate stabilises. The eventual prefixes give a candidate limit.
If the terms eventually strictly extended this candidate, the next bit
would also stabilise, a contradiction. Passing to terms which do not
strictly extend it gives convergence. The argument works even for the
finer prefix topology. An ultrafilter version proves compactness.

For the single-bit variant the top level has the product topology. When
the set of coordinates has size at least the continuum, the clopen
indicators of the ultrafilter space of the integers embed it in that
level. In either variant a connected set has constant observations by
induction on the coordinates. Together these give the three requested
properties. The ambient space in the solution has distinct limits of a
single sequence of full nodes. One of these limits is a proper prefix,
so the compact top level is not closed.

Six members compare the effects of countable and uncountable height,
the choice of tests, and the size of the top level. The mathematical
exposition was checked separately against the proofs and the source.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
