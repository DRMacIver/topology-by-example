/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottIncidenceBasic
import TopologyByExample.Theorems.CompactOpenBases
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.WellFilteredScott
import Mathlib.Order.Preorder.Finite

/-!
# Sobriety and the Scott topology for incidence spaces

An irreducible closed set meeting the test space inherits its generic point
from the tests. Outside the tests, the only case without an isolated point
in the closed set is handled by a tip. Each tip is the supremum of its chain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ScottIncidence.Pattern

open Point

variable {I T : Type} [TopologicalSpace T] (P : Pattern I T)

private theorem tip_eq {i : I} {x : Point P} (h : ∀ n, x ∈ P.arm i n) : x = tip i := by
  cases x with
  | root | foot => exact False.elim (h 0)
  | tip j => exact congrArg tip (show j = i from h 0)
  | step j n => exact ((Nat.not_succ_le_self n) (h (n + 1)).2).elim
  | test t =>
    obtain ⟨n, hn⟩ := P.bounded t
    exact (hn i (h n)).elim

private theorem foot_eq {i : I} {x : Point P} (h : Inseparable (foot i) x) : x = foot i := by
  have hn : x ∉ P.core := fun hx ↦ (h.mem_open_iff P.open_core).mpr hx i rfl
  obtain ⟨j, rfl⟩ := not_forall_not.mp hn
  exact ((h.mem_open_iff (P.open_branch i 0)).mp (Or.inl rfl)).resolve_right id

private theorem test_eq [T0Space T] {t : T} {x : Point P} (h : Inseparable (test t) x) :
    x = test t := by
  obtain ⟨s, rfl⟩ := (h.mem_open_iff P.test_openEmbedding.isOpen_range).mp (mem_range_self t)
  exact congrArg test (P.test_openEmbedding.toIsInducing.inseparable_iff.mp h).eq.symm

private theorem separated [T0Space T] : T0Space (Point P) := by
  apply (t0Space_iff_inseparable _).mpr
  intro x y h
  have tip_case {i : I} {z : Point P} (hz : Inseparable (tip i) z) : z = tip i :=
    P.tip_eq fun n ↦ (hz.mem_open_iff (P.open_arm i n)).mp (P.tip_mem i n)
  cases x with
  | foot i => exact (P.foot_eq h).symm
  | tip i => exact (tip_case h).symm
  | test t => exact (P.test_eq h).symm
  | root =>
    cases y with
    | root => rfl
    | foot => exact P.foot_eq h.symm
    | test => exact P.test_eq h.symm
    | tip => exact tip_case h.symm
    | step i n =>
      exact False.elim ((h.mem_open_iff (P.open_arm i n)).mpr (P.step_mem i n))
  | step i n =>
    cases y with
    | root => exact False.elim ((h.mem_open_iff (P.open_arm i n)).mp (P.step_mem i n))
    | foot => exact P.foot_eq h.symm
    | test => exact P.test_eq h.symm
    | tip => exact tip_case h.symm
    | step j m =>
      have he : j = i ∧ n ≤ m := (h.mem_open_iff (P.open_arm i n)).mp (P.step_mem i n)
      have he' : i = j ∧ m ≤ n := (h.mem_open_iff (P.open_arm j m)).mpr (P.step_mem j m)
      exact congrArg₂ step he'.1 (le_antisymm he.2 he'.2)

private theorem generic {F : Set (Point P)} (hi : IsIrreducible F) (hc : IsClosed F)
    {p : Point P} (hp : p ∈ F) {V : Set (Point P)} (hv : IsOpen V) (hpv : p ∈ V)
    (h : ∀ x ∈ F, x ∈ V → SpecLE x p) : IsGenericPoint p F := by
  refine subset_antisymm (closure_minimal (singleton_subset_iff.mpr hp) hc) ?_
  intro y hy
  apply specLE_iff_forall_isOpen.mpr
  intro U ho hu
  obtain ⟨z, hz, hzu, hzv⟩ := hi.2 U V ho hv ⟨y, hy, hu⟩ ⟨p, hp, hpv⟩
  exact specLE_iff_forall_isOpen.mp (h z hz hzv) U ho hzu

private theorem exists_generic [QuasiSober T] {F : Set (Point P)}
    (hi : IsIrreducible F) (hc : IsClosed F) : ∃ p, IsGenericPoint p F := by
  by_cases ht : ∃ t, test t ∈ F
  · have hir : IsIrreducible ((test : T → Point P) ⁻¹' F) :=
      ⟨ht, hi.2.preimage P.test_openEmbedding⟩
    obtain ⟨t, h⟩ := QuasiSober.sober hir (hc.preimage P.test_openEmbedding.continuous)
    refine ⟨test t, P.generic hi hc h.mem P.test_openEmbedding.isOpen_range (mem_range_self t) ?_⟩
    rintro _ hx ⟨s, rfl⟩
    exact specLE_iff_specializes.mpr ((h.specializes hx).map P.test_openEmbedding.continuous)
  push Not at ht
  by_cases hq : ∃ i, tip i ∈ F
  · obtain ⟨i, hqi⟩ := hq
    refine ⟨tip i, P.generic hi hc hqi (P.open_arm i 0) (P.tip_mem i 0) ?_⟩
    intro x hx h
    cases x with
    | root | foot => exact False.elim h
    | tip j => exact (show j = i from h) ▸ specLE_refl _
    | test t => exact (ht t hx).elim
    | step j n =>
      have hj : j = i := h.1
      subst j
      exact specLE_iff_forall_isOpen.mpr fun _ ho hm ↦ ho.2.2.2.2 i n hm (P.tip_mem i n)
  push Not at hq
  by_cases hz : ∃ i n, step i n ∈ F
  · obtain ⟨i, n, hin⟩ := hz
    obtain ⟨k, hk⟩ := hc.isOpen_compl.2.2.2.1 i (hq i)
    have hfin : {m | step i m ∈ F}.Finite :=
      (finite_Iio k).subset fun m hm ↦ lt_of_not_ge fun hkm ↦
        hc.isOpen_compl.2.2.2.2 i k hk (And.intro rfl hkm) hm
    obtain ⟨m, hm, hmax⟩ := hfin.exists_maximal ⟨n, hin⟩
    refine ⟨step i m, P.generic hi hc hm (P.open_arm i m) (P.step_mem i m) ?_⟩
    intro x hx h
    cases x with
    | root | foot => exact False.elim h
    | test t => exact (ht t hx).elim
    | tip j => exact (hq j hx).elim
    | step j l =>
      have hj : j = i := h.1
      subst j
      have he : m = l := le_antisymm h.2 (hmax hx h.2)
      rw [he]
      exact specLE_refl _
  push Not at hz
  by_cases hd : ∃ i, foot i ∈ F
  · obtain ⟨i, hdi⟩ := hd
    refine ⟨foot i, P.generic hi hc hdi (P.open_branch i 0) (Or.inl rfl) ?_⟩
    rintro x hx (rfl | h)
    · exact specLE_refl _
    cases x with
    | root | foot => exact False.elim h
    | test t => exact (ht t hx).elim
    | tip j => exact (hq j hx).elim
    | step j n => exact (hz j n hx).elim
  push Not at hd
  have only_root : ∀ x ∈ F, x = root := by
    intro x hx
    cases x with
    | root => rfl
    | test t => exact (ht t hx).elim
    | tip j => exact (hq j hx).elim
    | step j n => exact (hz j n hx).elim
    | foot i => exact (hd i hx).elim
  obtain ⟨x, hx⟩ := hi.1
  refine ⟨x, P.generic hi hc hx isOpen_univ (mem_univ x) fun y hy _ ↦ ?_⟩
  rw [only_root y hy, only_root x hx]
  exact specLE_refl _

/-- A sober test space gives a sober incidence space. -/
theorem sober [SoberSpace T] : SoberSpace (Point P) where
  toT0Space := P.separated
  sober := P.exists_generic

/-- The given compact-intersection hypotheses yield coherence. -/
theorem coherent [SoberSpace T] [PrespectralSpace T] [QuasiSeparatedSpace T]
    (h₁ : ∀ i j, i ≠ j → ∀ n m, IsCompact (P.tail i n ∩ P.tail j m))
    (h₂ : ∀ i n, ∀ K : Set T, IsOpen K → IsCompact K → IsCompact (P.tail i n ∩ K)) :
    CoherentSpace (Point P) := by
  have := P.sober
  have := P.prespectral
  have := P.quasiSeparated h₁ h₂
  have := wellFilteredSpace_of_soberSpace (X := Point P)
  exact CoherentSpace.of_prespectral

private theorem spec_test {s t : T} :
    SpecLE (test s : Point P) (test t) ↔ SpecLE s t := by
  rw [specLE_iff_specializes, specLE_iff_specializes]
  exact P.test_openEmbedding.toIsInducing.specializes_iff

private theorem preimage_scott {U : Set (Point P)} (h : IsScottOpenSpec U) :
    IsScottOpenSpec (test ⁻¹' U) := by
  refine ⟨isSaturated_iff_forall_specLE.mpr ?_, fun D hn hd s hs hsu ↦ ?_⟩
  · exact fun _ hx _ hxy ↦ isSaturated_iff_forall_specLE.mp h.1 _ hx _ (P.spec_test.mpr hxy)
  have hdir : DirectedOn SpecLE ((test : T → Point P) '' D) := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨c, hc, hac, hbc⟩ := hd a ha b hb
    exact ⟨_, mem_image_of_mem _ hc, P.spec_test.mpr hac, P.spec_test.mpr hbc⟩
  have hlub : IsSpecLUB ((test : T → Point P) '' D) (test s) := by
    refine ⟨?_, fun y hy ↦ ?_⟩
    · rintro _ ⟨a, ha, rfl⟩
      exact P.spec_test.mpr (hs.1 a ha)
    obtain ⟨a, ha⟩ := hn
    obtain ⟨b, rfl⟩ := specLE_iff_forall_isOpen.mp (hy _ (mem_image_of_mem _ ha))
      _ P.test_openEmbedding.isOpen_range (mem_range_self a)
    exact P.spec_test.mpr (hs.2 b fun d hd ↦ P.spec_test.mp (hy _ (mem_image_of_mem _ hd)))
  obtain ⟨_, ⟨t, ht, rfl⟩, htu⟩ := h.2 _ (hn.image _) hdir _ hlub hsu
  exact ⟨t, ht, htu⟩

private theorem step_le (i : I) {n : ℕ} {x : Point P} (hx : x ∈ P.arm i n) :
    SpecLE (step i n) x :=
  specLE_iff_forall_isOpen.mpr fun _ ho hn ↦ ho.2.2.2.2 i n hn hx

private theorem upper_tip (i : I) :
    IsSpecLUB (range (step i : ℕ → Point P)) (tip i) := by
  refine ⟨?_, fun x hx ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact P.step_le i (P.tip_mem i n)
  have he : x = tip i := P.tip_eq fun n ↦
    specLE_iff_forall_isOpen.mp (hx _ (mem_range_self n)) _ (P.open_arm i n) (P.step_mem i n)
  rw [he]
  exact specLE_refl _

/-- Scott openness at a tip forces membership of a point on its chain. -/
theorem scott [SoberSpace T] [ScottTopologySpace T] : ScottTopologySpace (Point P) where
  isOpen_iff_isScottOpenSpec U := by
    have := P.sober
    have := wellFilteredSpace_of_soberSpace (X := Point P)
    refine ⟨WellFilteredSpace.isScottOpenSpec, fun h ↦ ?_⟩
    have up := isSaturated_iff_forall_specLE.mp h.1
    refine ⟨(ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr (P.preimage_scott h),
      fun hr x hx ↦ up _ hr x (specLE_iff_forall_isOpen.mpr fun _ ho hy ↦ ho.2.1 hy hx),
      fun i hi ↦ up _ hi _ (specLE_iff_forall_isOpen.mpr fun _ ho ↦ ho.2.2.1 i), ?_,
      fun i n hn x hx ↦ up _ hn _ (P.step_le i hx)⟩
    intro i hi
    have hd : DirectedOn SpecLE (range (step i : ℕ → Point P)) := by
      rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
      exact ⟨step i (max n m), mem_range_self _, P.step_le i (And.intro rfl (le_max_left _ _)),
        P.step_le i (And.intro rfl (le_max_right _ _))⟩
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ :=
      h.2 _ (range_nonempty _) hd _ (P.upper_tip i) hi
    exact ⟨n, hn⟩

/-- Incidence spaces over sober Scott spaces with a compact open basis
and the compact-intersection hypotheses. -/
theorem properties [SoberSpace T] [ScottTopologySpace T] [PrespectralSpace T]
    [QuasiSeparatedSpace T]
    (h₁ : ∀ i j, i ≠ j → ∀ n m, IsCompact (P.tail i n ∩ P.tail j m))
    (h₂ : ∀ i n, ∀ K : Set T, IsOpen K → IsCompact K → IsCompact (P.tail i n ∩ K)) :
    SoberSpace (Point P) ∧ ScottTopologySpace (Point P) ∧
      PrespectralSpace (Point P) ∧ CoherentSpace (Point P) :=
  ⟨P.sober, P.scott, P.prespectral, P.coherent h₁ h₂⟩

end TopologyByExample.ScottIncidence.Pattern
