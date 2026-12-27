/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountablyCompactJones
import TopologyByExample.Theorems.NyikosExtensions.Luzin

/-!
# A small pair of points indistinguishable by continuous real functions

Use the double Jones construction on two disjoint closed sets with no
disjoint open neighbourhoods. Evaluating a continuous real function
simultaneously on every integer level gives a map to a countable power
of the real line. The closures of the two images intersect by normality
of the power. The identifications force every sequence in that intersection
to be constant. Its value is the value of the function at both ends.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open DoubleJones

variable {Y : Type} [TopologicalSpace Y]

/-- All real-valued continuous functions identify the ends of a double
Jones space if its two gluing sets cannot be separated by neighbourhoods. -/
public theorem equal_end_values {d : Data Y} (h : ¬ SeparatedNhds d.H d.K)
    {f : Space d → ℝ} (hf : Continuous f) : f .neg = f .pos := by
  let F (y : Y) (i : ℤ) := f (d.chart i y)
  have hF : Continuous F := continuous_pi fun i ↦ hf.comp (d.continuous_chart i)
  have hnd : ¬ Disjoint (closure (F '' d.H)) (closure (F '' d.K)) := by
    intro hd
    obtain ⟨U, V, hu, hv, hU, hV, hdis⟩ := normal_separation isClosed_closure isClosed_closure hd
    exact h ⟨_, _, hu.preimage hF, hv.preimage hF,
      fun _ hy ↦ hU (subset_closure (mem_image_of_mem _ hy)),
      fun _ hy ↦ hV (subset_closure (mem_image_of_mem _ hy)), hdis.preimage F⟩
  obtain ⟨w, hw, hw'⟩ := not_disjoint_iff_nonempty_inter.mp hnd
  have hs (i : ℤ) : w i = w (i + 1) := by
    have hc : IsClosed {u : ℤ → ℝ | u i = u (i + 1)} :=
      isClosed_eq (continuous_apply _) (continuous_apply _)
    by_cases hi : i % 2 = 0
    · refine closure_minimal ?_ hc hw
      rintro _ ⟨y, hy, rfl⟩
      exact congrArg f (d.chart_add_one_of_even hi hy)
    refine closure_minimal ?_ hc hw'
    rintro _ ⟨y, hy, rfl⟩
    exact congrArg f (d.chart_add_one_of_odd hi hy)
  have hc (i : ℤ) : w i = w 0 := by
    induction i with
    | zero => rfl
    | succ i ih => exact (hs _).symm.trans ih
    | pred i ih => rw [← ih, hs (-i - 1), sub_add_cancel]
  have he (p : Space d) (ht : ∀ U, IsOpen U → p ∈ U → ∃ i, ∀ y, d.chart i y ∈ U) :
      f p = w 0 := by
    by_contra hn
    obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := t2_separation hn
    obtain ⟨i, hi⟩ := ht _ (hu.preimage hf) hU
    obtain ⟨_, hw, y, -, rfl⟩ := mem_closure_iff.mp hw _
      (hv.preimage (continuous_apply i)) (show w i ∈ V from (hc i).symm ▸ hV)
    exact disjoint_left.mp hd (hi y) hw
  refine (he .neg ?_).trans (he .pos ?_).symm
  · intro U hu hn
    obtain ⟨i, hi⟩ := (d.isOpen_iff.mp hu).2.1 hn
    exact ⟨i, hi i le_rfl⟩
  intro U hu hp
  obtain ⟨i, hi⟩ := (d.isOpen_iff.mp hu).2.2 hp
  exact ⟨i, hi i le_rfl⟩

/-- Every infinite bound on the size of the original space also bounds
the size of the double Jones space. -/
public theorem mk_doubleJones_le (d : Data Y) {κ : Cardinal} (hκ : ℵ₀ ≤ κ)
    (h : #Y ≤ κ) : #(Space d) ≤ κ := by
  let g : Bool ⊕ (ℤ × Y) → Space d :=
    Sum.elim (fun b ↦ if b then .neg else .pos) (fun p ↦ .point p.1 p.2)
  have hs : Function.Surjective g := by
    rintro (_ | _ | ⟨n, y⟩)
    · exact ⟨.inl true, rfl⟩
    · exact ⟨.inl false, rfl⟩
    exact ⟨.inr (n, y), rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  simp only [mk_sum, mk_prod, lift_id]
  exact add_le_of_le hκ (mk_le_aleph0.trans hκ) (mul_le_of_le hκ (mk_le_aleph0.trans hκ) h)

/-- A separable regular first countable space of size at most ℵ₁ having
two distinct points indistinguishable by continuous real functions. -/
public theorem exists_small_pair :
    ∃ (J : Type) (_ : TopologicalSpace J), T3Space J ∧ FirstCountableTopology J ∧
      SeparableSpace J ∧ #J ≤ ℵ₁ ∧ ∃ a b : J, a ≠ b ∧
        ∀ f : J → ℝ, Continuous f → f a = f b := by
  obtain ⟨X, t, _, _, _, _, hn, hc⟩ := exists_small_nonnormal
  have he : ∃ d : Data X, ¬ SeparatedNhds d.H d.K := by
    by_contra! h
    exact hn ⟨fun H K hH hK hd ↦ h ⟨H, K, hH, hK, hd⟩⟩
  obtain ⟨d, hd⟩ := he
  have : Nonempty X := by
    by_contra! h
    exact hn inferInstance
  exact ⟨Space d, inferInstance, inferInstance, inferInstance, d.separableSpace,
    mk_doubleJones_le d aleph0_lt_aleph_one.le hc, .neg, .pos, by simp,
    fun _ hf ↦ equal_end_values hd hf⟩

end TopologyByExample.Nyikos
