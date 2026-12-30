/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Space
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Neighbourhoods of the tips and clopen copies of the compact factor

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

namespace Diagram

open Space

variable (d : Diagram I K)

/-- A tip together with its regions from stage n on. -/
def wing (i : I) (n : ℕ) : Set d.Space :=
  {tip i} ∪ ⋃ m ≥ n, d.fibre (d.key i m) '' d.region i

theorem tip_wing (i j : I) (n : ℕ) :
    (tip j : d.Space) ∈ d.wing i n ↔ j = i := by
  simp [wing, fibre]

theorem layer_wing (i : I) (n : ℕ) (s : List Bool) (x : K) :
    d.fibre s x ∈ d.wing i n ↔ n ≤ s.length ∧ s = d.key i s.length ∧ x ∈ d.region i := by
  constructor
  · rintro (h | h)
    · cases h
    obtain ⟨m, hm, y, hy, he⟩ := mem_iUnion₂.mp h
    obtain ⟨rfl, rfl⟩ := layer.inj he
    rw [d.length]
    exact ⟨hm, rfl, hy⟩
  rintro ⟨h, hs, hx⟩
  exact Or.inr (mem_iUnion₂.mpr ⟨s.length, h, x, hx, congrArg (fun k ↦ d.fibre k x) hs.symm⟩)

theorem open_wing (i : I) (n : ℕ) : IsOpen (d.wing i n) := by
  rw [d.open_iff]
  constructor
  · intro s
    by_cases h : n ≤ s.length ∧ s = d.key i s.length
    · have he : d.fibre s ⁻¹' d.wing i n = d.region i := by
        ext x
        rw [mem_preimage, layer_wing]
        exact ⟨fun e ↦ e.2.2, fun e ↦ ⟨h.1, h.2, e⟩⟩
      rw [he]
      exact (d.clopen i).2
    have he : d.fibre s ⁻¹' d.wing i n = ∅ :=
      eq_empty_of_forall_notMem fun x hx ↦
        h ((d.layer_wing i n s x).mp hx |>.imp_right And.left)
    rw [he]
    exact isOpen_empty
  intro j hj
  obtain rfl := (d.tip_wing i j n).mp hj
  exact (eventually_ge_atTop n).mono fun m hm x hx ↦
    Or.inr (mem_iUnion₂.mpr ⟨m, hm, mem_image_of_mem _ hx⟩)

theorem wing_mem (i : I) (n : ℕ) : d.wing i n ∈ 𝓝 (tip i) :=
  (d.open_wing i n).mem_nhds ((d.tip_wing i i n).mpr rfl)

theorem wing_basis {i : I} {U : Set d.Space} (h : U ∈ 𝓝 (tip i)) :
    ∃ n, d.wing i n ⊆ U := by
  obtain ⟨W, hw, ho, hi⟩ := mem_nhds_iff.mp h
  obtain ⟨n, hn⟩ := eventually_atTop.1 ((d.open_iff.mp ho).2 i hi)
  refine ⟨n, fun x hx ↦ hw ?_⟩
  rcases hx with rfl | hx
  · exact hi
  obtain ⟨m, hm, y, hy, rfl⟩ := mem_iUnion₂.mp hx
  exact hn m hm y hy

theorem closed_image (s : List Bool) {F : Set K} (h : IsClosed F) :
    IsClosed (d.fibre s '' F) := by
  apply isOpen_compl_iff.mp
  refine d.open_iff.mpr ⟨fun r ↦ ?_, fun i _ ↦ ?_⟩
  · rw [preimage_compl]
    by_cases hr : r = s
    · subst r
      rw [preimage_image_eq _ (d.fibre_injective s)]
      exact h.isOpen_compl
    have he : d.fibre r ⁻¹' (d.fibre s '' F) = ∅ :=
      eq_empty_of_forall_notMem fun _ ⟨_, _, e⟩ ↦ hr (layer.inj e).1.symm
    rw [he, compl_empty]
    exact isOpen_univ
  refine (eventually_gt_atTop s.length).mono fun n hn x _ ⟨y, _, he⟩ ↦ hn.ne ?_
  exact (congrArg List.length (layer.inj he).1).trans (d.length i n)

theorem closed_tips (U : Set I) : IsClosed ((tip : I → d.Space) '' U) := by
  apply isOpen_compl_iff.mp
  refine d.open_iff.mpr ⟨fun r ↦ ?_, fun i _ ↦ Eventually.of_forall fun _ _ _ ↦ ?_⟩
  · have he : d.fibre r ⁻¹' ((tip : I → d.Space) '' U)ᶜ = univ :=
      eq_univ_of_forall fun _ ⟨_, _, e⟩ ↦ by cases e
    rw [he]
    exact isOpen_univ
  rintro ⟨_, _, h⟩
  cases h

instance [T1Space K] : T1Space d.Space where
  t1 x := by
    cases x with
    | tip i => simpa only [image_singleton] using d.closed_tips {i}
    | layer s x =>
      simpa only [image_singleton, fibre] using d.closed_image s (isClosed_singleton (x := x))

end Diagram

end

end TopologyByExample.PrefixLayers
