# Condensation over a marked set

Let B be a nondegenerate metric continuum and mark a countable
family of distinct points. Replace each marked point by a copy
of a fixed metric continuum C. The method is motivated by
J. Krzempek and E. Pol, [The non-existence of common models for
some classes of higher-dimensional hereditarily indecomposable
continua](https://arxiv.org/abs/1704.06782), Theorem 2.5 and the proof of Lemma 5.1.

## The projection

Embed C in a Hilbert cube. Construct a continuous function on the
positive half-line whose cluster set at zero is exactly this copy
of C. Run repeatedly through a dense sequence and join successive
points by paths in progressively smaller neighbourhoods of C.
Connectedness of C and local path connectedness of the cube allow
these paths. Reparametrize so that their accumulation is at zero.

Use one cube coordinate for each mark. Away from that mark prescribe
the value of the function at the distance to the mark. At distance
zero allow the whole copy of C. Each of these conditions is closed.
The resulting compact space Y maps onto B with precisely the stated
fibres. Connectedness follows from connectedness of B and the fibres.

If a subcontinuum meets a marked fibre and its complement, the
distances in its projection fill an interval starting at zero.
The cluster set therefore puts the whole fibre in that subcontinuum.
The same argument shows that no proper closed subset maps onto B.
When intersecting subcontinua of B and of C are nested, the same
holds in Y. Subcontinua with nondegenerate projection are full inverse
images, and those within one fibre are handled there.

## The dimension bound

Suppose B and C have covering dimension at most d. Project onto
the base and any finite family of cube coordinates. The image has
only finitely many exceptional fibres, each a closed copy of C.
Their complement is a countable union of compact sets that embed
in B. The countable closed sum theorem gives the bound d.

Every finite open cover of Y admits a refinement pulled back from
some finite projection. Otherwise, for every finite family one can
choose a tuple with the same projected value and a point outside
each member of the cover. Compactness gives such a tuple for all
coordinates at once. It is constant, contradicting the cover.
Pulling back a shrinking now proves the bound d for Y. When there
is a mark, its closed fibre supplies the lower bound from C.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
