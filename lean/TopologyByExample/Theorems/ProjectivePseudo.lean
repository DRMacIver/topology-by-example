/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveSizes
public import TopologyByExample.Theorems.PseudoIntersectionCompactness
import TopologyByExample.Theorems.OmegaLindelofPowers
import TopologyByExample.Operators.CoverSelection

/-!
# The pseudointersection number as a threshold for projective γ selection

The pseudointersection principle applies directly to a countable ω-cover.
For sharpness, realize a family without an infinite pseudointersection as
a subspace of Cantor space, and use the clopen coordinate tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample

open SelectionPrinciples CoverGames CardinalCharacteristics

/-- An ω-Lindelöf space smaller than the pseudointersection number is a γ-space. -/
theorem SelectionPrinciples.OmegaGamma.of_small {X : Type} [TopologicalSpace X]
    (h : CountableSubcover .omega X) (hc : #X < pseudoIntersectionNumber) :
    OmegaGamma X := by
  intro U hu
  obtain ⟨T, ht, he⟩ := h.thin_omega (fun V : U ↦ V.val)
    (fun V ↦ hu.1.isOpen _ V.property) (by
      intro s hs
      obtain ⟨V, hv, hs'⟩ := hu.2.finite_subset hs.toFinset
      exact ⟨⟨V, hv⟩, by simpa only [Finite.coe_toFinset] using hs'⟩)
  have := ht.to_subtype
  obtain ⟨u, hm⟩ := exists_eventually_of_lt_pseudoIntersectionNumber hc
    (fun x (V : T) ↦ x ∈ V.val.val) (by
      intro J
      obtain ⟨V, hv, hs⟩ := he J J.finite_toSet
      exact ⟨⟨V, hv⟩, fun _ hx ↦ hs hx⟩)
  let A (n : ℕ) := (u n).val.val
  have ha (n) : A n ∈ U := (u n).val.property
  exact ⟨_, range_subset_iff.mpr ha, range_mem_gammaCovers_of_eventually A
    (fun n ↦ hu.1.isOpen _ (ha n)) (fun n e ↦ hu.1.not_univ (e ▸ ha n)) hm⟩

private theorem gamma_of_membership_tests {F : Set (Set ℕ)}
    (hs : HasSFIP F) (g : F → ℕ → Bool)
    (hg : ∀ a n, g a n = true ↔ n ∈ a.val) (h : OmegaGamma (range g)) :
    HasPseudoIntersection F := by
  classical
  by_contra hn
  let U (n : ℕ) := {x : range g | x.val n = true}
  let B := {n | U n = univ}
  have hb : B.Finite := by
    by_contra hB
    refine hn ⟨B, hB, fun a ha ↦ ?_⟩
    change (B \ a).Finite
    refine (Set.finite_empty : (∅ : Set ℕ).Finite).subset fun n h ↦ ?_
    have hm : rangeFactorization g ⟨a, ha⟩ ∈ U n :=
      (show U n = univ from h.1).symm ▸ mem_univ _
    exact (h.2 ((hg ⟨a, ha⟩ n).mp hm)).elim
  let V := U '' Bᶜ
  have hv : V ∈ omegaCovers (range g) := by
    apply mem_omegaCovers_of_forall_finset_subset
    · rintro _ ⟨n, _, rfl⟩
      exact (isOpen_discrete ({true} : Set Bool)).preimage
        (show Continuous (fun x : range g ↦ x.val n) from
          (continuous_apply n).comp continuous_subtypeVal)
    · rintro ⟨n, hnb, hn⟩
      exact hnb hn
    intro J
    let A (x : range g) := (rangeSplitting g x).val
    have hJ : (J.image A : Set (Set ℕ)) ⊆ F := by
      intro a ha
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp ha
      exact (rangeSplitting g x).property
    obtain ⟨n, hn, hnb⟩ := ((hs _ hJ).sdiff hb).nonempty
    refine ⟨U n, mem_image_of_mem _ hnb, fun x hx ↦ ?_⟩
    have ht := (hg (rangeSplitting g x) n).mpr
      (mem_iInter₂.mp hn _ (Finset.mem_image_of_mem A hx))
    rw [apply_rangeSplitting g x] at ht
    exact ht
  obtain ⟨W, hw, hW⟩ := h V hv
  obtain ⟨A, ha, hi⟩ := hW.2.exists_injective_seq
  choose m _ hm using fun k ↦ hw (ha k)
  have hmi : Injective m := by
    intro i j e
    exact hi ((hm i).symm.trans ((congrArg U e).trans (hm j)))
  refine hn ⟨range m, infinite_range_of_injective hmi, fun a ha' ↦ ?_⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp
    (hW.2.eventually_mem_of_injective ha hi (rangeFactorization g ⟨a, ha'⟩))
  change (range m \ a).Finite
  refine ((finite_Iio k).image m).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hia⟩
  refine mem_image_of_mem m (show i < k from lt_of_not_ge fun hi ↦ hia ?_)
  exact (hg ⟨a, ha'⟩ _).mp (show rangeFactorization g ⟨a, ha'⟩ ∈ U (m i) by
    rw [hm]; exact hk i hi)

/-- A subspace of Cantor space of size at most the pseudointersection number
can fail the γ property. -/
theorem exists_not_gamma_at_pseudoIntersectionNumber :
    ∃ C : Set (ℕ → Bool), #C ≤ pseudoIntersectionNumber ∧ ¬OmegaGamma C := by
  classical
  obtain ⟨F, hs, hn, he⟩ := pseudoIntersectionNumber_exists_witness
  let g (a : F) (n : ℕ) := decide (n ∈ a.val)
  exact ⟨range g, mk_range_le.trans_eq he, fun h ↦ hn
    (gamma_of_membership_tests hs g (fun _ _ ↦ decide_eq_true_iff) h)⟩

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every space smaller than the pseudointersection number is projectively γ. -/
theorem ProjectivelyGamma.of_small (h : #X < lift.{u} pseudoIntersectionNumber) :
    ProjectivelyGamma X := by
  intro Y _ _ _ f _ hs
  let := metrizableSpaceMetric Y
  exact OmegaGamma.of_small (countableSubcover_omega_iff_lindelof_fin.mpr
    fun _ ↦ inferInstance) (Projectively.smaller_of_surjection hs h)

/-- Exact size criterion for a discrete space to be projectively γ. -/
theorem ProjectivelyGamma.discrete_iff [DiscreteTopology X] :
    ProjectivelyGamma X ↔ #X < lift.{u} pseudoIntersectionNumber := by
  refine ⟨fun h ↦ ?_, of_small⟩
  obtain ⟨C, hc, hn⟩ := exists_not_gamma_at_pseudoIntersectionNumber
  rcases isEmpty_or_nonempty C with he | he
  · exact (hn OmegaGamma.of_countable).elim
  exact (Projectively.smaller_of_discrete h (Y := C) hn).trans_le (lift_le.mpr hc)

/-- When 𝔭 equals the continuum, every space of size below the continuum is projectively γ. -/
theorem ProjectivelyGamma.of_small_of_p_eq_c (hp : pseudoIntersectionNumber = 𝔠)
    (h : #X < 𝔠) : ProjectivelyGamma X := by
  apply of_small
  rwa [hp, lift_continuum]

end TopologyByExample
