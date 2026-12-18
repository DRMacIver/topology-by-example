/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle007
import all TopologyByExample.Spaces.LeafBundle007
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.Paracompact

/-!
# Covering and convergence in the Khalimsky fan

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.KhalimskyFan

/-- The whole fan is the basic neighbourhood with all thresholds zero. -/
theorem pathConnected : PathPreconnectedSpace KhalimskyFan := by
  have hu : topNbhd (fun _ ↦ 0) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | top => exact .inl rfl
    | ray i n => exact .inr ⟨i, n, rfl, by simp⟩
  exact pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace.mpr
    (.inr (pathConnectedSpace_iff_univ.mpr (hu ▸ isPathConnected_topNbhd _)))

private def basic (i n : ℕ) : Set KhalimskyFan :=
  if n % 2 = 0 then {ray i n} else oddNbhd i n

private theorem basic_open (i n : ℕ) : IsOpen (basic i n) ∧ ray i n ∈ basic i n := by
  unfold basic
  split
  · exact ⟨isOpen_singleton_even i n (by assumption), rfl⟩
  exact ⟨isOpen_oddNbhd i n (by omega), .inr (.inl rfl)⟩

private theorem minimal {U : Set KhalimskyFan} {i n : ℕ} (ho : IsOpen U) (hx : ray i n ∈ U) :
    basic i n ⊆ U := by
  unfold basic
  split
  · exact singleton_subset_iff.mpr hx
  obtain ⟨hl, hr⟩ := ho.1 i n (by omega) hx
  rintro _ (rfl | rfl | rfl)
  · exact hl
  · exact hx
  exact hr

private theorem bound {i n : ℕ} {x : KhalimskyFan} (h : x ∈ basic i n) :
    ∃ m ≤ n + 1, x = ray i m := by
  unfold basic at h
  split at h
  · exact ⟨n, by omega, h⟩
  rcases h with rfl | rfl | rfl
  · exact ⟨_, by omega, rfl⟩
  · exact ⟨_, by omega, rfl⟩
  exact ⟨_, by omega, rfl⟩

/-- Keep an apex member and refine only the finite initial segments of the rays. -/
theorem paracompact : ParacompactSpace KhalimskyFan := by
  constructor
  intro α U ho hc
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ top : top ∈ ⋃ i, U i)
  choose N hn using (ho a).2 ha
  let V : Option (ℕ × ℕ) → Set KhalimskyFan
    | none => U a
    | some (i, n) => if n < N i then basic i n else ∅
  refine ⟨_, V, ?_, eq_univ_of_forall fun x ↦ ?_, ?_, ?_⟩
  · rintro (_ | ⟨i, n⟩)
    · exact ho a
    dsimp [V]
    split
    · exact (basic_open _ _).1
    exact isOpen_empty
  · cases x with
    | top => exact mem_iUnion.mpr ⟨none, ha⟩
    | ray i n =>
      by_cases h : n < N i
      · exact mem_iUnion.mpr ⟨some (i, n), by simpa [V, h] using (basic_open i n).2⟩
      exact mem_iUnion.mpr ⟨none, hn i n (by omega)⟩
  · intro x
    cases x with
    | top =>
      let f i := N i + 1
      refine ⟨topNbhd f, (isOpen_topNbhd f).mem_nhds (.inl rfl),
        (finite_singleton none).subset ?_⟩
      rintro (_ | ⟨i, n⟩) ⟨y, hy, ht⟩
      · exact rfl
      dsimp [V] at hy
      split at hy
      · obtain ⟨m, hm, rfl⟩ := bound hy
        simp [topNbhd, f] at ht
        omega
      exact hy.elim
    | ray i n =>
      let R := {x | ∃ m, x = ray i m}
      have hr : IsOpen R := by
        constructor
        · rintro j m _ ⟨k, heq⟩
          obtain ⟨rfl, rfl⟩ := ray.inj heq
          exact ⟨⟨_, rfl⟩, ⟨_, rfl⟩⟩
        · simp [R]
      refine ⟨R, hr.mem_nhds ⟨n, rfl⟩,
        (((finite_Iio (N i)).image fun m ↦ some (i, m)).insert none).subset ?_⟩
      rintro (_ | ⟨j, m⟩) ⟨y, hy, k, rfl⟩
      · exact .inl rfl
      dsimp [V] at hy
      split at hy
      next h =>
        obtain ⟨l, _, heq⟩ := bound hy
        obtain ⟨rfl, rfl⟩ := ray.inj heq
        exact .inr ⟨m, h, rfl⟩
      exact hy.elim
  rintro (_ | ⟨i, n⟩)
  · exact ⟨a, Subset.rfl⟩
  obtain ⟨b, hb⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ (ray i n) : ray i n ∈ ⋃ j, U j)
  refine ⟨b, ?_⟩
  dsimp [V]
  split
  · exact minimal (ho b) hb
  exact empty_subset _

/-- Two adjacent odd points are closed but have a common even neighbour. -/
theorem not_normal : ¬ NormalSpace KhalimskyFan := by
  have closed (n : ℕ) (hn : n % 2 = 1) : IsClosed ({ray 0 n} : Set KhalimskyFan) := by
    refine isOpen_compl_iff.mp ⟨?_, fun _ i ↦ ⟨n + 1, fun m hm ↦ ?_⟩⟩
    · intro i k hk _
      simp
      omega
    simp
    omega
  intro hn
  obtain ⟨U, V, hu, hv, hs, ht, hd⟩ := normal_separation
    (closed 1 rfl) (closed 3 rfl) (by simp)
  exact disjoint_left.mp hd (hu.1 0 1 rfl (hs rfl)).2 (hv.1 0 3 rfl (ht rfl)).1

/-- At the apex every accumulating set missing the apex is unbounded on some ray. -/
theorem frechet : FrechetUrysohnSpace KhalimskyFan := by
  constructor
  rintro S (_ | ⟨i, n⟩) h
  · by_cases ht : top ∈ S
    · exact subset_seqClosure ht
    have claim : ∃ i, ∀ k : ℕ, ∃ m ≥ k, ray i m ∈ S := by
      by_contra! hh
      choose N hn using hh
      obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp h _ (isOpen_topNbhd N) (.inl rfl)
      rcases hy with rfl | ⟨i, m, rfl, hm⟩
      · exact ht hys
      exact hn i m (by omega) hys
    obtain ⟨i, hi⟩ := claim
    choose m hm hs using hi
    refine ⟨fun k ↦ ray i (m k), hs, tendsto_nhds.mpr ?_⟩
    intro U hu ht
    obtain ⟨N, hn⟩ := hu.2 ht i
    exact (eventually_ge_atTop N).mono fun k hk ↦ hn _ (hk.trans (hm k))
  obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp h _ (basic_open i n).1 (basic_open i n).2
  exact ⟨fun _ ↦ y, fun _ ↦ hys, tendsto_nhds.mpr fun U hu hx ↦
    Eventually.of_forall fun _ ↦ minimal hu hx hy⟩

private theorem finite_off_top {K : Set KhalimskyFan} (hk : IsCompact K)
    (ht : top ∉ K) : K.Finite := by
  let V (p : ℕ × ℕ) := basic p.1 p.2
  have cov : K ⊆ ⋃ p, V p := by
    rintro (_ | ⟨i, n⟩) hx
    · exact (ht hx).elim
    exact mem_iUnion.mpr ⟨(i, n), (basic_open i n).2⟩
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover V (fun p ↦ (basic_open _ _).1) cov
  refine (F.finite_toSet.biUnion
    (fun p _ ↦ ?_ : ∀ p ∈ (F : Set (ℕ × ℕ)), (V p).Finite)).subset hf
  dsimp [V, basic, oddNbhd]
  split <;> simp

/-- Intersections of compact sets are compact even without saturation. -/
theorem coherent : CoherentSpace KhalimskyFan := by
  constructor
  intro K L hk _ hl _
  by_cases ht : top ∈ K ∩ L
  · refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
    obtain ⟨a, ha⟩ := mem_iUnion.mp (hc ht)
    have hs : ((K ∩ L) \ U a).Finite :=
      (finite_off_top (hk.diff (ho a)) (fun h ↦ h.2 ha)).subset
        (fun _ h ↦ ⟨h.1.1, h.2⟩)
    obtain ⟨F, hf⟩ := hs.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
    classical
    refine ⟨insert a F, fun x hx ↦ ?_⟩
    by_cases h : x ∈ U a
    · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self _ _, h⟩
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp (hf ⟨hx, h⟩)
    exact mem_iUnion₂.mpr ⟨b, Finset.mem_insert_of_mem hb, hxb⟩
  by_cases h : top ∈ K
  · exact ((finite_off_top hl (fun h' ↦ ht ⟨h, h'⟩)).subset inter_subset_right).isCompact
  exact ((finite_off_top hk h).subset inter_subset_left).isCompact

end TopologyByExample.KhalimskyFan
