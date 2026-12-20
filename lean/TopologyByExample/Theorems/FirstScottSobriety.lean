/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FirstScottFusion

/-!
# Sobriety for coherent first-countable Scott dcpos

This treats the coherent case of Zhengmao He's Problem 4.6 in arXiv:2612.04077.
Inside a closed irreducible set we refine a sequence of relatively open sets
by compact sets, use the countable ranks of He and Zhang and pass to greatest
limits in a suitably chosen array of finite chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FirstScott

open SecondScott

variable {X : Type*} [TopologicalSpace X] {A : Set X}

/-- Compact sets nested inside relative interiors admit a common point. -/
theorem nonempty_inter [ScottTopologySpace X] [DSpace X] [FirstCountableTopology X]
    [CoherentSpace X] (ha : IsClosed A)
    (K : ℕ → Set X) (hk : ∀ i, IsCompact (K i)) (hne : ∀ i, (K i).Nonempty)
    (hka : ∀ i, K i ⊆ A)
    (ht : ∀ i, ∃ U, IsOpen U ∧ U ∩ A ⊆ K i ∧ K (i + 1) ⊆ U) :
    (⋂ i, K i).Nonempty := by
  have hm : Antitone K := antitone_nat_of_succ_le fun i ↦ by
    obtain ⟨U, -, hs, he⟩ := ht i
    exact (subset_inter he (hka _)).trans hs
  have h0 (a : OmegaOne) : (K 0 ∩ survivors K a).Nonempty := by
    apply survivors_nonempty K K hk hne A ha hka _ a
    intro i
    obtain ⟨U, ho, hs, he⟩ := ht i
    exact ⟨U, ho, fun x hx ↦ ⟨x, hs hx, specLE_refl _⟩,
      i+1, he, (eventually_ge_atTop _).mono fun _ h ↦ hm h⟩
  obtain ⟨z, hz, hstep⟩ := increasing K hm hk h0
  have hle (i j : ℕ) (hij : i ≤ j) : SpecLE (z i) (z j) := by
    induction hij with
    | refl => exact specLE_refl _
    | step _ ih => exact ih.trans (hstep _)
  have hd : DirectedOn SpecLE (range z) :=
    directedOn_range.mpr fun i j ↦
      ⟨max i j, hle i _ (le_max_left _ _), hle j _ (le_max_right _ _)⟩
  obtain ⟨p, hp, hc⟩ := DSpace.exists_lub_and_mem_closure _ (range_nonempty z) hd
  have hsub : range z ⊆ A := by
    rintro _ ⟨i, rfl⟩
    exact closure_minimal (hka i) ha (hz i).2
  refine ⟨p, mem_iInter.mpr fun i ↦ ?_⟩
  obtain ⟨U, ho, hs, he⟩ := ht i
  exact hs ⟨specLE_iff_forall_isOpen.mp (hp.1 _ (mem_range_self (i + 1))) U ho
    ((hz (i + 1)).1 U ⟨ho, he⟩), closure_minimal hsub ha hc⟩

/-- A closed irreducible set in a coherent first-countable locally compact
Scott dcpo meets the intersection of any countable sequence of opens it meets. -/
theorem meets_opens [ScottTopologySpace X] [DSpace X] [FirstCountableTopology X]
    [CoherentSpace X] [LocallyCompactSpace X] (ha : IsClosed A) (hi : IsIrreducible A)
    (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i)) (hne : ∀ i, (A ∩ U i).Nonempty) :
    ∃ p ∈ A, ∀ i, p ∈ U i := by
  let S := {K : Set X // IsCompact K ∧ (A ∩ interior K).Nonempty}
  have inside (V : Set X) (hv : IsOpen V) (hv' : (A ∩ V).Nonempty) :
      ∃ K : S, K.val ⊆ V := by
    obtain ⟨x, hx, hxv⟩ := hv'
    obtain ⟨K, hn, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x _ (hv.mem_nhds hxv)
    exact ⟨⟨K, hk, x, hx, mem_interior_iff_mem_nhds.mpr hn⟩, hs⟩
  obtain ⟨k, hk⟩ := inside _ (hu 0) (hne 0)
  choose nextSet hnext using fun (i : ℕ) (K : S) ↦
    inside _ (isOpen_interior.inter (hu (i + 1)))
      (hi.isPreirreducible _ _ isOpen_interior (hu _) K.property.2 (hne _))
  let B : ℕ → S := Nat.rec k nextSet
  let K (i : ℕ) := (B i).val ∩ A
  have kn (i : ℕ) : (K i).Nonempty := by
    obtain ⟨x, hx, h⟩ := (B i).property.2
    exact ⟨x, interior_subset h, hx⟩
  have kt (i : ℕ) : ∃ V, IsOpen V ∧ V ∩ A ⊆ K i ∧ K (i + 1) ⊆ V :=
    ⟨interior (B i).val, isOpen_interior, fun _ h ↦ ⟨interior_subset h.1, h.2⟩,
      fun _ h ↦ (hnext i (B i) h.1).1⟩
  obtain ⟨p, hp⟩ := nonempty_inter ha K (fun i ↦ (B i).property.1.inter_right ha)
    kn (fun _ ↦ inter_subset_right) kt
  have h (i : ℕ) : p ∈ (B i).val ∩ A := mem_iInter.mp hp i
  refine ⟨p, (h 0).2, ?_⟩
  rintro (_ | i)
  · exact hk (h 0).1
  · exact (hnext i (B i) (h (i + 1)).1).2

/-- Every coherent first-countable locally compact Scott dcpo is sober. -/
theorem soberSpace [ScottTopologySpace X] [DSpace X] [FirstCountableTopology X]
    [CoherentSpace X] [LocallyCompactSpace X] : SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi ha := by
    have hd : DirectedOn SpecLE A := by
      intro x hx y hy
      obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
      obtain ⟨V, hv⟩ := (𝓝 y).exists_antitone_basis
      have hop (n : ℕ) : IsOpen (interior (U n) ∩ interior (V n)) :=
        isOpen_interior.inter isOpen_interior
      obtain ⟨p, hp, h⟩ := meets_opens ha hi _ hop fun n ↦
        hi.isPreirreducible _ _ isOpen_interior isOpen_interior
          ⟨x, hx, mem_interior_iff_mem_nhds.mpr (hu.mem n)⟩
          ⟨y, hy, mem_interior_iff_mem_nhds.mpr (hv.mem n)⟩
      refine ⟨p, hp, specLE_iff_forall_isOpen.mpr ?_, specLE_iff_forall_isOpen.mpr ?_⟩
      · intro W ho hw
        obtain ⟨n, -, hs⟩ := hu.toHasBasis.mem_iff.mp (ho.mem_nhds hw)
        exact hs (interior_subset (h n).1)
      · intro W ho hw
        obtain ⟨n, -, hs⟩ := hv.toHasBasis.mem_iff.mp (ho.mem_nhds hw)
        exact hs (interior_subset (h n).2)
    obtain ⟨z, hz, hm⟩ := DSpace.exists_lub_and_mem_closure A hi.nonempty hd
    exact ⟨z, subset_antisymm
      (closure_minimal (singleton_subset_iff.mpr (ha.closure_subset hm)) ha)
      (fun x hx ↦ hz.1 x hx)⟩

/-- The same conclusion under core compactness, since in a coherent
first-countable d-space it already implies local compactness. -/
theorem soberSpace_of_coreCompact [ScottTopologySpace X] [DSpace X] [FirstCountableTopology X]
    [CoherentSpace X] [CoreCompactSpace X] : SoberSpace X := by
  have : LocallyCompactSpace X := CoherentFirstLocal.locallyCompactSpace_of_dSpace
  exact soberSpace

end TopologyByExample.FirstScott
