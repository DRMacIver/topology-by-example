/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PunctureQuotient
public import TopologyByExample.Theorems.PunctureContraction
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An H-space dominated by a group after collapsing a closed subset

If the complement of a closed subset is homeomorphic to a punctured
group, and the whole space becomes contractible on deleting one point
of this complement, multiplication descends up to pointed homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CWComplexes

open scoped unitInterval

variable {X G : Type*} [TopologicalSpace X] [TopologicalSpace G] [Group G]
    [IsTopologicalGroup G]

/-- Pull multiplication back along a pointed homotopy domination by a group. -/
theorem hSpace_of_group_domination (b : X) (f : C(X, G)) (g : C(G, X))
    (K : C(I × X, X)) (h₀ : ∀ x, K (0, x) = x) (hb : ∀ t, K (t, b) = b)
    (h₁ : ∀ x, K (1, x) = g (f x)) : AdmitsHSpaceStructure X := by
  let M : C(X × X, X) := ⟨fun z ↦ g (f z.1 * (f b)⁻¹ * f z.2), by fun_prop⟩
  have hl (x : X) : M (b, x) = K (1, x) := by
    change g (f b * (f b)⁻¹ * f x) = _
    rw [mul_inv_cancel, one_mul, h₁]
  have hr (x : X) : M (x, b) = K (1, x) := by
    change g (f x * (f b)⁻¹ * f b) = _
    rw [inv_mul_cancel_right, h₁]
  have hm : M (b,b) = b := (hl b).trans (hb 1)
  refine ⟨⟨{
    hmul := M
    e := b
    hmul_e_e := hm
    eHmul := {
      toContinuousMap := ⟨fun z ↦ K (unitInterval.symm z.1, z.2), by fun_prop⟩
      map_zero_left := fun x ↦ by
        dsimp only
        rw [unitInterval.symm_zero]
        exact (hl x).symm
      map_one_left := fun x ↦ by
        dsimp only
        rw [unitInterval.symm_one]
        exact h₀ x
      prop' := ?_ }
    hmulE := {
      toContinuousMap := ⟨fun z ↦ K (unitInterval.symm z.1, z.2), by fun_prop⟩
      map_zero_left := fun x ↦ by
        dsimp only
        rw [unitInterval.symm_zero]
        exact (hr x).symm
      map_one_left := fun x ↦ by
        dsimp only
        rw [unitInterval.symm_one]
        exact h₀ x
      prop' := ?_ } }⟩⟩
  all_goals
    rintro t x (rfl : x = b)
    exact (hb _).trans hm.symm

/-- Contracting the puncture yields a pointed homotopy domination by a
compact group whenever the complement of the exceptional fibre is a punctured group. -/
theorem hSpace_of_puncture_group [T2Space X] [CompactSpace X] [T2Space G] [CompactSpace G]
    {A : Set X} (ha : IsClosed A) (hn : A.Nonempty) {p : G} (e : (Aᶜ : Set X) ≃ₜ ({p}ᶜ : Set G))
    {b : X} (hb : b ∉ A) [ContractibleSpace ({b}ᶜ : Set X)] : AdmitsHSpaceStructure X := by
  obtain ⟨f, hf, he⟩ := puncture_quotient ha hn e
  obtain ⟨K, h₀, hfix, y, hy⟩ := contract_away ha hb
  choose s hs using hf.surjective
  let g (z : G) := K (1, s z)
  have h₁ (x : X) : K (1, x) = g (f x) := by
    rcases he x (s (f x)) (hs _).symm with h | ⟨hx,hx'⟩
    · exact congrArg (fun w ↦ K (1, w)) h
    · exact (hy x hx).trans (hy _ hx').symm
  have hc : Continuous g := hf.continuous_iff.mpr
    ((K.continuous.comp (continuous_const.prodMk continuous_id)).congr h₁)
  exact hSpace_of_group_domination b f ⟨g,hc⟩ K h₀ hfix h₁

assert_standard_axioms hSpace_of_group_domination
assert_standard_axioms hSpace_of_puncture_group

end TopologyByExample.CWComplexes
