/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TowerTreeCompactum
import all TopologyByExample.Theorems.Consolidated.GeneralLayer025

/-!
# A filter-splitting condition bounding separable sequentially compact compacta

The condition concerns an increasing cover of the sets of naturals by `𝔠` families smaller than `𝔠`.
Free filters which agree on larger and larger members of the cover cannot be separated without
leaving some infinite set whose infinite subsets all meet both sides of one of the separations in
infinite sets. If it holds and `2 ^ κ ≤ 𝔠` for `κ < 𝔠`, then every separable sequentially compact
compact Hausdorff space has at most `𝔠` points.

For a larger space with a dense sequence `d`, the traces of the neighbourhoods of the points
outside the sequence are free filters. Some point `x` agrees on every member of the cover with
another point. Separate the two points by closed neighbourhoods. The condition gives a subsequence
of `d` none of whose subsequences converges.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- The *splitting columns* condition. Every cardinal `κ < 𝔠` satisfies `2 ^ κ ≤ 𝔠`, and the sets of
naturals are the union of an increasing sequence of length `𝔠` of families `C i` smaller than `𝔠`
with the following property. If the free filters `L' i` agree with the free filter `L` on `C i`,
and `A i ∈ L` and `B i ∈ L' i`, then there is an infinite set `M₀` such that for every infinite
`M ⊆ M₀` there is an `i` for which `M ∩ A i` and `M ∩ B i` are infinite. -/
@[expose] def SplittingColumns : Prop :=
  (∀ κ < (𝔠 : Cardinal.{0}), 2 ^ κ ≤ (𝔠 : Cardinal.{0})) ∧
    ∃ C : (𝔠 : Cardinal.{0}).ord.ToType → Set (Set ℕ),
      Monotone C ∧ (∀ i, #(C i) < 𝔠) ∧ (∀ E, ∃ i, E ∈ C i) ∧
        ∀ (L : Filter ℕ) (L' : (𝔠 : Cardinal.{0}).ord.ToType → Filter ℕ),
          L.NeBot → L ≤ cofinite → (∀ i, (L' i).NeBot ∧ L' i ≤ cofinite) →
          (∀ i, ∀ E ∈ C i, E ∈ L ↔ E ∈ L' i) →
          ∀ A B : (𝔠 : Cardinal.{0}).ord.ToType → Set ℕ, (∀ i, A i ∈ L) → (∀ i, B i ∈ L' i) →
            ∃ M₀ : Set ℕ, M₀.Infinite ∧ ∀ M ⊆ M₀, M.Infinite →
              ∃ i, (M ∩ A i).Infinite ∧ (M ∩ B i).Infinite

/-- Under the splitting columns condition every separable sequentially compact compact Hausdorff
space has at most `𝔠` points. -/
theorem SplittingColumns.separableSeqCompactCardinality (h : SplittingColumns) :
    SeparableSeqCompactCardinality := by
  classical
  obtain ⟨hpow, C, -, hCc, -, hC⟩ := h
  intro X _ _ _ _ _
  by_contra hX
  have : Nonempty X := by
    by_contra hE
    have : IsEmpty X := not_nonempty_iff.mp hE
    exact hX (by simp)
  obtain ⟨d, hd⟩ := exists_dense_seq X
  let L (x : X) : Filter ℕ := comap d (𝓝 x)
  have hne (x : X) : (L x).NeBot := comap_neBot fun U hU ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hy⟩ := hd.inter_nhds_nonempty hU
    exact ⟨n, hy⟩
  have hfree (x : X) (hx : x ∉ range d) : L x ≤ cofinite := by
    rw [le_cofinite_iff_compl_singleton_mem]
    refine fun n ↦ mem_comap.mpr ⟨{d n}ᶜ, ?_, fun m hm h ↦ hm (congrArg d h)⟩
    exact isOpen_compl_singleton.mem_nhds fun h ↦ hx ⟨n, h.symm⟩
  obtain ⟨e⟩ : Nonempty ((Σ i, Set (C i)) ↪ Set ℕ) := by
    rw [← Cardinal.le_def, mk_sigma, mk_set, mk_nat, two_power_aleph0]
    refine (sum_le_mk_mul_iSup _).trans ((mul_le_mul' (mk_ord_toType _).le
      (ciSup_le' fun i ↦ (?_ : _ ≤ 𝔠))).trans (mul_eq_self aleph0_le_continuum).le)
    rw [mk_set]
    exact hpow _ (hCc i)
  have hbig : ¬#{x : X // x ∉ range d} ≤ 𝔠 := fun hle ↦ hX <| by
    rw [← mk_univ, ← union_compl_self (range d)]
    exact (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
      ((mk_range_le.trans mk_nat.le).trans aleph0_le_continuum) hle)
  obtain ⟨x, hx⟩ := CompactHausdorff.Cohen.similar C e
    (fun x : {x : X // x ∉ range d} ↦ L x) hbig
  choose y hxy hy using hx
  have hsep (i) : ∃ U ∈ 𝓝 x.val, ∃ V ∈ 𝓝 (y i).val, IsClosed U ∧ IsClosed V ∧ Disjoint U V := by
    obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation fun h ↦ hxy i (Subtype.ext h)
    obtain ⟨U', hU', hUc, hUU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hxU)
    obtain ⟨V', hV', hVc, hVV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hyV)
    exact ⟨U', hU', V', hV', hUc, hVc, hUV.mono hUU hVV⟩
  choose U hU V hV hUc hVc hUV using hsep
  obtain ⟨M₀, hM₀, hM⟩ := hC (L x) (fun i ↦ L (y i)) (hne _) (hfree _ x.property)
    (fun i ↦ ⟨hne _, hfree _ (y i).property⟩) hy (fun i ↦ d ⁻¹' U i) (fun i ↦ d ⁻¹' V i)
    (fun i ↦ preimage_mem_comap (hU i)) (fun i ↦ preimage_mem_comap (hV i))
  -- The subsequence along `M₀` has no convergent subsequence.
  let s := Nat.nth (· ∈ M₀)
  have hs : StrictMono s := Nat.nth_strictMono hM₀
  obtain ⟨z, -, φ, hφ, hz⟩ := isSeqCompact_univ (x := d ∘ s) fun _ ↦ mem_univ _
  have hinj : Function.Injective (s ∘ φ) := (hs.comp hφ).injective
  obtain ⟨i, hiU, hiV⟩ := hM (range (s ∘ φ))
    (by rintro _ ⟨k, rfl⟩; exact Nat.nth_mem_of_infinite hM₀ _) (infinite_range_of_injective hinj)
  have hmem {W : Set X} (hW : IsClosed W) (h : (range (s ∘ φ) ∩ d ⁻¹' W).Infinite) : z ∈ W := by
    refine hW.mem_of_frequently_of_tendsto (Nat.frequently_atTop_iff_infinite.mpr ?_) hz
    refine .of_image (s ∘ φ) (h.mono ?_)
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, hk, rfl⟩
  exact disjoint_left.mp (hUV i) (hmem (hUc i) hiU) (hmem (hVc i) hiV)

end TopologyByExample
