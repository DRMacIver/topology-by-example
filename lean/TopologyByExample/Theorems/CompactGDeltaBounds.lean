/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Compact spaces with Gδ points

A countably compact subset of a compact space with Gδ points is compact.
Closing off under cluster points and witnesses to failure of finite covers
then bounds the cardinality of the space by the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.CompactGDelta

open CardinalFunctions.CountableSpread

universe u

variable {X : Type u} [TopologicalSpace X] {A : Set X}

private def Avoids (A : Set X) (M : Set (Set X)) : Prop :=
  (∀ U ∈ M, IsOpen U) ∧ ∀ F ⊆ M, F.Finite → ¬ A ⊆ ⋃₀ F

private theorem extend_cover (h : ¬IsCompact A) :
    ∃ M, Maximal (Avoids A) M ∧ A ⊆ ⋃₀ M := by
  classical
  rw [isCompact_iff_finite_subcover] at h
  push Not at h
  obtain ⟨ι, U, ho, hc, hn⟩ := h
  have hr : Avoids A (range U) := by
    refine ⟨forall_mem_range.mpr ho, fun F hf hfin hcov ↦ ?_⟩
    have := hfin.fintype
    choose g hg using fun V : F ↦ hf V.property
    refine hn (Finset.univ.image g) (fun x hx ↦ ?_)
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hcov hx)
    exact mem_iUnion₂.mpr ⟨g ⟨V, hv⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _),
      (hg ⟨V, hv⟩).symm ▸ hxv⟩
  obtain ⟨M, hm, hmax⟩ := zorn_subset_nonempty {M | Avoids A M} (fun c hc hch hn ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ ht ↦ subset_sUnion_of_mem ht⟩
    · rintro U ⟨T, ht, hu⟩
      exact (hc ht).1 U hu
    intro F hf hfin
    obtain ⟨T, ht, hs⟩ :=
      hch.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hfin hf
    exact (hc ht).2 F hs hfin) _ hr
  exact ⟨M, hmax, hc.trans (by rw [← sUnion_range]; exact sUnion_mono hm)⟩

private theorem finite_supplement {M : Set (Set X)} (hm : Maximal (Avoids A) M)
    {V : Set X} (ho : IsOpen V) (hv : V ∉ M) :
    ∃ F ⊆ M, F.Finite ∧ A ⊆ V ∪ ⋃₀ F := by
  by_contra! hn
  suffices Avoids A (insert V M) from hv (hm.2 this (subset_insert _ _) (mem_insert _ _))
  constructor
  · rintro _ (rfl | h)
    · exact ho
    exact hm.1.1 _ h
  intro F hf hfin hc
  have hs : F \ {V} ⊆ M := fun U hu ↦ (mem_insert_iff.mp (hf hu.1)).resolve_left hu.2
  refine hn _ hs hfin.sdiff (fun x hx ↦ ?_)
  obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp (hc hx)
  by_cases he : U = V
  · exact Or.inl (he ▸ hxu)
  exact Or.inr ⟨U, ⟨hu, he⟩, hxu⟩

variable [CompactSpace X]

/-- Countably compact subsets of a compact space with Gδ points are compact. -/
theorem compact_of_countablyCompact (hg : ∀ x : X, IsGδ ({x} : Set X))
    (ha : IsCountablyCompact A) : IsCompact A := by
  by_contra h
  obtain ⟨M, hm, hc⟩ := extend_cover h
  have he : ¬ univ ⊆ ⋃₀ M := by
    intro he
    obtain ⟨F, hs, hf, hcov⟩ := isCompact_univ.elim_finite_subcover_image
      (c := id) hm.1.1 (by simpa only [id, ← sUnion_eq_biUnion] using he)
    exact hm.1.2 F hs hf ((subset_univ A).trans
      (by simpa only [id, ← sUnion_eq_biUnion] using hcov))
  obtain ⟨x, _, hx⟩ := not_subset.mp he
  obtain ⟨U, hu, hu'⟩ := (hg x).eq_iInter_nat
  have hxU : x ∈ ⋂ n, U n := hu' ▸ mem_singleton x
  choose F hf hfin hcov using fun n ↦ finite_supplement hm (hu n)
    (fun h ↦ hx (mem_sUnion_of_mem (mem_iInter.mp hxU n) h))
  have hsub : A ⊆ ⋃ n, ⋃₀ F n := by
    intro y hy
    have hne : y ∉ ⋂ n, U n := by
      rw [← hu']
      exact fun he ↦ hx (hc (mem_singleton_iff.mp he ▸ hy))
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hne)
    exact mem_iUnion.mpr ⟨n, (hcov n hy).resolve_left hn⟩
  obtain ⟨t, ht⟩ := ha.elim_finite_subcover
    (fun n ↦ isOpen_sUnion (fun V hv ↦ hm.1.1 V (hf n hv))) hsub
  refine hm.1.2 (⋃ n ∈ t, F n) (iUnion₂_subset fun n _ ↦ hf n)
    (t.finite_toSet.biUnion fun n _ ↦ hfin n) (fun y hy ↦ ?_)
  obtain ⟨n, hn, V, hv, hyv⟩ := mem_iUnion₂.mp (ht hy)
  exact ⟨V, mem_iUnion₂.mpr ⟨n, hn, hv⟩, hyv⟩

omit [CompactSpace X] in
private theorem countablyCompact_of_closed_under {H : Set X} {x : X} (hx : x ∈ H)
    (h : ∀ s : ℕ → X, (∀ n, s n ∈ H) → ∃ y ∈ H, MapClusterPt y atTop s) :
    IsCountablyCompact H := by
  classical
  refine IsCountablyCompact.of_seq_clusterPt (fun s hs ↦ ?_)
  let t (n : ℕ) := if s n ∈ H then s n else x
  have ht (n : ℕ) : t n ∈ H := by
    unfold t
    split
    · assumption
    exact hx
  obtain ⟨y, hy, hc⟩ := h t ht
  have he : t =ᶠ[atTop] s := hs.mono fun n hn ↦ ite_eq_left hn
  exact ⟨y, hy, hc.congrFun he⟩

/-- Compact spaces with Gδ points have size at most the continuum, without
any additional separation axiom. -/
theorem cardinal_le (hg : ∀ x : X, IsGδ ({x} : Set X)) : #X ≤ 𝔠 := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he => exact (mk_le_aleph0 (α := X)).trans aleph0_le_continuum
  | inr he =>
  obtain ⟨x₀⟩ := he
  choose U ho hu using fun x ↦ (hg x).eq_iInter_nat
  let V (i : X × ℕ) := U i.1 i.2
  let outside (t : Set (X × ℕ)) := (⋃ i ∈ t, V i)ᶜ
  let witness (t : Set (X × ℕ)) :=
    if h : (outside t).Nonempty then h.choose else x₀
  choose c _ hc using fun s : ℕ → X ↦ isCompact_univ.isCountablyCompact.seq_clusterPt s
    (Eventually.of_forall fun _ ↦ mem_univ _)
  let F (s : ℕ → X) := insert (c s)
    (witness '' {t : Set (X × ℕ) | t.Finite ∧ t ⊆ range s ×ˢ univ})
  have hF (s) : #(F s) ≤ 𝔠 := by
    refine le_trans (le_aleph0_iff_set_countable.mpr ?_) aleph0_le_continuum
    exact ((countable_ofPred_finite_subset
      ((countable_range s).prod (to_countable (univ : Set ℕ)))).image witness).insert _
  obtain ⟨H, h₀, hsize, hclosed⟩ := exists_closed_under aleph0_le_continuum
    continuum_power_aleph0 F hF x₀
  have hh : IsCompact H := compact_of_countablyCompact hg
    (countablyCompact_of_closed_under h₀ fun s hs ↦
      ⟨c s, hclosed s hs (mem_insert _ _), hc s⟩)
  suffices H = univ by simpa [this] using hsize
  apply eq_univ_of_forall
  intro p
  by_contra hp
  let B := {i : X × ℕ | i.1 ∈ H ∧ p ∉ V i}
  have hcov : H ⊆ ⋃ i ∈ B, V i := by
    intro x hx
    have hn : p ∉ ⋂ n, U x n := by
      rw [← hu x]
      exact fun h ↦ hp (mem_singleton_iff.mp h ▸ hx)
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    exact mem_iUnion₂.mpr ⟨(x, n), ⟨hx, hn⟩, mem_iInter.mp ((hu x) ▸ mem_singleton x) n⟩
  obtain ⟨t, ht, hf, hc⟩ := hh.elim_finite_subcover_image (fun i _ ↦ ho i.1 i.2) hcov
  obtain ⟨s, hs⟩ := ((hf.countable.image Prod.fst).insert x₀).exists_eq_range
    (insert_nonempty _ _)
  have hin : ∀ n, s n ∈ H := by
    have hsub : range s ⊆ H := by
      rw [← hs]
      exact insert_subset h₀ (image_subset_iff.mpr fun _ h ↦ (ht h).1)
    exact fun n ↦ hsub (mem_range_self n)
  have hne : (outside t).Nonempty := ⟨p, fun h ↦ by
    obtain ⟨i, hi, hp⟩ := mem_iUnion₂.mp h
    exact (ht hi).2 hp⟩
  have hw : witness t ∈ outside t := by
    simp only [witness, dite_eq_left hne]
    exact hne.choose_spec
  refine hw (hc (hclosed s hin (mem_insert_of_mem _ (mem_image_of_mem witness ⟨hf, ?_⟩))))
  intro i hi
  exact ⟨hs ▸ mem_insert_of_mem _ (mem_image_of_mem Prod.fst hi), mem_univ _⟩

end TopologyByExample.CompactGDelta
