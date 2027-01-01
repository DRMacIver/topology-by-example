/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiGenerated
public import TopologyByExample.Theorems.QuasiClassical
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Countable character and directed subsets from convergent play

Every closed irreducible set in a convergently strongly Choquet space has
a dense directed set of points of countable character. This yields sobriety
for d-spaces with no restriction on the character of the other points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

namespace ConvergentlyStronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- At a point with countably many specialisations we can force the
limit of a play to be indistinguishable from the point. -/
theorem countableCharacter (h : ConvergentlyStronglyChoquetSpace X) (x : X)
    (hc : (closure ({x} : Set X)).Countable) : (𝓝 x).IsCountablyGenerated := by
  classical
  obtain ⟨s, hs⟩ := hc.exists_eq_range ⟨x, subset_closure rfl⟩
  let U (i) := if s i ⤳ x then (univ : Set X) else (closure {s i})ᶜ
  have hu (i) : U i ∈ 𝓝 x := by
    unfold U
    split
    · exact univ_mem
    · exact isClosed_closure.isOpen_compl.mem_nhds (mt specializes_iff_mem_closure.mpr ‹_›)
  obtain ⟨y, hy, hm, B, hb⟩ := h.approximate x U hu
  obtain ⟨i, hi⟩ := show y ∈ range s from hs ▸ specializes_iff_mem_closure.mp hy
  have hj : s i ⤳ x := by
    by_contra hn
    have he := hm i
    rw [show U i = (closure {s i})ᶜ from ite_eq_right hn, hi] at he
    exact he (subset_closure rfl)
  rw [hi] at hj
  rw [show 𝓝 x = 𝓝 y from le_antisymm hy hj]
  exact hb.toHasBasis.isCountablyGenerated

/-- On countable spaces convergent play forces first countability. -/
theorem firstCountable_of_countable [Countable X] (h : ConvergentlyStronglyChoquetSpace X) :
    FirstCountableTopology X :=
  ⟨fun x ↦ h.countableCharacter x (to_countable _)⟩

/-- The points of countable character in a closed irreducible set are
directed and dense there. -/
theorem directed_dense (h : ConvergentlyStronglyChoquetSpace X) {F : Set X}
    (hi : IsIrreducible F) (hc : IsClosed F) :
    let D := {x ∈ F | (𝓝 x).IsCountablyGenerated}
    DirectedOn SpecLE D ∧ closure D = F := by
  let D := {x ∈ F | (𝓝 x).IsCountablyGenerated}
  have reach (x : X) (hx : x ∈ F) (U : ℕ → Set X) (hu : ∀ n, U n ∈ 𝓝 x) :
      ∃ y ∈ D, ∀ n, y ∈ U n := by
    obtain ⟨y, hy, hm, B, hb⟩ := h.approximate x U hu
    exact ⟨y, ⟨hy.mem_closed hc hx, hb.toHasBasis.isCountablyGenerated⟩, hm⟩
  refine ⟨?_, subset_antisymm (closure_minimal (fun _ hx ↦ hx.1) hc) ?_⟩
  · rintro x ⟨hx, hxc⟩ y ⟨hy, hyc⟩
    have : IrreducibleSpace F := Subtype.irreducibleSpace hi
    have : BaireSpace F := h.completelyBaire F hc
    obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
    obtain ⟨V, hv⟩ := (𝓝 y).exists_antitone_basis
    let W (n : ℕ) := interior (U n) ∩ interior (V n)
    have ho (n) : IsOpen (W n) := isOpen_interior.inter isOpen_interior
    have hd (n) : Dense (Subtype.val ⁻¹' W n : Set F) := by
      obtain ⟨z, hz, hw⟩ := hi.isPreirreducible _ _ isOpen_interior isOpen_interior
        ⟨x, hx, mem_interior_iff_mem_nhds.mpr (hu.mem n)⟩
        ⟨y, hy, mem_interior_iff_mem_nhds.mpr (hv.mem n)⟩
      exact ((ho n).preimage continuous_subtypeVal).dense ⟨⟨z, hz⟩, hw⟩
    obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen
      (fun n ↦ (ho n).preimage continuous_subtypeVal) hd).nonempty
    obtain ⟨z, hz, hw⟩ := reach p p.property W fun n ↦ (ho n).mem_nhds (mem_iInter.mp hp n)
    refine ⟨z, hz, specLE_iff_forall_isOpen.mpr ?_, specLE_iff_forall_isOpen.mpr ?_⟩
    · intro O hO hxo
      obtain ⟨n, -, hs⟩ := hu.toHasBasis.mem_iff.mp (hO.mem_nhds hxo)
      exact hs (interior_subset (hw n).1)
    · intro O hO hyo
      obtain ⟨n, -, hs⟩ := hv.toHasBasis.mem_iff.mp (hO.mem_nhds hyo)
      exact hs (interior_subset (hw n).2)
  · intro x hx
    refine mem_closure_iff_nhds.mpr fun O ho ↦ ?_
    obtain ⟨y, hy, hm⟩ := reach x hx (fun _ ↦ O) fun _ ↦ ho
    exact ⟨y, hm 0, hy⟩

/-- Every convergently strongly Choquet d-space is sober. -/
theorem sober [DSpace X] (h : ConvergentlyStronglyChoquetSpace X) : SoberSpace X := by
  refine { toT0Space := DSpace.t0, sober := ?_ }
  intro F hi hc
  obtain ⟨hd, he⟩ := h.directed_dense hi hc
  obtain ⟨z, hz, hm⟩ := DSpace.exists_lub_and_mem_closure _
    (closure_nonempty_iff.mp (he.symm ▸ hi.nonempty)) hd
  refine ⟨z, subset_antisymm (closure_minimal (singleton_subset_iff.mpr (he ▸ hm)) hc) ?_⟩
  exact he.symm.subset.trans (closure_minimal (fun x hx ↦ hz.1 x hx) isClosed_closure)

end ConvergentlyStronglyChoquetSpace

end TopologyByExample
