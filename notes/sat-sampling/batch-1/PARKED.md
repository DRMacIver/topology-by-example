# Sampling batch 1: parked (14 December 2026)

The batch was parked before integration. Everything below is **staged, not in `content/`**: Lean proofs
are in `lean/TopologyByExample/Wip/Sat*.lean` (each module was rebuilt by the coordinator with no errors,
warnings or `sorry`), records are under `staging/theory/sat-<parcel>/` and `staging/spaces/<id>/`, and each
parcel's hand-back is in `handbacks/`. Nothing here is published by the site.

## Staged

- **Theorem parcels T-A … T-Q** (all sixteen results files): implications, and two transfers (L).
- **Transfer parcels X1 (product), X2 (sum, wedge), X3 (closed/open extension, cone, cofinite point).**
- **Value parcels V1, V2, V3**: general theorems plus value files on recorded spaces
  (`staging/theory/sat-V*/spaces/<space-id>/`).
- **New spaces** (`staging/spaces/`): `khalimsky-omega-one-open`, `sequence-line-preimage-in-beta-d` (SJ);
  `fortissimo-two-to-c`, `menger-non-sigma-compact-real-set-size-d` (SE); `scott-power-set-omega-one` (SF);
  `levelled-finite-set-hull-coded-cylinder` (SQ); `line-with-doubled-rationals`, `rational-k-topology` (SK);
  `omega-times-omega-one-plus-infinity-point` (SD; its Lean turns off four style linters with `set_option`,
  to be cleaned up; four of its negative literals were not confirmed derived).

## To integrate (not started)

1. Move each `Wip/Sat*.lean` into the library (`Theorems/`, `Spaces/`), fix `lean:` names and each staged
   space's `lean.module`, add imports to `lean/TopologyByExample.lean`.
2. Promote records to `content/` (theorems, value files, `new_space.py --promote`). Hofmann–Lawson space:
   σ-compact, weakly locally compact, locally relatively compact and σ-locally compact are settled false;
   replace its `unknown` value files and remove those cells from
   `content/problems/dcpo-and-core-compact-main-questions.md`. Fix the sentence in
   `content/spaces/warsaw-circle/contractible.md` that says the space is not path connected.
3. Run the real generators (several parcels hand-wrote the generated checks because the machine was loaded:
   P, Q, X3, SQ, SF, V2, part of SK), full `lake build --wfail`, `lake lint`, `pytest`.
4. Confirm with the real derivation the corollaries the triage marked `follows_from`, and the cells workers
   reported as derived without running `remaining` (V2, V3 hand-backs list them).
5. Prose pass on every new record, then the independent check of its mathematics. No record cites a
   reference: classical attributions (Telgársky, Galvin, Chaber, Bing, Michael, Smirnov) are to be added as
   unverified citations for the owner, or left off.
6. Possibly redundant records to review: `compact-open-basis-kc-space-implies-t2`,
   `kc-space-locally-compact-implies-t2` (P), the two quasi-sober records of B once
   `quasi-sober-implies-well-filtered` (F) is in.

## Not done

- **Values**: closed topologist's sine curve (path components not open; three homology values); Warsaw circle
  (acyclic, not weakly locally contractible); uniform cone over the cocountable reals (embedded arc connected,
  hereditarily Lindelöf); butterfly space not σ-locally finite k-network (partial Lean:
  `parked/SatV2ButterflyUnfinished.lean.txt`), on which the two butterfly product witnesses wait;
  one-point compactification of ℓ² (local arc connectedness at infinity; note the triage matched it to
  `real-power`, which is ℝ^ℕ, not ℓ²; plan in `handbacks/X3.md`).
- **Spaces not reached** (briefs in `parcels/S*.md`): SA `countable-wedge-omega-one-plus-one`; SF `cantor-set-cofinite-arcs-x2` (partial Lean parked),
  `stone-cech-naturals-cofinite-arcs-x4`; SK `omega-one-doubled-limits`; all of SH (5), SI (6), SL (8),
  SM (3), SN (7): these workers were stopped minutes after starting; whatever they left is in `parked/`
  (unreviewed, does not necessarily build).
- A constructed space needs no record (`parked/spaces/doubled-rationals-indiscrete-pair` was staged by
  mistake as a space; its transfer theorem `product-indiscrete-collectionwise-hausdorff` is staged in sat-SK).

## Errors in the informal results found by formalisation

- ω₁ weakly infinite-dimensional: the results-file argument was wrong; repaired (V3).
- The rational K-topology was misdefined in the results note; defined directly (SK).
- Two results files say "closed extension" for the open extension (triage).

## Tooling

`python -m topology_by_example.sampling` (`docs/agents/tools.md`, "Random-row sampling") replaces the spike
kept in `../spike/` for the record. Next round: integrate this batch first (the new transfer theorems change
what the closure witnesses), then `sample`, read the transfer-gap report, `briefs`.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
