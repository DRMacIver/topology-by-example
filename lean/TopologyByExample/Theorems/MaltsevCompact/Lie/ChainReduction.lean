/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Splitting

/-!
# Reduction from central parameters to unit chains

Suppose a property of parameters contains periods, adds, and is
unchanged by clearing factors coprime to seven. To establish it on
all integral central parameters it suffices to handle the unit chains.
Split disconnected systems at a cut, and on a connected system
apply the determinant bound to clear the denominators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

namespace Family

variable {I : Type} (F : Family T I)

/-- A family numbered consecutively along a unit chain. -/
def Chain {m : ℕ} (F : Family T (Fin m)) : Prop :=
  ∀ i j, F.matrix i j = Diagram.chain i.val j.val

theorem sum_period (s : Finset I) (a : I → ℝ) (ha : ∀ i, IntegerValue (a i)) :
    rotation (∑ i ∈ s, a i • F.h i).val = 1 := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.sum_empty]
    exact rotation_zero
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi, Submodule.coe_add, rotation_add (T.commute _ _), ih, mul_one,
      Submodule.coe_smul_of_tower]
    obtain ⟨n, hn⟩ := ha i
    rw [hn]
    exact rotation_period (F.p i).rotation_eq n

variable [Fintype I]

theorem multiple_period (a : I → ℝ) {k : ℕ} (ha : ∀ i, IntegerValue ((k : ℝ) * a i)) :
    rotation (k • F.sum a).val = 1 := by
  have he : k • F.sum a = ∑ i, ((k : ℝ) * a i) • F.h i := by
    rw [← Nat.cast_smul_eq_nsmul ℝ, sum, Finset.smul_sum]
    simp only [smul_smul]
  rw [he]
  exact F.sum_period _ _ ha

theorem reindex {J : Type} [Fintype J] (a : I → ℝ) (e : J ≃ I) :
    (F.select e e.injective).sum (a ∘ e) = F.sum a :=
  e.sum_comp (fun i ↦ a i • F.h i)

/-- Input needed only for chains. -/
def OnChains (P : T.space → Prop) : Prop :=
  ∀ (m : ℕ) (F : Family T (Fin m)), F.Chain → ∀ a : Fin m → ℝ, F.Integral (F.sum a) →
    (∀ g ∈ S, Commute (rotation (F.sum a).val) g) → P (F.sum a)

variable {P : T.space → Prop}

theorem connected_case [Nonempty I] (hc : F.diagram.Joined)
    (hz : ∀ Z : T.space, rotation Z.val = 1 → P Z)
    (hp : ∀ (Z : T.space) (k : ℕ), ¬ 7 ∣ k → P (k • Z) → P Z)
    (ht : OnChains P) (hf : F.Detects) (a : I → ℝ) (ha : F.Integral (F.sum a)) :
    P (F.sum a) := by
  have hi (i : I) : IntegerValue ((F.matrix *ᵥ a) i) := by
    rw [F.mulVec]
    exact ha i
  rcases F.diagram.alternative hc a hi with ⟨k, hk, he⟩ | ⟨m, e, he⟩
  · exact hp _ k hk (hz _ (F.multiple_period a he))
  · rw [← F.reindex a e]
    refine ht m (F.select e e.injective) he _ ?_ ?_
    · rw [F.reindex]
      exact fun i ↦ ha (e i)
    · rw [F.reindex]
      exact hf a ha

omit [Fintype I] in
theorem reduce (hz : ∀ Z : T.space, rotation Z.val = 1 → P Z)
    (hp : ∀ (Z : T.space) (k : ℕ), ¬ 7 ∣ k → P (k • Z) → P Z)
    (hb : ∀ X Y : T.space, P X → P Y → P (X + Y)) (ht : OnChains P)
    (n : ℕ) : ∀ {J : Type} [Fintype J] (G : Family T J),
      Fintype.card J ≤ n → G.Detects → ∀ a, G.Integral (G.sum a) → P (G.sum a) := by
  classical
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro J hJ G hn hg a ha
    cases isEmpty_or_nonempty J with
    | inl h =>
      apply hz
      rw [sum, Fintype.sum_empty]
      exact rotation_zero
    | inr h =>
      by_cases hc : G.diagram.Joined
      · exact G.connected_case hc hz hp ht hg a ha
      obtain ⟨p,⟨i, hi⟩,⟨j, hj⟩, he⟩ := G.cut_of_not_joined hc
      rw [G.split p]
      apply hb
      · exact ih _ ((Fintype.card_subtype_lt hj).trans_le hn) (G.part p) le_rfl
          (G.detects_part he hg) _ (G.integral_part he a ha)
      · have hn' := Fintype.card_subtype_lt (p := fun i ↦ ¬ p i) (not_not.mpr hi)
        exact ih _ (hn'.trans_le hn) (G.part _) le_rfl
          (G.detects_part (G.cut_not he) hg) _ (G.integral_part (G.cut_not he) a ha)

end Family

end Cartan

end TopologyByExample.MaltsevCompact.Lie
