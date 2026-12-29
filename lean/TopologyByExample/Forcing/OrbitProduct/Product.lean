/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitProduct.Action
public import TopologyByExample.Forcing.OrbitProduct.Generic
public import TopologyByExample.Forcing.OrbitProduct.Free
public import TopologyByExample.Forcing.HereditaryRows.StageRule
import TopologyByExample.Forcing.Combinatorics.DeltaSystem
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.RandomFree.Preservation
import TopologyByExample.Forcing.RandomSampling.Dominated

/-!
# The chain condition for the product

In an uncountable family, thin the finite supports to a Δ-system. Only finitely many
coordinates in the root require a compatibility argument. Thin once for each, and use a
single uniform ultrafilter to find two indices compatible at all these coordinates at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitProduct

open TransitiveModel FreePoset Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R A J e i j : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

/-- A factor of the product may be σ-centred or a presentation of the free set forcing. -/
@[expose] def Good (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : Prop :=
  (∃ P : ForcingPoset V, P.P = aleph1In V ∧ P.le = R ∧ IsSigmaCentredIn V P) ∨
    ∃ S, Thin V S ∧ ∃ a ∈ V, IsCopy (freeParts V S) (promises V S) R (aleph1In V) a

theorem good_of_centred (hR : R ∈ V) (hp : Hechler.IsPre W R)
    (hs : ∀ P : ForcingPoset V, P.P = W → P.le = R → IsSigmaCentredIn V P) : Good V R := by
  let P : ForcingPoset V := ⟨W, R, ∅, aleph1In_mem, hR, empty_mem V, hp.zero, hp.sub, hp.refl,
    fun _ _ _ ↦ hp.trans _ _ _, hp.top⟩
  exact .inl ⟨P, rfl, rfl, hs P rfl rfl⟩

/-- The compatibility test on a cofinal subfamily. This version also makes sense
for old factors in an extension with more promises. -/
@[expose] def Test (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : Prop :=
  ∀ {J Z}, J ∈ V → J ⊆ aleph1In V → IsCofinalAleph1In V J →
    Z ∈ V → ZFSet.IsFunc J (aleph1In V) Z →
    ∃ K ∈ V, K ⊆ J ∧ IsCofinalAleph1In V K ∧
      Large V K fun i j ↦ Meet (aleph1In V) R (apply Z i) (apply Z j)

theorem Good.test (h : Good V R) : Test V R := by
  intro J Z hj hs hu hz hf
  rcases h with ⟨_, h₁, h₂, h₃⟩ | ⟨_, h₁, _, h₂, h₃⟩
  · exact centred h₁ h₂ h₃ hj hs hu hz hf
  exact free h₁ h₂ h₃ (promises_mem h₁.mem) (fun _ hp ↦ hp)
    (fun _ hp _ hq ↦ union_mem_finSubsetsIn (boundedSets_mem h₁.mem) hp hq) hj hs hu hz hf

private theorem Test.thin (h : Test V R) (he : Codes V e) {d : ZFSet.{u}} (hd : d ∈ Γ)
    (hj : J ∈ V) (hs : J ⊆ W) (hu : IsCofinalAleph1In V J) :
    ∃ K ∈ V, K ⊆ J ∧ IsCofinalAleph1In V K ∧
      Large V K fun i j ↦ Meet W R (apply (apply e i) d) (apply (apply e j) d) := by
  have hw := aleph1In_mem (M := V)
  have hv := he.mem
  have hdv := trans (finSubsetsIn_mem hw) hd
  obtain ⟨Z, hz, hf, hh⟩ := exists_selector_of_definable hj hw
    (P := fun i a ↦ apply (apply e i) d = a) (by zfdef) fun i hi ↦ ⟨_, he.value (hs hi) d, rfl⟩
  obtain ⟨K, hk, hkJ, hku, h⟩ := h hj hs hu hz hf
  refine ⟨K, hk, hkJ, hku, fun U hU hK 𝒰 h𝒰 ↦ ?_⟩
  filter_upwards [h𝒰 _ hK, h U hU hK 𝒰 h𝒰] with i hi hl
  filter_upwards [h𝒰 _ hK, hl] with j hj' h'
  rwa [hh i (hkJ hi), hh j (hkJ hj')]

namespace Codes

variable (he : Codes V e)
include he

private theorem root (h : ∀ d ∈ Γ, Test V (apply A d)) (hj : J ∈ V) (hs : J ⊆ W)
    (hu : IsCofinalAleph1In V J) (s : Finset ZFSet.{u}) (hg : ∀ d ∈ s, d ∈ Γ) :
    ∃ K ∈ V, K ⊆ J ∧ IsCofinalAleph1In V K ∧
      ∀ d ∈ s, Large V K fun i j ↦ Meet W (apply A d) (apply (apply e i) d)
        (apply (apply e j) d) := by
  induction s using Finset.cons_induction with
  | empty => exact ⟨J, hj, fun _ h ↦ h, hu, by simp⟩
  | cons d s _ ih =>
    obtain ⟨I, hi, hij, hci, hl⟩ := ih fun _ ha ↦ hg _ (Finset.mem_cons_of_mem ha)
    have hiw : I ⊆ W := fun _ ha ↦ hs (hij ha)
    have hd := hg d (Finset.mem_cons_self _ _)
    obtain ⟨K, hk, hki, hck, hh⟩ := Test.thin (h d hd) he hd hi hiw hci
    refine ⟨K, hk, fun _ ha ↦ hij (hki ha), hck, fun t ht ↦ ?_⟩
    rcases Finset.mem_cons.mp ht with rfl | ht
    · exact hh
    exact (hl t ht).mono hi hiw hki

/-- A common extension over the overlap suffices. -/
theorem meet (hp : ∀ d ∈ Γ, Hechler.IsPre W (apply A d)) (hi : i ∈ W) (hj : j ∈ W)
    (h : ∀ d ∈ dom (apply e i) ∩ dom (apply e j),
      Meet W (apply A d) (apply (apply e i) d) (apply (apply e j) d)) :
    Meet W (order W Γ e A) i j := by
  classical
  let s : Set ZFSet.{u} := {d | d ∈ dom (apply e i)} ∪ {d | d ∈ dom (apply e j)}
  have hs : ∀ d ∈ s, d ∈ Γ := fun _ hd ↦ hd.elim (fun h ↦ he.dom_sub hi h)
    (fun h ↦ he.dom_sub hj h)
  have hex (d) (hd : d ∈ s) :
      Meet W (apply A d) (apply (apply e i) d) (apply (apply e j) d) := by
    have hpre := hp d (hs d hd)
    by_cases h₁ : d ∈ dom (apply e i)
    · by_cases h₂ : d ∈ dom (apply e j)
      · exact h _ (ZFSet.mem_inter.mpr ⟨h₁, h₂⟩)
      rw [apply_eq_empty_of_notMem_dom h₂]
      exact ⟨_, he.value hi d, hpre.refl _ (he.value hi d), hpre.top _ (he.value hi d)⟩
    rw [apply_eq_empty_of_notMem_dom h₁]
    exact ⟨_, he.value hj d, hpre.top _ (he.value hj d), hpre.refl _ (he.value hj d)⟩
  unfold Meet at hex
  choose! f hf hle using hex
  let g := fun d ↦ if d ∈ s then f d else ∅
  obtain ⟨k, hk, hv⟩ := he.exists_values (s := s) ((he.finite hi).union (he.finite hj)) hs g
    (fun d hd ↦ by simpa only [g, ite_eq_left hd] using hf d hd)
    fun d hd ↦ by simp only [g, ite_eq_right hd]
  have hl (d) (hd : d ∈ Γ) :
      ZFSet.pair (apply (apply e k) d) (apply (apply e i) d) ∈ apply A d ∧
      ZFSet.pair (apply (apply e k) d) (apply (apply e j) d) ∈ apply A d := by
    by_cases hm : d ∈ s
    · simpa only [hv, g, ite_eq_left hm] using hle d hm
    rw [apply_eq_empty_of_notMem_dom (show d ∉ dom (apply e i) from fun h ↦ hm (.inl h)),
      apply_eq_empty_of_notMem_dom (show d ∉ dom (apply e j) from fun h ↦ hm (.inr h))]
    exact ⟨(hp d hd).top _ (he.value hk d), (hp d hd).top _ (he.value hk d)⟩
  exact ⟨k, hk, (pair_mem_order hk hi).mpr fun d hd ↦ (hl d hd).1,
    (pair_mem_order hk hj).mpr fun d hd ↦ (hl d hd).2⟩

/-- The product is a preorder with countable antichains. -/
theorem ccc_of_test (hp : ∀ d ∈ Γ, Hechler.IsPre W (apply A d))
    (hc : ∀ d ∈ Γ, Test V (apply A d)) :
    StageRule.IsCountablePreorder V (order W Γ e A) := by
  have hpre := he.pre hp
  refine ⟨hpre.refl, hpre.top, fun _ _ _ _ _ _ ↦ hpre.trans _ _ _, fun J hj hs ha ↦ ?_⟩
  by_contra hunc
  have hg := finSubsetsIn_mem (aleph1In_mem (M := V))
  have hev := he.mem
  obtain ⟨F, hf, hf', hdom⟩ := exists_selector_of_definable hj (finSubsetsIn_mem hg)
    (P := fun i d ↦ dom (apply e i) = d) (by zfdef) fun i hi ↦ ⟨_,
      (mem_finSubsetsIn_iff hg).mpr ⟨he.dom_sub (hs hi), he.finite (hs hi)⟩, rfl⟩
  obtain ⟨I, hi, hij, hci, r, _, hr, hrΓ, hΔ⟩ :=
    exists_uncountable_delta_subset hj hg hf hunc hf'
  have hiw : I ⊆ W := fun _ h ↦ hs (hij h)
  have hu := PnRows.isCofinal_of_uncountable hi hiw hci
  obtain ⟨K, hk, hki, hku, hl⟩ := he.root hc hi hiw hu hr.finite.toFinset fun d hd ↦
    hrΓ (hr.finite.mem_toFinset.mp hd)
  have hkw : K ⊆ W := fun _ h ↦ hiw (hki h)
  obtain ⟨U, hU, hK⟩ := exists_isUniformUltrafilterIn hku hk hkw
  obtain ⟨𝒰, h𝒰⟩ := hU.exists_ultrafilter
  have hall : ∀ᶠ i in 𝒰, ∀ d ∈ r, ∀ᶠ j in 𝒰, Meet W (apply A d)
      (apply (apply e i) d) (apply (apply e j) d) :=
    (eventually_all_finite hr.finite).mpr fun d hd ↦
      hl d (hr.finite.mem_toFinset.mpr hd) _ hU hK 𝒰 h𝒰
  obtain ⟨i, hiK, h₁⟩ := ((h𝒰 _ hK).and hall).exists
  have htail := h𝒰 _ (RandomFree.tail hU (hkw hiK))
  obtain ⟨j, hjK, ht, h₂⟩ :=
    ((h𝒰 _ hK).and (htail.and ((eventually_all_finite hr.finite).mpr h₁))).exists
  have hne : i ≠ j := fun h ↦ ZFSet.mem_irrefl i (h.symm ▸ (ZFSet.mem_sep.mp ht).2)
  have h₃ := hij (hki hiK)
  have h₄ := hij (hki hjK)
  refine ha i h₃ j h₄ hne (he.meet hp (hs h₃) (hs h₄) ?_)
  rw [hdom _ h₃, hdom _ h₄, hΔ _ (hki hiK) _ (hki hjK) hne]
  exact h₂

theorem ccc (hp : ∀ d ∈ Γ, Hechler.IsPre W (apply A d))
    (hc : ∀ d ∈ Γ, Good V (apply A d)) :
    StageRule.IsCountablePreorder V (order W Γ e A) :=
  he.ccc_of_test hp fun d hd ↦ (hc d hd).test

end Codes

end TopologyByExample.Forcing.OrbitProduct
