# Design direction and decisions

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). The decisions the project owner has made about what the project is and how it is organised. Read it before proposing a change of direction or design.

## Design direction (decided by the project owner)

- **Current execution priority (owner decision, 2 December 2026):** complete the exact
  28-property study first, using construction search and other reusable mechanical
  automation to reduce repeated reasoning, token use and validation cost. Develop
  mathematics and import literature in response to concrete study needs. Remaining
  book and literature obligations are preserved; see the current unified plan for
  milestones and cost accounting. This supersedes the earlier book-first order.
- **Conditional resolutions are a primary completion target** (owner clarification,
  2 December 2026). A checked witness or impossibility proof under an explicit
  consistent extension of ZFC is nearly as valuable for study completion as a
  ZFC resolution. Prefer ZFC or a proved independence pair when readily available,
  but do not spend substantial effort removing assumptions or finding the opposite
  case once one conditional resolution is established. Record such strengthening
  as an open question and prioritize rows with no checked resolution. Preserve
  the exact assumptions and cited joint relative consistency; one conditional
  result is neither a ZFC theorem nor an independence proof. Mere source claims
  still require the project's formal verification boundary.
- **The product:** two bodies of knowledge.
  - Studies of each space: which properties hold, with justification, and for
    an independent property exactly which set-theoretic conditions decide it.
  - Theorems relating properties, each with the set-theoretic axioms it needs.

  The space × property table is an index derived from these, not the end
  product.
- **Table values** are true / false / independent of ZFC, with unknown marking
  a gap in the recorded profile rather than a fourth mathematical truth value.
  Independence details live in the space study. Properties are binary within a
  given model of set theory.
- **Subclass properties:** a property that only makes sense for a subclass of
  spaces is false outside that class.
- **Parameter-dependent families** are families (`content/families/<id>/`): one page per family,
  one grid row per *member* (a space with `family`, a `hypothesis` on the parameters under which its
  whole row holds, and a Lean `witness`). Members are chosen to give each distinct row; nothing is
  claimed about parameters no member covers, and the full range of parameters giving a row need
  not be established. Values proved for the whole family (under conditions) are inherited by every
  member whose hypothesis implies the conditions; a member's own values hold for its witness only,
  and are marked so.
- **Definitions** will be modernised, and new spaces may be needed as a result.
  - For now, and in formalisation work, use the source's definitions but
    explicitly call out every place they differ from modern usage.
  - Prefer unbundled definitions, with no separation axioms built into
    compactness, paracompactness, etc.
  - The owner decides contested definitions.
- **Ambiguity:** where a source's definition is ambiguous or incomplete and an
  obviously intended reading exists, adopt it and say so. Formalisation is the
  check.
- **Source layers** under `data/sources/` are evidence to be cited by the
  canonical layer. They stay faithful to the print, including its dashes,
  blanks and inconsistencies.
- **Sources are claims with provenance, not facts.** Many errors are expected in
  the book and in pi-Base. Who asserts a value is recorded separately from its
  verification status, and Lean verification is the arbiter.
- **Source disagreements are tracked, not led with.** Work is driven by the studies; where a
  source disagrees with our content the difference is pinned with a note
  (`data/crosswalks/content--sources/differences.yaml`, shown on the site's errata page), and
  book–π-Base disagreements are pinned in `data/crosswalks/steen-seebach--pi-base/disagreements.yaml`.
- **Formalisation target: Lean.** Mathlib's definition is canonical wherever one
  exists; new definitions should be in Mathlib's spirit. Our Lean code aims at
  Mathlib-inclusion standard.
- **Reader-facing prose:** mathematical exposition only (`content/STYLE.md`); references at the
  bottom of every page; Lean is presented by the site (a "see it
  in Lean" link on each space, theorem and proof), never described in the prose. Prose is
  written or polished in one pass and its mathematical content is checked in a separate, independent
  pass by the strongest model available; a prose rewrite never touches front matter.
- **Results are proved in Lean before they are listed:** the published site shows only Lean-verified
  results; anything not yet formalised is left out (or, for a slice row, marked expected/open).
- **Proofs are factored:** a space's proof is a specific fact about the space plus general
  theorems; general arguments are theorems, not inlined. Secondary properties carry the
  intermediate facts (a property useful only for intermediate proofs, or one a later slice will
  make main); each space lists its facts.
- **Definitions state what a property is and stop:** no disclaimers about what is not assumed;
  another author's extra assumption is a positive terminology note (`content/STYLE.md`).
- **Goal for a slice:** an *algorithm* that takes a row (a true/false assignment to the slice's
  properties) and returns either a minimal theorem refuting it or an example built from a base
  library of spaces and operators, and ultimately a Lean proof that the algorithm is correct.
- **Horn structure:** for the S1 properties a disjoint sum has a property iff both summands do,
  so realisable rows are closed under AND, the theory is Horn, and every realisable row is the
  AND of the meet-irreducible ("base") rows above it; witnesses are sums of base spaces. For
  properties that hold of a product of nonempty spaces iff they hold of both factors (connectedness),
  the same holds with products of nonempty base spaces as the witnesses.
- **Axioms beyond ZFC are tracked as their own concept**, to keep independence results under control
  (we do no forcing of our own). Add one only when a specific result needs it, and only if its statement
  can be formalised in Lean (the consistency proof is not) and the literature proves its consistency
  relative to ZFC (cited; also for its negation if the negation is used). Results that use an axiom take its
  statement as a Lean hypothesis. Joint consistency of several axiom literals is recorded (cited, or
  inferred from one cited axiom through Lean-verified implications) only when a result assumes them
  together. **No completeness is aimed at** for axioms, their implications or their joint consistency,
  unlike the properties.
- **Established external theorems may be trusted inputs** (owner decision, 2 December 2026).
  Well-established non-topological literature results, especially set theory, may have their
  exact statements formalised in Lean and be used as explicit assumptions, with their proofs
  deferred to later or another project. Record the source, exact hypotheses, deferred-proof
  status and dependent results. These are external theorem dependencies, not independent
  set-theoretic hypotheses such as CH: do not imply their negations are consistent or treat
  them as optional mathematical cases. Distinguish kernel-checked deductions from an
  external input from a complete formal proof of that input. The equality p=t is an intended
  example. Do not build forcing infrastructure to discharge such deferred inputs.
  Publish a “Deferred formalisation” index listing each external theorem's mathematical
  statement, exact Lean statement/declaration link, explicit “stated formally; proof not
  formalised here” status, citation to its proof and dependent results. Only list an item
  as formally stated once the declaration exists and checks. Keep proposed imports separate.
  This index is a disclosure of trusted inputs, not a list of mathematical open problems.
- **Open problems** met on the way (from the literature or our own) are recorded in `content/problems/`
  and shown on the site, solved or not; they are tackled where encountered, but solving them is not the
  point, and some unknowns are fine.
- **Independence:** a row whose realisability is independent of ZFC gets a pair: an extension of
  ZFC with a witness constructed under it, and an extension under which non-existence is a
  theorem (not claimed exhaustive). Consistency of the extensions is cited, not formalised, so
  spaces (`requires`) and theorems (`axioms`) can carry required axioms.
- **The empty space counts as connected.**
- **Partial profiles** (owner decision, 2 December 2026): spaces and properties may be
  added without completing every grid cell. Focus formalisation on the 28 properties
  relevant to the active study. Missing cells need no placeholder or researched open
  problem and are published as currently unknown. Proved values retain the Lean boundary;
  a study witness still requires proofs of all coordinates it claims.
- **Stored values may be derivable** (owner decision, 18 December 2026). Storing a value that the
  theorems also derive is harmless so long as its proof is stored and rechecked, while computing a
  full closure every time is costly. The earlier rule "derived values are never stored" was not the
  owner's intent: the preference behind it is about prose, not wanting pages that say "X because it
  is Hausdorff" for every strictly weaker separation property. `tools/redundant_values.py` is a
  report, not a check; do not prune derivable values on its output alone.
- **Inspiration:** Tao's Equational Theories Project: exhaustive resolution,
  Lean as ground truth, and a dashboard of open questions.

## Further conventions

Decisions the owner made in conversation while the studies and the grid were built, recorded here so that every
agent has them.

- **An arc is an embedding** (owner, 2026-12-16). "Arc connected" and "locally arc connected" mean joined by
  embeddings of `[0, 1]` (π-Base P95, P96). The Steen–Seebach notion, joined by continuous injections of
  `[0, 1]`, is "injectively path connected" and "locally injectively path connected" (π-Base P38, P43), with a
  terminology note on its property page; the `steen-seebach` cross-ids of those two properties keep the book's
  ids. The injective notions stay the main properties of the studies (the embedded notions are secondary);
  promoting the embedded ones is a separate decision. The two agree in Hausdorff spaces, so prose says "arc"
  only for an embedding (or for an injective path in a Hausdorff space) and "injective path" otherwise.
- **Homeomorphic spaces share one row and one page**, whether or not the homeomorphism is proved: a second
  presentation of the same space adds no example. When a source lists a space homeomorphic to one we have, record
  the source entry (cross-id) on the existing row and say on its page that the other presentation is the same
  space, citing the theorem if we have not proved it. Proving the homeomorphism is optional and never a blocker (a
  proof of Anderson's theorem, ℓ² ≅ ℝ^ω, would be welcome, not required). A notable special case of a family may
  keep or get a page of its own when it has substantial material of its own (ω₁, `[0, ω₁]`); a member with
  nothing specific to say is a row on the family page. Spaces that merely share a row (not homeomorphic, as far as
  is known) get separate pages, with no comparison between them that a result does not prove.
- **Space pages hold the space's own theory.** As framing, not as a goal to pursue for its own sake: each space
  page may explore its space well beyond what the grid needs, and a result about the space belongs on its page
  (its Results section) even when no value's proof cites it and it is only loosely related to the studied
  properties. Do not start work whose only purpose is to deepen one space's theory unless asked; do keep the
  interesting results that arise on the way and give them a visible home rather than burying them in a proof.
  The tone stays mathematical (`content/STYLE.md`).
- **Folklore gets written up.** A needed result that is obvious or well known but nowhere written down still gets
  a proper statement, proof, Lean declaration and page. It is never presented as new, it is cited only where a
  reference was actually checked (a general theorem page with no reference is fine), and no long hunt for a
  citation that may not exist is needed. Say "we could not find it in the literature" only after an actual search.
- **Definitions in practice.** Routine definitional choices are made by the agent doing the work (the literature
  first, then Mathlib's spirit) and mentioned briefly in its report; the owner is the tie-breaker only for a real
  tie or for a choice that changes which spaces are examples. Distinguish pure renamings (the book's "Urysohn" is
  our functionally Hausdorff) from genuinely different concepts, since only the latter can change examples. Never
  bundle Hausdorff into compactness-type properties.
- **Unknown cells and researched open questions.** Missing knowledge may remain simply unknown.
  A researched open question records what is known, the literature search and what would settle it;
  it is distinct from an unfinished or unattempted profile entry. A result that is known in the literature but not yet formalised is different: it gets
  a serious Lean attempt, since the Lean library is itself a contribution, and before accepting that it is hard it
  is worth looking for a more direct proof than the literature's.
- **Human edits to prose are authoritative.** Once the owner has edited a page by hand, his wording stands: check
  the history (`git log -p` on the file) for human edits before any automated rewrite of a page, and never
  overwrite them.
- **Borrowed Lean.** Useful code from other Lean projects under a compatible licence (for example the Apache-2.0
  `pibase-lean`) may be copied and adapted to our conventions with attribution (listed in `LICENSING.md`); it is
  never added as a dependency or used unmodified.
- **The licensing scheme is settled** (`LICENSING.md`): apply it without asking again.
- **The site's look.** The present theme is acceptable for now and is not to be reworked unprompted; it may be
  revisited. The site should feel welcoming and lead a visitor on to interesting things (see `site.md`).
- **Model to follow.** The Equational Theories Project is the model for exhaustive resolution with Lean as ground
  truth and a dashboard of open questions, with the differences topology brings: heterogeneous properties, bespoke
  infinite counterexamples rather than searchable finite structures, and answers independent of ZFC.
