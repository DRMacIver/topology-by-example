/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChenScott

/-!
# Core compactness by finite-coordinate limits

The selected points form a core-compact Scott space as in Yuxu Chen's
*A non-sober core-compact meet-continuous dcpo*. Instead of using an ambient
compact lattice we take an ultrafilter limit separately in each finite alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

open Topology TopologicalSpace

namespace TopologyByExample.ChenDcpo

open Chen

/-- With any positive height margin, an arbitrary compatible mask can be
enlarged to the mask of a selected point without changing its prefix. -/
theorem realize (n : ℕ) {t : ℚ} {u : ℝ} (ht : 0 < (t : ℝ)) (htu : (t : ℝ) < u) (hu : u ≤ 1)
    {A : Mask} (hA : Fits u A) :
    ∃ x : ChenDcpo, x.val.h = t ∧ (∀ j, A j ⊆ x.val.A j) ∧
      ∀ j < n, x.val.A j = A j := by
  obtain ⟨s, hts, hsu⟩ := exists_between htu
  obtain ⟨b, hb, he⟩ := reference hsu hu hA
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    ((he.and (double hts (hsu.le.trans hu))).and (eventually_ge_atTop n))
  have hleg : Legal t (initWord A k) b := by
    refine ⟨ht, htu.trans_le hu, fun i ↦ (hA i.val).trans_le (cap_anti htu.le _), ?_⟩
    intro j hj
    have hd := (hk j hj).1.2
    have hfit := hb j
    omega
  obtain ⟨a, ha, hm, htail⟩ := selection.choose_spec.seed t _ b hleg
  have hm' (j : ℕ) (hj : j < k) : (pt a 0).val.A j = A j := hm ⟨j,hj⟩
  refine ⟨pt a 0, ha, fun j ↦ ?_, fun j hj ↦ hm' j (hj.trans_le (hk k le_rfl).2)⟩
  by_cases hj : j < k
  · exact (hm' _ hj).ge
  · have := (hk j (le_of_not_gt hj)).1.1
    exact this.trans (htail _ (le_of_not_gt hj))


private theorem way_of_limit {V U : Set ChenDcpo} (hsub : V ⊆ U)
    (hlim : ∀ f : Ultrafilter ChenDcpo, V ∈ f → ∃ x ∈ U, (f : Filter ChenDcpo) ≤ 𝓝 x) :
    WayBelowOpen V U := by
  refine ⟨hsub, fun B ho hcov ↦ ?_⟩
  by_contra! hn
  have miss (F : Finset B) : ∃ x ∈ V, ∀ W ∈ F, x ∉ W.val := by
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (hn (Subtype.val '' (F : Set B))
      (image_subset_iff.mpr fun W _ ↦ W.property) (F.finite_toSet.image _))
    exact ⟨x, hx, fun W hw hm ↦ hx' ⟨_, mem_image_of_mem _ hw, hm⟩⟩
  choose x hx hx' using miss
  let f := Ultrafilter.map x (Ultrafilter.of atTop)
  obtain ⟨z, hz, hle⟩ := hlim f (by
    change V ∈ (f : Filter ChenDcpo)
    unfold f
    rw [Ultrafilter.coe_map, mem_map]
    exact mem_of_superset univ_mem fun i _ ↦ hx i)
  obtain ⟨W, hw, hzw⟩ := hcov hz
  have he : ∀ᶠ i in (Ultrafilter.of (atTop : Filter (Finset B)) : Filter (Finset B)), x i ∈ W := by
    have hm := hle ((ho _ hw).mem_nhds hzw)
    unfold f at hm
    rwa [Ultrafilter.coe_map, mem_map] at hm
  let w : B := ⟨W,hw⟩
  obtain ⟨i, hi, hi'⟩ := (he.and ((eventually_ge_atTop ({w} : Finset B)).filter_mono
    (Ultrafilter.of_le _))).exists
  exact hx' i w (hi' (Finset.mem_singleton_self w)) hi

private theorem cyl_limit (f : Ultrafilter ChenDcpo) {t u : ℝ} (htu : t < u) (hu : u < 1)
    {B : Mask} {n : ℕ} (hf : cyl u B n ∈ f) :
    ∃ p ∈ cyl t B n, (f : Filter ChenDcpo) ≤ 𝓝 p := by
  have he (j : ℕ) : ∃ S, ∀ᶠ x in (f : Filter ChenDcpo), x.val.A j = S :=
    Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_,rfl⟩)
  choose A ha using he
  have hmem : ∀ᶠ x in (f : Filter ChenDcpo), x ∈ cyl u B n := hf
  have hsub (j) (hj : j < n) : A j ⊆ B j := by
    obtain ⟨x, hx, hx'⟩ := (hmem.and (ha j)).exists
    exact hx' ▸ hx.2 j hj
  have hex : ∃ p : ChenDcpo, p ∈ cyl t B n ∧ p.val.h ≤ max u 0 ∧
      ∀ j, A j ⊆ p.val.A j := by
    by_cases ht : t < 0
    · exact ⟨ground A, ⟨ht,hsub⟩, le_max_right _ _, fun _ ↦ Finset.Subset.refl _⟩
    have hpos := le_of_not_gt ht
    have hfit : Fits u A := by
      intro j
      obtain ⟨x, hx, hx'⟩ := (hmem.and (ha j)).exists
      rw [← hx']
      exact (x.val.fits (hpos.trans_lt (htu.trans hx.1)) j).trans_le (cap_anti hx.1.le j)
    obtain ⟨q, hq, hqu⟩ := exists_rat_btwn htu
    obtain ⟨p, hp, hs, hm⟩ := realize n (hpos.trans_lt hq) hqu hu.le hfit
    exact ⟨p, ⟨hq.trans_eq hp.symm, fun j hj ↦ (hm j hj).le.trans (hsub j hj)⟩,
      hp.le.trans (hqu.le.trans (le_max_left _ _)), hs⟩
  obtain ⟨p, hp, hh, hA⟩ := hex
  refine ⟨p, hp, fun U hU ↦ ?_⟩
  obtain ⟨W, hw, ho, hpw⟩ := mem_nhds_iff.mp hU
  obtain ⟨r, hr, k, hk⟩ := ho _ hpw
  have hm : ∀ᶠ x in (f : Filter ChenDcpo), ∀ j ∈ Finset.range k, x.val.A j = A j :=
    (eventually_all_finset _).mpr fun j _ ↦ ha j
  apply mem_of_superset (hmem.and hm)
  rintro x ⟨hx, hx'⟩
  exact hw (hk ⟨hr.trans_le (hh.trans (max_le hx.1.le x.val.low)), fun j hj ↦
    (hx' j (Finset.mem_range.mpr hj)).le.trans (hA j)⟩)

instance : CoreCompactSpace ChenDcpo where
  exists_wayBelowOpen U ho x hx := by
    obtain ⟨t, ht, n, hn⟩ := ho x hx
    obtain ⟨u, htu, hu⟩ := exists_between ht
    refine ⟨cyl u x.val.A n, open_cyl _ _ _, ⟨hu, fun _ _ ↦ Finset.Subset.refl _⟩,
      way_of_limit (fun _ hy ↦ hn ⟨htu.trans hy.1, hy.2⟩) ?_⟩
    intro f hf
    obtain ⟨p, hp, hl⟩ := cyl_limit f htu (hu.trans x.val.high) hf
    exact ⟨p, hn hp, hl⟩

end TopologyByExample.ChenDcpo
