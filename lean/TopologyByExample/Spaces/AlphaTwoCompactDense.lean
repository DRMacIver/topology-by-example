/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactProperties

/-!
# A countable dense subgroup of the Boolean graph

At the largest prescribed second coordinate, add a unit vector affecting that
coordinate and leaving all previously prescribed values unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large)

namespace System

variable {r : Plan} (s : System r)

/-- A finite cylinder in the two factors can be met on the graph of a vector
with finite support. -/
theorem pattern (x : K) (y : Y) (S : Finset D) (T : Finset OmegaOne) :
    ∃ a : K, {i | a i ≠ 0}.Finite ∧ (∀ i ∈ S, a i = x i) ∧ ∀ β ∈ T, s.χ β a = y β := by
  classical
  induction T using Finset.induction_on_max with
  | empty =>
    refine ⟨fun i ↦ if i ∈ S then x i else 0, S.finite_toSet.subset ?_,
      fun _ hi ↦ ite_eq_left hi, fun _ hi ↦ (Finset.notMem_empty _ hi).elim⟩
    exact fun i hi ↦ by_contra fun hn ↦ hi (ite_eq_right hn)
  | insert α T ht ih =>
    obtain ⟨a, hf, hx, hy⟩ := ih
    by_cases he : s.χ α a = y α
    · exact ⟨a, hf, hx, fun β hb ↦ (Finset.mem_insert.mp hb).elim
        (fun h ↦ h.symm ▸ he) (hy β)⟩
    let g := fun i : T ↦ (⟨i.val, ht _ i.property⟩ : Iio α)
    obtain ⟨t, hn, hk, hold⟩ := (s.accepted α).fresh S (Finset.univ.image g)
    refine ⟨a + unit t, (hf.insert t).subset ?_, fun i hi ↦ ?_, fun β hb ↦ ?_⟩
    · intro i hi
      refine or_iff_not_imp_left.mpr fun hne h0 ↦ hi ?_
      simp [unit, show a i = 0 from h0, Ne.symm hne]
    · simp [unit, hx i hi, show t ≠ i from fun h ↦ hn (h ▸ hi)]
    rw [map_add]
    rcases Finset.mem_insert.mp hb with rfl | hb
    · exact (show ∀ u v w : F, u ≠ v → w ≠ 0 → u + w = v by decide) _ _ _ he hk
    have hz : s.χ β (unit t) = 0 :=
      hold (g ⟨β, hb⟩) (Finset.mem_image_of_mem _ (Finset.mem_univ _))
    rw [hz, add_zero, hy β hb]

private theorem test {I : Type} {x : I → F} {U : Set (I → F)} (h : U ∈ 𝓝 x) :
    ∃ S : Finset I, ∀ a : I → F, (∀ i ∈ S, a i = x i) → a ∈ U := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨S, _, hu, hs⟩ := isOpen_pi_iff.mp ho x hx
  exact ⟨S, fun a ha ↦ hv (hs fun i hi ↦ (ha i hi).symm ▸ (hu i hi).2)⟩

/-- The graph of the finitely supported vectors is countable and dense. -/
theorem separable : SeparableSpace s.G := by
  classical
  let E := {a : K | {i | a i ≠ 0}.Finite}
  have : Countable E := by
    refine Injective.countable (f := fun a : E ↦ a.property.toFinset) ?_
    intro a b he
    refine Subtype.ext (funext fun i ↦ ?_)
    have hiff : a.val i ≠ 0 ↔ b.val i ≠ 0 := by simpa using Finset.ext_iff.mp he i
    exact (show ∀ x y : F, (x ≠ 0 ↔ y ≠ 0) → x = y by decide) _ _ hiff
  let f (a : E) := s.graph a.val
  refine ⟨range f, countable_range _, fun x ↦ mem_closure_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype _ _ _).mp hu
  obtain ⟨A, ha, B, hb, hv'⟩ := mem_nhds_prod_iff.mp hv
  obtain ⟨S, hS⟩ := test ha
  obtain ⟨T, hT⟩ := test hb
  obtain ⟨a, hf, hA, hB⟩ := s.pattern x.val.1 x.val.2 S T
  exact ⟨f ⟨a, hf⟩, hs (hv' ⟨hS _ hA, hT _ hB⟩), mem_range_self _⟩

end System

end TopologyByExample.Alpha.CompactRamsey
