/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GapFilterScale
public import TopologyByExample.Theorems.OmegaGroupable
import all TopologyByExample.Theorems.GapFilterMenger
import all TopologyByExample.Theorems.GapFilterCH

/-!
# Menger filters as subspaces of Cantor space

A filter on `ℕ` is a subspace of Cantor space. If finite selections from positive families of finite
sets suffice to meet every member of the filter, then every finite power of this subspace is Menger:
the points above a fixed member form a compact set, and finitely many members of the filter have a
common lower bound in it. If the filter is free and has members with arbitrarily late prescribed
gaps, the sets `{A | n ∈ A}` form an open ω-cover without a groupable ω-subcover.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.GapFilter

open SelectionPrinciples

/-- The filter as a set of points of Cantor space. -/
def points (F : Filter ℕ) : Set (ℕ → Bool) := {x | {n | x n = true} ∈ F}

variable {F : Filter ℕ}

/-- The member of the filter given by a point. -/
theorem mem_of_point (x : points F) : {n | x.val n = true} ∈ F := x.property

/-- The point given by a member of the filter. -/
noncomputable def point (A : Set ℕ) (hA : A ∈ F) : points F := by
  classical
  exact ⟨fun n ↦ decide (n ∈ A), by simpa [points] using hA⟩

@[simp] theorem point_apply (A : Set ℕ) (hA : A ∈ F) (n : ℕ) :
    (point A hA).val n = true ↔ n ∈ A := by
  simp [point]

private def above (k : ℕ) (s : Set ℕ) : Set (Fin k → ℕ → Bool) :=
  {z | ∀ j, ∀ n ∈ s, z j n = true}

private theorem isClosed_above (k : ℕ) (s : Set ℕ) : IsClosed (above k s) := by
  simp only [above, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply n).comp (continuous_apply j)) continuous_const

/-- Every finite power of a filter with finite selections is Menger. -/
theorem Menger.power (h : Menger F) (k : ℕ) :
    SelectionPrinciples.Menger (Fin k → points F) := by
  classical
  let e : (Fin k → points F) → Fin k → ℕ → Bool := fun x j ↦ (x j).val
  have he : IsInducing e := .piMap fun _ ↦ .subtypeVal
  intro 𝒰 h𝒰
  let Small (n : ℕ) (s : Finset ℕ) (G : Finset (Set (Fin k → points F))) : Prop :=
    (G : Set (Set (Fin k → points F))) ⊆ 𝒰 n ∧ e ⁻¹' above k s ⊆ ⋃₀ (G : Set (Set _))
  have hpos (n : ℕ) (A : Set ℕ) (hA : A ∈ F) : ∃ s ∈ {s | ∃ G, Small n s G}, (s : Set ℕ) ⊆ A := by
    have hK : IsCompact (e ⁻¹' above k A) := by
      rw [he.isCompact_iff, image_preimage_eq_of_subset]
      · exact (isClosed_above k A).isCompact
      · intro z hz
        exact ⟨fun j ↦ ⟨z j, mem_of_superset hA fun n hn ↦ hz j n hn⟩, rfl⟩
    obtain ⟨T, hTU, hTf, hT⟩ : ∃ T ⊆ 𝒰 n, T.Finite ∧ e ⁻¹' above k A ⊆ ⋃₀ T := by
      obtain ⟨T, hTU, hTf, hT⟩ := hK.elim_finite_subcover_image (b := 𝒰 n) (c := id) (h𝒰 n).isOpen
        (fun x _ ↦ by simpa using (h𝒰 n).toIsCover.covers x)
      exact ⟨T, hTU, hTf, by rwa [sUnion_eq_biUnion]⟩
    obtain ⟨W, hW, hWT⟩ := he.isOpen_iff.mp (isOpen_sUnion fun u hu ↦ (h𝒰 n).isOpen u (hTU hu))
    let s (m : ℕ) : Finset ℕ := (Finset.range m).filter (· ∈ A)
    have hs : ⋂ m, above k (s m) ⊆ W := by
      intro z hz
      have hz' : z ∈ above k A := fun j n hn ↦
        mem_iInter.mp hz (n + 1) j n (by simp [s, hn])
      have : (fun j ↦ (⟨z j, mem_of_superset hA fun n hn ↦ hz' j n hn⟩ : points F)) ∈ e ⁻¹' W := by
        rw [hWT]
        exact hT hz'
      exact this
    obtain ⟨m, hm⟩ := exists_subset_nhds_of_isCompact' (V := fun m ↦ above k (s m))
      (U := W)
      (directed_of_isDirected_le fun i j hij z hz a n hn ↦ hz a n (by
        simp only [s, Finset.coe_filter, Finset.mem_range, mem_ofPred_eq] at hn ⊢
        exact ⟨hn.1.trans_le hij, hn.2⟩))
      (fun m ↦ (isClosed_above k _).isCompact) (fun m ↦ isClosed_above k _)
      (hW.mem_nhdsSet.mpr hs)
    refine ⟨s m, ⟨hTf.toFinset, by rwa [hTf.coe_toFinset], ?_⟩,
      fun a ha ↦ (Finset.mem_filter.mp ha).2⟩
    rw [hTf.coe_toFinset, ← hWT]
    exact preimage_mono hm
  obtain ⟨R, hR, hRc⟩ := h _ hpos
  have hG (n : ℕ) (s : Finset ℕ) (hs : s ∈ R n) : ∃ G, Small n s G := (hR n).1 hs
  choose! G hG using hG
  let S (n : ℕ) : Finset (Set (Fin k → points F)) := (hR n).2.toFinset.biUnion (G n)
  have hS (n : ℕ) : (S n : Set (Set (Fin k → points F))) ⊆ 𝒰 n := by
    intro u hu
    obtain ⟨s, hs, hu⟩ := Finset.mem_biUnion.mp (Finset.mem_coe.mp hu)
    exact (hG n s ((hR n).2.mem_toFinset.mp hs)).1 hu
  have hc (x : Fin k → points F) : ∃ u ∈ ⋃ n, (S n : Set (Set (Fin k → points F))), x ∈ u := by
    obtain ⟨n, s, hs, hsA⟩ := hRc (⋂ j, {m | (x j).val m = true})
      (iInter_mem.mpr fun j ↦ (x j).property)
    obtain ⟨u, hu, hx⟩ := (hG n s hs).2 (fun j m hm ↦ mem_iInter.mp (hsA hm) j : e x ∈ above k s)
    exact ⟨u, mem_iUnion.mpr ⟨n, Finset.mem_coe.mpr
      (Finset.mem_biUnion.mpr ⟨s, (hR n).2.mem_toFinset.mpr hs, hu⟩)⟩, hx⟩
  refine ⟨S, hS, ⟨⟨?_, hc, fun hu ↦ ?_⟩, fun u hu ↦ ?_⟩⟩
  · obtain ⟨u, hu, -⟩ := hc fun _ ↦ point univ univ_mem
    exact ⟨u, hu⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact (h𝒰 n).toIsCover.not_univ (hS n hn)
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact (h𝒰 n).isOpen u (hS n hn)

/-- Arbitrarily late prescribed gaps give an ω-cover without a groupable ω-subcover. -/
theorem Gaps.not_omegaChooseGroupable_points (hg : Gaps F) (hF : CofiniteBasis F) :
    ¬OmegaChooseGroupable (points F) := by
  classical
  intro h
  have := hF.1
  let v (n : ℕ) : Set (points F) := {x | x.val n = true}
  have hco (m : ℕ) : ({m}ᶜ : Set ℕ) ∈ F := hF.2 (finite_singleton m).compl_mem_cofinite
  have hv : Function.Injective v := fun n m hnm ↦ by
    by_contra hne
    have h1 : point _ (hco m) ∈ v n := (point_apply _ _ _).mpr hne
    rw [hnm] at h1
    exact (point_apply _ _ _).mp h1 rfl
  have hU : range v ∈ omegaCovers (points F) := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ ?_
    · rintro _ ⟨n, rfl⟩
      have hc : Continuous fun x : points F ↦ x.val n :=
        (continuous_apply n).comp continuous_subtypeVal
      exact (isOpen_discrete ({true} : Set Bool)).preimage hc
    · rintro ⟨n, hn⟩
      exact (point_apply _ (hco n) n).mp (hn ▸ mem_univ _ : point _ (hco n) ∈ v n) rfl
    · obtain ⟨n, hn⟩ := Filter.nonempty_of_mem ((biInter_finset_mem s).mpr fun x _ ↦ mem_of_point x)
      exact ⟨v n, ⟨n, rfl⟩, fun x hx ↦ mem_iInter₂.mp hn x hx⟩
  obtain ⟨V, hV, -, B, hB, hd, hBV, he⟩ := h _ hU
  have hBr {i u} (hu : u ∈ B i) : ∃ n, v n = u := hV (hBV ▸ mem_iUnion.mpr ⟨i, hu⟩)
  have hJ (i : ℕ) : {n | v n ∈ B i}.Finite := (hB i).1.preimage hv.injOn
  have hlate (n : ℕ) : ∃ i ≥ n, ∀ m, v m ∈ B i → n ≤ m := by
    have h1 : ∀ᶠ i in atTop, ∀ m ∈ Iio n, v m ∉ B i := by
      refine (eventually_all_finite (finite_Iio n)).mpr fun m _ ↦ ?_
      by_cases hm : ∃ i, v m ∈ B i
      · obtain ⟨i, hi⟩ := hm
        filter_upwards [eventually_gt_atTop i] with j hj hj'
        exact Set.disjoint_left.mp (hd hj.ne) hi hj'
      · exact Eventually.of_forall fun i hi ↦ hm ⟨i, hi⟩
    obtain ⟨i, hi, hin⟩ := (h1.and (eventually_ge_atTop n)).exists
    exact ⟨i, hin, fun m hm ↦ not_lt.mp fun hlt ↦ hi m hlt hm⟩
  choose i hi him using hlate
  obtain ⟨A, hA, hgap⟩ := hg fun n ↦ (hJ (i n)).toFinset.sup id
  obtain ⟨N, hN⟩ := eventually_atTop.mp (he {point A hA})
  obtain ⟨n, hn, hdis⟩ := hgap N
  obtain ⟨u, hu, hx⟩ := hN (i n) (hn.trans (hi n))
  obtain ⟨m, rfl⟩ := hBr hu
  have hmA : m ∈ A := (point_apply A hA m).mp (hx (by simp))
  exact Set.disjoint_left.mp hdis hmA
    ⟨him n m hu, Finset.le_sup (f := id) ((hJ (i n)).mem_toFinset.mpr hu)⟩

end TopologyByExample.GapFilter
