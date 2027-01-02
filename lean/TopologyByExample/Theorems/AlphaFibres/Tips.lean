/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Minimum
public import TopologyByExample.Theorems.AlphaQuotients.Change
public import TopologyByExample.Theorems.AlphaMoving.Psi
import all TopologyByExample.Theorems.AlphaQuotients.DeleteTips
import all TopologyByExample.Theorems.AlphaBranch.Remove
import all TopologyByExample.Theorems.AlphaRigidity.Boundary
import all TopologyByExample.Spaces.PsiPartitions
import all TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Compact fibres in compactified Ψ-spaces

Away from infinity only finitely many nonisolated points can lie
in a compact fibre, all of countable character. At infinity the
required test is precisely the deletion of the tips in the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.PsiPartitions.Data

open Alpha PsiSpace

variable {I : Type} (A : Data I) {Y : Type*} [TopologicalSpace Y]
  {f : A.compactum → Y} {y : Y} {k : Kind}

/-- An arbitrary set of tips, together with infinity, is the exceptional
fibre of the map deleting them. -/
theorem deletion (S : Set I) :
    ∃ q : A.compactum → OnePoint (PsiSpace (A.trace '' Sᶜ)),
      IsProperMap q ∧ Surjective q ∧ InjOn q (q ⁻¹' {∞})ᶜ ∧
      q ⁻¹' {∞} = insert ∞ (A.compactTip '' S) ∧
      ∀ n, q ↑(A.pt n) = Psi.ground (A.trace '' Sᶜ) n := by
  let B := Psi.labelled (A.image_almostDisjoint Sᶜ)
  have hb : range B.trace = A.trace '' Sᶜ := Subtype.range_coe
  have ht : range B.trace ⊆ range A.trace := hb.subset.trans (image_subset_range _ _)
  have he : A.removed B = S := by
    ext i
    change A.trace i ∉ range B.trace ↔ _
    rw [hb, A.injective.mem_set_image, notMem_compl_iff]
  have : T2Space B.Space := B.t2Space
  suffices ∃ q : A.compactum → B.compactum,
      IsProperMap q ∧ Surjective q ∧ InjOn q (q ⁻¹' {∞})ᶜ ∧
      q ⁻¹' {∞} = insert ∞ (A.compactTip '' S) ∧
      ∀ n, q ↑(A.pt n) = Psi.ground (range B.trace) n by
    unfold compactum Space at this
    rw [hb] at this
    exact this
  refine ⟨removeTips ht, (removeTips_continuous ht).isProperMap, removeTips_surjective ht,
    ?_, ?_, fun n ↦ OpenCollapse.embedded (openEmbedding_inclusion ht).injective (B.pt n)⟩
  · intro a ha b _ hab
    obtain ⟨c, hc⟩ := removeTips_singletons ht _ ha
    exact (show a = c from hc.subset rfl).trans (show b = c from hc.subset hab.symm).symm
  rw [removeTips, OpenCollapse.infty_fibre, complement_inclusion, he, image_image]
  rfl

private theorem open_nat (n : ℕ) : IsOpen ({↑(A.pt n)} : Set A.compactum) := by
  rw [← image_singleton]
  exact isOpen_image_coe.mpr (isOpen_singleton_nat _)

/-- A compact fibre containing infinity requires only the test with
the corresponding tips deleted. -/
theorem at_infty (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hk : IsCompact (f ⁻¹' {y})) (hy : f ∞ = y)
    (h : Alpha.Space k (OnePoint (PsiSpace (A.trace '' (A.compactTip ⁻¹' (f ⁻¹' {y}))ᶜ)))) :
    Selects k y := by
  have : T2Space A.Space := A.t2Space
  obtain ⟨q, hp, ht, hi, he, -⟩ := A.deletion (A.compactTip ⁻¹' (f ⁻¹' {y}))
  refine Fibres.compare hp.continuous hp.isClosedMap ht hi
    (hp.isCompact_preimage isCompact_singleton) hf hc hs hk ?_ ?_ (h.out ∞) <;> rw [he]
  · rintro a ⟨ha, hn⟩
    rcases A.cases_compactum a with rfl | ⟨i, rfl⟩ | ⟨n, rfl⟩
    · exact (hn (.inl rfl)).elim
    · exact (hn (.inr ⟨i, ha, rfl⟩)).elim
    exact A.open_nat n
  rw [sdiff_eq_empty.mpr (insert_subset hy (image_preimage_subset _ _))]
  exact countable_empty

/-- Only finitely many tips can lie in a compact fibre away from
infinity. Thus this point of the image passes every test. -/
theorem off_infty (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hk : IsCompact (f ⁻¹' {y})) (hy : f ∞ ≠ y) (k : Kind) : Selects k y := by
  have : T2Space A.Space := A.t2Space
  let D := (f ⁻¹' {y}) ∩ cbDerivedSet univ
  have hm := A.converges_tips _ (hk.isClosed.isOpen_compl.mem_nhds hy)
  have hd : D.Finite := by
    apply hm.subset
    rintro a ⟨ha, hz⟩
    refine ⟨?_, fun hn ↦ hn ha⟩
    rcases A.cases_compactum a with rfl | ⟨i, rfl⟩ | ⟨n, rfl⟩
    · exact (hy ha).elim
    · exact mem_range_self _
    exact (not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mpr
      (A.open_nat n) hz).elim
  apply Fibres.via_derivative hf hc hs hk
  intro a ha
  refine selects_of_finite_fibre Collapse.continuous_mk (Collapse.isClosedMap_mk hd.isClosed)
    Collapse.surjective_mk (by rw [collapse_fibre ha]; exact hd) ?_
  intro b hb
  have hb' := Collapse.mem_of_mk_eq_mk_of_mem hb ha
  cases b using OnePoint.rec with
  | infty => exact (hy hb'.1).elim
  | coe b =>
    apply selects_of_countable
    rw [nhds_coe_eq]
    infer_instance

end TopologyByExample.PsiPartitions.Data
