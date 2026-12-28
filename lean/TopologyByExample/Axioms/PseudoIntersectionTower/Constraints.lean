/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PseudoIntersectionTower.Selection

/-!
# Finite requirements on initial segments

Both recursions in the proof of `𝔭 = 𝔱` have `𝔭` stages. At each individual stage one can
satisfy requirements indexed by finite subsets of the preceding stages and integers.
The row of size `n` uses tables of numbers at most `n` with domain `[0,n]`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal
open scoped TopologyByExample

namespace TopologyByExample.CardinalCharacteristics.TowerArgument

/-- The stages of the two recursions. -/
abbrev Stage := pseudoIntersectionNumber.ord.ToType

/-- The number of stages. -/
theorem mk_stage : #Stage = pseudoIntersectionNumber := mk_ord_toType _

/-- The strict countable lower bound is useful for adjoining countably many requirements. -/
theorem uncountable_p : ℵ₀ < pseudoIntersectionNumber :=
  aleph0_lt_aleph_one.trans_le aleph_one_le_pseudoIntersectionNumber

instance : Infinite Stage :=
  aleph0_le_mk_iff.1 (mk_stage.symm ▸ uncountable_p.le)

instance : NoMaxOrder Stage := Cardinal.noMaxOrder uncountable_p.le

/-- Every proper initial segment has size strictly less than `𝔭`. -/
theorem stage_lt (i : Stage) : #(Iio i) < pseudoIntersectionNumber :=
  (mk_Iio_lt i (by rw [mk_stage, Ordinal.type_toType])).trans_eq mk_stage

/-- The finite subsets of a small type also form a small type. -/
theorem finset_small {α : Type} (h : #α < pseudoIntersectionNumber) :
    #(Finset α) < pseudoIntersectionNumber := by
  cases finite_or_infinite α with
  | inl hf => exact (lt_aleph0_of_finite _).trans uncountable_p
  | inr hi => rwa [mk_finset_of_infinite]

/-- Satisfy eventual conditions indexed by finite sets of predecessors and a natural number.
It suffices to handle one finite set together with all its subsets and the smaller numbers. -/
theorem select_initial {X : ℕ → Type} [∀ n, Finite (X n)] [∀ n, Nonempty (X n)]
    {I : Set ℕ} (hI : I.Infinite) (i : Stage) (P : Set Stage → ℕ → ∀ n, X n → Prop)
    (h : ∀ F : Set Stage, F.Finite → F ⊆ Iio i → ∀ k, ∀ᶠ n in along I,
      ∃ x, ∀ G ⊆ F, ∀ l ≤ k, P G l n x) :
    ∃ f : ∀ n, X n, ∃ J : Set ℕ, J.Infinite ∧ J ⊆* I ∧
      ∀ F : Set Stage, F.Finite → F ⊆ Iio i → ∀ k, ∀ᶠ n in along J, P F k n (f n) := by
  classical
  let A : Finset (Iio i) → Set Stage := fun s ↦ Subtype.val '' (s : Set (Iio i))
  have hc : #(Finset (Iio i) × ℕ) < pseudoIntersectionNumber := by
    rw [mk_prod, mk_nat, lift_id, lift_id]
    exact mul_lt_of_lt uncountable_p.le (finset_small (stage_lt i)) uncountable_p
  let Q : Finset (Iio i) × ℕ → ∀ n, X n → Prop := fun u ↦ P (A u.1) u.2
  have hQ (D : Finset (Finset (Iio i) × ℕ)) :
      ∀ᶠ n in along I, ∃ x, ∀ u ∈ D, Q u n x := by
    let s := D.biUnion Prod.fst
    filter_upwards [h (A s) (s.finite_toSet.image _) (by rintro _ ⟨j, _, rfl⟩; exact j.property)
      (D.sup Prod.snd)] with n hn
    obtain ⟨x, hx⟩ := hn
    exact ⟨x, fun u hu ↦ hx _ (image_mono fun _ hv ↦
      Finset.mem_biUnion.2 ⟨u, hu, hv⟩) _ (Finset.le_sup hu)⟩
  obtain ⟨f, J, hJ, hJI, hf⟩ := select_small hI hc Q hQ
  refine ⟨f, J, hJ, hJI, fun F hF hFi k ↦ ?_⟩
  let D := hF.preimage (Subtype.val_injective (p := fun j ↦ j ∈ Iio i)).injOn
  have he : A D.toFinset = F := by
    unfold A
    rw [D.coe_toFinset, image_preimage_eq_of_subset]
    rwa [Subtype.range_coe]
  simpa only [Q, he] using hf (D.toFinset, k)

/-- A row of bounded natural numbers, extended by zero outside its domain. -/
def Table (n : ℕ) := {f : ℕ → ℕ // ∀ v, f v ≤ n ∧ (n < v → f v = 0)}

namespace Table

variable {n : ℕ}

instance : CoeFun (Table n) (fun _ ↦ ℕ → ℕ) := ⟨Subtype.val⟩

instance : Inhabited (Table n) := ⟨⟨fun _ ↦ 0, fun _ ↦ ⟨Nat.zero_le _, fun _ ↦ rfl⟩⟩⟩

/-- Entries are bounded by the row number. -/
theorem le (t : Table n) (v : ℕ) : t v ≤ n := (t.property v).1

instance : Finite (Table n) := by
  let r : Table n → Fin (n + 1) → Fin (n + 1) :=
    fun t i ↦ ⟨t i, Nat.lt_succ_of_le (t.le _)⟩
  refine Finite.of_injective r fun t u h ↦ Subtype.ext (funext fun i ↦ ?_)
  by_cases hi : i ≤ n
  · exact congrArg Fin.val (congrFun h ⟨i, Nat.lt_succ_of_le hi⟩)
  exact ((t.property i).2 (lt_of_not_ge hi)).trans ((u.property i).2 (lt_of_not_ge hi)).symm

/-- Restrict to the indicated row and cap the entries. -/
def ofFun (n : ℕ) (f : ℕ → ℕ) : Table n :=
  ⟨fun v ↦ if v ≤ n then min (f v) n else 0, fun v ↦ by
    by_cases hv : v ≤ n
    · simp [hv, not_lt.mpr hv]
    simp [hv]⟩

/-- The cap leaves any admissible entry unchanged. -/
theorem ofFun_apply {f : ℕ → ℕ} {v : ℕ} (hv : v ≤ n) (hf : f v ≤ n) :
    ofFun n f v = f v :=
  (ite_eq_left hv).trans (min_eq_left hf)

end Table

end TopologyByExample.CardinalCharacteristics.TowerArgument
