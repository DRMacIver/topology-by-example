/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.CountableModel
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CoherentNormality.Prediction
import TopologyByExample.Forcing.NoNewReals.Transfer
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.Unpredictable.GoodModel
import TopologyByExample.Forcing.Unpredictable.Values

/-!
# Reading two predictors below a common height

Suppose two generic filters meet each dense set of a countable
elementary submodel through a common element of the submodel. Their
evaluations of a function name in that model agree up to its height,
which is closed under both functions. Thus a question depending only on
these values cannot predict two opposite bits there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoinChains

open TransitiveModel PPointLimit CoherentNormality Unpredictable

/-- The two readings agree on the predictor and have a common closure point. -/
structure Read (W δ r₁ h₁ r₂ h₂ : ZFSet.{u}) : Prop where
  /-- The first auxiliary function respects the height. -/
  first : ClosedUnder W h₁ δ
  /-- The second auxiliary function respects the height. -/
  second : ClosedUnder W h₂ δ
  /-- The first predictor uses only values below the height. -/
  left : ClosedUnder W r₁ δ
  /-- The second predictor uses only values below the height. -/
  right : ClosedUnder W r₂ δ
  /-- Identical values on the common initial segment. -/
  agree : ∀ a ∈ δ, ∀ i ∈ W, ZFSet.pair a i ∈ r₁ ↔ ZFSet.pair a i ∈ r₂

/-- Agreement of the questions below the height suffices for a contradiction
if both readings predict the membership bit correctly. -/
theorem Read.fails {W δ r₁ h₁ r₂ h₂ E₁ E₂ A₁ A₂ Q₁ Q₂ : ZFSet.{u}}
    (h : Read W δ r₁ h₁ r₂ h₂) (hd : δ ∈ W) (he₁ : δ ∈ E₁) (he₂ : δ ∈ E₂)
    (ha₁ : δ ∈ A₁) (ha₂ : δ ∉ A₂)
    (hq : ∀ m ∈ ZFSet.omega, ∀ a ∈ δ, ∀ i ∈ δ, Rel₄ Q₁ δ m a i ↔ Rel₄ Q₂ δ m a i) :
    FailsBelow W ZFSet.omega E₁ Q₁ A₁ r₁ h₁ ∨ FailsBelow W ZFSet.omega E₂ Q₂ A₂ r₂ h₂ := by
  by_contra hn
  obtain ⟨hn₁, hn₂⟩ := not_or.mp hn
  exact ha₂ ((mem_iff_of_predictions (fun he ↦ hn₁ ⟨δ, hd, he₁, h.first, he⟩)
    (fun he ↦ hn₂ ⟨δ, hd, he₂, h.second, he⟩) h.agree fun m hm a ha i hi hai ↦
      hq m hm a ha i (h.left.2 a ha i hi hai)).mp ha₁)

variable {M : CTM.{u}}

local notation "W" => aleph1In M.carrier

/-- Common representatives of dense sets force common readings up to
the first model's height. The two generic extensions can be different. -/
theorem exists_read (P : ForcingPoset M.carrier) {ρ η : ZFSet.{u}}
    (hr : ρ ∈ M.carrier) (hrn : IsName P.P ρ) (hh : η ∈ M.carrier) (hhn : IsName P.P η) :
    ∃ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) ∧
      ∀ {θ K G₁ G₂}, Model M.carrier θ K → (∀ x ∈ l, x ∈ K) →
        IsGeneric P G₁ → IsGeneric P G₂ →
        (∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ u ∈ D, u ∈ K ∧ u ∈ G₁ ∧ u ∈ G₂) →
        ZFSet.IsFunc W W (val G₁ ρ) → ZFSet.IsFunc W W (val G₁ η) →
        ZFSet.IsFunc W W (val G₂ ρ) → ZFSet.IsFunc W W (val G₂ η) →
        Read W (Model.height M.carrier K) (val G₁ ρ) (val G₁ η) (val G₂ ρ) (val G₂ η) := by
  refine ⟨[ρ, η, P.P, P.le, P.one, powersetIn M.carrier P.P], by
    simp [hr, hh, P.P_mem, P.le_mem, P.one_mem, powersetIn_mem P.P_mem], ?_⟩
  intro θ K G₁ G₂ hK hl hg₁ hg₂ hd hr₁ hh₁ hr₂ hh₂
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hrK, hhK, hp, hle, ho, hpow⟩ := hl
  let δ := Model.height M.carrier K
  have he (a) (ha : a ∈ W) : a ∈ K ↔ a ∈ δ :=
    ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h, ha⟩, fun h ↦ (ZFSet.mem_inter.mp h).1⟩
  have h0 : ∅ ∈ K := elemSubmodel_empty_mem hK.mem hK.regular hK.omega hK.elem.2.2 ⟨_, hp⟩
  have hc {G q f} (hg : IsGeneric P G) (hq : q ∈ G) (hm : IsNGenericIn M.carrier P K q)
      (hf : f ∈ K) (hn : IsName P.P f) (hff : ZFSet.IsFunc W W (val G f)) :
      ClosedUnder W (val G f) δ := by
    refine ⟨⟨∅, zero_mem_aleph1, (he _ zero_mem_aleph1).mp h0⟩, fun a ha i _ hai ↦ ?_⟩
    exact closed_of_condition hK (hK.hered hpow) hp hle ho hg hq hm
      (hK.aleph1 hp) he hf hn hff ha (ZFSet.mem_inter.mp ha).2 hai
  obtain ⟨q₁, hq₁, hm₁⟩ := exists_condition_of_meets hK.elem.1 hg₁ fun D hD hs hv ↦ by
    obtain ⟨u, hu, hk, h, -⟩ := hd D hD hs hv
    exact ⟨u, hu, hk, h⟩
  obtain ⟨q₂, hq₂, hm₂⟩ := exists_condition_of_meets hK.elem.1 hg₂ fun D hD hs hv ↦ by
    obtain ⟨u, hu, hk, -, h⟩ := hd D hD hs hv
    exact ⟨u, hu, hk, h⟩
  have h₁ := hc hg₁ hq₁ hm₁ hrK hrn hr₁
  have h₂ := hc hg₂ hq₂ hm₂ hrK hrn hr₂
  refine ⟨hc hg₁ hq₁ hm₁ hhK hhn hh₁, hc hg₂ hq₂ hm₂ hhK hhn hh₂, h₁, h₂, ?_⟩
  intro a ha i hi
  by_cases h : i ∈ δ
  swap
  · exact iff_of_false (fun x ↦ h (h₁.2 a ha i hi x)) (fun x ↦ h (h₂.2 a ha i hi x))
  have hm := hK.pair (ZFSet.mem_inter.mp ha).1 ((he i hi).mpr h)
  have hd' (D) (hD : D ∈ K) (hs : D ⊆ P.P) (hv : P.IsDense D) :
      ∃ u ∈ D, u ∈ G₁ ∧ u ∈ G₂ := by
    obtain ⟨u, hu, -, h⟩ := hd D hD hs hv
    exact ⟨u, hu, h⟩
  have ht := NoNewReals.transfer hK hp hle (hK.hered hpow) hg₁ hg₂ hd' (PureDelta0.mem 0 1)
    [check P.one (ZFSet.pair a i), ρ] (by simp [hK.check_mem ho hm, hrK])
    (by simp [hrn, isName_check P.one_mem_P])
  simp only [List.map_cons, val_check hg₁.one_mem, val_check hg₂.one_mem] at ht
  exact ht

assert_standard_axioms exists_read
assert_standard_axioms Read.fails

end TopologyByExample.Forcing.CoinChains
