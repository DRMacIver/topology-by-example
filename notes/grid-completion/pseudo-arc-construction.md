# Pseudo-arc: construction and source correspondence

Status: actual construction, continuum properties and complete property profile
formalised on 1 December 2026. Direct small-fiber interval maps and arbitrary prescribed-endpoint
transport are formalised and the completed parcel passed focused builds, lint,
scratch assertions and independent review. It is integrated into the canonical
tree for the third batch. The carrier is a specific plane subspace, not a
structure assuming the desired continuum properties.

## Exact source correspondence

The second-edition book's Example 130, printed pp. 147–148, uses overlapping
open chains, closure refinement, relative crookedness and shrinking mesh,
retaining two distinct endpoints. Bing's primary paper, *Concerning hereditarily
indecomposable continua* (1951), pp. 43–45, Example 1 and Theorem 1, was checked
at the publisher's PDF:
<https://msp.org/pjm/1951/1-1/pjm-v1-n1-p04-s.pdf>.
The theorem identifies compact nondegenerate chainable hereditarily
indecomposable metric continua up to homeomorphism; the following paragraph
identifies the classical examples as pseudo-arcs. Disconnected links are allowed.

This is the literature identification supporting one space page for book #130
and S11. It is not a Lean uniqueness or homeomorphism theorem. The particular
sequence constructed here satisfies absolute metric crookedness, proved
sufficient for hereditary indecomposability. It has not been proved crooked
relative to each designated preceding chain in the book's precise sense.

Every hypothesis of the characterization has been proved for the actual carrier:

| Hypothesis | Declaration or instance |
| --- | --- |
| Plane subspace and metric topology | `PseudoArcConstruction.Space` |
| Compact and connected | `isCompact_carrier`, `isConnected_carrier` |
| Nondegenerate | `zero_mem_carrier`, `one_mem_carrier`, `Nontrivial Space` |
| Arbitrarily fine finite open chains covering the space | `chainable` |
| Every subcontinuum indecomposable | `hereditarily_indecomposable` |

The carrier is the intersection of unions of explicitly constructed open plane
chains. A finite integer walk is built recursively from three smaller traversals.
A Lipschitz extension draws it as a global plane chart. Quantitative rectangle
bounds give arbitrarily small metric crookedness and closure refinement.
Successive charts fix `(0,0)` and `(1,0)`, so the chosen limit contains both.
These are actual existence proofs, not fields of an assumed pseudo-arc package.

## Proof details requiring care

The intersection of the open chain unions equals the intersection of their
closures, using finiteness and closure refinement. Compactness follows from
boundedness at the initial stage. For connectedness, a proposed separation of
the compact limit yields two separated neighborhoods containing all sufficiently
late chains. Shrinking mesh puts each link on one side; adjacency forces every
link to the same side, contradicting the two nonempty pieces. Neither links nor
chain unions are assumed connected, and the proof does not assume that every
link closure meets the limit.

A connected subset meeting two chain links meets all intermediate links, because
a missed link separates the earlier and later unions. Metric crookedness then
forces intersecting compact connected subsets of the limit to be nested. This
proves hereditary indecomposability. The endpoint fibers of the interval
coordinate maps need clamping: inverse-chart coordinates outside `[0,1]` can
occur in the first and last open links.

## Other sources and scope

Moise's 1948 primary paper, pp. 581–586, was checked. Its chain convention uses
disjoint open links with adjacent boundary intersections, so it is not substituted
literally for the book's definition. Lewis–Minc's *Drawing the pseudo-arc* (2010),
section 3, supplies a useful recursive pattern; the finite walk and plane drawing
used here are proved directly. Access to Bing's 1948 Duke paper remains
unavailable through the checked publisher routes, but the 1951 characterization
above supplies the required source identification.

S11's arc-like formulation is addressed by continuous surjections to the unit
interval with arbitrarily small fibers, read from inverse stage charts. The
separate T08 inverse-limit model proves compactness, nonemptiness and connectedness
under their exact hypotheses, and onto projections when bonding maps are onto.
The diameter version `arc_like_diameter` halves the requested error, so it
matches the strict epsilon-map definition exactly. The endpoint transport proves
existence of such a continuum containing any two distinct prescribed plane points.
No inverse-limit representation or uniqueness theorem is inferred from the
finite-chain construction.

Nadler's *Continuum Theory: An Introduction* was subsequently checked directly:
1.23, pp. 13–15; 2.2–2.4, pp. 18–19; 2.11–2.14, pp. 24–25; and 12.8–12.11,
pp. 234–236. In particular, 12.11 is the chainable/arc-like equivalence, not
the uniqueness theorem. Section 1.23 identifies uniqueness through Bing's
Theorem 1 together with that equivalence. Section 2.14 requires onto bonds
and nonempty factors, without compactness; 2.4 does not require onto bonds.

Miller's original biconnected-set construction has also been audited. Its ambient
continuum has a region of the form a perfect set times an interval, containing
nondegenerate arcs. A pseudo-arc cannot provide that ambient continuum. Its
composants, Jordan-curve selection lemma and CH recursion remain A3 obligations;
the exact audit is in the parcel's source notebook.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
