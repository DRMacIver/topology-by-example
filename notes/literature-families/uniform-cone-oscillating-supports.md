# A hereditarily Lindelöf cone with a fixed point for every self-map

## Background

For TBE-OP-11342 Deklan Webster took the cone over Tsaban's example
under CH. The earlier consistency proof remains intact. Replace its
base by the [space of oscillating supports](../../content/spaces/oscillating-supports/index.md)
and use the existing proof that this base is hereditarily Lindelöf
and fails the D-space property in ZFC. For background, §6 of
[Tsaban's fourth version](https://arxiv.org/abs/2609.08039v4) outlines
a related construction as a research announcement. No claim depends
on the announcement.

## The base

A nonempty closed discrete subspace of an ultraparacompact space is
a retract by a locally constant map $g$. Given a nonempty closed
discrete $D$ in the base, choose one countable rank $\alpha$ above
the representatives of all its points. Let $v$ be a bit assignment
on $D$. For each earlier admitted label $d$, put $z=g(x_d)$ and
write $v(z)$ if the rank of $d$ equals that of the representative of
$z$. Otherwise write the ordinary baseline bit. The changes are
locally confined to a single rank. Each coordinate depends on at
most one bit of $v$ and the representative coordinates recover
$v$. Taking a countably infinite $D$ gives a Cantor retract.

Any finite pattern on admitted labels is possible. Change a baseline
at finitely many ranks by clopen tests on the codes. Thus a nonempty
open set can fix only finitely many admitted bits. A local π-base
must fix, among its members, each rank-zero bit, so its size is at
least the continuum. Grouping rows by their clopen truth set at rank
zero proves meagreness. Countable sets are nowhere dense because all
coordinates above a common countable bound vanish on their closure.

Finite tests of constancy on clopens at a given rank form a network
of size at most $\aleph_1$. Density and network weight are therefore
both $\aleph_1$. On a separable subspace only countably many ranks
are needed, hence the network can be countable.

## The cone

The positive cylinder over a hereditarily Lindelöf space is hereditarily
Lindelöf because the height interval is second countable. Add one point
to get the [cone](../../content/spaces/uniform-cone-oscillating-supports/index.md).
Regularity gives paracompactness. Total disconnectedness of the base
gives the fixed-point property, while the closed height-one copy
prevents the D-space property. Every separable subspace of the cone
does have the D-space property. Its open positive part projects to a
separable subspace of the base. Take the product of the resulting
countable network with a countable interval base, restrict to the
subspace, and add the apex if necessary.

## Further properties

At a countable rank bound there are countably many finite tests
of constancy. Use them to choose a countable subset approximating
a point in a given closure. Increase the rank bound above every
chosen representative and repeat. At the limit all chosen rows
vanish in the remaining ranks. This gives countable tightness.
No countable set of coordinates separates the space, by truncating
above those coordinates. Lindelöfness therefore rules out a Gδ
diagonal.

The rank-zero projection also gives a pointwise function space
retract. Elements of the retract are Boolean functions on Cantor
space. It is countable and fails both the compact-subspace test
and sequentiality. This rules out compact coherence and
pseudoradiality in the original space and in its cone.

The two compact tests, on compact subspaces and by maps from
compact Hausdorff spaces, each pass both ways between a uniform
cone and its base. At the apex a single convergent sequence
suffices to detect a missing strip. The Gδ diagonal property
also passes both ways. Height changes below a prescribed level
give noncommuting homeomorphisms and infinite order on every
uniform cone over a nonempty base.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
