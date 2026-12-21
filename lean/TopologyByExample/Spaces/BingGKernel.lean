/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BingMetaLindelof
public import TopologyByExample.Theorems.SparseTwin062

/-!
# Neighbourhood kernels in Bing's examples G and H

In both spaces, the principal points together with the isolated points
missed by their assigned neighbourhoods form a closed discrete kernel.
The parity tests of Example H also yield the failure of meta-Lindelöfness
for Example G.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A closed discrete set containing all the nonisolated points suffices for
van Douwen's D-property. -/
theorem vanDouwen_of_closed_discrete_core {X : Type*} [TopologicalSpace X]
    {P : Set X} (hc : IsClosed P) (hd : IsDiscrete P)
    (ho : ∀ {x}, x ∉ P → IsOpen ({x} : Set X)) : VanDouwenDSpace X := by
  intro N hN
  let U := ⋃ p ∈ P, N p
  have hu : IsOpen U := isOpen_biUnion fun p _ ↦ (hN p).2
  have hs : P ⊆ U := fun p hp ↦ mem_iUnion₂.mpr ⟨p, hp, (hN p).1⟩
  have hrest : IsDiscrete Uᶜ := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    exact ⟨{x}, ho (fun h ↦ hx (hs h)), inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩
  refine ⟨P ∪ Uᶜ, hc.union hu.isClosed_compl, hd.union hrest hc hu.isClosed_compl,
    eq_univ_of_forall fun x ↦ ?_⟩
  by_cases h : x ∈ U
  · obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨p, Or.inl hp, hx⟩
  · exact mem_iUnion₂.mpr ⟨x, Or.inr h, (hN x).1⟩

/-- The principal points and the remaining uncovered points give a kernel in Example H. -/
theorem BingExampleH.vanDouwen : VanDouwenDSpace BingExampleH.Space :=
  vanDouwen_of_closed_discrete_core BingExampleH.isClosed_principals
    BingExampleH.isDiscrete_principals BingExampleH.isOpen_singleton_of_not_principal

namespace BingExampleG

/-- The principal points and the remaining uncovered points give a kernel in Example G. -/
theorem vanDouwen : VanDouwenDSpace Space :=
  vanDouwen_of_closed_discrete_core isClosed_principals isDiscrete_principals
    isOpen_singleton_of_not_principal

/-- Among cylinders assigned at every principal point, uncountably many share a point. -/
theorem uncountable_cylinders (F : ℝ → Finset Coord) :
    ∃ x : Space, ¬{p | x ∈ cyl (point p) (F p)}.Countable := by
  obtain ⟨y, hy⟩ := BingExampleH.uncountable_spikes F (fun _ ↦ 0)
  refine ⟨⟨{q | y.value q % 2 = 1}⟩, fun hc ↦ hy ?_⟩
  apply hc.mono
  intro p hp q hq
  have he : y.value q % 2 = (BingExampleH.point p).value q % 2 := by
    rcases hp with h | h
    · exact congrArg (fun z : BingExampleH.Space ↦ z.value q % 2) (mem_singleton_iff.mp h)
    · exact h.2 q hq
  change y.value q % 2 = 1 ↔ p ∈ q
  rw [he]
  by_cases h : p ∈ q <;> simp [BingExampleH.point, h]

/-- No point-countable open refinement exists for the cover of Example G by open sets
meeting at most one principal point. -/
theorem not_metaLindelof : ¬MetaLindelofSpace Space := by
  intro h
  let C := {U : Set Space | IsOpen U ∧ (point ⁻¹' U).Subsingleton}
  have hcov : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range point
    · obtain ⟨p, rfl⟩ := hx
      exact ⟨yes {p}, ⟨(isClopen_yes _).isOpen, subsingleton_singleton⟩, rfl⟩
    · exact ⟨(range point)ᶜ, ⟨isClosed_principals.isOpen_compl,
        fun p hp _ _ ↦ (hp (mem_range_self p)).elim⟩, hx⟩
  obtain ⟨V, hv, hc⟩ := h.refineCover C (fun _ h ↦ h.1) hcov
  choose W hw hp using fun p ↦ Refinements.member (hv 0).cover (point p)
  have hi : Function.Injective W := by
    intro p q he
    obtain ⟨U, hU, hsub⟩ := (hv 0).refines _ (hw p)
    exact hU.2 (hsub (hp p)) (hsub (he.symm ▸ hp q))
  choose F _ hf using fun p ↦ (nhds_point p).mem_iff.mp
    (((hv 0).isOpen _ (hw p)).mem_nhds (hp p))
  obtain ⟨x, hx⟩ := uncountable_cylinders F
  apply hx
  apply ((hc x).preimage hi).mono
  exact fun p h ↦ ⟨hw p, hf p h⟩

end BingExampleG

end TopologyByExample
