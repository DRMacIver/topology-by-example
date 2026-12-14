/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6221.Basic
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# TBE-OP-6221: the ten conjuncts from "every homeomorphism is a translation"

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6221

open Set TopologyByExample

variable {ι A Gen : Type} [AddCommGroup A] [TopologicalSpace A] [DiscreteTopology A]
  (S : Setup ι A Gen)

namespace Setup

/-- Hypothesis bundle: every homeomorphism of `Tau S` is a translation, and `A` is Boolean. -/
structure Rigid : Prop where
  boolean : ∀ a : A, a + a = 0
  translation : ∀ f : Tau S ≃ₜ Tau S, ∃ g : Tau S, ∀ v : Tau S, f v = v + g

variable {S}

/-- In a Boolean group every element is its own inverse. -/
theorem Rigid.add_self (h : S.Rigid) (g : Tau S) : g + g = 0 :=
  funext fun i => h.boolean (g i)

/-- Under rigidity every homeomorphism is the translation by its value at `0`. -/
theorem Rigid.eq_translate (h : S.Rigid) (f : Tau S ≃ₜ Tau S) : f = S.translate (f 0) := by
  obtain ⟨g, hg⟩ := h.translation f
  ext v
  rw [translate_apply, hg, hg 0, zero_add]

/-- Under rigidity every homeomorphism is an involution. -/
theorem Rigid.apply_apply (h : S.Rigid) (f : Tau S ≃ₜ Tau S) (v : Tau S) : f (f v) = v := by
  rw [h.eq_translate f]
  simp only [translate_apply, add_assoc, h.add_self, add_zero]

variable (S)

omit [DiscreteTopology A] in
/-- `Tau S` is uncountable when `ι` is infinite and `A` nontrivial. -/
theorem not_countable_tau [Infinite ι] [Nontrivial A] : ¬ Countable (Tau S) := by
  intro hc
  have h1 : Cardinal.mk (ι → A) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hc
  rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id] at h1
  have h2 : Cardinal.aleph0 < Cardinal.mk A ^ Cardinal.aleph0 :=
    Cardinal.cantor' _ (Cardinal.one_lt_iff_nontrivial.2 inferInstance)
  have h3 : Cardinal.mk A ^ Cardinal.aleph0 ≤ Cardinal.mk A ^ Cardinal.mk ι :=
    Cardinal.power_le_power_left (Cardinal.mk_ne_zero A) (Cardinal.aleph0_le_mk ι)
  exact absurd (h2.trans_le (h3.trans h1)) (lt_irrefl _)

variable {S}

/-- The translations form an injective family. -/
theorem translate_injective : Function.Injective S.translate := by
  intro g g' hgg
  have := congrArg (fun f : Tau S ≃ₜ Tau S => f 0) hgg
  simpa [translate_apply] using this

theorem uniquelyHomogeneous (h : S.Rigid) : UniquelyHomogeneousSpace (Tau S) := by
  refine ⟨fun x y => ⟨S.translate (y - x), by
    change S.translate (y - x) x = y
    rw [translate_apply, add_sub_cancel], ?_⟩⟩
  intro f hf
  rw [h.eq_translate f]
  congr 1
  obtain ⟨g, hg⟩ := h.translation f
  rw [hg] at hf
  rw [hg, zero_add, ← hf, add_sub_cancel_left]

theorem notCountableHomeo [Infinite ι] [Nontrivial A] (_h : S.Rigid) :
    ¬ CountableHomeomorphismGroup (Tau S) := by
  rintro ⟨hc⟩
  exact not_countable_tau S translate_injective.countable

theorem abelian (h : S.Rigid) : AbelianHomeomorphismGroup (Tau S) := by
  refine ⟨fun f g => ?_⟩
  ext v
  rw [h.eq_translate f, h.eq_translate g]
  simp only [Homeomorph.trans_apply, translate_apply, add_right_comm]

theorem torsion (h : S.Rigid) : TorsionHomeomorphismGroup (Tau S) := by
  refine ⟨fun f => ⟨2, two_pos, funext fun v => ?_⟩⟩
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp_apply, id_eq]
  exact h.apply_apply f v

theorem bihomogeneous (h : S.Rigid) : BihomogeneousSpace (Tau S) := by
  refine ⟨fun x y => ⟨S.translate (x + y), ?_, ?_⟩⟩
  · rw [translate_apply, ← add_assoc, h.add_self, zero_add]
  · rw [translate_apply, add_comm x y, ← add_assoc, h.add_self, zero_add]

/-- Evaluation at `0` is continuous for the compact-open topology. -/
theorem continuous_eval_zero :
    letI : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
    Continuous fun f : Tau S ≃ₜ Tau S => f 0 := by
  let _ : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
  have hc : Continuous (Homeomorph.toContinuousMap : (Tau S ≃ₜ Tau S) → C(Tau S, Tau S)) :=
    continuous_induced_dom
  exact (continuous_eval_const (F := C(Tau S, Tau S)) (0 : Tau S)).comp hc

variable [Infinite ι] [Nontrivial A]

/-- Translation `g ↦ translate g` is continuous from `Tau S` to the compact-open topology. -/
theorem continuous_translate_compactOpen :
    letI : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
    Continuous S.translate := by
  let _ : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
  refine continuous_induced_rng.2 (ContinuousMap.continuous_compactOpen.2 ?_)
  intro K hK U hU
  have hKf : K.Finite := finite_of_isCompact S hK
  have : {g : Tau S | MapsTo ((S.translate g).toContinuousMap) K U} =
      ⋂ k ∈ K, (S.translate k) ⁻¹' U := by
    ext g
    simp only [mem_ofPred_eq, MapsTo, mem_iInter, mem_preimage]
    refine forall₂_congr fun k _ => ?_
    change S.translate g k ∈ U ↔ S.translate k g ∈ U
    rw [translate_apply, translate_apply, add_comm]
  simp only [Function.comp_def]
  rw [this]
  exact hKf.isOpen_biInter fun k _ => hU.preimage (S.translate k).continuous

/-- Compact-open topology on `Homeo` is τ since compacta are finite; composition = addition
cannot be continuous since τ is not Hausdorff. -/
theorem not_compactOpenHomeoGroup [Infinite A] [Nontrivial Gen] (h : S.Rigid) :
    ¬ CompactOpenHomeoGroup (Tau S) := by
  intro hG
  let _ : TopologicalSpace (Tau S ≃ₜ Tau S) := compactOpenHomeoTopology (Tau S)
  have hc : Continuous (fun p : (Tau S ≃ₜ Tau S) × (Tau S ≃ₜ Tau S) ↦ p.1.trans p.2) :=
    hG.continuous_comp
  have hadd : Continuous fun p : Tau S × Tau S => p.1 + p.2 := by
    have := continuous_eval_zero.comp (hc.comp
      ((continuous_translate_compactOpen.comp continuous_fst).prodMk
        (continuous_translate_compactOpen.comp continuous_snd)))
    convert this using 2 with p
    simp [translate_apply]
  have := t1 S
  apply not_t2 S
  rw [t2_iff_isClosed_diagonal]
  have : Set.diagonal (Tau S) = (fun p : Tau S × Tau S => p.1 + p.2) ⁻¹' {0} := by
    ext ⟨a, b⟩
    simp only [mem_diagonal_iff, mem_preimage, mem_singleton_iff]
    constructor
    · rintro rfl; exact h.add_self a
    · intro hab
      calc a = a + (b + b) := by rw [h.add_self, add_zero]
        _ = (a + b) + b := (add_assoc _ _ _).symm
        _ = b := by rw [hab, zero_add]
  rw [this]
  exact isClosed_singleton.preimage hadd

theorem not_cdh [Infinite A] [Nontrivial Gen] [Countable ι] [Countable A] (h : S.Rigid) :
    ¬ CountableDenseHomogeneousSpace (Tau S) := by
  rintro ⟨hcdh⟩
  obtain ⟨Q, hQc, hQd⟩ := exists_countable_dense S
  obtain ⟨x, hx⟩ : ∃ x, x ∉ Q := by
    by_contra! hall
    exact not_countable_tau S (Set.countable_univ_iff.1 (by
      rwa [eq_univ_of_forall hall] at hQc))
  obtain ⟨f, hf⟩ := hcdh Q (insert x Q) hQc hQd (hQc.insert x)
    (hQd.mono (subset_insert x Q))
  apply hx
  have hff : f '' (f '' Q) = Q := by
    rw [image_image]
    simp [h.apply_apply f]
  rw [← hff, hf]
  exact image_mono (subset_insert x Q) (hf ▸ mem_insert x Q)

end Setup

end TopologyByExample.OpenProblems.Solutions.TbeOp6221
