/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Bound

/-!
# Small initial segments of a coherent club sequence

Use the closed unbounded sets of a square sequence on the successor
cardinal. A proper limit point cuts out an initial segment of order type
strictly less than κ. Coherence identifies this initial segment with the
club at the cut.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics

variable {J : Type} [LinearOrder J] {κ : Cardinal.{0}}

/-- Approaching a nonzero cut strictly cofinally from below. -/
def Approaches (S : Set J) (a : J) : Prop :=
  (Iio a).Nonempty ∧ ∀ b < a, ∃ c ∈ S, b < c ∧ c < a

/-- A coherent square sequence on κ⁺. The order type bound is expressed by
a strictly monotone map into the initial ordinal of κ. -/
structure SquareClubs (κ : Cardinal.{0}) (C : Next κ → Set (Next κ)) : Prop where
  /-- Each club is below its cut. -/
  below : ∀ a, C a ⊆ Iio a
  /-- At nonzero limit cuts the club is unbounded. -/
  unbounded : ∀ a, Approaches Set.univ a → Approaches (C a) a
  /-- The clubs are closed and agree at proper limit points. -/
  coherent : ∀ a b, b < a → Approaches (C a) b → b ∈ C a ∧ C b = C a ∩ Iio b
  /-- Order type at most κ. -/
  order : ∀ a, ∃ f : C a → κ.ord.ToType, StrictMono f

/-- Square at the singular cardinals of countable cofinality. -/
def SingularSquare : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsSingular → κ.ord.cof = ℵ₀ → ∃ C, SquareClubs κ C

/-- The successor order has the expected cofinality. -/
theorem next_cof (hκ : ℵ₀ ≤ κ) : cof (Next κ) = Order.succ κ :=
  (Ordinal.cof_toType _).trans (isRegular_succ hκ).cof_ord

variable [WellFoundedLT J]

/-- The first uncountable segment has a supremum of uncountable cofinality. -/
theorem upper_cut {A : Set J} (ha : ¬ A.Countable)
    (hi : ∀ a ∈ A, (A ∩ Iic a).Countable) (hj : ℵ₁ < cof J) :
    ∃ a : J, A ⊆ Iio a ∧ Approaches Set.univ a ∧
      (∀ b < a, (A ∩ Iic b).Countable) ∧
      ∀ t ⊆ Iio a, t.Countable → ∃ b < a, ∀ x ∈ t, x < b := by
  classical
  have hnb : (upperBounds A).Nonempty := by
    have hlt : ℵ₀ < #A := lt_of_not_ge fun h ↦ ha (le_aleph0_iff_set_countable.mp h)
    have hle : #Idx ≤ #A := by rw [card_index, ← succ_aleph0]; exact succ_le_of_lt hlt
    obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
    let f := (Subtype.val : A → J) ∘ e
    have hnc : ¬ IsCofinal (range f) := fun h ↦ hj.not_ge
      ((cof_le h).trans (mk_range_le.trans_eq card_index))
    unfold IsCofinal at hnc
    push Not at hnc
    obtain ⟨b, hb⟩ := hnc
    refine ⟨b, fun c hc ↦ le_of_not_gt fun h ↦ ?_⟩
    have hcount := (hi c hc).preimage (f := f) (Subtype.val_injective.comp e.injective)
    apply not_countable_of_isStationary (IsStationary.univ (α := Idx))
    apply hcount.mono
    exact fun i _ ↦ ⟨(e i).property, ((hb _ (mem_range_self i)).trans h).le⟩
  let a := wellFounded_lt.min _ hnb
  have hsup : IsLUB A a :=
    ⟨wellFounded_lt.min_mem _ hnb, fun _ h ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ h)⟩
  have hsub : A ⊆ Iio a := by
    intro b hb
    obtain ⟨c, hc, hbc⟩ := bounded_in ha hi (singleton_subset_iff.mpr hb) (countable_singleton b)
    exact (hbc b rfl).trans_le (hsup.1 hc)
  have he (b) (hb : b < a) : ∃ c ∈ A, b < c := by
    obtain ⟨c, hc, hbc, -⟩ := hsup.exists_between hb
    exact ⟨c, hc, hbc⟩
  refine ⟨a, hsub, ⟨?_, ?_⟩, ?_, ?_⟩
  · obtain ⟨b, hb, -⟩ := not_subset.mp (show ¬ A ⊆ ∅ from fun h ↦ ha (countable_empty.mono h))
    exact ⟨b, hsub hb⟩
  · intro b hb
    obtain ⟨c, hc, hbc⟩ := he b hb
    exact ⟨c, trivial, hbc, hsub hc⟩
  · intro b hb
    obtain ⟨c, hc, hbc⟩ := he b hb
    exact (hi c hc).mono (inter_subset_inter_right _ (Iic_subset_Iic.mpr hbc.le))
  · intro t ht hct
    choose f hf hlt using fun x : t ↦ he x.val (ht x.property)
    have := hct.to_subtype
    obtain ⟨b, hb, hfb⟩ := bounded_in ha hi (range_subset_iff.mpr hf) (countable_range f)
    exact ⟨b, hsub hb, fun x hx ↦ (hlt ⟨x, hx⟩).trans (hfb _ (mem_range_self _))⟩

/-- A club in a cut of uncountable cofinality has arbitrarily high proper
limit points below that cut. -/
theorem proper_limit {a : J} {S : Set J} (hs : Approaches S a)
    (hb : ∀ t ⊆ Iio a, t.Countable → ∃ b < a, ∀ x ∈ t, x < b)
    {b : J} (hba : b < a) : ∃ c < a, b < c ∧ Approaches S c := by
  choose g hg hlt using fun x : Iio a ↦
    show ∃ y : Iio a, y.val ∈ S ∧ x.val < y.val from by
      obtain ⟨y, hy, hxy, hya⟩ := hs.2 _ x.property
      exact ⟨⟨y, hya⟩, hy, hxy⟩
  let f : ℕ → Iio a := Nat.rec (g ⟨b, hba⟩) fun _ y ↦ g y
  let z (n) := (f n).val
  obtain ⟨d, hd, hzd⟩ := hb (range z) (range_subset_iff.mpr fun n ↦ (f n).property)
    (countable_range _)
  have hn : (upperBounds (range z)).Nonempty := ⟨d, fun x hx ↦ (hzd x hx).le⟩
  let c := wellFounded_lt.min _ hn
  have hc : IsLUB (range z) c :=
    ⟨wellFounded_lt.min_mem _ hn, fun _ h ↦ le_of_not_gt (wellFounded_lt.not_lt_min _ h)⟩
  have hzc (n) : z n < c := (hlt _).trans_le (hc.1 (mem_range_self (n+1)))
  have hbc : b < c := (hlt ⟨b, hba⟩).trans (hzc 0)
  refine ⟨c, (hc.2 (show d ∈ upperBounds (range z) from fun x hx ↦ (hzd x hx).le)).trans_lt hd,
    hbc, ⟨b, hbc⟩, fun x hx ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hn, -⟩ := hc.exists_between hx
  refine ⟨z n, ?_, hn, hzc n⟩
  cases n <;> exact hg _

end TopologyByExample.TightReflection
