# B1 source correspondence

The passages checked were Steen–Seebach, second edition, Example 110,
pp. 129–132; Gillman–Jerison, Example 9.15, pp. 135–136; Vaughan,
“The Scarborough–Stone problem”, Example 2.2, p. 250, in *Open Problems in
Topology II*; and the imported π-Base record S000109. This audit describes
correspondence, not an identification of every construction bearing the same
name.

## Compact factors

The compact-factor countable-compactness transfer holds for arbitrary
topological spaces, without a separation or nonemptiness assumption. The
proof uses proper projections and the more general preservation of countable
compactness by inverse images of proper maps. Neither product assertion
requires an additional set-theoretic axiom.

## Novák's square and the pair

Gillman–Jerison 9.15 uses a fixed-point-free involution of the compactification
of a countable discrete space. Its countably compact subspace has the form
$G=D\cup P$, where $D$ consists of principal ultrafilters and
$P\cap f(P)=\varnothing$. The existing canonical construction has these
features. Its closed graph of the involution inside $G^2$ consists of
infinitely many isolated points, proving that the square is not
pseudocompact. This completes the stronger assertion in the checked source;
failure of countable compactness alone would not suffice.

Vaughan's stated Example 2.2 requires countably compact Tychonoff subspaces
$X_0,X_1\subseteq\beta\mathbb N$ whose intersection is the natural numbers
and whose product is not countably compact. Set $X_0=G$ and $X_1=f(G)$.
The second factor is homeomorphic to the existing space, the intersection is
exactly $D$, and the product is homeomorphic to $G^2$. The declarations prove
the stronger failure of pseudocompactness as well as the required failure of
countable compactness. The second factor is an auxiliary subspace in this
pair theorem, not a new named example requiring a duplicate property page.

The statement does not require $X_0\cup X_1=\beta\mathbb N$, and this equality
has not been proved for the selected image pair. The subsequent discussion
of ultrafilter limits only needs that a free ultrafilter's limit cannot lie
in both factors. No covering claim is used here.

The imported π-Base record S000109 describes a partition of the entire
remainder into two sets of selected accumulation points. This is a different
construction specification. No homeomorphism from that particular partition
construction to $G$ has been proved. The canonical `novak-space` record
currently has only the book cross-id 112, so no existing π-Base alias needs
removal and none should be added with this parcel. The new pair result
receives its own Vaughan reference; the existing space should also cite
Gillman–Jerison 9.15.

## Example 110: the general evaluation construction

The primary construction is the closure of the evaluation image
$X\to[0,1]^{C(X,[0,1])}$, with coordinates indexed by all continuous
unit-interval-valued functions. `StoneCechConstruction.EvaluationClosure`
is exactly that subspace. For completely regular Hausdorff $X$,
`evaluation_compactification` proves compactness, Hausdorffness and the dense
embedding of $X$, matching the definition and item 1.

`evaluationClosureHomeomorph` identifies this closure with the existing
general Stone–Čech construction by extending each evaluation coordinate.
`evaluationClosureHomeomorph_unit` proves that the comparison preserves the
specified map from $X$. Thus this is a comparison of compactifications,
not only an unspecified homeomorphism of their underlying spaces.
`existsUnique_extension` proves the compact Hausdorff extension property
in item 2. `existsUnique_homeomorph` proves the uniqueness argument in
item 3. The latter isolates the only extension needed for the inverse map;
the full universal property supplies it.

Items 4–6 give a secondary presentation by maximal proper filters of
zero-sets and closed sets determined by membership. This parcel does **not**
define that carrier or prove its comparison with the evaluation closure.
In particular, an arbitrary ordinary ultrafilter's trace on the zero-sets
must not be silently treated as a maximal zero-set filter. The source's
general primary construction and universal characterization are now
accounted for, but the separate zero-set presentation remains unformalized.
The construction audit must preserve that distinction instead of claiming
that every presentation in Example 110 has been formalized.

## Existing remainder interfaces

The two existing public interfaces describe nonprincipal ultrafilters and
ultrafilters containing the cofinite filter. The new
`not_mem_range_pure_iff_le_cofinite` proves their predicates equivalent.
`cofiniteHomeomorph` is the identity on underlying ultrafilters and
`preimage_cofiniteHomeomorph_basic` preserves their basic clopen sets.
Both public interfaces and their clients remain valid; no third remainder
carrier or duplicate support-selection construction is introduced.

This audit was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
