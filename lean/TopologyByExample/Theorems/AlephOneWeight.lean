/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlephOneSequences
public import TopologyByExample.Theorems.CoreCompactWeight
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Weight of coherent core-compact d-spaces of cardinality ℵ₁

We build a sequence of way-below neighbourhoods testing smaller and smaller
closed sets. Each step eliminates a Hausdorff layer, either by shrinking the
open set or by keeping only the limits of an ultrafilter carried by the layer.
The closed sets eventually stop losing points in the corresponding opens,
forcing a common point if the test family fails to be a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CoreWeight

variable {X : Type*} [TopologicalSpace X]

/-- A closed subset of the complement of U which no member of B containing
the smaller open L can avoid. W is a member of B containing L. -/
structure Stage (B : SmallBase X) (U : Set X) where
  /-- The inner open set. -/
  L : Set X
  /-- The outer open set. -/
  W : Set X
  /-- The remaining closed set. -/
  F : Set X
  /-- The smaller set is open. -/
  lop : IsOpen L
  /-- The larger set is from the test family. -/
  wb : W ∈ B.carrier
  /-- The remaining set is closed. -/
  fc : IsClosed F
  /-- The remaining set misses U. -/
  fs : F ⊆ Uᶜ
  /-- There is room to interpolate further open sets between L and U ∩ W. -/
  way : WayBelowOpen L (U ∩ W)
  /-- No member of the test family containing L can miss F. -/
  hits : ∀ O ∈ B.carrier, L ⊆ O → (F ∩ O).Nonempty

variable {B : SmallBase X} {U : Set X}

/-- A step discards the part of one layer in the intersection of F with W. -/
structure Step (a b : Stage B U) (A : Set X) : Prop where
  /-- The new outer open set is way below the preceding one. -/
  way : WayBelowOpen b.W a.W
  /-- The closed set can only shrink. -/
  dec : b.F ⊆ a.F
  /-- Every point of the current layer is now excluded. -/
  avoid : ∀ y ∈ A, y ∈ b.F → y ∉ b.W
  /-- If the closed set does not lose a point of W, keep L and F. -/
  drop : ((a.F ∩ a.W) \ b.F).Nonempty ∨ (b.L = a.L ∧ b.F = a.F)

/-- An open set not refined at one of its points yields a first stage. -/
theorem initial_stage [CoreCompactSpace X] (B : SmallBase X) (ho : IsOpen U)
    (x : X) (hx : x ∈ U) (bad : ¬ ∃ O ∈ B.carrier, x ∈ O ∧ O ⊆ U) :
    Nonempty (Stage B U) := by
  obtain ⟨L, hl, hxl, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hx
  have hu : univ ∈ B.carrier := by simpa using B.countable ∅ countable_empty
  refine ⟨⟨L, univ, Uᶜ, hl, hu, ho.isClosed_compl, subset_rfl,
    by simpa using hw, ?_⟩⟩
  intro O hO hlo
  obtain ⟨y, hy, hy'⟩ := not_subset.mp (show ¬ O ⊆ U from fun h ↦ bad ⟨O, hO, hlo hxl, h⟩)
  exact ⟨y, hy', hy⟩

end TopologyByExample.CoreWeight

namespace TopologyByExample.CoreWeight

variable {X : Type*} [TopologicalSpace X]

private theorem refine_open (B : SmallBase X) {V O : Set X} (hO : O ∈ B.carrier)
    (h : WayBelowOpen V O) :
    ∃ W ∈ B.carrier, V ⊆ W ∧ WayBelowOpen W O := by
  classical
  let D := {W ∈ B.carrier | WayBelowOpen W O}
  have hc : O ⊆ ⋃₀ D := by
    intro y hy
    obtain ⟨W, hw, hyw, hwo⟩ := B.shrink O hO y hy
    exact ⟨W, ⟨hw, hwo⟩, hyw⟩
  obtain ⟨E, he, hf, hv⟩ := h.2 D (fun W hw ↦ B.opened W hw.1) hc
  refine ⟨⋃₀ E, B.sUnion _ (fun _ h ↦ (he h).1) hf, hv, ?_⟩
  have hb := wayBelowOpen_biUnion (s := hf.toFinset)
    (V := fun W ↦ W) (U := fun _ ↦ O)
    (fun _ hw ↦ (he (hf.mem_toFinset.mp hw)).2)
  apply hb.mono _ (iUnion₂_subset fun _ _ ↦ subset_rfl)
  rintro y ⟨W, hw, hy⟩
  exact mem_iUnion₂.mpr ⟨W, hf.mem_toFinset.mpr hw, hy⟩

variable [CoreCompactSpace X] {B : SmallBase X} {U : Set X}

/-- Step past one Hausdorff layer by shrinking either the outer open set
or the closed set, while keeping room for further steps. -/
theorem next_step (ho : IsOpen U) (A : Set X) (ha : T2Space A)
    (s : Stage B U) : ∃ t : Stage B U, Step s t A := by
  have hopen := ho.inter (B.opened _ s.wb)
  obtain ⟨T, ht, hlt, htw⟩ := CoreCompactSpace.interpolate hopen s.way
  by_cases hhit : ∀ O ∈ B.carrier, T ⊆ O → (s.F ∩ A ∩ O).Nonempty
  · obtain ⟨K, hk, hks, hka, hmeet⟩ := thin_layer B s.fc ha hhit
    obtain ⟨L, hl, htl, hlw⟩ := CoreCompactSpace.interpolate hopen htw
    obtain ⟨S, _, hls, hsw⟩ := CoreCompactSpace.interpolate hopen hlw
    let O := s.W ∩ (closure (K ∩ A))ᶜ
    have hO : O ∈ B.carrier := B.inter s.wb (B.countable _ hka.countable)
    have hsub : U ∩ s.W ⊆ O := by
      have hcl : closure (K ∩ A) ⊆ s.F := closure_minimal (inter_subset_left.trans hks) s.fc
      exact fun _ hy ↦ ⟨hy.2, fun h ↦ s.fs (hcl h) hy.1⟩
    obtain ⟨W, hw, hsw', hwo⟩ := refine_open B hO (hsw.mono subset_rfl hsub)
    have hh (V : Set X) (hv : V ∈ B.carrier) (hlv : L ⊆ V) : (K ∩ V).Nonempty := by
      obtain ⟨Z, hz, htz, hzv⟩ := refine_open B hv (htl.mono subset_rfl hlv)
      exact hmeet Z hz htz V hzv
    have hway := hls.mono subset_rfl (subset_inter (hsw.1.trans inter_subset_left) hsw')
    refine ⟨⟨L, W, K, hl, hw, hk, hks.trans s.fs, hway, hh⟩, hwo.mono subset_rfl
      inter_subset_left, hks, ?_, Or.inl ?_⟩
    · intro y hy hyk hyw
      exact (hwo.1 hyw).2 (subset_closure ⟨hyk, hy⟩)
    obtain ⟨y, ⟨hy, hya⟩, hy'⟩ := hhit O hO (htw.1.trans hsub)
    exact ⟨y, ⟨hy, hy'.1⟩, fun h ↦ hy'.2 (subset_closure ⟨h, hya⟩)⟩
  push Not at hhit
  obtain ⟨O, hO, hto, hmiss⟩ := hhit
  obtain ⟨S, _, hls, hst⟩ := CoreCompactSpace.interpolate ht hlt
  have hsub := subset_inter hto (htw.1.trans inter_subset_right)
  obtain ⟨W, hw, hsw, hwo⟩ := refine_open B (B.inter hO s.wb) (hst.mono subset_rfl hsub)
  have hway := hls.mono subset_rfl
    (subset_inter ((hst.1.trans htw.1).trans inter_subset_left) hsw)
  refine ⟨⟨s.L, W, s.F, s.lop, hw, s.fc, s.fs, hway, s.hits⟩, hwo.mono subset_rfl
    inter_subset_right, subset_rfl, ?_, Or.inr ⟨rfl, rfl⟩⟩
  intro y hy hyf hyw
  have h : y ∈ s.F ∩ A ∩ O := ⟨⟨hyf, hy⟩, (hwo.1 hyw).1⟩
  rw [hmiss] at h
  exact h

end TopologyByExample.CoreWeight

namespace TopologyByExample.CoreWeight

variable {X : Type*} [TopologicalSpace X] {B : SmallBase X} {U : Set X}

/-- There is no infinite sequence of stages eliminating a cover of the space. -/
theorem stages_impossible [CoherentSpace X] [DSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (A : ℕ → Set X) (ha : ∀ x, ∃ n, x ∈ A n)
    (s : ℕ → Stage B U) (hs : ∀ n, Step (s n) (s (n + 1)) (A n)) : False := by
  have hw : Antitone (fun n ↦ (s n).W) := antitone_nat_of_succ_le fun n ↦ (hs n).way.1
  have hf : Antitone (fun n ↦ (s n).F) := antitone_nat_of_succ_le fun n ↦ (hs n).dec
  have hempty : ¬ ∃ x, ∀ n, x ∈ (s n).W ∩ (s n).F := by
    rintro ⟨x, hx⟩
    obtain ⟨n, hn⟩ := ha x
    exact (hs n).avoid x hn (hx (n + 1)).2 (hx (n + 1)).1
  obtain ⟨N, hN⟩ := SequenceLimits.eventual_stability hsize (fun n ↦ (s n).W)
    (fun n ↦ B.opened _ (s n).wb) (fun n ↦ (hs n).way)
    (fun n ↦ (s n).F) (fun n ↦ (s n).fc) hf hempty
  have stable (m : ℕ) (hm : N ≤ m) : (s m).L = (s N).L ∧ (s m).F = (s N).F := by
    induction m, hm using Nat.le_induction with
    | base => exact ⟨rfl, rfl⟩
    | succ n hn ih =>
      rcases (hs n).drop with ⟨x, ⟨hxf, hxw⟩, hx⟩ | ⟨hl, he⟩
      · exact (hx (hN n hn ⟨hxw, hxf⟩)).elim
      exact ⟨hl.trans ih.1, he.trans ih.2⟩
  have hsub : (s N).L ⊆ ⋂ n, (s n).W := by
    refine subset_iInter fun n ↦ ?_
    rw [← (stable (max n N) (le_max_right ..)).1]
    exact (s _).way.1.trans (inter_subset_right.trans (hw (le_max_left ..)))
  obtain ⟨p, hpf, hpw⟩ := (s N).hits _ (B.iInter _ fun n ↦ (s n).wb)
    (interior_maximal hsub (s N).lop)
  refine hempty ⟨p, fun n ↦ ⟨mem_iInter.mp (interior_subset hpw) n, ?_⟩⟩
  exact hf (le_max_left n N) (show p ∈ (s (max n N)).F by
    rwa [(stable (max n N) (le_max_right ..)).2])

variable [CoreCompactSpace X] [CoherentSpace X] [DSpace X]

/-- A countable cover by Hausdorff subspaces suffices for the weight bound. -/
theorem weight_of_hausdorff_layers (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (A : ℕ → Set X) (ht : ∀ n, T2Space (A n)) (ha : ∀ x, ∃ n, x ∈ A n) :
    WeightAtMostContinuum X := by
  obtain ⟨B⟩ := SmallBase.exists_of_core (X := X) (hsize.le.trans Cardinal.aleph_one_le_continuum)
  apply B.weight
  intro U ho x hx
  by_contra bad
  obtain ⟨start⟩ := initial_stage B ho x hx bad
  choose advance hstep using fun n (s : Stage B U) ↦ next_step ho (A n) (ht n) s
  let s : ℕ → Stage B U := Nat.rec start advance
  exact stages_impossible hsize A ha s (fun n ↦ hstep n (s n))

/-- A countable-dimensional coherent core-compact d-space of cardinality
ℵ₁ has weight at most the continuum. -/
theorem weight_of_countableDimensional [CountableDimensionalSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1) : WeightAtMostContinuum X := by
  have : T0Space X := DSpace.t0
  obtain ⟨A, ht, ha⟩ := hausdorff_layers (X := X)
  exact weight_of_hausdorff_layers hsize A ht ha

end TopologyByExample.CoreWeight
