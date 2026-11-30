# Parcel W: content records for the property phase

Brief for one agent (front matter and structure), followed by the usual prose pass (Sonnet writes, Opus
checks mathematical content). Size: **large**. Depends on: the declaration tables handed back by F0, the
T parcels and the C parcels; can start from research §1–§2 as soon as F0's names exist and fill in
`lean:` names as parcels land. Work in `content/` only; do not run the generators (the integration parcel
does).

Read: `content/README.md` (all of "Properties", "Theorems", "Values", "Side conditions", "Independent
values"), `content/STYLE.md`, research §1 (definitions, terminology notes), §2 (theory), §5 (cells).

## Records

1. **Properties (22 files).** 15 new main: `functionally-hausdorff`, `semiregular`, `pseudocompact`,
   `locally-relatively-compact`, `sigma-locally-compact`, `paracompact`, `countably-paracompact`,
   `hyperconnected`, `ultraconnected`, `totally-path-disconnected`, `extremally-disconnected`,
   `scattered`, `completely-metrizable`, `second-category`, `strongly-connected`; 3 promoted (`role`
   removed): `limit-point-compact`, `countable-chain-condition`, `discrete`; 4 new secondary: `baire`,
   `locally-compact`, `has-isolated-point`, `sequentially-discrete`. Each with `name`, `aliases`,
   `cross_ids` (book id, π-Base id, Mathlib declaration where research §1 gives one; `~P000056` for
   second category; `book_bundles: [t2]` for semiregular and extremally disconnected, once parcel R has
   landed), `lean` (exactly research §1's expression), `lean_invariant` (F0's names), `forms` (the promoted
   three keep theirs; second category: `adjective: of second category`, `predicate: is of second
   category`, `negation: is not of second category`, never "of first category" in the forms, since a
   form must be the plain negation; check every predicate against the README's rules), and a body: definition, equivalent forms, Conventions
   (the book's bundling, Engelking's, the "Urysohn" and "topologically complete" name traps, the three
   meanings of "locally compact", the other uses of "strongly connected").
2. **`property-order.yaml`:** insert the 18 where they fit (research suggests: functionally Hausdorff
   after urysohn, semiregular after regular; ccc after separable; paracompact and countably paracompact
   after lindelof; limit point compact, pseudocompact after sequentially compact; locally relatively
   compact, σ-locally compact after weakly locally compact; completely metrizable, second category after
   metrizable; hyperconnected, ultraconnected, strongly connected after locally path connected; totally
   path disconnected, scattered, extremally disconnected, discrete after zero-dimensional).
3. **`conditions.yaml`:** `nonempty.implied_by` gains `~P` for the 17 new properties the empty space has
   and `second-category`; `nontrivial.implied_by` gains `~P` for all 18 (F0 tests the proof terms).
4. **Theorems:** one record per implication of research §2.2 (87, minus any parcel reports as false),
   `kind: implication`, `status: lean`, π-Base `cross_ids` where a π-Base theorem proves it (§2.1's
   `theory.txt` lists the π-Base clauses; use `pibase.refute` to find the citations), sources from the
   book where it states it; the transfer theorems of §2.5 (`kind: transfer`, with conditions as in the
   existing ones); the general theorems (`kind: general`, `concerns`); the conditional theorem Baire ∧
   nonempty ⇒ second category.
5. **Values:** one file per direct fact of research §5.3 (and the 4 secondary facts), `status: lean`;
   the two independent values on the initial part (`cases` with `tower-number-aleph-one` and its negation).
   Assert only those: run `uv run python -m topology_by_example.content space <id>` and remove any
   asserted value the theorems derive (the checker rejects derivable unknowns and contradictions, not
   redundancy, so check by hand).

## Done when

`uv run python -m topology_by_example.content check` passes except for problems the integration parcel
owns (generated files, differences). Hand back the list of records.
