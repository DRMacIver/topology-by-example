# G2 selection and cardinal handback

This parcel is a substantial completed part of T26 and shared prerequisites
for T24. It does not discharge either full requirement. The source is the
revised Tsaban selection survey, arXiv:math/0609601v5, together with the
primary scale and construction papers catalogued in the accompanying
bibliography. The revised survey's diagrams on printed pages 3 and 5 were
read visually; its historical questions are not treated as current open
problems.

## Verified scope and correspondence

| Completed family | Source correspondence | Exact boundary |
| --- | --- | --- |
| Actual b, d and s minima; countable bounds; small families; strict b-scales and regularity of b | Survey §1; extension paper §2; selection construction paper Definition 2.8 and Lemma 2.9 | The eventual-domination definitions already promoted for the strong S-space are reused. No extra cardinal equality is assumed. |
| Family-based open covers, omega/gamma covers and S1/Sfin/Ufin | Revised survey §1 | Gamma covers are infinite families of distinct sets. Ufin inputs lack finite subcovers. Empty cases and repetitions are handled explicitly. |
| Basic implication families; arbitrary omega covers; finite-power Rothberger theorem | Revised survey §1 | The Gerlits–Nagy-to-Hurewicz implication has an explicit Lindelöf hypothesis. The finite-power theorem has no separation hypothesis. |
| Generic CH Luzin set has standard S1(Omega,Omega) and Rothberger finite powers | Just–Miller–Scheepers–Szeptycki, preprint Theorem 2.12, and survey §1 | Reuses the four retained actual construction modules and existing complete staged profile. This is not the separate special Luzin representative. |
| Full continuous-image Hurewicz and Menger characterisations | Tsaban–Zdomskyy, Theorem 2.1 | Zero-dimensional Lindelöf domains; necessary directions hold more generally. Continuous first-hit selectors are constructed from clopen refinements. |
| Eight critical open-cover cardinals labelled b or d | Revised survey's first diagram; construction paper Lemmas 1.4 and 2.7 | Actual extremal real witnesses and lower bounds identify the minima. No p or cov(meagre) result is being inferred from these eight nodes. |
| Actual b-scale with all finite supports, every finite power Hurewicz, exact size b, no perfect subset and not sigma compact | Construction paper Lemmas 2.9–2.10 and Theorem 2.15; scale paper compact-core Lemma 2.5, Theorem 2.20 and §4 | Compact finite-support cores give uniform finite-prefix control. A common tail and induction on the number of coordinates bound every continuous image. No stronger scale or extra set-theoretic hypothesis is assumed. |
| Actual size-d real S1(Gamma,O), Menger, non-Hurewicz example | Construction paper Theorem 5.3, Lemma 5.4 and Theorem 5.5 | Full conclusion of Theorem 5.5, including exact size d and S1(Gamma,O), with the documented dichotomy below. |

## Exact-size-d proof variation

For b=d, dominating targets enter the strict bounding-scale recursion.
Alternating intervals produce an infinite coinfinite support whose increasing
enumeration and complementary enumeration both escape the stage's bound.
The support space plus finite supports is concentrated, and the continuous
complement-enumeration image is unbounded. This is the checked Theorem 5.3 /
Lemma 5.4 route. The image also supplies the lower cardinality bound.

For b<d, put a size-b unbounded Baire family and a size-d dominating-scale
space in complementary first-coordinate clopen parts of Cantor space.
Adding fewer than d points preserves d-concentration; the disjoint sum keeps
the first part's unbounded continuous image. Finite cardinal addition proves
the exact size, without regularity of d. This establishes the full Theorem
5.5 conclusion without reproducing its groupwise-density argument. Theorem
5.5's printed Lemma 5.6 is not claimed as a proved result.

## Retained completion obligations

T26 still requires the remaining selection implications/equivalences in its
exact requested diagrams, the p and cov(meagre) critical-cardinal families,
and their Borel counterparts. All needed minima, category and
pseudointersection constructions must be proved. The completed ZFC examples
and CH finite-power example do not replace these obligations.

T24 still requires all five separate CH / b=c / b=s=c extension equivalences,
their actual extensions and converse obstructions, the small-weight versus
small-cardinality distinctions, and the real-rigidity theorem with its
nonnormal source hypothesis. C3 owns Diamond and ladder interfaces; the
canonical strong S-space shares the existing b-scale interfaces. No second
bounding-cardinal implementation is planned.

The subsequent full T17–T20 and T23 programmes remain intact, including
standard forcing-axiom statements, actual topological consequences and the
full cofinality-spectrum route with the external peculiar-cut proof. They
are not reduced to documentation or new axioms.

## Review and validation

The construction families were returned as recoverable milestones and read
independently by the coordinator. All forty-two new handwritten modules have
focused build/lint evidence, with two prior cardinal foundations already
canonical. One real scratch generator includes all twenty-two reader pages
and the retained generic Luzin profile. No worker full build, full lint,
pytest, site rebuild or CI wait was run. Canonical integration and the one
combined finishing gate belong to the coordinator.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
