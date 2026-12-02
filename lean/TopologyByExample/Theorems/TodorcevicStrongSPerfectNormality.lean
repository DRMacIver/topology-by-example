/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSClosureStrips
public import TopologyByExample.Theorems.TodorcevicStrongSClopenStrips

/-!
# Perfect normality of every finite power

For a closed set, the ambient closure differs from the actual closure only
inside finitely many countably bounded coordinate strips. The complement of
the ambient closure is a countable clopen union. The remaining open pieces
are covered by countably many clopen coordinate neighbourhoods, where the
smaller-power induction and the second-countable product theorem apply.
Thus every open set is a countable clopen union, which proves perfect normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicStrongS.Space

universe v

/-- The ambient code on finite or infinite tuples is continuous. -/
theorem continuous_tuple_code {ι : Type*} (u g : OmegaOne → ℕ → ℕ) :
    Continuous (fun x : ι → Space u g ↦ tupleCode u x) :=
  continuous_pi fun i ↦ (continuous_code u g).comp (continuous_apply i)

/-- Every open set in a finite power of the actual scale topology is a countable clopen union. -/
theorem sigmaClopen_finite_power_aux
    (u g : OmegaOne → ℕ → ℕ) (hu : Function.Injective u)
    (hstrip : HasClosureStripControl.{v} u g) (n : ℕ) :
    ∀ (ι : Type v) [Fintype ι], Fintype.card ι = n → ∀ U : Set (ι → Space u g),
      IsOpen U → IsSigmaClopen U := by
  classical
  let := zeroDimensionalSpace u g hu
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro ι _ hcard U hU
    cases isEmpty_or_nonempty ι with
    | inl hι =>
      let := hι
      exact IsSigmaClopen.of_isOpen hU
    | inr hι =>
      let := hι
      let K := Uᶜ
      obtain ⟨a, ha⟩ := hstrip ι K
      let L := ι × Iic a
      let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
      let W (k : L) : Set (ι → Space u g) :=
        U ∩ (fun x : ι → Space u g ↦ x k.1) ⁻¹' basic u g k.2.val 0
      have hW (k : L) : IsSigmaClopen (W k) := by
        let J := {j : ι // j ≠ k.1}
        have hJ : Fintype.card J < n := by
          rw [← hcard]
          exact Fintype.card_subtype_lt (x := k.1) (not_not_intro rfl)
        have hcount : (basic u g k.2.val 0).Countable :=
          (countable_recursiveSet u g k.2.val).mono inter_subset_left
        exact sigmaClopen_open_coordinate_strip k.1 hcount
          (isClopen_basic u g hu k.2.val 0)
          (ih (Fintype.card J) hJ J rfl) hU
      have hambient : IsSigmaClopen (ambientClosure u g K)ᶜ :=
        (IsSigmaClopen.of_isOpen isClosed_closure.isOpen_compl).preimage
          (continuous_tuple_code u g)
      have hdecomp : U = (ambientClosure u g K)ᶜ ∪ ⋃ k, W k := by
        ext x
        constructor
        · intro hx
          by_cases hxa : x ∈ ambientClosure u g K
          · apply Or.inr
            have hxK : x ∉ closure K := by
              rw [hU.isClosed_compl.closure_eq]
              exact not_not_intro hx
            obtain ⟨i, hi⟩ := ha x ⟨hxa, hxK⟩
            exact mem_iUnion.2 ⟨(i, ⟨x i, hi⟩), hx, self_mem_basicSet u g (x i) 0⟩
          · exact Or.inl hxa
        · rintro (hx | hx)
          · by_contra hxU
            apply hx
            exact subset_closure (mem_image_of_mem _ hxU)
          · obtain ⟨k, hk⟩ := mem_iUnion.1 hx
            exact hk.1
      rw [hdecomp, union_eq_iUnion]
      apply IsSigmaClopen.iUnion
      intro b
      cases b
      · exact IsSigmaClopen.iUnion hW
      · exact hambient

/-- Every finite power of the constructed scale topology is perfectly normal. -/
theorem perfectlyNormalSpace_finite_power {ι : Type v} [Finite ι]
    (f : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (f a))
    (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hunbounded : CardinalCharacteristics.IsUnbounded (range f)) :
    PerfectlyNormalSpace (ι → Space f f) := by
  let : Fintype ι := Fintype.ofFinite ι
  exact perfectlyNormalSpace_of_sigmaClopen_opens
    (sigmaClopen_finite_power_aux f f (injective_of_eventually_increasing f hinc)
      (closureStripControl_scale f hmono hinc hunbounded) (Fintype.card ι) ι rfl)

end TopologyByExample.TodorcevicStrongS.Space
