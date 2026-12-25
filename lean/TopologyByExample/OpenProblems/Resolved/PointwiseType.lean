/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import Mathlib.Topology.Algebra.Semigroup

/-!
# Paratopological groups of pointwise countable type are Moscow spaces

Let `G` be a Tychonoff paratopological group in which every point lies in a compact set with a
countable neighbourhood base. Every countable family of neighbourhoods of the identity contains a
compact subgroup with a countable neighbourhood base: a closed subsemigroup of a compact set in a
group is a subgroup.

Let the identity be in the closure of an open set `U`. By recursion there are points `u n` of `U`
and a decreasing sequence of compact subgroups `H n` with countable neighbourhood bases, such that
`u n * H (n + 1)` is contained in `U` and `u n` lies in the `n`-th members of the bases chosen
before. The sequence `u` has a cluster point `c` in the intersection `H` of the subgroups, and so
`H = c * H` is contained in the closure of `U`. As `H` is a `G_δ` set, `G` is a Moscow space.

This proves TBE-OP-4414, the third part of Open Problem 6.9.3 of *Topological Groups and Related
Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology TopologicalSpace Filter
open scoped Pointwise
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.PointwiseType

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- A compact subgroup with a decreasing countable neighbourhood base. -/
private structure Stage (G : Type*) [Group G] [TopologicalSpace G] where
  H : Subgroup G
  T : ℕ → Set G
  isCompact : IsCompact (H : Set G)
  isOpen (n) : IsOpen (T n)
  subset (n) : (H : Set G) ⊆ T n
  anti : Antitone T
  base (O : Set G) : IsOpen O → (H : Set G) ⊆ O → ∃ n, T n ⊆ O

private theorem Stage.iInter_eq [T1Space G] (S : Stage G) : ⋂ n, S.T n = S.H := by
  refine Subset.antisymm (fun x hx ↦ ?_) (subset_iInter S.subset)
  by_contra h
  obtain ⟨n, hn⟩ := S.base {x}ᶜ isOpen_compl_singleton fun y hy hyx ↦ h (hyx ▸ hy)
  exact hn (mem_iInter.1 hx n) rfl

variable [ContinuousMul G]

private theorem inv_mem [T2Space G] {H : Set G} (hH : IsCompact H) (h1 : 1 ∈ H)
    (hmul : ∀ x ∈ H, ∀ y ∈ H, x * y ∈ H) {x : G} (hx : x ∈ H) : x⁻¹ ∈ H := by
  obtain ⟨m, ⟨h, hh, rfl⟩, hm⟩ := exists_idempotent_in_compact_subsemigroup
    (fun r : G ↦ continuous_mul_const r) ((x * ·) '' H) ⟨_, 1, h1, rfl⟩
    (hH.image (continuous_const_mul x)) (by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      exact ⟨a * (x * b), hmul _ ha _ (hmul _ hx _ hb), by simp [mul_assoc]⟩)
  have : x * h = 1 := by simpa using hm
  rwa [inv_eq_of_mul_eq_one_right this]

private theorem exists_nhds [RegularSpace G] {W : Set G} (hW : W ∈ 𝓝 (1 : G)) :
    ∃ W' : Set G, IsOpen W' ∧ 1 ∈ W' ∧ W' * W' ⊆ W ∧ closure W' ⊆ W := by
  obtain ⟨A, hA, hA1, hAW⟩ := exists_open_nhds_one_mul_subset hW
  obtain ⟨F, hF, hFc, hFA⟩ := exists_mem_nhds_isClosed_subset (hA.mem_nhds hA1)
  have hAW' : A ⊆ W := fun x hx ↦ hAW ⟨x, hx, 1, hA1, mul_one x⟩
  exact ⟨interior F, isOpen_interior, mem_interior_iff_mem_nhds.2 hF,
    (mul_subset_mul (interior_subset.trans hFA) (interior_subset.trans hFA)).trans hAW,
    (closure_minimal interior_subset hFc).trans (hFA.trans hAW')⟩

private theorem exists_stage [RegularSpace G] [T2Space G] (hG : IsPointwiseCountableType G)
    (V : ℕ → Set G) (hV : ∀ n, V n ∈ 𝓝 (1 : G)) : ∃ S : Stage G, ∀ n, (S.H : Set G) ⊆ V n := by
  obtain ⟨K, B, hK, hK1, hB, hbase⟩ := hG 1
  have hs (n : ℕ) (W : {W : Set G // IsOpen W ∧ 1 ∈ W}) :
      ∃ W' : {W : Set G // IsOpen W ∧ 1 ∈ W},
        W'.val * W'.val ⊆ W.val ∩ (V n ∩ B n) ∧ closure W'.val ⊆ W.val ∩ (V n ∩ B n) := by
    obtain ⟨W', h1, h2, h3, h4⟩ := exists_nhds (inter_mem (W.property.1.mem_nhds W.property.2)
      (inter_mem (hV n) ((hB n).1.mem_nhds ((hB n).2 hK1))))
    exact ⟨⟨W', h1, h2⟩, h3, h4⟩
  choose s hs1 hs2 using hs
  let U : ℕ → {W : Set G // IsOpen W ∧ 1 ∈ W} :=
    fun n ↦ n.rec ⟨univ, isOpen_univ, mem_univ 1⟩ fun n W ↦ s n W
  have hU1 (n) : (U (n + 1)).val * (U (n + 1)).val ⊆ (U n).val ∩ (V n ∩ B n) := hs1 n (U n)
  have hU2 (n) : closure (U (n + 1)).val ⊆ (U n).val ∩ (V n ∩ B n) := hs2 n (U n)
  have hanti : Antitone fun n ↦ (U n).val :=
    antitone_nat_of_succ_le fun n ↦ (subset_closure.trans (hU2 n)).trans inter_subset_left
  let H : Set G := ⋂ n, (U n).val
  have hHc : H = ⋂ n, closure (U n).val := Subset.antisymm (iInter_mono fun n ↦ subset_closure)
    fun x hx ↦ mem_iInter.2 fun n ↦ (hU2 n (mem_iInter.1 hx (n + 1))).1
  have hHB (n) : H ⊆ V n ∩ B n := fun x hx ↦
    (hU2 n (subset_closure (mem_iInter.1 hx (n + 1)))).2
  have hHK : H ⊆ K := fun x hx ↦ by
    by_contra h
    obtain ⟨n, hn⟩ := hbase {x}ᶜ isOpen_compl_singleton fun y hy hyx ↦ h (hyx ▸ hy)
    exact hn (hHB n hx).2 rfl
  have hHcl : IsClosed H := hHc ▸ isClosed_iInter fun n ↦ isClosed_closure
  have hHcomp : IsCompact H := hK.of_isClosed_subset hHcl hHK
  have h1 : (1 : G) ∈ H := mem_iInter.2 fun n ↦ (U n).property.2
  have hmul : ∀ x ∈ H, ∀ y ∈ H, x * y ∈ H := fun x hx y hy ↦ mem_iInter.2 fun n ↦
    (hU1 n ⟨x, mem_iInter.1 hx (n + 1), y, mem_iInter.1 hy (n + 1), rfl⟩).1
  let D (m : ℕ) : Set G := ⋂ i ∈ Finset.range (m + 1), (B i ∩ (U i).val)
  refine ⟨⟨⟨⟨⟨H, fun hx hy ↦ hmul _ hx _ hy⟩, h1⟩, fun hx ↦ inv_mem hHcomp h1 hmul hx⟩, D, hHcomp,
    fun n ↦ isOpen_biInter_finset fun i _ ↦ (hB i).1.inter (U i).property.1, fun n ↦ ?_, ?_, ?_⟩,
    fun n ↦ (hHB n).trans inter_subset_left⟩
  · exact subset_iInter₂ fun i _ ↦ subset_inter ((hHB i).trans inter_subset_right)
      (iInter_subset _ i)
  · exact fun m n h ↦ biInter_subset_biInter_left fun i hi ↦
      Finset.mem_range.2 ((Finset.mem_range.1 hi).trans_le (Nat.succ_le_succ h))
  · intro O hO hHO
    obtain ⟨n, hn⟩ := exists_subset_nhds_of_isCompact (V := fun n ↦ K ∩ closure (U n).val) (U := O)
      (directed_of_isDirected_le fun m n h ↦
        inter_subset_inter_right _ (closure_mono (hanti h)))
      (fun n ↦ hK.inter_right isClosed_closure) (hO.mem_nhdsSet.2 fun x hx ↦ hHO (by
        have : x ∈ H := hHc ▸ mem_iInter.2 fun n ↦ (mem_iInter.1 hx n).2
        exact this))
    obtain ⟨m, hm⟩ := hbase (O ∪ (closure (U n).val)ᶜ) (hO.union isClosed_closure.isOpen_compl)
      fun x hx ↦ by
        by_cases h : x ∈ closure (U n).val
        · exact .inl (hn ⟨hx, h⟩)
        · exact .inr h
    refine ⟨max m n, fun x hx ↦ ?_⟩
    have h2 := mem_iInter₂.1 hx m (by simp)
    have h3 := mem_iInter₂.1 hx n (by simp)
    exact (hm h2.1).resolve_right fun h ↦ h (subset_closure h3.2)

private theorem exists_next [RegularSpace G] [T2Space G] (hG : IsPointwiseCountableType G)
    {U : Set G} (hU : IsOpen U) (h1 : 1 ∈ closure U) (n : ℕ) (S : Stage G) :
    ∃ (u : G) (S' : Stage G), u ∈ U ∧ u ∈ S.T n ∧ (∀ h ∈ S'.H, u * h ∈ U) ∧
      ∀ m, S'.T m ⊆ S.T m := by
  have hS (n) : S.T n ∈ 𝓝 (1 : G) := (S.isOpen n).mem_nhds (S.subset n S.H.one_mem)
  obtain ⟨u, hun, huU⟩ := mem_closure_iff_nhds.1 h1 _ (hS n)
  have hV : (u * ·) ⁻¹' U ∈ 𝓝 (1 : G) :=
    (hU.preimage (continuous_const_mul u)).mem_nhds (by simpa using huU)
  obtain ⟨S', hS'⟩ := exists_stage hG (fun n ↦ (u * ·) ⁻¹' U ∩ S.T n) fun n ↦ inter_mem hV (hS n)
  refine ⟨u, ⟨S'.H, fun m ↦ S'.T m ∩ S.T m, S'.isCompact, fun m ↦ (S'.isOpen m).inter (S.isOpen m),
    fun m ↦ subset_inter (S'.subset m) ((hS' m).trans inter_subset_right),
    fun m n h ↦ inter_subset_inter (S'.anti h) (S.anti h), fun O hO hHO ↦ ?_⟩, huU, hun,
    fun h hh ↦ (hS' 0 hh).1, fun m ↦ inter_subset_right⟩
  obtain ⟨n, hn⟩ := S'.base O hO hHO
  exact ⟨n, inter_subset_left.trans hn⟩

private theorem one_case [RegularSpace G] [T2Space G] (hG : IsPointwiseCountableType G)
    {U : Set G} (hU : IsOpen U) (h1 : 1 ∈ closure U) :
    ∃ Z : Set G, IsGδ Z ∧ 1 ∈ Z ∧ Z ⊆ closure U := by
  obtain ⟨S₀, -⟩ := exists_stage hG (fun _ ↦ univ) fun _ ↦ univ_mem
  choose u next hu1 hu2 hu3 hu4 using exists_next hG hU h1
  let S : ℕ → Stage G := fun n ↦ n.rec S₀ next
  have hS (n) : S (n + 1) = next n (S n) := rfl
  let v (n : ℕ) : G := u n (S n)
  have hT {i n : ℕ} (h : i ≤ n) (m) : (S n).T m ⊆ (S i).T m := by
    induction n, h using Nat.le_induction with
    | base => exact Subset.rfl
    | succ n _ ih => exact (hu4 n (S n) m).trans ih
  let Z : Subgroup G := ⨅ n, (S n).H
  have hZ : (Z : Set G) = ⋂ n, ((S n).H : Set G) := Subgroup.coe_iInf
  have hHanti : Antitone fun n ↦ ((S n).H : Set G) := fun i n h ↦ by
    simp only [← (S _).iInter_eq]
    exact iInter_mono (hT h)
  have hZc : IsCompact (Z : Set G) := by
    rw [hZ]
    exact (S 0).isCompact.of_isClosed_subset (isClosed_iInter fun n ↦ (S n).isCompact.isClosed)
      (iInter_subset _ 0)
  refine ⟨Z, ?_, Z.one_mem, ?_⟩
  · rw [hZ]
    refine .iInter fun n ↦ ?_
    rw [← (S n).iInter_eq]
    exact .iInter_of_isOpen (S n).isOpen
  · have hlim : map v atTop ≤ 𝓝ˢ (Z : Set G) := by
      intro O hO
      rw [mem_nhdsSet_iff_exists] at hO
      obtain ⟨O', hO', hZO, hOO⟩ := hO
      obtain ⟨i, hi⟩ := exists_subset_nhds_of_isCompact (V := fun n ↦ ((S n).H : Set G)) (U := O')
        (directed_of_isDirected_le hHanti) (fun n ↦ (S n).isCompact)
        (hO'.mem_nhdsSet.2 (hZ ▸ hZO))
      obtain ⟨m, hm⟩ := (S i).base O' hO' hi
      refine mem_map.2 ?_
      filter_upwards [eventually_ge_atTop (max i m)] with n hn
      exact hOO (hm ((S i).anti (le_of_max_le_right hn)
        (hT (le_of_max_le_left hn) n (hu2 n (S n)))))
    obtain ⟨c, hc, hcv⟩ : ∃ c ∈ (Z : Set G), MapClusterPt c atTop v := by
      by_contra! h
      have : Disjoint (𝓝ˢ (Z : Set G)) (map v atTop) := hZc.disjoint_nhdsSet_left.2 fun x hx ↦ by
        have := h x hx
        rwa [MapClusterPt, ClusterPt, neBot_iff, not_not, ← disjoint_iff] at this
      exact (map_neBot (f := atTop) (m := v)).ne (disjoint_self.1 (this.mono_left hlim))
    intro z hz
    refine mem_closure_iff_nhds.2 fun W hW ↦ ?_
    have h2 : ∀ᶠ y in 𝓝 c, y * (c⁻¹ * z) ∈ W :=
      (continuous_mul_const (c⁻¹ * z)).continuousAt.eventually_mem (by simpa using hW)
    obtain ⟨n, hn⟩ := (hcv.frequently h2).exists
    have h3 : c⁻¹ * z ∈ (S (n + 1)).H :=
      (Subgroup.mem_iInf.1 (Z.mul_mem (Z.inv_mem hc) hz)) (n + 1)
    exact ⟨_, hn, hu3 n (S n) _ h3⟩

/-- TBE-OP-4414: every Tychonoff paratopological group of pointwise countable type is a Moscow
space. -/
public theorem op4414 : PointwiseCountableTypeParatopologicalGroupMoscow := by
  intro G _ _ hG _ hp U hU x hx
  have : ContinuousMul G := ⟨hG⟩
  let e := Homeomorph.mulLeft x
  have h1 : 1 ∈ closure (e ⁻¹' U) := by
    rw [← e.preimage_closure]
    simpa [e] using hx
  obtain ⟨Z, hZ, hZ1, hZU⟩ := one_case hp (hU.preimage e.continuous) h1
  refine ⟨e.symm ⁻¹' Z, hZ.preimage e.symm.continuous,
    by rwa [mem_preimage, e.symm_apply_eq.2 (mul_one x).symm], fun y hy ↦ ?_⟩
  have := hZU hy
  rw [← e.preimage_closure] at this
  simpa using this

end TopologyByExample.OpenProblems.Resolved.PointwiseType
