/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Cardinals.Basic
import Mathlib.Analysis.Real.Cardinality

/-!
# A large sum of lines with finitely many origins

The numbers of origins in the summands are unbounded. The number of
points inseparable from an origin by disjoint open sets distinguishes
the orbits of these origins.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Cardinal

namespace TopologyByExample.ManyLines

/-- The first index ensures many summands, the second controls their multiplicities. -/
abbrev Index := Set (Set ℝ) × ℕ

/-- The summand with a specified number of origins. -/
abbrev Branch (i : Index) := LineWithOrigins (Fin (i.2 + 1))

/-- A topological sum containing many copies of each of the lines with finitely many origins. -/
abbrev Space := Σ i : Index, Branch i

/-- The origins in a summand. -/
def origin (i : Index) (k : Fin (i.2 + 1)) : Space :=
  ⟨i, WithOrigins.origin k⟩

private theorem origin_inj (i : Index) : Function.Injective (origin i) :=
  sigma_mk_injective.comp WithOrigins.origin_injective

/-- Already a single summand contains two distinct origins. -/
theorem nontrivial : Nontrivial Space :=
  (origin_inj (∅, 1)).nontrivial

/-- The real charts in each summand are also charts on the sum. -/
theorem line : LocalModels.Charts Space ℝ := by
  constructor
  rintro ⟨i, x⟩
  exact (LocalModels.line_origins.out x).push IsOpenEmbedding.sigmaMk

/-- Every dense subset must hit every summand. -/
theorem dense_card {D : Set Space} (hd : Dense D) : 2 ^ 𝔠 < #D := by
  let f : D → Set (Set ℝ) := fun z ↦ z.val.1.1
  have hf : Function.Surjective f := by
    intro A
    let i : Index := (A, 0)
    obtain ⟨x, ⟨y, rfl⟩, hy⟩ := hd.inter_open_nonempty
      (range (Sigma.mk (β := Branch) i)) IsOpenEmbedding.sigmaMk.isOpen_range
      ⟨origin i 0, _, rfl⟩
    exact ⟨⟨⟨i, y⟩, hy⟩, rfl⟩
  have h := mk_le_of_surjective hf
  rw [mk_set, mk_set, mk_real] at h
  exact (Cardinal.cantor _).trans_le h

/-- The cardinality exceeds the cardinality of the power set of the reals. -/
theorem large : ¬#Space ≤ 2 ^ 𝔠 := by
  have h := dense_card (dense_univ : Dense (univ : Set Space))
  rw [mk_univ] at h
  exact h.not_ge

/-- The density exceeds the continuum. -/
theorem large_density : ¬Cardinals.density Space ≤ 𝔠 := by
  intro h
  obtain ⟨D, hd, hn⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  exact (dense_card hd).not_ge (hn.trans (Cardinal.cantor _).le)

/-- Points that have no open neighbourhood disjoint from one of the given point. -/
def contacts (x : Space) : Set Space :=
  {y | ∀ U V : Set Space, IsOpen U → IsOpen V → x ∈ U → y ∈ V → (U ∩ V).Nonempty}

private theorem maps_contacts (h : Space ≃ₜ Space) {x y : Space} (hy : y ∈ contacts x) :
    h y ∈ contacts (h x) := by
  intro U V hu hv hx hy'
  obtain ⟨z, hz, hz'⟩ := hy _ _ (hu.preimage h.continuous) (hv.preimage h.continuous) hx hy'
  exact ⟨h z, hz, hz'⟩

private theorem invariant (h : Space ≃ₜ Space) (x : Space) :
    (contacts (h x)).ncard = (contacts x).ncard := by
  have he : h '' contacts x = contacts (h x) := by
    refine Subset.antisymm (image_subset_iff.mpr fun _ hy ↦ maps_contacts h hy) ?_
    intro y hy
    exact ⟨h.symm y, by simpa using maps_contacts h.symm hy, h.apply_symm_apply y⟩
  rw [← he, ncard_image_of_injective _ h.injective]

/-- The points inseparable from one origin are exactly the origins in the same summand. -/
theorem contacts_origin (i : Index) (k : Fin (i.2 + 1)) :
    contacts (origin i k) = range (origin i) := by
  ext ⟨j, z⟩
  constructor
  · intro h
    obtain ⟨_, ⟨a, rfl⟩, b, hb⟩ := h (range (Sigma.mk (β := Branch) i))
      (range (Sigma.mk (β := Branch) j)) IsOpenEmbedding.sigmaMk.isOpen_range
      IsOpenEmbedding.sigmaMk.isOpen_range ⟨_, rfl⟩ ⟨_, rfl⟩
    obtain rfl := (Sigma.mk.inj hb).1
    obtain ⟨t, l, rfl⟩ := WithOrigins.exists_mk z
    obtain rfl : (0 : ℝ) = t := by
      by_contra hne
      let f : Space → ℝ := fun x ↦ WithOrigins.proj x.2
      have hf : Continuous f := continuous_sigma fun _ ↦ WithOrigins.continuous_proj
      obtain ⟨U, V, hu, hv, h₀, ht, hd⟩ := t2_separation hne
      obtain ⟨w, hw, hw'⟩ := h _ _ (hu.preimage hf) (hv.preimage hf) h₀ ht
      exact disjoint_left.mp hd hw hw'
    exact ⟨l, rfl⟩
  · rintro ⟨l, hl⟩
    rw [← hl]
    intro U V hu hv h₁ h₂
    have hf : Continuous (Sigma.mk (β := Branch) i) := continuous_sigmaMk
    obtain ⟨t, -, ht⟩ := WithOrigins.exists_mk_mem_inter (i := k) (j := l)
      ((hu.preimage hf).mem_nhds h₁) ((hv.preimage hf).mem_nhds h₂)
    exact ⟨_, ht⟩

/-- The sizes of the contact sets are unbounded, ruling out finitely many orbits. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  obtain ⟨n, hn⟩ := (hs.image fun x ↦ (contacts x).ncard).bddAbove
  let i : Index := (∅, n)
  obtain ⟨s, hs', u, hu⟩ := he (origin i 0)
  have hm : (contacts s).ncard ≤ n := hn ⟨s, hs', rfl⟩
  rw [← invariant u s, hu, contacts_origin, ncard_range_of_injective (origin_inj i),
    Nat.card_fin] at hm
  exact Nat.not_succ_le_self n hm

end TopologyByExample.ManyLines
