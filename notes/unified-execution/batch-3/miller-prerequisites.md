# Miller: original construction prerequisites

The original paper, E. W. Miller, *Concerning biconnected sets*,
Fundamenta Mathematicae 29 (1937), was read in full, including its ending. Actual pagination is **123–133**, not the
publisher landing page's 123–135. The introduction explicitly invokes CH and
choice; Theorem 8 (p. 128) states the CH hypothesis. This resolves the source
access gap and the hypothesis ambiguity; it does not yet formalize the proof.

Original notation uses a dot for intersection and a minus for difference. OCR
confuses them often: an M-boundary (p. 124) is **M ∩ C**, where the plane
continuum C separates M. In the paper, “connected” excludes singletons; all
modern translations must explicitly use nondegenerate connected subsets.

Requirements of the actual construction:

1. A planar indecomposable continuum K with a square intersection W=P×I,
   where P is a nowhere dense perfect subset of a side. The original cites
   Janiszewski, *Sur les continus irréductibles entre deux points*, Journal de
   l’École Polytechnique, II Série 16 (1912), example 6 p. 114. This K is not
   supplied by a pseudo-arc, since the vertical fibers are arcs.
2. Composants are pairwise disjoint, dense, and Fσ; there are continuum many.
   Every nondegenerate proper subcontinuum lies in one composant. Separating
   plane continua meet every composant. References used by Miller include
   Janiszewski–Kuratowski (Fund. Math. I, 210–222), Mazurkiewicz (Fund. Math.
   X, 305–310, and I, 35–39). These facts all require proof in our library.
3. Plane separation characterizations of connectedness via intersections with
   separating continua, and the cardinal bound c on the family of such continua.
4. The geometric lemma on pp. 127–128: for countable T dense in W and a
   countable H disjoint from T, construct a Jordan curve J inside the square,
   avoiding H, meeting c vertical fibers, meeting each fiber in at most two
   points, and with T∩J dense in W∩J. It uses nested chains of Jordan curves
   to construct two arcs. A local version applies to a W-region. This is a
   substantial independent geometric construction, not a cardinal-choice lemma.
5. Enumerate the composants, all separating plane continua Bα, and all subsets
   Δα of a fixed countable dense Δ⊆W that are dense in some W-region, each
   with length c. At stage α choose no point if Bα meets Δ; otherwise choose
   pα∈Bα∩K outside previous Jβ and outside previously occupied composants.
   Construct Jα separating K, avoiding all chosen points and Δ\Δα, with the
   fiber and relative density conditions above. Future points must avoid Jα.
6. The final M=Δ∪{pα} meets every separator and is connected. Each composant
   meets M countably, hence contains no nondegenerate connected subset of M.
   Theorem 7 gives wide connectedness: any nondegenerate connected subset whose
   closure is proper would lie in a single composant.
7. The Jα family ensures that the family of M-boundaries has no two-coloring
   meeting each boundary in both colors (property B). Any transversal of all
   boundaries has a dense part in Δ and so exhausts one M∩Jα. Theorem 6 then
   gives biconnectedness and absence of dispersion points.

Exact uses of CH (pp. 131–133): every proper stage has countably many earlier
points, earlier curves, and occupied composants. This permits the geometric
lemma to avoid the earlier points. For choosing pβ, either continuum many
composants meet the separator outside the inner square, or reduce inside the
square to local nondegenerate subcontinua. In the vertical-segment case,
countably many earlier curves exclude only countably many points. In the
cross-fiber case, projections of each earlier curve intersection are nowhere
dense in a perfect segment of P; intersections of occupied Fσ composants
project to meager sets. Baire category leaves a suitable new fiber. Both the
projection nowhere-density argument and local subcontinuum existence (a cited
Janiszewski theorem) are genuine proof obligations.

The stage curve is defined using countable avoidance after the new point is
chosen; a mere Bernstein selection of one point from each composant does not
supply the required boundary obstruction.

This audit is for the A3 construction. It records checked source claims and
proof requirements, not completed formal theorems. No local reference filename
is needed for the bibliography. The DOI is 10.4064/fm-29-1-123-135; its final
numbers follow the publisher metadata even though the inspected article ends
on page 133.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
