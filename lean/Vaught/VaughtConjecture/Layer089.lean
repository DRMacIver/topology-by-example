/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer037
public import VaughtConjecture.Layer076
public import VaughtConjecture.Layer081

/-!
# `VaughtConjecture.Layer089`

DAG-level consolidated bundle of 11 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.MixedDonor
section _Consolidated_001

/-! # Donor admissibility at a mixed index, and one coherent mixed incidence

The reviewer's tasks (2026-09-15): (1) grade the fresh cell by its actual grade and keep the
receiver's old labels literal in the whole labelling, the capped versions being the
controller's transformation target only; (2) classify where a smaller donor actually exists
at a mixed index, separating the top-grade case, the representative's membership in the
donor's lower domain, and the availability requirement; (3) construct one admissible mixed
incidence completely, with old-source transport, the fresh-source equation and locality at
the actual cap, checking clause 5 when the donor's grade is below `N`.

**(1) Actual grades, literal labels** (`installed_transformsTo_actual`): the donor's own exact
witness carries the installed row to the **literal** whole labelling — the receiver's labels on
old cells, the requested values on fresh cells — capped at the donor's value, with every fresh
cell graded by its actual grade `Y.grade c`.  The capped labels are the target of locality at
the controller; the labelling itself is literal.

**(2) Classification at a mixed index `(B ∪ {fresh}, j)`.**
* *Top grade.*  When `j` is the size of the whole index scope, every same-grade cell of the
  inventory with scope inside it is the index's own cell (`top_grade_only_self`): there is no
  same-grade requester, so availability toward it is satisfied by the cell itself and a mute
  reading is not excluded by availability.  In particular no old cell can serve as donor
  (`grade_le_card_of_scope_subset`: an old cell inside `B` has grade at most `|B| < j`).
* *A donor exists* at `(B, j)` exactly when `(B, j)` is a graded pair of the context's plan,
  by completeness (`exists_donor`).
* *The representative* enters the replacement formula only when it lies in the donor's lower
  domain, i.e. its scope is inside `B` and its grade at most `j` (`rep_below_iff`, the graded
  order unfolded), and the replacement reads it at the donor's grade only when its offset is
  below that grade (the hypothesis `rep_off_lt` of `MixedDonor`).

**(3) One coherent mixed incidence** (`MixedDonor`, data satisfying the classification
conditions: a donor cell with the representative below it, the representative's offset below
the donor's grade, the requested offset at most it, and the representative's label at most
the donor's).  Its row (`mixedSource`) reads every cell of the donor's lower domain as the
donor does (`mixedSource_old`, old-source transport) and reads the fresh cell as the
visibility replacement **at the donor's grade** of the donor's reading of the representative
(`mixedSource_fresh`, the fresh-source equation).  The donor's exact witness — suppressor
`gTop (grade donor)`, clause 5 unguarded up to the donor's grade — reads the fresh source back
as the requested value (`fresh_readback`: clause 5 at threshold the donor's grade, which is
exactly why the replacement is taken there and not at `N`), and carries the row to the
literal labelling capped at the donor (`mixed_transformsTo`, locality at the actual cap), the
requested value lying at or below the donor's value (`request_le_donor`).

Not here: coherence between the incidences chosen at different mixed indices, the mixed
cells' readings in the full controller's row, and any bountifulness test.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} (F : C.FullController)
  (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)

/-! ## (1) Actual grades and literal labels -/

section Actual

variable {Y : CellScheme (ι := Fin (n + 1)) Finset.univ}
  {Rp : Finset (Finset (Fin (C.m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj C.proj)) =
    Y.plan.image (Finset.image (onePointProj C.proj))}
  (hn : ∀ i : Cell C.p₀.scheme.scheme, ¬ C.p₀.scheme.scheme.scope i ⊆ Finset.univ.image C.proj)

/-- **The literal whole labelling** on the donor's carrier: the receiver's labels on old cells,
the requested values on fresh cells. -/
noncomputable def wholeLabel (readFresh : FreshReq Y → Fin reqs.length) :
    F.Old ⊕ FreshReq Y → ExtOrd :=
  Sum.elim (fun d => C.p₀.label d.1) (fun c => ofOrd reqs[(readFresh c).val].value)

/-- **Locality at the controller with actual grades and literal labels**: the donor's own exact
witness carries the installed row to the literal whole labelling capped at the donor's value,
each fresh cell graded by its actual grade. -/
theorem installed_transformsTo_actual (readFresh : FreshReq Y → Fin reqs.length)
    (mixedRead : OutsideIndex C.proj Rp → ExtOrd) (hfr : ∀ c : FreshReq Y, Y.grade c.1 ≤ C.N) :
    TransformsTo (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1)
        (fun c : FreshReq Y => Y.grade c.1))
      (Sum.elim
        (fun d => installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh mixedRead
          (oldPart (hR := hR) (hRA := hRA) (hRB := hRB) F hn d))
        (fun c : FreshReq Y => installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn
          readFresh mixedRead (freshPart (hR := hR) (hRA := hRA) (hRB := hRB) hn c (hfr c))))
      (fun x => min (wholeLabel F readFresh x) (C.p₀.label F.cell)) := by
  obtain ⟨τ, hτ, -, hread⟩ := F.exists_exact_witness
  apply hτ.transformsTo
  intro x
  rcases x with d | c
  · change min (C.p₀.label d.1) (C.p₀.label F.cell) =
      min (τ (installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh mixedRead
        (oldPart (hR := hR) (hRA := hRA) (hRB := hRB) F hn d)))
        (gTop C.N (C.p₀.scheme.scheme.grade d.1))
    rw [installedRow_old, gTop_of_le (F.grade_le d), min_top_right, hread]
  · change min (ofOrd reqs[(readFresh c).val].value) (C.p₀.label F.cell) =
      min (τ (installedRow (hR := hR) (hRA := hRA) (hRB := hRB) F hblocks hn readFresh mixedRead
        (freshPart (hR := hR) (hRA := hRA) (hRB := hRB) hn c (hfr c)))) (gTop C.N (Y.grade c.1))
    rw [installedRow_fresh, gTop_of_le (hfr c), min_top_right,
      min_eq_left (request_lt_donor F (readFresh c)).le]
    exact (F.orbit_readback hblocks hτ hread (readFresh c)).symm

/-! ## (2) Classification at a mixed index -/

/-- **Top grade: no same-grade requester.**  At a remaining index whose grade is the size of
its scope, every cell of the inventory of that grade with scope inside it is the index's own
cell. -/
theorem top_grade_only_self (b : OutsideIndex C.proj Rp) (htop : b.1.2 = b.1.1.card)
    (Sig : Cell (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB))
    (hs : (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).scope Sig ⊆ b.1.1)
    (hg : (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).grade Sig = b.1.2) :
    Sig = outsideCell b := by
  apply eq_outsideCell_of_cell_eq
  rw [cell_outsideCell]
  refine Prod.ext ?_ hg
  change (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).scope Sig = b.1.1
  refine Finset.eq_of_subset_of_card_le hs ?_
  rw [← htop, ← hg]
  exact (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).grade_le_card_scope Sig

end Actual

/-- An old cell inside a face has grade at most the face's size: no old donor at a top-grade
index. -/
theorem grade_le_card_of_scope_subset (o : Cell C.p₀.scheme.scheme) {B : Finset (Fin C.m)}
    (h : C.p₀.scheme.scheme.scope o ⊆ B) : C.p₀.scheme.scheme.grade o ≤ B.card :=
  (C.p₀.scheme.scheme.grade_le_card_scope o).trans (Finset.card_le_card h)

/-- **A donor exists** at `(B, j)` exactly when it is a graded pair of the context's plan
(completeness). -/
theorem exists_donor {B : Finset (Fin C.m)} {j : ℕ}
    (h : (B, j) ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan) :
    ∃ o : Cell C.p₀.scheme.scheme, C.p₀.scheme.scheme.cell o = (B, j) :=
  C.p₀.scheme.complete _ h

/-- **The representative lies in the donor's lower domain** iff its scope is inside the donor's
and its grade at most the donor's. -/
theorem rep_below_iff (o : Cell C.p₀.scheme.scheme) (μ : Ordinal.{0}) :
    GradedLe (C.p₀.scheme.scheme.cell (C.repBase μ)) (C.p₀.scheme.scheme.cell o) ↔
      C.p₀.scheme.scheme.scope (C.repBase μ) ⊆ C.p₀.scheme.scheme.scope o ∧
        C.p₀.scheme.scheme.grade (C.repBase μ) ≤ C.p₀.scheme.scheme.grade o :=
  Iff.rfl

/-! ## (3) One coherent mixed incidence -/

variable (C) in
/-- **A mixed donor for request `i`**: an old cell with the representative in its lower domain,
the representative's offset below the donor's grade, the requested offset at most it, and the
representative's label at most the donor's. -/
structure MixedDonor (i : Fin reqs.length) where
  /-- The donor cell. -/
  cell : Cell C.p₀.scheme.scheme
  /-- The representative lies in the donor's lower domain. -/
  rep_le : GradedLe (C.p₀.scheme.scheme.cell (C.repBase reqs[i.val].block))
    (C.p₀.scheme.scheme.cell cell)
  /-- The representative's offset is below the donor's grade. -/
  rep_off_lt : C.repOff reqs[i.val].block < C.p₀.scheme.scheme.grade cell
  /-- The requested offset is at most the donor's grade. -/
  offset_le : reqs[i.val].offset ≤ C.p₀.scheme.scheme.grade cell
  /-- The representative's label is at most the donor's. -/
  rep_le_label : C.p₀.label (C.repBase reqs[i.val].block) ≤ C.p₀.label cell

namespace MixedDonor

variable {i : Fin reqs.length} (D : C.MixedDonor i)

/-- The donor's lower domain. -/
abbrev Old := C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell D.cell)

/-- The donor itself in its lower domain. -/
def owner : D.Old := ⟨D.cell, GradedLe.refl _⟩

/-- The representative in the donor's lower domain. -/
def rep : D.Old := ⟨C.repBase reqs[i.val].block, D.rep_le⟩

/-- **The mixed row**: the donor's source at its lower domain, and at the fresh cell the
visibility replacement at the donor's grade of the donor's reading of the representative. -/
noncomputable def mixedSource : D.Old ⊕ Unit → ExtOrd :=
  Sum.elim (C.p₀.scheme.rows.E D.cell)
    (fun _ => extVisibilityReplace (C.p₀.scheme.rows.E D.cell D.rep)
      (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset)

/-- The literal labelling: the receiver's labels and the requested value. -/
noncomputable def whole : D.Old ⊕ Unit → ExtOrd :=
  Sum.elim (fun d => C.p₀.label d.1) (fun _ => ofOrd reqs[i.val].value)

/-- **Old-source transport**: the mixed row reads the donor's lower domain as the donor. -/
theorem mixedSource_old (d : D.Old) : D.mixedSource (Sum.inl d) = C.p₀.scheme.rows.E D.cell d :=
  rfl

/-- **The fresh-source equation** at the donor's grade. -/
theorem mixedSource_fresh :
    D.mixedSource (Sum.inr ()) = extVisibilityReplace (C.p₀.scheme.rows.E D.cell D.rep)
      (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset :=
  rfl

/-- The donor's exact witness on its own lower domain. -/
theorem exists_exact_witness :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (C.p₀.scheme.scheme.grade D.cell)) τ ∧
      (∀ x, τ x ≤ C.p₀.label D.cell) ∧
      (∀ d : D.Old, τ (C.p₀.scheme.rows.E D.cell d) =
        min (C.p₀.label d.1) (C.p₀.label D.cell)) :=
  exists_bounded_exact_capped_witness (c := D.owner) (p := fun d : D.Old => C.p₀.label d.1)
    (fun d => d.2.2) (C.p₀.respects.orderly D.cell).symm (C.p₀.respects.locality D.cell)

include hblocks in
/-- **Fresh readback at the donor's grade**: the donor's witness reads the fresh source as the
requested value.  Clause 5 is applied at threshold the donor's grade, where the suppressor is
`⊤`; at a threshold above the donor's grade it would be unavailable. -/
theorem fresh_readback {τ : ExtOrd → ExtOrd}
    (hτ : Witness (gTop (C.p₀.scheme.scheme.grade D.cell)) τ)
    (hread : ∀ d : D.Old, τ (C.p₀.scheme.rows.E D.cell d) =
      min (C.p₀.label d.1) (C.p₀.label D.cell)) :
    τ (D.mixedSource (Sum.inr ())) = ofOrd reqs[i.val].value := by
  have hr := List.getElem_mem i.isLt
  rw [mixedSource_fresh, hτ.clause5 _ (C.p₀.scheme.scheme.grade D.cell)
    (by rw [gTop_of_le le_rfl]; exact le_top) _ D.offset_le, hread]
  change extVisibilityReplace (min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label D.cell))
    (C.p₀.scheme.scheme.grade D.cell) reqs[i.val].offset = _
  rw [min_eq_left D.rep_le_label, C.rep_label _ hr]
  exact extVisibilityReplace_rep (hblocks _ hr) D.rep_off_lt

include hblocks in
/-- The requested value lies at or below the donor's label: the donor is at least the
representative, so at least its block, and is self-visible at its grade, which is at least the
requested offset. -/
theorem request_le_donor : ofOrd reqs[i.val].value ≤ C.p₀.label D.cell := by
  have hr := List.getElem_mem i.isLt
  have hrep := D.rep_le_label
  rw [C.rep_label _ hr] at hrep
  have hvis := (C.p₀.respects.orderly D.cell).symm
  rcases ExtOrd.cases (C.p₀.label D.cell) with h | h | ⟨L, h⟩
  · rw [h] at hrep; exact absurd hrep (not_ofOrd_le_bot _)
  · rw [h]; exact le_top
  · rw [h] at hrep hvis ⊢
    rw [ofOrd_le_ofOrd] at hrep ⊢
    have hfp : C.p₀.scheme.scheme.grade D.cell ≤ finitePart L := selfVis_ofOrd_iff.mp hvis
    have hlp : reqs[i.val].block ≤ limitPart L := by
      have key : limitPart (reqs[i.val].block + (C.repOff reqs[i.val].block : Ordinal)) =
          reqs[i.val].block := by
        have h := limitPart_limitPart_add_nat reqs[i.val].block (C.repOff reqs[i.val].block)
        rwa [hblocks _ hr] at h
      have := limitPart_mono hrep
      rwa [key] at this
    calc reqs[i.val].value = reqs[i.val].block + (reqs[i.val].offset : Ordinal) := rfl
      _ ≤ limitPart L + (reqs[i.val].offset : Ordinal) := add_le_add_left hlp _
      _ ≤ limitPart L + (finitePart L : Ordinal) :=
          add_le_add_right (Nat.cast_le.mpr (D.offset_le.trans hfp)) _
      _ = L := decomposition L

include hblocks in
/-- **Locality at the actual cap**: the donor's own witness carries the mixed row to the
literal labelling capped at the donor's value, the fresh cell graded by any grade at most the
donor's. -/
theorem mixed_transformsTo (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D.cell) :
    TransformsTo (Sum.elim (fun d : D.Old => C.p₀.scheme.scheme.grade d.1) (fun _ => g₀))
      D.mixedSource (fun x => min (D.whole x) (C.p₀.label D.cell)) := by
  obtain ⟨τ, hτ, -, hread⟩ := D.exists_exact_witness
  apply hτ.transformsTo
  intro x
  rcases x with d | u
  · change min (C.p₀.label d.1) (C.p₀.label D.cell) =
      min (τ (D.mixedSource (Sum.inl d))) (gTop (C.p₀.scheme.scheme.grade D.cell)
        (C.p₀.scheme.scheme.grade d.1))
    rw [mixedSource_old, gTop_of_le (show C.p₀.scheme.scheme.grade d.1 ≤
      C.p₀.scheme.scheme.grade D.cell from d.2.2), min_top_right, hread]
  · change min (ofOrd reqs[i.val].value) (C.p₀.label D.cell) =
      min (τ (D.mixedSource (Sum.inr ()))) (gTop (C.p₀.scheme.scheme.grade D.cell) g₀)
    rw [gTop_of_le hg₀, min_top_right, D.fresh_readback hblocks hτ hread,
      min_eq_left (D.request_le_donor hblocks)]

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.NestedDonors
section _Consolidated_002

/-! # Two nested mixed incidences, and the mute top-grade case

The reviewer's task (2026-09-15): construct two nested mixed incidences together; give the
upper row its actual reading at the lower mixed controller and prove the lower row transforms
to the upper row's capped restriction, including the fresh column and both owner occurrences;
derive the fresh-column agreement across the two donor grades from the actual reference
witness, without assuming it or composing transformations; separately test the top-grade mute
case against larger owners.

**Source pinning at any donor** (`MixedDonor.rep_source_code`): a donor's exact witness reads
its source at the representative as the representative's actual label, a proper value whose
finite part is the representative's offset, below the donor's grade; the invisible-image
argument then pins the source to a proper code with that finite part.  Hence the fresh source
is a code with the requested offset as finite part (`mixedSource_fresh_code`).

**The nested pair** (`lowerRow`, `upperRead`, `nested_transformsTo`).  For donors `D₁ ≤ D₂` in
the graded order, the lower row lives on the lower donor's lower domain with the fresh cell
and **its own owner occurrence** (the lower mixed cell, `none`), reading the owner as the
lower donor's diagonal.  The upper row reads each old cell as the upper donor does, the fresh
cell as its own fresh source, and **the lower mixed cell as the upper donor's reading of the
lower donor**.  The lower row transforms to the upper row capped at that reading.  The
witness is the upper donor's exact bounded witness at the lower donor (`FreeDiagonal`'s
normalization of the receiver's own consistency locality at the lower donor), used **once**:
old cells by its reading equation; the lower owner occurrence by the same equation at the
lower donor itself; the fresh column by clause 5 at the lower donor's grade (its suppressor is
`⊤` there) followed by the **cross-grade agreement**: the upper source at the representative
is pinned to a code with finite part below both grades, so its replacements at the two grades
coincide, and a case split on whether the upper donor reads the representative below or above
its reading of the lower donor closes the capped equation (`fresh_column_agree`).  No
transformation is composed and no agreement is assumed.

**The mute top-grade case** (`transformsTo_bot_source_iff`, `mute_incoming_iff`): a constantly
`⊥` lower row transforms to a capped reading iff that reading is `⊥` at the owner — so a mute
top-grade cell is consistent inside every larger owner **exactly when the larger owner reads it
as `⊥`**; the absence of a same-grade requester removed the availability obstruction, and this
is the remaining incoming locality, satisfiable but not free.

Not here: bottom-cap sections on the resulting small carrier.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## A constantly-`⊥` source transforms only to `⊥` -/

/-- A constantly-`⊥` source transforms to a labelling iff that labelling is `⊥`. -/
theorem transformsTo_bot_source_iff {D : Type*} (grade : D → ℕ) (q : D → ExtOrd) :
    TransformsTo grade (fun _ => (⊥ : ExtOrd)) q ↔ ∀ d, q d = ⊥ := by
  constructor
  · rintro ⟨g, σ, -, -, hσ, -, -, heq⟩ d
    rw [heq d, hσ]
    exact min_eq_left bot_le
  · intro h
    have := TransformsTo.to_bot (grade := grade) (fun _ => (⊥ : ExtOrd))
    convert this using 1
    funext d
    exact h d

/-- **The mute incoming locality**: a constantly-`⊥` lower row transforms to a reading capped
at a distinguished owner iff the reading is `⊥` at the owner. -/
theorem mute_incoming_iff {D : Type*} (grade : D → ℕ) (u : D → ExtOrd) (o : D) :
    TransformsTo grade (fun _ => (⊥ : ExtOrd)) (fun d => min (u d) (u o)) ↔ u o = ⊥ := by
  rw [transformsTo_bot_source_iff]
  constructor
  · intro h
    have := h o
    rwa [min_self] at this
  · intro h d
    rw [h]
    exact min_eq_right bot_le

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs}
  (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) {i : Fin reqs.length}

namespace MixedDonor

variable (D : C.MixedDonor i)

include hblocks in
/-- **Source pinning**: the donor's source at the representative is a proper code whose finite
part is the representative's offset. -/
theorem rep_source_code : ∃ b : ℕ, C.p₀.scheme.rows.E D.cell D.rep =
    ofOrd (Ordinal.omega0 * b + C.repOff reqs[i.val].block) := by
  obtain ⟨τ, hτ, -, hread⟩ := D.exists_exact_witness
  have hr := List.getElem_mem i.isLt
  have hrep : τ (C.p₀.scheme.rows.E D.cell D.rep) =
      ofOrd (reqs[i.val].block + C.repOff reqs[i.val].block) := by
    rw [hread]
    change min (C.p₀.label (C.repBase reqs[i.val].block)) (C.p₀.label D.cell) = _
    rw [min_eq_left D.rep_le_label, C.rep_label _ hr]
  rcases C.p₀.scheme.rows_coded D.cell D.rep with hb | ⟨b, j, -, hs⟩
  · rw [hb, hτ.bot] at hrep
    exact False.elim ((ofOrd_ne_bot _) hrep.symm)
  · have hout := finitePart_limitPart_add_nat reqs[i.val].block (C.repOff reqs[i.val].block)
    rw [hblocks _ hr] at hout
    have hfp := finitePart_eq_of_nonvisible_image
      (fun x k hk => hτ.clause5 x (C.p₀.scheme.scheme.grade D.cell)
        (by rw [gTop_of_le le_rfl]; exact le_top) k hk)
      (hs ▸ hrep) (by simpa only [hout] using D.rep_off_lt)
    rw [finitePart_mul_add, hout] at hfp
    exact ⟨b, by simpa only [hfp] using hs⟩

include hblocks in
/-- The fresh source is a code with the requested offset as finite part. -/
theorem mixedSource_fresh_code : ∃ b : ℕ, D.mixedSource (Sum.inr ()) =
    ofOrd (Ordinal.omega0 * b + reqs[i.val].offset) := by
  obtain ⟨b, hb⟩ := D.rep_source_code hblocks
  refine ⟨b, ?_⟩
  rw [mixedSource_fresh, hb, extVisibilityReplace_of_finitePart_lt
    (by simpa only [finitePart_mul_add] using D.rep_off_lt), limitPart_mul_add]

end MixedDonor

/-! ## Two nested incidences -/

section Nested

variable (D₁ D₂ : C.MixedDonor i)
  (hle : GradedLe (C.p₀.scheme.scheme.cell D₁.cell) (C.p₀.scheme.scheme.cell D₂.cell))

/-- The lower donor as an occurrence in the upper donor's lower domain. -/
def lowerIn : D₂.Old := ⟨D₁.cell, hle⟩

/-- An occurrence of the lower domain, lifted to the upper. -/
def liftOld (d : D₁.Old) : D₂.Old := ⟨d.1, d.2.trans hle⟩

/-- **The lower row with its owner occurrence** (`none`): the lower donor's diagonal at the owner,
the lower mixed row elsewhere. -/
noncomputable def lowerRow : Option (D₁.Old ⊕ Unit) → ExtOrd
  | none => C.p₀.scheme.rows.E D₁.cell D₁.owner
  | some x => D₁.mixedSource x

/-- **The upper row's reading on the lower carrier**: the upper donor's reading of each old
cell, the upper fresh source, and at the lower mixed cell the upper donor's reading of the
lower donor. -/
noncomputable def upperRead : Option (D₁.Old ⊕ Unit) → ExtOrd
  | none => C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)
  | some (Sum.inl d) => C.p₀.scheme.rows.E D₂.cell (liftOld D₁ D₂ hle d)
  | some (Sum.inr _) => D₂.mixedSource (Sum.inr ())

/-- The grades on the lower carrier: the lower mixed cell at the lower donor's grade, the fresh
cell at `g₀`. -/
def nestedGrade (g₀ : ℕ) : Option (D₁.Old ⊕ Unit) → ℕ
  | none => C.p₀.scheme.scheme.grade D₁.cell
  | some (Sum.inl d) => C.p₀.scheme.scheme.grade d.1
  | some (Sum.inr _) => g₀

theorem liftOld_rep : liftOld D₁ D₂ hle D₁.rep = D₂.rep := Subtype.ext rfl

theorem liftOld_owner : liftOld D₁ D₂ hle D₁.owner = lowerIn D₁ D₂ hle := Subtype.ext rfl

/-- The upper donor's reading of the lower donor is self-visible at the lower donor's grade. -/
theorem upper_at_lower_selfVis :
    SelfVis (C.p₀.scheme.scheme.grade D₁.cell)
      (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) :=
  (C.p₀.scheme.rows.orderly D₂.cell (lowerIn D₁ D₂ hle)).symm

/-- **The upper donor's exact bounded witness at the lower donor**: the receiver's own
consistency locality at the lower donor, normalized. -/
theorem exists_nested_witness :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop (C.p₀.scheme.scheme.grade D₁.cell)) τ ∧
      (∀ x, τ x ≤ C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) ∧
      (∀ d : D₁.Old, τ (C.p₀.scheme.rows.E D₁.cell d) =
        min (C.p₀.scheme.rows.E D₂.cell (liftOld D₁ D₂ hle d))
          (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle))) :=
  exists_bounded_exact_capped_witness (c := D₁.owner)
    (p := fun d : D₁.Old => C.p₀.scheme.rows.E D₂.cell (liftOld D₁ D₂ hle d))
    (fun d => d.2.2) (upper_at_lower_selfVis D₁ D₂ hle)
    ((C.p₀.scheme.consistent D₂.cell).locality (lowerIn D₁ D₂ hle))

include hblocks in
/-- **The cross-grade fresh-column agreement**: the replacement at the lower grade of the upper
reading of the representative capped at the upper reading of the lower donor equals the upper
fresh source capped there.  The upper source at the representative is a code with finite part
below both grades, so both replacements land on the same value; a case split on the cap
finishes. -/
theorem fresh_column_agree :
    extVisibilityReplace
      (min (C.p₀.scheme.rows.E D₂.cell D₂.rep) (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)))
      (C.p₀.scheme.scheme.grade D₁.cell) reqs[i.val].offset =
    min (D₂.mixedSource (Sum.inr ())) (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) := by
  obtain ⟨b, hb⟩ := D₂.rep_source_code hblocks
  have hb' : D₂.mixedSource (Sum.inr ()) =
      ofOrd (Ordinal.omega0 * b + reqs[i.val].offset) := by
    rw [MixedDonor.mixedSource_fresh, hb, extVisibilityReplace_of_finitePart_lt
      (by simpa only [finitePart_mul_add] using D₂.rep_off_lt), limitPart_mul_add]
  set L := C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle) with hL
  have hj' : C.repOff reqs[i.val].block < C.p₀.scheme.scheme.grade D₁.cell := D₁.rep_off_lt
  have hvis := upper_at_lower_selfVis D₁ D₂ hle
  rw [← hL] at hvis
  rcases ExtOrd.cases L with h0 | h0 | ⟨ℓ, h0⟩
  · rw [h0, min_bot_right, extVisibilityReplace_bot, min_bot_right]
  · exact absurd h0 ((C.p₀.scheme.rows_coded D₂.cell (lowerIn D₁ D₂ hle)).ne_top)
  · rw [h0] at hvis ⊢
    have hfp : C.p₀.scheme.scheme.grade D₁.cell ≤ finitePart ℓ := selfVis_ofOrd_iff.mp hvis
    rw [hb, hb']
    rcases le_or_gt (Ordinal.omega0 * b + (C.repOff reqs[i.val].block : Ordinal)) ℓ with hx | hx
    · -- the representative is read below the lower donor: both sides are the replaced code
      rw [min_eq_left (ofOrd_le_ofOrd.mpr hx), extVisibilityReplace_of_finitePart_lt
        (by simpa only [finitePart_mul_add] using hj'), limitPart_mul_add]
      have hlp : Ordinal.omega0 * b ≤ limitPart ℓ := by
        have := limitPart_mono hx
        rwa [limitPart_mul_add] at this
      refine (min_eq_left (ofOrd_le_ofOrd.mpr ?_)).symm
      calc Ordinal.omega0 * b + (reqs[i.val].offset : Ordinal)
          ≤ limitPart ℓ + (reqs[i.val].offset : Ordinal) := add_le_add_left hlp _
        _ ≤ limitPart ℓ + (finitePart ℓ : Ordinal) :=
            add_le_add_right (Nat.cast_le.mpr (D₁.offset_le.trans hfp)) _
        _ = ℓ := decomposition ℓ
    · -- the representative is read above the lower donor: the cap is below the code's block
      rw [min_eq_right (ofOrd_le_ofOrd.mpr hx.le), extVisibilityReplace_of_le_finitePart hfp]
      have hlp : limitPart ℓ < Ordinal.omega0 * b := by
        by_contra hcon
        have hcon' := not_lt.mp hcon
        have : Ordinal.omega0 * b + (C.repOff reqs[i.val].block : Ordinal) ≤ ℓ :=
          calc Ordinal.omega0 * b + (C.repOff reqs[i.val].block : Ordinal)
              ≤ limitPart ℓ + (finitePart ℓ : Ordinal) :=
                add_le_add hcon' (Nat.cast_le.mpr (hj'.le.trans hfp))
            _ = ℓ := decomposition ℓ
        exact absurd this (not_le.mpr hx)
      refine (min_eq_right (ofOrd_le_ofOrd.mpr ?_)).symm
      have hstep : limitPart ℓ + (finitePart ℓ : Ordinal) ≤ Ordinal.omega0 * b := by
        have := limitPart_add_nat_le_of_lt (α := ℓ)
          (β := Ordinal.omega0 * b + (reqs[i.val].offset : Ordinal))
          (by rwa [limitPart_mul_add]) (finitePart ℓ)
        rwa [limitPart_mul_add] at this
      calc ℓ = limitPart ℓ + (finitePart ℓ : Ordinal) := (decomposition ℓ).symm
        _ ≤ Ordinal.omega0 * b := hstep
        _ ≤ Ordinal.omega0 * b + (reqs[i.val].offset : Ordinal) := le_self_add

include hblocks in
/-- **The lower row transforms to the upper row's capped restriction** on its whole carrier —
old cells, the fresh column, and both owner occurrences — by the upper donor's exact witness at
the lower donor, used once. -/
theorem nested_transformsTo (g₀ : ℕ) (hg₀ : g₀ ≤ C.p₀.scheme.scheme.grade D₁.cell) :
    TransformsTo (nestedGrade D₁ g₀) (lowerRow D₁)
      (fun x => min (upperRead D₁ D₂ hle x) (upperRead D₁ D₂ hle none)) := by
  obtain ⟨τ, hτ, -, hread⟩ := exists_nested_witness D₁ D₂ hle
  apply hτ.transformsTo
  intro x
  rcases x with _ | d | u
  · change min (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle))
        (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) =
      min (τ (C.p₀.scheme.rows.E D₁.cell D₁.owner))
        (gTop (C.p₀.scheme.scheme.grade D₁.cell) (C.p₀.scheme.scheme.grade D₁.cell))
    rw [gTop_of_le le_rfl, min_top_right, hread, liftOld_owner]
  · change min (C.p₀.scheme.rows.E D₂.cell (liftOld D₁ D₂ hle d))
        (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) =
      min (τ (C.p₀.scheme.rows.E D₁.cell d))
        (gTop (C.p₀.scheme.scheme.grade D₁.cell) (C.p₀.scheme.scheme.grade d.1))
    rw [gTop_of_le (show C.p₀.scheme.scheme.grade d.1 ≤ C.p₀.scheme.scheme.grade D₁.cell from
      d.2.2), min_top_right, hread]
  · change min (D₂.mixedSource (Sum.inr ())) (C.p₀.scheme.rows.E D₂.cell (lowerIn D₁ D₂ hle)) =
      min (τ (D₁.mixedSource (Sum.inr ()))) (gTop (C.p₀.scheme.scheme.grade D₁.cell) g₀)
    rw [gTop_of_le hg₀, min_top_right, MixedDonor.mixedSource_fresh D₁,
      hτ.clause5 _ (C.p₀.scheme.scheme.grade D₁.cell)
        (by rw [gTop_of_le le_rfl]; exact le_top) _ D₁.offset_le, hread, liftOld_rep]
    exact (fresh_column_agree hblocks D₁ D₂ hle).symm

end Nested

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.DonorInventory
section _Consolidated_003

/-! # Classifying the remaining indices of the actual inventory for a donor-based domain

The reviewer's task (2026-09-15, V-C item 1): for each remaining mixed index of the actual
inventory, establish whether an admissible donor exists, whether a mute row is lawful, or
whether another construction is required — accounting for scopes missing the representative
and for the bottom readings larger owners owe mute cells — before assembling the complete
donor-based extension.  This module supplies the classification and the incidence facts each
bucket rests on; the assembly itself is not here.

**The buckets** at a remaining index `(B ∪ {fresh}, j)`, `B` its old face (`oldFace`):
* **Top**: `j` is the size of the whole scope.  No same-grade cell of the inventory lies
  inside it except itself (`top_grade_only_self`), so a mute row is lawful on its own lower
  set (`respectsBelow_bot`) and availability toward it needs nothing; the price is that every
  larger owner must read it as `⊥` (`mute_incoming_iff`).
* **Donor**: an old cell at `(B, j)` with the representative in its lower domain, offsets
  admissible, and the representative's label at most the donor's — an `IndexDonor`, a
  `MixedDonor` at exactly that index.  Its row is the donor's (`MixedDonor.mixedSource`); the
  incidence of an old cell below it is the receiver's **own consistency at the donor**
  (`old_to_donor_locality`: no recoding is involved), the incidence of the fresh cell is a
  one-cell transformation from the request's own source (`transformsTo_const_of_selfVis`),
  and nested donors are `nested_transformsTo`.
* **Other**: a same-grade old requester exists inside `B` (so a mute row is not lawful —
  `mute_unlawful_of_requester`), but no index donor is admissible: either no old cell sits at
  `(B, j)`, or the representative is outside every such cell's lower domain (a scope missing
  the representative), or an offset condition fails.  `DonorCovered` is the explicit
  restriction on the receiver context and request that this bucket is empty.

**Not here**: the assembled semantics and its consistency, coding and selected labelling.
`DonorCovered` is one necessary condition for it, not an assembly theorem: `Knight/DonorAudit.lean`
records the further obligations (the fresh requester, the grade-one rows, source-row
availability across upper donors).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## A one-cell transformation from any nonbottom source -/

/-- **Any nonbottom source reaches any label self-visible at the cell's grade** on a one-cell
family: the fresh cell's own row imposes no constraint on the reading a larger owner gives it,
beyond visibility. -/
theorem transformsTo_const_of_selfVis {k : ℕ} {e x : ExtOrd} (he : e ≠ ⊥) (hx : SelfVis k x) :
    TransformsTo (fun _ : Unit => k) (fun _ => e) (fun _ => x) := by
  by_cases hx0 : x = ⊥
  · subst hx0
    exact TransformsTo.to_bot _
  refine ⟨fun n => if n ≤ k then x else ⊥, fun y => if y = ⊥ then ⊥ else x,
    ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro m
    dsimp only
    split_ifs with h
    · exact (hx.mono h).symm
    · exact (extVisibilityReplace_bot _ _).symm
  · exact ite_eq_left rfl
  · intro y y' hyy'
    dsimp only
    by_cases hy : y = ⊥
    · rw [ite_eq_left hy]
      exact bot_le
    · have hy' : y' ≠ ⊥ := fun h => hy (le_antisymm (h ▸ hyy') bot_le)
      rw [ite_eq_right hy, ite_eq_right hy']
  · intro α kk hle i hi
    dsimp only at hle ⊢
    by_cases hα : α = ⊥
    · subst hα
      rw [extVisibilityReplace_bot, ite_eq_left rfl, extVisibilityReplace_bot]
    · rw [ite_eq_right hα] at hle
      have hkk : kk ≤ k := by
        by_contra hcon
        rw [ite_eq_right hcon] at hle
        exact hx0 (le_antisymm hle bot_le)
      have hα' : extVisibilityReplace α kk i ≠ ⊥ := by
        rcases ExtOrd.cases α with rfl | rfl | ⟨a, rfl⟩
        · exact absurd rfl hα
        · rw [extVisibilityReplace_top]
          exact top_ne_bot
        · rw [extVisibilityReplace_ofOrd]
          exact ofOrd_ne_bot _
      rw [ite_eq_right hα', ite_eq_right hα, evr_eq_self_of_selfVis (hx.mono hkk)]
  · intro u
    dsimp only
    rw [ite_eq_right he, ite_eq_left le_rfl, min_self]

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

/-! ## The old face of an index and the index donor -/

/-- The old face of a scope on the enlarged points: the old points it contains. -/
def oldFace (S : Finset (Fin (C.m + 1))) : Finset (Fin C.m) :=
  Finset.univ.filter fun x => Fin.castSucc x ∈ S

theorem mem_oldFace {S : Finset (Fin (C.m + 1))} {x : Fin C.m} :
    x ∈ oldFace (C := C) S ↔ Fin.castSucc x ∈ S := by
  simp [oldFace]

variable (C) in
/-- **An index donor**: a mixed donor sitting at exactly the old face and grade of a remaining
index. -/
structure IndexDonor (S : Finset (Fin (C.m + 1))) (j : ℕ) extends MixedDonor C i where
  /-- The donor sits at the old face of the index, at its grade. -/
  at_index : C.p₀.scheme.scheme.cell cell = (oldFace (C := C) S, j)

/-- **A same-grade old requester makes a mute row unlawful**: a nonbottom old cell of the
index's grade inside its old face must be dominated at the index under any respecting
labelling, so the index's cell cannot carry `⊥` there. -/
theorem mute_unlawful_of_requester {j : ℕ} (d : Cell C.p₀.scheme.scheme)
    (hne : C.p₀.label d ≠ ⊥) {q : Cell C.p₀.scheme.scheme → ExtOrd}
    (hq : q d = C.p₀.label d) (hmute : ∀ Xi, C.p₀.scheme.scheme.grade Xi = j →
      C.p₀.scheme.scheme.scope d ⊆ C.p₀.scheme.scheme.scope Xi → q Xi = ⊥)
    (Xi : Cell C.p₀.scheme.scheme) (hXi : C.p₀.scheme.scheme.grade Xi = j)
    (hs : C.p₀.scheme.scheme.scope d ⊆ C.p₀.scheme.scheme.scope Xi) :
    ¬ q d ≤ q Xi := by
  rw [hmute Xi hXi hs, hq]
  exact fun h => hne (le_antisymm h bot_le)

/-! ## The incidences a donor row rests on -/

/-- **Old-to-donor locality needs no recoding**: an old cell below the donor transforms to the
donor's row capped at its reading of that cell — the receiver's own consistency at the
donor. -/
theorem old_to_donor_locality (D : C.MixedDonor i) (d : D.Old) :
    TransformsTo (fun x : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell d.1) =>
        C.p₀.scheme.scheme.grade x.1)
      (C.p₀.scheme.rows.E d.1)
      (fun x => min (D.mixedSource (Sum.inl (CellScheme.below.incl d x)))
        (D.mixedSource (Sum.inl d))) :=
  (C.p₀.scheme.consistent D.cell).locality d

/-- **Fresh-to-donor locality**: the request's own source at the fresh cell transforms to the
donor row's fresh reading whenever that reading is self-visible at the fresh cell's grade. -/
theorem fresh_to_donor_locality (D : C.MixedDonor i) {e : ExtOrd} (he : e ≠ ⊥) {k : ℕ}
    (hx : SelfVis k (D.mixedSource (Sum.inr ()))) :
    TransformsTo (fun _ : Unit => k) (fun _ => e) (fun _ => D.mixedSource (Sum.inr ())) :=
  transformsTo_const_of_selfVis he hx

/-- The donor row's fresh reading is self-visible at every grade at most the requested offset:
it is a code with the requested offset as finite part. -/
theorem fresh_reading_selfVis (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) {k : ℕ} (hk : k ≤ reqs[i.val].offset) :
    SelfVis k (D.mixedSource (Sum.inr ())) := by
  obtain ⟨b, hb⟩ := D.mixedSource_fresh_code hblocks
  rw [hb, selfVis_ofOrd_iff, finitePart_mul_add]
  exact hk

/-! ## The explicit restriction -/

variable (C) in
/-- **Donor coverage**: every remaining index of the plan with a same-grade old requester inside
its old face admits an index donor — the explicit restriction on the receiver context and the
request under which a complete donor-based extension can be assembled.  Indices without a
same-grade requester may be mute (`top_grade_only_self` covers the top-grade ones). -/
def DonorCovered (Rp : Finset (Finset (Fin (C.m + 1)))) : Prop :=
  ∀ S ∈ Rp, ∀ j : ℕ, Fin.last C.m ∈ S →
    (∃ d : Cell C.p₀.scheme.scheme, C.p₀.scheme.scheme.grade d = j ∧
      C.p₀.scheme.scheme.scope d ⊆ oldFace (C := C) S ∧ C.p₀.label d ≠ ⊥) →
    Nonempty (C.IndexDonor (i := i) S j)

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.DonorAudit
section _Consolidated_004

/-! # Auditing the donor classification: fresh requesters, grade one, source-row availability

The reviewer's qualifications (2026-09-15) to the classification of `Knight/DonorInventory.lean`,
formalized before any assembly:

* **Fresh requesters.**  `DonorCovered` checks only nonbottom **old** requesters.  But the fresh
  cell is a nonbottom grade-one requester into **every** grade-one mixed index containing it:
  under any labelling satisfying availability on the inventory, the cell at such an index is
  nonbottom (`fresh_requester_forbids_mute`).  So a grade-one mixed index may never be mute,
  whether or not an old requester exists.
* **No grade-one donor.**  The mixed-donor rule replaces the representative's reading at the
  donor's grade and needs the representative's offset **below** that grade; but a proper
  representative's offset is at least its own grade, hence positive.  So every mixed donor has
  grade at least two (`two_le_grade_of_mixedDonor`): the rule cannot supply a grade-one mixed
  row, and the grade-one indices — which the fresh requester forbids to be mute — need
  **another low-row construction**.
* **Availability in source rows.**  Choosing a lower donor at `(B, j)` that dominates the
  representative's label does not make an upper donor's row read it above every requester into
  that index.  What receiver consistency gives is a witness **of the upper donor's own
  choosing**: some old cell at `(B, j)`, possibly a different one.  Fixing this under one upper
  donor is possible — choose the lower donor with the **maximal reading** under that upper
  donor's row among the cells at `(B, j)` (`exists_reading_maximal`), and then every requester is
  read at most it (`availability_of_reading_maximal`).  What is **not** supplied is one lower
  donor that is reading-maximal under **every** upper donor simultaneously; that is the
  obligation a donor selection must meet, and it is left open here.

Accordingly the earlier claim that the assembly is possible "exactly on covered contexts" is
withdrawn: coverage is one necessary condition among these, not an assembly theorem.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd

/-! ## The fresh requester -/

section Fresh

variable {m n : ℕ} {X : CellScheme (ι := Fin m) Finset.univ}
  {Y : CellScheme (ι := Fin (n + 1)) Finset.univ} {e : Fin n ↪ Fin m}
  {Rp : Finset (Finset (Fin (m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    X.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj e)) =
    Y.plan.image (Finset.image (onePointProj e))}

/-- **A nonbottom fresh cell forbids a mute cell at every mixed index of its grade containing
it**: availability lifts it to the unique cell at that index. -/
theorem fresh_requester_forbids_mute
    {q : Cell (requestInventory X Y e Rp hR hRA hRB) → ExtOrd}
    (hav : ∀ Sig Xi₀ : Cell (requestInventory X Y e Rp hR hRA hRB),
      (requestInventory X Y e Rp hR hRA hRB).scope Sig ⊆
        (requestInventory X Y e Rp hR hRA hRB).scope Xi₀ →
      (requestInventory X Y e Rp hR hRA hRB).grade Sig =
        (requestInventory X Y e Rp hR hRA hRB).grade Xi₀ →
      ∃ Xi, (requestInventory X Y e Rp hR hRA hRB).cell Xi =
        (requestInventory X Y e Rp hR hRA hRB).cell Xi₀ ∧ q Sig ≤ q Xi)
    (c : FreshReq Y) (hc : q (freshCell c) ≠ ⊥) (b : OutsideIndex e Rp)
    (hs : (Y.scope c.1).image (onePointProj e) ⊆ b.1.1) (hg : Y.grade c.1 = b.1.2) :
    q (outsideCell b) ≠ ⊥ := by
  obtain ⟨Xi, hXi, hle⟩ := hav (freshCell c) (outsideCell b)
    (by rw [scope_freshCell, scope_outsideCell]; exact hs)
    (by rw [grade_freshCell, grade_outsideCell]; exact hg)
  rw [eq_outsideCell_of_cell_eq hXi] at hle
  exact fun h => hc (le_antisymm (h ▸ hle) bot_le)

end Fresh

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

/-! ## No grade-one mixed donor -/

/-- **Every mixed donor has grade at least two**: the representative's offset is at least its own
grade (orderliness of a proper label), hence positive, and it must lie below the donor's
grade. -/
theorem two_le_grade_of_mixedDonor (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) : 2 ≤ C.p₀.scheme.scheme.grade D.cell := by
  have hr := List.getElem_mem i.isLt
  have h1 : C.p₀.scheme.scheme.grade (C.repBase reqs[i.val].block) ≤ C.repOff reqs[i.val].block :=
    C.rep_grade_le hr (hblocks _ hr)
  have h2 := C.p₀.scheme.scheme.grade_pos (C.repBase reqs[i.val].block)
  have h3 := D.rep_off_lt
  omega

/-- The mixed-donor rule supplies no grade-one row. -/
theorem no_grade_one_mixedDonor (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) : C.p₀.scheme.scheme.grade D.cell ≠ 1 := by
  have := two_le_grade_of_mixedDonor hblocks D
  omega

/-! ## Source-row availability under one upper donor -/

open Classical in
/-- The reading of a cell in the row of `Sig`, extended by `⊥` off the lower set. -/
noncomputable def readAt (Sig d : Cell C.p₀.scheme.scheme) : ExtOrd :=
  if h : GradedLe (C.p₀.scheme.scheme.cell d) (C.p₀.scheme.scheme.cell Sig)
  then C.p₀.scheme.rows.E Sig ⟨d, h⟩ else ⊥

theorem readAt_of_le {Sig d : Cell C.p₀.scheme.scheme}
    (h : GradedLe (C.p₀.scheme.scheme.cell d) (C.p₀.scheme.scheme.cell Sig)) :
    readAt (C := C) Sig d = C.p₀.scheme.rows.E Sig ⟨d, h⟩ := by
  unfold readAt
  rw [dite_eq_left h]

/-- The cells of the context at a graded index. -/
noncomputable def cellsAt (BJ : Finset (Fin C.m) × ℕ) : Finset (Cell C.p₀.scheme.scheme) :=
  Finset.univ.filter fun d => C.p₀.scheme.scheme.cell d = BJ

theorem mem_cellsAt {BJ : Finset (Fin C.m) × ℕ} {d : Cell C.p₀.scheme.scheme} :
    d ∈ cellsAt (C := C) BJ ↔ C.p₀.scheme.scheme.cell d = BJ := by
  unfold cellsAt
  rw [Finset.mem_filter]
  exact ⟨fun h => h.2, fun h => ⟨Finset.mem_univ _, h⟩⟩

/-- **A reading-maximal cell at an index exists** under any upper donor's row (the cells at an
index are finite; nonempty by completeness when the index is in the graded plan). -/
theorem exists_reading_maximal (Sig : Cell C.p₀.scheme.scheme) {BJ : Finset (Fin C.m) × ℕ}
    (hne : (cellsAt (C := C) BJ).Nonempty) :
    ∃ D' ∈ cellsAt (C := C) BJ, ∀ Xi ∈ cellsAt (C := C) BJ,
      readAt (C := C) Sig Xi ≤ readAt (C := C) Sig D' :=
  Finset.exists_max_image _ (readAt (C := C) Sig) hne

/-- **Availability of the upper row toward a reading-maximal lower donor**: every requester of
the index's grade with scope inside it, below the upper donor, is read at most the
reading-maximal cell at that index — by the receiver's own consistency at the upper donor,
whose witness at the index is then dominated by maximality.  Under one upper donor this is the
source-row availability the mixed row needs; across several upper donors the same lower cell
need not be maximal for each, which is the open obligation. -/
theorem availability_of_reading_maximal (Sig : Cell C.p₀.scheme.scheme)
    {BJ : Finset (Fin C.m) × ℕ} (hBJ : GradedLe BJ (C.p₀.scheme.scheme.cell Sig))
    {D' : Cell C.p₀.scheme.scheme} (hD' : D' ∈ cellsAt (C := C) BJ)
    (hmax : ∀ Xi ∈ cellsAt (C := C) BJ, readAt (C := C) Sig Xi ≤ readAt (C := C) Sig D')
    (d : Cell C.p₀.scheme.scheme)
    (hd : GradedLe (C.p₀.scheme.scheme.cell d) (C.p₀.scheme.scheme.cell Sig))
    (hs : C.p₀.scheme.scheme.scope d ⊆ BJ.1) (hg : C.p₀.scheme.scheme.grade d = BJ.2) :
    readAt (C := C) Sig d ≤ readAt (C := C) Sig D' := by
  have hD'cell := (mem_cellsAt (C := C)).mp hD'
  have hD'le : GradedLe (C.p₀.scheme.scheme.cell D') (C.p₀.scheme.scheme.cell Sig) := by
    rw [hD'cell]; exact hBJ
  obtain ⟨Xi, hXi, hle⟩ := (C.p₀.scheme.consistent Sig).availability ⟨d, hd⟩ ⟨D', hD'le⟩
    (by change C.p₀.scheme.scheme.scope d ⊆ C.p₀.scheme.scheme.scope D'
        rw [show C.p₀.scheme.scheme.scope D' = BJ.1 from congrArg Prod.fst hD'cell]
        exact hs)
    (by change C.p₀.scheme.scheme.grade d = C.p₀.scheme.scheme.grade D'
        rw [show C.p₀.scheme.scheme.grade D' = BJ.2 from congrArg Prod.snd hD'cell]
        exact hg)
  have hXimem : Xi.1 ∈ cellsAt (C := C) BJ := (mem_cellsAt (C := C)).mpr (hXi.trans hD'cell)
  calc readAt (C := C) Sig d = C.p₀.scheme.rows.E Sig ⟨d, hd⟩ := readAt_of_le hd
    _ ≤ C.p₀.scheme.rows.E Sig Xi := hle
    _ = readAt (C := C) Sig Xi.1 := (readAt_of_le Xi.2).symm
    _ ≤ readAt (C := C) Sig D' := hmax Xi.1 hXimem

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.ReferenceOrbitCompletion
section _Consolidated_005

/-! # A fixed owned donor row with independently prescribed fresh labels

The source-only cutoff and the new diagonal are chosen before any new labels or caps.
All old and fresh labels are kept literally in the completed vector; only its new owner
value is chosen. Locality reads that vector at the actual owner's cap.

This is a row completion, not a respecting labelling of an enlarged scheme. In particular,
availability may demand a larger owner value than the least cap used here. Such a lower
bound must be supplied as `b`; it is not dropped by the construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

namespace OrbitCap

variable {D I : Type*} {grade : D → ℕ} {newGrade : I → ℕ} {E : D → ExtOrd}
  {ref : I → D} {offset : I → ℕ} {K : ℕ} {p : D → ExtOrd} {y : I → ExtOrd} {c : D}

/-- At a fixed new owner, the owned row and its prefix have equivalent locality
for the chosen capped vector. The reverse direction uses literal restriction. -/
theorem owned_transforms_iff (hc : grade c = K) (hgrade : ∀ d, grade d ≤ K)
    (hnew : ∀ i, newGrade i ≤ K) {n : ℕ}
    (hcut : ∀ d, row E ref offset K d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    {U : ExtOrd} (hU : SelfVis K U) (hUH : U ≤ p c) :
    TransformsTo (FreeDiagonal.append (Sum.elim grade newGrade) K)
        (FreeDiagonal.append (row E ref offset K) (FreeDiagonal.source K n))
        (fun d => min (FreeDiagonal.append (labels p y) U d) U) ↔
      TransformsTo (Sum.elim grade newGrade) (row E ref offset K)
        (fun d => min (labels p y d) U) := by
  constructor
  · intro h
    exact h.reindex some
  · intro h
    let q : D ⊕ I → ExtOrd := fun d => min (labels p y d) U
    have howner : q (Sum.inl c) = U := min_eq_right hUH
    have hmax : ∀ d, Sum.elim grade newGrade d ≤ Sum.elim grade newGrade (Sum.inl c) := by
      intro d
      cases d with
      | inl d => simpa only [Sum.elim_inl, hc] using hgrade d
      | inr i => simpa only [Sum.elim_inl, Sum.elim_inr, hc] using hnew i
    have hh : TransformsTo (Sum.elim grade newGrade) (row E ref offset K)
        (fun d => min (q d) (q (Sum.inl c))) := by
      simpa only [howner, q, min_assoc, min_self] using h
    have hs := FreeDiagonal.transforms_append hmax
      (by change SelfVis (grade c) (q (Sum.inl c)); rw [hc, howner]; exact hU)
      hh hcut (hc.symm ▸ hU) (by rw [howner])
    change TransformsTo (FreeDiagonal.append (Sum.elim grade newGrade) (grade c))
      (FreeDiagonal.append (row E ref offset K) (FreeDiagonal.source (grade c) n))
      (FreeDiagonal.append (fun d => min (q d) (q (Sum.inl c))) U) at hs
    rw [hc] at hs
    convert hs using 1
    funext d
    cases d <;> simp only [FreeDiagonal.append, howner, q, min_assoc, min_self]

/-- Exact completion criterion at a genuine fresh diagonal, not a phantom cap.
The scalar test is necessary for all witnesses and sufficient by an explicit one. -/
theorem exists_owned_response_iff (hc : grade c = K) (hgrade : ∀ d, grade d ≤ K)
    (hnew : ∀ i, newGrade i ≤ K) (hoff : ∀ i, offset i ≤ K) {n : ℕ}
    (hcut : ∀ d, row E ref offset K d < ofOrd (Ordinal.omega0 * (n : Ordinal)))
    (hH : SelfVis K (p c))
    (hold : TransformsTo grade E (fun d => min (p d) (p c)))
    {V γ b : ExtOrd} (hV : SelfVis K V) :
    (∃ U, SelfVis K U ∧ U ≤ p c ∧ b ≤ U ∧ min U γ = min V γ ∧
      TransformsTo (FreeDiagonal.append (Sum.elim grade newGrade) K)
        (FreeDiagonal.append (row E ref offset K) (FreeDiagonal.source K n))
        (fun d => min (FreeDiagonal.append (labels p y) U d) U)) ↔
    requiredCap K V γ b ≤ p c ∧ min b γ ≤ min V γ ∧
      ∀ i, min (y i) (requiredCap K V γ b) =
        min (extVisibilityReplace (p (ref i)) K (offset i)) (requiredCap K V γ b) := by
  rw [← exists_response_at_receipt_iff hc hgrade hnew hoff hH hold hV]
  constructor <;> rintro ⟨U, hU, hUH, hbU, hr, ht⟩
  · exact ⟨U, hU, hUH, hbU, hr, (owned_transforms_iff hc hgrade hnew hcut hU hUH).mp ht⟩
  · exact ⟨U, hU, hUH, hbU, hr, (owned_transforms_iff hc hgrade hnew hcut hU hUH).mpr ht⟩

/-- If availability requires the old donor's full label, the minimal feasible
cap is that label. Lowering a controller cannot evade this requirement. -/
theorem requiredCap_of_domination {K : ℕ} {H γ : ExtOrd} (hH : SelfVis K H) :
    requiredCap K H γ H = H := by
  apply le_antisymm (requiredCap_le_old hH le_rfl)
  exact bound_le_requiredCap _ _ _ _

end OrbitCap

namespace ReferenceContext.FullController

variable {M : Type*} {α : LimitStage} {R : KnightRealization α M}
  {n : ℕ} {t : Fin n ↪ M} {reqs : List BlockRequest}
  {C : ReferenceContext R t reqs} (F : C.FullController)
  (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)

/-- A source-only choice for the actual reference row. Every later old input and
independent fresh prescription uses this same row and this same diagonal. -/
theorem exists_owned_completion_test (newGrade : Fin reqs.length → ℕ)
    (hgrade : ∀ i, newGrade i ≤ reqs[i.val].offset) :
    ∃ m : ℕ, 0 < m ∧
      (∀ d, IsCodedLabel C.N
        (FreeDiagonal.append (F.source hblocks) (FreeDiagonal.source C.N m) d)) ∧
      ∀ (p : F.Old → ExtOrd) (y : Fin reqs.length → ExtOrd),
        SelfVis C.N (p F.owner) →
        TransformsTo (fun d : F.Old => C.p₀.scheme.scheme.grade d.1)
          (C.p₀.scheme.rows.E F.cell) (fun d => min (p d) (p F.owner)) →
        ∀ V γ b, SelfVis C.N V →
          ((∃ U, SelfVis C.N U ∧ U ≤ p F.owner ∧ b ≤ U ∧ min U γ = min V γ ∧
            TransformsTo (FreeDiagonal.append
              (Sum.elim (fun d : F.Old => C.p₀.scheme.scheme.grade d.1) newGrade) C.N)
              (FreeDiagonal.append (F.source hblocks) (FreeDiagonal.source C.N m))
              (fun d => min (FreeDiagonal.append (Sum.elim p y) U d) U)) ↔
          OrbitCap.requiredCap C.N V γ b ≤ p F.owner ∧ min b γ ≤ min V γ ∧
            ∀ i, min (y i) (OrbitCap.requiredCap C.N V γ b) =
              min (extVisibilityReplace (p (F.reference hblocks i)) C.N reqs[i.val].offset)
                (OrbitCap.requiredCap C.N V γ b)) := by
  obtain ⟨m, hm, hcut⟩ := FreeDiagonal.exists_limit_above (F.source hblocks)
    (F.source_coded hblocks)
  refine ⟨m, hm, ?_, ?_⟩
  · rintro (_ | d)
    · exact FreeDiagonal.source_coded _ _
    · exact F.source_coded hblocks d
  · intro p y hp hloc V γ b hV
    exact OrbitCap.exists_owned_response_iff
      (grade := fun d : F.Old => C.p₀.scheme.scheme.grade d.1) (c := F.owner)
      (ref := F.reference hblocks) (offset := fun i => reqs[i.val].offset)
      F.grade_eq F.grade_le
      (fun i => (hgrade i).trans (C.offset_lt _ (List.getElem_mem i.isLt)).le)
      (fun i => (C.offset_lt _ (List.getElem_mem i.isLt)).le) hcut hp hloc hV

end ReferenceContext.FullController

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.SynchronizedOrbitCap
section _Consolidated_006

/-! # Synchronized highest-grade clipping for a donor-orbit row

Lowering only a new unique controller can violate availability from its retained
old donor. Here the highest old grade moves with the new controller. The old
semantics remain respected, every lower grade stays literal, and exact tests say
when the prescribed labels and the original external capped values survive.

The donor's original faithful witness still serves the orbit row at the new cap.
This constructs old-side respect, the new row's locality, and all old same-grade
incoming bounds. It does not construct the remaining mixed rows, their localities,
or a completion of an arbitrary old face. The initial old labelling is lawful.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OrbitCap

open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {BJ : Finset ι × ℕ}

/-- Clip only the highest grade of the actual lower domain. -/
noncomputable def synchronizedCap (U : ExtOrd) (p : D.below BJ → ExtOrd) :
    D.below BJ → ExtOrd := gradeTailCap (BJ.2 - 1) U p

theorem synchronizedCap_lower (p : D.below BJ → ExtOrd) (U : ExtOrd)
    (d : D.below BJ) (hd : D.grade d.1 < BJ.2) :
    synchronizedCap U p d = p d :=
  gradeTailCap_eq (by omega)

theorem synchronizedCap_highest (p : D.below BJ → ExtOrd) (U : ExtOrd)
    (d : D.below BJ) (hd : D.grade d.1 = BJ.2) :
    synchronizedCap U p d = min (p d) U := by
  have hp := D.grade_pos d.1
  simp only [synchronizedCap, gradeTailCap,
    ite_eq_right (show ¬ D.grade d.1 ≤ BJ.2 - 1 by omega)]

theorem synchronizedCap_respects {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) {U : ExtOrd} (hU : SelfVis BJ.2 U) :
    RespectsSemanticsBelow sem BJ (synchronizedCap U p) := hp.gradeTailCap _ hU

/-- The unchanged capped target is the reason the old witness can be reused. -/
theorem synchronizedCap_capped (p : D.below BJ → ExtOrd) (U : ExtOrd)
    (d : D.below BJ) : min (synchronizedCap U p d) U = min (p d) U :=
  gradeTailCap_capped p _ U d

/-- All old highest-grade requesters are now bounded by the new owner's label. -/
theorem synchronizedCap_incoming (p : D.below BJ → ExtOrd) (U : ExtOrd)
    (d : D.below BJ) (hd : D.grade d.1 = BJ.2) : synchronizedCap U p d ≤ U := by
  rw [synchronizedCap_highest p U d hd]
  exact min_le_right _ _

/-- Exact preservation of arbitrary occurrence-wise external caps. Their visibility
is not strengthened, and no common ambient completion is assumed. -/
theorem synchronizedCap_receipts_iff (p γ : D.below BJ → ExtOrd) (U : ExtOrd) :
    (∀ d, min (synchronizedCap U p d) (γ d) = min (p d) (γ d)) ↔
    ∀ d, D.grade d.1 = BJ.2 → min (p d) (γ d) ≤ U := by
  constructor
  · intro h d hd
    have he := h d
    rw [synchronizedCap_highest p U d hd, min_right_comm] at he
    exact min_eq_left_iff.mp he
  · intro h d
    rcases lt_or_eq_of_le d.2.2 with hd | hd
    · rw [synchronizedCap_lower p U d hd]
    · rw [synchronizedCap_highest p U d hd, min_right_comm, min_eq_left (h d hd)]

/-- Exact preservation of the prescribed occurrences, including auxiliaries. -/
theorem synchronizedCap_protected_iff (p : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) (U : ExtOrd) :
    (∀ d ∈ S, synchronizedCap U p d = p d) ↔
    ∀ d ∈ S, D.grade d.1 = BJ.2 → p d ≤ U := by
  constructor
  · intro h d hd hg
    have he := h d hd
    rw [synchronizedCap_highest p U d hg] at he
    exact min_eq_left_iff.mp he
  · intro h d hd
    rcases lt_or_eq_of_le d.2.2 with hg | hg
    · exact synchronizedCap_lower p U d hg
    · rw [synchronizedCap_highest p U d hg, min_eq_left (h d hd hg)]

/-- Finite lower bound contributed by the original external capped values and
the protected highest-grade labels. Lower grades impose no clipping bound. -/
noncomputable def preservationBound (p γ : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) : ExtOrd := by
  classical
  letI := Fintype.ofFinite (D.below BJ)
  exact Finset.univ.sup fun d => if D.grade d.1 = BJ.2 then
    max (min (p d) (γ d)) (if d ∈ S then p d else ⊥) else ⊥

theorem preservationBound_le_iff (p γ : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) (U : ExtOrd) :
    preservationBound p γ S ≤ U ↔
    (∀ d, min (synchronizedCap U p d) (γ d) = min (p d) (γ d)) ∧
    (∀ d ∈ S, synchronizedCap U p d = p d) := by
  classical
  let _ := Fintype.ofFinite (D.below BJ)
  rw [synchronizedCap_receipts_iff, synchronizedCap_protected_iff]
  simp only [preservationBound, Finset.sup_le_iff, Finset.mem_univ, true_implies]
  constructor
  · intro h
    constructor
    · intro d hd
      have hh := h d
      rw [ite_eq_left hd] at hh
      exact (max_le_iff.mp hh).1
    · intro d hd hg
      have hh := h d
      rw [ite_eq_left hg, ite_eq_left hd] at hh
      exact (max_le_iff.mp hh).2
  · rintro ⟨hr, hs⟩ d
    split_ifs with hg hd
    · exact max_le (hr d hg) (hs d hd hg)
    · exact max_le (hr d hg) bot_le
    · exact bot_le

section Row

variable {I : Type*} {newGrade : I → ℕ} {E : D.below BJ → ExtOrd}
  {ref : I → D.below BJ} {offset : I → ℕ} {p : D.below BJ → ExtOrd}
  {y : I → ExtOrd} {c : D.below BJ}

theorem synchronizedCap_target (p : D.below BJ → ExtOrd) (y : I → ExtOrd)
    (U : ExtOrd) :
    (fun d => min (labels (synchronizedCap U p) y d) U) =
    (fun d => min (labels p y d) U) := by
  funext d
  cases d with
  | inl d => exact synchronizedCap_capped p U d
  | inr i => rfl

/-- Reuse the donor's one faithful witness with the synchronized old labels.
The equations use the original reference labels; lower-grade references remain
literal, and the capped orbit equations are unchanged even at the highest grade. -/
theorem synchronizedCap_transforms (hc : D.grade c.1 = BJ.2)
    (hnew : ∀ i, newGrade i ≤ BJ.2) (hoff : ∀ i, offset i ≤ BJ.2)
    (hH : SelfVis BJ.2 (p c))
    (hold : TransformsTo (fun d : D.below BJ => D.grade d.1) E
      (fun d => min (p d) (p c)))
    {U : ExtOrd} (hU : SelfVis BJ.2 U) (hUH : U ≤ p c)
    (he : ∀ i, min (y i) U =
      min (extVisibilityReplace (p (ref i)) BJ.2 (offset i)) U) :
    TransformsTo (Sum.elim (fun d : D.below BJ => D.grade d.1) newGrade)
      (row E ref offset BJ.2) (fun d => min (labels (synchronizedCap U p) y d) U) := by
  have ht := transforms_of_equations (grade := fun d : D.below BJ => D.grade d.1)
    hc (fun d => d.2.2) hnew hoff hH hold hU hUH he
  refine transformsTo_congr rfl rfl ?_ ht
  funext d
  cases d with
  | inl d => exact (synchronizedCap_capped p U d).symm
  | inr i => rfl

/-- Joint local construction: the old semantics are respected, the new orbit row
has locality, and every old highest-grade requester lies below its new label.
The theorem supplies these obligations; it does not assume them of the output. -/
theorem synchronizedCap_local_package {sem : Semantics D}
    (hp : RespectsSemanticsBelow sem BJ p) (hc : D.grade c.1 = BJ.2)
    (hnew : ∀ i, newGrade i ≤ BJ.2) (hoff : ∀ i, offset i ≤ BJ.2)
    (hold : TransformsTo (fun d : D.below BJ => D.grade d.1) E
      (fun d => min (p d) (p c)))
    {U : ExtOrd} (hU : SelfVis BJ.2 U) (hUH : U ≤ p c)
    (he : ∀ i, min (y i) U =
      min (extVisibilityReplace (p (ref i)) BJ.2 (offset i)) U) :
    RespectsSemanticsBelow sem BJ (synchronizedCap U p) ∧
    TransformsTo (Sum.elim (fun d : D.below BJ => D.grade d.1) newGrade)
      (row E ref offset BJ.2) (fun d => min (labels (synchronizedCap U p) y d) U) ∧
    ∀ d : D.below BJ, D.grade d.1 = BJ.2 → synchronizedCap U p d ≤ U := by
  refine ⟨synchronizedCap_respects hp hU, ?_, synchronizedCap_incoming p U⟩
  exact synchronizedCap_transforms hc hnew hoff (hc ▸ (hp.orderly c).symm) hold hU hUH he

/-- Exact feasibility of this synchronized construction. The effective lower bound
includes every protected old label and every old capped value, as well as an explicit
additional bound `b` (for example, fresh highest-grade incoming requests). The ambient
new-owner value `V` and its external cap `δ` remain independent of the old donor.

When the right side holds, its displayed `requiredCap` is a witnessing cap. Failure
rules out this synchronized donor-row construction, not all possible scheme lifts. -/
theorem synchronizedCap_feasible_iff (hc : D.grade c.1 = BJ.2)
    (hnew : ∀ i, newGrade i ≤ BJ.2) (hoff : ∀ i, offset i ≤ BJ.2)
    (hH : SelfVis BJ.2 (p c))
    (hold : TransformsTo (fun d : D.below BJ => D.grade d.1) E
      (fun d => min (p d) (p c)))
    (γ : D.below BJ → ExtOrd) (S : Set (D.below BJ)) {V δ b : ExtOrd}
    (hV : SelfVis BJ.2 V) :
    (∃ U, SelfVis BJ.2 U ∧ U ≤ p c ∧ b ≤ U ∧ min U δ = min V δ ∧
      (∀ d, min (synchronizedCap U p d) (γ d) = min (p d) (γ d)) ∧
      (∀ d ∈ S, synchronizedCap U p d = p d) ∧
      TransformsTo (Sum.elim (fun d : D.below BJ => D.grade d.1) newGrade)
        (row E ref offset BJ.2) (fun d => min (labels (synchronizedCap U p) y d) U)) ↔
    let B := max b (preservationBound p γ S)
    let C := requiredCap BJ.2 V δ B
    C ≤ p c ∧ min B δ ≤ min V δ ∧
      ∀ i, min (y i) C = min (extVisibilityReplace (p (ref i)) BJ.2 (offset i)) C := by
  have hex := exists_response_at_receipt_iff
    (grade := fun d : D.below BJ => D.grade d.1) (c := c)
    (newGrade := newGrade) (ref := ref) (offset := offset) (y := y)
    (γ := δ) (b := max b (preservationBound p γ S))
    hc (fun d => d.2.2) hnew hoff hH hold hV
  refine Iff.trans ?_ hex
  constructor
  · rintro ⟨U, hU, hUH, hb, hr, hcaps, hface, ht⟩
    refine ⟨U, hU, hUH, max_le hb ((preservationBound_le_iff p γ S U).mpr
      ⟨hcaps, hface⟩), hr, ?_⟩
    simpa only [synchronizedCap_target] using ht
  · rintro ⟨U, hU, hUH, hb, hr, ht⟩
    obtain ⟨hcaps, hface⟩ := (preservationBound_le_iff p γ S U).mp
      ((max_le_iff.mp hb).2)
    refine ⟨U, hU, hUH, (max_le_iff.mp hb).1, hr, hcaps, hface, ?_⟩
    simpa only [synchronizedCap_target] using ht

end Row

/-- For an actual donor, its locality is obtained from old-side respect rather
than added as a future-row obligation. -/
theorem synchronizedCap_actual_donor {sem : Semantics D} (c : Cell D)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {I : Type*} (newGrade : I → ℕ) (ref : I → D.below (D.cell c)) (offset : I → ℕ)
    (hnew : ∀ i, newGrade i ≤ D.grade c) (hoff : ∀ i, offset i ≤ D.grade c)
    (y : I → ExtOrd) {U : ExtOrd} (hU : SelfVis (D.grade c) U)
    (hUH : U ≤ p ⟨c, GradedLe.refl _⟩)
    (he : ∀ i, min (y i) U =
      min (extVisibilityReplace (p (ref i)) (D.grade c) (offset i)) U) :
    RespectsSemanticsBelow sem (D.cell c) (synchronizedCap U p) ∧
    TransformsTo (Sum.elim (fun d : D.below (D.cell c) => D.grade d.1) newGrade)
      (row (sem.E c) ref offset (D.grade c))
      (fun d => min (labels (synchronizedCap U p) y d) U) ∧
    ∀ d : D.below (D.cell c), D.grade d.1 = D.grade c → synchronizedCap U p d ≤ U := by
  have hold : TransformsTo (fun d : D.below (D.cell c) => D.grade d.1)
      (sem.E c) (fun d => min (p d) (p ⟨c, GradedLe.refl _⟩)) := by
    refine transformsTo_congr rfl rfl ?_ (hp.locality ⟨c, GradedLe.refl _⟩)
    funext d
    exact congrArg (fun z => min (p z) (p ⟨c, GradedLe.refl _⟩)) (Subtype.ext rfl)
  exact synchronizedCap_local_package (c := ⟨c, GradedLe.refl _⟩) hp rfl
    hnew hoff hold hU hUH he

/-- Add the source-only coded diagonal to the actual donor construction. Its
locality uses the new owner's actual cap, not the old donor's original value. -/
theorem synchronizedCap_actual_owned {sem : Semantics D} (c : Cell D)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {I : Type*} (newGrade : I → ℕ) (ref : I → D.below (D.cell c)) (offset : I → ℕ)
    (hnew : ∀ i, newGrade i ≤ D.grade c) (hoff : ∀ i, offset i ≤ D.grade c)
    (y : I → ExtOrd) {U : ExtOrd} (hU : SelfVis (D.grade c) U)
    (hUH : U ≤ p ⟨c, GradedLe.refl _⟩)
    (he : ∀ i, min (y i) U =
      min (extVisibilityReplace (p (ref i)) (D.grade c) (offset i)) U)
    {n : ℕ} (hcut : ∀ d, row (sem.E c) ref offset (D.grade c) d <
      ofOrd (Ordinal.omega0 * (n : ℕ))) :
    TransformsTo
      (FreeDiagonal.append
        (Sum.elim (fun d : D.below (D.cell c) => D.grade d.1) newGrade) (D.grade c))
      (FreeDiagonal.append (row (sem.E c) ref offset (D.grade c))
        (FreeDiagonal.source (D.grade c) n))
      (fun d => min (FreeDiagonal.append (labels (synchronizedCap U p) y) U d) U) := by
  have hu : U ≤ synchronizedCap U p ⟨c, GradedLe.refl _⟩ := by
    exact le_of_eq ((min_eq_right hUH).symm.trans
      (synchronizedCap_highest p U (⟨c, GradedLe.refl _⟩ : D.below (D.cell c)) rfl).symm)
  apply (owned_transforms_iff
    (grade := fun d : D.below (D.cell c) => D.grade d.1)
    (c := ⟨c, GradedLe.refl _⟩) (p := synchronizedCap U p)
    rfl (fun d => d.2.2) hnew hcut hU hu).mpr
  exact (synchronizedCap_actual_donor c hp newGrade ref offset hnew hoff y hU hUH he).2.1

/-- Fresh highest-grade requesters must also fit under the new owner. Lower-grade
fresh labels remain independent; they need not lie below this cap. -/
theorem synchronizedCap_all_incoming {I : Type*} (newGrade : I → ℕ)
    (p : D.below BJ → ExtOrd) (y : I → ExtOrd) (U : ExtOrd)
    (hfresh : ∀ i, newGrade i = BJ.2 → y i ≤ U) :
    ∀ d, Sum.elim (fun d : D.below BJ => D.grade d.1) newGrade d = BJ.2 →
      labels (synchronizedCap U p) y d ≤ U := by
  intro d hd
  cases d with
  | inl d => exact synchronizedCap_incoming p U d hd
  | inr i => exact hfresh i hd

/-- If the old top-grade owner itself is protected, synchronization cannot lower
its cap. This separates fresh-face lifting from preserving an entire context. -/
theorem synchronizedCap_pinned {p : D.below BJ → ExtOrd} {U : ExtOrd}
    (c : D.below BJ) (hc : D.grade c.1 = BJ.2) (hUH : U ≤ p c)
    (hkeep : synchronizedCap U p c = p c) : U = p c := by
  rw [synchronizedCap_highest p U c hc, min_eq_right hUH] at hkeep
  exact hkeep

end VaughtConjecture.Knight.OrbitCap

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CoherentGradeCaps
section _Consolidated_007

/-! # One lawful grade-cap assignment for nested old domains

The respect proof below is adapted, with attribution, from V-C's
`GradeTwoCodedBountiful.lean` (`RespectsSemanticsBelow.gradeCap`, #457), read
at #460 head 27bea62. It is isolated here without importing the refuted tower.
No tower theorem or tower construction is used.

The new content specializes this operation to two independently visible caps,
preserves restrictions literally, and tests every protected label and external
capped value. Higher grades use the smaller cap; this is a sufficient coherent
class, not a necessity theorem about every possible lawful adjustment.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CoherentGradeCaps

open Transform Value ExtOrd AmalgamationPlan

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {BJ : Finset ι × ℕ}

noncomputable def clipped (g : ℕ → ExtOrd) (p : D.below BJ → ExtOrd)
    (d : D.below BJ) : ExtOrd := min (p d) (g (D.grade d.1))

/-- V-C's generic grade-cap argument, independent of its tower. -/
theorem respects {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (g : ℕ → ExtOrd)
    (ha : Antitone g) (hv : ∀ k, k ≤ BJ.2 → SelfVis k (g k)) :
    RespectsSemanticsBelow sem BJ (clipped g p) where
  orderly d := (selfVis_min (hp.orderly d).symm (hv _ d.2.2)).symm
  locality c := by
    have hmax : ∀ d : D.below (D.cell c.1), D.grade d.1 ≤ D.grade c.1 := fun d => d.2.2
    have ht := TransformsTo.capped hmax (hv (D.grade c.1) c.2.2) (hp.locality c)
    refine transformsTo_congr rfl rfl ?_ ht
    funext d
    change min (min (p (CellScheme.below.incl c d)) (p c)) (g (D.grade c.1)) =
      min (min (p (CellScheme.below.incl c d)) (g (D.grade d.1)))
        (min (p c) (g (D.grade c.1)))
    have hgd : g (D.grade c.1) ≤ g (D.grade d.1) := ha d.2.2
    rw [min_min_min_comm, min_eq_right hgd]
  availability c e hs hg := by
    obtain ⟨w, hw, hle⟩ := hp.availability c e hs hg
    refine ⟨w, hw, ?_⟩
    have hgrade : D.grade w.1 = D.grade c.1 := (congrArg Prod.snd hw).trans hg.symm
    change min (p c) (g (D.grade c.1)) ≤ min (p w) (g (D.grade w.1))
    rw [hgrade]
    exact min_le_min_right _ hle

/-- The same global grade-cap assignment gives identical labels on overlap;
restriction does not choose a second cap or a second old completion. -/
theorem restrict_eq {CI : Finset ι × ℕ} (h : GradedLe CI BJ)
    (g : ℕ → ExtOrd) (p : D.below BJ → ExtOrd) :
    (fun d => clipped g p (CellScheme.below.mono h d)) =
      clipped g (fun d => p (CellScheme.below.mono h d)) := rfl

/-- At any controller cap, all cells below it give the old capped target. -/
theorem at_cap (g : ℕ → ExtOrd) (ha : Antitone g) (p : D.below BJ → ExtOrd)
    (d : D.below BJ) {j : ℕ} (hd : D.grade d.1 ≤ j) :
    min (clipped g p d) (g j) = min (p d) (g j) := by
  change min (min (p d) (g (D.grade d.1))) (g j) = _
  rw [min_assoc, min_eq_right (ha hd)]

theorem receipts_iff (g : ℕ → ExtOrd) (p γ : D.below BJ → ExtOrd) :
    (∀ d, min (clipped g p d) (γ d) = min (p d) (γ d)) ↔
      ∀ d, min (p d) (γ d) ≤ g (D.grade d.1) := by
  simp only [clipped, min_right_comm (p _), min_eq_left_iff]

theorem protected_iff (g : ℕ → ExtOrd) (p : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) :
    (∀ d ∈ S, clipped g p d = p d) ↔ ∀ d ∈ S, p d ≤ g (D.grade d.1) := by
  simp only [clipped, min_eq_left_iff]

/-- Leave grades below j unchanged, cap grade j at U, and higher grades at V. -/
noncomputable def twoCaps (j : ℕ) (U V : ExtOrd) (k : ℕ) : ExtOrd :=
  if k < j then ⊤ else if k = j then U else V

theorem twoCaps_low (j : ℕ) (U V : ExtOrd) : twoCaps j U V j = U := by
  simp only [twoCaps, lt_self_iff_false, ↓reduceIte]

theorem twoCaps_high {j k : ℕ} (hjk : j < k) (U V : ExtOrd) : twoCaps j U V k = V := by
  simp only [twoCaps, ite_eq_right (show ¬ k < j by omega),
    ite_eq_right (show k ≠ j by omega)]

theorem twoCaps_antitone (j : ℕ) {U V : ExtOrd} (hVU : V ≤ U) :
    Antitone (twoCaps j U V) := by
  intro a b hab
  unfold twoCaps
  split_ifs <;> first | exact le_top | exact le_rfl | exact hVU | omega

theorem twoCaps_visible {j K : ℕ} {U V : ExtOrd}
    (hU : SelfVis j U) (hV : SelfVis K V) (k : ℕ) (hk : k ≤ K) :
    SelfVis k (twoCaps j U V k) := by
  unfold twoCaps
  split_ifs with hlt heq
  · exact extVisibilityReplace_top _ _
  · exact heq ▸ hU
  · exact hV.mono hk

/-- A single respecting old labelling serves both cap choices simultaneously.
In particular U need not be visible at the higher grade. -/
theorem twoCaps_respects {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (j : ℕ) {U V : ExtOrd}
    (hU : SelfVis j U) (hV : SelfVis BJ.2 V) (hVU : V ≤ U) :
    RespectsSemanticsBelow sem BJ (clipped (twoCaps j U V) p) :=
  respects hp _ (twoCaps_antitone j hVU) (twoCaps_visible hU hV)

theorem twoCaps_prefix (j : ℕ) (U V : ExtOrd) (p : D.below BJ → ExtOrd)
    (d : D.below BJ) (hd : D.grade d.1 < j) : clipped (twoCaps j U V) p d = p d := by
  simp only [clipped, twoCaps, ite_eq_left hd, min_top_right]

/-- Exact original-cap bounds for the two-grade adjustment, with every
intermediate higher-grade occurrence included on the V side. -/
theorem twoCaps_receipts_iff (j : ℕ) (U V : ExtOrd) (p γ : D.below BJ → ExtOrd) :
    (∀ d, min (clipped (twoCaps j U V) p d) (γ d) = min (p d) (γ d)) ↔
      (∀ d, D.grade d.1 = j → min (p d) (γ d) ≤ U) ∧
      (∀ d, j < D.grade d.1 → min (p d) (γ d) ≤ V) := by
  rw [receipts_iff]
  constructor
  · intro h
    exact ⟨fun d hd => by simpa only [hd, twoCaps_low] using h d,
      fun d hd => by simpa only [twoCaps_high hd] using h d⟩
  · rintro ⟨hl, hh⟩ d
    rcases lt_trichotomy (D.grade d.1) j with hd | hd | hd
    · simp only [twoCaps, ite_eq_left hd, le_top]
    · simpa only [hd, twoCaps_low] using hl d hd
    · simpa only [twoCaps_high hd] using hh d hd

/-- Exact literal preservation, including every protected auxiliary in the
higher-grade tail rather than just the two named controllers. -/
theorem twoCaps_protected_iff (j : ℕ) (U V : ExtOrd) (p : D.below BJ → ExtOrd)
    (S : Set (D.below BJ)) :
    (∀ d ∈ S, clipped (twoCaps j U V) p d = p d) ↔
      (∀ d ∈ S, D.grade d.1 = j → p d ≤ U) ∧
      (∀ d ∈ S, j < D.grade d.1 → p d ≤ V) := by
  rw [protected_iff]
  constructor
  · intro h
    exact ⟨fun d hd hg => by simpa only [hg, twoCaps_low] using h d hd,
      fun d hd hg => by simpa only [twoCaps_high hg] using h d hd⟩
  · rintro ⟨hl, hh⟩ d hd
    rcases lt_trichotomy (D.grade d.1) j with hg | hg | hg
    · simp only [twoCaps, ite_eq_left hg, le_top]
    · simpa only [hg, twoCaps_low] using hl d hd hg
    · simpa only [twoCaps_high hg] using hh d hd hg

/-- Any donor can use its cap from the common assignment. Every earlier
grade-cap adjustment below it is invisible at this cap. Thus the row witness
survives simultaneous clipping, not just a separately normalized local input. -/
theorem donor_orbit {sem : Semantics D} (c : Cell D)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (g : ℕ → ExtOrd) (ha : Antitone g) (hv : SelfVis (D.grade c) (g (D.grade c)))
    {I : Type*} (newGrade : I → ℕ) (ref : I → D.below (D.cell c)) (offset : I → ℕ)
    (hnew : ∀ i, newGrade i ≤ D.grade c) (hoff : ∀ i, offset i ≤ D.grade c)
    (y : I → ExtOrd) (hcut : g (D.grade c) ≤ p ⟨c, GradedLe.refl _⟩)
    (he : ∀ i, min (y i) (g (D.grade c)) =
      min (extVisibilityReplace (p (ref i)) (D.grade c) (offset i)) (g (D.grade c))) :
    TransformsTo (Sum.elim (fun d : D.below (D.cell c) => D.grade d.1) newGrade)
      (OrbitCap.row (sem.E c) ref offset (D.grade c))
      (fun d => min (OrbitCap.labels (clipped g p) y d) (g (D.grade c))) := by
  have ht := (OrbitCap.synchronizedCap_actual_donor c hp newGrade ref offset hnew hoff
    y hv hcut he).2.1
  refine transformsTo_congr rfl rfl ?_ ht
  funext d
  cases d with
  | inl d =>
    exact (OrbitCap.synchronizedCap_capped p (g (D.grade c)) d).trans
      (at_cap g ha p d d.2.2).symm
  | inr i => rfl

end VaughtConjecture.Knight.CoherentGradeCaps

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GradePrefixProjection
section _Consolidated_008

/-! # Lawful projection from lawful grade-capped prefixes

The raw vector need not be lawful or belong to a single admitted catalogue.
It suffices that its cap at each grade is lawful through that grade, with
antitone heights. The projected vector uses the height at each cell's own
grade. This is the finite semantic observation of new72 §5.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GradePrefixProjection
open Transform Value ExtOrd AmalgamationPlan
variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ} {ρ : Cell D → ExtOrd} {H : ℕ → ExtOrd}

/-- At an owner the projected locality target is exactly the target of its
lawful grade prefix; availability also stays within that single grade. -/
theorem respectsBelow (ha : Antitone H)
    (hp : ∀ j ≤ BJ.2, RespectsSemanticsBelow sem (BJ.1, j)
      (fun d => min (ρ d.1) (H j))) :
    RespectsSemanticsBelow sem BJ (fun d => min (ρ d.1) (H (D.grade d.1))) where
  orderly d := (hp (D.grade d.1) d.2.2).orderly ⟨d.1, d.2.1, le_rfl⟩
  locality c := by
    have ht := (hp (D.grade c.1) c.2.2).locality ⟨c.1, c.2.1, le_rfl⟩
    refine transformsTo_congr rfl rfl ?_ ht
    funext d
    change min (min (ρ d.1) (H (D.grade c.1))) (min (ρ c.1) (H (D.grade c.1))) =
      min (min (ρ d.1) (H (D.grade d.1))) (min (ρ c.1) (H (D.grade c.1)))
    have hdc : H (D.grade c.1) ≤ H (D.grade d.1) := ha d.2.2
    rw [min_min_min_comm, min_self, min_min_min_comm, min_eq_right hdc]
  availability c e hs hg := by
    obtain ⟨w, hw, hle⟩ := (hp (D.grade c.1) c.2.2).availability
      ⟨c.1, c.2.1, le_rfl⟩ ⟨e.1, e.2.1, hg.symm.le⟩ hs hg
    refine ⟨⟨w.1, w.2.1, w.2.2.trans c.2.2⟩, hw, ?_⟩
    have hgrade : D.grade w.1 = D.grade c.1 := (congrArg Prod.snd hw).trans hg.symm
    change min (ρ c.1) (H (D.grade c.1)) ≤ min (ρ w.1) (H (D.grade w.1))
    rw [hgrade]
    exact hle

/-- The whole-scheme form needs only its finite height bound. It assumes no
visibility of the raw heights beyond what the lawful prefixes already supply. -/
theorem respects {K : ℕ} (hK : ∀ d : Cell D, D.grade d ≤ K) (ha : Antitone H)
    (hp : ∀ j ≤ K, RespectsSemanticsBelow sem (A, j) (fun d => min (ρ d.1) (H j))) :
    RespectsSemantics sem (fun d => min (ρ d) (H (D.grade d))) :=
  (respectsBelow (BJ := (A, K)) ha hp).toRespects fun d =>
    ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hK d⟩

/-- The complete original-coordinate cap is retained precisely when its
reading lies below the coordinate's projected height. -/
theorem cap_receipts_iff (γ : ExtOrd) :
    (∀ d : D.below BJ, min (min (ρ d.1) (H (D.grade d.1))) γ = min (ρ d.1) γ) ↔
      ∀ d : D.below BJ, min (ρ d.1) γ ≤ H (D.grade d.1) := by
  simp only [min_right_comm (ρ _), min_eq_left_iff]

end VaughtConjecture.Knight.GradePrefixProjection

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.LocalCapBounds
section _Consolidated_009

/-! # Local target bounds instead of globally decreasing caps

Antitonicity of the grade caps is sufficient but unnecessary. To reuse each
old controller's capped witness, the exact condition is that every old capped
target below that controller fit under the occurrence's own grade cap.
Availability uses the same old witnesses because the cap is constant on a
grade. No transformation is composed and no new-controller witness is assumed.

The condition is necessary and sufficient for equality of these capped
targets, not for semantic locality by some other witness. This module does
not choose caps, build fresh rows, or prove arbitrary-face completion.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CoherentGradeCaps

open Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {F : Finset ι} {D : CellScheme F}
  {BJ : Finset ι × ℕ}

private theorem capped_target_iff (x y u v : ExtOrd) :
    min (min x u) (min y v) = min x (min y v) ↔ min x (min y v) ≤ u := by
  have he : min (min x u) (min y v) = min (min x (min y v)) u := by ac_rfl
  rw [he, min_eq_left_iff]

/-- These are inequalities on the actual old occurrences, at the actual
clipped controller value, rather than comparisons of the caps alone. -/
def LocalBounds (p : D.below BJ → ExtOrd) (g : ℕ → ExtOrd) : Prop :=
  ∀ (c : D.below BJ) (d : D.below (D.cell c.1)),
    min (p (CellScheme.below.incl c d)) (min (p c) (g (D.grade c.1))) ≤ g (D.grade d.1)

theorem localBounds_iff (p : D.below BJ → ExtOrd) (g : ℕ → ExtOrd) :
    LocalBounds p g ↔ ∀ (c : D.below BJ) (d : D.below (D.cell c.1)),
      min (clipped g p (CellScheme.below.incl c d)) (clipped g p c) =
        min (min (p (CellScheme.below.incl c d)) (p c)) (g (D.grade c.1)) := by
  constructor
  · intro h c d
    exact ((capped_target_iff _ _ _ _).mpr (h c d)).trans (min_assoc _ _ _).symm
  · intro h c d
    exact (capped_target_iff _ _ _ _).mp ((h c d).trans (min_assoc _ _ _))

/-- The usual global antitonicity is one sufficient way to obtain the bounds. -/
theorem localBounds_of_antitone (p : D.below BJ → ExtOrd) {g : ℕ → ExtOrd}
    (ha : Antitone g) : LocalBounds p g := by
  intro c d
  exact (min_le_right _ _).trans ((min_le_right _ _).trans (ha d.2.2))

/-- In particular, a fully protected old labelling need not satisfy a global
order between donor labels at different grades. -/
theorem localBounds_of_labels_le (p : D.below BJ → ExtOrd) (g : ℕ → ExtOrd)
    (h : ∀ d, p d ≤ g (D.grade d.1)) : LocalBounds p g := by
  intro c d
  exact (min_le_left _ _).trans (h (CellScheme.below.incl c d))

/-- Construct respect directly from the exact target bounds. The cap lemma
is used once at each old controller; availability retains its actual witness. -/
theorem respects_of_localBounds {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (g : ℕ → ExtOrd)
    (hv : ∀ k ≤ BJ.2, SelfVis k (g k)) (hb : LocalBounds p g) :
    RespectsSemanticsBelow sem BJ (clipped g p) where
  orderly d := (selfVis_min (hp.orderly d).symm (hv _ d.2.2)).symm
  locality c := by
    have ht := TransformsTo.capped (fun d : D.below (D.cell c.1) => d.2.2)
      (hv _ c.2.2) (hp.locality c)
    refine transformsTo_congr rfl rfl ?_ ht
    exact funext fun d => ((localBounds_iff p g).mp hb c d).symm
  availability c e hs hg := by
    obtain ⟨w, hw, hle⟩ := hp.availability c e hs hg
    refine ⟨w, hw, ?_⟩
    have hgrade : D.grade w.1 = D.grade c.1 := (congrArg Prod.snd hw).trans hg.symm
    change min (p c) (g (D.grade c.1)) ≤ min (p w) (g (D.grade w.1))
    rw [hgrade]
    exact min_le_min_right _ hle

/-- At a donor whose new cap is below its old label, the local bounds keep
its entire old target literal under that new cap, even for increasing caps. -/
theorem at_controller_cap (p : D.below BJ → ExtOrd) (g : ℕ → ExtOrd)
    (hb : LocalBounds p g) (c : D.below BJ)
    (hcut : g (D.grade c.1) ≤ p c) (d : D.below (D.cell c.1)) :
    min (clipped g p (CellScheme.below.incl c d)) (g (D.grade c.1)) =
      min (p (CellScheme.below.incl c d)) (g (D.grade c.1)) := by
  have he := (localBounds_iff p g).mp hb c d
  change min (clipped g p (CellScheme.below.incl c d)) (min (p c) (g (D.grade c.1))) = _
    at he
  rw [min_eq_right hcut, min_assoc, min_eq_right hcut] at he
  exact he

/-- The same relaxation also serves an actual donor's fresh orbit columns.
It reuses one old witness, not a composite transformation or a new search.
The carrier here is old occurrences plus requests, not a complete new scheme. -/
theorem donor_orbit_of_localBounds {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (g : ℕ → ExtOrd)
    (hb : LocalBounds p g) (c : D.below BJ)
    (hv : SelfVis (D.grade c.1) (g (D.grade c.1)))
    {I : Type*} (newGrade : I → ℕ) (ref : I → D.below (D.cell c.1)) (offset : I → ℕ)
    (hnew : ∀ i, newGrade i ≤ D.grade c.1) (hoff : ∀ i, offset i ≤ D.grade c.1)
    (y : I → ExtOrd) (hcut : g (D.grade c.1) ≤ p c)
    (he : ∀ i, min (y i) (g (D.grade c.1)) =
      min (extVisibilityReplace (p (CellScheme.below.incl c (ref i)))
        (D.grade c.1) (offset i)) (g (D.grade c.1))) :
    TransformsTo (Sum.elim (fun d : D.below (D.cell c.1) => D.grade d.1) newGrade)
      (OrbitCap.row (sem.E c.1) ref offset (D.grade c.1))
      (fun d => min (OrbitCap.labels
        (fun e => clipped g p (CellScheme.below.incl c e)) y d) (g (D.grade c.1))) := by
  let p₀ := fun d : D.below (D.cell c.1) => p (CellScheme.below.incl c d)
  have hcut₀ : g (D.grade c.1) ≤ p₀ ⟨c.1, GradedLe.refl _⟩ :=
    hcut.trans_eq (congrArg p (Subtype.ext rfl))
  have ht := (OrbitCap.synchronizedCap_actual_donor c.1 (hp.mono c.2)
    newGrade ref offset hnew hoff y hv hcut₀ he).2.1
  refine transformsTo_congr rfl rfl ?_ ht
  funext d
  cases d with
  | inl d =>
    exact (OrbitCap.synchronizedCap_capped p₀ (g (D.grade c.1)) d).trans
      (at_controller_cap p g hb c hcut d).symm
  | inr i => rfl

end VaughtConjecture.Knight.CoherentGradeCaps

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.DonorFamilyCoverage
section _Consolidated_010

/-! # Row-dependent donor families on actual lower domains

Availability may choose a different admissible donor for each upper row. For a
lawful row, an admissible family covers all requests exactly when it contains
a reading-maximal donor at every nonempty index. The maximizer belongs to the
family, not merely to the unfiltered set of old cells. All occurrences remain
distinct and witnesses stay in the actual lower domain.

Grade-wise clipping retains each covering witness. For unchanged source rows,
enlarging the admissible family retains coverage. Neither fact constructs new
rows or proves that the family admits the required fresh columns.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.DonorFamily

open Transform Value ExtOrd CoherentGradeCaps

variable {ι : Type*} [DecidableEq ι] {F : Finset ι} {D : CellScheme F}
  {BJ : Finset ι × ℕ}

/-- Restricted availability with a declared admissible pool. -/
def Covers (p : D.below BJ → ExtOrd) (admissible : D.below BJ → Prop) : Prop :=
  ∀ d t : D.below BJ, D.scope d.1 ⊆ D.scope t.1 → D.grade d.1 = D.grade t.1 →
    ∃ w : D.below BJ, D.cell w.1 = D.cell t.1 ∧ admissible w ∧ p d ≤ p w

theorem Covers.mono {p : D.below BJ → ExtOrd} {a b : D.below BJ → Prop}
    (h : Covers p a) (hab : ∀ d, a d → b d) : Covers p b := by
  intro d t hs hg
  obtain ⟨w, hw, ha, hle⟩ := h d t hs hg
  exact ⟨w, hw, hab w ha, hle⟩

theorem covers_all {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) : Covers p (fun _ => True) := by
  intro d t hs hg
  obtain ⟨w, hw, hle⟩ := hp.availability d t hs hg
  exact ⟨w, hw, trivial, hle⟩

/-- The chosen witness is unchanged, since requester and witness have equal
grade and hence are clipped by the same cap. No monotonicity of caps is needed. -/
theorem Covers.clipped {p : D.below BJ → ExtOrd} {a : D.below BJ → Prop}
    (h : Covers p a) (U : ℕ → ExtOrd) : Covers (CoherentGradeCaps.clipped U p) a := by
  intro d t hs hg
  obtain ⟨w, hw, ha, hle⟩ := h d t hs hg
  refine ⟨w, hw, ha, ?_⟩
  have he : D.grade w.1 = D.grade d.1 := (congrArg Prod.snd hw).trans hg.symm
  change min (p d) (U (D.grade d.1)) ≤ min (p w) (U (D.grade w.1))
  rw [he]
  exact min_le_min_right _ hle

/-- A maximum over all old donors exists separately for each row and index. -/
theorem exists_index_max (p : D.below BJ → ExtOrd) (t : D.below BJ) :
    ∃ w : D.below BJ, D.cell w.1 = D.cell t.1 ∧
      ∀ v : D.below BJ, D.cell v.1 = D.cell t.1 → p v ≤ p w := by
  classical
  let _ := Fintype.ofFinite (D.below BJ)
  let s := Finset.univ.filter fun w : D.below BJ => D.cell w.1 = D.cell t.1
  have ht : t ∈ s := by simp only [s, Finset.mem_filter, Finset.mem_univ, and_true]
  obtain ⟨w, hw, hmax⟩ := Finset.exists_max_image s p ⟨t, ht⟩
  refine ⟨w, (Finset.mem_filter.mp hw).2, ?_⟩
  intro v hv
  exact hmax v (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hv⟩)

/-- Exact admissibility test: every index has an admissible donor that reaches
the maximum over ALL its old donors. An arbitrary admissible maximum is not enough. -/
theorem covers_iff_maxima {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) (a : D.below BJ → Prop) :
    Covers p a ↔ ∀ t : D.below BJ, ∃ w : D.below BJ,
      D.cell w.1 = D.cell t.1 ∧ a w ∧
        ∀ v : D.below BJ, D.cell v.1 = D.cell t.1 → p v ≤ p w := by
  constructor
  · intro h t
    obtain ⟨v, hv, hmax⟩ := exists_index_max p t
    obtain ⟨w, hw, ha, hle⟩ := h v t
      (by exact (congrArg Prod.fst hv).le) (congrArg Prod.snd hv)
    exact ⟨w, hw, ha, fun u hu => (hmax u hu).trans hle⟩
  · intro h d t hs hg
    obtain ⟨v, hv, hle⟩ := hp.availability d t hs hg
    obtain ⟨w, hw, ha, hmax⟩ := h t
    exact ⟨w, hw, ha, hle.trans (hmax v hv)⟩

/-- Source-row coverage of a common pool, with row-dependent witnesses.
Only rows and occurrences in the specified actual lower domain are used. -/
def SourcesCovered (sem : Semantics D) (BJ : Finset ι × ℕ)
    (a : D.below BJ → Prop) : Prop :=
  ∀ c : D.below BJ, Covers (sem.E c.1) (fun d => a (CellScheme.below.incl c d))

theorem SourcesCovered.mono {sem : Semantics D} {a b : D.below BJ → Prop}
    (h : SourcesCovered sem BJ a) (hab : ∀ d, a d → b d) : SourcesCovered sem BJ b :=
  fun c => (h c).mono (fun d hd => hab (CellScheme.below.incl c d) hd)

theorem sourcesCovered_all {sem : Semantics D} (hc : sem.IsConsistent) :
    SourcesCovered sem BJ (fun _ => True) := fun c => covers_all (hc c.1)

/-- The exact source-family test quantifies a separate admissible maximizer
for each upper row and target index, not one maximizer for all upper rows. -/
theorem sourcesCovered_iff {sem : Semantics D} (hc : sem.IsConsistent)
    (a : D.below BJ → Prop) : SourcesCovered sem BJ a ↔
      ∀ (c : D.below BJ) (t : D.below (D.cell c.1)),
        ∃ w : D.below (D.cell c.1), D.cell w.1 = D.cell t.1 ∧
          a (CellScheme.below.incl c w) ∧
          ∀ v : D.below (D.cell c.1), D.cell v.1 = D.cell t.1 → sem.E c.1 v ≤ sem.E c.1 w := by
  constructor
  · exact fun h c => (covers_iff_maxima (hc c.1) _).mp (h c)
  · exact fun h c => (covers_iff_maxima (hc c.1) _).mpr (h c)

/-- At each old controller, some admissible coindexed donor is read at least
as high as its diagonal. The choice may depend on the controller. -/
def DiagonalCover (sem : Semantics D) (BJ : Finset ι × ℕ)
    (a : D.below BJ → Prop) : Prop :=
  ∀ c : D.below BJ, ∃ w : D.below (D.cell c.1), D.cell w.1 = D.cell c.1 ∧
    a (CellScheme.below.incl c w) ∧
      sem.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ sem.E c.1 w

/-- A finite diagonal test on the unchanged sources supplies family
availability for EVERY lawful labelling, not just for the selected display. -/
theorem covers_of_diagonal {sem : Semantics D} {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) {a : D.below BJ → Prop}
    (ha : DiagonalCover sem BJ a) : Covers p a := by
  intro d t hs hg
  obtain ⟨v, hv, hdv⟩ := hp.availability d t hs hg
  obtain ⟨w, hw, haw, hrow⟩ := ha v
  refine ⟨CellScheme.below.incl v w, hw.trans hv, haw, hdv.trans ?_⟩
  have hle := hp.capped_le_of_row_le v ⟨v.1, GradedLe.refl _⟩ w hrow
    (congrArg Prod.snd hw).le
  have he : CellScheme.below.incl v (⟨v.1, GradedLe.refl _⟩ : D.below (D.cell v.1)) = v :=
    Subtype.ext rfl
  rw [he, min_self] at hle
  exact hle.trans (min_le_left _ _)

/-- Consistency reduces all source-row requests to one diagonal test per old
controller. This does not require a common maximum across different rows. -/
theorem sourcesCovered_iff_diagonal {sem : Semantics D} (hc : sem.IsConsistent)
    (a : D.below BJ → Prop) : SourcesCovered sem BJ a ↔ DiagonalCover sem BJ a := by
  constructor
  · intro h c
    exact h c ⟨c.1, GradedLe.refl _⟩ ⟨c.1, GradedLe.refl _⟩
      (Finset.Subset.refl _) rfl
  · intro h c
    apply covers_of_diagonal (hc c.1)
    intro v
    obtain ⟨w, hw, ha, hrow⟩ := h (CellScheme.below.incl c v)
    exact ⟨w, hw, ha, hrow⟩

theorem SourcesCovered.covers {sem : Semantics D} (hc : sem.IsConsistent)
    {a : D.below BJ → Prop} (h : SourcesCovered sem BJ a)
    {p : D.below BJ → ExtOrd} (hp : RespectsSemanticsBelow sem BJ p) : Covers p a :=
  covers_of_diagonal hp ((sourcesCovered_iff_diagonal hc a).mp h)

/-- Only designated indices need an admissible copy; untouched indices may
retain every old witness. This does not demand donors at mute or unused indices. -/
def Targeted (needs : (Finset ι × ℕ) → Prop) (a : D.below BJ → Prop)
    (c : D.below BJ) : Prop := needs (D.cell c.1) → a c

theorem diagonal_targeted_iff {sem : Semantics D} (needs : (Finset ι × ℕ) → Prop)
    (a : D.below BJ → Prop) : DiagonalCover sem BJ (Targeted needs a) ↔
      ∀ c : D.below BJ, needs (D.cell c.1) →
        ∃ w : D.below (D.cell c.1), D.cell w.1 = D.cell c.1 ∧
          a (CellScheme.below.incl c w) ∧
            sem.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ sem.E c.1 w := by
  constructor
  · intro h c hn
    obtain ⟨w, hw, ha, hr⟩ := h c
    exact ⟨w, hw, ha (hw.symm ▸ hn), hr⟩
  · intro h c
    classical
    by_cases hn : needs (D.cell c.1)
    · obtain ⟨w, hw, ha, hr⟩ := h c hn
      exact ⟨w, hw, fun _ => ha, hr⟩
    · exact ⟨⟨c.1, GradedLe.refl _⟩, rfl, fun hh => False.elim (hn hh), le_rfl⟩

end VaughtConjecture.Knight.DonorFamily

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.AdmissibleDonors
section _Consolidated_011

/-! # Admissible donors and the diagonal-coverage condition

The reviewer's task (2026-09-15, item 1): reuse the row-dependent coverage criterion
(`DonorFamilyCoverage`, ported) rather than reproving finite maximization; define admissibility
of a donor cell from the actual scope, representative, offset, fresh-source and cap
requirements; at the smallest supported mixed-index configuration prove the diagonal-coverage
condition or identify a controller whose diagonal cannot be covered; keep witnesses
row-dependent; transport successful old-source coverage to the actual copied occurrences,
keeping fresh-requester availability separate.

**Admissibility** (`Admissible`).  An old cell `o` is admissible for request `i` at fresh grade
`g₀` when the representative's scope lies in `o`'s and its grade at most `o`'s (the actual
scope and representative), the representative's offset is below `o`'s grade and the requested
offset at most it (offset), the representative's label is at most `o`'s (cap), and the fresh
source `o` would carry — the visibility replacement at `o`'s grade of `o`'s reading of the
representative — is compatible with every same-grade old reading of `o`'s row: an old cell of
grade `g₀` read with the very same source must carry, capped at `o`, the same output as the
requested value (the reviewer's correction: equal sources are forbidden only when the required
same-grade capped outputs differ).  The last clause is not an extra assumption: every mixed
donor satisfies it, because the donor's own exact witness reads that source as the requested
value (`MixedDonor.fresh_compat`).  Hence `Admissible` is exactly "cell of a `MixedDonor`"
(`admissible_iff`), and admissible cells have grade at least two.

**Coverage.**  The pool at an index is the admissible cells below it (`pool`).  The reviewer's
diagonal test then reads: at every old controller `c` below the index, an admissible cell at
`c`'s own index is read by `c` at least as high as `c` reads itself.

* `diagonalCover_of_admissible`: where every controller at a needed index is itself admissible,
  the condition holds with the row-dependent witness `c` itself.
* `not_covered_of_grade_one`, `not_covered_of_scope`, `not_covered_of_reading_below`: three
  kinds of controller whose diagonal no admissible family covers — a grade-one controller
  (no admissible cell has grade one), a controller whose scope misses the representative's
  scope (no admissible cell shares its index), and a non-admissible controller reading every
  admissible coindexed cell strictly below its own diagonal.
* **The smallest configuration** — one mixed donor `D` and its lower domain: the donor's own
  face carries a grade-one controller (`MixedDonor.exists_grade_one_below`, by completeness), so
  the unrestricted family never covers the donor's lower domain
  (`MixedDonor.not_diagonalCover_pool`).  Coverage must be targeted away from such indices; the
  grade-one mixed cells are served by the recoded mixed rows, not by donors (`LowLayerTests`).
* `diagonalCover_targeted_iff`: after targeting the indices where admissibility is geometrically
  possible (`IndexAdmissible`), the residual condition is exact and finite: every controller
  there whose label is below the representative's must read some coindexed cell of label at
  least the representative's at least as high as its own diagonal.  This is a condition on the
  receiver's rows; it is neither proved nor refuted here for all contexts.

**Transport** (`MixedDonor.covers_castAdd`).  Successful coverage of the donor's old lower
domain transports to the copied occurrences in the request inventory: for copied old requester
and target of equal grade with nested scopes, an admissible copied cell at the target's index
is read at least as high by the donor's mixed row.  Only the copied old cells are covered; the
fresh requester's availability toward the mixed indices is a separate obligation, not
addressed by this transport.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open AmalgamationPlan CellScheme Transform Value ExtOrd DonorFamily

namespace ReferenceContext

universe w

variable {M : Type w} {α : LimitStage} {R : KnightRealization α M} {n : ℕ} {t : Fin n ↪ M}
  {reqs : List BlockRequest} {C : ReferenceContext R t reqs} {i : Fin reqs.length}

/-! ## Admissibility -/

variable (C i) in
/-- **An admissible donor cell** for request `i`, fresh cell of grade `g₀`: the actual scope,
representative, offset, cap and fresh-source requirements. -/
structure Admissible (g₀ : ℕ) (o : Cell C.p₀.scheme.scheme) : Prop where
  /-- The representative's scope lies in the cell's. -/
  scope_rep : C.p₀.scheme.scheme.scope (C.repBase reqs[i.val].block) ⊆ C.p₀.scheme.scheme.scope o
  /-- The representative's grade is at most the cell's. -/
  grade_rep : C.p₀.scheme.scheme.grade (C.repBase reqs[i.val].block) ≤ C.p₀.scheme.scheme.grade o
  /-- The representative's offset is below the cell's grade. -/
  rep_off_lt : C.repOff reqs[i.val].block < C.p₀.scheme.scheme.grade o
  /-- The requested offset is at most the cell's grade. -/
  offset_le : reqs[i.val].offset ≤ C.p₀.scheme.scheme.grade o
  /-- The representative's label is at most the cell's (the cap requirement). -/
  rep_le_label : C.p₀.label (C.repBase reqs[i.val].block) ≤ C.p₀.label o
  /-- The fresh source is compatible with every same-grade old reading: an old cell of the
  fresh grade read with the same source carries the requested value's capped output. -/
  fresh_compat : ∀ d : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell o),
    C.p₀.scheme.scheme.grade d.1 = g₀ →
    C.p₀.scheme.rows.E o d = extVisibilityReplace
      (C.p₀.scheme.rows.E o ⟨C.repBase reqs[i.val].block, ⟨scope_rep, grade_rep⟩⟩)
      (C.p₀.scheme.scheme.grade o) reqs[i.val].offset →
    min (C.p₀.label d.1) (C.p₀.label o) = min (ofOrd reqs[i.val].value) (C.p₀.label o)

/-- An admissible cell is a mixed donor. -/
def Admissible.toMixedDonor {g₀ : ℕ} {o : Cell C.p₀.scheme.scheme} (h : C.Admissible i g₀ o) :
    C.MixedDonor i :=
  ⟨o, ⟨h.scope_rep, h.grade_rep⟩, h.rep_off_lt, h.offset_le, h.rep_le_label⟩

theorem Admissible.toMixedDonor_cell {g₀ : ℕ} {o : Cell C.p₀.scheme.scheme}
    (h : C.Admissible i g₀ o) : h.toMixedDonor.cell = o :=
  rfl

/-- **The fresh source is compatible with every old reading of the donor's row**: a cell read
with the fresh source carries, capped at the donor, exactly the requested value — the donor's
own exact witness reads that source as the request.  No grade condition is needed. -/
theorem MixedDonor.fresh_compat (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) (d : D.Old)
    (hsrc : C.p₀.scheme.rows.E D.cell d = D.mixedSource (Sum.inr ())) :
    min (C.p₀.label d.1) (C.p₀.label D.cell) =
      min (ofOrd reqs[i.val].value) (C.p₀.label D.cell) := by
  obtain ⟨τ, hτ, -, hread⟩ := D.exists_exact_witness
  rw [← hread d, hsrc, D.fresh_readback hblocks hτ hread, min_eq_left (D.request_le_donor hblocks)]

/-- **Every mixed donor is admissible** at every fresh grade. -/
theorem MixedDonor.admissible (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block)
    (D : C.MixedDonor i) (g₀ : ℕ) : C.Admissible i g₀ D.cell where
  scope_rep := D.rep_le.1
  grade_rep := D.rep_le.2
  rep_off_lt := D.rep_off_lt
  offset_le := D.offset_le
  rep_le_label := D.rep_le_label
  fresh_compat d _ hsrc := D.fresh_compat hblocks d hsrc

/-- **Admissibility is exactly being a mixed donor's cell.** -/
theorem admissible_iff (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    (o : Cell C.p₀.scheme.scheme) :
    C.Admissible i g₀ o ↔ ∃ D : C.MixedDonor i, D.cell = o :=
  ⟨fun h => ⟨h.toMixedDonor, rfl⟩, fun ⟨D, hD⟩ => hD ▸ D.admissible hblocks g₀⟩

/-- Admissible cells have grade at least two. -/
theorem Admissible.two_le_grade (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) {g₀ : ℕ}
    {o : Cell C.p₀.scheme.scheme} (h : C.Admissible i g₀ o) : 2 ≤ C.p₀.scheme.scheme.grade o :=
  two_le_grade_of_mixedDonor hblocks h.toMixedDonor

variable (C i) in
/-- **Geometric admissibility of an index**: the scope, representative and offset requirements,
which depend on the index alone. -/
def IndexAdmissible (BJ : Finset (Fin C.m) × ℕ) : Prop :=
  C.p₀.scheme.scheme.scope (C.repBase reqs[i.val].block) ⊆ BJ.1 ∧
    C.p₀.scheme.scheme.grade (C.repBase reqs[i.val].block) ≤ BJ.2 ∧
    C.repOff reqs[i.val].block < BJ.2 ∧ reqs[i.val].offset ≤ BJ.2

/-- At a geometrically admissible index, a cell is admissible exactly when its label is at
least the representative's. -/
theorem admissible_iff_rep_le_label (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    {o : Cell C.p₀.scheme.scheme} (hgeo : C.IndexAdmissible i (C.p₀.scheme.scheme.cell o)) :
    C.Admissible i g₀ o ↔ C.p₀.label (C.repBase reqs[i.val].block) ≤ C.p₀.label o :=
  ⟨fun h => h.rep_le_label, fun h =>
    (MixedDonor.mk (C := C) (i := i) o ⟨hgeo.1, hgeo.2.1⟩ hgeo.2.2.1 hgeo.2.2.2 h).admissible
      hblocks g₀⟩

/-- At a geometrically admissible index, non-admissibility is exactly a label below the
representative's. -/
theorem not_admissible_iff (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    {o : Cell C.p₀.scheme.scheme} (hgeo : C.IndexAdmissible i (C.p₀.scheme.scheme.cell o)) :
    ¬ C.Admissible i g₀ o ↔ C.p₀.label o < C.p₀.label (C.repBase reqs[i.val].block) := by
  rw [admissible_iff_rep_le_label hblocks g₀ hgeo, not_le]

/-! ## The admissible pool and the diagonal test -/

variable (C i) in
/-- The admissible pool below an index. -/
def pool (g₀ : ℕ) (BJ : Finset (Fin C.m) × ℕ) (w : C.p₀.scheme.scheme.below BJ) : Prop :=
  C.Admissible i g₀ w.1

/-- **Coverage where every needed controller is admissible**: the row-dependent witness is the
controller itself. -/
theorem diagonalCover_of_admissible (g₀ : ℕ) {BJ : Finset (Fin C.m) × ℕ}
    (needs : Finset (Fin C.m) × ℕ → Prop)
    (h : ∀ c : C.p₀.scheme.scheme.below BJ, needs (C.p₀.scheme.scheme.cell c.1) →
      C.Admissible i g₀ c.1) :
    DiagonalCover C.p₀.scheme.rows BJ (Targeted needs (C.pool i g₀ BJ)) :=
  fun c => ⟨⟨c.1, GradedLe.refl _⟩, rfl, fun hn => h c hn, le_rfl⟩

/-- **A grade-one controller's diagonal cannot be covered**: no admissible cell has grade one. -/
theorem not_covered_of_grade_one (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    {BJ : Finset (Fin C.m) × ℕ} (c : C.p₀.scheme.scheme.below BJ)
    (hc : C.p₀.scheme.scheme.grade c.1 = 1) :
    ¬ ∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
        C.pool i g₀ BJ (CellScheme.below.incl c w) ∧
        C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w := by
  rintro ⟨w, hw, ha, -⟩
  have h2 := Admissible.two_le_grade hblocks ha
  have hg : C.p₀.scheme.scheme.grade w.1 = C.p₀.scheme.scheme.grade c.1 := congrArg Prod.snd hw
  change 2 ≤ C.p₀.scheme.scheme.grade w.1 at h2
  omega

/-- **A controller whose scope misses the representative's cannot be covered**: no admissible
cell shares its index. -/
theorem not_covered_of_scope (g₀ : ℕ) {BJ : Finset (Fin C.m) × ℕ}
    (c : C.p₀.scheme.scheme.below BJ)
    (hc : ¬ C.p₀.scheme.scheme.scope (C.repBase reqs[i.val].block) ⊆
      C.p₀.scheme.scheme.scope c.1) :
    ¬ ∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
        C.pool i g₀ BJ (CellScheme.below.incl c w) ∧
        C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w := by
  rintro ⟨w, hw, ha, -⟩
  apply hc
  have hs : C.p₀.scheme.scheme.scope w.1 = C.p₀.scheme.scheme.scope c.1 := congrArg Prod.fst hw
  rw [← hs]
  exact ha.scope_rep

/-- **A controller reading every admissible coindexed cell strictly below its diagonal cannot
be covered** (such a controller is not admissible itself, since it reads itself as its
diagonal). -/
theorem not_covered_of_reading_below (g₀ : ℕ) {BJ : Finset (Fin C.m) × ℕ}
    (c : C.p₀.scheme.scheme.below BJ)
    (hlow : ∀ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 → C.Admissible i g₀ w.1 →
        C.p₀.scheme.rows.E c.1 w < C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩) :
    ¬ ∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
      C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
        C.pool i g₀ BJ (CellScheme.below.incl c w) ∧
        C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w := by
  rintro ⟨w, hw, ha, hle⟩
  exact absurd hle (not_le.mpr (hlow w hw ha))

/-- **The residual condition after targeting the geometrically admissible indices**: every
controller there whose label is below the representative's must read some coindexed cell of
label at least the representative's at least as high as its own diagonal. -/
theorem diagonalCover_targeted_iff (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ)
    (BJ : Finset (Fin C.m) × ℕ) :
    DiagonalCover C.p₀.scheme.rows BJ (Targeted (C.IndexAdmissible i) (C.pool i g₀ BJ)) ↔
      ∀ c : C.p₀.scheme.scheme.below BJ, C.IndexAdmissible i (C.p₀.scheme.scheme.cell c.1) →
        C.p₀.label c.1 < C.p₀.label (C.repBase reqs[i.val].block) →
        ∃ w : C.p₀.scheme.scheme.below (C.p₀.scheme.scheme.cell c.1),
          C.p₀.scheme.scheme.cell w.1 = C.p₀.scheme.scheme.cell c.1 ∧
            C.p₀.label (C.repBase reqs[i.val].block) ≤ C.p₀.label w.1 ∧
            C.p₀.scheme.rows.E c.1 ⟨c.1, GradedLe.refl _⟩ ≤ C.p₀.scheme.rows.E c.1 w := by
  rw [diagonal_targeted_iff]
  constructor
  · intro h c hgeo _
    obtain ⟨w, hw, ha, hr⟩ := h c hgeo
    exact ⟨w, hw, ha.rep_le_label, hr⟩
  · intro h c hgeo
    by_cases hlt : C.p₀.label c.1 < C.p₀.label (C.repBase reqs[i.val].block)
    · obtain ⟨w, hw, hlab, hr⟩ := h c hgeo hlt
      have hgeo' : C.IndexAdmissible i (C.p₀.scheme.scheme.cell w.1) := by rw [hw]; exact hgeo
      exact ⟨w, hw, (admissible_iff_rep_le_label hblocks g₀ hgeo').mpr hlab, hr⟩
    · exact ⟨⟨c.1, GradedLe.refl _⟩, rfl,
        (admissible_iff_rep_le_label hblocks g₀ hgeo).mpr (not_lt.mp hlt), le_rfl⟩

/-! ## The smallest configuration: one donor and its lower domain -/

namespace MixedDonor

variable (D : C.MixedDonor i)

/-- **The donor's own face carries a grade-one controller** (completeness of the receiver's
scheme at the graded index `(scope D, 1)`). -/
theorem exists_grade_one_below : ∃ c : D.Old, C.p₀.scheme.scheme.grade c.1 = 1 := by
  have hmem : (C.p₀.scheme.scheme.scope D.cell, 1) ∈ Plan.gradedPlan C.p₀.scheme.scheme.plan :=
    Plan.mem_gradedPlan.mpr ⟨C.p₀.scheme.scheme.scope_mem_plan D.cell, Nat.one_pos,
      (C.p₀.scheme.scheme.grade_pos D.cell).trans_le (C.p₀.scheme.scheme.grade_le_card_scope _)⟩
  obtain ⟨c, hc⟩ := C.p₀.scheme.complete _ hmem
  have hs := congrArg Prod.fst hc
  have hg := congrArg Prod.snd hc
  change C.p₀.scheme.scheme.scope c = C.p₀.scheme.scheme.scope D.cell at hs
  change C.p₀.scheme.scheme.grade c = 1 at hg
  refine ⟨⟨c, ?_⟩, hg⟩
  refine ⟨?_, ?_⟩
  · change C.p₀.scheme.scheme.scope c ⊆ C.p₀.scheme.scheme.scope D.cell
    rw [hs]
  · change C.p₀.scheme.scheme.grade c ≤ C.p₀.scheme.scheme.grade D.cell
    rw [hg]
    exact C.p₀.scheme.scheme.grade_pos D.cell

/-- **The unrestricted admissible family never covers a donor's lower domain**: the grade-one
controller on the donor's face has no admissible coindexed cell. -/
theorem not_diagonalCover_pool (hblocks : ∀ r ∈ reqs, limitPart r.block = r.block) (g₀ : ℕ) :
    ¬ DiagonalCover C.p₀.scheme.rows (C.p₀.scheme.scheme.cell D.cell)
      (C.pool i g₀ (C.p₀.scheme.scheme.cell D.cell)) := by
  intro h
  obtain ⟨c, hc⟩ := D.exists_grade_one_below
  exact not_covered_of_grade_one hblocks g₀ c hc (h c)

/-! ## Transport to the copied occurrences -/

variable {Y : CellScheme (ι := Fin (n + 1)) Finset.univ}
  {Rp : Finset (Finset (Fin (C.m + 1)))} {hR : Plan.IsPlan Finset.univ Rp}
  {hRA : Plan.restrictPlan Rp (Finset.univ.image Fin.castSuccEmb) =
    C.p₀.scheme.scheme.plan.image (Finset.image Fin.castSuccEmb)}
  {hRB : Plan.restrictPlan Rp (Finset.univ.image (onePointProj C.proj)) =
    Y.plan.image (Finset.image (onePointProj C.proj))}

/-- **Old-source coverage transports to the copied occurrences**: if the donor's row covers its
old lower domain with the admissible pool, then for copied old cells of equal grade with nested
scopes there is an admissible copied cell at the target's index read at least as high by the
donor's mixed row.  The fresh requester is not covered by this transport. -/
theorem covers_castAdd (g₀ : ℕ)
    (hcov : Covers (C.p₀.scheme.rows.E D.cell) (C.pool i g₀ (C.p₀.scheme.scheme.cell D.cell)))
    (d e : D.Old)
    (hs : (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).scope (Fin.castAdd _ d.1) ⊆
      (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).scope (Fin.castAdd _ e.1))
    (hg : (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).grade (Fin.castAdd _ d.1) =
      (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).grade (Fin.castAdd _ e.1)) :
    ∃ w : D.Old,
      (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).cell (Fin.castAdd _ w.1) =
        (requestInventory C.p₀.scheme.scheme Y C.proj Rp hR hRA hRB).cell (Fin.castAdd _ e.1) ∧
      C.Admissible i g₀ w.1 ∧ D.mixedSource (Sum.inl d) ≤ D.mixedSource (Sum.inl w) := by
  rw [scope_castAdd_subset_iff'] at hs
  rw [grade_castAdd, grade_castAdd] at hg
  obtain ⟨w, hw, ha, hle⟩ := hcov d e hs hg
  refine ⟨w, ?_, ha, hle⟩
  unfold requestInventory
  rw [extendOneWith_cell_castAdd, extendOneWith_cell_castAdd, hw]

end MixedDonor

end ReferenceContext

end VaughtConjecture.Knight

end

end _Consolidated_011
