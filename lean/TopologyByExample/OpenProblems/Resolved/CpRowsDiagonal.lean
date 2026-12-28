/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsMeeting
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Theorems.HereditarySeparability
public import TopologyByExample.Theorems.CountableSpread

/-!
# The discrete diagonal in a pair of separable compact spaces

At a fixed level, one copy has zero quota at each first difference. Only a
single earlier point can have code zero, so a longer prefix excludes it.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitCp

open TodorcevicStrongS _root_.OnePoint Cardinal

variable {u : OmegaOne → ℕ → ℕ} {p : OmegaOne → ChoiceFn}

private theorem positive (u : OmegaOne → ℕ → ℕ) (b : OmegaOne) :
    ∃ n, ∀ c < b, n ≤ PiNat.firstDiff (u c) (u b) → 0 < ordinalCode b c := by
  by_cases h : ∃ c < b, ordinalCode b c = 0
  · obtain ⟨c, hc, he⟩ := h
    refine ⟨PiNat.firstDiff (u c) (u b) + 1, fun d hd hn ↦ Nat.pos_of_ne_zero fun hz ↦ ?_⟩
    have eq : d = c := ordinalCode_injOn b hd hc (hz.trans he.symm)
    subst d
    exact Nat.not_succ_le_self _ hn
  exact ⟨0, fun c hc _ ↦ Nat.pos_of_ne_zero fun he ↦ h ⟨c, hc, he⟩⟩

private theorem allocated (hu : Injective u) (b x : OmegaOne) (n : ℕ)
    (hn : ∀ c < b, n ≤ PiNat.firstDiff (u c) (u b) → 0 < ordinalCode b c)
    (hx : x ≠ b) (j : Bool) (h : x ∈ basicSet u (bounds p j) b n) :
    (p b (PiNat.firstDiff (u x) (u b))).1 = j := by
  obtain ⟨c, hc, _, he⟩ :=
    ((mem_recursiveSet _ _ b x).mp h.1).resolve_left hx
  have eq : PiNat.firstDiff (u x) (u b) = PiNat.firstDiff (u c) (u b) := by
    by_cases heq : u x = u c
    · rw [heq]
    exact firstDiff_eq_of_longer_agreement (hu.ne hc.1.ne)
      ((firstDiff_target_lt_isolationDepth u _ hu hc).trans_le
        ((PiNat.mem_cylinder_iff_le_firstDiff heq _).mp he))
  rw [eq]
  have hle := (PiNat.mem_cylinder_iff_le_firstDiff (hu.ne hx) n).mp h.2
  rw [eq] at hle
  by_contra hne
  have hl := hc.2
  simp only [bounds, quota, hne, ↓reduceIte] at hl
  exact (hn c hc.1 hle).not_ge hl

private theorem diagonal (hu : Injective u) (p : OmegaOne → ChoiceFn) :
    ¬ CountableSpread (Space u (bounds p true) × Space u (bounds p false)) := by
  let f : OmegaOne → Space u (bounds p true) × Space u (bounds p false) := fun x ↦ (x, x)
  have hd : IsDiscrete (range f) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨b, rfl⟩
    obtain ⟨n, hn⟩ := positive u b
    refine ⟨_, (Space.isOpen_basic u (bounds p true) b n).prod
      (Space.isOpen_basic u (bounds p false) b n), ?_⟩
    apply Subset.antisymm
    · rintro _ ⟨⟨ht, hf⟩, x, rfl⟩
      by_cases hx : x = b
      · exact congrArg f hx
      have ht' := allocated (p := p) hu b x n hn hx true ht
      have hf' := allocated (p := p) hu b x n hn hx false hf
      exact absurd (ht'.symm.trans hf') (by decide)
    · exact singleton_subset_iff.mpr ⟨⟨self_mem_basicSet _ _ _ _, self_mem_basicSet _ _ _ _⟩,
        mem_range_self _⟩
  intro h
  have hi : Injective f := fun _ _ he ↦ congrArg Prod.fst he
  have hc := (h.out _ hd).preimage hi
  rw [preimage_range] at hc
  exact not_countable (countable_univ_iff.mp hc : Countable OmegaOne)

private theorem lift_powers {X : Type} [TopologicalSpace X] [Nonempty X]
    (hs : ∀ n : ℕ, HereditarilySeparableSpace (Fin n → X)) (n : ℕ) :
    HereditarilySeparableSpace (Fin n → OnePoint X) := by
  classical
  let f (S : Set (Fin n)) (x : Fin n → X) (i : Fin n) : OnePoint X :=
    if i ∈ S then ∞ else (x i : OnePoint X)
  have hf (S : Set (Fin n)) : Continuous (f S) := by
    refine continuous_pi fun i ↦ ?_
    by_cases hi : i ∈ S
    · simp only [f, hi, ↓reduceIte]
      exact continuous_const
    · simp only [f, hi, ↓reduceIte]
      exact continuous_coe.comp (continuous_apply i)
  have hu : ⋃ S, range (f S) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr
      ⟨{i | x i = ∞}, fun i ↦ (x i).getD (Classical.arbitrary X), ?_⟩
    funext i
    simp only [f, mem_ofPred_eq]
    generalize x i = y
    induction y using OnePoint.rec with
    | infty => simp
    | coe y => simp [OnePoint.coe_ne_infty]; rfl
  apply hereditarilySeparableSpace_of_iUnion hu
  intro S
  let g := rangeFactorization (f S)
  refine ⟨fun A ↦ ?_⟩
  have := (hs n).out (g ⁻¹' A)
  let r : (g ⁻¹' A) → A := fun x ↦ ⟨g x.val, x.prop⟩
  have hr : Surjective r := by
    rintro ⟨⟨_, ⟨x, rfl⟩⟩, hx⟩
    exact ⟨⟨x, hx⟩, rfl⟩
  exact hr.denseRange.separableSpace (((hf S).rangeFactorization.comp
    continuous_subtypeVal).subtype_mk _)

/-- Both compactifications have hereditarily separable finite powers,
while the product contains an uncountable discrete subspace. -/
theorem compact_pair (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (A B : Type) (_ : TopologicalSpace A) (_ : TopologicalSpace B),
      CompactSpace A ∧ CompactSpace B ∧ T2Space A ∧ T2Space B ∧
      (∀ n : ℕ, HereditarilySeparableSpace (Fin n → A)) ∧
      (∀ n : ℕ, HereditarilySeparableSpace (Fin n → B)) ∧ ¬ CountableSpread (A × B) := by
  obtain ⟨D, hd⟩ := book ch
  obtain ⟨u⟩ : Nonempty (OmegaOne ↪ (ℕ → ℕ)) := by
    rw [← Cardinal.le_def, OrdinalCardinalities.omegaOne, mk_arrow, mk_nat,
      lift_aleph0, aleph0_power_aleph0, ch]
  obtain ⟨p, hp⟩ := build u D
  let A := Space u (bounds p true)
  let B := Space u (bounds p false)
  have : Nonempty A := inferInstanceAs (Nonempty OmegaOne)
  have : Nonempty B := inferInstanceAs (Nonempty OmegaOne)
  have : T2Space A := Space.t2Space _ _ u.injective
  have : T2Space B := Space.t2Space _ _ u.injective
  have : LocallyCompactSpace A := Space.locallyCompactSpace _ _ u.injective
  have : LocallyCompactSpace B := Space.locallyCompactSpace _ _ u.injective
  refine ⟨OnePoint A, OnePoint B, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, inferInstance, lift_powers (powers u.injective hp hd true),
    lift_powers (powers u.injective hp hd false), fun h ↦ diagonal u.injective p ?_⟩
  have he : IsEmbedding (Prod.map ((↑) : A → OnePoint A) ((↑) : B → OnePoint B)) :=
    OnePoint.isOpenEmbedding_coe.isEmbedding.prodMap OnePoint.isOpenEmbedding_coe.isEmbedding
  exact countableSpread_of_embedding he

end TopologyByExample.OpenProblems.Resolved.SplitCp
