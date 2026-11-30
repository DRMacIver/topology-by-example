/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Wip.FanTransfers

/-!
# One-point compactification of the Arens–Fort space

In this file we study `OnePoint ArensFort`, the one-point compactification of the Arens–Fort
space. Every compact subset of the Arens–Fort space is finite
(`TopologyByExample.ArensFort.finite_of_isCompact`), so the open sets containing the point at
infinity are the cofinite open sets. Every regular open set containing the point at infinity
contains the base point `p` of the Arens–Fort space, while the point at infinity has the
neighbourhood `{p}ᶜ`; so the space is not semiregular.

## Main results

* `TopologyByExample.ArensFort.finite_of_isCompact`: compact subsets of the Arens–Fort space are
  finite.
* `TopologyByExample.OpcArensFort.basePoint_mem_of_isRegularOpen`: a regular open set containing
  the point at infinity contains the base point.
* `TopologyByExample.OpcArensFort.not_semiregularSpace`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace ArensFort

/-- A set of points other than the base point that meets all but finitely many columns in finite
sets is closed. -/
theorem isClosed_of_finite_columns {D : Set ArensFort}
    (hD : ∀ᶠ m in cofinite, {n | equivProd.symm (m, n) ∈ D}.Finite) : IsClosed D :=
  isOpen_compl_iff.1 (isOpen_iff.2 fun _ ↦ hD.mono fun _ hm ↦ by simpa [eventually_cofinite])

/-- Every compact subset of the Arens–Fort space is finite. If a compact set met some column in
infinitely many points, or met infinitely many columns, it would contain an infinite closed
discrete set. -/
theorem finite_of_isCompact {K : Set ArensFort} (hK : IsCompact K) : K.Finite := by
  have hdisc (D : Set ArensFort) (hDK : D ⊆ K) (hDp : basePoint ∉ D)
      (hD : ∀ᶠ m in cofinite, {n | equivProd.symm (m, n) ∈ D}.Finite) : D.Finite :=
    (hK.of_isClosed_subset (isClosed_of_finite_columns hD) hDK).finite
      (isDiscrete_compl_basePoint.mono fun _ hx h ↦ hDp (h ▸ hx))
  by_cases hA : ∃ m, {n | equivProd.symm (m, n) ∈ K \ {basePoint}}.Infinite
  · obtain ⟨m, hm⟩ := hA
    set D := {x | x ∈ K \ {basePoint} ∧ (equivProd x).1 = m}
    have hfin : D.Finite := by
      refine hdisc D (fun _ h ↦ h.1.1) (fun h ↦ h.1.2 rfl)
        ((finite_singleton m).eventually_cofinite_notMem.mono fun k hk ↦ ?_)
      exact finite_empty.subset fun n hn ↦ hk (by simpa [D] using hn.2)
    have hinj : Function.Injective fun n ↦ equivProd.symm (m, n) := fun a b h ↦ by
      simpa using equivProd.symm.injective h
    refine absurd ((hfin.preimage hinj.injOn).subset fun n hn ↦ ?_) hm
    exact ⟨hn, by simp⟩
  · push Not at hA
    refine ((hdisc (K \ {basePoint}) sdiff_subset (fun h ↦ h.2 rfl)
      (.of_forall hA)).insert basePoint).subset fun x hx ↦ ?_
    by_cases h : x = basePoint
    · exact Or.inl h
    · exact Or.inr ⟨hx, h⟩

/-- Every cofinite set belongs to the column filter. -/
theorem columnFilter_le_cofinite : columnFilter ≤ cofinite :=
  le_cofinite_iff_compl_singleton_mem.2 compl_singleton_mem_columnFilter

/-- The column filter is not trivial. -/
instance columnFilter_neBot : columnFilter.NeBot := by
  rw [columnFilter, map_neBot_iff, ← forall_mem_nonempty_iff_neBot]
  intro s hs
  obtain ⟨m, hm⟩ := (mem_curry_iff.1 hs).exists
  obtain ⟨n, hn⟩ := hm.exists
  exact ⟨_, hn⟩

end ArensFort

namespace OpcArensFort

open ArensFort

/-- In the one-point compactification of the Arens–Fort space, every regular open set containing
the point at infinity contains the base point. Such a set `R` is open, so it misses only a compact,
hence finite, part of the Arens–Fort space. Then every neighbourhood of the base point meets `R`,
and `R` together with the base point is open, so the base point lies in the interior of the closure
of `R`, which is `R`. -/
theorem basePoint_mem_of_isRegularOpen {R : Set (OnePoint ArensFort)} (hR : IsRegularOpen R)
    (hinf : (∞ : OnePoint ArensFort) ∈ R) : ((basePoint : ArensFort) : OnePoint ArensFort) ∈ R := by
  have hRo := hR.isOpen
  have hK : ((↑) ⁻¹' R : Set ArensFort)ᶜ.Finite :=
    finite_of_isCompact ((isOpen_def.1 hRo).1 hinf)
  have hRc : ((↑) ⁻¹' R : Set ArensFort) ∈ columnFilter :=
    columnFilter_le_cofinite (mem_cofinite.2 hK)
  -- The base point lies in the closure of `R`.
  have hcl : ((basePoint : ArensFort) : OnePoint ArensFort) ∈ closure R := by
    refine mem_closure_iff.2 fun o ho hpo ↦ ?_
    have hoc : ((↑) ⁻¹' o : Set ArensFort) ∈ columnFilter :=
      mem_columnFilter.2 (isOpen_iff.1 (isOpen_def.1 ho).2 hpo)
    obtain ⟨x, hxo, hxR⟩ := Filter.nonempty_of_mem (inter_mem hoc hRc)
    exact ⟨x, hxo, hxR⟩
  -- `R` together with the base point is open.
  have hWo : IsOpen (insert ((basePoint : ArensFort) : OnePoint ArensFort) R) := by
    refine isOpen_def.2 ⟨fun _ ↦ 
      (hK.subset (compl_subset_compl.2 (preimage_mono (subset_insert _ _)))).isCompact, ?_⟩
    refine isOpen_iff.2 fun _ ↦ mem_columnFilter.1 ?_
    exact mem_of_superset hRc fun x hx ↦ Or.inr hx
  rw [← hR]
  exact interior_maximal (insert_subset hcl subset_closure) hWo (mem_insert _ _)

/-- The one-point compactification of the Arens–Fort space is not semiregular: the point at
infinity has the neighbourhood `{p}ᶜ`, which contains no regular open set containing the point at
infinity. -/
theorem not_semiregularSpace : ¬SemiregularSpace (OnePoint ArensFort) := by
  intro h
  set p : OnePoint ArensFort := ((basePoint : ArensFort) : OnePoint ArensFort)
  have hU : IsOpen ({p}ᶜ : Set (OnePoint ArensFort)) := by
    refine isOpen_def.2 ⟨fun _ ↦ ?_, ?_⟩
    · convert isCompact_singleton (x := basePoint)
      ext x
      simp [p]
    · exact isOpen_iff.2 fun h ↦ (h (mem_singleton _)).elim
  obtain ⟨R, hR, hinf, hRU⟩ :=
    h.isTopologicalBasis.exists_subset_of_mem_open (a := ∞) (by simp [p]) hU
  exact hRU (basePoint_mem_of_isRegularOpen (isRegularOpen_iff.2 hR) hinf) rfl

end OpcArensFort

end TopologyByExample
