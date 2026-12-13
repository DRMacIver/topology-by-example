/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0223.Limit

/-!
# Metacompactness from countably many point-finite families

Shrink an increasing sequence of open sets using the least layer containing each
center. A point meeting unboundedly many shrunk layers would force the centers to
have a continuous limit, contradicting the open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open TopologyByExample.CpOrdinal TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0223

variable {K X : Type} [CompleteLinearOrder K] [SuccOrder K]
  [TopologicalSpace K] [OrderTopology K] [TopologicalSpace X]

private theorem shrink (e : K ≃ₜ X) (U : ℕ → Set (CpSpace X)) (ho : ∀ n, IsOpen (U n))
    (hc : ∀ f, ∃ n, f ∈ U n) :
    ∃ W : ℕ → Set (CpSpace X), (∀ n, IsOpen (W n)) ∧ (∀ n, W n ⊆ U n) ∧
      (∀ f, ∃ n, f ∈ W n) ∧ ∀ f, {n | f ∈ W n}.Finite := by
  classical
  let r (g : CpSpace X) := Nat.find (hc g)
  let ε (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  choose V hv hmem ht using fun g : CpSpace X =>
    exists_test e g (show 0 < ε (r g) by unfold ε; positivity)
  let W (n : ℕ) := U n ∩ ⋃ g : {g | r g = n}, V g.val
  refine ⟨W, fun n => (ho n).inter (isOpen_iUnion fun g => hv g.val),
    fun _ => inter_subset_left, fun g => ⟨r g, Nat.find_spec (hc g),
      mem_iUnion.mpr ⟨⟨g, rfl⟩, hmem g⟩⟩, fun f => ?_⟩
  by_contra hi
  have hbad (k : ℕ) : ∃ g, k < r g ∧ f ∈ V g := by
    obtain ⟨n, hn, hk⟩ := Set.Infinite.exists_gt hi k
    obtain ⟨g, hg⟩ := mem_iUnion.mp hn.2
    exact ⟨g.val, by rw [g.property]; exact hk, hg⟩
  choose g hg hw using hbad
  have hr : Tendsto (fun k => r (g k)) atTop atTop :=
    tendsto_atTop_mono (fun k => (hg k).le) tendsto_id
  have he : Tendsto (fun k => ε (r (g k))) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hr
  have he' (k : ℕ) : ε (r (g k)) ≤ 1 := by
    unfold ε
    exact div_le_one_of_le₀ (by simp) (by positivity)
  obtain ⟨h, hh⟩ := centers_limit e f g _ he he' (fun n => ht (g n) f (hw n))
  obtain ⟨n, hn⟩ := hc h
  have h1 := hh.eventually ((ho n).mem_nhds hn)
  have h2 := (eventually_ge_atTop n).filter_mono (Ultrafilter.of_le _)
  obtain ⟨k, hk, hnk⟩ := (h1.and h2).exists
  exact (hg k).not_ge ((Nat.find_min' (hc (g k)) hk).trans hnk)

/-- If the domain is homeomorphic to a complete linear order with a successor operation
and the order topology, σ-point-finite open refinements of covers of the pointwise
function space imply metacompactness of that space. -/
theorem metacompact_of_sigma (e : K ≃ₜ X) (hs : IsSigmaMetacompact (CpSpace X)) :
    MetacompactSpace (CpSpace X) := by
  classical
  constructor
  intro A ho hcov
  obtain ⟨V, hv, hV⟩ := hs A ho hcov
  let U (n : ℕ) := ⋃ j ≤ n, ⋃₀ V j
  have hu (n : ℕ) : IsOpen (U n) :=
    isOpen_iUnion fun j => isOpen_iUnion fun _ =>
      isOpen_sUnion fun v h => ((hv j).1 v h).1
  have hc (x : CpSpace X) : ∃ n, x ∈ U n := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (eq_univ_iff_forall.mp hV x)
    exact ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, hn⟩⟩
  obtain ⟨W, hw, hsub, hW, hfin⟩ := shrink e U hu hc
  let R := {v : Set (CpSpace X) | ∃ n j, j ≤ n ∧ ∃ w ∈ V j, v = W n ∩ w}
  refine ⟨R, ?_, eq_univ_iff_forall.mpr ?_, ?_, ?_⟩
  · rintro _ ⟨n, j, _, w, h, rfl⟩
    exact (hw n).inter ((hv j).1 w h).1
  · intro x
    obtain ⟨n, hn⟩ := hW x
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hsub n hn)
    obtain ⟨w, hw, hx⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨W n ∩ w, ⟨n, j, hj, w, hw, rfl⟩, hn, hx⟩
  · intro x
    have hf : {v ∈ R | x ∈ v}.Finite := by
      refine ((hfin x).biUnion fun n _ => (finite_Iic n).biUnion fun j _ =>
        ((hv j).2 x).image (fun w => W n ∩ w)).subset ?_
      rintro v ⟨⟨n, j, hj, w, h, rfl⟩, hx, hw⟩
      exact mem_iUnion₂.mpr ⟨n, hx, mem_iUnion₂.mpr ⟨j, hj, w, ⟨h, hw⟩, rfl⟩⟩
    exact (hf.preimage (f := (Subtype.val : R → _)) Subtype.val_injective.injOn).subset
      fun v h => ⟨v.property, h⟩
  · rintro _ ⟨n, j, _, w, h, rfl⟩
    obtain ⟨u, hu, hsub⟩ := ((hv j).1 w h).2
    exact ⟨u, hu, inter_subset_right.trans hsub⟩

/-- The pointwise space of real-valued continuous functions on the first uncountable
ordinal with its endpoint is metacompact. -/
theorem metacompact_cp : MetacompactSpace (CpSpace (OnePoint OmegaOne)) :=
  metacompact_of_sigma OmegaOnePlusOne.homeomorphWithTop.symm isSigmaMetacompact_cpSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0223
