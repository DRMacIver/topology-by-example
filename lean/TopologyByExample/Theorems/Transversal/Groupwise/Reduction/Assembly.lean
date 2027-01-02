/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Branches
public import TopologyByExample.Theorems.Transversal.Apex
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A single topology encoding convergence at many points

On each almost disjoint copy of ℕ prescribe the sets
converging to a fixed point in one of the given topologies. All
prescriptions now converge to zero. Reading back one branch gives a
test for convergence. Tests for a finite set of branches suffice for
sets supported on their union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Reduction.Branches

open CardinalCharacteristics

variable {I : Type} (B : Branches I) (T : I → TopologicalSpace ℕ) (a : ℕ)

/-- The copies of sets converging to the designated point. -/
def prescribed (S : Set ℕ) : Prop :=
  ∃ i A, @Converges ℕ (T i) a A ∧ S = B.code i '' A

/-- Give all prescribed sets a common limit. -/
@[instance_reducible] def top : TopologicalSpace ℕ := Apex.top 0 (B.prescribed T a)

/-- Read off the point of one branch and map its complement to the limit. -/
noncomputable def read (a : ℕ) (i : I) : ℕ → ℕ :=
  extend (B.code i) id (fun _ ↦ a)

theorem read_code (i : I) (n : ℕ) : B.read a i (B.code i n) = n :=
  (B.inj i).extend_apply _ _ n

theorem read_other (i : I) {n : ℕ} (hn : n ∉ range (B.code i)) : B.read a i n = a :=
  extend_apply' _ _ _ hn

/-- Induce the topology of a single branch on all of ℕ. -/
@[instance_reducible] noncomputable def test (i : I) : TopologicalSpace ℕ :=
  induced (B.read a i) (T i)

private theorem open_test (i : I) {U : Set ℕ} (hu : U ∈ @nhds ℕ (T i) a) :
    @IsOpen ℕ (B.top T a) (B.read a i ⁻¹' U) := by
  have ha : a ∈ U := @mem_of_mem_nhds _ (T i) _ _ hu
  rintro _ _ ⟨j, A, hA, rfl⟩
  by_cases he : j = i
  · subst j
    refine ((hA U hu).image (B.code i)).subset ?_
    rintro _ ⟨⟨m, hm, rfl⟩, hn⟩
    exact ⟨m, ⟨hm, fun h ↦ hn (by rwa [mem_preimage, B.read_code])⟩, rfl⟩
  refine (B.small j i he).subset fun m hm ↦ ⟨image_subset_range _ _ hm.1, ?_⟩
  by_contra hn
  exact hm.2 (by rwa [mem_preimage, B.read_other a i hn])

/-- Each induced topology tests a necessary condition for convergence. -/
theorem converges_test (i : I) {S : Set ℕ} (h : @Converges ℕ (B.top T a) 0 S) :
    @Converges ℕ (B.test T a i) 0 S := by
  intro U hu
  rw [test, nhds_induced (T := T i), B.read_other a i (B.zero i)] at hu
  obtain ⟨V, hv, hs⟩ := mem_comap.mp hu
  let := B.top T a
  have hm : 0 ∈ B.read a i ⁻¹' V := by
    rw [mem_preimage, B.read_other a i (B.zero i)]
    exact @mem_of_mem_nhds _ (T i) _ _ hv
  exact (h _ ((B.open_test T a i hv).mem_nhds hm)).subset (sdiff_subset_sdiff_right hs)

/-- On its own branch this test recovers the original convergence. -/
theorem converges_preimage (i : I) {S : Set ℕ} (h : @Converges ℕ (B.test T a i) 0 S) :
    @Converges ℕ (T i) a (B.code i ⁻¹' S) := by
  intro U hu
  have hr : B.read a i ⁻¹' U ∈ @nhds ℕ (B.test T a i) 0 := by
    rw [test, nhds_induced (T := T i), B.read_other a i (B.zero i)]
    exact preimage_mem_comap hu
  exact ((h _ hr).preimage (B.inj i).injOn).subset fun _ hx ↦
    ⟨hx.1, fun hm ↦ hx.2 (by rwa [mem_preimage, B.read_code] at hm)⟩

/-- The inclusion of one branch preserves and reflects convergence
of sets to the designated points. -/
theorem converges_code_iff (i : I) (A : Set ℕ) :
    @Converges ℕ (B.top T a) 0 (B.code i '' A) ↔ @Converges ℕ (T i) a A := by
  refine ⟨fun h ↦ ?_, fun h ↦ Apex.converges 0 (B.prescribed T a) ⟨i, A, h, rfl⟩⟩
  simpa only [preimage_image_eq _ (B.inj i)] using
    B.converges_preimage T a i (B.converges_test T a i h)

/-- On a finite union of branches the corresponding tests suffice. -/
theorem converges_finite {F : Set I} (hf : F.Finite) {S : Set ℕ}
    (h : ∀ i ∈ F, @Converges ℕ (B.test T a i) 0 S) :
    @Converges ℕ (B.top T a) 0 (S ∩ ⋃ i ∈ F, range (B.code i)) := by
  have he (i) (hi : i ∈ F) : @Converges ℕ (B.top T a) 0 (S ∩ range (B.code i)) :=
    Apex.converges 0 (B.prescribed T a) ⟨i, _, B.converges_preimage T a i (h i hi),
      image_preimage_eq_inter_range.symm⟩
  intro U hu
  refine (hf.biUnion fun i hi ↦ he i hi U hu).subset fun _ hx ↦ ?_
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp hx.1.2
  exact mem_iUnion₂.mpr ⟨i, hi, ⟨hx.1.1, hm⟩, hx.2⟩

end TopologyByExample.Alpha.Transversal.Reduction.Branches
