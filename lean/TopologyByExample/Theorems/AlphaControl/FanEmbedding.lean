/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.Neighbourhood
public import TopologyByExample.Theorems.AlphaReflection

/-!
# Recognizing a pointed fan by its converging subsets

At a Fréchet–Urysohn point in a T₁ space, closure is determined by
the infinite subsets converging to that point. Thus in a subspace
which is discrete off one point we need only check convergence there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Control.Fans

variable {F X : Type*} [TopologicalSpace F] [TopologicalSpace X]
  [T1Space F] [T1Space X] [FrechetUrysohnSpace F] [FrechetUrysohnSpace X]

private theorem closure_iff {x : X} {D : Set X} (h : x ∉ D) :
    x ∈ closure D ↔ ∃ A ⊆ D, A.Infinite ∧ Converges x A := by
  have he : D \ (𝓝 x).ker = D := by
    rw [ker_nhds]
    exact Subset.antisymm sdiff_subset fun y hy ↦ ⟨hy, fun he ↦
      h ((show y = x from he) ▸ hy)⟩
  have hh := (hasConvergentOffKernel_iff_closure (x := x) (D := D)).symm
  rwa [HasConvergentOffKernel, he] at hh

private theorem closure_image_iff {e : F → X} (hi : Injective e) {A : Set F} {v : F}
    (hn : v ∉ A) (hc : ∀ B ⊆ A, Converges v B ↔ Converges (e v) (e '' B)) :
    v ∈ closure A ↔ e v ∈ closure (e '' A) := by
  have hn' : e v ∉ e '' A := mt hi.mem_set_image.mp hn
  rw [closure_iff hn, closure_iff hn']
  constructor
  · rintro ⟨B, hb, hinf, hl⟩
    exact ⟨e '' B, image_mono hb, hinf.image hi.injOn, (hc B hb).mp hl⟩
  rintro ⟨C, hs, hinf, hl⟩
  have he : e '' (e ⁻¹' C) = C := image_preimage_eq_of_subset
    (hs.trans (image_subset_range _ _))
  have hb : e ⁻¹' C ⊆ A := fun _ hz ↦ hi.mem_set_image.mp (hs hz)
  rw [← he] at hinf hl
  exact ⟨_, hb, Set.Infinite.of_image _ hinf, (hc _ hb).mpr hl⟩

/-- If the grids are discrete, the match of their convergence tests
at the vertices produces an actual topological embedding. -/
theorem vertex_embedding {v : F} {x : X} {s : ℕ × ℕ → F} {t : ℕ × ℕ → X}
    (hs : Injective s) (hv : v ∉ range s) (hcov : ∀ z ≠ v, z ∈ range s)
    (ho : ∀ z ≠ v, IsOpen ({z} : Set F)) (ht : Injective t)
    (hx : x ∉ range t) (hd : IsDiscrete (range t))
    (hc : ∀ A, Converges v (s '' A) ↔ Converges x (t '' A)) :
    ∃ e : F → X, IsEmbedding e ∧ e v = x ∧ ∀ a, e (s a) = t a := by
  let e := Function.extend s t (fun _ ↦ x)
  have hev : e v = x := extend_apply' _ _ v hv
  have hes (a) : e (s a) = t a := hs.extend_apply _ _ _
  have hne (a) : t a ≠ x := fun h ↦ hx ⟨a, h⟩
  have hi : Injective e := by
    intro z w h
    rcases eq_or_ne z v with rfl | hz
    · by_contra hn
      obtain ⟨a, rfl⟩ := hcov w (Ne.symm hn)
      exact hne a ((hes a).symm.trans (h.symm.trans hev))
    obtain ⟨a, rfl⟩ := hcov z hz
    rcases eq_or_ne w v with rfl | hw
    · exact (hne a ((hes a).symm.trans (h.trans hev))).elim
    obtain ⟨b, rfl⟩ := hcov w hw
    exact congrArg s (ht ((hes a).symm.trans (h.trans (hes b))))
  have hcl (A : Set F) (z : F) : z ∈ closure A ↔ e z ∈ closure (e '' A) := by
    by_cases hz : z ∈ A
    · exact iff_of_true (subset_closure hz) (subset_closure (mem_image_of_mem _ hz))
    by_cases h : z = v
    · subst z
      refine closure_image_iff hi hz fun B hb ↦ ?_
      have hB : B ⊆ range s := fun y hy ↦ hcov y fun he ↦ hz (he ▸ hb hy)
      have he := hc (s ⁻¹' B)
      rw [← show e ∘ s = t from funext hes, image_comp, image_preimage_eq_of_subset hB] at he
      rwa [hev]
    have hn : z ∉ closure A := by
      intro hm
      obtain ⟨_, rfl, ha⟩ := mem_closure_iff_nhds.mp hm _ ((ho z h).mem_nhds rfl)
      exact hz ha
    refine iff_of_false hn ?_
    intro hm
    obtain ⟨a, rfl⟩ := hcov z h
    rw [hes] at hm
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ (mem_range_self a)
    have ha : t a ∈ U := (he.symm.subset (mem_singleton _)).1
    obtain ⟨_, ⟨hy, hy'⟩, w, hw, rfl⟩ := mem_closure_iff_nhds.mp hm _
      (inter_mem (hu.mem_nhds ha) (isClosed_singleton.isOpen_compl.mem_nhds (hne a)))
    obtain ⟨b, rfl⟩ := hcov w (fun h ↦ hy' (h ▸ hev))
    have hh : e (s b) = t a := he.subset ⟨hy, (hes b).symm ▸ mem_range_self _⟩
    exact hz (hi (hh.trans (hes a).symm) ▸ hw)
  refine ⟨e, ⟨⟨TopologicalSpace.ext_iff.mpr fun U ↦ ?_⟩, hi⟩, hev, hes⟩
  rw [← isClosed_compl_iff, ← @isClosed_compl_iff F (TopologicalSpace.induced e _) U,
    isClosed_induced_iff',
    ← closure_subset_iff_isClosed, subset_def]
  simp only [hcl]

end TopologyByExample.Alpha.Control.Fans
