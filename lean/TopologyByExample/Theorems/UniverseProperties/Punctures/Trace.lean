/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Annuli
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Data.Set.Countable

/-!
# Countable traces in a Σ-product of lines

At a point of a subspace of a Σ-product, take any countable family of
sets. A countable set of coordinates suffices to test which of those
sets meet a small neighborhood. Close the coordinates under supports of
solutions to all finite demands. In a basic neighborhood, demands outside
the resulting set are automatic for these solutions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

variable {X Γ J : Type} [TopologicalSpace X] {e : X → Γ → ℝ}

/-- Closure of countably many coordinates under picking representatives. -/
private theorem close_coordinates (A : Set Γ) (ha : A.Countable) (w : Set Γ → Set Γ)
    (hw : ∀ F, F.Finite → (w F).Countable) :
    ∃ S : Set Γ, S.Countable ∧ A ⊆ S ∧ ∀ F, F.Finite → F ⊆ S → w F ⊆ S := by
  let f (B : Set Γ) := B ∪ ⋃ F ∈ {F | F.Finite ∧ F ⊆ B}, w F
  let B (n : ℕ) := f^[n] A
  have he (n : ℕ) : B (n + 1) = f (B n) := Function.iterate_succ_apply' f n A
  have hm : Monotone B := monotone_nat_of_le_succ fun n ↦ by
    rw [he]
    exact subset_union_left
  have hc (n : ℕ) : (B n).Countable := by
    induction n with
    | zero => exact ha
    | succ n ih =>
      rw [he]
      exact ih.union ((countable_ofPred_finite_subset ih).biUnion fun F hF ↦ hw F hF.1)
  refine ⟨⋃ n, B n, countable_iUnion hc, subset_iUnion B 0, fun F hf hs ↦ ?_⟩
  obtain ⟨I, hI, hFI⟩ := finite_subset_iUnion hf hs
  obtain ⟨n, hn⟩ := hI.bddAbove
  have he' : F ⊆ B n := hFI.trans (iUnion₂_subset fun i hi ↦ hm (hn hi))
  refine Subset.trans ?_ (subset_iUnion B (n + 1))
  rw [he]
  exact fun x h ↦ Or.inr (mem_iUnion₂.mpr ⟨F, ⟨hf, he'⟩, h⟩)

private def coords (e : X → Γ → ℝ) (F : Set Γ) (x : X) (i : F) : ℝ := e x i.val

private theorem continuous_coords (he : Continuous e) (F : Set Γ) :
    Continuous (coords e F) :=
  continuous_pi fun i ↦ (continuous_apply i.val).comp he

omit [TopologicalSpace X] in
private theorem witnesses (hs : ∀ x, {i | e x i ≠ 0}.Countable) (t : X)
    [Countable J] (V : J → Set X) (F : Set Γ) (hf : F.Finite) :
    ∃ S : Set Γ, S.Countable ∧ ∀ U ∈ 𝓝 (coords e F t),
      ∃ W ∈ 𝓝 (coords e F t), ∀ i, (V i ∩ coords e F ⁻¹' W).Nonempty →
        ∃ x ∈ V i, coords e F x ∈ U ∧ ∀ γ ∉ S, e x γ = 0 := by
  have : Finite F := hf
  obtain ⟨B, hb⟩ := (𝓝 (coords e F t)).exists_antitone_basis
  have hp (i : J) (n : ℕ) : ∃ x : X, (V i ∩ coords e F ⁻¹' B n).Nonempty →
      x ∈ V i ∧ coords e F x ∈ B n := by
    by_cases h : (V i ∩ coords e F ⁻¹' B n).Nonempty
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨t, fun he ↦ (h he).elim⟩
  choose p hp using hp
  refine ⟨⋃ i, ⋃ n, {γ | e (p i n) γ ≠ 0},
    countable_iUnion fun i ↦ countable_iUnion fun n ↦ hs _, fun U hU ↦ ?_⟩
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp hU
  refine ⟨B n, hb.mem n, fun i hi ↦ ⟨p i n, (hp i n hi).1,
    hn (hp i n hi).2, fun γ hγ ↦ ?_⟩⟩
  exact not_ne_iff.mp fun h ↦ hγ (mem_iUnion₂.mpr ⟨i, n, h⟩)

/-- A closed trace, with a single real function distinguishing the center, suffices to
witness all approaches through countably many sets. -/
theorem exists_trace (he : IsEmbedding e) (hs : ∀ x, {i | e x i ≠ 0}.Countable)
    (t : X) [Countable J] (V : J → Set X) :
    ∃ (P : Set X) (f : C(X, ℝ)), IsClosed P ∧ f t = 0 ∧
      (∀ x ∈ P, x ≠ t → 0 < f x) ∧ ∀ U ∈ 𝓝 t, ∃ W ∈ 𝓝 t,
        ∀ i, (V i ∩ W).Nonempty → (V i ∩ U ∩ P).Nonempty := by
  classical
  choose! w hw hv using witnesses hs t V
  obtain ⟨S, hc, hst, hx⟩ := close_coordinates _ (hs t) w hw
  let P := ⋂ γ ∉ S, {x | e x γ = 0}
  have hp : IsClosed P := isClosed_iInter fun γ ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply γ).comp he.continuous) continuous_const
  have : Countable S := hc
  let := TopologicalSpace.metrizableSpaceMetric (S → ℝ)
  let f : C(X, ℝ) := ⟨fun x ↦ dist (coords e S x) (coords e S t),
    (continuous_coords he.continuous S).dist continuous_const⟩
  refine ⟨P, f, hp, dist_self _, fun x hp' hxt ↦ dist_pos.mpr ?_, fun U hU ↦ ?_⟩
  · intro h
    refine hxt (he.injective (funext fun γ ↦ ?_))
    by_cases hγ : γ ∈ S
    · exact congrFun h ⟨γ, hγ⟩
    exact (mem_iInter₂.mp hp' γ hγ).trans (not_ne_iff.mp (mt (@hst γ) hγ)).symm
  rw [he.isInducing.nhds_eq_comap, mem_comap] at hU
  obtain ⟨O, ho, hou⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at ho
  obtain ⟨A, ha, G, hg, hgo⟩ := ho
  let F := A ∩ S
  have hf : F.Finite := ha.inter_of_left _
  have hwf : w F ⊆ S := hx _ hf inter_subset_right
  let H : Set (F → ℝ) := ⋂ γ : F, (fun y : F → ℝ ↦ y γ) ⁻¹' G γ
  have : Finite F := hf
  have hm : H ∈ 𝓝 (coords e F t) :=
    iInter_mem.mpr fun γ ↦ (continuous_apply γ).continuousAt (hg γ.val)
  obtain ⟨W, hm', hw'⟩ := hv F hf H hm
  refine ⟨coords e F ⁻¹' W, (continuous_coords he.continuous F).continuousAt hm', fun i hi ↦ ?_⟩
  obtain ⟨x, hxi, hxh, hxx⟩ := hw' i hi
  have hxp : x ∈ P := mem_iInter₂.mpr fun γ hγ ↦ hxx γ (mt (@hwf γ) hγ)
  refine ⟨x, ⟨hxi, hou (hgo fun γ hγ ↦ ?_)⟩, hxp⟩
  by_cases hs' : γ ∈ S
  · exact mem_iInter.mp hxh ⟨γ, hγ, hs'⟩
  have h0 : e t γ = 0 := not_ne_iff.mp (mt (@hst γ) hs')
  have hz : e x γ = 0 := mem_iInter₂.mp hxp γ hs'
  change e x γ ∈ G γ
  rw [hz, ← h0]
  exact mem_of_mem_nhds (hg γ)

end TopologyByExample.CoherentNormality.Punctures
