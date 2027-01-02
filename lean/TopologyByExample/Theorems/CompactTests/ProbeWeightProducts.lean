/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.ProbeWeightMaps

/-!
# Infinite products and the least probe weight

Even when all factors have only finite compact images the product may admit a
probe of countable weight. This happens precisely when infinitely many factors
are nontrivial, provided all factors are nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Filter Function

namespace TopologyByExample.CondensedTopology.Weight

universe u

variable {ι : Type u} {X : ι → Type u} [∀ i, TopologicalSpace (X i)] [∀ i, Nonempty (X i)]

/-- Varying one fresh coordinate at a time produces an injective convergent
sequence in every product with infinitely many nontrivial factors. -/
theorem hasProbeAtMost_pi_of_infinite (h : {i | Nontrivial (X i)}.Infinite) :
    HasProbeAtMost (∀ i, X i) ℵ₀ := by
  classical
  have := h.to_subtype
  let e := Infinite.natEmbedding {i | Nontrivial (X i)}
  let j (n : ℕ) := (e n).val
  have hj : Injective j := Subtype.val_injective.comp e.injective
  let x (i : ι) := Classical.arbitrary (X i)
  have hex (n : ℕ) : ∃ y : X (j n), y ≠ x (j n) := by
    have : Nontrivial (X (j n)) := (e n).property
    exact exists_ne _
  choose y hy using hex
  refine hasProbeAtMost_aleph0_iff.mpr ⟨fun n ↦ update x (j n) (y n), x, ?_, ?_⟩
  · intro m n he
    by_contra hne
    have he' := congrFun he (j m)
    simp only [update_self, update_of_ne (hj.ne hne)] at he'
    exact hy m he'
  · refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    rw [← Nat.cofinite_eq_atTop]
    filter_upwards [hj.tendsto_cofinite.eventually (eventually_cofinite_ne i)] with n hn
    exact (update_of_ne hn.symm _ _).symm

omit [∀ i, TopologicalSpace (X i)] [∀ i, Nonempty (X i)] in
private theorem exists_infinite_projection {K : Type u} (f : K → ∀ i, X i)
    (hf : (range f).Infinite) (hs : {i | Nontrivial (X i)}.Finite) :
    ∃ i, (range fun k ↦ f k i).Infinite := by
  by_contra! h
  let I := {i | Nontrivial (X i)}
  have : Finite I := hs.to_subtype
  have (i : I) : Finite (range fun k ↦ f k i.val) := (h i.val).to_subtype
  let p : range f → ∀ i : I, range fun k ↦ f k i.val := fun z i ↦
    ⟨z.val i.val, by obtain ⟨x, k, rfl⟩ := z; exact ⟨k, rfl⟩⟩
  refine hf (Finite.of_injective p ?_)
  intro a b hab
  refine Subtype.ext (funext fun i ↦ ?_)
  by_cases hi : Nontrivial (X i)
  · exact congrArg Subtype.val (congrFun hab ⟨i, hi⟩)
  · exact (not_nontrivial_iff_subsingleton.mp hi).elim _ _

/-- A nonempty product admits an infinite probe image at a given bound exactly
when a factor does or there are infinitely many nontrivial factors and the bound
is at least countable. -/
theorem hasProbeAtMost_pi_iff {κ : Cardinal.{u}} :
    HasProbeAtMost (∀ i, X i) κ ↔
      (∃ i, HasProbeAtMost (X i) κ) ∨ ({i | Nontrivial (X i)}.Infinite ∧ ℵ₀ ≤ κ) := by
  classical
  constructor
  · intro h
    by_cases hs : {i | Nontrivial (X i)}.Finite
    · obtain ⟨K, t, hc, ht, hw, f, hi⟩ := h
      obtain ⟨i, hi⟩ := exists_infinite_projection f hi hs
      exact .inl ⟨i, K, t, hc, ht, hw, ⟨fun k ↦ f k i,
        (continuous_apply i).comp f.continuous⟩, hi⟩
    · exact .inr ⟨hs, h.aleph0_le⟩
  · rintro (⟨i, h⟩ | ⟨hs, hκ⟩)
    · let x (i : ι) := Classical.arbitrary (X i)
      exact h.map_of_injective (f := update x i) (continuous_const.update i continuous_id)
        (update_injective x i)
    · exact (hasProbeAtMost_pi_of_infinite hs).mono hκ

end TopologyByExample.CondensedTopology.Weight
