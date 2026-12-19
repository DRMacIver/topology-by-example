/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedRay.Base
import TopologyByExample.Theorems.RigidCountableHomotopy
import Mathlib.RingTheory.Noetherian.Basic

/-!
# Obstructions to finite generation from repeated retracts

Every loop in the ray of copies has bounded image along the ray. Retraction onto a
sufficiently distant copy therefore kills any given finite family of loops. If the loops
generated the fundamental group, the retraction would induce the trivial homomorphism
at every basepoint, including those on the copy it fixes.

On integral homology, consider the classes killed by all retractions from the nth
one onwards. These submodules form an increasing chain. A nonzero torsion class from
the nth copy survives the nth retraction and dies under all later ones, which factor
through a point on this copy. The chain therefore cannot stabilize.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open CategoryTheory Filter Function

namespace TopologyByExample.AttachedRay

variable {K X : Type} [TopologicalSpace K] [TopologicalSpace X]

private theorem simplyConnected_of_trivial_retraction [PathConnectedSpace X]
    [PathConnectedSpace K] (i : C(K, X)) (r : C(X, K)) (hi : LeftInverse r i)
    (x : X) (h : ∀ g, FundamentalGroup.map r x g = 1) : SimplyConnectedSpace K := by
  refine simply_connected_iff_loops_nullhomotopic.mpr ⟨inferInstance, fun k p ↦ ?_⟩
  let α : FundamentalGroupoid.mk (i k) ≅ FundamentalGroupoid.mk x :=
    (Groupoid.isoEquivHom ..).symm ⟦PathConnectedSpace.somePath (i k) x⟧
  let F := FundamentalGroupoid.map r
  have hz (g : FundamentalGroup X (i k)) : FundamentalGroup.map r (i k) g = 1 := by
    apply (F.mapIso α).conj.injective
    exact (congrArg End.of (F.map_conj α g)).symm.trans
      ((h (α.conj g)).trans (map_one (F.mapIso α).conj).symm)
  let a := FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk p)
  have ha : a = 1 := by
    rw [← fundamental_leftInverse i r hi k a]
    unfold FundamentalGroup.mapOfEq
    rw [MonoidHom.comp_apply, hz, map_one]
  exact Path.Homotopic.Quotient.eq.mp (congrArg End.asHom ha)

/-- If every loop becomes constant under all sufficiently late retractions onto a
path-connected space with nontrivial fundamental group, no finite family generates. -/
theorem not_fg_pi1_of_retractions [PathConnectedSpace X] [PathConnectedSpace K]
    (i : ℕ → C(K, X)) (r : ℕ → C(X, K)) (hi : ∀ n, LeftInverse (r n) (i n))
    (hc : ∀ (x : X) (p : Path x x), ∀ᶠ n in atTop, ∀ t, r n (p t) = r n x)
    (h : ¬SimplyConnectedSpace K) : ¬FinitelyGeneratedFundamentalGroupSpace X := by
  intro hfg
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨s, hs, hfin⟩ := Group.fg_iff.mp (hfg.out x)
  have hall : ∀ᶠ n in atTop, ∀ g ∈ s, FundamentalGroup.map (r n) x g = 1 := by
    refine (eventually_all_finite hfin).mpr fun g _ ↦ ?_
    rcases g with ⟨q⟩
    refine Quotient.inductionOn q fun p ↦ ?_
    filter_upwards [hc x p] with n hn
    apply congrArg End.of
    apply Quotient.sound
    exact ⟨(Path.Homotopy.refl (Path.refl (r n x))).cast (by ext t; exact (hn t).symm) rfl⟩
  obtain ⟨n, hn⟩ := hall.exists
  have hker : Subgroup.closure s ≤ (FundamentalGroup.map (r n) x).ker :=
    (Subgroup.closure_le _).mpr (fun {g} hg ↦ hn g hg)
  rw [hs] at hker
  exact h (simplyConnected_of_trivial_retraction (i n) (r n) (hi n) x
    fun g ↦ hker (Subgroup.mem_top g))

/-- A nonzero class killed by the map to a point obstructs finite generation
when each retraction collapses all the earlier copies. -/
theorem not_finite_of_retractions (i : ℕ → C(K, X)) (r : ℕ → C(X, K))
    (hi : ∀ n, LeftInverse (r n) (i n)) (b : K)
    (hc : ∀ n m : ℕ, n < m → ∀ k, r m (i n k) = b)
    (d : ℕ) (a : SingularHomology ℤ K d) (ha : a ≠ 0)
    (hpt : singularHomologyMap ℤ (ContinuousMap.const K ()) d a = 0) :
    ¬Module.Finite ℤ (SingularHomology ℤ X d) := by
  intro hfg
  let V : ℕ →o Submodule ℤ (SingularHomology ℤ X d) :=
    { toFun := fun n ↦ ⨅ m ≥ n, LinearMap.ker (singularHomologyMap ℤ (r m) d).hom
      monotone' := fun _ _ h ↦ le_iInf₂ fun m hm ↦ iInf₂_le m (h.trans hm) }
  obtain ⟨n, hn⟩ := monotone_stabilizes_iff_noetherian.mpr inferInstance V
  have hmem : singularHomologyMap ℤ (i n) d a ∈ V (n + 1) := by
    refine (Submodule.mem_iInf _).mpr fun m ↦ (Submodule.mem_iInf _).mpr fun hm ↦ ?_
    have he : (r m).comp (i n) =
        (ContinuousMap.const Unit b).comp (ContinuousMap.const K ()) :=
      ContinuousMap.ext (hc n m hm)
    change (singularHomologyMap ℤ (i n) d ≫ singularHomologyMap ℤ (r m) d) a = 0
    rw [← singularHomologyMap_comp, he, singularHomologyMap_comp,
      ConcreteCategory.comp_apply, hpt, map_zero]
  rw [← hn _ (Nat.le_succ n)] at hmem
  have hzero : (singularHomologyMap ℤ (i n) d ≫ singularHomologyMap ℤ (r n) d) a = 0 :=
    (iInf₂_le n (le_refl n) : V n ≤ LinearMap.ker (singularHomologyMap ℤ (r n) d).hom) hmem
  have he : (r n).comp (i n) = ContinuousMap.id K := ContinuousMap.ext (hi n)
  rw [← singularHomologyMap_comp, he, singularHomologyMap_id] at hzero
  exact ha hzero

/-- Integral torsion gives this obstruction since the homology of a point is torsion-free. -/
theorem not_fg_homology_of_retractions (i : ℕ → C(K, X)) (r : ℕ → C(X, K))
    (hi : ∀ n, LeftInverse (r n) (i n)) (b : K)
    (hc : ∀ n m : ℕ, n < m → ∀ k, r m (i n k) = b)
    (h : ¬TorsionFreeHomologySpace K) : ¬FinitelyGeneratedHomologySpace X := by
  intro hfg
  refine h ⟨fun d a k hk hka ↦ ?_⟩
  by_contra ha
  apply not_finite_of_retractions i r hi b hc d a ha _ (hfg.fg d)
  have : AcyclicSpace Unit := CWComplexes.contractible_acyclic
  exact CWComplexes.acyclic_torsionFreeHomology.out d _ k hk (by rw [← map_nsmul, hka, map_zero])

variable (b : K) [T1Space K]

/-- A ray of copies of a path-connected, non-simply-connected space has
infinitely generated fundamental group. -/
theorem not_fg_pi1 [PathConnectedSpace K] (h : ¬SimplyConnectedSpace K) :
    ¬FinitelyGeneratedFundamentalGroupSpace (Space b) := by
  refine not_fg_pi1_of_retractions (includeAt b) (retractAt b) (retractAt_includeAt b) ?_ h
  intro x p
  have hc : Continuous (fun t ↦ (p t).val.1) := by fun_prop
  obtain ⟨M, hM⟩ := (isCompact_range hc).bddAbove
  filter_upwards [tendsto_natCast_atTop_atTop.eventually (eventually_gt_atTop M)] with n hn
  have he (t) : retractAt b n (p t) = b :=
    retractAt_other b n _ (lt_of_le_of_lt (hM ⟨t, rfl⟩) hn).ne
  exact fun t ↦ (he t).trans (by rw [← p.source, he])

/-- Torsion in the homology of an attachment forces failure of finite generation
of total homology on the ray. -/
theorem not_fg_homology (h : ¬TorsionFreeHomologySpace K) :
    ¬FinitelyGeneratedHomologySpace (Space b) := by
  refine not_fg_homology_of_retractions (includeAt b) (retractAt b)
    (retractAt_includeAt b) b ?_ h
  intro n m hnm k
  exact retractAt_other b m _ (show (n : ℝ) ≠ (m : ℝ) by exact_mod_cast hnm.ne)

/-- Torsion in the homology of any copy survives in the ray. -/
theorem not_tf_homology (h : ¬TorsionFreeHomologySpace K) :
    ¬TorsionFreeHomologySpace (Space b) :=
  fun ht ↦ h (torsionFreeHomology_of_retract _ _ (retractAt_includeAt b 0) ht)

/-- Noncommuting elements of the fundamental group survive in the ray. -/
theorem not_abelian (h : ¬AbelianFundamentalGroupSpace K) :
    ¬AbelianFundamentalGroupSpace (Space b) :=
  fun _ ↦ h (abelianFundamentalGroupSpace_of_retract _ _ (retractAt_includeAt b 0))

/-- Torsion in the fundamental group survives in the ray. -/
theorem not_tf_pi1 (h : ¬TorsionFreeFundamentalGroupSpace K) :
    ¬TorsionFreeFundamentalGroupSpace (Space b) :=
  fun _ ↦ h (torsionFreeFundamentalGroupSpace_of_retract _ _ (retractAt_includeAt b 0))

end TopologyByExample.AttachedRay
