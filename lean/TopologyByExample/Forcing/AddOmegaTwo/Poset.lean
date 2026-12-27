/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Poset.Superset
public import TopologyByExample.Forcing.Preservation.AddSubsets
public import TopologyByExample.Forcing.Preservation.PartialFunctions
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Adding subsets of `ω₂`

The poset `Add(ω₂, κ)` of partial functions from `κ × ω₂` to `2` of size at most `ℵ₁`. If `ω₂` is
preserved, then the extension has an injection of `κ` into the power set of `ω₂`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

The proofs about the poset adapt those for `Add(ω₁, κ)`, written by Gemini under the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Size at most ℵ₁ inside M. -/
def SmallIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : Prop :=
  HasInjectionIn M a (aleph1In M)

theorem smallIn_empty : SmallIn M ∅ :=
  hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (fun _ h => (ZFSet.notMem_empty _ h).elim)

theorem smallIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hab : a ⊆ b) (hcb : SmallIn M b) : SmallIn M a :=
  hasInjectionIn_trans ha hb aleph1In_mem (hasInjectionIn_of_subset ha hab) hcb

theorem smallIn_of_hasSurjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsurj : HasSurjectionIn M b a) (hcb : SmallIn M b) : SmallIn M a :=
  hasInjectionIn_trans ha hb aleph1In_mem (hasInjectionIn_of_hasSurjectionIn ha hb hsurj) hcb

theorem smallIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hca : SmallIn M a) : SmallIn M (insert x a) := by
  rw [ZFSet.insert_eq]
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : ZFSet.omega.{u} ⊆ aleph1In M := omega_subset_alephNatIn 1
  have hX := TransitiveModel.singleton_mem hx
  exact hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In h1 hX ha
    (hasInjectionIn_trans hX hW aleph1In_mem (isCountableIn_singleton hx)
      (hasInjectionIn_of_subset hW h1)) hca

theorem definable1_smallIn : Definable1 M (SmallIn M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hD : DefinablePred M (fun ρ => ∃ f ∈ M, IsInjection (ρ 0) (aleph1In M) f) :=
    DefinablePred.ex ((Delta0Pred.isInjection hTrans hNe 2 0 1).spec hW).toDefinable
  exact hD.of_iff fun _ _ => Iff.rfl

/-- The set of partial functions of size at most ℵ₁ from `a` to `b` inside `M`. -/
def smallPartialFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => IsFunction f ∧ SmallIn M (dom f))
    (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem mem_smallPartialFunsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ smallPartialFunsIn M a b ↔
      f ∈ M ∧ f ⊆ ZFSet.prod a b ∧ IsFunction f ∧ SmallIn M (dom f) := by
  unfold smallPartialFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  tauto

theorem smallPartialFunsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    smallPartialFunsIn M a b ∈ M := by
  unfold smallPartialFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ SmallIn M d) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (definable1_smallIn (M := M))))
  have hP' : Definable1 M (fun f => IsFunction f ∧ SmallIn M (dom f)) := by
    refine hP.of_iff fun ρ hρ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, rfl, h⟩ => h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP'
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

/-- The forcing of partial functions of size at most ℵ₁, ordered by reverse inclusion. -/
def addOmega2Poset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M :=
  supersetPoset (smallPartialFunsIn_mem (TransitiveModel.prod_mem hκM aleph2In_mem)
    (TransitiveModel.zfNat_mem 2)) ((mem_smallPartialFunsIn (TransitiveModel.prod_mem hκM
      aleph2In_mem) (TransitiveModel.zfNat_mem 2)).mpr ⟨TransitiveModel.empty_mem M,
        ZFSet.empty_subset _, isFunction_empty, by simpa only [dom_empty] using smallIn_empty⟩)
    fun _ _ ↦ ZFSet.empty_subset _

theorem mem_addOmega2Poset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (addOmega2Poset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) ∧
        IsFunction p ∧ SmallIn M (dom p) :=
  mem_smallPartialFunsIn (TransitiveModel.prod_mem hκM aleph2In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

theorem addOmega2Poset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (addOmega2Poset M κ hκM).Le p q ↔
      p ∈ (addOmega2Poset M κ hκM).P ∧ q ∈ (addOmega2Poset M κ hκM).P ∧ q ⊆ p :=
  supersetPoset_le

/-- Union of two agreeing conditions in `Add(ω₂, κ)` witnesses compatibility. -/
theorem addOmega2Poset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (addOmega2Poset M κ hκM).P) (hp₂ : p₂ ∈ (addOmega2Poset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (addOmega2Poset M κ hκM).Compat p₁ p₂ :=
  compat_of_partial_functions aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
    (mem_addOmega2Poset_P hκM) (addOmega2Poset_le_iff hκM) hp₁ hp₂ hAgree

/-- **Adding `κ` Subsets of `ω₂`**: forcing over `M : CTM` with `Add(ω₂, κ)` produces an injection
`κ ↪ 𝒫^{M[G]}(ω₂^{M[G]})` in `M[G]`. -/
theorem addOmega2Poset_adds_kappa_subsets (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier κ hκM) G)
    (h1Eq : aleph2In (M.extend (addOmega2Poset M.carrier κ hκM) hG).carrier =
      aleph2In M.carrier) :
    let MG := (M.extend (addOmega2Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG (aleph2In MG)) := by
  intro MG
  rw [h1Eq]
  exact hasInjectionIn_powersetIn_of_small_partial_functions M hκM aleph2In_mem aleph1In_mem
    isCardinalIn_aleph1In (omega_subset_alephNatIn 1) not_hasInjectionIn_aleph2In_aleph1In
    (mem_addOmega2Poset_P hκM) (addOmega2Poset_le_iff hκM) hG

assert_standard_axioms addOmega2Poset_adds_kappa_subsets

end TopologyByExample.Forcing
