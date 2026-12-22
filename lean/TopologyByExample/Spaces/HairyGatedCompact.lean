/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.HairyColimit
public import TopologyByExample.Spaces.GatedBetaFan
public import TopologyByExample.Spaces.GatedBig
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# Compact hairy extensions of gated continua

Taking a single hairy extension `HairyColimit.Hairy Y Y y₀` of a gated continuum yields a
compact Hausdorff, connected, locally connected, sequentially discrete, totally path-disconnected,
non-ccc space containing `βℕ`:

* `HairyGatedCompact` (over `Gated.Space`) has cardinality `2^𝔠`;
* `GatedBig.HairyBigCompact` (over `GatedBig.Space`) has cardinality strictly greater than `2^𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.HairyGatedCompact

/-- Compact hairy extension of `Gated.Space` with itself as hairs. -/
abbrev Space : Type := HairyColimit.Hairy Gated.Space Gated.Space GatedBetaFan.baseG

instance : Nonempty Space := ⟨⟨GatedBetaFan.baseG, GatedBetaFan.baseG⟩⟩

instance : T2Space Space := HairyColimit.instT2SpaceHairy GatedBetaFan.baseG

instance : CompactSpace Space := HairyColimit.instCompactSpaceHairy GatedBetaFan.baseG

theorem connected : ConnectedSpace Space :=
  HairyColimit.hairy_connected GatedBetaFan.baseG

theorem locallyConnected : LocallyConnectedSpace Space :=
  HairyColimit.hairy_locallyConnected GatedBetaFan.baseG

theorem sequentiallyDiscrete : SequentiallyDiscreteSpace Space :=
  HairyColimit.hairy_sequentiallyDiscrete GatedBetaFan.baseG

private theorem totallyPathDisconnected_of_seqDiscrete {X : Type*} [TopologicalSpace X]
    [T1Space X] [SequentiallyDiscreteSpace X] : TotallyPathDisconnectedSpace X := by
  refine ⟨fun a b ⟨γ⟩ ↦ ?_⟩
  by_contra hne
  let S : Set unitInterval := {t | γ t = a}
  have hScl : IsClosed S := isClosed_singleton.preimage γ.continuous
  have hSopen : IsOpen S := by
    rw [isOpen_iff_mem_nhds]
    intro t ht
    by_contra hnot
    have hmem : ∀ n : ℕ, ∃ s : unitInterval,
        s ∈ Metric.ball t ((1 : ℝ) / ((n : ℝ) + 1)) ∧ γ s ≠ a := by
      intro n
      by_contra hall; push Not at hall
      exact hnot (Filter.mem_of_superset (Metric.ball_mem_nhds t (by positivity)) hall)
    choose s hsdist hsne using hmem
    have hstend : Filter.Tendsto s Filter.atTop (𝓝 t) := by
      rw [Metric.tendsto_atTop]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun n hn ↦ (Metric.mem_ball.mp (hsdist n)).trans ?_⟩
      have hle : ((1 : ℝ) / ((n : ℝ) + 1)) ≤ (1 : ℝ) / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
      exact hle.trans_lt hN
    have hγtend : Filter.Tendsto (γ ∘ s) Filter.atTop (𝓝 (γ t)) :=
      γ.continuous.continuousAt.tendsto.comp hstend
    have hev := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (γ ∘ s) (γ t) hγtend
    obtain ⟨n, hn⟩ := hev.exists
    exact hsne n (hn.trans ht)
  have hall := (show IsClopen S from ⟨hScl, hSopen⟩).eq_univ ⟨0, γ.source⟩
  have h1 : (1 : unitInterval) ∈ S := hall ▸ mem_univ 1
  exact hne (γ.target.symm.trans h1).symm

theorem totallyPathDisconnected : TotallyPathDisconnectedSpace Space := by
  have : TotallyPathDisconnectedSpace Gated.Space := totallyPathDisconnected_of_seqDiscrete
  exact HairyColimit.hairy_totallyPathDisconnected GatedBetaFan.baseG

theorem beta : ContainsBetaNat Space := by
  obtain ⟨e, he⟩ := Gated.beta
  exact ⟨HairyColimit.hairyBase GatedBetaFan.baseG ∘ e,
    (HairyColimit.isEmbedding_hairyBase GatedBetaFan.baseG).comp he⟩

theorem not_ccc :
    ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  obtain ⟨other, hne⟩ : ∃ x : Gated.Space, x ≠ GatedBetaFan.baseG := by
    by_contra h
    push Not at h
    have : Subsingleton Gated.Space := ⟨fun a b ↦ (h a).trans (h b).symm⟩
    have hle : #Gated.Space ≤ 1 := Cardinal.le_one_iff_subsingleton.mpr this
    rw [Gated.card] at hle
    exact not_lt_of_ge hle ((one_lt_aleph0.trans aleph0_lt_continuum).trans (cantor 𝔠))
  let fam (y : Gated.Space) : Set Space :=
    HairyColimit.hairySlice GatedBetaFan.baseG y ({GatedBetaFan.baseG}ᶜ)
  have hopen : ∀ y, IsOpen (fam y) := fun y ↦
    HairyColimit.isOpen_hairySlice isClosed_singleton.isOpen_compl (fun h ↦ h rfl)
  have hnonempty : ∀ y, (fam y).Nonempty := fun y ↦ ⟨⟨y, other⟩, rfl, hne⟩
  have hdisj : ∀ y₁ y₂, y₁ ≠ y₂ → Disjoint (fam y₁) (fam y₂) := fun y₁ y₂ hneq ↦ by
    rw [Set.disjoint_left]
    intro p h1 h2
    exact hneq (h1.1.symm.trans h2.1)
  have hinj : Function.Injective fam := fun y₁ y₂ h ↦ by
    by_contra hneq
    obtain ⟨p, hp⟩ := hnonempty y₁
    exact disjoint_left.mp (hdisj y₁ y₂ hneq) hp (h ▸ hp)
  have hcnt := hccc (range fam)
    (by rintro _ ⟨y, rfl⟩; exact ⟨hopen y, hnonempty y⟩)
    (by rintro _ ⟨y₁, rfl⟩ _ ⟨y₂, rfl⟩ hneq
        exact hdisj y₁ y₂ fun h ↦ hneq (congrArg fam h))
  have hGcnt : Countable Gated.Space :=
    (countable_coe_iff.2 hcnt).of_equiv _ (Equiv.ofInjective fam hinj).symm
  have hle : #Gated.Space ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [Gated.card] at hle
  exact not_lt_of_ge hle (aleph0_lt_continuum.trans (cantor 𝔠))

theorem card : #Space = 2 ^ 𝔠 := by
  have heq : Space ≃ Gated.Space × Gated.Space :=
    { toFun := fun p ↦ (p.fst, p.snd)
      invFun := fun p ↦ ⟨p.1, p.2⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr heq, mk_prod, lift_id, Gated.card]
  exact mul_eq_self (aleph0_le_continuum.trans (cantor 𝔠).le)

/-! ### Compact hairy extension of `GatedBig.Space` -/

/-- Compact hairy extension of `GatedBig.Space` with itself as hairs. -/
abbrev BigSpace : Type := GatedBig.HairyBigCompact

instance : Nonempty BigSpace := ⟨GatedBig.hbcPt0⟩

theorem big_connected : ConnectedSpace BigSpace :=
  HairyColimit.hairy_connected GatedBig.basePt

theorem big_locallyConnected : LocallyConnectedSpace BigSpace :=
  HairyColimit.hairy_locallyConnected GatedBig.basePt

theorem big_sequentiallyDiscrete : SequentiallyDiscreteSpace BigSpace :=
  HairyColimit.hairy_sequentiallyDiscrete GatedBig.basePt

theorem big_totallyPathDisconnected : TotallyPathDisconnectedSpace BigSpace := by
  have : TotallyPathDisconnectedSpace GatedBig.Space := totallyPathDisconnected_of_seqDiscrete
  exact HairyColimit.hairy_totallyPathDisconnected GatedBig.basePt

theorem big_beta : ContainsBetaNat BigSpace := by
  obtain ⟨e, he⟩ := GatedBig.beta.out
  exact ⟨HairyColimit.hairyBase GatedBig.basePt ∘ e,
    (HairyColimit.isEmbedding_hairyBase GatedBig.basePt).comp he⟩

theorem big_not_ccc :
    ¬(∀ S : Set (Set BigSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let fam (y : GatedBig.Space) : Set BigSpace :=
    HairyColimit.hairySlice GatedBig.basePt y ({GatedBig.basePt}ᶜ)
  have hopen : ∀ y, IsOpen (fam y) := fun y ↦
    HairyColimit.isOpen_hairySlice isClosed_singleton.isOpen_compl (fun h ↦ h rfl)
  have hne : ∀ y, (fam y).Nonempty := fun y ↦
    ⟨⟨y, GatedBig.otherPt⟩, rfl, GatedBig.basePt_ne_otherPt.symm⟩
  have hdisj : ∀ y₁ y₂, y₁ ≠ y₂ → Disjoint (fam y₁) (fam y₂) := fun y₁ y₂ hneq ↦ by
    rw [Set.disjoint_left]
    intro p h1 h2
    exact hneq (h1.1.symm.trans h2.1)
  have hinj : Function.Injective fam := fun y₁ y₂ h ↦ by
    by_contra hneq
    obtain ⟨p, hp⟩ := hne y₁
    exact disjoint_left.mp (hdisj y₁ y₂ hneq) hp (h ▸ hp)
  have hcnt := hccc (range fam)
    (by rintro _ ⟨y, rfl⟩; exact ⟨hopen y, hne y⟩)
    (by rintro _ ⟨y₁, rfl⟩ _ ⟨y₂, rfl⟩ hneq
        exact hdisj y₁ y₂ fun h ↦ hneq (congrArg fam h))
  have hScnt : Countable GatedBig.Space :=
    (countable_coe_iff.2 hcnt).of_equiv _ (Equiv.ofInjective fam hinj).symm
  have hle : #GatedBig.Space ≤ 2 ^ 𝔠 :=
    Cardinal.mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor 𝔠).le)
  exact GatedBig.not_card_le_two_to_c hle

theorem big_not_card_le_two_to_c : ¬(#BigSpace ≤ 2 ^ 𝔠) := fun hle ↦
  GatedBig.not_card_le_two_to_c ((Cardinal.mk_le_of_injective
    (HairyColimit.isEmbedding_hairyBase GatedBig.basePt).injective).trans hle)

end TopologyByExample.HairyGatedCompact
