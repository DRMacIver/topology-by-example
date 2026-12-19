/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinPairRecursion

/-!
# Two generic sequences whose corresponding sums exhaust the group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinPair

variable {X : Type} [TopologicalSpace X]

/-- Each recorded requirement holds on every tuple at strictly later stages. -/
theorem realize (x : OmegaOne → X) (D : OmegaOne → Requirements X)
    (hm : ∀ b a, b < a → Meets (D b) (x a) (D a)) {n : ℕ}
    {U : Set (Fin n → X)} (hU : U ∈ residual _) {b : OmegaOne}
    (hb : (⟨n, U, hU⟩ : Request X) ∈ (D b).val)
    (t : Fin n → OmegaOne) (ht : StrictMono t) (hl : ∀ i, b < t i) : x ∘ t ∈ U := by
  induction n generalizing b with
  | zero =>
    obtain ⟨V, ho, hd, -, hs⟩ := mem_residual_iff.mp hU
    refine hs (mem_sInter.mpr fun W hW ↦ ?_)
    obtain ⟨w, hw⟩ := (hd W hW).nonempty
    exact Subsingleton.elim w (x ∘ t) ▸ hw
  | succ n ih =>
    obtain ⟨hv, he⟩ := hm b (t 0) (hl 0) ⟨n + 1, U, hU⟩ hb
    have ht' : StrictMono (Fin.tail t) := fun _ _ h ↦ ht (Fin.succ_lt_succ_iff.mpr h)
    have h' := ih (U := row U (x (t 0))) hv he (Fin.tail t) ht'
      (fun i ↦ ht (Fin.succ_pos i))
    change Fin.cons (α := fun _ ↦ X) (x (t 0)) (x ∘ Fin.tail t) ∈ U at h'
    exact (Fin.cons_self_tail (x ∘ t)) ▸ h'

/-- Register one closed nowhere dense set to avoid in each finite power. -/
def requests (F : ∀ n : ℕ, OmegaOne → ClosedNowhereDense (Fin n → X))
    (a : OmegaOne) : Requirements X :=
  ⟨range (fun n ↦ (⟨n, (F n a).valᶜ, (F n a).property.2.isMeagre⟩ : Request X)),
    countable_range _⟩

theorem generic_of_meets (x : OmegaOne → X) (D : OmegaOne → Requirements X)
    {F : ∀ n : ℕ, OmegaOne → ClosedNowhereDense (Fin n → X)}
    (hF : ∀ n, Function.Surjective (F n))
    (hD : ∀ a, (requests F a).val ⊆ (D a).val)
    (hm : ∀ b a, b < a → Meets (D b) (x a) (D a)) : TailGeneric x := by
  intro n U hU
  have hu : IsMeagre Uᶜ := by rwa [IsMeagre, compl_compl]
  obtain ⟨S, hS, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hu
  let := hc.to_subtype
  choose f hf using fun W : S ↦ hF n
    ⟨closure W.val, isClosed_closure, (hS W W.property).closure⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨a, ha⟩ := exists_gt b
  refine ⟨a, fun t ht hl ↦ ?_⟩
  by_contra he
  obtain ⟨W, hw, hw'⟩ := mem_sUnion.mp (hs he)
  let v : S := ⟨W, hw⟩
  have hlt (i) : f v < t i := lt_of_le_of_lt (hb (mem_range_self v)) (ha.trans_le (hl i))
  have h := realize x D hm (U := (F n (f v)).valᶜ) (F n (f v)).property.2.isMeagre
    (hD _ (mem_range_self n)) t ht hlt
  rw [hf v] at h
  exact h (subset_closure hw')

/-- Under CH every second countable T₁ Baire group is the sum of
two sets with eventual residual avoidance in all finite powers. -/
theorem exists_pair [AddCommGroup X] [IsTopologicalAddGroup X] [BaireSpace X]
    [SecondCountableTopology X] [T1Space X]
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ x y : OmegaOne → X, TailGeneric x ∧ TailGeneric y ∧
      ∀ z : X, ∃ a ∈ range x, ∃ b ∈ range y, a + b = z := by
  choose F hF using fun n : ℕ ↦ LuzinCH.exists_enumeration (X := Fin n → X) hCH
  obtain ⟨r, hr⟩ := LuzinSpecial.exists_pointEnumeration (X := X) hCH
  let p := stages (requests F) r
  let D (a) := (p a).2.2
  have hs := stages_spec (requests F) r
  have hD (a) : (requests F a).val ⊆ (D a).val := (hs a).2.1
  refine ⟨fun a ↦ (p a).1, fun a ↦ (p a).2.1,
    generic_of_meets _ D hF hD (fun b a h ↦ ((hs a).2.2 b h).1),
    generic_of_meets _ D hF hD (fun b a h ↦ ((hs a).2.2 b h).2), ?_⟩
  intro z
  obtain ⟨a, rfl⟩ := hr z
  exact ⟨_, mem_range_self a, _, mem_range_self a, (hs a).1⟩

end TopologyByExample.LuzinPair
