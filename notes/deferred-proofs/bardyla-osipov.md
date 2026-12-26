# The regular countably compact example with constant real functions

The specific S12 example is the countable case of the uniform theorem of
[Bardyla and Osipov](https://arxiv.org/abs/1912.10423v2), Theorem 3. The
proof of TBE-OP-3709 by Lucas Wiman and Claude already gives a space for
any one target, using a double Jones space, a finite-list construction and
a Wallman extension. The following argument keeps that geometry, allows
an arbitrary infinite cardinal κ throughout and works simultaneously for
all T₁ targets of pseudocharacter at most κ. The κ-boundedness of a space
means compactness of the closure of every subset of size at most κ.

## An eventual constancy argument

Let λ = κ⁺⁺ and ξ = λ⁺. A continuous map from [0,λ) into such a target
must be constant on a tail. If it were not, choose pairs of ordinals
xᵢ < yᵢ below λ for i < κ⁺ with distinct images, choosing each pair
strictly above all earlier pairs. This is possible by regularity of λ.
Both sequences converge to the same supremum below λ. The image of this
point is cut out by at most κ open sets. By regularity of κ⁺ all of these
conditions hold together on the two sequences from some point on, a
contradiction. This argument also works for any regular λ > κ⁺.

Delete the corner from (λ+1) × (ξ+1). The top edge maps to a common value
on a tail. For every column in the tail and every one of the at most κ
open sets cutting out this value, continuity gives a threshold below ξ
above which the column maps into that open set. Bound the at most λ
thresholds simultaneously. Every sufficiently high horizontal line is
therefore constant on a tail, including the right endpoint by closedness
of the fibre. Both edges thus have the same eventual value.

## Joining all the points

The deleted plank is κ-bounded. A small set is contained in the union of
two compact rectangles avoiding the missing corner, by bounding both
collections of nonterminal coordinates. Use one copy per integer, glue
the top edges of levels 2n and 2n+1 and the right edges of levels 2n−1
and 2n, and adjoin ends at both infinities. The two ends and the closures
of the lifts of a small set in each level form a compact set before
identification. Each lift is small because the fibres are finite. The
levels' eventual values all agree, hence both ends a,b have this value.

Let X denote this regular T₁ double Jones space. Take finite lists of points
of X other than a and b. Give them the final topology for the maps φ_w
sending a to w, b to the empty list and x elsewhere to x prepended to w.
Every continuous map to one of the targets is constant because it agrees
on w and the empty list for every w. There are infinitely many lists
since there is a point other than the ends.

For any set C of at most κ lists the set of all suffixes T has size at
most κ. The empty list, the suffixes and the lists x::u with u in T
and x adherent to the set of heads over u in T form a closed hull.
Indeed each inverse image under φ_w is a closed set of heads with at most
the two ends added. Thus each closed subset of the closure of C pulls
back to a compact set, by κ-boundedness of X. The existing recursive
separation proof for lists uses precisely this compactness. Starting at
the empty list, choose on every copy an open neighbourhood of that
compact inverse image whose closure lies inside the prescribed opening.
At the two ends keep the previously chosen membership in the open and
closed sets. Adding or excluding an endpoint in this step uses only T₁.
This yields total κ-normality of the list space H.

## Closing small sets

Take maximal centred families of closed subsets of H containing the
closure of some set of size at most κ. An open U of H determines all
families having a member contained in U. These form a basis. The principal
families embed H densely. Total κ-normality gives regularity by first
intersecting a witnessing member with the closure of a small set.

For a fixed small C the families containing its closure form a closed
compact set. In fact if a cover by basic opens has no finite subcover,
the closed complements in H together with the closure of C have the
finite intersection property. Extend them to a maximal centred family.
It belongs to this compact candidate and avoids the cover. For at most
κ families, take the union of their witnessing sets C. This is still
small and the compact set just constructed contains all these families.
This proves κ-boundedness. Constancy passes to the extension by density
and closedness of point fibres.

In fact the canonical map is a topological embedding. The inverse
image of the basic open determined by U is exactly U. The closure of the
image of any A consists of the families containing the closure of A. This
condition defines a closed set, and each basic neighbourhood of such a
family meets A, since a witnessing closed set meets the closure of A in
the corresponding open. Thus if the Wallman space is regular, a closed
subset F of the closure of C, with C small, has compact image closure.
This lies inside the basic open for any open U containing F. Shrink there
by regularity and compactness, and pull back. This proves the converse
to the regularity assertion. The same shrinking argument gives total
κ-normality in every regular κ-bounded space.

## Recognising the targets

The converse (Theorems 4 and 5 of the paper) follows directly from the
specialisation relation. If y and z are distinct and every open containing
y contains z, use the map taking z on a nonempty proper open set and y on
its complement. The inverse image of each open is empty, the whole space,
or the chosen open. In the other direction use the construction with the
maximum of the prescribed cardinal and the pseudocharacter of the target.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
