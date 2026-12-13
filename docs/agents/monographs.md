# Writing Monographs in the *Topology by Example* Series

This document records the architecture, exposition standards, and quality checklist for numbered volumes in the *Topology by Example* monograph series, distilled from Volume 1 (`monographs/01-separation-connectedness-covering/`), Volume 2 (`monographs/02-compact-hausdorff/`), and Volume 3 (`monographs/03-finite-t0-spaces/`).

## Core Principles

1. **A self-contained mathematical book, not a project guide.**
   A monograph in this series is written for a working mathematician or advanced student who has **never seen this repository**. Never defer key definitions, theorems, proofs, or constructions to external files ("see `notes/...`", "defined in `tools/...`", "proved in `Foo.lean`").
2. **Keep Lean out of the mathematical prose.**
   Formal verification in Lean 4 is explained in the **Colophon** and **Preface**, and Lean module/declaration cross-references belong **only** in the **Reference / Provenance Appendices** at the back of the book. Main chapters, proofs, and figure captions must read as pure mathematics — no `.lean`, `.md`, or `.py` filenames, no `Wip/` or `Slices/` paths, no `decide +kernel`, and no internal code identifiers.
3. **Verify every property definition against Lean before writing prose.**
   Always inspect the formal `Property.holds` definitions and the complete list of irredundant exclusion clauses before drafting Part I. Subtle conventions — such as `AlmostDiscreteSpace` meaning "exactly one non-isolated point" (mutually exclusive with `DiscreteTopology`), `HasDispersionPoint` holding on singletons, or unbundled separation axioms — will immediately show up in the clause list and must match the formal certificate 100%.
4. **No artificial historical splits.**
   Organise properties and chapters by their natural mathematical structure (e.g. thematic families and mathematical regimes), never by historical development stages (such as "initial projected subset vs. later full property set") or PR boundaries.
5. **Integrate all completed WIP work before publishing a numbered volume.**
   Before drafting a numbered volume (`status: series`), audit relevant branches and `Wip/` formalisations so the monograph reflects the true, complete state of the mathematics (never claiming a result is only computational or open when a formal proof already exists).
6. **Real, complete proofs written in natural mathematical English (not symbol salad).**
   Every theorem, proposition, lemma, and irredundant exclusion clause stated in the main text must carry a rigorous, self-contained mathematical proof — not a one-line sketch or a pointer to a formalisation. State every theorem and write all prose in **natural mathematical English using the full names of properties** (e.g., *"If $X$ is discrete and has the homeomorphism fixed-point property, then $|X| = 1$"*, *"No space is both discrete and almost discrete"*), **never** as propositional-logic symbol salad (`$\mathrm{Disc} \wedge \mathrm{ADisc} \Rightarrow \bot$`) and **never** referring to properties in prose by cryptic abbreviated codes (`Disc`, `ADisc`, `SR`, `ED`, `HC`, `Hyp`, `Ult`, `Bic`, `DP`, `UH`, `Rig`, `AbAut`, `HFPP`, `FPP`, `SC`, `Asph`, `Ab\pi_1`, `Fin\pi_1`, `TF\pi_1`, `Acyc`, `TFH`). Reserve compact symbols strictly for dense reference tables (such as the property index, operator matrix, and exclusion-clause appendix) and Hasse diagram node labels. A complete series monograph is a substantial mathematical reference (typically 150–350+ pages including generated master tables, not a 40–50 page executive summary).
7. **Diagrams illustrate spaces; visualisation tooling is not a chapter.**
   Include clean, informative diagrams (e.g. Hasse diagrams with crossing minimisation and edge bundling for finite posets, implication Hasse diagrams, schematic gluing diagrams) directly where the spaces or structures are introduced. Do not add a standalone chapter on diagram layout algorithms or plotting scripts.

## Standard Volume Architecture

Each numbered volume under `monographs/<NN>-<slug>/` uses the shared `memoir` styling (`monographs/preamble.tex`) and follows this architecture:

1. **Front Matter**
   - **Title page:** Series header, volume title, subtitle, AI-authorship attribution under David R. MacIver, SemVer version and ISO date.
   - **Colophon:** Edition/versioning policy, scope and formal-verification summary, copyright (CC BY 4.0 prose / Apache 2.0 code), AI authorship disclosure, repository URL.
   - **Preface (`00_preface.tex`):** Mathematical vision, headline classification theorem, transparent verification/authorship note, audience and prerequisites, and a chapter-by-chapter and appendix-by-appendix reading guide.
   - **Table of contents.**
2. **Chapter 1: Introduction and Classification Overview**
   - Standing ambient hypotheses and complete proofs of what they collapse/force.
   - Standing conventions ($\emptyset$ and $\{*\}$ edge cases, order/topology conventions, canonical grouped bit-code notation).
   - Statement of the global classification theorem(s).
3. **Part I: Foundations and the Study Properties**
   - Thematic motivation and definition chapters covering every study property in natural mathematical families: exact definition, equivalent characterisations with proofs, historical motivation, worked examples, edge cases, and a **Hasse diagram of direct implications**.
4. **Part II: Obstruction Theory and Global Completeness**
   - Proof-bearing obstruction chapters establishing **every single irredundant exclusion clause** (each theorem carrying a `\label{...}` cross-referenced from the Exclusion Clause Appendix), together with the quantitative deduction ladder.
   - **Macro-Reductions and Regime Decomposition chapter (`macro_reductions`):** Partitions all realised profiles into natural, disjoint mathematical regimes (backed by a generated regime table), explains the fibre structure (e.g. symmetry/semiregularity/connectedness/Euler fibres), and shows how the seed library + operator calculus systematically sweep out every realised profile.
5. **Part III: The Calculus of Topological Operators**
   - Master **Operator Transfer Matrix** across the study properties, followed by exact definitions, cardinality/size bounds (where applicable), and complete proofs of preservation, reflection, forcing, and conditional transfer laws for every operator used in the classification.
6. **Part IV: Atlas of Base Spaces, Flagship Constructions, and Open Problems**
   - Thematic atlas chapters giving self-contained constructions and full property-by-property verifications for the base spaces and flagship models, illustrated with diagrams wherever informative.
   - Self-contained Open Problems chapter stating each open problem and defining any open-problem spaces in full.
7. **Mandatory Data-Backed Reference Appendices**
   Every complete series monograph must generate and include the following five appendices from repository data (mirroring Volume 1):
   - **Appendix A (`app:properties`):** Complete study-property catalogue grouped into natural families, with symbols and characterisations.
   - **Appendix B (`app:theorems`):** Complete table of **every irredundant exclusion clause** stated in mathematical notation, grouped by theme, and cross-referenced via `\cref{...}` to its proof in Part II.
   - **Appendix C (`app:spaces`):** Complete **base-space / seed-space inventory** giving each space's full grouped bit-vector profile (and size/family metadata).
   - **Appendix D (`app:combinations`):** Complete **master index of all realised profiles**, partitioned by macro-regime, giving every profile's index, grouped bit-vector, size/status, and exact constructive witness recipe referencing seeds and operators.
   - **Appendix E (`app:provenance`):** Witness census / deduction ladder, literature provenance, and dedicated **Lean 4 Formalisation Map**.

## Pre-Submission Checklist

- [ ] **Exact formal alignment:** Every property definition and every exclusion clause in the text matches Lean's `Property.holds` and the irredundant clause cover 100%.
- [ ] **No historical splits:** Properties and chapters follow natural mathematical groupings, not historical development stages.
- [ ] **Self-contained prose:** Zero `.lean`, `.md`, `.py`, `Wip/`, `Slices/`, `tools/`, `notes/`, or `docs/` paths in main chapters or figure captions.
- [ ] **Complete proofs in natural mathematical English:** Every theorem, proposition, lemma, and irredundant exclusion clause has a complete mathematical proof in the main text, stated in natural English using full property names (no propositional-logic symbol salad or cryptic abbreviated property codes in prose or theorem statements).
- [ ] **All five reference appendices present:** Properties, all irredundant clauses (cross-referenced to Part II), full base/seed-space inventory, complete master index of all realised profiles, and provenance/Lean map.
- [ ] **Macro-reductions chapter present:** Regime decomposition table + systematic account of how seeds and operators cover all realised profiles.
- [ ] **Diagrams visually inspected:** Generated TikZ figures are rendered to PDF/PNG and visually checked for legibility, alignment, and absence of overlaps or margin overflows.
- [ ] **Pure ASCII:** Every `.tex` and `.bib` file under `monographs/` is pure ASCII (`tests/test_monograph_data.py`).
- [ ] **Clean build & freshness:** `monographs/build.py <id> --out-dir work/monographs` compiles with zero errors, zero undefined references/citations (`??`), and clean logs; `monographs/build.py --all --check` passes.
- [ ] **Tests green:** `tests/test_monograph_data.py`, `tests/test_monograph_bib.py`, and `tests/test_site_data.py` all pass.
- [ ] **README & site updated:** New series volume listed in `monographs/README.md` and `tests/test_site_data.py`.

---

This note was written by Antigravity (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
