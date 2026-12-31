/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecObstruction.Sparse
public import TopologyByExample.Theorems.RigidTraces.Hereditary
public import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Countable Kolmogorov quotients from countable π-weight

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecObstruction

open SetTheory KolmogorovQuotient

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [CountablePiWeight X] {e : Y → X}

omit [CountablePiWeight X] in
/-- A nonempty open set can witness somewhere density of two
singletons only if their points are indistinguishable. -/
theorem same {U : Set X} (ho : IsOpen U) (hn : U.Nonempty)
    {x y : X} (hx : U ⊆ closure {x}) (hy : U ⊆ closure {y}) : Inseparable x y := by
  obtain ⟨a, ha⟩ := hn
  obtain ⟨_, h, rfl⟩ := mem_closure_iff.mp (hx ha) U ho ha
  obtain ⟨_, h', rfl⟩ := mem_closure_iff.mp (hy ha) U ho ha
  exact inseparable_iff_mem_closure.mpr ⟨hy h, hx h'⟩

/-- In a T₀ subspace only countably many points have somewhere dense
ambient singletons. -/
theorem few_large [T0Space Y] (he : IsEmbedding e) :
    {y | ¬ IsNowhereDense ({e y} : Set X)}.Countable := by
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := CountablePiWeight.out (X := X)
  have small (U : Set X) (hu : U ∈ B) : {y | U ⊆ closure ({e y} : Set X)}.Countable := by
    apply Set.Subsingleton.countable
    intro a ha b hbb
    exact (he.isInducing.inseparable_iff.mp
      (same (hb U hu).1 (hb U hu).2 ha hbb)).eq
  apply (hc.biUnion small).mono
  intro y hy
  obtain ⟨U, hu, hs⟩ := hr _ isOpen_interior
    (Set.ne_empty_iff_nonempty.mp (show ¬ IsNowhereDense ({e y} : Set X) from hy))
  exact mem_iUnion₂.mpr ⟨U, hu, hs.trans interior_subset⟩

theorem countable [T0Space Y] (h : ¬ ExistsLuzinSet) (he : IsEmbedding e)
    (hs : ∀ D : Set X, IsNowhereDense D → (e ⁻¹' D).Countable) : Countable Y := by
  have hf : {x ∈ range e | IsNowhereDense ({x} : Set X)}.Countable := by
    refine few_points h fun D hd hn ↦ ?_
    exact ((hs D hn).image e).mono fun _ hx ↦ by
      obtain ⟨y, rfl⟩ := hd hx
      exact ⟨y, hx, rfl⟩
  apply countable_univ_iff.mp
  apply ((hf.preimage he.injective).union (few_large he)).mono
  exact fun y _ ↦ (em (IsNowhereDense ({e y} : Set X))).imp
    (fun hy ↦ ⟨mem_range_self _, hy⟩) id

/-- No separation hypothesis is needed to count the distinguishable points. -/
theorem quotient (h : ¬ ExistsLuzinSet) (he : IsEmbedding e)
    (hs : ∀ D : Set X, IsNowhereDense D → (e ⁻¹' D).Countable) :
    Countable (SeparationQuotient Y) :=
  countable h (he.comp isEmbedding_mkSection) fun D hd ↦
    (hs D hd).preimage mkSection_injective

/-- This works for any subspace of countable extent inside a nodec space. -/
theorem quotient_subspace (h : ¬ ExistsLuzinSet) (hn : NodecSpace X)
    (he : IsEmbedding e) (hc : ∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    Countable (SeparationQuotient Y) :=
  quotient h he (RigidTraces.small_preimage hn he hc)

end TopologyByExample.NodecObstruction
