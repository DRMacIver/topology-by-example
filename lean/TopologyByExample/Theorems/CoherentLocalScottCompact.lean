/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentLocalScottBaire

/-!
# Local compactness of coherent core-compact Scott dcpos

In a sequence of opens with each way below its predecessor, every open
neighbourhood of the intersection contains a term of the sequence. An
open cover of the intersection therefore has a finite subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoherentScott

variable {X : Type*} [TopologicalSpace X]

/-- Every point of a compact set lies above a minimal point of the set
in the specialization preorder. -/
theorem exists_minimal_below {K : Set X} (hk : IsCompact K) {y : X} (hy : y ∈ K) :
    ∃ m ∈ K, SpecLE m y ∧ ∀ z ∈ K, SpecLE z m → SpecLE m z := by
  let P := {F : Set X | IsClosed F ∧ (K ∩ F).Nonempty}
  have chain (c : Set (Set X)) (hc : c ⊆ P) (hd : IsChain (· ⊇ ·) c) (hne : c.Nonempty) :
      ∃ F ∈ P, ∀ G ∈ c, F ⊆ G := by
    have : Nonempty c := hne.to_subtype
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun _ h ↦ (hc h).1, ?_⟩, fun _ h ↦ sInter_subset_of_mem h⟩
    rw [sInter_eq_iInter, ← not_disjoint_iff_nonempty_inter]
    intro h
    obtain ⟨F, hf⟩ := hk.elim_directed_family_closed (fun F : c ↦ F.val)
      (fun F ↦ (hc F.property).1) h hd.directedOn.directed_val
    exact not_disjoint_iff_nonempty_inter.mpr (hc F.property).2 hf
  obtain ⟨F, hfy, hm⟩ := zorn_superset_nonempty P (fun c hc hd ↦ chain c hc hd.symm) (closure {y})
    ⟨isClosed_closure, y, hy, specLE_refl y⟩
  obtain ⟨m, hmk, hmf⟩ := hm.prop.2
  refine ⟨m, hmk, hfy hmf, fun z hzk hzm ↦ ?_⟩
  have hz : closure {z} ⊆ F :=
    closure_minimal (singleton_subset_iff.mpr
      (closure_minimal (singleton_subset_iff.mpr hmf) hm.prop.1 hzm)) hm.prop.1
  exact hm.2 (show closure {z} ∈ P from
    ⟨isClosed_closure, z, hzk, specLE_refl z⟩) hz hmf

variable [CoreCompactSpace X] [ScottTopologySpace X] [DSpace X]

section

variable (hinf : HasDescendingInfs X)
include hinf

/-- Every open neighbourhood of the intersection of a sequence of opens,
each way below its predecessor, contains some term. -/
theorem HasDescendingInfs.exists_subset_of_iInter_subset (U : ℕ → Set X)
    (hu : ∀ i, IsOpen (U i))
    (hw : ∀ i, WayBelowOpen (U (i + 1)) (U i))
    {O : Set X} (ho : IsOpen O) (hs : (⋂ i, U i) ⊆ O) : ∃ i, U i ⊆ O := by
  by_contra! h
  have hne (i : ℕ) : (Oᶜ ∩ U i).Nonempty := by
    obtain ⟨x, hx, hx'⟩ := Set.not_subset.mp (h i)
    exact ⟨x, hx', hx⟩
  obtain ⟨p, hp, hall⟩ := hinf.nonempty_inter ho.isClosed_compl U hu hne hw
  exact hp (hs (mem_iInter.mpr hall))

/-- The intersection of a sequence of opens, each way below its predecessor,
is compact under the order hypothesis. -/
theorem HasDescendingInfs.isCompact_iInter (U : ℕ → Set X) (hu : ∀ i, IsOpen (U i))
    (hw : ∀ i, WayBelowOpen (U (i + 1)) (U i)) : IsCompact (⋂ i, U i) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} F ho hcov ↦ ?_
  obtain ⟨i, hi⟩ := hinf.exists_subset_of_iInter_subset U hu hw (isOpen_iUnion ho) hcov
  obtain ⟨T, ht, hf, hs⟩ := (hw i).2 (F '' univ) (by
    rintro _ ⟨j, _, rfl⟩
    exact ho j) (by simpa using hi)
  obtain ⟨J, _, hj, rfl⟩ := hf.exists_subset_finite_image_eq ht
  refine ⟨hj.toFinset, fun x hx ↦ ?_⟩
  obtain ⟨_, ⟨j, hj', rfl⟩, h⟩ := mem_sUnion.mp (hs (mem_iInter.mp hx (i + 1)))
  exact mem_iUnion₂.mpr ⟨j, hj.mem_toFinset.mpr hj', h⟩

omit [ScottTopologySpace X] [DSpace X] hinf in
/-- Interpolate countably often above a fixed set way below an open set. -/
theorem exists_interpolating_seq {U V : Set X} (hu : IsOpen U) (hw : WayBelowOpen V U) :
    ∃ S : ℕ → Set X, S 0 = U ∧ (∀ i, IsOpen (S i)) ∧ (∀ i, V ⊆ S i) ∧
      ∀ i, WayBelowOpen (S (i + 1)) (S i) := by
  let T := {W : Set X // IsOpen W ∧ WayBelowOpen V W}
  have step (W : T) : ∃ W' : T, WayBelowOpen W'.val W.val := by
    obtain ⟨B, hb, hvb, hbw⟩ := CoreCompactSpace.interpolate W.property.1 W.property.2
    exact ⟨⟨B, hb, hvb⟩, hbw⟩
  choose nextW hnext using step
  let S : ℕ → T := Nat.rec ⟨U, hu, hw⟩ fun _ ↦ nextW
  exact ⟨fun i ↦ (S i).val, rfl, fun i ↦ (S i).property.1, fun i ↦ (S i).property.2.1,
    fun i ↦ hnext (S i)⟩

/-- A core-compact Scott dcpo with infima of bounded decreasing sequences
is locally compact. -/
theorem HasDescendingInfs.locallyCompactSpace : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hun, hu, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U hu x hx
    obtain ⟨S, hs, ho, hsub, hstep⟩ := exists_interpolating_seq hu hw
    refine ⟨⋂ i, S i, mem_nhds_iff.mpr ⟨V, subset_iInter hsub, hv, hxv⟩,
      (iInter_subset S 0).trans ?_, hinf.isCompact_iInter S ho hstep⟩
    exact hs.symm ▸ hun

end

/-- Every coherent core-compact Scott dcpo is locally compact. -/
theorem locallyCompactSpace [CoherentSpace X] : LocallyCompactSpace X :=
  hasDescendingInfs.locallyCompactSpace

end TopologyByExample.CoherentScott
