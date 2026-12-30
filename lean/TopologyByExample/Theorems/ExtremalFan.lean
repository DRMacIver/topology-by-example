/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalFanSlices
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DenseSets
import all TopologyByExample.Theorems.CoverGames

/-!
# Extremal disconnectedness and fan tightness force the second derivative to be empty

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ExtremalFan

noncomputable section

variable {X : Type*} [TopologicalSpace X] {x : X} {V : ℕ → Set X}

/-- Thin a set adhering to a point so that it meets each piece finitely. -/
theorem thin (ht : FanTightness .fin X) (ho : ∀ n, IsClopen (V n))
    (hc : ⋃ n, V n = {x}ᶜ) {A : Set X} (hx : x ∈ closure A) :
    ∃ F ⊆ A, x ∈ closure F ∧ ∀ n, (F ∩ V n).Finite := by
  let R (n : ℕ) := A \ ⋃ i < n, V i
  have hr (n) : x ∈ closure (R n) := by
    have hn : x ∈ (⋃ i < n, V i)ᶜ := by
      intro h
      obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp h
      have h' := mem_iUnion.mpr ⟨i, hi⟩
      rw [hc] at h'
      exact h' rfl
    have he := ((finite_Iio n).isClosed_biUnion fun i _ ↦ (ho i).isClosed).isOpen_compl
    refine mem_closure_iff.mpr fun U hu hux ↦ ?_
    obtain ⟨y, ⟨hy, hy'⟩, hya⟩ := mem_closure_iff.mp hx _ (hu.inter he) ⟨hux, hn⟩
    exact ⟨y, hy, hya, hy'⟩
  obtain ⟨B, hb, hfin, hcl⟩ := ht.out x R hr
  refine ⟨_, iUnion_subset fun n ↦ (hb n).trans sdiff_subset, hcl, fun n ↦ ?_⟩
  refine ((finite_Iic n).biUnion (fun i _ ↦ (show (B i).Finite from hfin i))).subset ?_
  rintro y ⟨hy, hv⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  exact mem_iUnion₂.mpr ⟨i, le_of_not_gt fun hn ↦ (hb i hi).2
    (mem_iUnion₂.mpr ⟨n, hn, hv⟩), hi⟩

variable [ExtremallyDisconnected X]

/-- Every subset consisting solely of nonisolated points is closed. -/
theorem closed (ht : FanTightness .fin X) (hp : CountableClosedPseudocharacter X)
    {A : Set X} (ha : ∀ a ∈ A, ¬ IsOpen ({a} : Set X)) : IsClosed A := by
  have := hp.t2
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  obtain ⟨V, ho, hd, hc⟩ := pieces hp x
  obtain ⟨F, hs, hf, hF⟩ := thin ht ho hc hx
  have he : x ∈ closure (F ∪ {x})ᶜ := by
    refine mem_closure_iff.mpr fun U hu hux ↦ ?_
    obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp hf U hu hux
    have hyx : y ≠ x := fun h ↦ hn (h ▸ hs hyf)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, V i by rw [hc]; exact hyx)
    by_contra hb
    apply ha y (hs hyf)
    refine isOpen_singleton_of_finite_mem_nhds y
      ((hu.inter (ho i).isOpen).mem_nhds ⟨hy, hi⟩) ((hF i).subset ?_)
    rintro z ⟨hz, hzv⟩
    have hzx : z ∈ ({x} : Set X)ᶜ := hc ▸ mem_iUnion.mpr ⟨i, hzv⟩
    exact ⟨by_contra fun h ↦ hb ⟨z, hz, fun e ↦ e.elim h hzx⟩, hzv⟩
  obtain ⟨G, hg, hg', hG⟩ := thin ht ho hc he
  exact disjoint_left.mp (separate ho hd hc (fun h ↦ hn (hs h))
    (fun h ↦ hg h (.inr rfl)) hF hG (disjoint_left.mpr fun _ h h' ↦ hg h' (.inl h))) hf hg'

theorem scattered (ht : FanTightness .fin X) (hp : CountableClosedPseudocharacter X) :
    ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun A ha ↦ ?_
  by_cases h : ∃ x ∈ A, IsOpen ({x} : Set X)
  · obtain ⟨x, hx, ho⟩ := h
    exact ⟨x, hx, _, ho.mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := ha
  have hc : IsClosed (A \ {x}) :=
    closed ht hp fun a ha ho ↦ h ⟨a, ha.1, ho⟩
  refine ⟨x, hx, _, hc.isOpen_compl.mem_nhds (fun h ↦ h.2 rfl), fun y hy ↦ ?_⟩
  exact by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩

/-- The complement of a dense set contains only nonisolated points. -/
theorem submaximal (ht : FanTightness .fin X) (hp : CountableClosedPseudocharacter X) :
    SubmaximalSpace X := by
  intro A ha
  apply isClosed_compl_iff.mp
  refine closed ht hp fun x hx ho ↦ ?_
  obtain ⟨y, he, hy⟩ := mem_closure_iff.mp (ha x) _ ho rfl
  exact hx ((show y = x from he) ▸ hy)

end

end TopologyByExample.ExtremalFan
