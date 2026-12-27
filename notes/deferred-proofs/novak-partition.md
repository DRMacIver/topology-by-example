# Completing the Novák pair

The [earlier audit](../unified-execution/batch-1/b1-source-audit.md)
distinguishes the prescribed intersection of the two countably compact
spaces from the partition of the entire remainder in the description
of [π-Base S000109](https://topology.pi-base.org/spaces/S000109).
The latter specification is paraphrased here from the
[π-Base snapshot and attribution](../../data/sources/pi-base/NOTICE.md)
under CC BY 4.0. The arguments below are about compatible choices.
They give no identification between arbitrary choices.

## Two enumerations of the remainder

Let τ be the extension of the adjacent swap and start from any legal
selection of free ultrafilters. Its range R misses τR. Put R on the
first side, τR on the other, and divide the remaining two-point orbits
by putting the ultrafilter containing the even integers on the first
side. Call the first side P. Its image τP is exactly the other side.

To make P itself the range of a legal selection, use Deklan Webster's
matching lemma. There is an injection from the enumerated countably
infinite subsets into P, respecting eligibility, by the original
selection. In the reverse direction assign to p the set consisting of
the principal ultrafilters and τp. This is injective and p is eligible
for the assigned set. Relational Schröder–Bernstein gives a bijective
matching. To select from the other side for a set S, use the image
under τ of the first choice for τS. This gives distinct choices on
both sides of the same enumeration, meeting every requirement of the
partition description without a regularity assumption on 2^𝔠.

## The two subspaces

Adjoin the principal ultrafilters to each part. The resulting dense
subspaces are homeomorphic under τ. Each infinite subset of βℕ
contains a countably infinite one, hence has accumulation points on
both sides by eligibility. Thus both spaces are countably compact and
all their compact subsets are finite. Their intersection consists of
the principal points. In the product, this diagonal is an infinite
closed set of isolated points, ruling out pseudocompactness. The
homeomorphism gives the same obstruction in either square.

In particular the original pair admits a simultaneous enlargement
with these properties. The first range can grow and its indexing can
change. No assertion about coverage for the original fixed selection
is needed.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
