# Staged spaces and construction candidates

Current ownership is in [the unified plan](../plans/unified-completion.md).

The [candidate registry](candidates.json) records plausible study examples from
the literature review, with exact prospective targets, assumptions and proof
obligations. Its expected profiles are research metadata, never facts supplied
to the verified construction search. The ordinary staged-space records are
available to `remaining <space-id>`; source-supported facts use `status: claimed`.

The current candidates include Solomon’s scattered space, Good’s conditional
Dowker manifold, the Cantor cone with Suslin height, the long lexicographic
product, and the cone over Rudin’s Dowker space with lexicographic height.
The last two have reached canonical content in the current integration batch. A candidate is promoted only
after its construction and the facts being published have been checked in Lean.
It need not have values for every property: unknown facts may be omitted,
and no researched open problem is required merely to fill a missing cell.
Prioritize the 28 properties of the current study.

Good’s candidate keeps `requires: [constructibility]`. Its unformalised axiom
description is staged under `theory/literature-candidates/axioms/`; it deliberately
has no Lean declaration and cannot be published. Ordinary diamond is not
silently substituted for this stronger hypothesis. The Suslin cone uses a
compact interval in the existing staged Suslin line, rather than assuming that
the whole line is compact. Its proposed properties are recorded only in the
research registry until proved.

The other retained files are research notes, handbacks, source metadata, errata
fragments and historical integration patches. They preserve evidence; their
presence does not mean their implementation is still missing. Check canonical
content and the unified ledger before reapplying a patch or assigning work.
Promoted and derived implementation copies were removed during the
[integration review](../notes/unified-integration/review.md); earlier versions
remain in Git history.

New parcels use their assigned staging paths. At promotion, remove the
superseded implementation copies and retain the source/review evidence.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
