/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# Syndetic return times and fixed points

In any nonempty compact flow of the integers there is a point whose return times
to each neighborhood are syndetic. Indeed each orbit in a minimal closed invariant
set meets the neighborhood, so finitely many translates cover the minimal set.

For a group acting continuously, each difference of two return times supplies
a power of the chosen element that sends some point of the neighborhood back
into it. Density of these powers forces every group element to fix the point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.Glasner

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [Nonempty X]

/-- Every continuous integer action on a nonempty compact space has a point
with syndetic returns. -/
theorem exists_syndetic_point (T : ℤ → X → X) (hc : ∀ n, Continuous (T n))
    (hz : ∀ x, T 0 x = x) (ha : ∀ m n x, T m (T n x) = T (m + n) x) :
    ∃ y : X, ∀ V : Set X, IsOpen V → y ∈ V →
      ∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, T (n - f) y ∈ V := by
  let S := {K : Set X | IsClosed K ∧ K.Nonempty ∧ ∀ n, MapsTo (T n) K K}
  have chain (c : Set (Set X)) (hs : c ⊆ S) (h : IsChain (· ⊆ ·) c) (hne : c.Nonempty) :
      ∃ L ∈ S, ∀ K ∈ c, L ⊆ K := by
    have := hne.to_subtype
    have hcl : ∀ K ∈ c, IsClosed K := fun _ hk ↦ (hs hk).1
    have hdesc : IsChain (· ⊇ ·) c := h.symm
    have hne' : (⋂₀ c).Nonempty :=
      IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed hdesc.directedOn
        (fun _ hk ↦ (hs hk).2.1) (fun _ hk ↦ (hcl _ hk).isCompact) hcl
    refine ⟨⋂₀ c, ⟨isClosed_sInter hcl, hne', ?_⟩, fun _ hk ↦ sInter_subset_of_mem hk⟩
    exact fun n _ hx ↦ mem_sInter.mpr fun _ hk ↦
      (hs hk).2.2 n (mem_sInter.mp hx _ hk)
  obtain ⟨K, _, ⟨hK, hne, hT⟩, hmin⟩ := zorn_superset_nonempty S chain univ
    ⟨isClosed_univ, univ_nonempty, fun _ _ _ ↦ mem_univ _⟩
  obtain ⟨y, hy⟩ := hne
  refine ⟨y, fun V hv hyv ↦ ?_⟩
  let U (f : ℤ) := T (-f) ⁻¹' V
  have hopen (f : ℤ) : IsOpen (U f) := hv.preimage (hc _)
  have hcover : K ⊆ ⋃ f, U f := by
    by_contra h
    obtain ⟨x, hx, hx'⟩ := not_subset.mp h
    have hm : K \ (⋃ f, U f) ∈ S := by
      refine ⟨hK.sdiff (isOpen_iUnion hopen), ⟨x, hx, hx'⟩, fun n z hz' ↦ ⟨hT n hz'.1, ?_⟩⟩
      intro ht
      obtain ⟨f, hf⟩ := mem_iUnion.mp ht
      apply hz'.2
      refine mem_iUnion.mpr ⟨f - n, ?_⟩
      change T (-f) (T n z) ∈ V at hf
      change T (-(f - n)) z ∈ V
      rwa [ha, show -f + n = -(f - n) by omega] at hf
    have hbad := (hmin hm sdiff_subset hy).2
    apply hbad
    exact mem_iUnion.mpr ⟨0, show T (-0) y ∈ V by simpa [hz] using hyv⟩
  obtain ⟨F, hF⟩ := hK.isCompact.elim_finite_subcover U hopen hcover
  refine ⟨F, fun n ↦ ?_⟩
  obtain ⟨f, hf, hfy⟩ := mem_iUnion₂.mp (hF (hT n hy))
  refine ⟨f, hf, ?_⟩
  change T (-f) (T n y) ∈ V at hfy
  rwa [ha, show -f + n = n - f by omega] at hfy

/-- Density of the powers indexed by each syndetic difference set forces a fixed point
in every nonempty compact Hausdorff flow. -/
theorem extremely_of_dense_differences {G : Type} [Group G] [TopologicalSpace G] (a : G)
    (hd : ∀ S : Set ℤ, (∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ S) →
      Dense ((fun n : ℤ ↦ a ^ n) '' {d : ℤ | ∃ x ∈ S, ∃ y ∈ S, d = x - y})) :
    IsExtremelyAmenable G := by
  rintro X t act hcompact hsep hne ⟨hc, hone, hmul⟩
  let T (n : ℤ) := act (a ^ n)
  have ht (n : ℤ) : Continuous (T n) := hc.comp (continuous_const.prodMk continuous_id)
  have hz (x : X) : T 0 x = x := by simp [T, hone]
  have ha (m n : ℤ) (x : X) : T m (T n x) = T (m + n) x := by
    unfold T
    rw [zpow_add, hmul]
  obtain ⟨y, hy⟩ := exists_syndetic_point T ht hz ha
  refine ⟨y, fun g ↦ ?_⟩
  by_contra h
  obtain ⟨U, V, hu, hv, hgy, hyv, huv⟩ := t2_separation h
  obtain ⟨W, D, hw, hd', hgw, hyd, hsub⟩ := isOpen_prod_iff.mp (hu.preimage hc) g y hgy
  let S := {n : ℤ | T n y ∈ D ∩ V}
  have hs := hd S (hy (D ∩ V) (hd'.inter hv) ⟨hyd, hyv⟩)
  obtain ⟨_, hw', d, ⟨i, hi, j, hj, rfl⟩, rfl⟩ := hs.inter_open_nonempty W hw ⟨g, hgw⟩
  have hmem : T (i - j) (T j y) ∈ U := hsub (show (a ^ (i - j), T j y) ∈ W ×ˢ D from
    ⟨hw', hj.1⟩)
  rw [ha, sub_add_cancel] at hmem
  exact Set.disjoint_left.mp huv hmem hi.2

end TopologyByExample.Glasner
