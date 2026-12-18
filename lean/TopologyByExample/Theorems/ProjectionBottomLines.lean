/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBottom
public import TopologyByExample.Theorems.SparseTwin014
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Open extension of an arbitrary disjoint sum of lines

An arc in one line can jump to the added point at its last parameter.
Two such arcs in distinct lines meet only at that point. Taking more
than continuum many lines gives the required failure of the weight bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology TopologicalSpace Cardinal Set

namespace TopologyByExample.IndependentProjection

namespace Bottom

open OpenExtension

variable {X : Type} [TopologicalSpace X]

/-- Replacing the last value of an injective path by the added point
produces a path whose remaining values stay on the original arc. -/
theorem jump {x y : X} {p : Path x y} (hp : Function.Injective p) :
    ∃ q : Path (OpenExtension.some x) point, Function.Injective q ∧
      ∀ t, q t ≠ point → q t = OpenExtension.some (p t) := by
  classical
  let f (t : unitInterval) : OpenExtension X := if t = 1 then point else OpenExtension.some (p t)
  have hf : Continuous f := by
    refine continuous_def.mpr fun s hs ↦ ?_
    by_cases h : point ∈ s
    · rw [eq_univ_of_isOpen_of_point_mem hs h, preimage_univ]
      exact isOpen_univ
    have he : f ⁻¹' s = {1}ᶜ ∩ (OpenExtension.some ∘ p) ⁻¹' s := by
      ext t
      by_cases ht : t = 1 <;> simp [f, ht, h]
    rw [he]
    exact isClosed_singleton.isOpen_compl.inter (hs.preimage (continuous_some.comp p.continuous))
  let q : Path (OpenExtension.some x) point := ⟨⟨f, hf⟩, by simp [f], by simp [f]⟩
  refine ⟨q, ?_, fun t ht ↦ ?_⟩
  · intro s t h
    change f s = f t at h
    unfold f at h
    split_ifs at h with hs ht ht
    · exact hs.trans ht.symm
    · exact (point_ne_some _ h).elim
    · exact (some_ne_point _ h).elim
    · exact hp (some_injective h)
  · change f t = _
    exact ite_eq_right (fun h ↦ ht (by change f t = _; simp [f, h]))

/-- The only new local arc condition is the global one at the adjoined point. -/
theorem localArcs [LocallyInjectivelyPathConnectedSpace X]
    (h : InjectivelyPathConnectedSpace (OpenExtension X)) :
    LocallyInjectivelyPathConnectedSpace (OpenExtension X) := by
  constructor
  intro x U hU hx
  cases x with
  | point =>
    refine ⟨univ, isOpen_univ, mem_univ _, (eq_univ_of_isOpen_of_point_mem hU hx).ge, ?_⟩
    exact (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.Set.univ _)).mpr h
  | coe x =>
    obtain ⟨V, hV, hxV, hVU, hV'⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x _
      (hU.preimage continuous_some) hx
    exact ⟨OpenExtension.some '' V, isOpenMap_some _ hV, mem_image_of_mem _ hxV,
      image_subset_iff.mpr hVU,
      (Homeomorph.injectivelyPathConnectedSpace_iff (isEmbedding_some.homeomorphImage V)).mp hV'⟩

variable {D : Type} [TopologicalSpace D]

private theorem toPoint (d : D) (x : ℝ) :
    ∃ q : Path (OpenExtension.some (d, x)) point, Function.Injective q ∧
      ∀ t, q t ≠ point → ∃ y : ℝ, q t = OpenExtension.some (d, y) := by
  let p := (Path.segment x (x + 1)).map (continuous_const.prodMk continuous_id :
    Continuous (fun y ↦ (d, y)))
  have hp : Function.Injective p :=
    fun _ _ h ↦ Path.segment_injective_of_ne (by linarith : x ≠ x + 1) (congrArg Prod.snd h)
  obtain ⟨q, hq, he⟩ := jump hp
  exact ⟨q, hq, fun t ht ↦ ⟨_, he t ht⟩⟩

private theorem lineArcs : InjectivelyPathConnectedSpace (OpenExtension (D × ℝ)) := by
  constructor
  intro x y hxy
  cases x with
  | point =>
    cases y with
    | point => exact (hxy rfl).elim
    | coe y =>
      obtain ⟨p, hp, _⟩ := toPoint y.1 y.2
      exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective⟩
  | coe x =>
    obtain ⟨p, hp, he⟩ := toPoint x.1 x.2
    cases y with
    | point => exact ⟨p, hp⟩
    | coe y =>
      obtain ⟨d, x⟩ := x
      obtain ⟨e, y⟩ := y
      by_cases h : d = e
      · subst e
        have hne : x ≠ y := fun h ↦ hxy (by rw [h])
        let f (t : ℝ) := OpenExtension.some (d, t)
        have hf : Continuous f := continuous_some.comp (continuous_const.prodMk continuous_id)
        have hi : Function.Injective f := fun _ _ h ↦ congrArg Prod.snd (some_injective h)
        exact ⟨(Path.segment x y).map hf, hi.comp (Path.segment_injective_of_ne hne)⟩
      obtain ⟨q, hq, hg⟩ := toPoint e y
      refine ⟨p.trans q.symm, injective_trans hp (hq.comp unitInterval.symm_bijective.injective)
        (fun s t hst ↦ ?_)⟩
      by_contra hn
      obtain ⟨a, ha⟩ := he s hn
      obtain ⟨b, hb⟩ := hg (unitInterval.symm t) (hst ▸ hn : q.symm t ≠ point)
      exact h (congrArg Prod.fst (some_injective (ha.symm.trans (hst.trans hb))))

/-- The open fibres require at least one basis member per index. -/
theorem index_bound [DiscreteTopology D] [h : WeightAtMostContinuum (D × ℝ)] : #D ≤ 𝔠 := by
  obtain ⟨B, hB, hc⟩ := h.out
  have cover (d : D) : ∃ U : B, (d, (0 : ℝ)) ∈ U.val ∧ U.val ⊆ Prod.fst ⁻¹' {d} := by
    obtain ⟨U, hU, hd, hu⟩ := hB.isOpen_iff.mp ((isOpen_discrete {d}).preimage continuous_fst)
      (d, 0) rfl
    exact ⟨⟨U, hU⟩, hd, hu⟩
  choose u hu hsub using cover
  exact (mk_le_of_injective (f := u) fun d e h ↦
    (hsub e (show (d, (0 : ℝ)) ∈ (u e).val from h ▸ hu d) : d = e)).trans hc

open CompactHausdorff PolishSpaces

/-- Use a sum of real lines indexed by the power set of the reals. -/
theorem lines (k : ℕ) (hk : k = 14 ∨ k = 23) :
    Base (WithDiscreteTopology (Set ℝ) × ℝ) [5, k, 15, 17] := by
  let D := WithDiscreteTopology (Set ℝ)
  have he : #D = 2 ^ 𝔠 := (mk_congr (WithTopology.equiv (Set ℝ) ⊥)).trans
    (by rw [mk_set, mk_real])
  have hd : 𝔠 < #D := (cantor 𝔠).trans_eq he.symm
  have hl : 2 ^ 𝔠 ≤ #(D × ℝ) := by
    exact he.ge.trans (mk_le_of_injective (f := fun d : D ↦ (d, (0 : ℝ)))
      (fun _ _ h ↦ congrArg Prod.fst h))
  have : LocallyInjectivelyPathConnectedSpace ℝ :=
    locallyInjectivelyPathConnectedSpace_of_normedSpace
  have : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩
  have : CountableDimensionalSpace D := zeroDimensional_countableDimensional
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  refine ⟨iff_of_true (localArcs lineArcs) ?_, frechetUrysohn_radial,
    iff_of_true (Alpha.two_three (Alpha.half_two (Alpha.one_half Alpha.firstCountable))) ?_,
    iff_of_false hl.not_gt (by simp),
    iff_of_false (fun _ : WeightAtMostContinuum (D × ℝ) ↦ hd.not_ge index_bound) (by simp),
    inferInstance, iff_of_true CountablePiCharacter.of_first ?_, inferInstance,
    prod_countableDimensional, HomeoGroups.locallyCompact_locallyConnected_t2_compactOpenHomeoGroup⟩
  all_goals simp; omega

end Bottom

/-- The large open extension changes precisely cardinality, weight, closed
retracts and admission of an H-space structure. -/
theorem inputs_bottomLines : Inputs (Generators.changes [5, 14, 15, 17]) :=
  (Bottom.lines 14 (.inl rfl)).openInputs (by decide) (by decide) (by simp)

end TopologyByExample.IndependentProjection
