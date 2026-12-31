/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoTorusMatrix
public import TopologyByExample.Theorems.GridProperties

/-!
# Full countable projections give pseudocompactness

For a continuous unbounded function choose points in open sets
of increasingly large values. A cluster point in the compact product
can be matched on all the cylinder coordinates by a point of the
subspace. The small translation connecting these two points leaves
each cylinder condition unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Torus

variable {S : Set Pair}

private theorem one {x : K} {U : Set K} (hu : U ∈ 𝓝 x) :
    ∃ F : Finset I, ∀ y : K, EqOn y x F → y ∈ U := by
  rw [nhds_pi, mem_pi'] at hu
  obtain ⟨F, t, ht, hF⟩ := hu
  exact ⟨F, fun y hy ↦ hF fun i hi ↦ hy hi ▸ mem_of_mem_nhds (ht i)⟩

private theorem box {x : Pair} {U : Set Pair} (hu : U ∈ 𝓝 x) :
    ∃ F : Set I, F.Finite ∧ ∀ y : Pair, EqOn y.1 x.1 F → EqOn y.2 x.2 F → y ∈ U := by
  obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp hu
  obtain ⟨F, hf⟩ := one ha
  obtain ⟨G, hg⟩ := one hb
  exact ⟨_, F.finite_toSet.union G.finite_toSet, fun y h h' ↦
    hs ⟨hf y.1 (h.mono subset_union_left), hg y.2 (h'.mono subset_union_right)⟩⟩

theorem Full.dense (h : Full S) : Dense S := by
  intro x
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨F, hf, he⟩ := box hu
  obtain ⟨y, hy, h₁, h₂⟩ := h F hf.countable x
  exact ⟨y, he y h₁ h₂, hy⟩

private theorem upper (h : Full S) {f : S → ℝ} (hf : Continuous f) :
    BddAbove (range f) := by
  by_contra hn
  have he (n : ℕ) : ∃ x : Pair, ∃ U : Set Pair,
      IsOpen U ∧ x ∈ U ∧ ∀ y : S, y.val ∈ U → (n : ℝ) < f y := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_bddAbove_iff.mp hn n
    obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp (isOpen_lt (continuous_const (y := (n : ℝ))) hf)
    exact ⟨x.val, U, hu, show x ∈ Subtype.val ⁻¹' U by rwa [he],
      fun y hy ↦ show y ∈ {y | (n : ℝ) < f y} by rwa [← he]⟩
  choose u U ho hu hb using he
  choose F hF hbox using fun n ↦ box ((ho n).mem_nhds (hu n))
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_clusterPt (f := Filter.map u atTop)
    (le_principal_iff.mpr univ_mem)
  obtain ⟨y, hy, h₁, h₂⟩ := h _ (countable_iUnion fun n ↦ (hF n).countable) x
  obtain ⟨N, hN⟩ := exists_nat_gt (f ⟨y, hy⟩)
  obtain ⟨V, hv, hv'⟩ := isOpen_induced_iff.mp (isOpen_lt hf (continuous_const (y := (N : ℝ))))
  have hyv : y ∈ V := show (⟨y, hy⟩ : S) ∈ Subtype.val ⁻¹' V by rwa [hv']
  let shift (z : Pair) := y - x + z
  have hshift : Continuous shift := continuous_const.add continuous_id
  have hmem : shift ⁻¹' V ∈ 𝓝 x :=
    hshift.continuousAt.preimage_mem_nhds (hv.mem_nhds (by simpa [shift]))
  have hh : MapClusterPt x atTop u := hx
  obtain ⟨n, hn, hNn⟩ := ((hh.frequently hmem).and_eventually (eventually_ge_atTop N)).exists
  have hz : shift (u n) ∈ U n := by
    apply hbox
    · intro i hi
      change y.1 i - x.1 i + (u n).1 i = _
      rw [h₁ (mem_iUnion.mpr ⟨n, hi⟩), sub_self, zero_add]
    intro i hi
    change y.2 i - x.2 i + (u n).2 i = _
    rw [h₂ (mem_iUnion.mpr ⟨n, hi⟩), sub_self, zero_add]
  obtain ⟨z, ⟨hz, hz'⟩, hs⟩ := h.dense.inter_open_nonempty _
    ((ho n).inter hv) ⟨shift (u n), hz, hn⟩
  have hlt : f ⟨z, hs⟩ < N := show (⟨z, hs⟩ : S) ∈ {y | f y < N} by rwa [← hv']
  exact (hb n ⟨z, hs⟩ hz).not_ge (hlt.le.trans (by exact_mod_cast hNn))

/-- Realizing each countable prescription in the two factors suffices
for pseudocompactness. -/
theorem Full.pseudocompact (h : Full S) : PseudocompactSpace S where
  bddAbove_and_bddBelow_range f := by
    obtain ⟨b, hb⟩ := upper h f.continuous.neg
    refine ⟨upper h f.continuous, -b, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact neg_le.mp (hb (mem_range_self x))

end TopologyByExample.Alpha.Torus
