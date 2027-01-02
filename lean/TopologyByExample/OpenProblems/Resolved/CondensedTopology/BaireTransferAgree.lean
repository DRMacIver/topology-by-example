/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsPath
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Two decisions about one external real agree

Two forcings of a transitive model come with tables for reals and with approximations to the
inverse images of a universally Baire set `A` of the model. If one real, possibly outside the
model, is witnessed for a decision of the first forcing and for a decision of the second one, then
the two decisions are the same. Indeed the model has inputs for the two forcings that meet all
the tests and have a common output.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster. The construction of the diagonal input is adapted from `CTBModelsPath.lean`, which
was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I I₁ I₂ X₁ X₂ f₁ f₂ D₁ D₂ A L₁ L₂ G₁ G₂ O₁ O₂ r x₁ x₂ n₁ n₂ : ZFSet.{u}}

/-- One step of the first or of the second input. -/
private def Grow (X D j y m z l : ZFSet.{u}) : Prop :=
  m ∈ l ∧ Same m y z ∧ Inside X (apply D j) z l

/-- One step of the search for two inputs with a common output. -/
private def Next (X₁ X₂ f₁ f₂ D₁ D₂ j a b : ZFSet.{u}) : Prop :=
  ∀ y₁ ∈ X₁, ∀ m₁ ∈ ZFSet.omega, ∀ y₂ ∈ X₂, ∀ m₂ ∈ ZFSet.omega,
    ∀ z₁ ∈ X₁, ∀ l₁ ∈ ZFSet.omega, ∀ z₂ ∈ X₂, ∀ l₂ ∈ ZFSet.omega,
      a = ZFSet.pair (ZFSet.pair y₁ m₁) (ZFSet.pair y₂ m₂) →
        b = ZFSet.pair (ZFSet.pair z₁ l₁) (ZFSet.pair z₂ l₂) →
          Grow X₁ D₁ j y₁ m₁ z₁ l₁ ∧ Grow X₂ D₂ j y₂ m₂ z₂ l₂ ∧
            ∀ u ∈ X₁, Same l₁ z₁ u → ∀ v ∈ X₂, Same l₂ z₂ v →
              ∀ i ∈ l₁, i ∈ l₂ → apply (apply f₁ u) i = apply (apply f₂ v) i

private theorem exists_common_path (hw₁ : Witness X₁ f₁ D₁ r x₁ n₁)
    (hw₂ : Witness X₂ f₂ D₂ r x₂ n₂) (hX₁ : X₁ ∈ V) (hX₂ : X₂ ∈ V) (hf₁ : f₁ ∈ V) (hf₂ : f₂ ∈ V)
    (hD₁ : D₁ ∈ V) (hD₂ : D₂ ∈ V) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega
        (ZFSet.prod (ZFSet.prod X₁ ZFSet.omega) (ZFSet.prod X₂ ZFSet.omega)) g ∧
      apply g ∅ = ZFSet.pair (ZFSet.pair x₁ n₁) (ZFSet.pair x₂ n₂) ∧
        ∀ j ∈ ZFSet.omega, Next X₁ X₂ f₁ f₂ D₁ D₂ j (apply g j) (apply g (insert j j)) := by
  obtain ⟨C₁, hc₁, hs₁⟩ := hw₁
  obtain ⟨C₂, hc₂, hs₂⟩ := hw₂
  let C a := ∃ y₁ m₁ y₂ m₂, a = ZFSet.pair (ZFSet.pair y₁ m₁) (ZFSet.pair y₂ m₂) ∧
    C₁ y₁ m₁ ∧ C₂ y₂ m₂
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hd : Definable3 V (Next X₁ X₂ f₁ f₂ D₁ D₂) := by unfold Next Grow Inside Same; zfdef
  refine internal_path (prod_mem (prod_mem hX₁ hw) (prod_mem hX₂ hw)) hd C ?_ ?_
    ⟨x₁, n₁, x₂, n₂, rfl, hc₁, hc₂⟩
  · rintro _ ⟨y₁, m₁, y₂, m₂, rfl, h₁, h₂⟩
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨(hs₁ _ _ h₁).1, (hs₁ _ _ h₁).2.1⟩,
        ZFSet.pair_mem_prod.mpr ⟨(hs₂ _ _ h₂).1, (hs₂ _ _ h₂).2.1⟩⟩
  rintro _ ⟨y₁, m₁, y₂, m₂, rfl, h₁, h₂⟩ j hj
  obtain ⟨z₁, l₁, hz₁, ha₁, hb₁, hi₁, hr₁⟩ := (hs₁ _ _ h₁).2.2 j hj
  obtain ⟨z₂, l₂, hz₂, ha₂, hb₂, hi₂, hr₂⟩ := (hs₂ _ _ h₂).2.2 j hj
  refine ⟨_, ⟨z₁, l₁, z₂, l₂, rfl, hz₁, hz₂⟩, ?_⟩
  intro _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ he he'
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
  obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨h5, h6⟩ := ZFSet.pair_inj.mp h2
  obtain ⟨h1', h2'⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨h3', h4'⟩ := ZFSet.pair_inj.mp h1'
  obtain ⟨h5', h6'⟩ := ZFSet.pair_inj.mp h2'
  subst h3 h4 h5 h6 h3' h4' h5' h6'
  exact ⟨⟨ha₁, hb₁, hi₁⟩, ⟨ha₂, hb₂, hi₂⟩, fun u hu hsu v hv hsv i hi hi' ↦
    (hr₁ u hu hsu i hi).trans (hr₂ v hv hsv i hi').symm⟩

private theorem exists_diagonal {y m : ℕ → ZFSet.{u}} (hI : I ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hRy : ∀ k t, R (zfNat k) t ↔ t = apply (y (k + 1)) (zfNat k))
    (hy : ∀ k, y k ∈ funsIn V ZFSet.omega I) (hm : ∀ k, m k ∈ ZFSet.omega)
    (hinc : ∀ k, m k ∈ m (k + 1)) (hs : ∀ k, Same (m k) (y k) (y (k + 1))) :
    ∃ z ∈ funsIn V ZFSet.omega I, (∀ k, Same (m k) (y k) z) ∧ ∀ k, zfNat k ∈ m (k + 1) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨z, hz, hzf, hsel⟩ := exists_selector_of_definable hw hI hR
    (fun i hi ↦ by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hi
      exact ⟨_, apply_mem_codomain ((mem_funsIn hw hI).mp (hy (k + 1))).2 hi, (hRy k _).mpr rfl⟩)
  have hbound (k : ℕ) : zfNat k ⊆ m k := by
    induction k with
    | zero => exact ZFSet.empty_subset _
    | succ k ih =>
      intro t ht
      obtain ⟨i, hi⟩ := mem_omega_iff.mp (hm k)
      obtain ⟨j, hj⟩ := mem_omega_iff.mp (hm (k + 1))
      have hij := hinc k
      rw [hi] at ih
      rw [hi, hj] at hij
      rw [hj]
      exact zfNat_subset_iff.mpr
        (Nat.succ_le_of_lt (lt_of_le_of_lt (zfNat_subset_iff.mp ih) (zfNat_mem_iff.mp hij))) ht
  have hb (k : ℕ) : zfNat k ∈ m (k + 1) := hbound (k + 1) (ZFSet.mem_insert _ _)
  have hcoh {k l : ℕ} (h : k ≤ l) : Same (m k) (y k) (y l) ∧ m k ⊆ m l := by
    induction l, h using Nat.le_induction with
    | base => exact ⟨.refl _ _, fun _ h ↦ h⟩
    | succ l _ ih =>
      exact ⟨ih.1.trans ((hs l).mono ih.2), fun _ ht ↦
        (isOrdinal_omega.mem (hm (l + 1))).mem_trans (ih.2 ht) (hinc l)⟩
  refine ⟨z, (mem_funsIn hw hI).mpr ⟨hz, hzf⟩, fun k i hi ↦ ?_, hb⟩
  have hi' := isOrdinal_omega.mem_trans hi (hm k)
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hi'
  rw [(hRy l _).mp (hsel _ hi')]
  rcases Nat.le_total k (l + 1) with h | h
  · exact (hcoh h).1 _ hi
  exact ((hcoh h).1 _ (hb l)).symm

/-- **Common outputs.** If one external real is witnessed for two continuous functions, then the
model has two inputs that meet all the tests and have the same output. -/
theorem Witness.common (hw₁ : Witness (funsIn V ZFSet.omega I₁) f₁ D₁ r x₁ n₁)
    (hw₂ : Witness (funsIn V ZFSet.omega I₂) f₂ D₂ r x₂ n₂) (hI₁ : I₁ ∈ V) (hI₂ : I₂ ∈ V)
    (hf₁ : f₁ ∈ funsIn V (funsIn V ZFSet.omega I₁) (omegaFunsIn V))
    (hf₂ : f₂ ∈ funsIn V (funsIn V ZFSet.omega I₂) (omegaFunsIn V)) (hD₁ : D₁ ∈ V) (hD₂ : D₂ ∈ V) :
    ∃ z₁ ∈ funsIn V ZFSet.omega I₁, ∃ z₂ ∈ funsIn V ZFSet.omega I₂, Same n₁ x₁ z₁ ∧
      Same n₂ x₂ z₂ ∧ apply f₁ z₁ = apply f₂ z₂ ∧ (∀ j ∈ ZFSet.omega, z₁ ∈ apply D₁ j) ∧
        ∀ j ∈ ZFSet.omega, z₂ ∈ apply D₂ j := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hX₁ := funsIn_mem hw hI₁
  have hX₂ := funsIn_mem hw hI₂
  obtain ⟨hfv₁, hff₁⟩ := (mem_funsIn hX₁ omegaFunsIn_mem).mp hf₁
  obtain ⟨hfv₂, hff₂⟩ := (mem_funsIn hX₂ omegaFunsIn_mem).mp hf₂
  obtain ⟨g, hg, hgf, h0, hnext⟩ := exists_common_path hw₁ hw₂ hX₁ hX₂ hfv₁ hfv₂ hD₁ hD₂
  have hval (k : ℕ) : ∃ y₁ ∈ funsIn V ZFSet.omega I₁, ∃ m₁ ∈ ZFSet.omega,
      ∃ y₂ ∈ funsIn V ZFSet.omega I₂, ∃ m₂ ∈ ZFSet.omega,
        apply g (zfNat k) = ZFSet.pair (ZFSet.pair y₁ m₁) (ZFSet.pair y₂ m₂) := by
    obtain ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hgf (zfNat_mem_omega k))
    obtain ⟨y₁, hy₁, m₁, hm₁, rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨y₂, hy₂, m₂, hm₂, rfl⟩ := ZFSet.mem_prod.mp hb
    exact ⟨y₁, hy₁, m₁, hm₁, y₂, hy₂, m₂, hm₂, he⟩
  choose y₁ hy₁ m₁ hm₁ y₂ hy₂ m₂ hm₂ he using hval
  have hstep (k : ℕ) := hnext _ (zfNat_mem_omega k) _ (hy₁ k) _ (hm₁ k) _ (hy₂ k) _ (hm₂ k)
    _ (hy₁ (k + 1)) _ (hm₁ (k + 1)) _ (hy₂ (k + 1)) _ (hm₂ (k + 1)) (he k) (he (k + 1))
  let R₁ (i t : ZFSet.{u}) : Prop := ∀ a ∈ funsIn V ZFSet.omega I₁, ∀ b ∈ ZFSet.omega,
    ∀ c ∈ ZFSet.prod (funsIn V ZFSet.omega I₂) ZFSet.omega,
      apply g (insert i i) = ZFSet.pair (ZFSet.pair a b) c → t = apply a i
  let R₂ (i t : ZFSet.{u}) : Prop := ∀ a ∈ funsIn V ZFSet.omega I₂, ∀ b ∈ ZFSet.omega,
    ∀ c ∈ ZFSet.prod (funsIn V ZFSet.omega I₁) ZFSet.omega,
      apply g (insert i i) = ZFSet.pair c (ZFSet.pair a b) → t = apply a i
  have hR₁ : Definable2 V R₁ := by unfold R₁; zfdef
  have hR₂ : Definable2 V R₂ := by unfold R₂; zfdef
  have hRy₁ (k : ℕ) (t : ZFSet.{u}) :
      R₁ (zfNat k) t ↔ t = apply (y₁ (k + 1)) (zfNat k) := by
    refine ⟨fun h ↦ h _ (hy₁ _) _ (hm₁ _) _
      (ZFSet.pair_mem_prod.mpr ⟨hy₂ (k + 1), hm₂ (k + 1)⟩) (he (k + 1)), ?_⟩
    intro ht a _ b _ c _ h
    rw [ht, (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (h.symm.trans (he (k + 1)))).1).1]
  have hRy₂ (k : ℕ) (t : ZFSet.{u}) :
      R₂ (zfNat k) t ↔ t = apply (y₂ (k + 1)) (zfNat k) := by
    refine ⟨fun h ↦ h _ (hy₂ _) _ (hm₂ _) _
      (ZFSet.pair_mem_prod.mpr ⟨hy₁ (k + 1), hm₁ (k + 1)⟩) (he (k + 1)), ?_⟩
    intro ht a _ b _ c _ h
    rw [ht, (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (h.symm.trans (he (k + 1)))).2).1]
  obtain ⟨z₁, hz₁, hs₁, hb₁⟩ := exists_diagonal hI₁ hR₁ hRy₁ hy₁ hm₁ (fun k ↦ (hstep k).1.1)
    fun k ↦ (hstep k).1.2.1
  obtain ⟨z₂, hz₂, hs₂, hb₂⟩ := exists_diagonal hI₂ hR₂ hRy₂ hy₂ hm₂ (fun k ↦ (hstep k).2.1.1)
    fun k ↦ (hstep k).2.1.2.1
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (h0.symm.trans (he 0))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
  refine ⟨z₁, hz₁, z₂, hz₂, hs₁ 0, hs₂ 0,
    isFunc_ext (mem_omegaFunsIn.mp (apply_mem_codomain hff₁ hz₁)).2
      (mem_omegaFunsIn.mp (apply_mem_codomain hff₂ hz₂)).2 ?_, ?_, ?_⟩
  · exact forall_mem_omega.mpr fun k ↦ (hstep k).2.2 _ hz₁ (hs₁ (k + 1)) _ hz₂ (hs₂ (k + 1)) _
      (hb₁ k) (hb₂ k)
  · exact forall_mem_omega.mpr fun k ↦ (hstep k).1.2.2 _ hz₁ (hs₁ (k + 1))
  exact forall_mem_omega.mpr fun k ↦ (hstep k).2.1.2.2 _ hz₂ (hs₂ (k + 1))

/-- Two decisions witnessed by one external real agree. -/
theorem Advice.agree {Q₁ Q₂ : ForcingPoset V} {side₁ side₂ : Prop}
    (h₁ : Advice Q₁ L₁ A G₁ f₁ O₁ D₁) (h₂ : Advice Q₂ L₂ A G₂ f₂ O₂ D₂)
    (hd₁ : Decides (inputs Q₁) O₁ x₁ n₁ side₁) (hd₂ : Decides (inputs Q₂) O₂ x₂ n₂ side₂)
    (hw₁ : Witness (inputs Q₁) f₁ D₁ r x₁ n₁) (hw₂ : Witness (inputs Q₂) f₂ D₂ r x₂ n₂) :
    side₁ ↔ side₂ := by
  have hD₁ := ((mem_funsIn omega_mem (powersetIn_mem (inputs_mem Q₁))).mp h₁.tests).1
  have hD₂ := ((mem_funsIn omega_mem (powersetIn_mem (inputs_mem Q₂))).mp h₂.tests).1
  obtain ⟨z₁, hz₁, z₂, hz₂, hs₁, hs₂, he, ha₁, ha₂⟩ :=
    hw₁.common hw₂ Q₁.P_mem Q₂.P_mem h₁.output h₂.output hD₁ hD₂
  have e₁ := (h₁.approx.2.2 z₁ hz₁ ha₁).trans (hd₁ z₁ hz₁ hs₁)
  have e₂ := (h₂.approx.2.2 z₂ hz₂ ha₂).trans (hd₂ z₂ hz₂ hs₂)
  rw [he] at e₁
  exact e₁.symm.trans e₂

assert_standard_axioms Advice.agree

end TopologyByExample.Forcing.UniversalBaire
