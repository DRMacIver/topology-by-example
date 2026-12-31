/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoSparseRequests
public import TopologyByExample.Theorems.GammaSelection
import TopologyByExample.Theorems.GammaJordan
import TopologyByExample.Theorems.OmegaLindelofPowers
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.GammaSelection

/-!
# The γ property of a sparse tower under 𝔭 = 𝔟

We prove the countable-cover version on the Michael modification.
The ordinary Cantor topology has countable ω-subcovers and inherits
this version by the identity map. No Lindelöf assumption about the
Michael modification is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal Topology TopologicalSpace

namespace TopologyByExample.Alpha.SparseScale

open CardinalCharacteristics SparseTower SelectionPrinciples GammaPair MichaelTower
  MichaelModification CoverGames

variable {x : BoundingIndex → Set ℕ}

/-- Every countable open ω-cover of the modification admits a sequence
of members eventually covering each point. -/
theorem countable_selection (h : pseudoIntersectionNumber = boundingNumber)
    (hx : IsSparseTower x) {U : Set (Set (Tower x))} (hu : U ∈ omegaCovers (Tower x))
    (hc : U.Countable) :
    ∃ V : ℕ → Set (Tower x), (∀ n, V n ∈ U) ∧ ∀ p, ∀ᶠ n in atTop, p ∈ V n := by
  classical
  choose f hlt hf using later h hx hu hc
  obtain ⟨a, -⟩ := above countable_empty
  let u (k : ℕ) := f^[k] a
  have hs (k : ℕ) : u (k + 1) = f (u k) := iterate_succ_apply' _ _ _
  have hm : StrictMono u := strictMono_nat_of_lt_succ fun k ↦ by rw [hs]; exact hlt _
  let B : Set BoundingIndex := {i | ∀ k, u k ≤ i}
  have hB : B.Nonempty := by
    obtain ⟨b, hb⟩ := above (countable_range u)
    exact ⟨b, fun k ↦ (hb _ (mem_range_self _)).le⟩
  let b := wellFounded_lt.min B hB
  have hb : ∀ k, u k ≤ b := wellFounded_lt.min_mem B hB
  have hmin (i) (hi : i ∈ B) : b ≤ i := not_lt.mp fun h ↦
    wellFounded_lt.not_lt_min B hi h
  have he (p) (hp : p ∈ segment x b) : ∀ᶠ n in atTop, p ∈ segment x (u n) := by
    rcases hp with hp | ⟨i, hi, rfl⟩
    · exact Eventually.of_forall fun _ ↦ .inl hp
    have hn : ¬∀ k, u k ≤ i := fun hi' ↦ (hmin i hi').not_gt hi
    obtain ⟨j, hj⟩ := not_forall.mp hn
    filter_upwards [eventually_ge_atTop j] with n hjn
    exact .inr ⟨i, (lt_of_not_ge hj).trans_le (hm.monotone hjn), rfl⟩
  let P (k : ℕ) (V : Set (Tower x)) :=
    ∀ i, (∀ t ≥ k, t ∈ x i → t ∈ x b) → spike x i ∈ V
  have hmono (j k : ℕ) (hjk : j ≤ k) (V) (hv : P k V) : P j V :=
    fun i h' ↦ hv i fun t ht ↦ h' t (hjk.trans ht)
  have hchoose (k : ℕ) (F : Set (Tower x)) (hF : F.Finite) (hsF : F ⊆ segment x b) :
      ∃ V ∈ U, F ⊆ V ∧ P k V := by
    obtain ⟨n, hn⟩ := ((eventually_all_finite hF).mpr fun p hp ↦ he p (hsF hp)).exists
    obtain ⟨N, hN⟩ := (hx.almostSubset_of_le (hb (n + 1))).bddAbove
    obtain ⟨V, hv, hsub, hv'⟩ := hf (u n) (max k (N + 1)) F hF hn
    refine ⟨V, hv, hsub, fun i hi ↦ hv' i fun t ht hti ↦ ?_⟩
    rw [← hs]
    obtain ⟨hkt, hNt⟩ := max_le_iff.mp ht
    exact by_contra fun h ↦ (Nat.not_succ_le_self N) (hNt.trans (hN ⟨hi t hkt hti, h⟩))
  obtain ⟨V, hv, hp, he'⟩ := requests (segment_small (x := x) h b) hc P hmono hchoose
  refine ⟨V, hv, fun p ↦ ?_⟩
  rcases mem p with hp' | ⟨i, hi⟩
  · exact he' p (.inl ⟨⟨out p, hp'⟩, rfl⟩)
  have : p = spike x i := injective_out hi.symm
  subst p
  rcases lt_or_ge i b with hi | hi
  · exact he' _ (.inr ⟨i, hi, rfl⟩)
  obtain ⟨N, hN⟩ := (hx.almostSubset_of_le hi).bddAbove
  filter_upwards [eventually_gt_atTop N] with k hk
  exact hp k i fun t ht hti ↦ by_contra fun h ↦ (hk.trans_le ht).not_ge (hN ⟨hti, h⟩)

/-- The same supports with the ordinary subspace topology of Cantor space. -/
def labels (x : BoundingIndex → Set ℕ) : Set Bits := core ∪ range (bits ∘ x)

/-- The union of the tower and the finite supports is a γ-set. -/
theorem gamma (h : pseudoIntersectionNumber = boundingNumber) (hx : IsSparseTower x) :
    GerlitsNagy (labels x) := by
  classical
  apply selectionS1_of_omegaGamma
  intro U hu
  have hl : CountableSubcover .omega (labels x) :=
    countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance
  obtain ⟨V, hv, hc, hcov⟩ := hl.out U (by
    refine ⟨hu.1.nonempty, hu.1.isOpen, fun _ ↦ hu.1.not_univ, fun s hs ↦ ?_⟩
    have hs : s.Finite := hs
    simpa only [hs.coe_toFinset] using hu.2.finite_subset hs.toFinset)
  have hV : V ∈ omegaCovers (labels x) := mem_omegaCovers_of_forall_finset_subset
    (fun v h ↦ hu.1.isOpen v (hv h)) (fun h ↦ hu.1.not_univ (hv h))
    (fun s ↦ hcov s s.finite_toSet)
  let f (p : Tower x) : labels x := ⟨out p, p.property⟩
  have hf : Continuous f := IsInducing.subtypeVal.continuous_iff.mpr continuous_out
  have hs : Surjective f := fun b ↦ ⟨point b.val b.property, rfl⟩
  have hpre : ∀ v ∈ V, f ⁻¹' v ≠ Set.univ := fun v hm he ↦
    hV.1.not_univ (hs.preimage_injective (he.trans preimage_univ.symm) ▸ hm)
  obtain ⟨W, hw, he⟩ := countable_selection h hx
    (image_preimage_mem_omegaCovers_of_ne_univ hf hV hpre) (hc.image _)
  choose G hg heq using hw
  refine ⟨range G, range_subset_iff.mpr (fun n ↦ hv (hg n)),
    range_mem_gammaCovers_of_eventually G (fun n ↦ hu.1.isOpen _ (hv (hg n)))
      (fun n he ↦ hu.1.not_univ (he ▸ hv (hg n))) fun b ↦ ?_⟩
  obtain ⟨p, rfl⟩ := hs b
  filter_upwards [he p] with n hn
  exact (show p ∈ f ⁻¹' G n by rwa [show f ⁻¹' G n = W n from heq n])

end TopologyByExample.Alpha.SparseScale
