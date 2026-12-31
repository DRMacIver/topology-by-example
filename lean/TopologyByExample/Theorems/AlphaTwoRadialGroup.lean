/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.SparseTwin021

/-!
# Fréchet–Urysohn or P-space for a radial group

In a radial space, a countable family of neighbourhoods separating a
point from a set makes that set sequentially approach the point when
it approaches it at all. Applying this twice to suitable translates
gives a dichotomy in topological groups.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.RadialGroup

universe u

variable {X : Type u} [TopologicalSpace X] [RadialSpace X]

/-- A countable family of neighbourhoods separating x from A makes the
closure of A at x detectable by a sequence. -/
theorem sequence {A : Set X} {x : X} (hx : x ∈ closure A)
    (V : ℕ → Set X) (hv : ∀ n, V n ∈ 𝓝 x) (ha : ∀ y ∈ A, ∃ n, y ∉ V n) :
    x ∈ seqClosure A := by
  obtain ⟨S, _, _, _, hs, ht⟩ := RadialSpace.out A x hx
  choose b hb using fun n ↦ eventually_atTop.mp (ht (hv n))
  let f : ℕ → S := Nat.rec (b 0) fun n s ↦ max s (b n)
  have hm : Monotone f := monotone_nat_of_le_succ fun _ ↦ le_max_left _ _
  have hf : Tendsto f atTop atTop := by
    refine tendsto_atTop.mpr fun s ↦ ?_
    obtain ⟨n, hn⟩ := ha s (hs s.property)
    have hsn : s < b n := lt_of_not_ge fun h ↦ hn (hb n s h)
    have hbf : b n ≤ f (n + 1) := le_max_right _ _
    exact (eventually_ge_atTop (n + 1)).mono fun _ h ↦ hsn.le.trans (hbf.trans (hm h))
  exact ⟨Subtype.val ∘ f, fun n ↦ hs (f n).property, ht.comp hf⟩

private theorem separated [RegularSpace X] (h : ¬ PSpace X) :
    ∃ (x : X) (y : ℕ → X) (V : ℕ → Set X), Tendsto y atTop (𝓝 x) ∧
      ∀ n, V n ∈ 𝓝 x ∧ IsClosed (V n) ∧ y n ∉ V n := by
  have bad : ∃ D : Set X, IsGδ D ∧ ¬ IsOpen D := by
    by_contra! hn
    exact h ⟨hn⟩
  obtain ⟨D, hd, ho⟩ := bad
  rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed] at ho
  obtain ⟨x, hx, hxd⟩ := not_subset.mp ho
  obtain ⟨U, hu, rfl⟩ := hd.eq_iInter_nat
  have hu' (n) : U n ∈ 𝓝 x := (hu n).mem_nhds (mem_iInter.mp (not_not.mp hxd) n)
  obtain ⟨y, hy, ht⟩ := sequence hx U hu' fun z hz ↦
    not_forall.mp (fun hall ↦ hz (mem_iInter.mpr hall))
  have ex (n) : ∃ V ∈ 𝓝 x, IsClosed V ∧ y n ∉ V := by
    obtain ⟨i, hi⟩ := not_forall.mp (fun hall ↦ hy n (mem_iInter.mpr hall))
    obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hu' i)
    exact ⟨V, hv, hc, fun h ↦ hi (hs h)⟩
  choose V hv hc hn using ex
  exact ⟨x, y, V, ht, fun n ↦ ⟨hv n, hc n, hn n⟩⟩

/-- Every radial group is either a P-space or Fréchet–Urysohn. -/
theorem frechet [AdmitsTopologicalGroupStructure X] (h : ¬ PSpace X) :
    FrechetUrysohnSpace X := by
  have : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  obtain ⟨x, y, V, ht, hv⟩ := separated h
  constructor
  intro A p hp
  let f (n : ℕ) (a : X) := y n * p⁻¹ * a
  let B (n : ℕ) := (f n '' A) \ V n
  have hb (n) : y n ∈ closure (⋃ i, B i) := by
    have hc : Continuous (f n) := continuous_const.mul continuous_id
    have he : f n p = y n := by simp [f, mul_assoc]
    have hm : y n ∈ closure (f n '' A) := he ▸ mem_closure_image hc.continuousAt hp
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨z, ⟨hz, hn⟩, h'⟩ := mem_closure_iff_nhds.mp hm _
      (inter_mem hw ((hv n).2.1.isOpen_compl.mem_nhds (hv n).2.2))
    exact ⟨z, hz, mem_iUnion.mpr ⟨n, h', hn⟩⟩
  have hx := isClosed_closure.mem_of_tendsto ht (Eventually.of_forall hb)
  have hsep : ∀ z ∈ ⋃ i, B i, ∃ i, z ∉ V i := by
    intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact ⟨i, hi.2⟩
  obtain ⟨z, hz, hu⟩ := sequence hx V (fun i ↦ (hv i).1) hsep
  choose i hi using fun j ↦ mem_iUnion.mp (hz j)
  have htop : Tendsto i atTop atTop := by
    refine tendsto_atTop.mpr fun n ↦ ?_
    have he : ∀ᶠ j in atTop, ∀ k < n, z j ∈ V k :=
      (eventually_all_finite (finite_Iio n)).mpr fun k _ ↦ hu ((hv k).1)
    exact he.mono fun j hj ↦ le_of_not_gt fun hlt ↦ (hi j).2 (hj (i j) hlt)
  refine ⟨fun j ↦ p * (y (i j))⁻¹ * z j, ?_, ?_⟩
  · intro j
    obtain ⟨a, ha, he⟩ := (hi j).1
    change p * (y (i j))⁻¹ * z j ∈ A
    rw [← he]
    simpa [f, mul_assoc] using ha
  simpa [comp_def, mul_assoc] using
    ((tendsto_const_nhds (x := p)).mul (ht.comp htop).inv).mul hu

end TopologyByExample.Alpha.RadialGroup
