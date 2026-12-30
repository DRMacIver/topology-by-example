/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Compact

/-!
# Nonconstant continuous maps compare the two ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} [TopologicalSpace K] {p : Ultrafilter ℕ} {a : ℕ → K}
variable {L : Type} [TopologicalSpace L] {q : Ultrafilter ℕ} {b : ℕ → L}
variable {f : Space p a → Space q b}

/-- A nonconstant continuous map hits every nonempty open set. For an open
set disjoint from the image, enlarge it in two incompatible ways. -/
theorem large [T2Space L] (hf : Continuous f) (hn : ∃ x y, f x ≠ f y)
    {V : Set (Space q b)} (hv : IsOpen V) (hne : V.Nonempty) :
    (f ∘ mark p a) ⁻¹' V ∈ p := by
  obtain ⟨x, y, hxy⟩ := hn
  have hp (z : Space p a) (U : Set (ℕ × L)) (hu : IsOpen U) (hz : val (f z) ∈ U) :
      (f ∘ mark p a) ⁻¹' (V ∪ val ⁻¹' U) ∈ p := by
    have hw : IsOpen (V ∪ val ⁻¹' U) := by
      rw [open_iff, preimage_union]
      exact ⟨(open_iff.mp hv).1.union hu, fun _ ↦ mem_of_superset
        ((open_iff.mp hv).2 hne) (preimage_mono subset_union_left)⟩
    exact (open_iff.mp (hw.preimage hf)).2 ⟨z, Or.inr hz⟩
  have hne' : val (f x) ≠ val (f y) := fun h ↦ hxy (congrArg (put q b) h)
  obtain ⟨U, W, hu, hw, hx, hy, hd⟩ := t2_separation hne'
  refine mem_of_superset (inter_mem (hp x U hu hx) (hp y W hw hy)) fun n h ↦ ?_
  exact h.1.elim id fun hi ↦ h.2.elim id fun hj ↦ (disjoint_left.mp hd hi hj).elim

theorem dense_image [T2Space L] (hf : Continuous f) (hn : ∃ x y, f x ≠ f y) : Dense (range f) := by
  refine dense_iff_inter_open.mpr fun _ hv hne ↦ ?_
  obtain ⟨n, h⟩ := Ultrafilter.nonempty_of_mem (large hf hn hv hne)
  exact ⟨_, h, mem_range_self _⟩

/-- The rows of the images of the marks witness the Rudin–Keisler reduction. -/
theorem push [T2Space L] (hf : Continuous f) (hn : ∃ x y, f x ≠ f y) :
    p.map (row ∘ f ∘ mark p a) = q := by
  apply Ultrafilter.eq_of_le
  intro A hA
  obtain ⟨n, hn'⟩ := Ultrafilter.nonempty_of_mem (show A ∈ q from hA)
  exact large hf hn (open_rows hA) ⟨mark q b n, hn'⟩

theorem of_old (ho : Continuous (val ∘ f ∘ put p a))
    (h : ∀ V, IsOpen V → V.Nonempty → (f ∘ mark p a) ⁻¹' V ∈ p) : Continuous f := by
  refine continuous_def.mpr fun V hv ↦ open_iff.mpr ⟨?_, fun hn ↦ h V hv (hn.image f |>.mono ?_)⟩
  · exact (open_iff.mp hv).1.preimage ho
  · exact image_preimage_subset _ _

/-- A map of ultrafilters gives a continuous map by collapsing entire rows to marks. -/
theorem comparison [T2Space L] (hq : (q : Filter ℕ) ≤ cofinite) :
    (∃ f : Space p a → Space q b, Continuous f ∧ ∃ x y, f x ≠ f y) ↔
    ∃ g : ℕ → ℕ, p.map g = q := by
  refine ⟨fun ⟨f, hf, hn⟩ ↦ ⟨_, push hf hn⟩, ?_⟩
  rintro ⟨g, hg⟩
  let f : Space p a → Space q b := mark q b ∘ g ∘ row
  refine ⟨f, of_old ?_ ?_, ?_⟩
  · exact (continuous_of_discreteTopology (f := val ∘ mark q b ∘ g)).comp continuous_fst
  · intro V hv hne
    have h : mark q b ⁻¹' V ∈ p.map g := by rw [hg]; exact (open_iff.mp hv).2 hne
    exact Ultrafilter.mem_map.mp h
  · have h : ({g 0}ᶜ : Set ℕ) ∈ p.map g := by
      rw [hg]
      exact hq (finite_singleton _).compl_mem_cofinite
    obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem (Ultrafilter.mem_map.mp h)
    exact ⟨mark p a n, mark p a 0, fun he ↦ hn (congrArg row he)⟩

end

end TopologyByExample.SectionSum
