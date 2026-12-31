/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneMaximal
public import TopologyByExample.Theorems.AlphaTypeOneRelative
public import TopologyByExample.Theorems.AlphaOnePointFilters
import all TopologyByExample.Theorems.AlphaTypeOneTests
import all TopologyByExample.Theorems.SubmetaUltrafilter
import TopologyByExample.Theorems.CompactClosuresAndCuts

/-!
# The third α-property at infinity in σ-discrete spaces

For each discrete layer the open sets meeting it at most once cover
that layer. If their union belongs to a maximal obstruction, pass to
a closed member inside that union. The remaining point closures form
a discrete family and can be covered using the small support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {p q : Ultrafilter X}

namespace SubmetaCover

/-- Every compact set has a neighbourhood outside a nonconvergent ultrafilter. -/
private theorem compact_neighbourhood (hn : ∀ x, ¬(p : Filter X) ≤ 𝓝 x)
    {K : Set X} (hk : IsCompact K) : ∃ U, IsOpen U ∧ U ∉ p ∧ K ⊆ U := by
  refine hk.induction_on (p := fun S ↦ ∃ U, IsOpen U ∧ U ∉ p ∧ S ⊆ U)
    ⟨∅, isOpen_empty, empty_notMem _, Subset.rfl⟩ ?_ ?_ ?_
  · rintro _ _ h ⟨U, ho, hp, hs⟩
    exact ⟨U, ho, hp, h.trans hs⟩
  · rintro _ _ ⟨U, ho, hp, hs⟩ ⟨V, hv, hq, ht⟩
    exact ⟨U ∪ V, ho.union hv, fun h ↦ (Ultrafilter.union_mem_iff.mp h).elim hp hq,
      union_subset_union hs ht⟩
  intro x _
  have h := hn x
  rw [le_nhds_iff] at h
  push Not at h
  obtain ⟨U, hx, ho, hu⟩ := h
  exact ⟨U, mem_nhdsWithin_of_mem_nhds (ho.mem_nhds hx), U, ho, hu, Subset.rfl⟩

/-- A closed set in the region of local sparsity cuts out a discrete
family of point closures, even without separation assumptions. -/
private theorem discrete_closures {C D : Set X} (hc : IsClosed C)
    (h : ∀ x ∈ C, ∃ V, IsOpen V ∧ x ∈ V ∧ (V ∩ D).Subsingleton) :
    DiamondMetaLindelof.IsDiscreteFamily (fun i : ↥(D ∩ C) ↦ closure ({i.val} : Set X)) := by
  intro x
  by_cases hx : x ∈ C
  · obtain ⟨V, hv, hxv, hs⟩ := h x hx
    have aux (i : ↥(D ∩ C)) (hi : (closure ({i.val} : Set X) ∩ V).Nonempty) : i.val ∈ V ∩ D := by
      obtain ⟨y, hy, hyv⟩ := hi
      obtain ⟨_, hm, rfl⟩ := mem_closure_iff.mp hy V hv hyv
      exact ⟨hm, i.property.1⟩
    exact ⟨V, hv, hxv, fun i hi j hj ↦ Subtype.ext (hs (aux i hi) (aux j hj))⟩
  refine ⟨Cᶜ, hc.isOpen_compl, hx, ?_⟩
  rintro i ⟨_, hi, hm⟩
  exact (hm (closure_minimal (singleton_subset_iff.mpr i.property.2) hc hi)).elim

variable [CountablyParacompactSpace X] [SigmaDiscreteSpace X]

/-- Cover one discrete layer outside the refined ultrafilter. -/
private theorem avoid_layer (hn : ∀ x, ¬(p : Filter X) ≤ 𝓝 x)
    (h : (∃ B ∈ p, BelowMeasurable B) ∨
      (T1Space X ∧ ∀ B : Set X, IsClosed B → IsDiscrete B → BelowMeasurable B))
    (hq : ∀ U, IsOpen U → U ∈ q → U ∈ p)
    (hnear : ∀ F, IsClosed F → (∀ U, IsOpen U → F ⊆ U → U ∈ q) → F ∈ q)
    {D : Set X} (hd : IsDiscrete D) : Avoids q D := by
  let 𝒱 := {V : Set X | IsOpen V ∧ (V ∩ D).Subsingleton}
  let W := ⋃₀ 𝒱
  have ho : IsOpen W := isOpen_sUnion fun _ h ↦ h.1
  have hw : D ⊆ W := by
    intro x hx
    obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    exact mem_sUnion.mpr ⟨V, ⟨hv, he.symm ▸ subsingleton_singleton⟩,
      (he.symm.subset (mem_singleton x)).1⟩
  by_cases hqw : W ∈ q
  · have ex : ∃ U, IsOpen U ∧ Wᶜ ⊆ U ∧ U ∉ q := by
      by_contra! he
      exact Ultrafilter.compl_mem_iff_notMem.mp (hnear _ ho.isClosed_compl he) hqw
    obtain ⟨U, hu, hwu, hqu⟩ := ex
    let L (i : ↥(D ∩ Uᶜ)) := closure ({i.val} : Set X)
    have hl : DiamondMetaLindelof.IsDiscreteFamily L := by
      apply discrete_closures hu.isClosed_compl
      intro x hx
      have hxw : x ∈ W := by_contra fun h ↦ hx (hwu h)
      obtain ⟨V, hV, hxv⟩ := mem_sUnion.mp hxw
      exact ⟨V, hV.1, hxv, hV.2⟩
    have hs : Avoids p (⋃ i ∈ univ, L i) := by
      refine of_trace (fun _ ↦ isClosed_closure) hl (Or.symm (h.imp_right fun ht ↦ ?_))
        univ fun i _ ↦ compact_neighbourhood hn (Alpha.compact_sigma
          (CountablyParacompactSpace.countablyCompact_closure isCompact_singleton))
      have := ht.1
      obtain ⟨f, hi, hfc, hfd⟩ := representatives (fun i ↦ ⟨i.val, subset_closure rfl⟩) hl
      exact BelowMeasurable.of_injective
        (f := Set.rangeFactorization f) (fun _ _ h ↦ hi (congrArg Subtype.val h))
        (ht.2 _ hfc hfd)
    obtain ⟨A, ha, hA, hcov⟩ := hs
    have hav : Avoids q (⋃ i ∈ univ, L i) :=
      ⟨A, ha, fun V hv ↦ ⟨(hA V hv).1, fun h ↦ (hA V hv).2 (hq _ (hA V hv).1 h)⟩, hcov⟩
    refine (hav.union (Covered.single hu hqu)).mono fun x hx ↦
      or_iff_not_imp_right.mpr fun h ↦ ?_
    exact mem_iUnion₂.mpr ⟨⟨x, hx, h⟩, mem_univ _, subset_closure rfl⟩
  exact (Covered.single (P := (· ∉ q)) ho hqw).mono hw

/-- A countably paracompact σ-discrete space has a countable open cover
outside each nonconvergent ultrafilter with small support. The same holds
if the space is T₁ and all closed discrete subspaces are small. -/
theorem of_sigma (hn : ∀ x, ¬(p : Filter X) ≤ 𝓝 x)
    (h : (∃ B ∈ p, BelowMeasurable B) ∨
      (T1Space X ∧ ∀ B : Set X, IsClosed B → IsDiscrete B → BelowMeasurable B)) :
    Avoids p univ := by
  by_contra hp
  obtain ⟨q, hq, hnear, hno⟩ := maximal_obstruction hp
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  have ha : Avoids q (⋃ n, D n) :=
    Covered.iUnion fun n ↦ avoid_layer hn h hq hnear (hd n)
  rw [he] at ha
  obtain ⟨A, hc, ho, hs⟩ := ha
  obtain ⟨U, hu⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  refine hno ⟨U, fun n ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · have hU : U n ∈ insert ∅ A := hu.symm ▸ mem_range_self n
    rcases hU with hn | hn
    · rw [hn]
      exact ⟨isOpen_empty, empty_notMem _⟩
    exact ho _ hn
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (hs (mem_univ x))
  obtain ⟨n, rfl⟩ := (hu ▸ (mem_insert_of_mem ∅ hv) : V ∈ range U)
  exact mem_iUnion.mpr ⟨n, hx⟩

end SubmetaCover

/-- On weakly locally compact σ-discrete spaces countable paracompactness
permits α₃ to pass to the one-point compactification. -/
theorem Alpha.three_onePoint_sigma [CountablyParacompactSpace X]
    [WeaklyLocallyCompactSpace X] [SigmaDiscreteSpace X] [Alpha.Space .three X] :
    Alpha.Space .three (OnePoint X) := by
  have := (Alpha.relative_sigma (X := X)).2 (inferInstance : WeaklyLocallyCompactSpace X)
  apply Alpha.three_onePoint_of_open_covers
  intro p hn C hc hct
  have := hct.to_subtype
  exact SubmetaCover.of_sigma hn (.inl ⟨C, hc, BelowMeasurable.of_countable⟩)

end TopologyByExample
