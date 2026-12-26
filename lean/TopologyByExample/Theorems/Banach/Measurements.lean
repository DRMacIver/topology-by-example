/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.LocallyConvex.SeparatingDual
public import Mathlib.Analysis.Normed.Affine.AddTorsorBases
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Basic.Denumerable

/-!
# Independent coordinates separating a second countable subset

Take a maximal independent system of linear measurements on the direction
space of the affine hull. It separates that space. A countable subsystem
already distinguishes every pair in the given set, and independence makes
every finite projection of the affine hull surjective.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Banach

universe u

variable {E : Type u} [AddCommGroup E] [Module ℝ E]

/-- Independent real linear measurements realise every list of values. -/
theorem surjective_pi_of_linearIndependent {ι : Type*} [Finite ι]
    {f : ι → E →ₗ[ℝ] ℝ} (hf : LinearIndependent ℝ f) :
    Function.Surjective (LinearMap.pi f) := by
  classical
  let _ := Fintype.ofFinite ι
  have decomp (x : ι → ℝ) : x = ∑ i, x i • Pi.single i (1 : ℝ) := by
    ext i
    simp [Finset.sum_apply, Pi.single_apply]
  rw [← LinearMap.dualMap_injective_iff, ← LinearMap.ker_eq_bot]
  refine LinearMap.ker_eq_bot'.mpr fun g hg ↦ ?_
  have hsum : ∑ i, g (Pi.single i 1) • f i = 0 := by
    ext x
    have he : g (LinearMap.pi f x) = 0 := DFunLike.congr_fun hg x
    rw [decomp (LinearMap.pi f x), map_sum] at he
    simpa [LinearMap.sum_apply, mul_comm] using he
  have hzero := Fintype.linearIndependent_iff.mp hf _ hsum
  ext x
  exact hzero x

variable [TopologicalSpace E] [SeparatingDual ℝ E]

private theorem separators (S : Submodule ℝ E) (hi : ¬ FiniteDimensional ℝ S) :
    ∃ (ι : Type u) (_ : Infinite ι) (f : ι → E →L[ℝ] ℝ),
      LinearIndependent ℝ (fun i ↦ (f i).toLinearMap.comp S.subtype) ∧
        ∀ x : S, (∀ i, f i x = 0) → x = 0 := by
  let p := fun g : E →L[ℝ] ℝ ↦ g.toLinearMap.comp S.subtype
  obtain ⟨ι, f, -, hspan, hind⟩ := exists_linearIndependent' ℝ p
  have hsep (x : S) (hx : ∀ i, f i x = 0) : x = 0 := by
    by_contra hn
    obtain ⟨g, hg⟩ := SeparatingDual.exists_ne_zero (R := ℝ)
      (show x.val ≠ 0 from fun h ↦ hn (Subtype.ext h))
    have hm : p g ∈ Submodule.span ℝ (range (p ∘ f)) := by
      rw [hspan]
      exact Submodule.subset_span (mem_range_self g)
    apply hg
    change p g x = 0
    refine Submodule.span_induction (p := fun l _ ↦ l x = 0) ?_ ?_ ?_ ?_ hm
    · rintro _ ⟨i, rfl⟩
      exact hx i
    · rfl
    · intro a b _ _ ha hb
      simp [ha, hb]
    · intro c a _ ha
      simp [ha]
  refine ⟨ι, ?_, f, hind, hsep⟩
  by_contra! h
  let : Finite ι := h
  let L := LinearMap.pi (p ∘ f)
  exact hi (FiniteDimensional.of_injective L (LinearMap.ker_eq_bot.mp
    (LinearMap.ker_eq_bot'.mpr fun x hx ↦ hsep x (congrFun hx))))

/-- On an infinite-dimensional second countable subset there are countably
many continuous coordinates separating points and independent on the
direction of its affine hull. -/
theorem exists_independent_measurements {K : Set E} [SecondCountableTopology K]
    (hi : ¬ FiniteDimensional ℝ (vectorSpan ℝ K)) :
    ∃ f : ℕ → E →L[ℝ] ℝ, InjOn (fun x n ↦ f n x) K ∧
      LinearIndependent ℝ (fun n ↦ (f n).toLinearMap.comp (vectorSpan ℝ K).subtype) := by
  obtain ⟨ι, hι, f, hind, hsep⟩ := separators _ hi
  let U := fun i ↦ {p : K × K | f i p.1 ≠ f i p.2}
  have ho (i) : IsOpen (U i) := isOpen_ne_fun
    ((f i).continuous.comp (continuous_subtypeVal.comp continuous_fst))
    ((f i).continuous.comp (continuous_subtypeVal.comp continuous_snd))
  let D := {p : K × K | p.1 ≠ p.2}
  have hcov : D ⊆ ⋃ i, U i := by
    rintro ⟨x, y⟩ hxy
    by_contra h
    apply hxy
    apply Subtype.ext
    apply sub_eq_zero.mp
    exact congrArg Subtype.val (hsep ⟨x.val - y.val,
      vsub_mem_vectorSpan ℝ x.property y.property⟩ fun i ↦ by
        change f i (x.val - y.val) = 0
        rw [map_sub, sub_eq_zero]
        exact not_not.mp fun hn ↦ h (mem_iUnion.mpr ⟨i, hn⟩))
  obtain ⟨s, hs, hsc⟩ := (HereditarilyLindelofSpace.isLindelof D).elim_countable_subcover
    U ho hcov
  obtain ⟨t, -, ht, hti⟩ := (infinite_univ (α := ι)).exists_subset_countable_infinite
  let : Infinite ↥(s ∪ t) := (hti.mono subset_union_right).to_subtype
  let : Countable ↥(s ∪ t) := (hs.union ht).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ ↥(s ∪ t)) := nonempty_equiv_of_countable
  refine ⟨fun n ↦ f (e n), ?_, hind.comp _ (Subtype.val_injective.comp e.injective)⟩
  intro x hx y hy he
  by_contra hn
  obtain ⟨i, hi', hxy⟩ := mem_iUnion₂.mp
    (hsc (show ((⟨x, hx⟩, ⟨y, hy⟩) : K × K) ∈ D from
      fun h ↦ hn (congrArg Subtype.val h)))
  obtain ⟨j, hj⟩ := e.surjective ⟨i, Or.inl hi'⟩
  have he' : f (e j) x = f (e j) y := congrFun he j
  rw [hj] at he'
  exact hxy he'

omit [TopologicalSpace E] [SeparatingDual ℝ E] in
/-- A convex set with independent coordinates projects onto a convex set
with nonempty interior on every finite list of those coordinates. -/
theorem interior_projection {K : Set E} (hk : K.Nonempty) (hc : Convex ℝ K)
    {ι : Type*} [Finite ι] (p : E →ₗ[ℝ] (ι → ℝ))
    (hs : Function.Surjective (p.comp (vectorSpan ℝ K).subtype)) :
    (interior (p '' K)).Nonempty := by
  let _ := Fintype.ofFinite ι
  rw [(hc.linear_image p).interior_nonempty_iff_affineSpan_eq_top,
    AffineSubspace.affineSpan_eq_top_iff_vectorSpan_eq_top_of_nonempty ℝ _ _ (hk.image p)]
  have h := LinearMap.range_eq_top.mpr hs
  rw [LinearMap.range_comp, Submodule.range_subtype] at h
  exact (p.toAffineMap.map_vectorSpan (s := K)).symm.trans h

end TopologyByExample.Banach
