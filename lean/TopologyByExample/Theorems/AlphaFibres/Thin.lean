/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Subtraces
import all TopologyByExample.Theorems.AlphaRigidity.Boundary
import all TopologyByExample.Spaces.PsiPartitions
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Lifting a thinning from a deletion

Deleting the listed tips makes a common witness converge. By
taking only ground points numbered at least as high as their row
we have uniform thinning in the deletion. It lifts through the
map with its one countable exceptional fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.PsiPartitions.Data

open Alpha Alpha.Orthogonal PsiSpace

variable {I : Type} (A : Data I) {e : ℕ → I} {s : ℕ → ℕ → A.compactum}

private theorem frequent {w : ℕ → A.compactum} {D : Set ℕ}
    (h : ((Psi.ground (range A.trace) ⁻¹' range w) ∩ D).Infinite) (i : ℕ) :
    ∃ᶠ j in atTop, ∃ n ∈ D, i ≤ n ∧ w j = ↑(A.pt n) := by
  refine frequently_atTop.mpr fun N ↦ ?_
  obtain ⟨n, ⟨⟨j, hj⟩, hn⟩, hm⟩ := h.exists_notMem_finite
    ((finite_Iio i).union (((finite_Iio N).image w).preimage (Psi.injective _).injOn))
  refine ⟨j, le_of_not_gt fun he ↦ hm (.inr ⟨j, he, hj⟩),
    n, hn, le_of_not_gt fun h ↦ hm (.inl h), hj⟩

/-- A common witness against all tips outside the list suffices. -/
theorem thin_subtraces (he : Injective e)
    (hs : ∀ i, Tendsto (s i) atTop (𝓝 (A.compactTip (e i)))) {D : Set ℕ}
    (hd : Avoids (A.trace '' (range e)ᶜ) D)
    (hi : {i | ((Psi.ground (range A.trace) ⁻¹' range (s i)) ∩ D).Infinite}.Infinite) :
    ThinRows (∞ : A.compactum) s := by
  have : T2Space A.Space := A.t2Space
  obtain ⟨q, hp, hq, hj, hf, hg⟩ := A.deletion (range e)
  have ht : FirstFibres q := by
    apply FirstFibres.of_countable hp hq
    intro p
    by_cases h : p = ∞
    · rw [h, hf]
      exact ((countable_range e).image _).insert _
    apply Subsingleton.countable
    intro a ha b hb
    change q a = p at ha
    change q b = p at hb
    exact hj (fun e ↦ h (ha.symm.trans e)) (fun e ↦ h (hb.symm.trans e)) (ha.trans hb.symm)
  apply ht.thin (A.tendsto_tips he) hs
  rw [show q ∞ = ∞ from hf.symm.subset (.inl rfl)]
  let f := Psi.ground (A.trace '' (range e)ᶜ)
  have hm : Converges ∞ (f '' D) := by
    apply (Psi.converges (A.image_almostDisjoint _) _).mpr
    rwa [preimage_image_eq _ (Psi.injective _)]
  obtain ⟨r, hr, hb⟩ := extraction_of_frequently_atTop
    (Nat.frequently_atTop_iff_infinite.mpr hi)
  choose c hc hc' using fun i ↦ extraction_of_frequently_atTop (A.frequent (hb i) i)
  refine ⟨r, c, hr, hc, fun U hu ↦ ?_⟩
  obtain ⟨N, hn⟩ := ((hm U hu).preimage (Psi.injective _).injOn).bddAbove
  filter_upwards [eventually_gt_atTop N] with i hi j
  obtain ⟨n, hd, he, ht⟩ := hc' i j
  rw [comp_apply, ht, hg]
  exact by_contra fun h ↦ hi.not_ge (he.trans (hn ⟨mem_image_of_mem _ hd, h⟩))

end TopologyByExample.PsiPartitions.Data
