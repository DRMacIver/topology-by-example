# Stone–Čech examples

For compact Hausdorff X and x ∈ X choose an isolating family of ≤ ψ(X) open
neighbourhoods of x and shrink each to an open neighbourhood whose closure
is contained in it. For any open U ∋ x the complement of U is compact and
covered by the complements of these closures. A finite subcover gives a finite
intersection of shrunken opens contained in U. These finite intersections form
a local base of cardinal at most ψ(X) as needed.

For X discrete and infinite of cardinal κ, βX has 2^(2^κ) points by Mathlib.
The clopen base indexed by subsets gives w ≤ 2^κ. The isolated principal
ultrafilters are dense so c = d = πw = κ. At a uniform ultrafilter u, choose a
principal point from each member of a local π-base. This gives κ points or
more, as each set of less than κ points is avoided by some basic neighbourhood
of u. Existence of u follows by compactness applied to the complements of
the clopens indexed by sets of size < κ.

The Cantor cube on 2^κ coordinates has density ≤ κ by HMP. Choose a map
from X with dense range and extend it continuously to βX. The compact image
contains a dense subset so is the whole cube. Tightness of the image is at
most that of the source by taking preimages of a set, lifting a closure point
using closedness of the map, shrinking upstairs, and pushing down. Spread
of the image is at most that of the source via a section over a discrete
subspace. The cube has spread ≥ 2^κ by its unit vectors, and tightness ≥ 2^κ
by the all-ones point in the closure of the finite-support functions. A subset
with this closure must account for every coordinate in the union of its
supports. Hence χ, ψ, s, t, hd, hL, nw, w are all 2^κ on βX. Compactness
gives L = e = ℵ₀.

For ℕ* the remainder embeds βℕ as a closed subspace, giving t ≥ 𝔠.
Its pairwise disjoint sets from almost-disjoint branches give c ≥ 𝔠. All
other values follow from standard inequalities except πχ, under investigation.

## TBE-OP-11193 and the Bell–Kunen model

See K. P. Hart and J. van Mill, ch. 7 on βω in Open Problems
in Topology, p. 116 right after question 63, references p. 120:
https://staff.fnwi.uva.nl/j.vanmill/papers/papers1990/opit.pdf#page=116
They cite M. G. Bell and K. Kunen, On the pi-character of ultrafilters,
C. R. Math. Rep. Acad. Sci. Canada 3 (1981), 351–356.
ZFC gives some point of π-character ≥ cf(𝔠), hence equality
πχ(ℕ*) = 𝔠 for regular continuum. They also report the consistency of
𝔠 = ℵ_{ω₁} with πχ(p,ℕ*) = ℵ₁ at every p. This excludes equality as a
ZFC theorem assuming consistency. The formalisation target is
  ConsistentWithZFC (piCharacter StoneCechRemainder < (𝔠 : Cardinal.{0})).
The full Bell–Kunen model instead gives 𝔠 = ℵ_{ω₁} ∧ πχ(ℕ*) = ℵ₁.
The latter would require formalizing a model with singular continuum and
cofinally many intermediate stages ensuring small local π-bases. The site gives the unconditional bounds and the equality for regular continuum.

For the ZFC lower bound use a countably infinite set of codes (n,f) where
f maps binary strings of length n to one another. Index rows by a real r,
columns by a real s, and let A(r,s) be the codes with f(r|n) = s|n.
Distinct columns in the same row intersect only finitely. Every finite
choice of one column from each of finitely many rows has infinite
intersection, since long enough initial strings separate those rows.
Identify codes with naturals and index both rows and all subsets of ℕ
by the initial ordinal of 𝔠. In row i choose a column avoiding almost
containment of each previously indexed infinite subset. Each such subset
rules out at most one column. By compactness choose a point of ℕ* belonging
to all chosen clopens. From each local π-base member refine to a nonempty
basic clopen. If there are fewer than cf(𝔠), their indices as subsets of
ℕ are bounded below 𝔠. The row at or above that bound contradicts the
local π-base property.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
