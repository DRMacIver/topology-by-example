/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaDensity
public import TopologyByExample.Spaces.HomogeneousSigmaSparse
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.PiBases

/-!
# Escaping countably many coordinate tests in a Σ-product

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type} [TopologicalSpace X] [Uncountable A] [Nontrivial X] {b : A → X}

/-- A countable family of nonempty open sets leaves some coordinate free. -/
theorem not_pi_character [T1Space X] : ¬ CountablePiCharacter (sigmaSet b) := by
  intro h
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out (base b)
  have := hc.to_subtype
  choose x hx using fun V : B ↦ (ho V V.property).2
  choose F hf using fun V : B ↦ finite_control (x V)
    ((ho V V.property).1.mem_nhds (hx V))
  obtain ⟨i, hi⟩ := outside_countable (countable_iUnion fun V ↦ (F V).countable_toSet)
  obtain ⟨z, hz⟩ := exists_ne (project i (base b))
  have hu : IsOpen (project (b := b) i ⁻¹' {z}ᶜ) :=
    isClosed_singleton.isOpen_compl.preimage (continuous_project i)
  obtain ⟨V, hv, hs⟩ := hr _ hu hz.symm
  let W : B := ⟨V, hv⟩
  have hh : line (x W) i z ∈ V :=
    hf W _ fun j hj ↦ line_away _ _ _ fun hji ↦
      hi (mem_iUnion.mpr ⟨W, show i ∈ F W from hji ▸ hj⟩)
  exact hs hh (project_line _ _ _)

/-- In the ambient power, no countable intersection of neighbourhoods
of the base tuple is contained in the Σ-product. -/
theorem not_gdelta_ambient : ¬ IsGδ (sigmaSet b) := by
  classical
  intro h
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  have hb : b ∈ ⋂ n, U n := he ▸ (base b).property
  choose F V hf hs using fun n ↦ isOpen_pi_iff.mp (hu n) b (mem_iInter.mp hb n)
  let D := ⋃ n, (F n : Set A)
  have hd : D.Countable := countable_iUnion fun n ↦ (F n).countable_toSet
  choose z hz using fun i ↦ exists_ne (b i)
  let y : A → X := fun i ↦ if i ∈ D then b i else z i
  have hy : y ∈ sigmaSet b := by
    rw [he]
    refine mem_iInter.mpr fun n ↦ hs n fun i hi ↦ ?_
    change y i ∈ V n i
    rw [show y i = b i from ite_eq_left (mem_iUnion.mpr ⟨n, hi⟩)]
    exact (hf n i hi).2
  obtain ⟨i, hi⟩ := outside_countable (hd.union (show (support b y).Countable from hy))
  have he : y i = z i := ite_eq_right (fun h ↦ hi (.inl h))
  exact hi (Or.inr (fun h ↦ hz i (he.symm.trans h)))

/-- The proper dense embedding in the power rules out Čech completeness. -/
theorem not_cech [T2Space X] : ¬ CechCompleteSpace (sigmaSet b) := by
  intro h
  have he : IsDenseEmbedding (Subtype.val : sigmaSet b → A → X) :=
    ⟨⟨⟨rfl⟩, by rw [DenseRange, Subtype.range_val]; exact dense _⟩, Subtype.val_injective⟩
  have hg := CechCompleteSpace.isGδ_range he
  rw [Subtype.range_val] at hg
  exact not_gdelta_ambient hg

end TopologyByExample.HomogeneousSigma
