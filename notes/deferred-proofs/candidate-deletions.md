# Two ways to retain a Polish biconnected candidate

The two assertions in the [weighted removal argument](../connectedness-separation-study/working-notes/two-core-weighted-removal.md)
use the same [connected deletion lemma](positive-deletions.md).
A candidate here is a nontrivial connected Gδ without a dispersion
point in a Polish biconnected space. Biconnectedness passes to
connected subspaces. We use the equivalent condition that removing
a finite set never leaves a totally disconnected space.

Fix a positive target A. If X \ D is a candidate for every small D ⊆ A,
then X \ B is a candidate for some countable positive B ⊆ A. If A is
countable and X \ D contains a candidate for every small D ⊆ A, possibly
depending on D, then X \ B contains a candidate for some positive B ⊆ A.
Nothing here says that a candidate exists.

## Keeping the entire complement

Reserve a positive part of the target and apply connected deletion
inside a disjoint positive part. The set Y which remains is an
infinite connected Gδ. If it is already a candidate we are done.
Otherwise it has a unique dispersion point p.

Puncture the original space at p and repeat connected deletion
within the first deletion. The hypothesis holds because removing
a further finite set from a candidate preserves candidacy.
The new complement before puncturing is connected. It is the
union of Y and the punctured complement, which meet in at least
the infinite set Y minus p. A dispersion point of this union
would belong to Y and be its dispersion point, hence equal p.
But the punctured complement is nontrivial and connected.

## Keeping some candidate

Suppose each small deletion D from a countable target leaves a
candidate somewhere. Its nontrivial component C(D) is itself a
candidate. It contains every surviving candidate since any two
nontrivial connected subsets meet. It is relatively closed.

If D is contained in E modulo a finite set, remove the finitely
many extra points of D from C(E). This leaves a candidate inside
C(D), still dense in C(E). Thus the closures are ordered by
reverse inclusion. By second countability a countable subfamily
of closures has the same intersection. Take a small upper bound
J for the corresponding deletions modulo finite sets. Then C(J)
has the least closure, which C(J ∪ D) shares for every small D.
Relative closedness now gives C(J ∪ D) = C(J) ∖ D.

If the target outside C(J) is positive, delete that part. If it
is small, the target within C(J) is positive and we can apply
the first argument there. Both proofs work within any prescribed
positive target. The hypotheses need only hold for subsets of
that target.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
