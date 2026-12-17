/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer083
public import VaughtConjecture.Layer085
public import VaughtConjecture.Layer107
public import VaughtConjecture.Layer108
public import VaughtConjecture.Layer113
public import VaughtConjecture.Layer116
public import VaughtConjecture.Layer119

/-!
# `VaughtConjecture.Layer123`

DAG-level consolidated bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.ReceivingCatalogueRanks
section _Consolidated_001

/-! # Rank preservation for downward catalogue normalization

The finite rank table depends on order, equality and bottom, not the numerical
choice of codes. A monotone encoder with a monotone left inverse on the tracked
field values preserves every field rank. Paired-slot normalization has such a
decoder for proper profiles, including profiles invisible at the lower grade.

Consequently each existing grade-two controller has an actual grade-one
catalogue image with identical ranks and identical lower ladder readings.
There is no converse: a newly repaired grade-one source is not thereby an
installed grade-two controller. No carrier or row is changed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ReceivingCatalogueRanks
open Transform Value ExtOrd CappedDonor CappedDonor.Ref
open LadderScalarRendering
noncomputable section

/-- A tracked monotone encoding with a monotone inverse preserves finite ranks. -/
theorem fieldRank_of_leftInverse {X : Type*} [Fintype X] (p : X → ExtOrd)
    {f g : ExtOrd → ExtOrd} (hf : Monotone f) (hg : Monotone g)
    (hfbot : f ⊥ = ⊥) (hgbot : g ⊥ = ⊥)
    (hinv : ∀ d, g (f (p d)) = p d) (d : X) :
    fieldRank (fun e => f (p e)) d = fieldRank p d := by
  classical
  have hpos (e : X) : f (p e) ≠ ⊥ ↔ p e ≠ ⊥ := by
    constructor
    · intro h he
      exact h (he ▸ hfbot)
    · intro h he
      exact h ((hinv e).symm.trans ((congrArg g he).trans hgbot))
  have he : (values (fun e => f (p e))).filter (· ≤ f (p d)) =
      ((values p).filter (· ≤ p d)).image f := by
    ext y
    constructor
    · intro hy
      obtain ⟨hyval, hyle⟩ := Finset.mem_filter.mp hy
      obtain ⟨hypos, e, rfl⟩ := mem_values.mp hyval
      refine Finset.mem_image.mpr ⟨p e,
        Finset.mem_filter.mpr ⟨mem_values.mpr ⟨(hpos e).mp hypos, e, rfl⟩, ?_⟩, rfl⟩
      simpa only [hinv] using hg hyle
    · intro hy
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
      obtain ⟨hxval, hxle⟩ := Finset.mem_filter.mp hx
      obtain ⟨hxpos, e, rfl⟩ := mem_values.mp hxval
      exact Finset.mem_filter.mpr ⟨mem_values.mpr ⟨(hpos e).mpr hxpos, e, rfl⟩, hf hxle⟩
  change ((values (fun e => f (p e))).filter (· ≤ f (p d))).card =
    ((values p).filter (· ≤ p d)).card
  rw [he]
  apply Finset.card_image_of_injOn
  intro x hx y hy hxy
  obtain ⟨_, e, rfl⟩ := mem_values.mp (Finset.mem_filter.mp hx).1
  obtain ⟨_, e', rfl⟩ := mem_values.mp (Finset.mem_filter.mp hy).1
  simpa only [hinv] using congrArg g hxy

/-- Paired-slot normalization preserves all ranks, not just the bottom pattern. -/
theorem fieldRank_normalize {X : Type*} [Fintype X] (j : ℕ) (p : X → ExtOrd)
    (hp : ∀ d, p d ≠ ⊤) (d : X) :
    fieldRank (PairedSlotEncoding.normalize j p) d = fieldRank p d := by
  let f := PairedSlotIncoming.encoder j (PairedSlotEncoding.values p)
  let g := PairedSlotDecoder.decode j (PairedSlotEncoding.values p) ∅ ⊥
  have hf := PairedSlotIncoming.encoder_bounded j (PairedSlotEncoding.values p)
  have hg : Witness (gTop j) g :=
    PairedSlotDecoder.decode_witness (by simp) (selfVis_bot j)
  have hinv (e : X) : g (f (p e)) = p e := by
    dsimp only [f, g]
    rw [PairedSlotIncoming.encoder_profile]
    exact PairedSlotDecoder.decode_normalize (by simp) (selfVis_bot j) hp e
  have h := fieldRank_of_leftInverse p hf.mono hg.mono hf.bot hg.bot hinv d
  simpa only [f, PairedSlotIncoming.encoder_profile] using h

variable {I : Type*} [Fintype I] {nP N J K : ℕ}
  {P : SemScheme (nP + 1)} {C : SemScheme J} {R : Ref I nP N J P C}
  (L : R.LowRef K)

/-- Every field, including future fields, gate and cutoff, keeps its rank. -/
theorem controller_predecessor_rank (a : ReceivingCatalogueSources.Controller L)
    (f : TField P C) :
    fieldRank (PairedSlotEncoding.normalize 1 a.val) f =
      ReceivingCatalogueSources.ranks L a f :=
  fieldRank_normalize 1 a.val a.property.1.2 f

/-- A constructed lower catalogue member with exactly the existing controller's
rank profile. This is a map out of the installed catalogue, not onto it. -/
theorem controller_predecessor (a : ReceivingCatalogueSources.Controller L) :
    ∃ b ∈ ReceivingSupportedRepair.Catalogue (j := 1) L,
      fieldRank b = ReceivingCatalogueSources.ranks L a :=
  ⟨PairedSlotEncoding.normalize 1 a.val,
    ReceivingCatalogueAdmission.controller_predecessor L a,
    funext (controller_predecessor_rank L a)⟩

/-- Re-expressing the fixed anchor family by its lower normalized images changes
no rung or shadow reading. This is not a reindexing by all grade-one profiles. -/
theorem lower_rows_eq (H : ℕ)
    (c v : SupportLadderRows.Point H (TField P C) (ReceivingCatalogueSources.Controller L)) :
    SupportLadderRows.row
      (fun a : ReceivingCatalogueSources.Controller L =>
        fieldRank (PairedSlotEncoding.normalize 1 a.val)) c v =
      SupportLadderRows.row (ReceivingCatalogueSources.ranks L) c v := by
  have he : (fun a : ReceivingCatalogueSources.Controller L =>
      fieldRank (PairedSlotEncoding.normalize 1 a.val)) = ReceivingCatalogueSources.ranks L :=
    funext (fun a => funext (controller_predecessor_rank L a))
  rw [he]

end
end VaughtConjecture.Knight.ReceivingCatalogueRanks

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.RelativeLadderLayer
section _Consolidated_002

/-! # The first relative mixed layer

Append actual grade-one rungs and shadows to a proper inherited boundary.
The inputs are scalar sections lawful on that boundary, not lawful physical
predecessor vectors. Rank postprocessing constructs their incidences with all
inherited grade-one owners, including long rows. Every shadow, including a
zero-rank shadow, has a separately installed same-source ceiling leaf.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd LadderScalarRendering
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
variable (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
variable (field : Cell D → X) (fields : Q → X → ExtOrd)

def ranks (a : Q) (x : X) : ℕ := fieldRank (fields a) x
def rungs : ℕ := Fintype.card X + 1
abbrev Point := SupportLadderRows.Point (rungs (X := X)) X Q
abbrev carrier := SourceLayerCarrier.scheme D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA
abbrev old (d : Cell D) : Cell (carrier D hA (X := X) (Q := Q)) :=
  SourceLayerCarrier.toCell D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA (.inl d)
abbrev added (v : Point (X := X) (Q := Q)) : Cell (carrier D hA (X := X) (Q := Q)) :=
  SourceLayerCarrier.toCell D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA (.inr v)
abbrev view := SourceLayerCarrier.toOcc D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA

theorem old_index (d : Cell D) : (carrier D hA (X := X) (Q := Q)).cell (old D hA d) = D.cell d :=
  SourceLayerCarrier.cell_toCell D _ 1 Nat.one_pos hA (.inl d)
theorem added_index (v : Point (X := X) (Q := Q)) :
    (carrier D hA (X := X) (Q := Q)).cell (added D hA v) = (A, 1) :=
  SourceLayerCarrier.cell_toCell D _ 1 Nat.one_pos hA (.inr v)

theorem cell_cases (d : Cell (carrier D hA (X := X) (Q := Q))) :
    (∃ c, d = old D hA c) ∨ ∃ v, d = added D hA v := by
  cases he : view D hA d with
  | inl c =>
      refine Or.inl ⟨c, ?_⟩
      rw [← SourceLayerCarrier.toCell_toOcc D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA d]
      exact congrArg (SourceLayerCarrier.toCell D _ 1 Nat.one_pos hA) he
  | inr v =>
      refine Or.inr ⟨v, ?_⟩
      rw [← SourceLayerCarrier.toCell_toOcc D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA d]
      exact congrArg (SourceLayerCarrier.toCell D _ 1 Nat.one_pos hA) he

def rankIndex (a : Q) (d : Cell (carrier D hA (X := X) (Q := Q))) : ℕ :=
  match view D hA d with
  | .inl c => ranks fields a (field c)
  | .inr v => SupportLadderRows.index (ranks fields) a v

@[simp] theorem rankIndex_old (a : Q) (d : Cell D) :
    rankIndex D hA field fields a (old D hA d) = ranks fields a (field d) := by
  simp only [rankIndex, old, view, SourceLayerCarrier.toOcc_toCell]
@[simp] theorem rankIndex_added (a : Q) (v : Point (X := X) (Q := Q)) :
    rankIndex D hA field fields a (added D hA v) = SupportLadderRows.index (ranks fields) a v := by
  simp only [rankIndex, added, view, SourceLayerCarrier.toOcc_toCell]

omit [Fintype Q] in
theorem rank_bound (a : Q) (x : X) : ranks fields a x < rungs (X := X) :=
  Nat.lt_succ_of_le (fieldRank_le _ _)

omit [Fintype Q] in
theorem rank_zero (a : Q) (x : X) : ranks fields a x = 0 ↔ fields a x = ⊥ := by
  constructor
  · intro hz
    by_contra hn
    have hh := rank_pos (mem_values.mpr ⟨hn, x, rfl⟩)
    change 0 < ranks fields a x at hh
    omega
  · intro hz
    change rank (values (fields a)) (fields a x) = 0
    rw [hz]
    exact rank_bot (bot_not_values _)

theorem rankIndex_bound (a : Q) (d : Cell (carrier D hA (X := X) (Q := Q))) :
    rankIndex D hA field fields a d ≤ rungs (X := X) := by
  unfold rankIndex
  split
  · exact (rank_bound fields _ _).le
  · exact SupportLadderRows.index_le _ _

theorem rankIndex_agreement (a b : Q) (d : Cell (carrier D hA (X := X) (Q := Q))) :
    min (rankIndex D hA field fields a d)
        (FiniteProfileControllers.cut (rungs (X := X)) (ranks fields a) (ranks fields b)) =
      min (rankIndex D hA field fields b d)
        (FiniteProfileControllers.cut (rungs (X := X)) (ranks fields a) (ranks fields b)) := by
  unfold rankIndex
  split
  · exact FiniteProfileControllers.agree_cut _ _ _ _
  · exact SupportLadderRows.index_agreement _ _ _

def image (a : Q) (f : ℕ → ExtOrd) (d : Cell (carrier D hA (X := X) (Q := Q))) : ExtOrd :=
  f (rankIndex D hA field fields a d)

def ladderRow (v : Point (X := X) (Q := Q)) : Cell (carrier D hA (X := X) (Q := Q)) → ExtOrd :=
  image D hA field fields (SupportLadderRows.parent v)
    (SupportLadderRows.source (SupportLadderRows.ceiling (ranks fields) v))

variable (hp : ∀ d : Cell D, D.scope d ≠ A)

abbrev separated := SeparatedSourceLayerCarrier.separated_of_proper D 1 hp
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv D
  (Point (X := X) (Q := Q)) 1 Nat.one_pos hA (separated D hp)
abbrev base := SeparatedSourceLayerCarrier.base D
  (Point (X := X) (Q := Q)) 1 Nat.one_pos hA (separated D hp) sem

theorem below_grade_one (v : Point (X := X) (Q := Q))
    (d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (added D hA v))) :
    (carrier D hA (X := X) (Q := Q)).grade d.1 = 1 :=
  le_antisymm (by simpa only [CellScheme.grade, added_index] using d.2.2)
    ((carrier D hA (X := X) (Q := Q)).grade_pos d.1)

def rows : Semantics (carrier D hA (X := X) (Q := Q)) where
  E c d := match view D hA c with
    | .inl _ => (base D sem hA hp).E c d
    | .inr v => ladderRow D hA field fields v d.1
  orderly c d := by
    dsimp only
    split
    · exact (base D sem hA hp).orderly c d
    · rename_i v h
      have hc : c = added D hA v := by
        rw [← SourceLayerCarrier.toCell_toOcc D (Point (X := X) (Q := Q)) 1 Nat.one_pos hA c]
        exact congrArg (SourceLayerCarrier.toCell D _ 1 Nat.one_pos hA) h
      have hg : (carrier D hA (X := X) (Q := Q)).grade d.1 = 1 :=
        below_grade_one D hA v ⟨d.1, hc ▸ d.2⟩
      change _ = extVisibilityReplace _
        ((carrier D hA (X := X) (Q := Q)).grade d.1) _
      rw [hg]
      exact (SupportLadderRows.source_visible _ _).symm

theorem row_added (v : Point (X := X) (Q := Q))
    (d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (added D hA v))) :
    (rows D sem hA field fields hp).E (added D hA v) d = ladderRow D hA field fields v d.1 := by
  simp only [rows, view, added, SourceLayerCarrier.toOcc_toCell]

theorem row_old (c : Cell D)
    (d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (old D hA c))) :
    (rows D sem hA field fields hp).E (old D hA c) d = (base D sem hA hp).E (old D hA c) d := by
  simp only [rows, view, old, SourceLayerCarrier.toOcc_toCell]

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D sem hA field fields hp).E (old D hA c) (ownerEquiv D hA hp c d) = sem.E c d := by
  rw [row_old]
  exact SeparatedSourceLayerCarrier.base_old D _ 1 Nat.one_pos hA (separated D hp) sem c d

theorem old_respects_iff (c : Cell D)
    (p : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (old D hA c)) → ExtOrd) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) _ p ↔
      RespectsSemanticsBelow sem (D.cell c) (p ∘ ownerEquiv D hA hp c) := by
  have he (d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (old D hA c))) :
      (rows D sem hA field fields hp).E d.1 = (base D sem hA hp).E d.1 := by
    obtain ⟨d, rfl⟩ := (ownerEquiv D hA hp c).surjective d
    exact funext (row_old D sem hA field fields hp d.1)
  rw [← SeparatedSourceLayerCarrier.base_respects_iff D _ 1 Nat.one_pos hA
    (separated D hp) sem c p]
  constructor <;> intro h <;> refine ⟨h.orderly, ?_, h.availability⟩
  · intro d
    simpa only [he d] using h.locality d
  · intro d
    rw [he d]
    exact h.locality d

omit [Fintype Q] in
/-- The original-lawful input, not a completed physical source, supplies all
rank-coded old incidences. Long rows are handled by finite bottom reflection. -/
theorem rank_respects (a : Q)
    (ha : RespectsSemanticsBelow sem (A, 1) (fun d => fields a (field d.1))) (t : ℕ) :
    RespectsSemanticsBelow sem (A, 1)
      (fun d => SupportLadderRows.source t (ranks fields a (field d.1))) := by
  have hg (d : D.below (A, 1)) : D.grade d.1 = 1 := le_antisymm d.2.2 (D.grade_pos d.1)
  refine ⟨fun d => by
    change _ = extVisibilityReplace _ (D.grade d.1) (D.grade d.1)
    rw [hg]; exact (SupportLadderRows.source_visible _ _).symm, ?_, ?_⟩
  · intro c
    have hgc (d : D.below (D.cell c.1)) : D.grade d.1 = 1 :=
      le_antisymm (d.2.2.trans c.2.2) (D.grade_pos d.1)
    have hgrade : (fun d : D.below (D.cell c.1) => D.grade d.1) = (fun _ => 1) := funext hgc
    rw [hgrade]
    by_cases ht : t = 0
    · subst t
      have hz (i : ℕ) : SupportLadderRows.source 0 i = ⊥ :=
        (SupportLadderRows.source_bot_iff _ _).mpr (Nat.min_zero i)
      simp only [hz, min_self]
      exact TransformsTo.to_bot _
    let f : ExtOrd → ExtOrd := fun x => SupportLadderRows.source t (rank (values (fields a)) x)
    have hm : Monotone f := (SupportLadderRows.source_mono t).comp (rank_mono _)
    have h0 : f ⊥ = ⊥ := by
      simp only [f, rank_bot (bot_not_values _), SupportLadderRows.source_zero]
    have hz (x : X) : f (fields a x) = ⊥ ↔ fields a x = ⊥ := by
      change SupportLadderRows.source t (ranks fields a x) = ⊥ ↔ _
      rw [SupportLadderRows.source_bot_iff, Nat.min_eq_zero_iff, or_iff_left ht]
      exact rank_zero fields a x
    have hl := ha.locality c
    rw [hgrade] at hl
    have hout := ReceivingCatalogueIncidences.postprocess hl
      (fun d => by simpa only [hgc d] using (sem.orderly c.1 d).symm) hm h0
      (fun _ => SupportLadderRows.source_visible _ _)
      (fun d => by rw [hm.map_min, min_eq_bot, hz, hz, min_eq_bot])
    simpa only [hm.map_min, f, ranks, fieldRank] using hout
  · intro c v hs hgr
    obtain ⟨w, hw, hcw⟩ := ha.availability c v hs hgr
    exact ⟨w, hw, SupportLadderRows.source_mono t (rank_mono _ hcw)⟩

/-- Locality at every installed rung, on its complete actual domain. -/
theorem image_locality (a : Q) (f : ℕ → ExtOrd) (hf : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ i, SelfVis 1 (f i)) (hpos : ∀ i, 0 < i → i ≤ rungs (X := X) → f i ≠ ⊥)
    (v : Point (X := X) (Q := Q)) :
    TransformsTo (fun d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (added D hA v)) =>
      (carrier D hA (X := X) (Q := Q)).grade d.1)
      ((rows D sem hA field fields hp).E (added D hA v))
      (fun d => min (image D hA field fields a f d.1)
        (image D hA field fields a f (added D hA v))) := by
  let e := SupportLadderRows.index (ranks fields) a v
  have hec : e ≤ SupportLadderRows.ceiling (ranks fields) v := min_le_right _ _
  have hel : e ≤ rungs (X := X) := SupportLadderRows.index_le a v
  have he (d : Cell (carrier D hA (X := X) (Q := Q))) :
      min (image D hA field fields a f d) (image D hA field fields a f (added D hA v)) =
        f (min (rankIndex D hA field fields (SupportLadderRows.parent v) d) e) := by
    simp only [image, rankIndex_added, ← hf.map_min]
    apply congrArg f
    have hag := rankIndex_agreement D hA field fields a (SupportLadderRows.parent v) d
    dsimp only [e, SupportLadderRows.index]
    grind
  rw [show (fun d : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA (X := X) (Q := Q)).cell (added D hA v)) =>
    (carrier D hA (X := X) (Q := Q)).grade d.1) = (fun _ => 1) from funext (below_grade_one D hA v)]
  rw [funext (row_added D sem hA field fields hp v),
    show (fun d : (carrier D hA (X := X) (Q := Q)).below
        ((carrier D hA (X := X) (Q := Q)).cell (added D hA v)) =>
      min (image D hA field fields a f d.1)
        (image D hA field fields a f (added D hA v))) =
      (fun d => f (min (rankIndex D hA field fields (SupportLadderRows.parent v) d.1) e))
      from funext (fun d => he d.1)]
  simp only [ladderRow, image]
  by_cases hz : e = 0
  · simp only [hz, Nat.min_zero, h0]
    exact TransformsTo.to_bot _
  · have ht := SupportLadderRows.transforms_positive
      (fun d : (carrier D hA (X := X) (Q := Q)).below
        ((carrier D hA (X := X) (Q := Q)).cell (added D hA v)) =>
        rankIndex D hA field fields (SupportLadderRows.parent v) d.1)
      (SupportLadderRows.ceiling (ranks fields) v) (fun i => f (min i e))
      (fun _ _ h => hf (min_le_min_right _ h)) (by simpa using h0) (fun _ => hv _)
      (fun i hi _ => hpos _ (by omega) ((min_le_right _ _).trans hel))
    simpa only [min_assoc, min_eq_right hec] using ht

theorem image_respects {j : ℕ} (a : Q) (f : ℕ → ExtOrd) (hf : Monotone f) (h0 : f 0 = ⊥)
    (hv : ∀ i, SelfVis 1 (f i)) (hpos : ∀ i, 0 < i → i ≤ rungs (X := X) → f i ≠ ⊥)
    (hold : RespectsSemanticsBelow sem (A, j) (fun d => f (ranks fields a (field d.1)))) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, j)
      (fun d => image D hA field fields a f d.1) := by
  refine ⟨?_, ?_, ?_⟩
  · intro d
    rcases cell_cases D hA d.1 with ⟨x, hx⟩ | ⟨v, hv'⟩
    · have hxd : GradedLe (D.cell x) (A, j) := by
        simpa only [hx, old_index] using d.2
      simpa only [hx, CellScheme.grade, old_index, image, rankIndex_old] using
        hold.orderly ⟨x, hxd⟩
    · change _ = extVisibilityReplace _ ((carrier D hA).grade d.1) _
      simp only [hv', CellScheme.grade, added_index]
      exact (hv _).symm
  · intro c
    rcases cell_cases D hA c.1 with ⟨x, hx⟩ | ⟨v, hv'⟩
    · have hxc : GradedLe (D.cell x) (A, j) := by
        simpa only [hx, old_index] using c.2
      have hl := RespectsSemanticsBelow.mono hxc hold
      have hphysical : RespectsSemanticsBelow (rows D sem hA field fields hp)
          ((carrier D hA (X := X) (Q := Q)).cell (old D hA x))
          (fun d => image D hA field fields a f d.1) := by
        apply (old_respects_iff D sem hA field fields hp x _).mpr
        simpa only [Function.comp_def, ownerEquiv,
          SeparatedSourceLayerCarrier.ownerEquiv_val, image, rankIndex_old,
          CellScheme.below.mono] using hl
      have hh := hphysical.locality ⟨old D hA x, GradedLe.refl _⟩
      rcases c with ⟨c, hc⟩
      dsimp only at hx
      subst c
      exact hh
    · rcases c with ⟨c, hc⟩
      dsimp only at hv'
      subst c
      exact image_locality D sem hA field fields hp a f hf h0 hv hpos v
  · intro c t hs hgr
    rcases cell_cases D hA t.1 with ⟨x, hx⟩ | ⟨v, hv'⟩
    · have hct : GradedLe ((carrier D hA (X := X) (Q := Q)).cell c.1)
          ((carrier D hA (X := X) (Q := Q)).cell (old D hA x)) := hx ▸ ⟨hs, hgr.le⟩
      obtain ⟨y, hy⟩ := (ownerEquiv D hA hp x).surjective ⟨c.1, hct⟩
      have hy' : c.1 = old D hA y.1 := (congrArg Subtype.val hy).symm
      have hx' : GradedLe (D.cell x) (A, j) := by simpa only [hx, old_index] using t.2
      have hscope : D.scope y.1 ⊆ D.scope x := by
        simpa only [hy', hx, CellScheme.scope, old_index] using hs
      have hgrade : D.grade y.1 = D.grade x := by
        simpa only [hy', hx, CellScheme.grade, old_index] using hgr
      obtain ⟨w, hw, hle⟩ := hold.availability ⟨y.1, y.2.trans hx'⟩ ⟨x, hx'⟩ hscope hgrade
      refine ⟨⟨old D hA w.1, by rw [old_index]; exact w.2⟩, ?_, ?_⟩
      · rw [old_index, hx, old_index]; exact hw
      · simpa only [hy', image, rankIndex_old] using hle
    · let leaf : Point (X := X) (Q := Q) := SupportLadderRows.leaf (Nat.succ_pos _) a
      refine ⟨⟨added D hA leaf, by simpa only [hv', added_index] using t.2⟩, ?_, ?_⟩
      · rw [added_index, hv', added_index]
      · change f _ ≤ f _
        apply hf
        have hl : rankIndex D hA field fields a (added D hA leaf) = rungs (X := X) := by
          exact (rankIndex_added D hA field fields a leaf).trans
            ((SupportLadderRows.index_leaf (profile := ranks fields) (Nat.succ_pos _) a a).trans
              (FiniteProfileControllers.cut_refl _ _))
        exact (rankIndex_bound D hA field fields a c.1).trans_eq hl.symm

/-- All new long rows are lawful on the installed lower domain, rather than
only on the abstract ladder table. -/
theorem ladder_respects
    (hinput : ∀ a, RespectsSemanticsBelow sem (A, 1) (fun d => fields a (field d.1)))
    (v : Point (X := X) (Q := Q)) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, 1)
      (fun d => ladderRow D hA field fields v d.1) := by
  by_cases ht : SupportLadderRows.ceiling (ranks fields) v = 0
  · have hz (d : Cell (carrier D hA (X := X) (Q := Q))) :
        ladderRow D hA field fields v d = ⊥ := by
      exact (SupportLadderRows.source_bot_iff _ _).mpr (by simp [ht])
    simp only [hz]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((rows D sem hA field fields hp).E c.1),
      fun _ t _ _ => ⟨t, rfl, le_rfl⟩⟩
  · exact image_respects D sem hA field fields hp (SupportLadderRows.parent v) _
      (SupportLadderRows.source_mono _) (SupportLadderRows.source_zero _)
      (SupportLadderRows.source_visible _) (fun i hi _ hz => by
        have hh := (SupportLadderRows.source_bot_iff _ _).mp hz
        omega)
      (rank_respects D sem field fields _ (hinput _) _)

theorem consistent (hs : sem.IsConsistent)
    (hinput : ∀ a, RespectsSemanticsBelow sem (A, 1) (fun d => fields a (field d.1))) :
    (rows D sem hA field fields hp).IsConsistent := by
  intro c
  rcases cell_cases D hA c with ⟨c, rfl⟩ | ⟨v, rfl⟩
  · apply (old_respects_iff D sem hA field fields hp c _).mpr
    simpa only [Function.comp_def, inherited_row] using hs c
  · have hr := GradeCutLayerRows.cast_respects (carrier D hA (X := X) (Q := Q))
      (rows D sem hA field fields hp) (added_index D hA v).symm
      (ladder_respects D sem hA field fields hp hinput v)
    convert hr using 1
    exact funext (row_added D sem hA field fields hp v)

def selected (a : Q) (C : ExtOrd) : Cell (carrier D hA (X := X) (Q := Q)) → ExtOrd :=
  image D hA field fields a (LadderScalarRendering.level (values (fields a)) C)

theorem selected_old (a : Q) (C : ExtOrd) (d : Cell D) :
    selected D hA field fields a C (old D hA d) = fields a (field d) := by
  simp only [selected, image, rankIndex_old, ranks, field_readback]

theorem selected_bound (a : Q) {C : ExtOrd} (hC : ∀ x, fields a x ≤ C)
    (d : Cell (carrier D hA (X := X) (Q := Q))) : selected D hA field fields a C d ≤ C :=
  level_le (values_bound hC) _

/-- A scalar lawful source now produces an actual lawful predecessor vector,
including every rung and shadow; no physical lawfulness is an input. -/
theorem selected_respects {j : ℕ} (a : Q) {C : ExtOrd} (hC : ∀ x, fields a x ≤ C)
    (hv : ∀ x, SelfVis 1 (fields a x)) (hvis : SelfVis 1 C)
    (ha : RespectsSemanticsBelow sem (A, j) (fun d => fields a (field d.1))) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, j)
      (fun d => selected D hA field fields a C d.1) := by
  by_cases hz : C = ⊥
  · have he (d : Cell (carrier D hA (X := X) (Q := Q))) :
        selected D hA field fields a C d = ⊥ :=
      le_bot_iff.mp ((selected_bound D hA field fields a hC d).trans_eq hz)
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((rows D sem hA field fields hp).E c.1),
      fun _ t _ _ => ⟨t, rfl, le_rfl⟩⟩
  · apply image_respects D sem hA field fields hp a _ (level_mono (values_bound hC))
      (level_zero _ _) (level_visible hv hvis)
      (fun _ hi _ => level_pos (bot_not_values _) (values_bound hC) hz hi)
    simpa only [ranks, field_readback] using ha

/-- Complete physical prefix agreement, including unused rungs. The ceiling
is fixed while comparing selected sections. -/
theorem selected_agreement {a b : Q} {C h : ExtOrd}
    (ha : ∀ x, fields a x ≤ C) (hb : ∀ x, fields b x ≤ C) (hC : h ≤ C)
    (hag : ∀ x, min (fields a x) h = min (fields b x) h)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    min (selected D hA field fields a C d) h = min (selected D hA field fields b C d) h := by
  rcases cell_cases D hA d with ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [selected_old, selected_old]; exact hag _
  · have hh := render_cap_agreement (L := rungs (X := X)) (ranks fields)
      (a := a) (b := b) (p := fields a) (q := fields b) le_rfl
      (fun _ => rfl) (fun _ => rfl) ha hb hC hag v
    change min (LadderScalarRendering.level (values (fields a)) C
      (rankIndex D hA field fields a (added D hA v))) h = _
    rw [rankIndex_added]
    change min (LadderScalarRendering.level (values (fields a)) C
      (SupportLadderRows.index (ranks fields) a v)) h =
      min (LadderScalarRendering.level (values (fields b)) C
        (rankIndex D hA field fields b (added D hA v))) h
    rw [rankIndex_added]
    exact hh

/-- The parent is physically present even for a zero-rank shadow. -/
theorem parent_present (v : Point (X := X) (Q := Q)) :
    ∃ c : Cell (carrier D hA (X := X) (Q := Q)),
      (carrier D hA (X := X) (Q := Q)).cell c = (A, 1) ∧
      ladderRow D hA field fields v c = ladderRow D hA field fields v (added D hA v) := by
  refine ⟨added D hA (SupportLadderRows.leaf (Nat.succ_pos _) (SupportLadderRows.parent v)),
    added_index D hA _, ?_⟩
  simp only [ladderRow, image, rankIndex_added]
  exact SupportLadderRows.row_parent (fun a x => (rank_bound fields a x).le)
    (Nat.succ_pos _) v

theorem coded (hs : sem.IsCoded) : (rows D sem hA field fields hp).IsCoded := by
  intro c d
  rcases cell_cases D hA c with ⟨c, rfl⟩ | ⟨v, rfl⟩
  · obtain ⟨d, rfl⟩ := (ownerEquiv D hA hp c).surjective d
    rw [inherited_row]
    simpa only [CellScheme.grade, old_index] using hs c d
  · rw [row_added]
    simpa only [CellScheme.grade, added_index, ladderRow, image] using
      SupportLadderRows.source_coded (SupportLadderRows.ceiling (ranks fields) v)
        (rankIndex D hA field fields (SupportLadderRows.parent v) d.1)

/-- The selected physical vector introduces no unhosted values, including
on spare rungs: only a field value, bottom, or the fixed ceiling can occur. -/
theorem selected_supported (a : Q) (C : ExtOrd)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    selected D hA field fields a C d = ⊥ ∨
      (∃ x, selected D hA field fields a C d = fields a x) ∨
      selected D hA field fields a C d = C := by
  rcases level_supported (values (fields a)) C (rankIndex D hA field fields a d)
      with hz | hm | hc
  · exact Or.inl hz
  · obtain ⟨_, x, hx⟩ := mem_values.mp hm
    exact Or.inr (Or.inl ⟨x, hx.symm⟩)
  · exact Or.inr (Or.inr hc)

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.RelativeLadderAmbient
section _Consolidated_003

/-! # Actual serving leaves for arbitrary padded-ladder ambients

Availability first supplies a maximal owner. Its actual row identifies its
diagonal with the same-source ceiling leaf, so locality promotes that leaf to
the maximum. Its bounded witness reads every actual grade-one coordinate. This
does not assume synchronization, a selected ambient, or bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd
noncomputable section
variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
variable (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → X) (fields : Q → X → ExtOrd) (hp : ∀ d, D.scope d ≠ A)

def leafOccurrence (a : Q) : (carrier D hA (X := X) (Q := Q)).below (A, 1) :=
  ⟨added D hA (SupportLadderRows.leaf (Nat.succ_pos _) a), by
    rw [added_index]; exact GradedLe.refl _⟩

/-- The maximizer can be chosen to be an actual ceiling leaf, including when
the original maximizing owner was a zero-rank shadow. -/
theorem exists_maximal_leaf (seed : Q)
    {q : (carrier D hA (X := X) (Q := Q)).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D sem hA field fields hp) (A, 1) q) :
    ∃ a : Q, ∀ d, q d ≤ q (leafOccurrence D hA a) := by
  obtain ⟨chart⟩ := AmbientGradeCharts.exists_chart hq
    ⟨leafOccurrence D hA seed, added_index D hA _⟩
  have hg (d : (carrier D hA (X := X) (Q := Q)).below (A, 1)) :
      (carrier D hA (X := X) (Q := Q)).grade d.1 = 1 :=
    le_antisymm d.2.2 ((carrier D hA).grade_pos d.1)
  obtain ⟨v, hv⟩ : ∃ v, chart.owner.1 = added D hA v := by
    rcases cell_cases D hA chart.owner.1 with ⟨c, hc⟩ | hv
    · have he := chart.index
      rw [hc, old_index] at he
      exact (hp c (congrArg Prod.fst he)).elim
    · exact hv
  have hr (d : (carrier D hA (X := X) (Q := Q)).below (A, 1)) :
      chart.shift (ladderRow D hA field fields v d.1) = q d := by
    have hh := chart.read_grade d (hg d)
    have he : (rows D sem hA field fields hp).E chart.owner.1
        (chart.occurrence d (hg d).le) = ladderRow D hA field fields v d.1 := by
      simp only [rows, hv, view, added, SourceLayerCarrier.toOcc_toCell,
        AmbientGradeCharts.Chart.occurrence]
    rwa [he] at hh
  let a := SupportLadderRows.parent v
  have he : ladderRow D hA field fields v (leafOccurrence D hA a).1 =
      ladderRow D hA field fields v chart.owner.1 := by
    rw [hv]
    change ladderRow D hA field fields v
      (added D hA (SupportLadderRows.leaf (Nat.succ_pos _) a)) = _
    simp only [ladderRow, image, rankIndex_added]
    exact SupportLadderRows.row_parent (fun a x => (rank_bound fields a x).le)
      (Nat.succ_pos _) v
  have hqeq : q (leafOccurrence D hA a) = q chart.owner := by
    rw [← hr, ← hr, he]
  exact ⟨a, fun d => (chart.dominates d (hg d)).trans_eq hqeq.symm⟩

/-- The actual leaf's witness reads the entire ambient exactly, not only its
original fields. Higher inherited cells are outside this grade-one domain. -/
theorem exists_leaf_chart (seed : Q)
    {q : (carrier D hA (X := X) (Q := Q)).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D sem hA field fields hp) (A, 1) q) :
    ∃ a : Q, ∃ τ : ExtOrd → ExtOrd, Witness (gTop 1) τ ∧
      (∀ x, τ x ≤ q (leafOccurrence D hA a)) ∧
      ∀ d, τ (ladderRow D hA field fields
        (SupportLadderRows.leaf (Nat.succ_pos _) a) d.1) = q d := by
  obtain ⟨a, hmax⟩ := exists_maximal_leaf D sem hA field fields hp seed hq
  let c := leafOccurrence (X := X) D hA a
  let self : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA).cell c.1) := ⟨c.1, GradedLe.refl _⟩
  have hg : (carrier D hA (X := X) (Q := Q)).grade c.1 = 1 :=
    congrArg Prod.snd (added_index D hA _)
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness
    (c := self) (fun d => d.2.2) (hq.orderly c).symm (hq.locality c)
  refine ⟨a, τ, hg ▸ hτ, hb, ?_⟩
  intro d
  let e : (carrier D hA (X := X) (Q := Q)).below
      ((carrier D hA).cell c.1) := ⟨d.1, by
        simpa only [c, leafOccurrence, added_index] using d.2⟩
  have hh := hr e
  have he := row_added D sem hA field fields hp
    (SupportLadderRows.leaf (Nat.succ_pos _) a) e
  change (rows D sem hA field fields hp).E c.1 e =
    ladderRow D hA field fields (SupportLadderRows.leaf (Nat.succ_pos _) a) d.1 at he
  rw [he] at hh
  exact hh.trans (min_eq_left (hmax d))

/-- Cap first, then extract the serving leaf. The witness is globally bounded by
the original cap, and reads every capped physical coordinate. -/
theorem exists_capped_leaf_chart (seed : Q)
    {q : (carrier D hA (X := X) (Q := Q)).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows D sem hA field fields hp) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) :
    ∃ a : Q, ∃ τ : ExtOrd → ExtOrd, Witness (gTop 1) τ ∧
      (∀ x, τ x ≤ γ) ∧ ∀ d,
        τ (ladderRow D hA field fields (SupportLadderRows.leaf (Nat.succ_pos _) a) d.1) =
          min (q d) γ := by
  obtain ⟨a, τ, hw, hb, hr⟩ := exists_leaf_chart D sem hA field fields hp seed (hq.cap hγ)
  exact ⟨a, τ, hw, fun x => (hb x).trans (min_le_right _ _), hr⟩

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.RelativeLadderRankRendering
section _Consolidated_004

/-! # Rendering a new numerical table on a retained ladder anchor

Only field ranks are identified. The installed rows continue to use the birth
catalogue, while the rendered vector reads the incoming numerical values.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd LadderScalarRendering
noncomputable section
variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
variable (D : CellScheme A) (sem : Semantics D) (hA : 0 < A.card)
  (field : Cell D → X) (fields : Q → X → ExtOrd) (hp : ∀ d, D.scope d ≠ A)

def renderWith (a : Q) (p : X → ExtOrd) (C : ExtOrd) :
    Cell (carrier D hA (X := X) (Q := Q)) → ExtOrd :=
  image D hA field fields a (LadderScalarRendering.level (values p) C)

theorem renderWith_old (a : Q) (p : X → ExtOrd) (C : ExtOrd)
    (hr : ∀ x, ranks fields a x = fieldRank p x) (d : Cell D) :
    renderWith D hA field fields a p C (old D hA d) = p (field d) := by
  simp only [renderWith, image, rankIndex_old, hr, field_readback]

theorem renderWith_bound (a : Q) (p : X → ExtOrd) {C : ExtOrd}
    (hC : ∀ x, p x ≤ C) (d : Cell (carrier D hA (X := X) (Q := Q))) :
    renderWith D hA field fields a p C d ≤ C := level_le (values_bound hC) _

theorem renderWith_respects {j : ℕ} (a : Q) (p : X → ExtOrd) {C : ExtOrd}
    (hr : ∀ x, ranks fields a x = fieldRank p x)
    (hC : ∀ x, p x ≤ C) (hv : ∀ x, SelfVis 1 (p x)) (hvis : SelfVis 1 C)
    (ha : RespectsSemanticsBelow sem (A, j) (fun d => p (field d.1))) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, j)
      (fun d => renderWith D hA field fields a p C d.1) := by
  by_cases hz : C = ⊥
  · have he (d : Cell (carrier D hA (X := X) (Q := Q))) :
        renderWith D hA field fields a p C d = ⊥ :=
      le_bot_iff.mp ((renderWith_bound D hA field fields a p hC d).trans_eq hz)
    simp only [he]
    exact ⟨fun _ => (selfVis_bot _).symm, fun c => by
      simpa only [min_self] using TransformsTo.to_bot ((rows D sem hA field fields hp).E c.1),
      fun _ t _ _ => ⟨t, rfl, le_rfl⟩⟩
  · apply image_respects D sem hA field fields hp a _ (level_mono (values_bound hC))
      (level_zero _ _) (level_visible hv hvis)
      (fun _ hi _ => level_pos (bot_not_values _) (values_bound hC) hz hi)
    simpa only [hr, field_readback] using ha

/-- Agreement includes unused rungs and shadows of every retained anchor. -/
theorem renderWith_agreement {a b : Q} {p q : X → ExtOrd} {C h : ExtOrd}
    (hra : ∀ x, ranks fields a x = fieldRank p x)
    (hrb : ∀ x, ranks fields b x = fieldRank q x)
    (ha : ∀ x, p x ≤ C) (hb : ∀ x, q x ≤ C) (hC : h ≤ C)
    (hag : ∀ x, min (p x) h = min (q x) h)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    min (renderWith D hA field fields a p C d) h =
      min (renderWith D hA field fields b q C d) h := by
  rcases cell_cases D hA d with ⟨d, rfl⟩ | ⟨v, rfl⟩
  · rw [renderWith_old D hA field fields a p C hra,
      renderWith_old D hA field fields b q C hrb]; exact hag _
  · have hh := render_cap_agreement (L := rungs (X := X)) (ranks fields)
      (a := a) (b := b) le_rfl hra hrb ha hb hC hag v
    change min (LadderScalarRendering.level (values p) C
      (rankIndex D hA field fields a (added D hA v))) h = _
    rw [rankIndex_added]
    change min (LadderScalarRendering.level (values p) C
      (SupportLadderRows.index (ranks fields) a v)) h =
      min (LadderScalarRendering.level (values q) C
        (rankIndex D hA field fields b (added D hA v))) h
    rw [rankIndex_added]
    exact hh

theorem renderWith_supported (a : Q) (p : X → ExtOrd) (C : ExtOrd)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    renderWith D hA field fields a p C d = ⊥ ∨
      (∃ x, renderWith D hA field fields a p C d = p x) ∨
      renderWith D hA field fields a p C d = C := by
  rcases level_supported (values p) C (rankIndex D hA field fields a d) with hz | hm | hc
  · exact Or.inl hz
  · obtain ⟨_, x, hx⟩ := mem_values.mp hm
    exact Or.inr (Or.inl ⟨x, hx.symm⟩)
  · exact Or.inr (Or.inr hc)

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GrowthOrderedBase
section _Consolidated_005

/-! # The growth catalogue on the actual ordered padded boundary

The donor and private arities may differ. Only grade-one original occurrences
are read by the new rows; all future fields remain in the anchor's complete
rank table. Boundary lawfulness is derived from the literal root attachment.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthOrderedBase
open Transform Value ExtOrd AmalgamationPlan Growth RelativeLadderLayer
noncomputable section

private theorem faceMap_eq {m n : ℕ} (D : SemScheme n) (F : SemScheme m)
    (f : Fin m ↪ Fin n) (hv : Finset.univ.image f ∈ D.scheme.plan)
    (hf : D.restrictFace f hv = F) (d : Cell F.scheme) :
    SemSchemeBoundaryInput.faceMap D F f hv hf d =
      CellScheme.restrictFace.toCell D.scheme f hv (SemScheme.castCell hf.symm d) := by
  subst F
  rfl

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (T : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)

def field (d : Cell I.boundary) : Field I.right.scheme I.left.scheme :=
  match (OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d with
  | .inl c => .inr c
  | .inr c => .inl c.1

theorem field_read (S : State I.right.scheme I.left.scheme) (d : Cell I.boundary) :
    S.profile (field I d) = I.paste S.donorValues S.privateValues d := by
  unfold field WholeDonorBoundary.Input.paste OrderedFaceBoundarySemantics.paste
  change S.profile (match (OrderedFaceBoundary.enumeration
      I.leftScheme I.rightScheme I.shared).symm d with
    | .inl c => .inr c | .inr c => .inl c.1) =
    ProfileFaceUnion.paste I.shared.g S.donorValues S.privateValues
      ((OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d)
  cases (OrderedFaceBoundary.enumeration I.leftScheme I.rightScheme I.shared).symm d <;> rfl

include T in
theorem shared {j : ℕ} {S : State I.right.scheme I.left.scheme} (hs : Admitted X j S)
    (d : Cell I.common.scheme) :
    S.donorValues (I.shared.f d) = S.privateValues (I.shared.g d) := by
  let d' : I.common.scheme.below (Finset.univ, m) :=
    ⟨d, Finset.subset_univ _, by
      have hd := I.common.scheme.grade_le_card_scope d
      have hc := Finset.card_le_univ (I.common.scheme.scope d)
      have hc' : (I.common.scheme.scope d).card ≤ m := by simpa using hc
      exact hd.trans hc'⟩
  let a : I.left.scheme.below (Finset.univ.image I.commonLeft, m) :=
    CappedDonor.bP I.commonLeft I.visibleLeft m
      (CappedDonor.castBelow I.faceLeft.symm (Finset.univ, m) d')
  have ha : a.1 = I.shared.f d := by
    change CellScheme.restrictFace.toCell _ _ _
      (CappedDonor.castBelow I.faceLeft.symm (Finset.univ, m) _).1 = _
    erw [CappedDonor.castBelow_val]
    exact (faceMap_eq _ _ _ _ _ d).symm
  have hb : (rootMap I.common I.commonLeft I.visibleLeft I.faceLeft
      I.commonRight I.visibleRight I.faceRight m a).1 = I.shared.g d := by
    erw [CappedDonor.commonFace_apply]
    have he : (CappedDonor.bP I.commonLeft I.visibleLeft m).symm a =
        CappedDonor.castBelow I.faceLeft.symm (Finset.univ, m) d' :=
      Equiv.symm_apply_apply _ _
    rw [he, CappedDonor.castBelow_castBelow_symm]
    change CellScheme.restrictFace.toCell _ _ _
      (CappedDonor.castBelow I.faceRight.symm (Finset.univ, m) _).1 = _
    erw [CappedDonor.castBelow_val]
    exact (faceMap_eq _ _ _ _ _ d).symm
  have he := hs.shared (T.full a)
  change S.donorValues a.1 = S.privateValues (X.κ (T.full a)).1 at he
  rw [← T.at_occurrence a, ha, hb] at he
  exact he

theorem field_donor (S : State I.right.scheme I.left.scheme) (d : Cell I.left.scheme) :
    S.profile (field I (I.leftFace.map d)) = S.donorValues d :=
  (field_read I S _).trans (I.paste_left _ _ d)

include T in
theorem field_private {j : ℕ} {S : State I.right.scheme I.left.scheme}
    (hs : Admitted X j S) (d : Cell I.right.scheme) :
    S.profile (field I (I.rightFace.map d)) = S.privateValues d :=
  (field_read I S _).trans (I.paste_right _ _ (shared I X T hs) d)

theorem proper (hB : B ⊂ A) (hC : C ⊂ A) (d : Cell I.boundary) :
    I.boundary.scope d ≠ A := by
  rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
      I.leftPlan_le I.rightPlan_le d with ⟨d, rfl⟩ | ⟨d, rfl⟩
  · have hs := I.leftScheme.isPlan.subset_of_mem (I.leftScheme.scope_mem_plan d)
    change I.boundary.scope (I.leftFace.map d) ≠ A
    rw [show I.boundary.scope (I.leftFace.map d) = I.leftScheme.scope d from
      congrArg Prod.fst (I.leftFace.index d)]
    exact fun he => hB.not_ge (he ▸ hs)
  · have hs := I.rightScheme.isPlan.subset_of_mem (I.rightScheme.scope_mem_plan d)
    change I.boundary.scope (I.rightFace.map d) ≠ A
    rw [show I.boundary.scope (I.rightFace.map d) = I.rightScheme.scope d from
      congrArg Prod.fst (I.rightFace.index d)]
    exact fun he => hC.not_ge (he ▸ hs)

include T in
theorem boundary_lawful {S : State I.right.scheme I.left.scheme} (hs : Admitted X 1 S) :
    RespectsSemanticsBelow I.rows (A, 1) (fun d => S.profile (field I d.1)) := by
  let u := CellScheme.zeroAbove (fun d : I.left.scheme.below (Finset.univ, 1) => S.donorValues d.1)
  let v := CellScheme.zeroAbove
    (fun d : I.right.scheme.below (Finset.univ, 1) => S.privateValues d.1)
  have hshared (i : Cell I.common.scheme) : u (I.shared.f i) = v (I.shared.g i) := by
    have hg : I.left.scheme.grade (I.shared.f i) = I.right.scheme.grade (I.shared.g i) :=
      congrArg (fun x : Finset ι × ℕ => x.2) (I.shared.shared i)
    by_cases hd : I.left.scheme.grade (I.shared.f i) ≤ 1
    · have he : I.right.scheme.grade (I.shared.g i) ≤ 1 := hg ▸ hd
      rw [show u (I.shared.f i) = S.donorValues (I.shared.f i) from
        CellScheme.zeroAbove_low _ ⟨_, Finset.subset_univ _, hd⟩,
        show v (I.shared.g i) = S.privateValues (I.shared.g i) from
        CellScheme.zeroAbove_low _ ⟨_, Finset.subset_univ _, he⟩]
      exact shared I X T hs i
    · exact (CellScheme.zeroAbove_high _ hd).trans
        (CellScheme.zeroAbove_high _ (hg ▸ hd)).symm
  have hl := (I.paste_respects hs.donor_lawful.zeroAbove
    hs.private_lawful.zeroAbove hshared).toBelow (A, 1)
  have he : (fun d : I.boundary.below (A, 1) => S.profile (field I d.1)) =
      (fun d => I.paste u v d.1) := by
    funext d
    rw [field_read]
    rcases OrderedFaceBoundaryRows.covered I.leftScheme I.rightScheme I.shared R I.isPlan
        I.leftPlan_le I.rightPlan_le d.1 with ⟨c, hc⟩ | ⟨c, hc⟩
    · have hg : I.left.scheme.grade c ≤ 1 := by
        have hi := d.2.2
        rw [← hc] at hi
        exact (congrArg Prod.snd (I.leftFace.index c)).ge.trans hi
      rw [← hc]
      exact (I.paste_left _ _ c).trans
        ((CellScheme.zeroAbove_low
          (fun d : I.left.scheme.below (Finset.univ, 1) => S.donorValues d.1)
          ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_left u v c).symm)
    · have hg : I.right.scheme.grade c ≤ 1 := by
        have hi := d.2.2
        rw [← hc] at hi
        exact (congrArg Prod.snd (I.rightFace.index c)).ge.trans hi
      rw [← hc]
      exact (I.paste_right _ _ (shared I X T hs) c).trans
        ((CellScheme.zeroAbove_low
          (fun d : I.right.scheme.below (Finset.univ, 1) => S.privateValues d.1)
          ⟨c, Finset.subset_univ _, hg⟩).symm.trans
          (I.paste_right u v hshared c).symm)
  exact he ▸ hl

instance : Fintype (Catalogue X 1) := Fintype.ofFinite _
abbrev fields (a : Catalogue X 1) := a.val

include T in
theorem anchor_lawful (a : Catalogue X 1) :
    RespectsSemanticsBelow I.rows (A, 1) (fun d => a.val (field I d.1)) := by
  obtain ⟨S, hs, he⟩ := a.property.2
  rw [← he]
  exact boundary_lawful I X T hs

include T in
theorem consistent (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A) :
    (rows I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)).IsConsistent :=
  RelativeLadderLayer.consistent _ _ _ _ _ _ I.consistent (anchor_lawful I X T)

theorem coded (hA : 0 < A.card) (hB : B ⊂ A) (hC : C ⊂ A) :
    (rows I.boundary I.rows hA (field I) (fields I X) (proper I hB hC)).IsCoded :=
  RelativeLadderLayer.coded _ _ _ _ _ _ I.coded

end
end VaughtConjecture.Knight.GrowthOrderedBase

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.LadderWeightedSuccessor
section _Consolidated_006

/-! # A weighted grade-two successor of the installed ladder

The scalar input distinguishes retained birth-grade anchors from upper sources.
Only an upper source must have a lawful grade-two original restriction. Physical
predecessor lawfulness, bounds and prefix equations are constructed from the
grade-one renderer, including all unused rungs and shadows. Every weighted node
has a separately installed ceiling parent, including nodes of weight bottom.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.LadderWeightedSuccessor
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section
variable {ι X Q U V : Type*} [DecidableEq ι]
  [Fintype X] [Fintype Q] [Fintype U] [Fintype V] {A : Finset ι}

/-- Only original scalar conditions are supplied. None of the physical
predecessor receipts consumed by the weighted installer is a field. -/
structure Input (D : CellScheme A) where
  sem : Semantics D
  proper : ∀ d : Cell D, D.scope d ≠ A
  height : 2 ≤ A.card
  field : Cell D → X
  fields : Q → X → ExtOrd
  birth : ∀ a, RespectsSemanticsBelow sem (A, 1) (fun d => fields a (field d.1))
  anchor : U → Q
  upper : U → X → ExtOrd
  rank_match : ∀ u x, RelativeLadderLayer.ranks fields (anchor u) x =
    LadderScalarRendering.fieldRank (upper u) x
  incoming : ∀ u, RespectsSemanticsBelow sem (A, 2) (fun d => upper u (field d.1))
  visible : ∀ u x, SelfVis 1 (upper u x)
  grid : Finset ExtOrd
  bot_mem : ⊥ ∈ grid
  ceiling : ExtOrd
  ceiling_mem : ceiling ∈ grid
  grid_bound : ∀ h ∈ grid, h ≤ ceiling
  grid_visible : ∀ h ∈ grid, SelfVis 2 h
  bounded : ∀ u x, upper u x ≤ ceiling
  nodeField : V → X
  node_visible : ∀ u v, SelfVis 2 (upper u (nodeField v))

namespace Input
variable {D : CellScheme A} (I : Input (X := X) (Q := Q) (U := U) (V := V) D)

abbrev one : 0 < A.card := lt_of_lt_of_le (by decide : 0 < 2) I.height
abbrev lower := RelativeLadderLayer.carrier D I.one (X := X) (Q := Q)
abbrev lowerRows := RelativeLadderLayer.rows D I.sem I.one I.field I.fields I.proper
abbrev Node := U × Option V
abbrev carrier := SourceLayerCarrier.scheme I.lower (Node (U := U) (V := V)) 2
  (by decide) I.height
abbrev old (d : Cell I.lower) : Cell I.carrier :=
  SourceLayerCarrier.toCell I.lower (Node (U := U) (V := V)) 2 (by decide) I.height (.inl d)
abbrev added (v : Node (U := U) (V := V)) : Cell I.carrier :=
  SourceLayerCarrier.toCell I.lower (Node (U := U) (V := V)) 2 (by decide) I.height (.inr v)

omit [Fintype U] [Fintype V] in
theorem separation (d : Cell I.lower) : ¬ GradedLe (A, 2) (I.lower.cell d) := by
  rcases RelativeLadderLayer.cell_cases D I.one d with ⟨x, rfl⟩ | ⟨v, rfl⟩
  · rw [RelativeLadderLayer.old_index]
    exact SeparatedSourceLayerCarrier.separated_of_proper D 2 I.proper x
  · rw [RelativeLadderLayer.added_index]
    exact fun h => (by omega : ¬ 2 ≤ 1) h.2

abbrev controller := SeparatedSourceLayerCarrier.controller I.lower (Node (U := U) (V := V))
  2 (by decide) I.height
abbrev member := (SeparatedSourceLayerCarrier.controllerEquiv I.lower (Node (U := U) (V := V))
  2 (by decide) I.height I.separation).symm
@[simp] theorem member_controller (v : Node (U := U) (V := V)) :
    I.member (I.controller v) = v := Equiv.symm_apply_apply _ v

def predecessor (u : U) : Cell I.lower → ExtOrd :=
  RelativeLadderLayer.renderWith D I.one I.field I.fields (I.anchor u) (I.upper u) I.ceiling

omit [Fintype U] [Fintype V] in
theorem predecessor_lawful (u : U) : RespectsSemanticsBelow I.lowerRows (A, 2)
    (fun d => I.predecessor u d.1) :=
  RelativeLadderLayer.renderWith_respects D I.sem I.one I.field I.fields I.proper _ _
    (I.rank_match u) (I.bounded u) (I.visible u)
    ((I.grid_visible _ I.ceiling_mem).mono (by decide)) (I.incoming u)

omit [Fintype U] [Fintype V] in
theorem predecessor_bound (u : U) (d : Cell I.lower) : I.predecessor u d ≤ I.ceiling :=
  RelativeLadderLayer.renderWith_bound D I.one I.field I.fields _ _ (I.bounded u) d

omit [Fintype U] [Fintype V] in
theorem predecessor_prefix (u v : U) {h : ExtOrd} (hh : h ≤ I.ceiling)
    (hag : Agree (I.upper u) (I.upper v) h) (d : Cell I.lower) :
    min (I.predecessor u d) h = min (I.predecessor v d) h :=
  RelativeLadderLayer.renderWith_agreement D I.one I.field I.fields
    (I.rank_match u) (I.rank_match v) (I.bounded u) (I.bounded v) hh hag d

def lowerVector (u : U) (d : Cell I.carrier) : ExtOrd :=
  match SourceLayerCarrier.toOcc I.lower (Node (U := U) (V := V)) 2 (by decide) I.height d with
  | .inl x => I.predecessor u x
  | .inr _ => ⊥

theorem lowerVector_old (u : U) (d : Cell I.lower) :
    I.lowerVector u (I.old d) = I.predecessor u d := by
  simp only [lowerVector, old, SourceLayerCarrier.toOcc_toCell]

def data : ScopedSourcePrefixLayer.Data I.carrier 2 X where
  base := SeparatedSourceLayerCarrier.base I.lower (Node (U := U) (V := V)) 2
    (by decide) I.height I.separation I.lowerRows
  separated c hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact I.separation x
  grid := I.grid
  bot_mem := I.bot_mem
  ceiling := I.ceiling
  ceiling_mem := I.ceiling_mem
  grid_bound := I.grid_bound
  grid_visible := I.grid_visible
  boundary q := I.upper (I.member q).1
  lower q := I.lowerVector (I.member q).1
  lower_bound q d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    rw [lowerVector_old]
    exact I.predecessor_bound _ x
  lower_lawful q c hg hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height c hc
    apply (SeparatedSourceLayerCarrier.base_respects_iff I.lower (Node (U := U) (V := V))
      2 (by decide) I.height I.separation I.lowerRows x _).mpr
    change RespectsSemanticsBelow I.lowerRows _ (fun d => I.lowerVector _ (I.old d.1))
    have hx : GradedLe (I.lower.cell x) (A, 2) :=
      ⟨I.lower.isPlan.subset_of_mem (I.lower.scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell,
          SourceLayerCarrier.index] using hg⟩
    simpa only [lowerVector_old, CellScheme.below.mono] using (I.predecessor_lawful _).mono hx
  grid_agreement p q h hh hag d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    simpa only [lowerVector_old] using I.predecessor_prefix _ _ (I.grid_bound h hh) hag x

def nodeWeight (v : Node (U := U) (V := V)) : ExtOrd :=
  match v.2 with
  | none => I.ceiling
  | some x => I.upper v.1 (I.nodeField x)
def weight (q : Controller I.carrier 2) : ExtOrd := I.nodeWeight (I.member q)

theorem weight_visible (q : Controller I.carrier 2) : SelfVis 2 (I.weight q) := by
  unfold weight nodeWeight
  split
  · exact I.grid_visible _ I.ceiling_mem
  · exact I.node_visible _ _

theorem weight_bound (q : Controller I.carrier 2) : I.weight q ≤ I.ceiling := by
  unfold weight nodeWeight
  split
  · exact le_rfl
  · exact I.bounded _ _

theorem parent (q : Controller I.carrier 2) :
    ∃ p, I.data.boundary p = I.data.boundary q ∧ I.weight p = I.data.ceiling := by
  refine ⟨I.controller ((I.member q).1, none), ?_, ?_⟩
  · change I.upper (I.member (I.controller _)).1 = _
    rw [member_controller]; rfl
  · simp only [weight, member_controller, nodeWeight]; rfl

abbrev rows := WeightedSourcePrefixLayer.rows I.data I.weight I.weight_visible
abbrev source (u : U) := WeightedSourcePrefixLayer.master I.data I.weight (I.controller (u, none))

theorem source_lawful (u : U) : RespectsSemanticsBelow I.rows (A, 2)
    (fun d => I.source u d.1) :=
  WeightedSourcePrefixLayer.master_respects I.data I.weight I.weight_visible I.parent _

theorem inherited_row (c : Cell I.lower) (d : I.lower.below (I.lower.cell c)) :
    I.rows.E (I.old c) (SeparatedSourceLayerCarrier.ownerEquiv I.lower (Node (U := U) (V := V))
      2 (by decide) I.height I.separation c d) = I.lowerRows.E c d := by
  rw [WeightedSourcePrefixLayer.row_old _ _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separation c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ I.separation _ c d

theorem consistent (hs : I.sem.IsConsistent) : I.rows.IsConsistent := by
  apply WeightedSourcePrefixLayer.consistent I.data I.weight I.weight_visible I.parent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
    2 (by decide) I.height c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff I.lower (Node (U := U) (V := V))
    2 (by decide) I.height I.separation I.lowerRows x _).mpr
  simpa only [Function.comp_def, data, SeparatedSourceLayerCarrier.base_old] using
    RelativeLadderLayer.consistent D I.sem I.one I.field I.fields I.proper hs I.birth x

theorem source_old (u : U) (d : Cell I.lower) : I.source u (I.old d) = I.predecessor u d := by
  rw [source, WeightedSourcePrefixLayer.master_old _ _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separation d)]
  change I.lowerVector (I.member (I.controller (u, none))).1 (I.old d) = _
  rw [member_controller, lowerVector_old]

theorem source_original (u : U) (d : Cell D) :
    I.source u (I.old (RelativeLadderLayer.old D I.one d)) = I.upper u (I.field d) := by
  rw [source_old]
  exact RelativeLadderLayer.renderWith_old D I.one I.field I.fields _ _ _ (I.rank_match u) d

theorem source_prefix (u v : U) {h : ExtOrd} (hh : h ∈ I.grid)
    (hag : Agree (I.upper u) (I.upper v) h)
    (d : I.carrier.below (A, 2)) : min (I.source u d.1) h = min (I.source v d.1) h := by
  apply WeightedSourcePrefixLayer.master_prefix I.data I.weight hh (q := I.controller (v, none))
    (p := I.controller (u, none)) ?_ d
  change Agree (I.upper (I.member (I.controller _)).1)
    (I.upper (I.member (I.controller _)).1) h
  simpa only [member_controller] using hag

/-- Higher proper original owners retain their own lawful domains. No grade
bound on the entire inherited carrier is used. -/
theorem source_below_lawful {j : ℕ} (u : U)
    (hj : RespectsSemanticsBelow I.sem (A, j)
      (fun d => I.upper u (I.field d.1))) :
    RespectsSemanticsBelow I.rows (A, j) (fun d => I.source u d.1) := by
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  by_cases hc : I.carrier.cell c.1 = (A, 2)
  · exact GradeCutLayerRows.cast_respects I.carrier I.rows hc.symm (I.source_lawful u)
  · obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height c.1 hc
    have hxc : GradedLe (I.lower.cell x) (A, j) := by
      simpa only [hx, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using c.2
    rw [hx]
    apply (WeightedSourcePrefixLayer.old_respects_iff I.data I.weight I.weight_visible
      (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separation x)).mpr
    apply (SeparatedSourceLayerCarrier.base_respects_iff I.lower (Node (U := U) (V := V))
      2 (by decide) I.height I.separation I.lowerRows x _).mpr
    have h := (RelativeLadderLayer.renderWith_respects D I.sem I.one I.field I.fields I.proper
      (I.anchor u) (I.upper u) (I.rank_match u) (I.bounded u) (I.visible u)
      ((I.grid_visible _ I.ceiling_mem).mono (by decide : 1 ≤ 2)) hj).mono hxc
    simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
      source_old, predecessor, CellScheme.below.mono] using h

theorem source_bound (u : U) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ 2) :
    I.source u d ≤ I.ceiling :=
  WeightedSourcePrefixLayer.master_bound I.data I.weight _ d hd

theorem node_diagonal (v : Node (U := U) (V := V)) :
    I.rows.E (I.added v) ⟨I.added v, GradedLe.refl _⟩ = I.nodeWeight v := by
  have h := WeightedSourcePrefixLayer.diagonal I.data I.weight I.weight_visible I.weight_bound
    (I.controller v)
  change I.rows.E (I.controller v).1 ⟨(I.controller v).1, GradedLe.refl _⟩ = _
  exact h.trans (congrArg I.nodeWeight (I.member_controller v))

theorem source_parent (u : U) : I.source u (I.added (u, none)) = I.ceiling := by
  change WeightedSourcePrefixLayer.master I.data I.weight (I.controller (u, none))
    (I.controller (u, none)).1 = _
  rw [WeightedSourcePrefixLayer.master_new]
  change min (cut I.grid _ _) (I.weight (I.controller (u, none))) = _
  simp only [data, member_controller, weight, nodeWeight]
  rw [cut_refl I.ceiling_mem I.grid_bound, min_self]

theorem weight_kind (q : Controller I.carrier 2) :
    I.weight q = I.data.ceiling ∨ ∃ x, I.weight q = I.data.boundary q x := by
  unfold weight nodeWeight
  split
  · exact Or.inl rfl
  · exact Or.inr ⟨I.nodeField _, rfl⟩

omit [Fintype U] [Fintype V] in
theorem predecessor_supported (u : U) (d : Cell I.lower) :
    OrbitPrefixSupport.Supported 2 (I.grid : Set ExtOrd) (I.upper u)
      (I.predecessor u d) := by
  rcases RelativeLadderLayer.renderWith_supported D I.one I.field I.fields
      (I.anchor u) (I.upper u) I.ceiling d with hz | ⟨x, hx⟩ | hc
  · exact Or.inl hz
  · rw [show I.predecessor u d = I.upper u x from hx]
    rcases ExtOrd.cases (I.upper u x) with hb | ht | ⟨v, hv⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inr ⟨x, 2, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
    · by_cases hi : finitePart v < 2
      · exact Or.inr (Or.inr ⟨x, finitePart v, hi.le, by
          rw [hv, extVisibilityReplace_of_finitePart_lt hi, limitPart_add_finitePart]⟩)
      · exact Or.inr (Or.inr ⟨x, 2, le_rfl, by
          rw [hv, extVisibilityReplace_of_le_finitePart (not_lt.mp hi)]⟩)
  · apply Or.inr; apply Or.inl
    change RelativeLadderLayer.renderWith D I.one I.field I.fields _ _ _ _ ∈ I.grid
    rw [hc]; exact I.ceiling_mem

theorem source_supported (u : U) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ 2) :
    OrbitPrefixSupport.Supported 2 (I.grid : Set ExtOrd)
      (I.upper u) (I.source u d) := by
  have h := WeightedSourcePrefixLayer.master_supported I.data I.weight I.weight_visible
    I.weight_kind (fun q d _ hn => ?_) (I.controller (u, none)) d hd
  · simpa only [source, data, member_controller] using h
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hn
    change OrbitPrefixSupport.Supported 2 (I.grid : Set ExtOrd)
      (I.upper (I.member q).1) (I.lowerVector _ (I.old x))
    rw [lowerVector_old]
    exact I.predecessor_supported (I.member q).1 x

theorem source_prefix_all (u v : U) {h : ExtOrd} (hh : h ∈ I.grid)
    (hag : Agree (I.upper u) (I.upper v) h) (d : Cell I.carrier) :
    min (I.source u d) h = min (I.source v d) h := by
  by_cases hd : I.carrier.cell d = (A, 2)
  · exact I.source_prefix u v hh hag ⟨d, hd.symm ▸ GradedLe.refl _⟩
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    rw [source_old, source_old]
    exact I.predecessor_prefix u v (I.grid_bound h hh) hag x

theorem source_supported_all (u : U) (d : Cell I.carrier) :
    OrbitPrefixSupport.Supported 2 (I.grid : Set ExtOrd)
      (I.upper u) (I.source u d) := by
  by_cases hd : I.carrier.cell d = (A, 2)
  · exact I.source_supported u d (by simp only [CellScheme.grade, hd, le_refl])
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    rw [source_old]
    exact I.predecessor_supported u x

theorem source_bound_all (u : U) (d : Cell I.carrier) : I.source u d ≤ I.ceiling := by
  by_cases hd : I.carrier.cell d = (A, 2)
  · exact I.source_bound u d (by simp only [CellScheme.grade, hd, le_refl])
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence I.lower (Node (U := U) (V := V))
      2 (by decide) I.height d hd
    rw [source_old]
    exact I.predecessor_bound u x

/-- Literal original rows survive both layers, on the composed actual domains. -/
theorem original_row (c : Cell D) (d : D.below (D.cell c)) :
    I.rows.E (I.old (RelativeLadderLayer.old D I.one c))
      (SeparatedSourceLayerCarrier.ownerEquiv I.lower (Node (U := U) (V := V))
        2 (by decide) I.height I.separation _
        (RelativeLadderLayer.ownerEquiv D I.one I.proper c d)) = I.sem.E c d := by
  rw [I.inherited_row]
  exact RelativeLadderLayer.inherited_row D I.sem I.one I.field I.fields I.proper c d

end Input
end
end VaughtConjecture.Knight.LadderWeightedSuccessor

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.RelativeLadderDecodedPrefix
section _Consolidated_007

/-! # Decoded agreement on the complete installed ladder

The two renderings use one fixed outer ceiling. Scalar agreement and fixation
imply agreement on every actual occurrence, not just original readouts. Support
and the raw physical prefix are derived from the complete rank table. In
particular there is no shortness hypothesis on the long grade-one tips.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd LadderScalarRendering
noncomputable section
variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
variable (D : CellScheme A) (hA : 0 < A.card)
  (field : Cell D → X) (fields : Q → X → ExtOrd)

/-- Complete physical receipt, including unused ranks, foreign rungs and all
ceiling parents. No physical-support or physical-agreement premise is required. -/
theorem renderWith_decoded_agreement {a b : Q} {p q : X → ExtOrd} {C h : ExtOrd}
    (hra : ∀ x, ranks fields a x = fieldRank p x)
    (hrb : ∀ x, ranks fields b x = fieldRank q x)
    (ha : ∀ x, p x ≤ C) (hb : ∀ x, q x ≤ C) (hC : h ≤ C)
    (hag : ∀ x, min (p x) h = min (q x) h)
    {σ : ExtOrd → ExtOrd} (hm : Monotone σ) (hbot : σ ⊥ = ⊥)
    (hreach : h ≤ σ h) (hfix : ∀ x, p x < h → σ (p x) = p x)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    min (σ (renderWith D hA field fields b q C d)) h =
      min (renderWith D hA field fields a p C d) h := by
  let u := renderWith D hA field fields a p C d
  let v := renderWith D hA field fields b q C d
  have hpref : min u h = min v h :=
    renderWith_agreement D hA field fields hra hrb ha hb hC hag d
  have hcap : min (σ u) h = min u h := by
    by_cases hu : u < h
    · have he : σ u = u := by
        rcases renderWith_supported D hA field fields a p C d with hz | ⟨x, hx⟩ | hc
        · change u = ⊥ at hz
          rw [hz, hbot]
        · change u = p x at hx
          rw [hx] at hu ⊢
          exact hfix x hu
        · exact (not_lt_of_ge hC (hc ▸ hu)).elim
      rw [he]
    · have hle := le_of_not_gt hu
      rw [min_eq_right hle, min_eq_right (hreach.trans (hm hle))]
  calc
    min (σ v) h = min (σ (min v h)) h := by
      rw [hm.map_min, min_assoc, min_eq_right hreach]
    _ = min (σ (min u h)) h := by rw [hpref]
    _ = min (σ u) h := by rw [hm.map_min, min_assoc, min_eq_right hreach]
    _ = min u h := hcap

/-- Once original restrictions are lawful, the actual installed rows are lawful
after decoding. Lawfulness transport is used once, after all cap equations.
Neither selected renderings at different grades nor short ladder tips are used. -/
theorem renderWith_decoded_respects (sem : Semantics D) (hp : ∀ d, D.scope d ≠ A)
    {j k : ℕ} (hjk : j ≤ k) {a b : Q} {p q : X → ExtOrd} {C h : ExtOrd}
    (hra : ∀ x, ranks fields a x = fieldRank p x)
    (hrb : ∀ x, ranks fields b x = fieldRank q x)
    (ha : ∀ x, p x ≤ C) (hb : ∀ x, q x ≤ C) (hC : h ≤ C)
    (hvp : ∀ x, SelfVis 1 (p x)) (hvq : ∀ x, SelfVis 1 (q x)) (hvC : SelfVis 1 C)
    (hlp : RespectsSemanticsBelow sem (A, j) (fun d => p (field d.1)))
    (hlq : RespectsSemanticsBelow sem (A, j) (fun d => q (field d.1)))
    (hag : ∀ x, min (p x) h = min (q x) h)
    {σ : ExtOrd → ExtOrd} (hσ : Witness (gTop k) σ) (hpos : h ≠ ⊥)
    (hreach : h ≤ σ h) (hfix : ∀ x, p x < h → σ (p x) = p x) :
    RespectsSemanticsBelow (rows D sem hA field fields hp) (A, j)
      (fun d => σ (renderWith D hA field fields b q C d.1)) := by
  have hp' := renderWith_respects D sem hA field fields hp a p hra ha hvp hvC hlp
  have hq' := renderWith_respects D sem hA field fields hp b q hrb hb hvq hvC hlq
  exact SharpWitnessComposition.map_respects_of_positive_cap_agreement hq' hp'
    (fun d => d.2.2.trans hjk) (SharpWitnessComposition.boundedMap_of_witness hσ) hpos
    (fun d => renderWith_decoded_agreement D hA field fields hra hrb ha hb hC hag
      hσ.mono hσ.bot hreach hfix d.1)

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.RungTableRendering
section _Consolidated_008

/-! # Exact decoding of the complete rung table

The numerical table is defined at every retained anchor and every rung, even
when the input profile has no chosen anchor in the catalogue. Prefix agreement
does not need catalogue coverage. Lawfulness is asserted only when an actual
anchor has the input's rank profile.

Decoding a normalized table recovers its entire ceiling-filled table, not just
the represented field values. This is the base identity used by the recursive
renderer; it does not assert exact restriction between construction grades.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RungTableRendering
open Transform Value ExtOrd LadderScalarRendering
noncomputable section
variable {X B : Type*} [Fintype X] {H : ℕ}

/-- A monotone finite round trip transports every occupied and unused level. -/
theorem level_decode (p : X → ExtOrd) {f g : ExtOrd → ExtOrd}
    (hf : Monotone f) (hg : Monotone g) (hfbot : f ⊥ = ⊥) (hgbot : g ⊥ = ⊥)
    (hinv : ∀ d, g (f (p d)) = p d) (C : ExtOrd) (i : ℕ) :
    g (LadderScalarRendering.level (values (fun d => f (p d))) C i) =
      LadderScalarRendering.level (values p) (g C) i := by
  classical
  have hpos (d : X) : f (p d) ≠ ⊥ ↔ p d ≠ ⊥ := by
    constructor
    · intro h he; exact h (he ▸ hfbot)
    · intro h he
      exact h ((hinv d).symm.trans ((congrArg g he).trans hgbot))
  have himage : values (fun d => f (p d)) = (values p).image f := by
    ext y
    constructor
    · intro hy
      obtain ⟨hy, d, rfl⟩ := mem_values.mp hy
      exact Finset.mem_image.mpr ⟨p d, mem_values.mpr ⟨(hpos d).mp hy, d, rfl⟩, rfl⟩
    · intro hy
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hy
      obtain ⟨hx, d, rfl⟩ := mem_values.mp hx
      exact mem_values.mpr ⟨(hpos d).mpr hx, d, rfl⟩
  have hcard : (values (fun d => f (p d))).card = (values p).card := by
    rw [himage]
    apply Finset.card_image_of_injOn
    intro x hx y hy he
    obtain ⟨_, d, rfl⟩ := mem_values.mp hx
    obtain ⟨_, e, rfl⟩ := mem_values.mp hy
    simpa only [hinv] using congrArg g he
  have hr := ReceivingCatalogueRanks.fieldRank_of_leftInverse p hf hg hfbot hgbot hinv
  unfold LadderScalarRendering.level
  rw [hcard]
  split_ifs with hi
  · rfl
  · apply le_antisymm
    · by_cases hn : ((values (fun d => f (p d))).filter
          (fun x => rank (values (fun d => f (p d))) x ≤ i)).Nonempty
      · obtain ⟨x, hx, he⟩ := Finset.sup_mem_of_nonempty (f := id) hn
        rw [← he]
        obtain ⟨hxv, hxi⟩ := Finset.mem_filter.mp hx
        obtain ⟨hx, d, rfl⟩ := mem_values.mp hxv
        simp only [id_eq, hinv]
        apply Finset.le_sup (f := id)
        refine Finset.mem_filter.mpr ⟨mem_values.mpr ⟨(hpos d).mp hx, d, rfl⟩, ?_⟩
        change fieldRank p d ≤ i
        change fieldRank (fun e => f (p e)) d ≤ i at hxi
        rwa [hr d] at hxi
      · rw [Finset.not_nonempty_iff_eq_empty.mp hn, Finset.sup_empty, hgbot]
        exact bot_le
    · apply Finset.sup_le
      intro x hx
      obtain ⟨hxv, hxi⟩ := Finset.mem_filter.mp hx
      obtain ⟨hx, d, rfl⟩ := mem_values.mp hxv
      rw [← hinv d]
      apply hg
      apply Finset.le_sup (f := id)
      refine Finset.mem_filter.mpr ⟨mem_values.mpr ⟨(hpos d).mpr hx, d, rfl⟩, ?_⟩
      change fieldRank (fun e => f (p e)) d ≤ i
      rw [hr d]
      exact hxi

/-- The full rank table, including foreign anchors and the unused ceiling tail. -/
def render (ranks : B → X → ℕ) (p : X → ExtOrd) (C : ExtOrd)
    (v : RungOnlyLadder.Point H B) : ExtOrd :=
  LadderScalarRendering.level (values p) C
    (min (FiniteProfileControllers.cut H (fieldRank p) (ranks v.1)) (v.2.val + 1))

theorem render_eq_image (ranks : B → X → ℕ) (a : B) (p : X → ExtOrd) (C : ExtOrd)
    (ha : ranks a = fieldRank p) (v : RungOnlyLadder.Point H B) :
    render ranks p C v =
      RungOnlyLadder.image ranks a (LadderScalarRendering.level (values p) C) v := by
  simp only [render, RungOnlyLadder.image, RungOnlyLadder.toFull,
    SupportLadderRows.image, SupportLadderRows.index, SupportLadderRows.rung,
    SupportLadderRows.parent, SupportLadderRows.ceiling, ha]

theorem render_lawful [Finite B] (ranks : B → X → ℕ) (a : B)
    {p : X → ExtOrd} {C : ExtOrd} (ha : ranks a = fieldRank p)
    (hp : ∀ d, SelfVis 1 (p d)) (hC : SelfVis 1 C) (hb : ∀ d, p d ≤ C) :
    RungOnlyLadder.Lawful (H := H) ranks (render ranks p C) := by
  have he : render (H := H) ranks p C =
      RungOnlyLadder.restrict (LadderScalarRendering.render ranks a p C) := by
    funext v
    exact render_eq_image ranks a p C ha v
  rw [he]
  exact RungOnlyLadder.Lawful.restrict (LadderScalarRendering.render_lawful ranks a hp hC hb)

/-- No anchor realizing either input is required for the numerical prefix theorem. -/
theorem render_agreement (ranks : B → X → ℕ) {p q : X → ExtOrd} {C h : ExtOrd}
    (hH : Fintype.card X + 1 ≤ H) (hp : ∀ d, p d ≤ C) (hq : ∀ d, q d ≤ C)
    (hC : h ≤ C) (hag : SourcePrefixRows.Agree p q h) :
    SourcePrefixRows.Agree (render (H := H) ranks p C) (render ranks q C) h := by
  let extended : B ⊕ Bool → X → ℕ := Sum.elim ranks
    (fun b => if b then fieldRank p else fieldRank q)
  intro v
  exact LadderScalarRendering.render_cap_agreement extended
    (a := .inr true) (b := .inr false) hH (fun _ => rfl) (fun _ => rfl)
    hp hq hC hag (.inl v.1, .inl v.2)

theorem render_bound (ranks : B → X → ℕ) {p : X → ExtOrd} {C : ExtOrd}
    (hb : ∀ d, p d ≤ C) (v : RungOnlyLadder.Point H B) : render ranks p C v ≤ C :=
  level_le (values_bound hb) _

theorem render_supported (ranks : B → X → ℕ) (p : X → ExtOrd) (C : ExtOrd)
    (v : RungOnlyLadder.Point H B) :
    render ranks p C v = ⊥ ∨ (∃ d, render ranks p C v = p d) ∨ render ranks p C v = C := by
  rcases level_supported (values p) C _ with hb | hv | hc
  · exact Or.inl hb
  · obtain ⟨_, d, hd⟩ := mem_values.mp hv
    exact Or.inr (Or.inl ⟨d, hd.symm⟩)
  · exact Or.inr (Or.inr hc)

/-- Exact whole-base decoding, with no omission of unused ranks or spare tips. -/
theorem decode_normalized (ranks : B → X → ℕ) (j : ℕ) (p : X → ExtOrd)
    (hp : ∀ d, p d ≠ ⊤) {G : Finset ExtOrd} {C D : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (hD : PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G C D = C)
    (v : RungOnlyLadder.Point H B) :
    PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G C
      (render ranks (PairedSlotEncoding.normalize j p) D v) = render ranks p C v := by
  let f := PairedSlotIncoming.encoder j (PairedSlotEncoding.values p)
  let g := PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G C
  have hf := PairedSlotIncoming.encoder_bounded j (PairedSlotEncoding.values p)
  have hg : Witness (gTop j) g := PairedSlotDecoder.decode_witness hG hC
  have hinv (d : X) : g (f (p d)) = p d := by
    dsimp only [f, g]
    rw [PairedSlotIncoming.encoder_profile]
    exact PairedSlotDecoder.decode_normalize hG hC hp d
  have hr : fieldRank (PairedSlotEncoding.normalize j p) = fieldRank p :=
    funext (ReceivingCatalogueRanks.fieldRank_normalize j p hp)
  unfold render
  rw [hr]
  have he := level_decode p hf.mono hg.mono hf.bot hg.bot hinv D
    (min (FiniteProfileControllers.cut H (fieldRank p) (ranks v.1)) (v.2.val + 1))
  simpa only [f, g, PairedSlotIncoming.encoder_profile, hD] using he

end
end VaughtConjecture.Knight.RungTableRendering

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.RecursiveRungRendering
section _Consolidated_009

/-! # Recursive raw rows and rendered prefixes over the long rung base

Stage `n` retains the entire rung base and the leaf catalogues of grades
2 through `n + 1`. The catalogue and every occurrence are fixed before an
input is rendered. Raw rows use the previous renderer at the new native grid;
rendered vectors apply one outer paired-slot decoder to the normalized row.

The prefix theorem is proved by grade induction, not carried as a field of
an invariant. Support follows from the outer decoder. The exact base formula
includes every unused rung and follows from whole-table decoding.

These are numerical master vectors, including complete original fields. No
admission, geometric installation, consistency, or bountifulness is asserted.
In particular, retaining the occurrence type does not assert equality of
independently selected renderings at different construction grades.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RecursiveRungRendering
open Transform Value ExtOrd SourcePrefixRows
open PairedSlotEncoding PairedSlotComparison
noncomputable section

universe u v
variable {X : Type u} {B : Type v} [Fintype X] {Q : ℕ → Type v}

abbrev height (X : Type*) [Fintype X] : ℕ := Fintype.card X + 1
abbrev Base (X B : Type*) [Fintype X] := RungOnlyLadder.Point (height X) B

/-- Every earlier leaf and every base rung stays a separate coordinate. -/
def Aux (X : Type u) (B : Type v) [Fintype X] (Q : ℕ → Type v) : ℕ → Type v
  | 0 => Base X B
  | n + 1 => Aux X B Q n ⊕ Q (n + 2)

instance [Fintype B] [∀ j, Fintype (Q j)] (n : ℕ) : Fintype (Aux X B Q n) := by
  induction n with
  | zero => exact inferInstanceAs (Fintype (Base X B))
  | succ n ih =>
    letI := ih
    exact inferInstanceAs (Fintype (Aux X B Q n ⊕ Q (n + 2)))

abbrev Point (X : Type u) (B : Type v) [Fintype X] (Q : ℕ → Type v) (n : ℕ) :=
  X ⊕ Aux X B Q n
abbrev grid (X : Type*) [Fintype X] (j : ℕ) := sourceGrid j (Fintype.card X)
abbrev ceiling (X : Type*) [Fintype X] (j : ℕ) := CanonicalFieldLayer.ceiling j X

def baseAt : (n : ℕ) → Base X B → Aux X B Q n
  | 0, v => v
  | n + 1, v => .inl (baseAt n v)

variable (ranks : B → X → ℕ) (fields : (j : ℕ) → Q j → X → ExtOrd)

/-- Native lower calls use the upper profile's own numerical values. -/
def renderAux : (n : ℕ) → (X → ExtOrd) → Finset ExtOrd → ExtOrd → Aux X B Q n → ExtOrd
  | 0, p, _, C, v => RungTableRendering.render ranks p C v
  | n + 1, p, G, C, v =>
    PairedSlotDecoder.decode (n + 2) (values p) G C
      (Sum.elim
        (renderAux n (normalize (n + 2) p) (grid X (n + 2)) (ceiling X (n + 2)))
        (fun q => cut (grid X (n + 2)) (normalize (n + 2) p) (fields (n + 2) q)) v)

def rawAux (n : ℕ) (a : X → ExtOrd) : Aux X B Q (n + 1) → ExtOrd :=
  Sum.elim (renderAux ranks fields n a (grid X (n + 2)) (ceiling X (n + 2)))
    (fun q => cut (grid X (n + 2)) a (fields (n + 2) q))

def render (n : ℕ) (p : X → ExtOrd) (G : Finset ExtOrd) (C : ExtOrd) :
    Point X B Q n → ExtOrd := Sum.elim p (renderAux ranks fields n p G C)

def raw (n : ℕ) (a : X → ExtOrd) : Point X B Q (n + 1) → ExtOrd :=
  Sum.elim a (rawAux ranks fields n a)

theorem renderAux_succ (n : ℕ) (p : X → ExtOrd) (G : Finset ExtOrd) (C : ExtOrd)
    (v : Aux X B Q (n + 1)) :
    renderAux ranks fields (n + 1) p G C v =
      PairedSlotDecoder.decode (n + 2) (values p) G C
        (rawAux ranks fields n (normalize (n + 2) p) v) := rfl

theorem render_field (n : ℕ) (p : X → ExtOrd) (G : Finset ExtOrd) (C : ExtOrd) (d : X) :
    render ranks fields n p G C (.inl d) = p d := rfl

theorem raw_lower (n : ℕ) (a : X → ExtOrd) (v : Aux X B Q n) :
    rawAux ranks fields n a (.inl v) =
      renderAux ranks fields n a (grid X (n + 2)) (ceiling X (n + 2)) v := rfl

private theorem normalized_bound (j : ℕ) {p : X → ExtOrd} (hp : ∀ d, p d ≠ ⊤) (d : X) :
    normalize j p d ≤ ceiling X j := by
  apply (PairedSlotProfiles.normalize_le_ceiling hp d).trans
  apply ofOrd_le_ofOrd.mpr
  exact add_le_add (by gcongr; omega) le_rfl

private theorem normalized_proper (j : ℕ) {p : X → ExtOrd} (hp : ∀ d, p d ≠ ⊤) :
    ∀ d, normalize j p d ≠ ⊤ :=
  (CanonicalPairedProfiles.normalize_mem_inventory X j hp).2

omit [Fintype X] in
private theorem cut_prefix {G : Finset ExtOrd} (hbot : ⊥ ∈ G)
    {p q : X → ExtOrd} {h : ExtOrd} (hh : h ∈ G) (hag : Agree p q h) (r : X → ExtOrd) :
    min (cut G p r) h = min (cut G q r) h := by
  have he := congrArg (fun x => min x h) (cross_agreement hbot p q r)
  simpa only [min_assoc, min_eq_right (le_cut hh hag)] using he

/-- The two halves of PREFIX are composed in the successor case. The only
recursive call is the previous grade's already proved rendered prefix. -/
theorem renderAux_agreement (n : ℕ) {p q : X → ExtOrd} {G : Finset ExtOrd} {C h : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hC : SelfVis (n + 1) C)
    (hpC : ∀ d, p d ≤ C) (hqC : ∀ d, q d ≤ C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (renderAux ranks fields n p G C) (renderAux ranks fields n q G C) h := by
  induction n generalizing p q G C h with
  | zero => exact RungTableRendering.render_agreement ranks le_rfl hpC hqC hhC hag
  | succ n ih =>
    obtain ⟨e, heG, he, hpe, hqe, hcompare⟩ :=
      exists_common_cut hG hC hC hh hhC hhC hp hq hag
    have hraw : Agree (rawAux ranks fields n (normalize (n + 2) p))
        (rawAux ranks fields n (normalize (n + 2) q)) e := by
      intro v
      cases v with
      | inl v =>
        exact ih (normalized_proper _ hp) (normalized_proper _ hq)
          (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega))
          (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega))
          (normalized_bound _ hp) (normalized_bound _ hq) heG
          (CanonicalFieldLayer.grid_bound _ _ heG) he v
      | inr a => exact cut_prefix (sourceGrid_bot _ _) heG he (fields (n + 2) a)
    exact hraw.decode (PairedSlotDecoder.decode_witness hG hC).mono
      (PairedSlotDecoder.decode_witness hG hC).mono hpe hqe (fun _ _ => hcompare _)

theorem render_agreement (n : ℕ) {p q : X → ExtOrd} {G : Finset ExtOrd} {C h : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hC : SelfVis (n + 1) C)
    (hpC : ∀ d, p d ≤ C) (hqC : ∀ d, q d ≤ C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (render ranks fields n p G C) (render ranks fields n q G C) h := by
  intro v
  cases v with
  | inl d => exact hag d
  | inr v => exact renderAux_agreement ranks fields n hp hq hG hC hpC hqC hh hhC hag v

/-- Raw agreement is derived on the entire master vector, including each leaf. -/
theorem raw_agreement (n : ℕ) {p q : X → ExtOrd} {h : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hq : ∀ d, q d ≠ ⊤)
    (hpC : ∀ d, p d ≤ ceiling X (n + 2)) (hqC : ∀ d, q d ≤ ceiling X (n + 2))
    (hh : h ∈ grid X (n + 2)) (hag : Agree p q h) :
    Agree (raw ranks fields n p) (raw ranks fields n q) h := by
  intro v
  rcases v with d | (v | a)
  · exact hag d
  · exact renderAux_agreement ranks fields n hp hq
      (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega))
      (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega))
      hpC hqC hh (CanonicalFieldLayer.grid_bound _ _ hh) hag v
  · exact cut_prefix (sourceGrid_bot _ _) hh hag (fields (n + 2) a)

/-- Original readback and numerical decoding agree, including at every auxiliary. -/
theorem render_eq_decode (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 2) z) (hC : SelfVis (n + 2) C)
    (v : Point X B Q (n + 1)) :
    render ranks fields (n + 1) p G C v =
      PairedSlotDecoder.decode (n + 2) (values p) G C
        (raw ranks fields n (normalize (n + 2) p) v) := by
  cases v with
  | inl d => exact (PairedSlotDecoder.decode_normalize hG hC hp d).symm
  | inr v => rfl

theorem renderAux_bound (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hC : SelfVis (n + 1) C) (hpC : ∀ d, p d ≤ C) (v : Aux X B Q n) :
    renderAux ranks fields n p G C v ≤ C := by
  cases n with
  | zero => exact RungTableRendering.render_bound ranks hpC v
  | succ n =>
    apply PairedSlotDecoder.decode_le hC
    intro a ha
    obtain ⟨d, hd⟩ := PairedSlotEncoding.mem_values.mp ha
    simpa only [hd] using hpC d

omit [Fintype X] in
private theorem field_supported {K : ℕ} {G : Set ExtOrd} {p : X → ExtOrd} (d : X) :
    OrbitPrefixSupport.Supported K G p (p d) := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl hb
  · exact Or.inr (Or.inr ⟨d, K, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
  · by_cases hk : finitePart a < K
    · exact Or.inr (Or.inr ⟨d, finitePart a, hk.le, by
        rw [ha, extVisibilityReplace_of_finitePart_lt hk, limitPart_add_finitePart]⟩)
    · exact Or.inr (Or.inr ⟨d, K, le_rfl, by
        rw [ha, extVisibilityReplace_of_le_finitePart (not_lt.mp hk)]⟩)

/-- Support of higher coordinates comes directly from the one outer decoder. -/
theorem render_supported (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    {K : ℕ} (hnK : n + 1 ≤ K) (hCG : C ∈ G) (v : Point X B Q n) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (render ranks fields n p G C v) := by
  cases v with
  | inl d => exact field_supported d
  | inr v =>
    cases n with
    | zero =>
      rcases RungTableRendering.render_supported ranks p C v with hz | ⟨d, hd⟩ | hc
      · exact Or.inl hz
      · rw [show render ranks fields 0 p G C (.inr v) = p d from hd]
        exact field_supported d
      · change OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
          (RungTableRendering.render ranks p C v)
        rw [hc]
        exact Or.inr (Or.inl hCG)
    | succ n => exact PairedSlotDecoder.decode_supported hnK hCG _

/-- BASE-FORM: the entire base restriction is the original ceiling-filled
table. No cross-grade identity on the higher leaves is used or asserted. -/
theorem render_base (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 1) z)
    (hC : SelfVis (n + 1) C) (hpC : ∀ d, p d ≤ C) (v : Base X B) :
    renderAux ranks fields n p G C (baseAt n v) = RungTableRendering.render ranks p C v := by
  induction n generalizing p G C with
  | zero => rfl
  | succ n ih =>
    change PairedSlotDecoder.decode (n + 2) (values p) G C
      (renderAux ranks fields n (normalize (n + 2) p)
        (grid X (n + 2)) (ceiling X (n + 2)) (baseAt n v)) = _
    rw [ih (p := normalize (n + 2) p) (G := grid X (n + 2))
      (C := ceiling X (n + 2)) (normalized_proper _ hp)
      (fun _ hz => selfVis_mono (sourceGrid_visible hz) (by omega))
      (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega))
      (normalized_bound _ hp)]
    exact RungTableRendering.decode_normalized ranks (n + 2) p hp hG hC
      (decode_reserved_ceiling hC hpC) v

/-- The long base is lawful by its exact table, not by unrestricted composition. -/
theorem render_base_lawful [Finite B] (n : ℕ) (a : B) {p : X → ExtOrd}
    {G : Finset ExtOrd} {C : ExtOrd} (ha : ranks a = LadderScalarRendering.fieldRank p)
    (hp : ∀ d, p d ≠ ⊤) (hv : ∀ d, SelfVis 1 (p d))
    (hG : ∀ z ∈ G, SelfVis (n + 1) z) (hC : SelfVis (n + 1) C)
    (hpC : ∀ d, p d ≤ C) :
    RungOnlyLadder.Lawful ranks (fun v => renderAux ranks fields n p G C (baseAt n v)) := by
  have he := funext (render_base ranks fields n hp hG hC hpC)
  rw [he]
  exact RungTableRendering.render_lawful ranks a ha hv (selfVis_mono hC (by omega)) hpC

/-- Every base anchor retains its spare tip; a matching anchor reads the ceiling. -/
theorem render_base_ceiling (n : ℕ) (a : B) {p : X → ExtOrd}
    {G : Finset ExtOrd} {C : ExtOrd} (ha : ranks a = LadderScalarRendering.fieldRank p)
    (hp : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis (n + 1) z)
    (hC : SelfVis (n + 1) C) (hpC : ∀ d, p d ≤ C) :
    renderAux ranks fields n p G C (baseAt n (a, Fin.last (Fintype.card X))) = C := by
  rw [render_base ranks fields n hp hG hC hpC]
  simp only [RungTableRendering.render, ha, FiniteProfileControllers.cut_refl,
    Fin.val_last, height, min_self]
  exact ite_eq_left (Nat.lt_succ_of_le (LadderScalarRendering.values_card_le p))

theorem raw_bound (n : ℕ) {p : X → ExtOrd}
    (hpC : ∀ d, p d ≤ ceiling X (n + 2)) (v : Point X B Q (n + 1)) :
    raw ranks fields n p v ≤ ceiling X (n + 2) := by
  rcases v with d | (v | a)
  · exact hpC d
  · exact renderAux_bound ranks fields n
      (selfVis_mono (sourceGrid_visible (sourceGrid_endpoint le_rfl)) (by omega)) hpC v
  · exact cut_le (fun _ hh => CanonicalFieldLayer.grid_bound _ _ hh) _ _

theorem raw_supported (n : ℕ) (p : X → ExtOrd) (v : Point X B Q (n + 1)) :
    OrbitPrefixSupport.Supported (n + 2) (grid X (n + 2) : Set ExtOrd) p
      (raw ranks fields n p v) := by
  rcases v with d | (v | a)
  · exact field_supported d
  · exact render_supported ranks fields n (by omega) (sourceGrid_endpoint le_rfl) (.inr v)
  · exact Or.inr (Or.inl (cut_mem (sourceGrid_bot _ _) _ _))

/-- Only the higher native rows are shown short at their own grade.
The long grade-one table is deliberately not covered by this statement. -/
theorem raw_short (n : ℕ) {p : X → ExtOrd}
    (hp : ∀ d, SharpWitnessComposition.Short (n + 2) (p d))
    (v : Point X B Q (n + 1)) : SharpWitnessComposition.Short (n + 2) (raw ranks fields n p v) :=
  PairedCoupledSections.supported_short (fun _ hh => CanonicalFieldLayer.grid_short _ _ hh)
    hp (raw_supported ranks fields n p v)

theorem raw_diagonal (n : ℕ) (a : Q (n + 2)) :
    raw ranks fields n (fields (n + 2) a) (.inr (.inr a)) = ceiling X (n + 2) :=
  cut_refl (sourceGrid_endpoint le_rfl) (fun _ hh => CanonicalFieldLayer.grid_bound _ _ hh) _

/-- New-controller locality follows from the derived raw prefix at its actual
cross-reading. This is one incidence class, not whole native consistency. -/
theorem raw_controller_locality (n : ℕ) (a b : Q (n + 2))
    (grade : Point X B Q (n + 1) → ℕ) (hg : ∀ d, grade d ≤ n + 2)
    (ha : ∀ d, fields (n + 2) a d ≠ ⊤) (hb : ∀ d, fields (n + 2) b d ≠ ⊤)
    (haC : ∀ d, fields (n + 2) a d ≤ ceiling X (n + 2))
    (hbC : ∀ d, fields (n + 2) b d ≤ ceiling X (n + 2)) :
    TransformsTo grade (raw ranks fields n (fields (n + 2) a))
      (fun d => min (raw ranks fields n (fields (n + 2) b) d)
        (raw ranks fields n (fields (n + 2) b) (.inr (.inr a)))) := by
  have hm := cut_mem (sourceGrid_bot (n + 2) (Fintype.card X))
    (fields (n + 2) b) (fields (n + 2) a)
  have he := raw_agreement ranks fields n hb ha hbC haC hm
    (agree_cut (sourceGrid_bot _ _) _ _)
  have ht := (TransformsTo.refl (grade := grade) (raw ranks fields n (fields (n + 2) a))).cap
    hg (sourceGrid_visible hm)
  convert ht using 1
  exact funext (fun d => he d)

/-- An actual catalogue entry for the normalized profile supplies the upper ceiling. -/
theorem render_leaf_ceiling (n : ℕ) {p : X → ExtOrd} {G : Finset ExtOrd} {C : ExtOrd}
    (a : Q (n + 2)) (ha : fields (n + 2) a = normalize (n + 2) p)
    (hC : SelfVis (n + 2) C) (hpC : ∀ d, p d ≤ C) :
    renderAux ranks fields (n + 1) p G C (.inr a) = C := by
  change PairedSlotDecoder.decode (n + 2) (values p) G C
    (cut (grid X (n + 2)) (normalize (n + 2) p) (fields (n + 2) a)) = C
  rw [ha, cut_refl (sourceGrid_endpoint le_rfl)
    (fun _ hh => CanonicalFieldLayer.grid_bound _ _ hh)]
  exact decode_reserved_ceiling hC hpC

end
end VaughtConjecture.Knight.RecursiveRungRendering

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.RelativeLadderTableDecode
section _Consolidated_010

/-! # Exact decoding of every retained padded coordinate

The same installed birth anchor is used before and after decoding. A finite
round trip recovers the entire numerical level table, not just its occupied
field ranks. Thus unused rungs, spare tips and zero shadows are included.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.RelativeLadderLayer
open Transform Value ExtOrd
noncomputable section
variable {ι X Q : Type*} [DecidableEq ι] [Fintype X] [Fintype Q] {A : Finset ι}
  (D : CellScheme A) (hA : 0 < A.card) (field : Cell D → X) (fields : Q → X → ExtOrd)

theorem renderWith_decode_normalized (j : ℕ) (a : Q) (p : X → ExtOrd)
    (hp : ∀ x, p x ≠ ⊤) {G : Finset ExtOrd} {H T : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis j z) (hH : SelfVis j H)
    (hT : PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G H T = H)
    (d : Cell (carrier D hA (X := X) (Q := Q))) :
    PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G H
      (renderWith D hA field fields a (PairedSlotEncoding.normalize j p) T d) =
        renderWith D hA field fields a p H d := by
  let f := PairedSlotIncoming.encoder j (PairedSlotEncoding.values p)
  let g := PairedSlotDecoder.decode j (PairedSlotEncoding.values p) G H
  have hf := PairedSlotIncoming.encoder_bounded j (PairedSlotEncoding.values p)
  have hg : Witness (gTop j) g := PairedSlotDecoder.decode_witness hG hH
  have hinv (x : X) : g (f (p x)) = p x := by
    dsimp only [f, g]
    rw [PairedSlotIncoming.encoder_profile]
    exact PairedSlotDecoder.decode_normalize hG hH hp x
  have he := RungTableRendering.level_decode p hf.mono hg.mono hf.bot hg.bot hinv T
    (rankIndex D hA field fields a d)
  simpa only [renderWith, image, f, g, PairedSlotIncoming.encoder_profile, hT] using he

end
end VaughtConjecture.Knight.RelativeLadderLayer

end

end _Consolidated_010
