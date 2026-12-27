/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SparseTwin017
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Instances.ZMod
import TopologyByExample.Theorems.Consolidated.TbeOp0381

/-!
# A countably supported binary factor

The product with this factor preserves countable tightness. Choose countably
many witnesses in the first factor for each finite set of prescribed bits,
then close a countable set of coordinates under the supports of these witnesses.
The argument uses the countable closure lemma of Lucas Wiman.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

/-- The two-element group, written multiplicatively. -/
abbrev Bit := Multiplicative (ZMod 2)

/-- The countably supported subgroup of the binary cube. -/
abbrev S (I : Type) := sigmaProduct I Bit

variable {G I : Type} [TopologicalSpace G]

/-- Finite agreement suffices for membership in a cube neighbourhood. -/
theorem full_test {z : I → Bit} {V : Set (I → Bit)} (h : V ∈ 𝓝 z) :
    ∃ F : Finset I, ∀ y : I → Bit, (∀ i ∈ F, y i = z i) → y ∈ V := by
  rw [nhds_pi] at h
  obtain ⟨F, t, ht, hs⟩ := Filter.mem_pi'.mp h
  refine ⟨F, fun y hy ↦ hs fun i hi ↦ ?_⟩
  rw [hy i hi]
  exact mem_of_mem_nhds (ht i)

/-- Finite agreement suffices for membership in a subgroup neighbourhood. -/
theorem small_test {z : S I} {V : Set (S I)} (h : V ∈ 𝓝 z) :
    ∃ F : Finset I, ∀ y : S I, (∀ i ∈ F, y.val i = z.val i) → y ∈ V := by
  obtain ⟨W, hw, hs⟩ := (mem_nhds_subtype _ _ _).mp h
  obtain ⟨F, ht⟩ := full_test hw
  exact ⟨F, fun y hy ↦ hs (ht _ hy)⟩

/-- Each finite condition on the bits defines an open set. -/
theorem open_test (z : S I) (F : Finset I) :
    IsOpen {y : S I | ∀ i ∈ F, y.val i = z.val i} := by
  simp only [ofPred_forall]
  apply isOpen_biInter_finset
  intro i _
  have hc : Continuous (fun y : S I ↦ y.val) := continuous_subtypeVal
  have h : Continuous (fun y : S I ↦ y.val i) := (continuous_apply i).comp hc
  exact (isOpen_discrete ({z.val i} : Set Bit)).preimage h

private theorem choose_first [CountablyTightSpace G] (A : Set (G × S I))
    (x : G) (z : S I) (h : (x, z) ∈ closure A) (F : Finset I) :
    ∃ B ⊆ A, B.Countable ∧
      (∀ b ∈ B, ∀ i ∈ F, b.2.val i = z.val i) ∧ x ∈ closure (Prod.fst '' B) := by
  let C := {b ∈ A | ∀ i ∈ F, b.2.val i = z.val i}
  have hc : x ∈ closure (Prod.fst '' C) := by
    apply mem_closure_iff.mpr
    intro U hu hx
    obtain ⟨b, ⟨hb, hz⟩, ha⟩ := mem_closure_iff.mp h _ (hu.prod (open_test z F))
      ⟨hx, fun _ _ ↦ rfl⟩
    exact ⟨b.1, hb, b, ⟨ha, hz⟩, rfl⟩
  obtain ⟨D, hd, hdc, hd'⟩ := CountablyTightSpace.out _ _ hc
  have : Nonempty (G × S I) := ⟨(x, z)⟩
  choose! j hj he using fun d (h : d ∈ D) ↦ hd h
  refine ⟨j '' D, ?_, hdc.image _, ?_, closure_mono ?_ hd'⟩
  · rintro _ ⟨d, hd, rfl⟩
    exact (hj d hd).1
  · rintro _ ⟨d, hd, rfl⟩
    exact (hj d hd).2
  · intro d hd
    exact ⟨j d, mem_image_of_mem j hd, he d hd⟩

/-- Taking the product with the countably supported cube preserves countable tightness. -/
theorem tight [CountablyTightSpace G] : CountablyTightSpace (G × S I) := by
  classical
  refine ⟨fun A ⟨x, z⟩ h ↦ ?_⟩
  choose B hb hc he hx using choose_first A x z h
  let ops (_ : ℕ) (F : Finset I) := ⋃ b ∈ B F, mulSupport b.2.val
  have hops (n : ℕ) (F : Finset I) : (ops n F).Countable :=
    (hc F).biUnion fun b _ ↦ b.2.property
  obtain ⟨M, hm, hm', hcl⟩ := ScreenableDowker.exists_countable_closed ops hops
    (show (mulSupport z.val).Countable from z.property)
  let C := {F : Finset I | (F : Set I) ⊆ M}
  have hC : C.Countable := by
    apply MapsTo.countable_of_injOn (f := fun t : Finset I ↦ (t : Set I))
      (t := {s | s.Finite ∧ s ⊆ M}) _ Finset.coe_injective.injOn
    · exact countable_ofPred_finite_subset hm'
    · exact fun t ht ↦ ⟨t.finite_toSet, ht⟩
  refine ⟨⋃ F ∈ C, B F, iUnion₂_subset fun F _ ↦ hb F, hC.biUnion fun F _ ↦ hc F,
    mem_closure_iff_nhds.mpr ?_⟩
  intro W hw
  obtain ⟨U, hu, V, hv, hs⟩ := mem_nhds_prod_iff.mp hw
  obtain ⟨E, ht⟩ := small_test hv
  let F := E.filter (· ∈ M)
  have hf : F ∈ C := fun _ h ↦ (Finset.mem_filter.mp h).2
  obtain ⟨_, hu', b, hB, rfl⟩ := mem_closure_iff_nhds.mp (hx F) U hu
  refine ⟨b, hs ⟨hu', ht b.2 ?_⟩, mem_iUnion₂.mpr ⟨F, hf, hB⟩⟩
  intro i hi
  by_cases h : i ∈ M
  · exact he F b hB i (Finset.mem_filter.mpr ⟨hi, h⟩)
  have h₁ : b.2.val i = 1 :=
    Classical.byContradiction fun hn ↦ h (hcl 0 F hf (mem_iUnion₂.mpr ⟨b, hB, hn⟩))
  have h₂ : z.val i = 1 := Classical.byContradiction fun hn ↦ h (hm hn)
  exact h₁.trans h₂.symm

end TopologyByExample.OpenProblems.Resolved.Amplifier
