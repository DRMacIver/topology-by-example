/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BridgeNhds
public import TopologyByExample.OpenProblems.Resolved.GluedRim
import TopologyByExample.OpenProblems.Resolved.AttachCut
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import Mathlib.Tactic

/-!
# Open sets with small rims in a sequence of bridges

We attach a sequence of copies of the space of bridges to `S`. An open subset of `S` with a rim of
large inductive dimension at most one and suitable open subsets of the copies form an open set
whose rim has the same property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved

open ClosedUnions

namespace Attach

variable {B ι : Type} {P : ι → Type} [TopologicalSpace B] [∀ i, TopologicalSpace (P i)]
  {g : ∀ i, P i → B}

/-- The set with given parts in the base and in the blocks. -/
def pieces (g : ∀ i, P i → B) (L : Set B) (R : ∀ i, Set (P i)) : Set (Space g) :=
  base g '' L ∪ ⋃ i, block g i '' R i

omit [TopologicalSpace B] [(i : ι) → TopologicalSpace (P i)] in
theorem base_mem_pieces {L : Set B} {R : ∀ i, Set (P i)} {b : B} :
    base g b ∈ pieces g L R ↔ b ∈ L := by
  constructor
  · rintro (⟨c, hc, h⟩ | h)
    · exact base_injective g h ▸ hc
    · obtain ⟨i, p, -, hp⟩ := mem_iUnion.1 h
      exact (block_ne_base g i p b hp).elim
  · exact fun h ↦ Or.inl ⟨b, h, rfl⟩

omit [TopologicalSpace B] [(i : ι) → TopologicalSpace (P i)] in
theorem block_mem_pieces {L : Set B} {R : ∀ i, Set (P i)} {i : ι} {p : P i} :
    block g i p ∈ pieces g L R ↔ p ∈ R i := by
  constructor
  · rintro (⟨c, hc, h⟩ | h)
    · exact (block_ne_base g i p c h.symm).elim
    · obtain ⟨j, q, hq, h⟩ := mem_iUnion.1 h
      cases block_index g h
      exact block_injective g i h ▸ hq
  · exact fun h ↦ Or.inr (mem_iUnion.2 ⟨i, p, h, rfl⟩)

theorem isOpen_pieces (hg : ∀ i, Continuous (g i)) {L : Set B} {R : ∀ i, Set (P i)}
    (hR : ∀ i, IsOpen (R i)) (h : ∀ b ∈ L, ∃ (O : Set B) (E : Finset ι), IsOpen O ∧ b ∈ O ∧
      O ⊆ L ∧ ∀ i ∉ E, ∀ p, g i p ∈ O → p ∈ R i) [T2Space B] [∀ i, CompactSpace (P i)]
    [∀ i, T2Space (P i)] : IsOpen (pieces g L R) := by
  refine (isOpen_iff hg).2 ⟨fun i ↦ ?_, fun b hb ↦ ?_⟩
  · convert hR i using 1
    ext p
    exact block_mem_pieces
  · obtain ⟨O, E, hO, hbO, h1, h2⟩ := h b (base_mem_pieces.1 hb)
    exact ⟨O, E, hO, hbO, fun c hc ↦ base_mem_pieces.2 (h1 hc),
      fun i hi p hp ↦ block_mem_pieces.2 (h2 i hi p hp)⟩

omit [TopologicalSpace B] [(i : ι) → TopologicalSpace (P i)] in
theorem pieces_ext {X Y : Set (Space g)} (h : ∀ b, base g b ∈ X → base g b ∈ Y)
    (h' : ∀ i p, block g i p ∈ X → block g i p ∈ Y) : X ⊆ Y := by
  intro x hx
  rcases Attach.cases g x with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
  · exact h b hx
  · exact h' i p hx

end Attach

namespace Bridge

open Attach

variable {S ι : Type} [TopologicalSpace S] [TopologicalSpace ι] {C : ι → Set S}

/-- The parts of the ends over a set. -/
def ovr (C : ι → Set S) (F : Set S) : Set (Br C) := {t | IsEnd t ∧ sg t ∈ F}

/-- The maps for the attachment of a sequence of bridges. -/
noncomputable def sgs (C : ι → Set S) (_ : ℕ) : Br C → S := sg

/-- The space with a sequence of attached bridges. -/
abbrev Bk (C : ι → Set S) : Type := Space (sgs C)

omit [TopologicalSpace ι] in
theorem ovr_eq (F : Set S) : ovr C F = ⋃ o, eo o ∩ sg ⁻¹' F := by
  ext t
  rw [mem_iUnion]
  exact ⟨fun ⟨h, h'⟩ ↦ (isEnd_iff.1 h).imp fun o ho ↦ ⟨ho, h'⟩,
    fun ⟨o, ho, h'⟩ ↦ ⟨isEnd_iff.2 ⟨o, ho⟩, h'⟩⟩

variable [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι]

omit [DiscreteTopology ι] [Finite ι] in
theorem continuous_sgs (j : ℕ) : Continuous (sgs C j) := continuous_sg

instance : CompactSpace (Bk C) := Attach.compactSpace continuous_sgs

instance : T2Space (Bk C) := Attach.t2Space

theorem isClosed_ovr {F : Set S} (hF : IsClosed F) : IsClosed (ovr C F) := by
  rw [ovr_eq]
  exact isClosed_iUnion_of_finite fun o ↦ (isClosed_eo o).inter (hF.preimage continuous_sg)

theorem cut_ovr {F : Set S} (hF : IsClosed F) {k : ℕ} (hk : Cut k F) : Cut k (ovr C F) := by
  classical
  have h (Φ : Finset (Option ι)) : Cut k (⋃ o ∈ Φ, eo (C := C) o ∩ sg ⁻¹' F) := by
    induction Φ using Finset.induction_on with
    | empty => exact GeneralPosition.cut_le (Nat.zero_le k) (show Cut 0 _ by simp [Cut])
    | insert o Φ ho ih =>
      rw [Finset.set_biUnion_insert]
      have hc (o : Option ι) : IsClosed (eo (C := C) o ∩ sg ⁻¹' F) :=
        (isClosed_eo o).inter (hF.preimage continuous_sg)
      refine Cut.disjoint_union (Splits.cut_of_injOn continuous_sg (hc o)
        ((injOn_sg o).mono inter_subset_left) (hk.mono ?_)) ih (hc o)
        (isClosed_biUnion_finset fun o _ ↦ hc o) (disjoint_left.2 fun t ht ht' ↦ ?_)
      · rintro _ ⟨t, ht, rfl⟩
        exact ht.2
      · obtain ⟨o', ho', h1⟩ := mem_iUnion₂.1 ht'
        exact ho (eo_unique ht.1 h1.1 ▸ ho')
  have := Fintype.ofFinite ι
  rw [ovr_eq]
  exact (h Finset.univ).mono (iUnion_mono fun o ↦ subset_iUnion_of_subset (Finset.mem_univ o)
    subset_rfl)

theorem lifts_ovr {F : Set S} (hF : IsClosed F) : Lifts sg F (ovr C F) := by
  intro R R' hR hR' h hc
  refine ⟨sg ⁻¹' R, sg ⁻¹' R', hR.preimage continuous_sg, hR'.preimage continuous_sg,
    subset_rfl, subset_rfl, fun t ht ↦ h ht.2, ?_⟩
  exact (cut_ovr (hF.inter (hR.inter hR')) hc).mono fun t ht ↦ ⟨ht.1.1, ht.1.2, ht.2⟩

/-- Each open subset of `S` extends to the bridges. -/
theorem exists_full {O : Set S} (hO : IsOpen O) : ∃ W : Set (Br C), IsOpen W ∧ sg ⁻¹' O ⊆ W ∧
    (∀ t ∈ W, sg t ∈ closure O) ∧ (∀ t, IsEnd t → t ∈ W → sg t ∈ O) ∧
      closure W ⊆ W ∪ ovr C (closure O \ O) := by
  let A : Set (Pre C) := {w | O ∈ w.val.2.2 ∧ (tau w = 0 ∨ tau w = 1 → rho w ∈ O)}
  have hAo : IsOpen A := by
    have h2 : IsOpen (({w : Pre C | tau w = 0} ∪ {w | tau w = 1}) ∩ (rho ⁻¹' O)ᶜ)ᶜ :=
      (((isClosed_eq continuous_tau continuous_const).union (isClosed_eq continuous_tau
        continuous_const)).inter (hO.preimage continuous_rho).isClosed_compl).isOpen_compl
    have h3 : A = {w | O ∈ w.val.2.2} ∩
        (({w : Pre C | tau w = 0} ∪ {w | tau w = 1}) ∩ (rho ⁻¹' O)ᶜ)ᶜ := by
      ext w
      refine and_congr_right fun _ ↦ ?_
      exact ⟨fun h3 h4 ↦ h4.2 (h3 h4.1), fun h3 h4 ↦ not_not.1 fun h5 ↦ h3 ⟨h4, h5⟩⟩
    rw [h3]
    exact (isClopen_mem O).2.inter h2
  have hAs : ∀ x ∈ A, ∀ y, mk x = mk y → y ∈ A := by
    intro x hx y hy
    have h1 : rho y = rho x := congrArg sg hy.symm
    by_cases h0 : tau x = 0 ∨ tau x = 1
    · have h2 : rho y ∈ O := h1 ▸ hx.2 h0
      exact ⟨mem_of_rho hO h2, fun _ ↦ h2⟩
    · push Not at h0
      exact eq_of_mk_eq hy h0.1 h0.2 ▸ hx
  refine ⟨mk '' A, isOpen_image hAs hAo, fun t ht ↦ ?_, ?_, fun t ht htA ↦ ?_, ?_⟩
  · obtain ⟨w, rfl⟩ := surjective_mk t
    exact ⟨w, ⟨mem_of_rho hO ht, fun _ ↦ ht⟩, rfl⟩
  · rintro _ ⟨w, hw, rfl⟩
    exact rho_mem_closure hw.1
  · obtain ⟨w, rfl⟩ := surjective_mk t
    exact ((mk_mem_image hAs).1 htA).2 ht
  · refine (closure_minimal (image_mono (show A ⊆ {w | O ∈ w.val.2.2} from fun w hw ↦ hw.1))
      (isClosed_image (isClopen_mem O).1)).trans ?_
    rintro _ ⟨w, hw, rfl⟩
    by_cases h : tau w = 0 ∨ tau w = 1 → rho w ∈ O
    · exact .inl ⟨w, ⟨hw, h⟩, rfl⟩
    · push Not at h
      exact .inr ⟨h.1, rho_mem_closure hw, h.2⟩

/-- The open set with given parts and its rim. -/
theorem exists_rim {O : Set S} (hO : IsOpen O) (hF : Cut 2 (closure O \ O)) (b : Prop)
    (E : Finset ℕ) {G L : ℕ → Set (Br C)} (hG : ∀ j, IsOpen (G j)) (hL : ∀ j, IsClosed (L j))
    (hL1 : ∀ j, Cut 1 (L j)) (hLe : ∀ j, ∀ t ∈ L j, ¬IsEnd t)
    (hcl : ∀ j, closure (G j) ⊆ G j ∪ (ovr C (closure O \ O) ∪ L j))
    (hEL : ∀ j ∉ E, L j = ∅) (hEG : ∀ j ∉ E, b → sg ⁻¹' O ⊆ G j)
    (hEG' : ∀ j ∉ E, ∀ t ∈ G j, b ∧ sg t ∈ closure O) :
    IsOpen (pieces (sgs C) {y | b ∧ y ∈ O} G) ∧
      Cut 2 (closure (pieces (sgs C) {y | b ∧ y ∈ O} G) \ pieces (sgs C) {y | b ∧ y ∈ O} G) := by
  have hF0 : IsClosed (closure O \ O) := isClosed_closure.sdiff hO
  have h1 : IsOpen (pieces (sgs C) {y | b ∧ y ∈ O} G) := by
    refine isOpen_pieces continuous_sgs hG fun y hy ↦ ⟨O, E, hO, hy.2, fun z hz ↦ ⟨hy.1, hz⟩, ?_⟩
    exact fun j hj t ht ↦ hEG j hj hy.1 ht
  let Z := pieces (sgs C) {y | b ∧ y ∈ closure O} fun j ↦ closure (G j)
  have hZ : IsClosed Z := by
    refine isClosed_pieces continuous_sgs (fun j ↦ isClosed_closure) fun y hy ↦ ?_
    by_cases hb : b
    · refine ⟨(closure O)ᶜ, E, isClosed_closure.isOpen_compl, fun h ↦ hy ⟨hb, h⟩,
        fun z hz h ↦ hz h.2, fun j hj t ht h ↦ ht ?_⟩
      exact closure_minimal (fun t ht ↦ (hEG' j hj t ht).2)
        (isClosed_closure.preimage continuous_sg) h
    · refine ⟨univ, E, isOpen_univ, mem_univ y, fun z _ h ↦ hb h.1, fun j hj t _ h ↦ ?_⟩
      obtain ⟨t', -, ht'⟩ := mem_closure_iff.1 h univ isOpen_univ (mem_univ t)
      exact hb (hEG' j hj t' ht').1
  let R : ℕ → Set (Br C) := fun j ↦ ovr C (closure O \ O) ∪ L j
  let Y := pieces (sgs C) (closure O \ O) R
  have hR (j) : IsClosed (R j) := (isClosed_ovr hF0).union (hL j)
  have hY : IsClosed Y := by
    refine isClosed_pieces continuous_sgs hR fun y hy ↦ ⟨(closure O \ O)ᶜ, E, hF0.isOpen_compl, hy,
      fun z hz ↦ hz, fun j hj t ht h ↦ ?_⟩
    rcases h with h | h
    · exact ht h.2
    · exact (hEL j hj ▸ h : t ∈ (∅ : Set (Br C)))
  have hYb : base (sgs C) ⁻¹' Y = closure O \ O := by
    ext y
    exact base_mem_pieces
  have hYj (j) : block (sgs C) j ⁻¹' Y = R j := by
    ext t
    exact block_mem_pieces
  refine ⟨h1, Cut.mono (Glued.cut_two_attached continuous_sgs hY ?_ ?_ E ?_ ?_) ?_⟩
  · rwa [hYb]
  · intro j
    rw [hYj]
    exact (cut_ovr hF0 hF).disjoint_union (GeneralPosition.cut_succ (hL1 j)) (isClosed_ovr hF0)
      (hL j) (disjoint_left.2 fun t ht ht' ↦ hLe j t ht' ht.1)
  · intro j hj t ht
    rw [hYj] at ht
    rw [hYb]
    rcases ht with h | h
    · exact h.2
    · exact (hEL j hj ▸ h : t ∈ (∅ : Set (Br C))).elim
  · intro j hj
    rw [hYj, hYb]
    have h2 : R j = ovr C (closure O \ O) := by
      change _ ∪ L j = _
      rw [hEL j hj, union_empty]
    rw [h2]
    exact lifts_ovr hF0
  · have h2 : closure (pieces (sgs C) {y | b ∧ y ∈ O} G) ⊆ Z := by
      refine closure_minimal (pieces_ext (fun y hy ↦ ?_) fun j t ht ↦ ?_) hZ
      · have h3 := base_mem_pieces.1 hy
        exact base_mem_pieces.2 ⟨h3.1, subset_closure h3.2⟩
      · exact block_mem_pieces.2 (subset_closure (block_mem_pieces.1 ht))
    refine pieces_ext (fun y hy ↦ ?_) fun j t ht ↦ ?_
    · have h3 := base_mem_pieces.1 (h2 hy.1)
      exact base_mem_pieces.2 ⟨h3.2, fun h4 ↦ hy.2 (base_mem_pieces.2 ⟨h3.1, h4⟩)⟩
    · have h3 := block_mem_pieces.1 (h2 ht.1)
      exact block_mem_pieces.2 ((hcl j h3).resolve_left fun h4 ↦ ht.2 (block_mem_pieces.2 h4))

end Bridge

end TopologyByExample.OpenProblems.Resolved
