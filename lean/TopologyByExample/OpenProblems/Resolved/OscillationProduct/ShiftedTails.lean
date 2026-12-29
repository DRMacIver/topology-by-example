/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedMoore

/-!
# Circle-valued points with a shifted tail

Up to a cutoff a point reads Moore's oscillation at a fixed column. Beyond it we
retain only the oscillation along the trace from that column down to the cutoff,
and add a fixed circle element. Each countable initial projection is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillationProduct

open TopologicalSpace

open Order Solutions.MooreLSpace

/-- The circle group with period one. -/
abbrev Circle := UnitAddCircle

/-- The coherent finite-to-one sequence. -/
abbrev e := OmegaOne.coherentSeq

/-- The independent circle elements used in the two spaces. -/
abbrev z := PairedMoore.z

theorem independent : LinearIndependent ℤ z := exists_linearIndependent_omegaOne.choose_spec

/-- The column with its jump at γ. -/
def row (d : Circle) (γ β ξ : Ω) : Circle :=
  if ξ < γ then osc e lowerTrace ξ β • z ξ
  else d + (oscList (e ξ) (e β) ((lowerTrace γ β).sort (· ≤ ·)) + 1) • z ξ

/-- The side determined by the tail shift. -/
abbrev Side (d : Circle) :=
  {x : Ω → Circle // ∃ γ β : Ω, ⊥ < γ ∧ γ ≤ β ∧ x = row d γ β}

variable {d : Circle}

/-- Lowering the cutoff to a common positive ordinal gives another point. -/
def pt (d : Circle) (γ β : Ω) (hγ : ⊥ < γ) (h : γ ≤ β) : Side d :=
  ⟨row d γ β, γ, β, hγ, h, rfl⟩

/-- Points that admit a representation with cutoff at least η. -/
def High (η : Ω) (x : Side d) : Prop :=
  ∃ γ β : Ω, η ≤ γ ∧ γ ≤ β ∧ x.val = row d γ β

private theorem countable_rows (d : Circle) (γ : Ω) (hγ : ⊥ < γ) :
    (range (row d γ)).Countable := by
  let P := range (PairedMoore.initial (osc e lowerTrace) γ) ×ˢ
    {s : Finset Ω | ∀ x ∈ s, x < γ} ×ˢ range (restr e γ)
  have hc : P.Countable :=
    (PairedMoore.countable_oscillations coherentFTO_coherentSeq lowerTraceAxioms γ).prod
      ((countable_finset_lt γ).prod (countable_range_restr coherentFTO_coherentSeq γ))
  let build (p : (Ω → ℕ) × Finset Ω × (Ω → ℕ)) (ξ : Ω) :=
    if ξ < γ then p.1 ξ • z ξ
    else d + (oscList (e ξ) p.2.2 (p.2.1.sort (· ≤ ·)) + 1) • z ξ
  apply (hc.image build).mono
  rintro _ ⟨β, rfl⟩
  refine ⟨(PairedMoore.initial (osc e lowerTrace) γ β, lowerTrace γ β, restr e γ β),
    ⟨mem_range_self β, lowerTraceAxioms.lt γ β hγ, mem_range_self β⟩, funext fun ξ ↦ ?_⟩
  by_cases h : ξ < γ
  · simp only [row, PairedMoore.initial, build, h, h.le, ↓reduceIte]
  have ho : oscList (e ξ) (restr e γ β) ((lowerTrace γ β).sort (· ≤ ·)) =
      oscList (e ξ) (e β) ((lowerTrace γ β).sort (· ≤ ·)) := by
    refine oscList_congr (fun _ _ ↦ rfl) fun y hy ↦ ?_
    exact ite_eq_left (lowerTraceAxioms.lt γ β hγ y ((Finset.mem_sort _).mp hy))
  simp only [row, build, h, ↓reduceIte, ho]

theorem countable_low (d : Circle) (η : Ω) : {x : Side d | ¬High η x}.Countable := by
  let L := ⋃ γ ∈ Ioc (⊥ : Ω) η, range (row d γ)
  have hc : L.Countable := ((OmegaOne.countable_Iic η).mono Ioc_subset_Iic_self).biUnion
    fun γ hγ ↦ countable_rows d γ hγ.1
  apply (hc.preimage Subtype.val_injective).mono
  intro x hx
  obtain ⟨γ, β, hγ, hβ, he⟩ := x.property
  have h : γ < η := lt_of_not_ge fun h ↦ hx ⟨γ, β, h, hβ, he⟩
  exact mem_iUnion₂.mpr ⟨γ, ⟨hγ, h.le⟩, β, he.symm⟩

/-- The restriction up to and including a given ordinal. -/
def proj (η : Ω) (x : Side d) (ξ : Iic η) := x.val ξ.val

theorem countable_proj (d : Circle) (η : Ω) :
    (range (proj (d := d) η)).Countable := by
  obtain ⟨γ, hγ⟩ := exists_gt η
  have hc := PairedMoore.countable_oscillations coherentFTO_coherentSeq lowerTraceAxioms η
  let build (f : Ω → ℕ) (ξ : Iic η) := f ξ.val • z ξ.val
  refine (((countable_low d γ).image (proj η)).union (hc.image build)).mono ?_
  rintro _ ⟨x, rfl⟩
  by_cases h : High γ x
  · obtain ⟨τ, β, hτ, _, he⟩ := h
    refine .inr ⟨_, mem_range_self β, funext fun ξ ↦ ?_⟩
    have hξ : ξ.val ≤ η := ξ.property
    have ht : ξ.val < τ := (hξ.trans_lt hγ).trans_le hτ
    simp only [proj, build, PairedMoore.initial, he, row, hξ, ht, ↓reduceIte]
  exact .inl ⟨x, h, rfl⟩

end TopologyByExample.OpenProblems.Resolved.OscillationProduct
