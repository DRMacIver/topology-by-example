/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Shrinking

/-!
# The compact graph limit and fibre interpolation

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace
open PolishSpaces PseudoArcChains OpenProblems.Solutions.PseudoArcExtension

variable {X : Type*} [MetricSpace X] {U : ℕ → Set (X × X)}

/-- A fixed section which hits each level in a compact set hits their intersection there. -/
theorem full_section (hd : ∀ n, closure (U (n + 1)) ⊆ U n) {A : Set X} (hc : IsCompact A)
    {f : X → X × X} (hf : Continuous f) (hm : ∀ n, ∃ x ∈ A, f x ∈ U n) :
    ∃ x ∈ A, ∀ n, f x ∈ U n := by
  let S (n) := A ∩ (f ⁻¹' closure (U n))
  have hs (n) : IsClosed (S n) := hc.isClosed.inter (isClosed_closure.preimage hf)
  have hdec (n) : S (n + 1) ⊆ S n :=
    fun _ h ↦ ⟨h.1, subset_closure (hd n h.2)⟩
  have hne (n) : (S n).Nonempty := by
    obtain ⟨x, hx, hx'⟩ := hm n
    exact ⟨x, hx, subset_closure hx'⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    S hdec hne (hc.inter_right (isClosed_closure.preimage hf)) hs
  exact ⟨x, (mem_iInter.mp hx 0).1, fun n ↦ hd n (mem_iInter.mp hx (n + 1)).2⟩

theorem unique_section (h : ∀ n, Narrow (U n) (1 / (n + 1 : ℝ))) {x y z : X}
    (hy : ∀ n, (x, y) ∈ U n) (hz : ∀ n, (x, z) ∈ U n) : y = z := by
  by_contra e
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr e)
  exact hn.not_ge (h n _ _ _ (hy n) (hz n)).le

variable {B : Type*} [MetricSpace B] (d e : Projection X B)

/-- Fibre interpolation. If an open relation admits a homeomorphism between each
pair of corresponding parts, a single homeomorphism respecting the partitions
can be chosen in the relation. Its action on one part may be prescribed. -/
theorem Projection.interpolate [CompactSpace X] [ConnectedSpace X] [CompactSpace B]
    {H R : Set (X × X)} (hH : Prescribed d e H) (hp : H ⊆ R) (hf : FineChains X)
    (hr : IsOpen R) (ha : ∀ b, Admits (d.part b) (e.part b) R) :
    ∃ u : X ≃ₜ X, (∀ x, e.q (u x) = d.q x) ∧ (∀ x, (x, u x) ∈ R) ∧
      ∀ x y, (x, y) ∈ H → u x = y := by
  obtain ⟨U, h₀, hd, hv, hh, hu, hk⟩ := shrinking hH hp hf hr ha
  have full (x : X) : ∃ y ∈ e.part (d.q x), ∀ n, (x, y) ∈ U n := by
    refine full_section hd (e.part _).isCompact (continuous_const.prodMk continuous_id) ?_
    intro n
    obtain ⟨u, h⟩ := hu n (d.q x)
    let a := (⟨x, d.own x⟩ : (d.part (d.q x) : Set X))
    exact ⟨_, (u a).property, h a⟩
  choose f hpart hmem using full
  have eq (x) := (e.mem _ _).mp (hpart x)
  have hinj : Function.Injective f := by
    intro x y he
    exact unique_section (U := fun n ↦ Prod.swap ⁻¹' U n) hh
      (x := f x) (hmem x) (by rw [he]; exact hmem y)
  have hsur : Function.Surjective f := by
    intro y
    have hm (n) : ∃ x ∈ d.part (e.q y), (x, y) ∈ U n := by
      obtain ⟨u, h⟩ := (hu n (e.q y)).swap
      let b := (⟨y, e.own y⟩ : (e.part (e.q y) : Set X))
      exact ⟨_, (u b).property, h b⟩
    obtain ⟨x, -, hx⟩ := full_section hd (d.part _).isCompact
      (f := fun x ↦ (x, y)) (continuous_id.prodMk continuous_const) hm
    exact ⟨x, unique_section hv (hmem x) hx⟩
  have hcont : Continuous f := by
    apply continuous_of_isClosed_graph
    have eg : Function.graph f = ⋂ n, closure (U n) := by
      ext ⟨x, y⟩
      change f x = y ↔ _
      constructor
      · rintro rfl
        exact mem_iInter.mpr fun n ↦ subset_closure (hmem x n)
      · intro h
        exact unique_section hv (hmem x) fun n ↦ hd n (mem_iInter.mp h (n + 1))
    rw [eg]
    exact isClosed_iInter fun _ ↦ isClosed_closure
  let u := Equiv.ofBijective f ⟨hinj, hsur⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := u) hcont, eq, fun x ↦ h₀ (hmem x 0),
    fun x _ h ↦ unique_section hv (hmem x) fun n ↦ hk n h⟩

end TopologyByExample.FibreInterpolation
