/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLocalScottCompact
public import TopologyByExample.Theorems.CoherentLocalScottFamilies
import Mathlib.Data.Nat.Pairing

/-!
# Sobriety of coherent core-compact Scott dcpos

Fix a closed irreducible set and a maximal family of saturated sets that
can be avoided simultaneously in every relatively open set, finitely many
at a time. Call a saturated set outside this family essential. We use points
whose upper cone contains a countable intersection of essential sets.

This adapts the strategy of He and Zhang (arXiv:2610.17759, Theorem 3.2,
Claims 3 and 4) to spaces without meet continuity. Finite lower covers
provide sufficiently many such points, and the grid argument constructs
common upper bounds among them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoherentScott

variable {X : Type*} [TopologicalSpace X] {A : Set X} {I : Set (Set X)}

private def controlled (A : Set X) (I : Set (Set X)) : Set X :=
  {x ∈ A | ∃ C : ℕ → Set X, (∀ n, IsSaturated (C n) ∧ C n ∉ I) ∧
    ∀ z, (∀ n, z ∈ C n) → SpecLE x z}

private theorem controlled_lower (ha : IsClosed A) {x y : X} (hx : x ∈ controlled A I)
    (hy : SpecLE y x) : y ∈ controlled A I := by
  obtain ⟨hxa, C, hc, hz⟩ := hx
  exact ⟨closure_minimal (singleton_subset_iff.mpr hxa) ha hy, C, hc,
    fun z h ↦ hy.trans (hz z h)⟩

private theorem controlled_lub (ha : IsClosed A) {d : ℕ → X}
    (hd : ∀ i, d i ∈ controlled A I) {p : X} (hp : IsSpecLUB (range d) p)
    (hc : p ∈ closure (range d)) : p ∈ controlled A I := by
  choose C hC hle using fun i ↦ (hd i).2
  have hs : range d ⊆ A := range_subset_iff.mpr fun i ↦ (hd i).1
  refine ⟨closure_minimal hs ha hc, fun n ↦ C n.unpair.1 n.unpair.2,
    fun n ↦ hC _ _, fun z hz ↦ hp.2 z ?_⟩
  rintro _ ⟨i, rfl⟩
  exact hle i z fun j ↦ by simpa only [Nat.unpair_pair] using hz (Nat.pair i j)

variable [CoreCompactSpace X] [ScottTopologySpace X] [DSpace X]

section

variable (hinf : HasDescendingInfs X)
include hinf

private theorem controlled_dense (ha : IsClosed A) (hi : Avoidable A I)
    (B : ℕ → Set X) (hb : ∀ i, B i ∈ I) {O : Set X} (ho : IsOpen O)
    (hne : (A ∩ O).Nonempty) :
    ∃ m ∈ controlled A I ∩ O, ∀ i, m ∉ B i := by
  obtain ⟨x, hxa, hx⟩ := hne
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen O ho x hx
  obtain ⟨U, hu₀, hu, hsub, hstep⟩ := exists_interpolating_seq ho hw
  choose E he hgood using fun i ↦ hi.remove_bad ha (hu i) (hstep i)
  obtain ⟨y, ⟨hya, hyv⟩, hy⟩ := hi.avoid_seq ha (fun i ↦ B i ∪ E i)
    (fun i ↦ hi.union_mem (hb i) (he i)) hv ⟨x, hxa, hxv⟩
  -- A minimal point of the compact intersection below y still avoids all
  -- the exceptional sets. Every lower cone cut out from it is essential.
  obtain ⟨m, hm, hmy, hmin⟩ := exists_minimal_below (hinf.isCompact_iInter U hu hstep)
    (mem_iInter.mpr fun i ↦ hsub i hyv)
  have hma : m ∈ A := closure_minimal (singleton_subset_iff.mpr hya) ha hmy
  have hmu (i : ℕ) : m ∈ U i := mem_iInter.mp hm i
  have havoid (i : ℕ) : m ∉ B i ∪ E i := fun h ↦ hy i
    (isSaturated_iff_forall_specLE.mp (hi.saturated (hi.union_mem (hb i) (he i))) _ h _ hmy)
  refine ⟨m, ⟨⟨hma, fun i ↦ saturation (U i ∩ closure {m}), ?_, ?_⟩, hu₀ ▸ hmu 0⟩,
    fun i h ↦ havoid i (Or.inl h)⟩
  · exact fun i ↦ ⟨isSaturated_saturation _, hgood i m ⟨hma, hmu _⟩
      (fun h ↦ havoid i (Or.inr h))⟩
  · intro z hz
    have hmeet (i : ℕ) : ((closure {m} ∩ closure {z}) ∩ U i).Nonempty := by
      obtain ⟨w, ⟨hwu, hwm⟩, hwz⟩ := mem_saturation_iff.mp (hz i)
      exact ⟨w, ⟨hwm, hwz⟩, hwu⟩
    obtain ⟨w, ⟨hwm, hwz⟩, hw'⟩ := hinf.nonempty_inter (isClosed_closure.inter isClosed_closure)
      U hu hmeet hstep
    exact (hmin w (mem_iInter.mpr hw') hwm).trans hwz

private theorem controlled_inter (ha : IsClosed A) (hi : IsIrreducible A)
    (hm : Maximal (Avoidable A) I) (C : ℕ → Set X)
    (hc : ∀ i, IsSaturated (C i) ∧ C i ∉ I) :
    ∃ p ∈ controlled A I, ∀ i, p ∈ C i := by
  choose B hb U ho hne hcov using fun i ↦ cover_of_notMem hm (hc i).1 (hc i).2
  obtain ⟨S, _, hs, hn, hw, hsub⟩ := exists_refinement U ho
    (fun i V hv hv' ↦ hi.isPreirreducible V _ hv (ho i) hv' (hne i)) _ (ho 0) (hne 0)
  let L := {x ∈ controlled A I | ∀ i, x ∉ B i}
  have lower : ∀ x ∈ L, ∀ y, SpecLE y x → y ∈ L := by
    intro x hx y hy
    exact ⟨controlled_lower ha hx.1 hy, fun i h ↦ hx.2 i
      (isSaturated_iff_forall_specLE.mp (hm.prop.saturated (hb i)) y h x hy)⟩
  have hmeet (i : ℕ) : (L ∩ S i).Nonempty := by
    obtain ⟨m, ⟨hm', hms⟩, hmB⟩ := controlled_dense hinf ha hm.prop B hb (hs i) (hn i)
    exact ⟨m, ⟨hm', hmB⟩, hms⟩
  obtain ⟨d, hd, _, p, hp, hcl⟩ := hinf.exists_chain lower S hs hmeet hw
  refine ⟨p, controlled_lub ha (fun i ↦ (hd i).1.1) hp hcl, fun i ↦ ?_⟩
  have hx := hd (i + 1)
  have hdc : d (i + 1) ∈ C i := (hcov i ⟨hx.1.1.1, hsub i hx.2⟩).resolve_left (hx.1.2 i)
  exact isSaturated_iff_forall_specLE.mp (hc i).1 _ hdc _ (hp.1 _ (mem_range_self _))

/-- Every closed irreducible subset has a directed dense subset. -/
theorem HasDescendingInfs.exists_directed_dense (ha : IsClosed A) (hi : IsIrreducible A) :
    ∃ D ⊆ A, D.Nonempty ∧ DirectedOn SpecLE D ∧ A ⊆ closure D := by
  obtain ⟨I, hm⟩ := exists_maximal_avoidable A
  have meet (U : Set X) (ho : IsOpen U) (hne : (A ∩ U).Nonempty) :
      (controlled A I ∩ U).Nonempty := by
    obtain ⟨m, hm', _⟩ := controlled_dense hinf ha hm.prop (fun _ ↦ ∅)
      (fun _ ↦ hm.prop.empty_mem) ho hne
    exact ⟨m, hm'⟩
  refine ⟨controlled A I, fun _ h ↦ h.1, ?_, ?_, ?_⟩
  · exact (meet univ isOpen_univ (by simpa using hi.nonempty)).mono inter_subset_left
  · rintro x ⟨_, C, hc, hx⟩ y ⟨_, D, hd, hy⟩
    let F (n : ℕ) := if n.unpair.1 = 0 then C n.unpair.2 else D n.unpair.2
    have hf (n : ℕ) : IsSaturated (F n) ∧ F n ∉ I := by
      unfold F
      split
      · exact hc _
      · exact hd _
    obtain ⟨p, hp, hpF⟩ := controlled_inter hinf ha hi hm F hf
    exact ⟨p, hp, hx p fun i ↦ by simpa [F] using hpF (Nat.pair 0 i),
      hy p fun i ↦ by simpa [F] using hpF (Nat.pair 1 i)⟩
  · intro x hx
    rw [mem_closure_iff]
    intro U ho hxu
    exact inter_comm _ _ ▸ meet U ho ⟨x, hx, hxu⟩

/-- A core-compact Scott dcpo with infima of bounded decreasing sequences is sober. -/
theorem HasDescendingInfs.soberSpace : SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi ha := by
    obtain ⟨D, hda, hn, hd, hcl⟩ := hinf.exists_directed_dense ha hi
    obtain ⟨p, hp, hc⟩ := DSpace.exists_lub_and_mem_closure D hn hd
    exact ⟨p, subset_antisymm
      (closure_minimal (singleton_subset_iff.mpr (closure_minimal hda ha hc)) ha)
      (hcl.trans (closure_minimal (fun x hx ↦ hp.1 x hx) isClosed_closure))⟩

end

/-- Every coherent core-compact Scott dcpo is sober. -/
theorem soberSpace [CoherentSpace X] : SoberSpace X :=
  hasDescendingInfs.soberSpace

end TopologyByExample.CoherentScott
