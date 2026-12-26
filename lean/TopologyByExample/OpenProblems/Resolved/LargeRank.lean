/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.SmallInd
import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Transfinite large inductive dimension of compacta of finite small inductive dimension

For a compact Hausdorff space with `ind X ≤ m` the transfinite large inductive dimension is at most
`ω ^ m`. The main step is a sum formula: if a set is the union of two closed subsets of ranks at
most `α` and `β`, its rank is at most `α + β`. In a compact space of small inductive dimension at
most `m + 1` disjoint closed sets are separated by a closed set which is covered by finitely many
closed sets of small inductive dimension at most `m`, and `ω ^ m * N < ω ^ (m + 1)`.

So for a fixed `m ≥ 1` the value `ω ^ m + 1` does not occur.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Ordinal

namespace TopologyByExample.OpenProblems.Resolved.LargeRank

open Opit2Ch57To70

variable {X : Type} [TopologicalSpace X]

/-- The step condition in the definition of the transfinite large inductive dimension. -/
def Step (R : Ordinal.{0} → Set X → Prop) (β : Ordinal.{0}) (S : Set X) : Prop :=
  ∀ F U : Set X, IsClosed F → IsOpen U → S ∩ F ⊆ U →
    ∃ V : Set X, IsOpen V ∧ S ∩ F ⊆ V ∧ V ⊆ U ∧ ∃ γ < β, R γ ((S ∩ closure (S ∩ V)) \ V)

/-- The admissible rank relations. -/
def Good (R : Ordinal.{0} → Set X → Prop) : Prop :=
  (∀ S : Set X, R 0 S → S = ∅) ∧ ∀ β S, 0 < β → R β S → Step R β S

/-- The set `S` has rank at most `β`. For `S = X` this is `1 + trInd X ≤ β`. -/
def Rank (β : Ordinal.{0}) (S : Set X) : Prop := ∃ R, Good R ∧ R β S

theorem Step.mono {R R' : Ordinal.{0} → Set X → Prop} (h : ∀ β S, R β S → R' β S)
    {β : Ordinal.{0}} {S : Set X} (hs : Step R β S) : Step R' β S := by
  intro F U hF hU hSU
  obtain ⟨V, hV, hSV, hVU, γ, hγ, hR⟩ := hs F U hF hU hSU
  exact ⟨V, hV, hSV, hVU, γ, hγ, h _ _ hR⟩

theorem good_rank : Good (Rank (X := X)) := by
  constructor
  · rintro S ⟨R, hR, h⟩
    exact hR.1 S h
  · rintro β S hβ ⟨R, hR, h⟩
    exact (hR.2 β S hβ h).mono fun _ _ h ↦ ⟨R, hR, h⟩

theorem Rank.eq_empty {S : Set X} (h : Rank 0 S) : S = ∅ := good_rank.1 S h

theorem Rank.step {β : Ordinal.{0}} {S : Set X} (hβ : 0 < β) (h : Rank β S) : Step Rank β S :=
  good_rank.2 β S hβ h

theorem rank_of_step {β : Ordinal.{0}} {S : Set X} (hβ : 0 < β) (h : Step Rank β S) :
    Rank β S := by
  refine ⟨fun β' S' ↦ Rank β' S' ∨ (β' = β ∧ S' = S), ⟨?_, ?_⟩, Or.inr ⟨rfl, rfl⟩⟩
  · rintro S' (h' | ⟨rfl, -⟩)
    · exact h'.eq_empty
    · exact (lt_irrefl _ hβ).elim
  · rintro β' S' hβ' (h' | ⟨rfl, rfl⟩)
    · exact (h'.step hβ').mono fun _ _ h ↦ Or.inl h
    · exact h.mono fun _ _ h ↦ Or.inl h

theorem rank_zero_empty : Rank 0 (∅ : Set X) := by
  refine ⟨fun β S ↦ β = 0 ∧ S = ∅, ⟨fun S h ↦ h.2, ?_⟩, rfl, rfl⟩
  rintro β S hβ ⟨rfl, -⟩
  exact (lt_irrefl _ hβ).elim

theorem rank_empty (β : Ordinal.{0}) : Rank β (∅ : Set X) := by
  rcases eq_or_ne β 0 with rfl | hβ
  · exact rank_zero_empty
  have hβ' := pos_iff_ne_zero.2 hβ
  refine rank_of_step hβ' fun F U _ hU h ↦ ⟨∅, isOpen_empty, by simp, empty_subset _, 0, hβ', ?_⟩
  simpa using rank_zero_empty

theorem Rank.le {β β' : Ordinal.{0}} {S : Set X} (h : Rank β S) (hβ : β ≤ β') : Rank β' S := by
  rcases eq_or_ne β 0 with rfl | h0
  · rw [h.eq_empty]
    exact rank_empty β'
  have hpos := pos_iff_ne_zero.2 h0
  refine rank_of_step (hpos.trans_le hβ) fun F U hF hU hSU ↦ ?_
  obtain ⟨V, hV, hSV, hVU, γ, hγ, hR⟩ := h.step hpos F U hF hU hSU
  exact ⟨V, hV, hSV, hVU, γ, hγ.trans_le hβ, hR⟩

theorem isClosed_boundary {S V : Set X} (hS : IsClosed S) (hV : IsOpen V) :
    IsClosed ((S ∩ closure (S ∩ V)) \ V) := (hS.inter isClosed_closure).sdiff hV

/-- The rank is monotone for closed sets. -/
theorem Rank.subset {β : Ordinal.{0}} : ∀ {S T : Set X}, Rank β S → IsClosed T → T ⊆ S →
    Rank β T := by
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro S T h hT hTS
    rcases eq_or_ne β 0 with rfl | h0
    · rw [subset_empty_iff.1 (hTS.trans h.eq_empty.subset)]
      exact rank_zero_empty
    have hpos := pos_iff_ne_zero.2 h0
    refine rank_of_step hpos fun F U hF hU hTU ↦ ?_
    have hST : S ∩ (T ∩ F) = T ∩ F := inter_eq_right.2 (inter_subset_left.trans hTS)
    obtain ⟨V, hV, hSV, hVU, γ, hγ, hR⟩ := h.step hpos (T ∩ F) U (hT.inter hF) hU
      (hST.subset.trans hTU)
    refine ⟨V, hV, hST.symm.subset.trans hSV, hVU, γ, hγ, ih γ hγ hR (isClosed_boundary hT hV) ?_⟩
    exact sdiff_subset_sdiff_left (inter_subset_inter hTS
      (closure_mono (inter_subset_inter_left _ hTS)))

/-- The sum formula for the rank of a union of two closed sets. -/
theorem Rank.union [NormalSpace X] {α β : Ordinal.{0}} {F₁ : Set X} (h₁ : Rank α F₁)
    (hF₁ : IsClosed F₁) : ∀ {F₂ : Set X}, Rank β F₂ → IsClosed F₂ → Rank (α + β) (F₁ ∪ F₂) := by
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro F₂ h₂ hF₂
    rcases eq_or_ne β 0 with rfl | h0
    · rw [h₂.eq_empty, union_empty, add_zero]
      exact h₁
    have hpos := pos_iff_ne_zero.2 h0
    refine rank_of_step (hpos.trans_le le_add_self) fun F U hF hU hSU ↦ ?_
    have hA : IsClosed ((F₁ ∪ F₂) ∩ F) := (hF₁.union hF₂).inter hF
    obtain ⟨O, hO, hAO, hOU⟩ := normal_exists_closure_subset hA hU hSU
    obtain ⟨V₂, hV₂, hAV₂, hV₂O, γ, hγ, hR⟩ := h₂.step hpos _ O hA hO (inter_subset_right.trans hAO)
    let V : Set X := (F₁ \ O ∪ F₂ \ V₂)ᶜ ∩ U
    have hV : IsOpen V := ((hF₁.sdiff hO).union (hF₂.sdiff hV₂)).isOpen_compl.inter hU
    have hV1 : F₁ ∩ V ⊆ O := fun y ⟨hy, hy', _⟩ ↦ by_contra fun h ↦ hy' (Or.inl ⟨hy, h⟩)
    have hV2 : F₂ ∩ V ⊆ V₂ := fun y ⟨hy, hy', _⟩ ↦ by_contra fun h ↦ hy' (Or.inr ⟨hy, h⟩)
    refine ⟨V, hV, ?_, inter_subset_right, α + γ, by gcongr, ?_⟩
    · intro y hy
      refine ⟨?_, hSU hy⟩
      rintro (⟨h, h'⟩ | ⟨h, h'⟩)
      · exact h' (hAO hy)
      · exact h' (hAV₂ ⟨h, hy⟩)
    · refine (ih γ hγ hR (isClosed_boundary hF₂ hV₂)).subset
        (isClosed_boundary (hF₁.union hF₂) hV) ?_
      rintro y ⟨⟨hyS, hyc⟩, hyV⟩
      rw [union_inter_distrib_right, closure_union] at hyc
      have hyU : y ∈ U := by
        rcases hyc with h | h
        · exact hOU (closure_mono hV1 h)
        · exact hOU (closure_mono (hV2.trans hV₂O) h)
      by_cases hy1 : y ∈ F₁
      · exact Or.inl hy1
      have hy2 : y ∈ F₂ := hyS.resolve_left hy1
      refine Or.inr ⟨⟨hy2, ?_⟩, fun h ↦ hyV ⟨?_, hyU⟩⟩
      · exact closure_mono (subset_inter inter_subset_left hV2)
          (hyc.resolve_left fun h ↦ hy1 (closure_minimal inter_subset_left hF₁ h))
      · rintro (⟨h1, -⟩ | ⟨-, h2⟩)
        · exact hy1 h1
        · exact h2 h

/-- A finite union of closed sets of rank at most `α` has rank at most `α` times the number of the
sets. -/
theorem rank_biUnion [NormalSpace X] {α : Ordinal.{0}} {ι : Type} (t : Finset ι) (K : ι → Set X)
    (hK : ∀ i ∈ t, IsClosed (K i)) (h : ∀ i ∈ t, Rank α (K i)) :
    Rank (α * t.card) (⋃ i ∈ t, K i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simpa using rank_zero_empty
  | insert i t hi ih =>
    have h1 := ih (fun j hj ↦ hK j (Finset.mem_insert_of_mem hj))
      fun j hj ↦ h j (Finset.mem_insert_of_mem hj)
    have h2 := h1.union (isClosed_biUnion_finset fun j hj ↦ hK j (Finset.mem_insert_of_mem hj))
      (h i (Finset.mem_insert_self _ _)) (hK i (Finset.mem_insert_self _ _))
    rw [Finset.card_insert_of_notMem hi, Finset.set_biUnion_insert, union_comm, Nat.cast_succ,
      mul_add_one]
    exact h2

/-- A closed subset of small inductive dimension at most `m` of a compact Hausdorff space has rank
at most `ω ^ m`. -/
theorem rank_of_small [CompactSpace X] [T2Space X] {m : ℕ} : ∀ {S : Set X}, IsClosed S →
    SmallInductiveDimLe m S → Rank (ω ^ (m : Ordinal.{0})) S := by
  induction m with
  | zero =>
    intro S hS h
    have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
    have := Solutions.TbeOp1242.smallInductiveDimLe_zero_iff.1 h
    have hl := Solutions.TbeOp1242.largeInductiveDimLe_zero_of_lindelof (X := S)
    rw [Nat.cast_zero, opow_zero]
    refine rank_of_step one_pos fun F U hF hU hSU ↦ ?_
    obtain ⟨C, hC, hFC, hCU, hfr⟩ := hl ((↑) ⁻¹' F) ((↑) ⁻¹' U) (hF.preimage continuous_subtypeVal)
      (hU.preimage continuous_subtypeVal) fun x hx ↦ hSU ⟨x.property, hx⟩
    have hcl := Solutions.TbeOp1242.isClopen_of_frontier_eq_empty hC hfr
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hC
    have hSO : IsClosed (S ∩ O) := by
      have := hS.isClosedEmbedding_subtypeVal.isClosedMap _ hcl.1
      rwa [Subtype.image_preimage_coe] at this
    refine ⟨O ∩ U, hO.inter hU, fun x hx ↦ ⟨hFC (a := ⟨x, hx.1⟩) hx.2, hSU hx⟩,
      inter_subset_right, 0, one_pos, ?_⟩
    have : (S ∩ closure (S ∩ (O ∩ U))) \ (O ∩ U) = ∅ := by
      refine eq_empty_of_forall_notMem ?_
      rintro x ⟨⟨hx, hx'⟩, hn⟩
      have hxO : x ∈ S ∩ O :=
        closure_minimal (inter_subset_inter_right _ inter_subset_left) hSO hx'
      exact hn ⟨hxO.2, hCU (a := ⟨x, hx⟩) hxO.2⟩
    rw [this]
    exact rank_zero_empty
  | succ m ih =>
    intro S hS h
    have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
    have he := hS.isClosedEmbedding_subtypeVal
    refine rank_of_step (opow_pos _ omega0_pos) fun F U hF hU hSU ↦ ?_
    obtain ⟨C, hC, hFC, hCU, t, K, hK, hCK, hKm⟩ := SmallInd.exists_separation h
      (hF.preimage (continuous_subtypeVal (p := (· ∈ S))))
      (hU.isClosed_compl.preimage continuous_subtypeVal)
      (disjoint_left.2 fun x hx hx' ↦ hx' (hSU ⟨x.property, hx⟩))
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hC
    refine ⟨O ∩ U, hO.inter hU, fun x hx ↦ ⟨hFC (a := ⟨x, hx.1⟩) hx.2, hSU hx⟩,
      inter_subset_right, ω ^ (m : Ordinal.{0}) * t.card, ?_, ?_⟩
    · rw [Nat.cast_succ, opow_add_one]
      exact (mul_lt_mul_iff_right₀ (opow_pos _ omega0_pos)).2 (natCast_lt_omega0 _)
    · refine (rank_biUnion t (fun x ↦ (↑) '' K x) (fun x _ ↦ he.isClosedMap _ (hK x))
        fun x hx ↦ ih (he.isClosedMap _ (hK x)) ?_).subset
          (isClosed_boundary hS (hO.inter hU)) ?_
      · exact (Solutions.TbeOp1242.smallInductiveDimLe_subspace_iff S _).1 (hKm x hx)
      · rintro x ⟨⟨hx, hx'⟩, hn⟩
        have hcl : (⟨x, hx⟩ : S) ∈ closure ((↑) ⁻¹' O : Set S) := by
          rw [closure_subtype, Subtype.image_preimage_coe]
          exact closure_mono (inter_subset_inter_right _ inter_subset_left) hx'
        have hxU : x ∈ U := by_contra fun h ↦ disjoint_left.1 hCU hcl h
        have hfr : (⟨x, hx⟩ : S) ∈ frontier ((↑) ⁻¹' O : Set S) := by
          refine ⟨hcl, fun h ↦ hn ⟨?_, hxU⟩⟩
          exact (interior_subset h : (⟨x, hx⟩ : S) ∈ ((↑) ⁻¹' O : Set S))
        obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hCK hfr)
        exact mem_biUnion hy ⟨_, hxy, rfl⟩

/-- For every `m` there are only few possible values of the transfinite large inductive dimension
of a compactum of small inductive dimension `m`; in particular `ω ^ m + 1` is not a value. -/
theorem op3637 : ¬ PasynkovCompactFixedSmallIndArbitraryTransfiniteLargeInd := by
  rintro ⟨m, hm, h⟩
  have h1m : (1 : Ordinal.{0}) ≤ m := by exact_mod_cast (by omega : 1 ≤ m)
  have hω : (ω : Ordinal.{0}) ≤ ω ^ (m : Ordinal.{0}) := by
    simpa using opow_le_opow_right omega0_pos h1m
  have hlt : ω ^ (m : Ordinal.{0}) < ω_ 1 :=
    Ordinal.isPrincipal_opow_omega 1 Ordinal.omega0_lt_omega_one
      ((natCast_lt_omega0 m).trans Ordinal.omega0_lt_omega_one)
  obtain ⟨X, _, _, _, hX, -, -, hn⟩ := h (ω ^ (m : Ordinal.{0}) + 1) (hω.trans le_self_add)
    ((Cardinal.isSuccLimit_omega 1).add_one_lt hlt)
  refine hn _ (Order.lt_add_one_iff.2 le_rfl) ?_
  have h2 := rank_of_small (X := X) isClosed_univ
    ((Solutions.TbeOp1242.smallInductiveDimLe_congr (Homeomorph.Set.univ X)).2 hX)
  rw [← one_add_of_omega0_le hω] at h2
  obtain ⟨R, hR, h2⟩ := h2
  exact ⟨R, h2, hR.1, hR.2⟩

end TopologyByExample.OpenProblems.Resolved.LargeRank
