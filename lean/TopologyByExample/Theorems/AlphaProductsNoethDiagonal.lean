/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCountable
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Simultaneous convergence using the fourth property in a countable power

For every finite list of desired limits suppose one infinite subset
converges to them all. Pad the rows by the unused limit coordinates and
amalgamate in the countable power. One choice from each of the rows hit
is enough to obtain simultaneous convergence to all the desired limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology Filter

namespace TopologyByExample.Alpha.Joint

variable {X : Type*} [TopologicalSpace X]

/-- One infinite subset of S converges to every point of A. -/
def Possible (S A : Set X) : Prop :=
  ∃ T ⊆ S, T.Infinite ∧ ∀ x ∈ A, Converges x T

/-- It suffices to realize each finite subfamily of countably many limits. -/
theorem of_finite (h : Space .four (ℕ → X)) {S A : Set X} (hc : A.Countable)
    (hf : ∀ K : Set X, K.Finite → K ⊆ A → Possible S K) : Possible S A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ha
  · exact hf _ finite_empty Subset.rfl
  obtain ⟨x, rfl⟩ := hc.exists_eq_range ha
  choose T ht hi hv using fun n : ℕ ↦ hf _ ((finite_Iic n).image x) (image_subset_range x _)
  obtain ⟨w, hw, hm⟩ := choose_distinct (fun n ↦ T (Nat.unpair n).1) fun _ ↦ hi _
  let a (n j) := w (Nat.pair n j)
  have mem (n j) : a n j ∈ T n := by simpa only [Nat.unpair_pair] using hm (Nat.pair n j)
  let f (n : ℕ) (z : X) (k : ℕ) := if k ≤ n then z else x k
  let R (n : ℕ) := range (fun j ↦ f n (a n j))
  have hin (n : ℕ) : (R n).Infinite := by
    refine infinite_range_of_injective fun i j he ↦ ?_
    have he' : a n i = a n j := by simpa [f] using congrFun he 0
    exact (Prod.mk.inj (Nat.pairEquiv.injective (hw he'))).2
  have hlim (n : ℕ) : Converges x (R n) := by
    refine converges_pi fun k U hu ↦ ?_
    by_cases hkn : k ≤ n
    · refine ((hv n (x k) (mem_image_of_mem _ hkn) U hu).image (f n)).subset ?_
      rintro _ ⟨⟨j, rfl⟩, hj⟩
      refine ⟨a n j, ⟨mem n j, ?_⟩, rfl⟩
      simpa only [mem_preimage, eval, f, ite_eq_left hkn] using hj
    refine finite_empty.subset ?_
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact (hj (show f n (a n j) k ∈ U by
      simpa only [f, ite_eq_right hkn] using mem_of_mem_nhds hu)).elim
  obtain ⟨B, -, -, -, hb, hhit⟩ := h.out x R
    (fun n ↦ ⟨countable_range _, hin n, hlim n⟩) (by simp)
  let I := {n | (R n ∩ B).Nonempty}
  have hI : I.Infinite := hhit
  have ex (i : I) : ∃ j, f i.val (a i.val j) ∈ B := by
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := i.property
    exact ⟨j, hj⟩
  choose j hj using ex
  let g (i : I) := a i.val (j i)
  have hg : Injective g := fun _ _ he ↦
    Subtype.ext (Prod.mk.inj (Nat.pairEquiv.injective (hw he))).1
  have := hI.to_subtype
  refine ⟨range g, range_subset_iff.mpr fun i ↦ ht _ (mem _ _),
    infinite_range_of_injective hg, ?_⟩
  rintro _ ⟨k, rfl⟩ U hu
  have hbad := hb _ ((continuous_apply k).continuousAt.preimage_mem_nhds hu)
  refine ((((finite_Iio k).preimage (Subtype.val_injective (p := (· ∈ I))).injOn).image g).union
    (hbad.image (eval k))).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hn⟩
  rcases lt_or_ge i.val k with hik | hki
  · exact .inl ⟨i, hik, rfl⟩
  have he : f i.val (g i) k = g i := ite_eq_left hki
  exact .inr ⟨_, ⟨hj i, fun h ↦ hn (he ▸ (show f i.val (g i) k ∈ U from h))⟩, he⟩

end TopologyByExample.Alpha.Joint
