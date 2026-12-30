/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaOpenEnlargements
public import TopologyByExample.Theorems.CompactIntersections
public import TopologyByExample.Theorems.EscapeExpand
import all TopologyByExample.Theorems.CompactGDeltaBounds
import Mathlib.Tactic.FinCases

/-!
# Compact intersections in dimension at most one

A maximal family of open sets failing to cover the intersection finitely
must miss a point of each compact factor. Every three points can be
separated by open sets with empty intersection, so each factor has
exactly one missed point. The open enlargement theorem gives a third
point inside the intersection that cannot be separated from the first two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

universe u

namespace TopologyByExample.CompactGDelta

open SetTheory PfaPseudoradial

variable {X : Type u} [TopologicalSpace X]

variable {H K L : Set X} {M : Set (Set X)}

private theorem uncovered (hk : IsCompact K) (hs : H ⊆ K) (hm : Maximal (Avoids H) M) :
    ∃ p ∈ K, p ∉ ⋃₀ M := by
  by_contra! hn
  obtain ⟨F, hf, hfin, hcov⟩ := hk.elim_finite_subcover_image
    (c := id) hm.1.1 (by simpa only [id, ← sUnion_eq_biUnion] using
      (show K ⊆ ⋃₀ M from fun x hx ↦ hn x hx))
  exact hm.1.2 F hf hfin (hs.trans (by simpa only [id, ← sUnion_eq_biUnion] using hcov))

private def Linked (H : Set X) (p y : X) : Prop :=
  ∀ U : Set X, IsOpen U → y ∈ U → p ∈ closure (U ∩ H)

private theorem linked_point [CountablyTightSpace X] (hpfa : PFA)
    (hk : IsCompact K) (hs : H ⊆ K) (ha : IsCountablyCompact H)
    (hm : Maximal (Avoids H) M) {p : X} (hp : ∀ x ∈ K, x ∉ ⋃₀ M → x = p)
    (F : Set (Set X)) (hf : F ⊆ M) (hfin : F.Finite) :
    ∃ y ∈ H \ ⋃₀ F, Linked (H \ ⋃₀ F) p y := by
  classical
  let B := H \ ⋃₀ F
  have hcc : IsCountablyCompact B := by
    refine CompactHausdorff.isCountablyCompact_iff_forall_seq_clusterPt.mpr fun s hs ↦ ?_
    obtain ⟨x, hx, hc⟩ := ha.seq_clusterPt s (Eventually.of_forall fun n ↦ (hs n).1)
    have hcl := (isOpen_sUnion (fun U hu ↦ hm.1.1 U (hf hu))).isClosed_compl
    exact ⟨x, ⟨hx, hcl.mem_of_mapClusterPt hc (Eventually.of_forall fun n ↦ (hs n).2)⟩, hc⟩
  by_contra hn
  have hbad (y : B) : ∃ U : Set X, IsOpen U ∧ y.val ∈ U ∧ p ∉ closure (U ∩ B) := by
    have h : ¬Linked B p y.val := fun h ↦ hn ⟨_, y.property, h⟩
    unfold Linked at h
    push Not at h
    exact h
  choose U hu hy hc using hbad
  have he (y : B) : ∃ T ⊆ M, T.Finite ∧ K ∩ closure (U y ∩ B) ⊆ ⋃₀ T := by
    have hsub : K ∩ closure (U y ∩ B) ⊆ ⋃₀ M := by
      intro x hx
      by_contra hx'
      exact hc y (hp x hx.1 hx' ▸ hx.2)
    obtain ⟨T, ht, hfin, hcov⟩ := (hk.inter_right isClosed_closure).elim_finite_subcover_image
      (c := id) hm.1.1 (by simpa only [id, ← sUnion_eq_biUnion] using hsub)
    exact ⟨T, ht, hfin, by simpa only [id, ← sUnion_eq_biUnion] using hcov⟩
  choose T ht htfin hcov using he
  obtain ⟨t, hsub⟩ := CompactHausdorff.finite_enlargement hpfa hk hcc
    (sdiff_subset.trans hs) U (fun y ↦ ⋃₀ T y) hu
    (fun y ↦ isOpen_sUnion fun V hv ↦ hm.1.1 _ (ht y hv)) hy hcov
  refine hm.1.2 (F ∪ ⋃ i ∈ t, T i) (union_subset hf (iUnion₂_subset fun i _ ↦ ht i))
    (hfin.union (t.finite_toSet.biUnion fun i _ ↦ htfin i)) (fun x hx ↦ ?_)
  by_cases hh : x ∈ ⋃₀ F
  · exact sUnion_mono subset_union_left hh
  obtain ⟨i, hi, V, hv, hxv⟩ := mem_iUnion₂.mp (hsub ⟨hx, hh⟩)
  exact ⟨V, Or.inr (mem_iUnion₂.mpr ⟨i, hi, hv⟩), hxv⟩

private theorem linked_pair [CountablyTightSpace X] (hpfa : PFA)
    (hk : IsCompact K) (hl : IsCompact L) (hs : H ⊆ K) (ht : H ⊆ L)
    (ha : IsCountablyCompact H) (hm : Maximal (Avoids H) M) {p q : X}
    (hp : ∀ x ∈ K, x ∉ ⋃₀ M → x = p) (hq : ∀ x ∈ L, x ∉ ⋃₀ M → x = q) :
    ∃ y ∈ H, ∀ U V W : Set X, IsOpen U → IsOpen V → IsOpen W →
      p ∈ U → q ∈ V → y ∈ W → ∃ x, x ∈ U ∧ x ∈ V ∧ x ∈ W := by
  let A := {y | ¬Linked H q y}
  have ho : IsOpen A := by
    refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
    change ¬Linked H q y at hy
    unfold Linked at hy
    push Not at hy
    obtain ⟨V, hv, hy, hn⟩ := hy
    exact ⟨V, fun z hz h ↦ hn (h V hv hz), hv, hy⟩
  have hmA : A ∈ M := by
    by_contra hn
    obtain ⟨F, hf, hfin, hcov⟩ := finite_supplement hm ho hn
    obtain ⟨y, hy, he⟩ := linked_point hpfa hl ht ha hm hq F hf hfin
    exact (show ¬Linked H q y from (hcov hy.1).resolve_right hy.2) fun V hv hy ↦
      closure_mono (inter_subset_inter_right _ sdiff_subset) (he V hv hy)
  obtain ⟨y, hy, he⟩ := linked_point hpfa hk hs ha hm hp {A} (singleton_subset_iff.mpr hmA)
    (finite_singleton _)
  refine ⟨y, hy.1, fun U V W hu hv hw hpu hqv hyw ↦ ?_⟩
  obtain ⟨z, hz, hzw, hz'⟩ := mem_closure_iff.mp (he W hw hyw) U hu hpu
  have hqz : Linked H q z := by
    by_contra hn
    exact hz'.2 (mem_sUnion_of_mem (show z ∈ A from hn) (mem_singleton _))
  obtain ⟨x, hxv, hx, -⟩ := mem_closure_iff.mp (hqz (U ∩ W) (hu.inter hw)
    ⟨hz, hzw⟩) V hv hqv
  exact ⟨x, hx.1, hxv, hx.2⟩
private theorem outside_three (hm : Maximal (Avoids H) M)
    {p q y : X} (hp : p ∉ ⋃₀ M) (hq : q ∉ ⋃₀ M) (hy : y ∉ ⋃₀ M)
    (U V W : Set X) (hu : IsOpen U) (hv : IsOpen V) (hw : IsOpen W)
    (hpu : p ∈ U) (hqv : q ∈ V) (hyw : y ∈ W) :
    ∃ x, x ∈ U ∧ x ∈ V ∧ x ∈ W := by
  obtain ⟨A, ha, hfa, hA⟩ := finite_supplement hm hu (fun h ↦ hp (mem_sUnion_of_mem hpu h))
  obtain ⟨B, hb, hfb, hB⟩ := finite_supplement hm hv (fun h ↦ hq (mem_sUnion_of_mem hqv h))
  obtain ⟨C, hc, hfc, hC⟩ := finite_supplement hm hw (fun h ↦ hy (mem_sUnion_of_mem hyw h))
  obtain ⟨x, hx, hn⟩ := not_subset.mp (hm.1.2 (A ∪ B ∪ C)
    (union_subset (union_subset ha hb) hc) ((hfa.union hfb).union hfc))
  rw [sUnion_union, sUnion_union, mem_union, mem_union, not_or, not_or] at hn
  exact ⟨x, (hA hx).resolve_right hn.1.1, (hB hx).resolve_right hn.1.2,
    (hC hx).resolve_right hn.2⟩

variable [T1Space X] [DimAtMostOneSpace X]

private theorem no_common_three {p q y : X} (hpq : p ≠ q) (hpy : p ≠ y) (hqy : q ≠ y)
    (h : ∀ U V W : Set X, IsOpen U → IsOpen V → IsOpen W →
      p ∈ U → q ∈ V → y ∈ W → ∃ x, x ∈ U ∧ x ∈ V ∧ x ∈ W) : False := by
  let f : Fin 3 → X := ![p, q, y]
  have hi : Function.Injective f := by
    intro i j he
    fin_cases i <;> fin_cases j
    · rfl
    · exact (hpq he).elim
    · exact (hpy he).elim
    · exact (hpq he.symm).elim
    · rfl
    · exact (hqy he).elim
    · exact (hpy he.symm).elim
    · exact (hqy he.symm).elim
    · rfl
  obtain ⟨U, ho, hs, hn⟩ := Escape.expand (X := X) DimAtMostOneSpace.out
    (fun i ↦ {f i}) (fun _ ↦ isClosed_singleton)
    (fun _ _ hne ↦ disjoint_singleton.mpr (hi.ne hne))
  obtain ⟨x, hx, hy, hz⟩ := h (U 0) (U 1) (U 2) (ho 0) (ho 1) (ho 2)
    (hs 0 rfl) (hs 1 rfl) (hs 2 rfl)
  apply hn x
  intro i
  fin_cases i
  · exact hx
  · exact hy
  · exact hz

/-- Under PFA in a countably tight T₁ space of dimension at most one,
any countably compact intersection of two compact sets is compact. -/
theorem compact_pair_one [CountablyTightSpace X] (hpfa : PFA)
    (hk : IsCompact K) (hl : IsCompact L) (ha : IsCountablyCompact (K ∩ L)) :
    IsCompact (K ∩ L) := by
  by_contra hn
  obtain ⟨M, hm, hc⟩ := extend_cover hn
  obtain ⟨p, hpk, hp⟩ := uncovered hk inter_subset_left hm
  obtain ⟨q, hql, hq⟩ := uncovered hl inter_subset_right hm
  have hpl : p ∉ L := fun h ↦ hp (hc ⟨hpk, h⟩)
  have hqk : q ∉ K := fun h ↦ hq (hc ⟨h, hql⟩)
  have hpq : p ≠ q := fun h ↦ hpl (h.symm ▸ hql)
  have hk' : ∀ z ∈ K, z ∉ ⋃₀ M → z = p := by
    intro z hz hz'
    by_contra he
    exact no_common_three hpq (Ne.symm he) (fun h ↦ hqk (h.symm ▸ hz))
      (outside_three hm hp hq hz')
  have hl' : ∀ z ∈ L, z ∉ ⋃₀ M → z = q := by
    intro z hz hz'
    by_contra he
    exact no_common_three hpq (fun h ↦ hpl (h.symm ▸ hz)) (Ne.symm he)
      (outside_three hm hp hq hz')
  obtain ⟨y, hy, ht⟩ := linked_pair hpfa hk hl inter_subset_left inter_subset_right ha hm hk' hl'
  exact no_common_three hpq (fun h ↦ hpl (h.symm ▸ hy.2)) (fun h ↦ hqk (h.symm ▸ hy.1)) ht

omit [T1Space X] in
/-- Under PFA and the continuum bound, countable tightness and unique
sequential limits give coherence in dimension at most one. -/
theorem coherent_one [CountablyTightSpace X] [UniqueSequentialLimitsSpace X]
    (hpfa : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : CoherentSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  have : FiniteDimensionalSpace X := ⟨1, DimAtMostOneSpace.out⟩
  have hseq := compact_subsequence_finite (X := X) hpfa hc
  exact ⟨fun A B ha _ hb _ ↦ compact_pair_one hpfa ha hb
    (CompactSequenceTests.inter (hseq A ha) (hseq B hb)).isCountablyCompact⟩

end TopologyByExample.CompactGDelta
