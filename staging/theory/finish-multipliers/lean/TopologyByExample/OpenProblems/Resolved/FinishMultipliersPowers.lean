/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.GeneralAndOrdered

/-!
# Finite and countable powers in the cosmicity question

Finite initial projections suffice both to select dense sets and to thin open covers
in arbitrary subspaces of a countable power.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FinishMultipliers

variable {X : Type} [TopologicalSpace X]

private def proj (n : ℕ) (x : ℕ → X) : Fin n → X := fun i ↦ x i

/-- The largest open subset of the finite power whose cylinder lies inside `U`. -/
private def base (n : ℕ) (U : Set (ℕ → X)) : Set (Fin n → X) :=
  interior {y | ∀ z, proj n z = y → z ∈ U}

private theorem base_subset {n : ℕ} {U : Set (ℕ → X)} {x : ℕ → X}
    (h : proj n x ∈ base n U) : x ∈ U :=
  interior_subset h x rfl

private theorem mem_base {x : ℕ → X} {U : Set (ℕ → X)} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ n, proj n x ∈ base n U := by
  obtain ⟨s, u, hu, hsub⟩ := isOpen_pi_iff.mp ho x hx
  let n := s.sup id + 1
  let j : s → Fin n := fun i ↦ ⟨i, Nat.lt_succ_of_le (Finset.le_sup (f := id) i.prop)⟩
  refine ⟨n, mem_interior.mpr ⟨⋂ i : s, (fun y : Fin n → X ↦ y (j i)) ⁻¹' u i, ?_,
    isOpen_iInter_of_finite (fun i ↦ (hu _ i.prop).1.preimage (continuous_apply _)),
    mem_iInter.mpr (fun i ↦ (hu _ i.prop).2)⟩⟩
  rintro _ hy z rfl
  exact hsub fun i hi ↦ mem_iInter.mp hy ⟨i, hi⟩

private theorem hl_countable
    (hl : ∀ n : ℕ, HereditarilyLindelofSpace (Fin n → X)) :
    HereditarilyLindelofSpace (ℕ → X) := by
  refine ⟨fun S _ ↦ isLindelof_of_countable_subcover ?_⟩
  intro ι U ho hsub
  choose t ht he using fun n : ℕ ↦
    eq_open_union_countable (fun i ↦ base n (U i)) (fun _ ↦ isOpen_interior)
  refine ⟨⋃ n, t n, countable_iUnion ht, ?_⟩
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hsub hx)
  obtain ⟨n, hn⟩ := mem_base (ho i) hi
  have h : proj n x ∈ ⋃ j ∈ t n, base n (U j) := by
    rw [he n]
    exact mem_iUnion.mpr ⟨i, hn⟩
  obtain ⟨j, hj, hjx⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨n, hj⟩, base_subset hjx⟩

private theorem hs_countable
    (hs : ∀ n : ℕ, HereditarilySeparableSpace (Fin n → X)) :
    HereditarilySeparableSpace (ℕ → X) := by
  refine ⟨fun S ↦ ?_⟩
  let T (n : ℕ) := proj n '' S
  have sep (n : ℕ) : SeparableSpace (T n) := (hs n).out _
  choose D hd hdens using fun n ↦ exists_countable_dense (T n)
  let lift (n : ℕ) (y : T n) : S := ⟨y.prop.choose, y.prop.choose_spec.1⟩
  refine ⟨⟨⋃ n, lift n '' D n, countable_iUnion (fun n ↦ (hd n).image _), ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro V hv ⟨x, hx⟩
  obtain ⟨U, ho, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨n, hn⟩ := mem_base ho (show x.val ∈ U from hx)
  obtain ⟨y, hy, hyd⟩ := dense_iff_inter_open.mp (hdens n)
    (Subtype.val ⁻¹' base n U) (isOpen_interior.preimage continuous_subtypeVal)
    ⟨⟨proj n x.val, mem_image_of_mem _ x.prop⟩, hn⟩
  refine ⟨lift n y, ?_, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hyd⟩⟩
  exact interior_subset (show y.val ∈ base n U from hy) _ y.prop.choose_spec.2

private theorem finite_powers (hs : HereditarilySeparableSpace (ℕ → X))
    (hl : HereditarilyLindelofSpace (ℕ → X)) (n : ℕ) :
    HereditarilyLindelofSpace (Fin n → X) ∧ HereditarilySeparableSpace (Fin n → X) := by
  cases n with
  | zero =>
    exact ⟨inferInstance, ⟨fun _ ↦ inferInstance⟩⟩
  | succ n =>
    let p : (ℕ → X) → (Fin (n + 1) → X) := proj (n + 1)
    have hp : Continuous p := continuous_pi fun i ↦ continuous_apply i.val
    have surj : Function.Surjective p := by
      intro y
      refine ⟨fun i ↦ if h : i < n + 1 then y ⟨i, h⟩ else y 0, ?_⟩
      funext i
      simp only [p, proj, dite_eq_left i.isLt]
    refine ⟨⟨fun S _ ↦ ?_⟩, ⟨fun S ↦ ?_⟩⟩
    · simpa only [image_preimage_eq _ surj] using
        (HereditarilyLindelofSpace.isLindelof (p ⁻¹' S)).image hp
    · have : SeparableSpace (p ⁻¹' S) := hs.out _
      let f : (p ⁻¹' S) → S := fun x ↦ ⟨p x.val, x.prop⟩
      have hsurj : Function.Surjective f := by
        rintro ⟨y, hy⟩
        obtain ⟨x, rfl⟩ := surj y
        exact ⟨⟨x, hy⟩, rfl⟩
      exact hsurj.denseRange.separableSpace ((hp.comp continuous_subtypeVal).subtype_mk _)

/-- TBE-OP-1806 and TBE-OP-1246 impose equivalent hypotheses on the powers of a space. -/
theorem cosmic_iff :
    GeneralAndOrdered.EgtHereditarilyLindelofSeparableFinitePowersCosmic ↔
      CardinalInvariantsAndPartitions.TodorcevicCountablePowerHsHlImpliesCosmic := by
  constructor
  · intro h X _ hr ht hs hl
    exact h X hr ht (finite_powers hs hl)
  · intro h X _ hr ht hf
    exact h X hr ht (hs_countable fun n ↦ (hf n).2) (hl_countable fun n ↦ (hf n).1)

end TopologyByExample.OpenProblems.Resolved.FinishMultipliers
