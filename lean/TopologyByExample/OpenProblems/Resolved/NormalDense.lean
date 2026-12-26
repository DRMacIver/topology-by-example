/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.DenseEmbedding
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.SparseTwin083
import TopologyByExample.Theorems.TinyBundle001

/-!
# Normal dense subspaces of powers of the line

In a space with the countable chain condition the closure of an open set is the closure of a union
of countably many basic open sets. It follows that in a normal dense subspace of a power of the
real line two disjoint closed sets are separated by a union of countably many basic open boxes.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.NormalDense

section Code

variable {Z P : Type*} [TopologicalSpace Z] {O : P → Set Z}

/-- In a space with the countable chain condition closures of open sets are closures of unions of
countably many basic sets. -/
theorem closure_code
    (hccc : ∀ S : Set (Set Z), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    (hO : ∀ p, IsOpen (O p)) (hb : ∀ U, IsOpen U → ∀ z ∈ U, ∃ p, z ∈ O p ∧ O p ⊆ U)
    {U : Set Z} (hU : IsOpen U) :
    ∃ s : ℕ → Option P, closure (⋃ n, (s n).elim ∅ O) = closure U := by
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint_subfamily
    {V : Set Z | V.Nonempty ∧ V ⊆ U ∧ ∃ p, O p = V}
  have hMc : M.Countable := hccc M (fun V hV ↦ by
    obtain ⟨h1, -, p, rfl⟩ := hM hV
    exact ⟨hO p, h1⟩) hd
  have : ∃ s : ℕ → Option P, ⋃ n, (s n).elim ∅ O = ⋃₀ M := by
    rcases M.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ none, by simp⟩
    · obtain ⟨e, rfl⟩ := hMc.exists_eq_range hne
      choose p hp using fun n ↦ (hM (mem_range_self n)).2.2
      refine ⟨fun n ↦ some (p n), ?_⟩
      simp only [Option.elim_some, hp, sUnion_range]
  obtain ⟨s, hs⟩ := this
  refine ⟨s, ?_⟩
  rw [hs]
  refine (closure_mono (sUnion_subset fun V hV ↦ (hM hV).2.1)).antisymm
    (closure_minimal (fun z hz ↦ ?_) isClosed_closure)
  by_contra hn
  obtain ⟨p, hzp, hp⟩ := hb _ (hU.inter isClosed_closure.isOpen_compl) z ⟨hz, hn⟩
  have h2 : ∀ V ∈ M, Disjoint (O p) V := fun V hV ↦ disjoint_left.2 fun y hy hyV ↦
    (hp hy).2 (subset_closure ⟨V, hV, hyV⟩)
  have h3 := hmax (O p) ⟨⟨z, hzp⟩, hp.trans inter_subset_left, p, rfl⟩ h2
  exact (hp hzp).2 (subset_closure ⟨_, h3, hzp⟩)

end Code

variable {L H : Type} [TopologicalSpace L]

/-- Disjoint closed sets in a normal dense subspace of a power of the line are separated by
countably many boxes. -/
theorem exists_boxes [NormalSpace L] {e : L → H → ℝ} (he : IsDenseInducing e) {A B : Set L}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ (J : Type) (_ : Countable J) (F : J → Finset H) (I : J → H → Set ℝ),
      (∀ j h, IsOpen (I j h)) ∧ (∀ a ∈ A, ∃ j, ∀ h ∈ F j, e a h ∈ I j h) ∧
      ∀ b ∈ B, ∀ j, ¬ ∀ h ∈ F j, e b h ∈ I j h := by
  classical
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hAB
  let P : Type := Σ F : Finset H, F → countableBasis ℝ
  let O (p : P) : Set L := {z | ∀ h : p.1, e z h.val ∈ (p.2 h).val}
  have hOo (p : P) : IsOpen (O p) := by
    have : O p = ⋂ h : p.1, (fun z ↦ e z h.val) ⁻¹' (p.2 h).val := by
      ext z
      simp only [O, mem_ofPred_eq, mem_iInter, mem_preimage]
    rw [this]
    exact isOpen_iInter_of_finite fun h ↦ (isOpen_of_mem_countableBasis (p.2 h).property).preimage
      ((continuous_apply _).comp he.continuous)
  have hb : ∀ W, IsOpen W → ∀ z ∈ W, ∃ p, z ∈ O p ∧ O p ⊆ W := by
    intro W hW z hz
    obtain ⟨W', hW', rfl⟩ := he.isInducing.isOpen_iff.1 hW
    obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hW' _ hz
    choose C hC hzC hCu using fun h : F ↦
      (isBasis_countableBasis ℝ).exists_subset_of_mem_open (hu _ h.property).2
        (hu _ h.property).1
    exact ⟨⟨F, fun h ↦ ⟨C h, hC h⟩⟩, hzC, fun y hy ↦ hF fun h hh ↦ hCu ⟨h, hh⟩ (hy ⟨h, hh⟩)⟩
  have hccc := ccc_of_isDenseInducing he ccc_pi_of_separable
  obtain ⟨s, hs⟩ := closure_code hccc hOo hb hV
  let H₀ : Set H := ⋃ n, (s n).elim ∅ fun p ↦ (p.1 : Set H)
  have hH₀ : H₀.Countable := countable_iUnion fun n ↦ by
    cases s n with
    | none => exact countable_empty
    | some p => exact p.1.countable_toSet
  have : Countable H₀ := hH₀.to_subtype
  let Q : Type := Σ F : Finset H₀, F → countableBasis ℝ
  let O' (q : Q) : Set L := {z | ∀ h : q.1, e z h.val.val ∈ (q.2 h).val}
  have : Countable Q := inferInstanceAs (Countable (Σ F : Finset H₀, F → countableBasis ℝ))
  refine ⟨{q : Q // Disjoint (O' q) V}, inferInstance, fun q ↦ q.val.1.map (.subtype _),
    fun q h ↦ if hh : ∃ hh : h ∈ H₀, (⟨h, hh⟩ : H₀) ∈ q.val.1 then
      (q.val.2 ⟨⟨h, hh.choose⟩, hh.choose_spec⟩).val else univ, fun q h ↦ ?_, fun a ha ↦ ?_,
    fun b hbB q hq ↦ ?_⟩
  · dsimp only
    split_ifs
    · exact isOpen_of_mem_countableBasis (Subtype.property _)
    · exact isOpen_univ
  · have haV : a ∈ (closure V)ᶜ := fun h ↦ (hUV.closure_right hU).ne_of_mem (hAU ha) h rfl
    obtain ⟨p, hap, hpV⟩ := hb _ isClosed_closure.isOpen_compl a haV
    let q : Q := ⟨p.1.subtype (· ∈ H₀), fun h ↦ p.2 ⟨h.val.val, Finset.mem_subtype.1 h.property⟩⟩
    have hqo : IsOpen (O' q) := by
      have : O' q = ⋂ h : q.1, (fun z ↦ e z h.val.val) ⁻¹' (q.2 h).val := by
        ext z
        simp only [O', mem_ofPred_eq, mem_iInter, mem_preimage]
      rw [this]
      exact isOpen_iInter_of_finite fun h ↦
        (isOpen_of_mem_countableBasis (q.2 h).property).preimage
          ((continuous_apply _).comp he.continuous)
    refine ⟨⟨q, disjoint_left.2 fun w hw hwV ↦ ?_⟩, fun h hh ↦ ?_⟩
    · have h1 : w ∈ closure (⋃ n, (s n).elim ∅ O) := hs ▸ subset_closure hwV
      obtain ⟨w', hw'q, hw'⟩ := mem_closure_iff.1 h1 _ hqo hw
      obtain ⟨n, hn⟩ := mem_iUnion.1 hw'
      cases hsn : s n with
      | none => simp only [hsn, Option.elim_none, mem_empty_iff_false] at hn
      | some p' =>
        rw [hsn] at hn
        have hn : w' ∈ O p' := hn
        have hsub (h) (hh : h ∈ p'.1) : h ∈ H₀ := mem_iUnion.2 ⟨n, by rw [hsn]; exact hh⟩
        let R : Set (H → ℝ) := (⋂ h : p'.1, (fun v ↦ v h.val) ⁻¹' (p'.2 h).val) ∩
          ⋂ h : p.1, (fun v ↦ v h.val) ⁻¹' (p.2 h).val
        have hR : IsOpen R := (isOpen_iInter_of_finite fun h ↦
          (isOpen_of_mem_countableBasis (p'.2 h).property).preimage (continuous_apply _)).inter
            (isOpen_iInter_of_finite fun h ↦
              (isOpen_of_mem_countableBasis (p.2 h).property).preimage (continuous_apply _))
        have hRn : R.Nonempty := by
          refine ⟨fun h ↦ if h ∈ H₀ then e w' h else e a h, mem_iInter.2 fun h ↦ ?_,
            mem_iInter.2 fun h ↦ ?_⟩
          · simpa only [mem_preimage, hsub _ h.property, ite_true] using hn h
          · by_cases hh : h.val ∈ H₀
            · simpa only [mem_preimage, hh, ite_true] using
                hw'q ⟨⟨h.val, hh⟩, Finset.mem_subtype.2 h.property⟩
            · simpa only [mem_preimage, hh, ite_false] using hap h
        obtain ⟨z, hz1, hz2⟩ := he.dense.exists_mem_open hR hRn
        refine hpV (show z ∈ O p from mem_iInter.1 hz2) ?_
        rw [← hs]
        exact subset_closure (mem_iUnion.2 ⟨n, by rw [hsn]; exact mem_iInter.1 hz1⟩)
    · obtain ⟨x, hx, rfl⟩ := Finset.mem_map.1 hh
      have h2 : ∃ hh : x.val ∈ H₀, (⟨x.val, hh⟩ : H₀) ∈ q.1 := ⟨x.property, hx⟩
      have h3 := hap ⟨x.val, Finset.mem_subtype.1 hx⟩
      change e a x.val ∈ if hh : ∃ hh : x.val ∈ H₀, (⟨x.val, hh⟩ : H₀) ∈ q.1 then
        (q.2 ⟨⟨x.val, hh.choose⟩, hh.choose_spec⟩).val else univ
      rw [dite_eq_left h2]
      exact h3
  · refine q.property.ne_of_mem (a := b) (fun h ↦ ?_) (hBV hbB) rfl
    have h2 : ∃ hh : h.val.val ∈ H₀, (⟨h.val.val, hh⟩ : H₀) ∈ q.val.1 :=
      ⟨h.val.property, h.property⟩
    have h3 := hq h.val.val (Finset.mem_map.2 ⟨h.val, h.property, rfl⟩)
    change e b h.val.val ∈ if hh : ∃ hh : h.val.val ∈ H₀, (⟨h.val.val, hh⟩ : H₀) ∈ q.val.1 then
      (q.val.2 ⟨⟨h.val.val, hh.choose⟩, hh.choose_spec⟩).val else univ at h3
    rw [dite_eq_left h2] at h3
    exact h3

end TopologyByExample.OpenProblems.Resolved.NormalDense

end
