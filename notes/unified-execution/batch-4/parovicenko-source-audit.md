# T27 source and proof correspondence

The primary paper is Parovičenko, Doklady Akademii Nauk SSSR 150(1) (1963),
pp. 36–39. Page 36 makes CH a standing assumption; Theorem 1, p. 37, treats
perfect zero-dimensional compacta of weight aleph one using the Boolean Cantor
and Du Bois-Reymond separation conditions. Its separate universality assertion
is not used as a substitute for the characterization.

The topological formulation was checked in Handbook chapter 11, §§1.1–1.2,
especially Lemma 1.2.3 and Corollary 1.2.4, p. 512. The chapter's standing
Tychonoff convention is represented by explicit Hausdorffness in the compact
case. The stated infinite-interior condition is expressed as absence of isolated
points plus nonempty interior for every nonempty G-delta; the implication to
infinite interior is proved. The F-space hypothesis uses the equivalent
open-F-sigma closure condition in the compact Hausdorff setting, and its
zero-dimensional equivalence with countable clopen separation is proved.

`ClopenPatterns.parovicenko_iff` proves both directions for a compact Hausdorff
zero-dimensional space without isolated points. Exact weight means a base of size
at most the cardinal together with that cardinal as a lower bound on every base;
it is not merely existence of an arbitrarily enlarged base. The canonical
remainder's upper and lower weight bounds, F-space condition, G-delta condition
and absence of isolated points are proved. Its lower weight bound uses the
existing continuum family of disjoint branch clopens.

The proof builds a genuine omega-one back-and-forth correspondence. A countable
extension uses full-signature fibres and a clopen separator, preserving both
positive and negative finite patterns. Directed limits preserve the invariant,
and well-founded recursion supplies all stages. The resulting exhaustive
correspondence determines a homeomorphism by compactness. No final witness or
isomorphism is assumed. No new remainder carrier, Boolean quotient model or
alternative Stone–Čech construction is introduced.

## Continuing B2 obligations

The conditional theorem that every CH puncture of the remainder is nonnormal is
still separate. Van Mill's primary paper in Annales Mathematicae Silesianae 2(14)
(1986), pp. 81–84, was visually checked. Its route uses a closed Parovičenko
subspace in which a given point becomes a P-point, P-point homogeneity, and a
P-set quotient of the remainder of a countable sum of an ordinal triangle.
The existing butterfly theorem alone is insufficient.

Example 110 items 4–6 also remain a separate completion obligation: maximal
proper filters of zero-sets, their closed-set topology, and the identification
with the existing evaluation compactification preserving the inclusion. Item 6's
final asserted inverse-image equality for arbitrary zero-sets is false; the
reciprocal sequence into the unit interval is a counterexample. The correct
universal extension conclusion must be proved with a corrected continuity
argument. The independently checked counterexample is now canonical in
`Theorems/StoneCechZeroSetCounterexample.lean`. The source README erratum and
content/source differences annotation record the correction; imported claims
are unchanged.

This audit was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
