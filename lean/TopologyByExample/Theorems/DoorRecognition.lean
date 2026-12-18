/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Order.SuccPred.Limit
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.LeafBundle026

/-!
# Recognition of door spaces

With at least two nonisolated points the topology consists of an ultrafilter
and the subsets of the isolated points. One may take any ultrafilter refining
the punctured neighbourhood filter at a nonisolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.DoorSpace

variable {X : Type*} [TopologicalSpace X]

/-- The subsets of any fixed set together with an ultrafilter give the door property. -/
theorem of_ultrafilter {F : Ultrafilter X} {I : Set X}
    (h : ∀ A : Set X, IsOpen A ↔ A ∈ F ∨ A ⊆ I) : DoorSpace X := by
  constructor
  intro A
  rcases F.mem_or_compl_mem A with ha | ha
  · exact Or.inl ((h A).mpr (.inl ha))
  · exact Or.inr (isOpen_compl_iff.mp ((h _).mpr (.inl ha)))

variable [DoorSpace X]

omit [DoorSpace X] in
private theorem two_nonisolated (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X) :
    ∃ p q : X, ¬IsOpen ({p} : Set X) ∧ ¬IsOpen ({q} : Set X) ∧ q ≠ p := by
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at hd
  obtain ⟨p, hp⟩ := hd
  by_contra! hn
  exact ha ⟨p, hp, fun q hq ↦ by_contra fun ho ↦ hq (hn p q hp ho)⟩

private theorem insert_isOpen {A : Set X} {q : X} (p : X) (ho : IsOpen A)
    (hqa : q ∈ A) (hq : ¬IsOpen ({q} : Set X)) : IsOpen (insert p A) := by
  by_cases h : p ∈ A
  · rwa [insert_eq_of_mem h]
  have hn : ¬IsClosed (insert p (A \ {q})) := by
    intro hc
    have he' : A ∩ (insert p (A \ {q}))ᶜ = {q} := by grind
    exact hq (he' ▸ ho.inter hc.isOpen_compl)
  have hu : insert p (A \ {q}) ∪ A = insert p A := by grind
  exact hu ▸ ((out _).resolve_right hn).union ho

/-- McCartan's ultrafilter description when there are at least two nonisolated points. -/
theorem ultrafilterPresentation (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X) :
    ∃ F : Ultrafilter X, ∀ A : Set X, IsOpen A ↔
      A ∈ F ∨ ∀ x ∈ A, IsOpen ({x} : Set X) := by
  obtain ⟨p, q, hp, hq, hqp⟩ := two_nonisolated hd ha
  have : NeBot (𝓝[≠] p) := ⟨fun e ↦ hp ((isOpen_singleton_iff_punctured_nhds _).mpr e)⟩
  let F := Ultrafilter.of (𝓝[≠] p)
  have mem {A : Set X} (ho : IsOpen (insert p A)) : A ∈ F := by
    apply Ultrafilter.of_le (𝓝[≠] p)
    exact mem_of_superset (inter_mem_nhdsWithin _ (ho.mem_nhds (mem_insert p A)))
      fun x hx ↦ hx.2.resolve_left hx.1
  have large {A : Set X} (hn : ¬IsClosed A) : A ∈ F := by
    by_cases h : q ∈ A
    · exact mem (insert_isOpen p ((out A).resolve_right hn) h hq)
    · exact mem ((out _).resolve_right fun hc ↦ (closure_minimal (subset_insert p A) hc
        (nonisolated_mem_closure hq hn)).elim hqp h)
  refine ⟨F, fun A ↦ ⟨fun ho ↦ or_iff_not_imp_left.mpr fun hn x hx ↦ ?_, ?_⟩⟩
  · exact by_contra fun h ↦ hn (mem (insert_isOpen p ho hx h))
  · rintro (hf | hi)
    · exact by_contra fun h ↦ Ultrafilter.compl_mem_iff_notMem.mp
        (large (mt isClosed_compl_iff.mp h)) hf
    · exact isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset
        ((hi x hx).mem_nhds (mem_singleton x)) (singleton_subset_iff.mpr hx)

/-- Closures of open sets are open if there are at least two nonisolated points. -/
theorem extremallyDisconnected (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X) :
    ExtremallyDisconnected X := by
  obtain ⟨F, hF⟩ := ultrafilterPresentation hd ha
  constructor
  intro U ho
  rcases F.mem_or_compl_mem U with hu | hu
  · exact (hF _).mpr (.inl (mem_of_superset hu subset_closure))
  · rwa [(isOpen_compl_iff.mp ((hF _).mpr (.inl hu))).closure_eq]

/-- Failure of T₁ makes the ultrafilter principal at an isolated point. -/
theorem principalPresentation (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X)
    (ht : ¬T1Space X) :
    ∃ p : X, ∀ A : Set X, IsOpen A ↔ p ∈ A ∨ ∀ x ∈ A, IsOpen ({x} : Set X) := by
  obtain ⟨F, hF⟩ := ultrafilterPresentation hd ha
  obtain ⟨p, hp⟩ := not_forall.mp (show ¬∀ p : X, IsClosed ({p} : Set X) from fun h ↦ ht ⟨h⟩)
  have h : {p} ∈ F := (F.mem_or_compl_mem _).resolve_right fun hc ↦
    hp (isOpen_compl_iff.mp ((hF _).mpr (.inl hc)))
  refine ⟨p, fun A ↦ (hF _).trans (or_congr_left ⟨fun hu ↦ ?_,
    fun hx ↦ mem_of_superset h (singleton_subset_iff.mpr hx)⟩)⟩
  obtain ⟨x, hx, hx'⟩ := Ultrafilter.nonempty_of_mem (inter_mem h hu : {p} ∩ A ∈ F)
  exact (mem_singleton_iff.mp hx) ▸ hx'

/-- Two-point neighbourhoods suffice in the principal case. -/
theorem locallyFinite (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X)
    (ht : ¬T1Space X) : LocallyFiniteSpace X := by
  obtain ⟨p, hp⟩ := principalPresentation hd ha ht
  exact ⟨fun x ↦ ⟨{p, x}, ((hp _).mpr (.inl (mem_insert _ _))).mem_nhds
    (by simp), (finite_singleton x).insert p⟩⟩

/-- The second derived set is empty in the principal case. -/
theorem finiteRank (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X)
    (ht : ¬T1Space X) : FiniteCantorBendixsonRankSpace X := by
  obtain ⟨p, hp⟩ := principalPresentation hd ha ht
  have hn : p ∉ cbDerivedSet (univ : Set X) := by
    intro h
    obtain ⟨y, hy, -, hne⟩ := mem_closure_iff.mp h.2 {p}
      ((hp _).mpr (.inl rfl)) rfl
    exact hne hy
  refine ⟨2, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hd', hne⟩ := mem_closure_iff.mp hx.2 {p, x}
    ((hp _).mpr (.inl (mem_insert _ _))) (by simp)
  exact hn ((hy.resolve_right hne) ▸ hd')

omit [DoorSpace X] in
private theorem irreducible_of_large {F : Ultrafilter X}
    (hF : ∀ A : Set X, IsOpen A ↔ A ∈ F ∨ ∀ x ∈ A, IsOpen ({x} : Set X))
    {S : Set X} (hs : S ∈ F) (hn : ∀ x ∈ S, ¬IsOpen ({x} : Set X)) : IsIrreducible S := by
  refine ⟨Ultrafilter.nonempty_of_mem hs, ?_⟩
  rintro U V hu hv ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  have hU := ((hF _).mp hu).resolve_right fun h ↦ hn x hx (h x hx')
  have hV := ((hF _).mp hv).resolve_right fun h ↦ hn y hy (h y hy')
  exact Ultrafilter.nonempty_of_mem (inter_mem hs (inter_mem hU hV) : S ∩ (U ∩ V) ∈ F)

omit [DoorSpace X] in
/-- If the isolated points are large, every connected subspace is a singleton or empty. -/
private theorem large_nonisolated [T1Space X] {F : Ultrafilter X}
    (hF : ∀ A : Set X, IsOpen A ↔ A ∈ F ∨ ∀ x ∈ A, IsOpen ({x} : Set X))
    (hn : ¬TotallyDisconnectedSpace X) : {x : X | ¬IsOpen ({x} : Set X)} ∈ F := by
  by_contra h
  apply hn
  constructor
  intro S _ hc
  by_cases hi : ∃ x ∈ S, IsOpen ({x} : Set X)
  · obtain ⟨x, hx, ho⟩ := hi
    exact subsingleton_singleton.anti
      (hc.subset_isClopen ⟨isClosed_singleton, ho⟩ ⟨x, hx, rfl⟩)
  have hm : Sᶜ ∈ F := Ultrafilter.compl_mem_iff_notMem.mpr fun hs ↦
    h (mem_of_superset hs (fun x hx ho ↦ hi ⟨x, hx, ho⟩))
  refine hc.isDiscrete_iff_subsingleton.mp (isDiscrete_iff_forall_mem_exists_isOpen.mpr
    fun x hx ↦ ⟨insert x Sᶜ, (hF _).mpr (.inl (mem_of_superset hm (subset_insert _ _))), ?_⟩)
  ext
  simp only [mem_inter_iff, mem_insert_iff, mem_compl_iff, mem_singleton_iff]
  grind

/-- A totally disconnected door space with two nonisolated points has an isolated point. -/
theorem hasIsolatedPoint [TotallyDisconnectedSpace X] (hd : ¬DiscreteTopology X)
    (ha : ¬AlmostDiscreteSpace X) : HasIsolatedPoint X := by
  obtain ⟨p, q, hp, hq, hqp⟩ := two_nonisolated hd ha
  obtain ⟨F, hF⟩ := ultrafilterPresentation hd ha
  constructor
  by_contra! h
  have hi := irreducible_of_large hF (S := univ) univ_mem (fun x _ ↦ h x)
  exact hqp (hi.isConnected.isPreconnected.subsingleton (mem_univ q) (mem_univ p))

/-- In the T₁ case a nontrivial connected subspace forces local connectedness everywhere. -/
theorem locallyConnected [T1Space X] (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X)
    (hn : ¬TotallyDisconnectedSpace X) : LocallyConnectedSpace X := by
  obtain ⟨F, hF⟩ := ultrafilterPresentation hd ha
  have hm := large_nonisolated hF hn
  apply locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr
  intro x U hu
  by_cases hx : IsOpen ({x} : Set X)
  · exact ⟨{x}, singleton_subset_iff.mpr (mem_of_mem_nhds hu), hx, rfl, isConnected_singleton⟩
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  have hl := ((hF _).mp ho).resolve_right fun h ↦ hx (h x hxv)
  have hh : V ∩ {y : X | ¬IsOpen ({y} : Set X)} ∈ F := inter_mem hl hm
  exact ⟨_, inter_subset_left.trans hv, (hF _).mpr (.inl hh), ⟨hxv, hx⟩,
    (irreducible_of_large hF hh (fun _ h ↦ h.2)).isConnected⟩

/-- The closed irreducible set of nonisolated points has no generic point. -/
theorem not_quasiSober [T1Space X] (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X)
    (hn : ¬TotallyDisconnectedSpace X) : ¬QuasiSober X := by
  intro hq
  obtain ⟨F, hF⟩ := ultrafilterPresentation hd ha
  have hm := large_nonisolated hF hn
  have hi := irreducible_of_large hF hm (fun _ h ↦ h)
  obtain ⟨x, he⟩ := QuasiSober.sober hi
    (isOpen_compl_iff.mp ((hF _).mpr (.inr fun _ h ↦ not_not.mp h)))
  obtain ⟨p, q, hp, hq', hqp⟩ := two_nonisolated hd ha
  have hs : {y : X | ¬IsOpen ({y} : Set X)}.Subsingleton := by
    rw [← he, closure_singleton]
    exact subsingleton_singleton
  exact hqp (hs hq' hp)

/-- A well-ordered net of distinct points has no limit outside its range in the T₁ case. -/
theorem chainClosed [T1Space X] (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X)
    (A : Set X) : RadialMore.ChainClosed A := by
  obtain ⟨F, hF⟩ := ultrafilterPresentation hd ha
  intro S _ _ _ hs x hx
  by_contra hn
  have hne (s : S) : x ≠ s.val := fun e ↦ hn (e.symm ▸ hs s.property)
  have : NoMaxOrder S := by
    constructor
    intro a
    obtain ⟨b, hb⟩ := mem_atTop_sets.mp (hx
      (isClosed_singleton.isOpen_compl.mem_nhds (hne a : x ∈ ({a.val} : Set X)ᶜ)))
    refine ⟨max a b, lt_of_le_of_ne (le_max_left _ _) fun e ↦ ?_⟩
    exact hb _ (le_max_right a b) (congrArg Subtype.val e.symm)
  let := SuccOrder.ofLinearWellFoundedLT (α := S)
  let colour (s : S) := SuccOrder.prelimitRecOn (motive := fun _ ↦ Prop)
    s (fun _ _ c ↦ ¬c) (fun _ _ _ ↦ False)
  have step (a : S) : colour (Order.succ a) = ¬colour a := by
    simp only [colour, SuccOrder.prelimitRecOn_succ]
  have tail {U : Set X} (hu : U ∈ F) : ∃ a : S, ∀ b ≥ a, b.val ∈ U := by
    have ho := (hF _).mpr (.inl (mem_of_superset hu (subset_insert x _)))
    obtain ⟨a, h⟩ := mem_atTop_sets.mp (hx (ho.mem_nhds (mem_insert x U)))
    exact ⟨a, fun b hb ↦ (h b hb).resolve_left (hne b).symm⟩
  let C : Set X := Subtype.val '' {s : S | colour s}
  have hc (s : S) : s.val ∈ C ↔ colour s := Subtype.val_injective.mem_set_image
  rcases F.mem_or_compl_mem C with h | h
  · obtain ⟨a, he⟩ := tail h
    exact (step a ▸ (hc _).mp (he _ (Order.le_succ a)) : ¬colour a) ((hc a).mp (he a le_rfl))
  · obtain ⟨a, he⟩ := tail h
    apply he (Order.succ a) (Order.le_succ _)
    rw [hc, step]
    exact fun ha' ↦ he a le_rfl ((hc _).mpr ha')

/-- Pseudoradiality fails for T₁ door spaces with two nonisolated points. -/
theorem not_pseudoradial [T1Space X] (hd : ¬DiscreteTopology X) (ha : ¬AlmostDiscreteSpace X) :
    ¬RadialMore.Pseudo X := by
  intro h
  exact hd (discreteTopology_iff_isOpen_singleton.mpr fun p ↦
    isClosed_compl_iff.mp (h.out _ (chainClosed hd ha _)))

end TopologyByExample.DoorSpace
