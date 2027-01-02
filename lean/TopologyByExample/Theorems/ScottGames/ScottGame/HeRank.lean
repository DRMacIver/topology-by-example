/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Equivalence
public import TopologyByExample.Axioms.CichonDiagram
import all TopologyByExample.Spaces.HeOrder

/-!
# A sufficient hypothesis already encoded by the example of He

When the additivity of the ideal in HeOrder is ℵ₁, the original
HeDcpo itself refutes the countable lower covering assertion. It
is not necessary to establish the W property of that particular
space. The equivalence theorem supplies a new W counterexample.

We also compare He's cardinal with the uniformity of the meagre ideal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.ScottGame

open He CardinalCharacteristics

/-- Above any chosen height at any chosen rank there are points in
each given neighbourhood, provided we increase the height enough. -/
theorem all_ranks {x : HeDcpo} {K : Set HeDcpo} (h : K ∈ 𝓝 x) (a : Rank) :
    ∃ y ∈ K, y.rk = a := by
  obtain ⟨s, F, _, hF⟩ := HeDcpo.refine_nhds h
  obtain ⟨b, hb⟩ := (F.finite_toSet.image HeDcpo.ht).bddAbove
  obtain ⟨t, ht⟩ := exists_gt (max s b)
  obtain ⟨y, hy⟩ := HeDcpo.maximal_point t a
  obtain ⟨hs, hgt⟩ := max_lt_iff.mp (ht.trans_eq hy.height.symm)
  refine ⟨y, hF ⟨hs, fun z hz he ↦ ?_⟩, hy.rank⟩
  exact hgt.not_ge ((HeDcpo.ht_mono he).trans (hb (mem_image_of_mem _ hz)))

theorem not_covers_of_he (h : He.κ = ℵ₁) : ¬SmallCovers := by
  intro hc
  have : CoreCompactSpace HeDcpo := coreCompactSpace_of_locallyCompactSpace
  let x : HeDcpo := Classical.arbitrary _
  obtain ⟨K, ho, hx, hk⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_univ x (mem_univ _)
  obtain ⟨e⟩ := Cardinal.eq.mp (show #OmegaOne = #Rank by simp [OmegaOne, h])
  choose y hy hr using fun i ↦ all_ranks (ho.mem_nhds hx) (e i)
  obtain ⟨z, _, he⟩ := hc HeDcpo K univ hk isOpen_univ y hy
  obtain ⟨a, ha⟩ := later fun n ↦ (z n).rk
  obtain ⟨i, rfl⟩ := e.surjective a
  obtain ⟨n, hn⟩ := he i
  exact (ha n).not_ge ((hr i).symm.le.trans (HeDcpo.rk_anti (HeDcpo.spec_iff.mp hn)))

theorem not_sober_of_he (h : He.κ = ℵ₁) : ¬Sobriety :=
  mt equivalences.2.2.2.2.2.2.1.mp (not_covers_of_he h)

/-- Any set of words outside He's ideal bounds its additivity from above. -/
theorem kappa_le {S : Set He.Path} (hs : ¬He.Small S) : He.κ ≤ #S := by
  refine le_trans (b := #(range fun x : S ↦ ({x.val} : Set He.Path))) ?_ mk_range_le
  apply csInf_le'
  refine ⟨_, ?_, ?_, rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact He.small_one _
  rwa [show ⋃₀ range (fun x : S ↦ ({x.val} : Set He.Path)) = S by ext; simp]

/-- Every He-small family pulls back to a meagre set under the
coordinatewise residue map. -/
theorem small_meagre {S : Set He.Path} (hs : He.Small S) :
    IsMeagre (residue ⁻¹' S) := by
  classical
  obtain ⟨g, hg, hc⟩ := hs 0
  let M (p : ℕ × ℕ) : Mask := fun k ↦ if p.2 ≤ k then g p.1 k else Finset.univ
  have hm (p : ℕ × ℕ) : ∀ᶠ k in atTop, (M p k).card ≤ 2 ^ k := by
    filter_upwards [eventually_ge_atTop p.2] with k hk
    simpa [M, hk] using hg p.1 k
  apply (isMeagre_iUnion fun p ↦ mask_meagre (M p) (hm p)).mono
  intro x hx
  obtain ⟨j, hj⟩ := hc (residue x) hx
  obtain ⟨k, hk⟩ := eventually_atTop.mp hj
  refine mem_iUnion.mpr ⟨(j,k), fun l ↦ ?_⟩
  by_cases h : k ≤ l
  · simpa [M, h] using hk l h
  simp [M, h]

theorem kappa_le_nonmeagre : He.κ ≤ meagreUniformityNumber := by
  obtain ⟨S, hs, h⟩ : meagreUniformityNumber ∈ {k | ∃ S : Set (ℕ → ℕ), ¬IsMeagre S ∧ #S = k} :=
    csInf_mem ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  exact (kappa_le (S := residue '' S) fun hn ↦ hs ((small_meagre hn).mono
    (subset_preimage_image _ _))).trans (mk_image_le.trans h.le)

theorem not_sober_of_nonmeagre (h : meagreUniformityNumber = ℵ₁) : ¬Sobriety :=
  not_sober_of_he (le_antisymm (kappa_le_nonmeagre.trans h.le)
    (aleph_one_le_iff.mpr He.uncountable_κ))

end TopologyByExample.ScottGame
