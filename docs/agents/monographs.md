# Writing Monographs in the *Topology by Example* Series

This document records the architecture, exposition standards, and quality checklist for numbered volumes in the *Topology by Example* monograph series, based on Volume 1 (`monographs/01-separation-connectedness-covering/`) and Volume 2 (`monographs/02-compact-hausdorff/`).

## Core Principle: A Self-Contained Mathematical Book

A monograph in this series is a **complete, standalone mathematical text** written for a working mathematician or advanced student who has **never seen this repository**. It is **not** a guide to navigating the project, a summary of pull requests, or a catalogue of Lean modules.

- **Never defer key details to external files.** Every definition, convention, theorem, proof, construction, and counterexample needed to understand the classification must appear in full inside the monograph itself. Never write "see `notes/...`", "defined in `tools/...`", or "proved in `Foo.lean`".
- **Keep Lean out of the mathematical prose.** Formal verification in Lean 4 is explained clearly in the **Colophon** and **Preface**, and Lean module/declaration cross-references belong **only** in the **Reference / Provenance Appendices** at the back of the book. The main chapters, theorems, proofs, and figure captions should read as pure mathematics—no `.lean`, `.md`, or `.py` filenames, no `Wip/` or `Slices/` paths, no `decide +kernel`, and no code identifiers (unless a space has a genuine mathematical name).
- **Include real, complete proofs.** Every theorem, proposition, and lemma stated in the main text must carry a rigorous, self-contained mathematical proof (not a one-line "proof idea" or a pointer to a formalisation). Standard textbook theorems cited for broader context (such as McCord's theorem or Hatcher's Proposition 2.45) should still have their key arguments explained cleanly alongside their citation.
- **Integrate WIP work before publishing a numbered volume.** Before drafting a numbered volume (`status: series`), audit all relevant branches and `Wip/` formalisations so that the monograph reflects the true, complete state of the mathematics (never claiming a result is only computational or open when a formal proof already exists in the repository).

## Standard Volume Architecture

Each numbered volume under `monographs/<NN>-<slug>/` follows a consistent `memoir` structure sharing `monographs/preamble.tex`:

1. **Front Matter**
   - **Title page:** Series header, volume title, subtitle, AI-authorship attribution under David R. MacIver, SemVer version and ISO date.
   - **Colophon:** Edition/versioning policy, scope and formal-verification summary, copyright (CC BY 4.0 prose / Apache 2.0 code), AI authorship disclosure, repository URL.
   - **Preface (`00_preface.tex`):** Mathematical motivation, headline classification results, transparent authorship/verification note, audience and prerequisites, and a chapter-by-chapter reading guide.
   - **Table of contents.**
2. **Chapter 1: Introduction and Classification Overview**
   - Consequences of the standing ambient hypotheses (proved in full).
   - Standing conventions (including $\emptyset$ and $\{*\}$ edge cases and any non-standard unbundled or order conventions).
   - Master symbol/property index and statement of the global classification theorem(s).
3. **Part I: Foundations and the Study Properties**
   - Thematic motivation and definition chapters covering every study property: exact definition, equivalent characterisations, historical motivation, edge cases, and a **Hasse diagram of direct implications**.
4. **Part II: Obstruction Theory**
   - Complete, proof-bearing chapters establishing every obstruction theorem that cuts the boolean cube down to the exact set of realisable profiles, together with the quantitative reduction ladder showing how each mathematical layer shrinks the candidate set.
5. **Part III: The Calculus of Topological Operators**
   - Master **Operator Transfer Matrix** across all study properties, followed by exact definitions and complete proofs of preservation, reflection, forcing, and conditional transfer laws for every operator used in the classification.
6. **Part IV: Atlas of Base Spaces, Flagship Constructions, and Open Problems**
   - Thematic chapters defining each base space and flagship construction from first principles, proving its key properties, and illustrating spaces with informative diagrams wherever helpful (for finite spaces: upward-oriented Hasse diagrams with crossing minimisation and edge bundling for dense layers, and schematic diagrams for composite graphs of spaces).
   - Open problems stated precisely and self-containedly (with full definitions of any open-problem spaces).
7. **Appendices (Reference Tables, Formal Cross-References, and Provenance)**
   - Data-backed generated tables (property catalogue, master index or witness census, base-space inventory, exclusion theorem index).
   - Dedicated **Provenance and Formal Cross-References** appendix (`app_provenance.tex`) mapping the monograph's results to the Lean 4 library and published literature.

## Pre-Submission Checklist

- [ ] **Self-contained prose:** Zero `.lean`, `.md`, `.py`, `Wip/`, `Slices/`, `tools/`, `notes/`, or `docs/` paths in main chapters or figure captions.
- [ ] **Complete proofs:** Every theorem, proposition, and lemma in the main text has a genuine mathematical proof (no "see Lean" or handwaved placeholders).
- [ ] **Accurate mathematical scope:** All completed WIP results are integrated; no result is misstated as open or unformalised when proved.
- [ ] **Diagrams visually inspected:** Generated TikZ figures are rendered to PDF/PNG and visually checked for legibility, alignment, and absence of overlaps or margin overflows.
- [ ] **Pure ASCII:** Every `.tex` and `.bib` file under `monographs/` is pure ASCII (`tests/test_monograph_data.py`).
- [ ] **Clean build & freshness:** `monographs/build.py <id> --out-dir work/monographs` compiles with zero errors, zero undefined references/citations, and clean logs; `monographs/build.py --all --check` passes.
- [ ] **Tests green:** `tests/test_monograph_data.py`, `tests/test_monograph_bib.py`, and `tests/test_site_data.py` all pass.
- [ ] **README & site updated:** New series volume listed in `monographs/README.md` and `tests/test_site_data.py`.

---

This note was written by Antigravity (Google's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
