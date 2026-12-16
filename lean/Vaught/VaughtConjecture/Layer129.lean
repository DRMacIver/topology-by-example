/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer123
public import VaughtConjecture.Layer124

/-!
# `VaughtConjecture.Layer129`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.Knight.GrowthPaddedRendering
section _Consolidated_001

/-! # Rendering on the actual second growth layer

An admitted proper vector at any later cutoff is normalized downward into the
fixed grade-two catalogue. Its installed source is decoded once. Exact whole-
base table decoding handles long rung rows and original owners; only higher
auxiliary rows use short-source composition.

This recovers lawfulness at every present original grade, whole-coordinate
fixed-parameter agreement, support, and actual grade-one/two ceilings. It does
not identify independently rendered grades or supply arbitrary-ambient lifts.
The proof follows the checked padded LOW renderer on the growth catalogue.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedRendering
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources
open GrowthPaddedSuccessor SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

/-- Native upper sources are short through two, even though the retained
grade-one semantic rows include long tips. -/
theorem source_short (a : Catalogue X 2) (d : Cell (carrier I X attach hA hB hC)) :
    Short 2 (source I X attach hA hB hC a d) := by
  let J := input I X attach hA hB hC
  rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC d with ⟨x, rfl⟩ | ⟨b, rfl⟩
  · change Short 2 (J.source a (J.old x))
    rw [J.source_old]
    rcases RelativeLadderLayer.renderWith_supported I.boundary J.one (field I)
        (fields X 1) (baseAnchor X a) (fields X 2 a) J.ceiling x with hz | ⟨f, hf⟩ | hh
    · exact Or.inl hz
    · exact (congrArg (Short 2) hf).mpr (anchor_short X a f)
    · exact (congrArg (Short 2) hh).mpr
        (CanonicalFieldLayer.grid_short 2 (Field I.right.scheme I.left.scheme)
          (sourceGrid_endpoint le_rfl))
  · rw [source_leaf]
    exact CanonicalFieldLayer.grid_short 2 (Field I.right.scheme I.left.scheme)
      (cut_mem (sourceGrid_bot _ _) _ _)

variable {j : ℕ} (hj : 2 ≤ j) (S : State I.right.scheme I.left.scheme)
  (hS : Admitted X j S) (hp : ∀ d, S.profile d ≠ ⊤)

def anchor : Catalogue X 2 :=
  GrowthHigherSources.normalized X (by decide) hj S hS hp

theorem anchor_fields : fields X 2 (anchor I X hj S hS hp) =
    PairedSlotEncoding.normalize 2 S.profile :=
  GrowthHigherSources.normalized_fields X (by decide) hj S hS hp

theorem birth_ranks (d : Field I.right.scheme I.left.scheme) :
    RelativeLadderLayer.ranks (fields X 1) (baseAnchor X (anchor I X hj S hS hp)) d =
      LadderScalarRendering.fieldRank S.profile d := by
  rw [baseAnchor_ranks, anchor_fields]
  exact ReceivingCatalogueRanks.fieldRank_normalize 2 S.profile hp d

def render (G : Finset ExtOrd) (H : ExtOrd) (d : Cell (carrier I X attach hA hB hC)) : ExtOrd :=
  PairedSlotDecoder.decode 2 (PairedSlotEncoding.values S.profile) G H
    (source I X attach hA hB hC (anchor I X hj S hS hp) d)

def baseRender (H : ExtOrd) : Cell (input I X attach hA hB hC).lower → ExtOrd :=
  RelativeLadderLayer.renderWith I.boundary (input I X attach hA hB hC).one
    (field I) (fields X 1) (baseAnchor X (anchor I X hj S hS hp)) S.profile H

variable {G : Finset ExtOrd} {H : ExtOrd}

theorem render_old (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) (d : Cell (input I X attach hA hB hC).lower) :
    render I X attach hA hB hC hj S hS hp G H (old I X attach hA hB hC d) =
      baseRender I X attach hA hB hC hj S hS hp H d := by
  let J := input I X attach hA hB hC
  have he := congrArg (PairedSlotDecoder.decode 2 (PairedSlotEncoding.values S.profile) G H)
    (J.source_old (anchor I X hj S hS hp) d)
  refine he.trans ?_
  change PairedSlotDecoder.decode 2 (PairedSlotEncoding.values S.profile) G H
    (RelativeLadderLayer.renderWith I.boundary J.one (field I) (fields X 1)
      (baseAnchor X (anchor I X hj S hS hp)) (fields X 2 (anchor I X hj S hS hp)) J.ceiling d) = _
  rw [anchor_fields]
  exact RelativeLadderLayer.renderWith_decode_normalized I.boundary J.one
    (field I) (fields X 1) 2 _ S.profile hp hG hH (decode_reserved_ceiling hH hb) d

theorem render_original (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (d : Cell I.boundary) :
    render I X attach hA hB hC hj S hS hp G H (original I X attach hA hB hC d) =
      S.profile (field I d) := by
  unfold render
  rw [original_readback, anchor_fields]
  exact PairedSlotDecoder.decode_normalize hG hH hp _

theorem baseRender_lawful (hH : SelfVis 2 H) (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (input I X attach hA hB hC).lowerRows (A, j)
      (fun d => baseRender I X attach hA hB hC hj S hS hp H d.1) :=
  RelativeLadderLayer.renderWith_respects I.boundary I.rows
    (input I X attach hA hB hC).one (field I) (fields X 1) (proper I hB hC)
    _ _ (birth_ranks I X hj S hS hp) hb
    (hS.visible)
    (hH.mono (by decide)) (boundary_lawful_at I X attach hS)

theorem render_below_old (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) (c : Cell (input I X attach hA hB hC).lower)
    (hc : GradedLe ((input I X attach hA hB hC).lower.cell c) (A, j)) :
    RespectsSemanticsBelow (rows I X attach hA hB hC)
      ((carrier I X attach hA hB hC).cell (old I X attach hA hB hC c))
      (fun d => render I X attach hA hB hC hj S hS hp G H d.1) := by
  let J := input I X attach hA hB hC
  apply (WeightedSourcePrefixLayer.old_respects_iff J.data J.weight J.weight_visible
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ J.separation c)).mpr
  apply (SeparatedSourceLayerCarrier.base_respects_iff J.lower
    (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
    2 (by decide) hA J.separation J.lowerRows c _).mpr
  have hl := (baseRender_lawful I X attach hA hB hC hj S hS hp hH hb).mono hc
  simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
    render_old I X attach hA hB hC hj S hS hp hG hH hb, CellScheme.below.mono] using hl

theorem render_lawful_two (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows I X attach hA hB hC) (A, 2)
      (fun d => render I X attach hA hB hC hj S hS hp G H d.1) := by
  let J := input I X attach hA hB hC
  let a := anchor I X hj S hS hp
  have hr := source_lawful I X attach hA hB hC a
  have hν := PairedSlotDecoder.decode_witness (S := PairedSlotEncoding.values S.profile) hG hH
  refine ⟨?_, ?_, ?_⟩
  · intro d
    have hd : (carrier I X attach hA hB hC).grade d.1 ≤ 2 := d.2.2
    have he := hν.clause5 (source I X attach hA hB hC a d.1)
      ((carrier I X attach hA hB hC).grade d.1)
      (le_top.trans_eq (gTop_of_le hd).symm)
      ((carrier I X attach hA hB hC).grade d.1) le_rfl
    exact (congrArg (PairedSlotDecoder.decode 2
      (PairedSlotEncoding.values S.profile) G H) (hr.orderly d)).trans he
  · intro c
    rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC c.1 with
      ⟨x, hx⟩ | ⟨b, hc⟩
    · have hxc : GradedLe (J.lower.cell x) (A, j) := by
        have hg : J.lower.grade x ≤ 2 := by
          simpa only [hx, CellScheme.grade, SourceLayerCarrier.cell_toCell,
            SourceLayerCarrier.index] using c.2.2
        exact ⟨J.lower.isPlan.subset_of_mem (J.lower.scope_mem_plan x), hg.trans hj⟩
      have hl := render_below_old I X attach hA hB hC hj S hS hp hG hH hb x hxc
      rcases c with ⟨c, h⟩
      dsimp only at hx
      subst c
      exact hl.locality ⟨old I X attach hA hB hC x, GradedLe.refl _⟩
    · rcases c with ⟨c, h⟩
      dsimp only at hc
      subst c
      exact map_capped_locality
        (grade := fun d : (carrier I X attach hA hB hC).below
          ((carrier I X attach hA hB hC).cell (leaf I X attach hA hB hC b)) =>
          (carrier I X attach hA hB hC).grade d.1)
        (E := (rows I X attach hA hB hC).E (leaf I X attach hA hB hC b))
        (c := (⟨leaf I X attach hA hB hC b, GradedLe.refl _⟩ :
          (carrier I X attach hA hB hC).below
            ((carrier I X attach hA hB hC).cell (leaf I X attach hA hB hC b))))
        (p := fun d => source I X attach hA hB hC a d.1)
        (fun d => d.2.2)
        (by simp only [CellScheme.grade, leaf_index, le_refl])
        (fun d => by
          simpa only [CellScheme.grade, leaf_index] using
            (congrArg (Short 2) (leaf_row I X attach hA hB hC b d)).mpr
              (source_short I X attach hA hB hC b d.1))
        (hr.orderly ⟨leaf I X attach hA hB hC b, h⟩).symm
        (hr.locality ⟨leaf I X attach hA hB hC b, h⟩) hν
  · intro c t hs hg
    obtain ⟨w, hw, hle⟩ := hr.availability c t hs hg
    exact ⟨w, hw, hν.mono hle⟩

/-- The original owners above grade two are read literally and use their own
lawful domains. No upper-grade commutation of the grade-two decoder is needed. -/
theorem render_lawful (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) :
    RespectsSemanticsBelow (rows I X attach hA hB hC) (A, j)
      (fun d => render I X attach hA hB hC hj S hS hp G H d.1) := by
  apply ScopedSourcePrefixLayer.respects_below_of_lower
  intro c
  rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC c.1 with
    ⟨x, hx⟩ | ⟨a, ha⟩
  · have hxc : GradedLe ((input I X attach hA hB hC).lower.cell x) (A, j) := by
      simpa only [hx, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using c.2
    rcases c with ⟨c, hc⟩
    dsimp only at hx
    subst c
    exact render_below_old I X attach hA hB hC hj S hS hp hG hH hb x hxc
  · have he : (carrier I X attach hA hB hC).cell c.1 = (A, 2) :=
      (congrArg (carrier I X attach hA hB hC).cell ha).trans (leaf_index I X attach hA hB hC a)
    exact GradeCutLayerRows.cast_respects _ _ he.symm
      (render_lawful_two I X attach hA hB hC hj S hS hp hG hH hb)

theorem render_bound (hH : SelfVis 2 H) (hb : ∀ d, S.profile d ≤ H)
    (d : Cell (carrier I X attach hA hB hC)) :
    render I X attach hA hB hC hj S hS hp G H d ≤ H := by
  apply PairedSlotDecoder.decode_le hH
  intro v hv
  obtain ⟨x, hx⟩ := PairedSlotEncoding.mem_values.mp hv
  simpa only [hx] using hb x

theorem render_supported {l : ℕ} (hl : 2 ≤ l) (hH : H ∈ G)
    (d : Cell (carrier I X attach hA hB hC)) :
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile
      (render I X attach hA hB hC hj S hS hp G H d) :=
  PairedSlotDecoder.decode_supported hl hH _

/-- At a later native catalogue grade, short fields and the native grid make
the entire rendered vector short. This does not change the retained long rows. -/
theorem render_short {l : ℕ} (hl : 2 ≤ l) (hH : H ∈ G)
    (hG : ∀ z ∈ G, Short l z) (hs : ∀ d, Short l (S.profile d))
    (d : Cell (carrier I X attach hA hB hC)) :
    Short l (render I X attach hA hB hC hj S hS hp G H d) :=
  PairedCoupledSections.supported_short hG hs
    (render_supported I X attach hA hB hC hj S hS hp hl hH d)

/-- Whole-coordinate agreement at fixed outer parameters, not equality of
independently rendered sections at different construction grades. -/
theorem render_prefix {T : State I.right.scheme I.left.scheme} (hT : Admitted X j T)
    (ht : ∀ d, T.profile d ≠ ⊤) {h : ExtOrd}
    (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hh : h ∈ G) (hhH : h ≤ H) (hag : Agree S.profile T.profile h) :
    Agree (render I X attach hA hB hC hj S hS hp G H)
      (render I X attach hA hB hC hj T hT ht G H) h := by
  obtain ⟨e, heG, he, hpe, hqe, hcompare⟩ :=
    exists_common_cut hG hH hH hh hhH hhH hp ht hag
  have he' : Agree (fields X 2 (anchor I X hj S hS hp))
      (fields X 2 (anchor I X hj T hT ht)) e := by
    rw [anchor_fields, anchor_fields]
    exact he
  have hs := source_prefix I X attach hA hB hC
    (anchor I X hj S hS hp) (anchor I X hj T hT ht) heG he'
  exact Agree.decode hs (PairedSlotDecoder.decode_witness hG hH).mono
    (PairedSlotDecoder.decode_witness hG hH).mono hpe hqe (fun _ _ => hcompare _)

theorem render_ceiling (hH : SelfVis 2 H) (hb : ∀ d, S.profile d ≤ H) :
    render I X attach hA hB hC hj S hS hp G H
      (leaf I X attach hA hB hC (anchor I X hj S hS hp)) = H := by
  unfold render
  rw [source_ceiling]
  exact decode_reserved_ceiling hH hb

/-- The retained padded base has its own actual full-scope ceiling occurrence. -/
theorem render_base_ceiling (hG : ∀ z ∈ G, SelfVis 2 z) (hH : SelfVis 2 H)
    (hb : ∀ d, S.profile d ≤ H) :
    ∃ c : Cell (carrier I X attach hA hB hC),
      (carrier I X attach hA hB hC).cell c = (A, 1) ∧
      render I X attach hA hB hC hj S hS hp G H c = H := by
  let J := input I X attach hA hB hC
  let a := baseAnchor X (anchor I X hj S hS hp)
  let v := SupportLadderRows.leaf
    (H := RelativeLadderLayer.rungs (X := Field I.right.scheme I.left.scheme))
    (X := Field I.right.scheme I.left.scheme) (by unfold RelativeLadderLayer.rungs; omega) a
  let c := RelativeLadderLayer.added I.boundary J.one v
  refine ⟨old I X attach hA hB hC c, ?_, ?_⟩
  · exact (SourceLayerCarrier.cell_toCell _ _ _ _ _ _).trans
      (RelativeLadderLayer.added_index I.boundary J.one v)
  · rw [render_old I X attach hA hB hC hj S hS hp hG hH hb]
    change LadderScalarRendering.level (LadderScalarRendering.values S.profile) H
      (RelativeLadderLayer.rankIndex I.boundary J.one (field I) (fields X 1) a c) = H
    rw [RelativeLadderLayer.rankIndex_added, SupportLadderRows.index_leaf,
      FiniteProfileControllers.cut_refl]
    exact ite_eq_left (by
      have := LadderScalarRendering.values_card_le S.profile
      unfold RelativeLadderLayer.rungs
      omega)

end
end VaughtConjecture.Knight.GrowthPaddedRendering

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthPaddedContract
section _Consolidated_002

/-! # The retained-padded growth row-and-rendering invariant

The base rows stay literal, including long grade-one tips and proper original
owners of arbitrary grade. Only higher full-scope rows are required short at
their own grade. This is an invariant of a constructed semantic layer, not a
lifting or bountifulness hypothesis. The contract and its constructed seed
follow the checked LOW renderer, instantiated here with growth admission.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedContract
open Transform Value ExtOrd CappedDonor Growth GrowthOrderedBase GrowthHigherSources
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  (I : WholeDonorBoundary.Input A B C R m (n + 1) J)
  (X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows)
  (attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X)
  (hA : 2 ≤ A.card) (hB : B ⊂ A) (hC : C ⊂ A)

abbrev base := (GrowthPaddedSuccessor.input I X attach hA hB hC).lower
abbrev baseRows := (GrowthPaddedSuccessor.input I X attach hA hB hC).lowerRows

theorem base_full_grade (c : Cell (base I X attach hA hB hC))
    (hc : (base I X attach hA hB hC).scope c = A) :
    (base I X attach hA hB hC).grade c = 1 := by
  rcases RelativeLadderLayer.cell_cases I.boundary (by omega : 0 < A.card) c with
    ⟨d, rfl⟩ | ⟨v, rfl⟩
  · exact False.elim (proper I hB hC d
      ((congrArg Prod.fst (RelativeLadderLayer.old_index I.boundary (by omega) d)).symm.trans hc))
  · exact congrArg Prod.snd (RelativeLadderLayer.added_index I.boundary (by omega) v)

structure Layer (k : ℕ) where
  carrier : CellScheme A
  rows : Semantics carrier
  consistent : rows.IsConsistent
  baseMap : Cell (base I X attach hA hB hC) → Cell carrier
  base_mono : StrictMono baseMap
  base_index : ∀ c, carrier.cell (baseMap c) = (base I X attach hA hB hC).cell c
  base_row : ∀ c (d : (base I X attach hA hB hC).below
      ((base I X attach hA hB hC).cell c)),
    rows.E (baseMap c) ⟨baseMap d.1, by simpa only [base_index] using d.2⟩ =
      (baseRows I X attach hA hB hC).E c d
  base_respects : ∀ c (p : Cell carrier → ExtOrd),
    RespectsSemanticsBelow rows (carrier.cell (baseMap c)) (fun d => p d.1) ↔
      RespectsSemanticsBelow (baseRows I X attach hA hB hC)
        ((base I X attach hA hB hC).cell c) (fun d => p (baseMap d.1))
  cases : ∀ d, (∃ c, d = baseMap c) ∨
    carrier.scope d = A ∧ 2 ≤ carrier.grade d ∧ carrier.grade d ≤ k
  higher_short : ∀ c, carrier.scope c = A → 2 ≤ carrier.grade c →
    ∀ d : carrier.below (carrier.cell c), Short (carrier.grade c) (rows.E c d)
  render : ∀ {j : ℕ}, k ≤ j → ∀ S : State I.right.scheme I.left.scheme,
    Admitted X j S → (∀ d, S.profile d ≠ ⊤) →
    Finset ExtOrd → ExtOrd → Cell carrier → ExtOrd
  birth : ∀ {j : ℕ} (_hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (_hS : Admitted X j S) (_hp : ∀ d, S.profile d ≠ ⊤), Catalogue X 1
  birth_ranks : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) d,
    RelativeLadderLayer.ranks (fields X 1) (birth hj S hS hp) d =
      LadderScalarRendering.fieldRank S.profile d
  render_base : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → (∀ d, S.profile d ≤ H) → ∀ d,
    render hj S hS hp G H (baseMap d) =
      RelativeLadderLayer.renderWith I.boundary (by omega : 0 < A.card)
        (field I) (fields X 1) (birth hj S hS hp) S.profile H d
  lawful : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → (∀ d, S.profile d ≤ H) →
      RespectsSemanticsBelow rows (A, j) (fun d => render hj S hS hp G H d.1)
  bound : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    SelfVis k H → (∀ d, S.profile d ≤ H) → ∀ d, render hj S hS hp G H d ≤ H
  supported : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G : Finset ExtOrd} {H : ExtOrd} {l : ℕ},
    k ≤ l → H ∈ G → ∀ d,
    OrbitPrefixSupport.Supported l (G : Set ExtOrd) S.profile (render hj S hS hp G H d)
  agreement : ∀ {j} (hj : k ≤ j) (S T) (hS) (hT) (hp) (ht) {G H h},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → h ∈ G → h ≤ H →
    Agree S.profile T.profile h → Agree (render hj S hS hp G H) (render hj T hT ht G H) h
  ceiling_at : ∀ {j} (hj : k ≤ j) (S) (hS) (hp) {G H},
    (∀ z ∈ G, SelfVis k z) → SelfVis k H → (∀ d, S.profile d ≤ H) →
    ∀ i, 1 ≤ i → i ≤ k → ∃ c, carrier.cell c = (A, i) ∧ render hj S hS hp G H c = H

namespace Layer
variable {k : ℕ} (P : Layer I X attach hA hB hC k)

theorem full_grade (hk : 1 ≤ k) (d : Cell P.carrier) (hd : P.carrier.scope d = A) :
    P.carrier.grade d ≤ k := by
  rcases P.cases d with ⟨c, rfl⟩ | ⟨_, _, hg⟩
  · have hs : (base I X attach hA hB hC).scope c = A :=
      (congrArg Prod.fst (P.base_index c)).symm.trans hd
    exact (congrArg Prod.snd (P.base_index c)).le.trans
      ((base_full_grade I X attach hA hB hC c hs).le.trans hk)
  · exact hg

theorem separated (hk : 1 ≤ k) (d : Cell P.carrier) :
    ¬ GradedLe (A, k + 1) (P.carrier.cell d) := by
  intro hd
  have hs := Finset.Subset.antisymm
    (P.carrier.isPlan.subset_of_mem (P.carrier.scope_mem_plan d)) hd.1
  have hg := P.full_grade I X attach hA hB hC hk d hs
  have hk' : k + 1 ≤ P.carrier.grade d := hd.2
  omega

theorem original_readback {j : ℕ} (hj : k ≤ j) (S : State I.right.scheme I.left.scheme)
    (hS : Admitted X j S) (hp : ∀ d, S.profile d ≠ ⊤) {G H}
    (hG : ∀ z ∈ G, SelfVis k z) (hH : SelfVis k H) (hb : ∀ d, S.profile d ≤ H)
    (d : Cell I.boundary) :
    P.render hj S hS hp G H (P.baseMap (RelativeLadderLayer.old I.boundary (by omega) d)) =
      S.profile (field I d) := by
  rw [P.render_base hj S hS hp hG hH hb]
  exact RelativeLadderLayer.renderWith_old I.boundary (by omega) (field I) (fields X 1)
    _ _ _ (P.birth_ranks hj S hS hp) d
end Layer

/-- The existing actual first successor supplies the invariant without changing its rows. -/
def initial : Layer I X attach hA hB hC 2 where
  carrier := GrowthPaddedSuccessor.carrier I X attach hA hB hC
  rows := GrowthPaddedSuccessor.rows I X attach hA hB hC
  consistent := GrowthPaddedSuccessor.consistent I X attach hA hB hC
  baseMap := GrowthPaddedSuccessor.old I X attach hA hB hC
  base_mono := SourceLayerCarrier.old_order _ _ _ _ _
  base_index c := SourceLayerCarrier.cell_toCell _ _ _ _ _ _
  base_row := GrowthPaddedSuccessor.inherited_row I X attach hA hB hC
  base_respects c p := by
    let J := GrowthPaddedSuccessor.input I X attach hA hB hC
    rw [WeightedSourcePrefixLayer.old_respects_iff J.data J.weight J.weight_visible
      (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ J.separation c)]
    exact SeparatedSourceLayerCarrier.base_respects_iff J.lower
      (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
      2 (by decide) hA J.separation J.lowerRows c _
  cases d := by
    rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC d with h | ⟨a, rfl⟩
    · exact Or.inl h
    · exact Or.inr ⟨congrArg Prod.fst (GrowthPaddedSuccessor.leaf_index I X attach hA hB hC a),
        (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X attach hA hB hC a)).ge,
        (congrArg Prod.snd (GrowthPaddedSuccessor.leaf_index I X attach hA hB hC a)).le⟩
  higher_short c hc hg d := by
    rcases GrowthPaddedSuccessor.cell_cases I X attach hA hB hC c with ⟨b, rfl⟩ | ⟨a, rfl⟩
    · have hi := SourceLayerCarrier.cell_toCell
        (base I X attach hA hB hC)
        (LadderWeightedSuccessor.Input.Node (U := Catalogue X 2) (V := Empty))
        2 (by decide) hA (.inl b)
      have hb := base_full_grade I X attach hA hB hC b
        ((congrArg Prod.fst hi).symm.trans hc)
      have he := (congrArg Prod.snd hi).trans hb
      have he' : (GrowthPaddedSuccessor.carrier I X attach hA hB hC).grade
          (GrowthPaddedSuccessor.old I X attach hA hB hC b) = 1 := he
      exact False.elim (by omega)
    · simpa only [CellScheme.grade, GrowthPaddedSuccessor.leaf_index,
        GrowthPaddedSuccessor.leaf_row] using
        GrowthPaddedRendering.source_short I X attach hA hB hC a d.1
  render := GrowthPaddedRendering.render I X attach hA hB hC
  birth {j} hj S hS hp := GrowthPaddedSuccessor.baseAnchor X
    (GrowthPaddedRendering.anchor I X hj S hS hp)
  birth_ranks := GrowthPaddedRendering.birth_ranks I X
  render_base := GrowthPaddedRendering.render_old I X attach hA hB hC
  lawful := GrowthPaddedRendering.render_lawful I X attach hA hB hC
  bound := GrowthPaddedRendering.render_bound I X attach hA hB hC
  supported := GrowthPaddedRendering.render_supported I X attach hA hB hC
  agreement {j} hj S T hS hT hp ht :=
    GrowthPaddedRendering.render_prefix I X attach hA hB hC hj S hS hp hT ht
  ceiling_at {j} hj S hS hp {G H} hG hH hb i hi hik := by
    have he : i = 1 ∨ i = 2 := by omega
    rcases he with rfl | rfl
    · exact GrowthPaddedRendering.render_base_ceiling I X attach hA hB hC
        hj S hS hp hG hH hb
    · exact ⟨_, GrowthPaddedSuccessor.leaf_index I X attach hA hB hC _,
        GrowthPaddedRendering.render_ceiling I X attach hA hB hC hj S hS hp hH hb⟩

end
end VaughtConjecture.Knight.GrowthPaddedContract

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GrowthPaddedStepRows
section _Consolidated_003

/-! # A higher installed successor over the actual padded growth predecessor

The predecessor rendering constructs each incoming source. A fresh ceiling
leaf is installed for each member of the next native growth catalogue. Proper
old owners above that grade and the entire padded base retain their rows.
No ambient lifting or upward admission is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GrowthPaddedStepRows
open Transform Value ExtOrd Growth GrowthOrderedBase GrowthHigherSources GrowthPaddedContract
open SourcePrefixRows SharpWitnessComposition PairedSlotComparison
noncomputable section
variable {ι : Type*} [DecidableEq ι] {A B C : Finset ι}
  {R : Finset (Finset ι)} {m n J : ℕ}
  {I : WholeDonorBoundary.Input A B C R m (n + 1) J}
  {X : RelativeData I.right.scheme I.right.rows I.left.scheme I.left.rows}
  {attach : RootAttachment I.common I.commonLeft I.visibleLeft I.faceLeft
    I.commonRight I.visibleRight I.faceRight X}
  {hA : 2 ≤ A.card} {hB : B ⊂ A} {hC : C ⊂ A} {k : ℕ}
  (P : Layer I X attach hA hB hC k)

abbrev grid (_P : Layer I X attach hA hB hC k) :=
  sourceGrid (k + 1) (Fintype.card (Field I.right.scheme I.left.scheme))
abbrev ceiling (_P : Layer I X attach hA hB hC k) :=
  CanonicalFieldLayer.ceiling (k + 1) (Field I.right.scheme I.left.scheme)

def selected (a : Catalogue X (k + 1)) : Cell P.carrier → ExtOrd :=
  P.render (Nat.le_succ k) (state X a) (state_admitted X a) (state_proper X a)
    (grid P) (ceiling P)

theorem selected_lawful (a : Catalogue X (k + 1)) :
    RespectsSemanticsBelow P.rows (A, k + 1) (fun d => selected P a d.1) := by
  apply P.lawful (Nat.le_succ k) (state X a) (state_admitted X a) (state_proper X a)
    (fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ k))
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
  intro d
  rw [state_profile]
  exact GrowthHigherSources.anchor_bound X a d

theorem selected_bound (a : Catalogue X (k + 1)) (d : Cell P.carrier) :
    selected P a d ≤ ceiling P := by
  apply P.bound (Nat.le_succ k) (state X a) (state_admitted X a) (state_proper X a)
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
  intro f
  rw [state_profile]
  exact GrowthHigherSources.anchor_bound X a f

theorem selected_supported (a : Catalogue X (k + 1)) (d : Cell P.carrier) :
    OrbitPrefixSupport.Supported (k + 1) (grid P : Set ExtOrd) (fields X (k + 1) a)
      (selected P a d) := by
  simpa only [selected, state_profile] using P.supported (Nat.le_succ k) (state X a)
    (state_admitted X a) (state_proper X a) (Nat.le_succ k)
    (G := grid P) (H := ceiling P) (sourceGrid_endpoint le_rfl) d

theorem selected_agreement (a b : Catalogue X (k + 1)) {h : ExtOrd}
    (hh : h ∈ grid P) (hab : Agree (fields X (k + 1) a) (fields X (k + 1) b) h) :
    Agree (selected P a) (selected P b) h := by
  apply P.agreement (Nat.le_succ k) (state X a) (state X b)
    (state_admitted X a) (state_admitted X b) (state_proper X a) (state_proper X b)
    (fun _ hz => (sourceGrid_visible hz).mono (Nat.le_succ k))
    ((sourceGrid_visible (sourceGrid_endpoint le_rfl)).mono (Nat.le_succ k))
    hh (CanonicalFieldLayer.grid_bound _ _ hh)
  simpa only [state_profile] using hab

variable (hk : 2 ≤ k) (hnext : k + 1 ≤ A.card)
abbrev carrier := SourceLayerCarrier.scheme P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext
abbrev old (d : Cell P.carrier) := SourceLayerCarrier.toCell P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext (.inl d)
abbrev controller := SourceLayerCarrier.controller P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext
abbrev ownerEquiv := SeparatedSourceLayerCarrier.ownerEquiv P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))
abbrev member := (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (Catalogue X (k + 1))
  (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))).symm

theorem member_controller (a : Catalogue X (k + 1)) :
    member P hk hnext (controller P hnext a) = a :=
  (SeparatedSourceLayerCarrier.controllerEquiv P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext
    (P.separated I X attach hA hB hC (by omega))).symm_apply_apply a

def lower (a : Catalogue X (k + 1)) (d : Cell (carrier P hnext)) : ExtOrd :=
  match SourceLayerCarrier.toOcc P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d with
  | .inl x => selected P a x
  | .inr _ => ⊥

theorem lower_old (a : Catalogue X (k + 1)) (d : Cell P.carrier) :
    lower P hnext a (old P hnext d) = selected P a d := by
  simp only [lower, old, SourceLayerCarrier.toOcc_toCell]

include hk in
theorem old_not_full (d : Cell P.carrier) :
    (carrier P hnext).cell (old P hnext d) ≠ (A, k + 1) :=
  SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _
    (P.separated I X attach hA hB hC (by omega)) d

def data : ScopedSourcePrefixLayer.Data (carrier P hnext) (k + 1)
    (Field I.right.scheme I.left.scheme) where
  base := SeparatedSourceLayerCarrier.base P.carrier (Catalogue X (k + 1)) (k + 1)
    (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega)) P.rows
  separated c hc := by
    obtain ⟨d, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact P.separated I X attach hA hB hC (by omega) d
  grid := grid P
  bot_mem := sourceGrid_bot _ _
  ceiling := ceiling P
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := CanonicalFieldLayer.grid_bound _ _ hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := fields X (k + 1) (member P hk hnext c)
  lower c := lower P hnext (member P hk hnext c)
  lower_bound c d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    rw [lower_old]
    exact selected_bound P _ x
  lower_lawful c d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega))
      P.rows x _).mpr
    have hx : GradedLe (P.carrier.cell x) (A, k + 1) :=
      ⟨P.carrier.isPlan.subset_of_mem (P.carrier.scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell,
          SourceLayerCarrier.index] using hg⟩
    simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
      lower_old, CellScheme.below.mono] using (selected_lawful P _).mono hx
  grid_agreement p q h hh hag d _ hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    simpa only [lower_old] using selected_agreement P _ _ hh hag x

abbrev rows := (data P hk hnext).rows
abbrev source (a : Catalogue X (k + 1)) := (data P hk hnext).profile (controller P hnext a)

theorem source_old (a : Catalogue X (k + 1)) (d : Cell P.carrier) :
    source P hk hnext a (old P hnext d) = selected P a d := by
  rw [source, ScopedSourcePrefixLayer.Data.profile_old _ _ (old_not_full P hk hnext d)]
  change lower P hnext (member P hk hnext (controller P hnext a)) _ = _
  rw [member_controller, lower_old]

theorem source_new (a b : Catalogue X (k + 1)) :
    source P hk hnext a (controller P hnext b).1 =
      cut (grid P) (fields X (k + 1) a) (fields X (k + 1) b) := by
  change (data P hk hnext).profile _ _ = _
  rw [ScopedSourcePrefixLayer.Data.profile_new]
  simp only [data, member_controller]

theorem source_lawful (a : Catalogue X (k + 1)) :
    RespectsSemanticsBelow (rows P hk hnext) (A, k + 1)
      (fun d => source P hk hnext a d.1) := (data P hk hnext).profile_respects _

theorem source_supported (a : Catalogue X (k + 1)) (d : Cell (carrier P hnext)) :
    OrbitPrefixSupport.Supported (k + 1) (grid P : Set ExtOrd) (fields X (k + 1) a)
      (source P hk hnext a d) := by
  by_cases hd : (carrier P hnext).cell d = (A, k + 1)
  · change OrbitPrefixSupport.Supported _ _ _ ((data P hk hnext).profile _ d)
    rw [show d = (⟨d, hd⟩ : SourcePrefixLayer.Controller _ (k + 1)).1 from rfl,
      ScopedSourcePrefixLayer.Data.profile_new]
    exact Or.inr (Or.inl (cut_mem (sourceGrid_bot _ _) _ _))
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    rw [source_old]
    exact selected_supported P a x

theorem source_short (a : Catalogue X (k + 1)) (d : Cell (carrier P hnext)) :
    Short (k + 1) (source P hk hnext a d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => CanonicalFieldLayer.grid_short _ _ hh)
    (GrowthHigherSources.anchor_short X a) (source_supported P hk hnext a d)

theorem source_bound (a : Catalogue X (k + 1)) (d : Cell (carrier P hnext)) :
    source P hk hnext a d ≤ ceiling P := by
  by_cases hd : (carrier P hnext).cell d = (A, k + 1)
  · exact (data P hk hnext).profile_bound _ d (congrArg Prod.snd hd).le
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    rw [source_old]
    exact selected_bound P a x

theorem source_agreement (a b : Catalogue X (k + 1)) {h : ExtOrd}
    (hh : h ∈ grid P) (hab : Agree (fields X (k + 1) a) (fields X (k + 1) b) h) :
    Agree (source P hk hnext a) (source P hk hnext b) h := by
  intro d
  by_cases hd : (carrier P hnext).cell d = (A, k + 1)
  · exact (data P hk hnext).profile_prefix hh
      (by simpa only [data, member_controller] using hab)
      ⟨d, hd.symm ▸ GradedLe.refl _⟩
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
      (k + 1) (Nat.succ_pos k) hnext d hd
    simpa only [source_old] using selected_agreement P a b hh hab x

theorem inherited_row (c : Cell P.carrier) (d : P.carrier.below (P.carrier.cell c)) :
    (rows P hk hnext).E (old P hnext c) (ownerEquiv P hk hnext c d) = P.rows.E c d := by
  rw [ScopedSourcePrefixLayer.Data.row_old _ (old_not_full P hk hnext c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem old_respects (c : Cell P.carrier) (p : Cell (carrier P hnext) → ExtOrd) :
    RespectsSemanticsBelow (rows P hk hnext) ((carrier P hnext).cell (old P hnext c))
      (fun d => p d.1) ↔
      RespectsSemanticsBelow P.rows (P.carrier.cell c) (fun d => p (old P hnext d.1)) := by
  rw [(data P hk hnext).old_respects_iff (old_not_full P hk hnext c)]
  exact SeparatedSourceLayerCarrier.base_respects_iff P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega)) P.rows c _

theorem consistent : (rows P hk hnext).IsConsistent := by
  apply (data P hk hnext).consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff P.carrier (Catalogue X (k + 1))
    (k + 1) (Nat.succ_pos k) hnext (P.separated I X attach hA hB hC (by omega)) P.rows x _).mpr
  have he : (data P hk hnext).base.E (old P hnext x) ∘ ownerEquiv P hk hnext x = P.rows.E x :=
    funext (SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x)
  rw [he]
  exact P.consistent x

end
end VaughtConjecture.Knight.GrowthPaddedStepRows

end

end _Consolidated_003
