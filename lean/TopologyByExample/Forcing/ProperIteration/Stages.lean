/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Continuum
public import TopologyByExample.Forcing.ProperIteration.CH
import TopologyByExample.Forcing.Iteration.Succ
import TopologyByExample.Forcing.Iteration.SmallFamilies
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# Small sets appear at earlier stages

Over a model of the continuum hypothesis, let the iterands of a countable support iteration of
length `ω₂` satisfy the isomorphism condition. Then alephs are preserved, and every subset in the
last model of a ground-model set of size at most `ℵ₁` belongs to all models from some stage below
`ω₂` on.

If `2^ℵ₁ > ℵ₂` in the ground model, then the same is true in the last model. If cofinally many
iterands add reals, then the continuum hypothesis fails in the last model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

section Restrict

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The part of a filter below the index `α`. -/
def upTo {S : CSIterSpec M (aleph2In M.carrier)} (α : ZFSet.{u}) (G : Set ZFSet.{u}) :
    Set ZFSet.{u} := {p | p ∈ csIterP M S α ∧ p ∈ G}

/-- The part of a generic filter below a stage is generic for that stage. -/
theorem generic_upTo (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) :
    IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) (upTo (S := S) α G) :=
  csIter_generic_restrict S _ (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα) hG

/-- The last model contains the models of all stages. -/
theorem upTo_subset (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) :
    (M.extend _ (generic_upTo hG hα)).carrier ⊆ (M.extend _ hG).carrier := by
  have h := (csIterInclEmbedding M S (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα)).genericExtension_subset G
  rw [csIterInclEmbedding_preimage] at h
  exact h

/-- The last model contains a generic extension of the model at stage `α` by the iterand. -/
theorem exists_step (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) :
    ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S hα).eval (generic_upTo hG hα)) H,
      ((M.extend _ (generic_upTo hG hα)).extend _ hH).carrier ⊆ (M.extend _ hG).carrier := by
  have hs : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 _ hα
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hs
  let s : CSIterSucc.Stage := ⟨M, _, S, α, hα, hi, _, generic_upTo hG hs⟩
  have hk : s.K = upTo (S := S) α G := by
    refine Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, ?_, h.2⟩⟩
    exact csIterP_mono S s.index_mem (csIter_mem_M S hi) s.lo_subset h.1
  obtain ⟨H, hH, h, -⟩ := s.split (generic_upTo hG hα) hk rfl
  exact ⟨H, hH, h ▸ upTo_subset hG hs⟩

/-- An iteration with proper iterands preserves `ω₁` at every stage. -/
theorem iter_aleph1 (hS : CSIterAllProper M S) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S hα) K) :
    aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
  proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S hα
    (csIter_shelah_extension S hS hα)) hK

end Restrict

/-- The poset adds a subset of `ω`. -/
def AddsReal (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ x ∈ (N.extend Q hH).carrier, x ⊆ ZFSet.omega ∧ x ∉ N.carrier

variable {M : CTM.{u}}

/-- The iterand at stage `β` adds a real to every model of that stage. -/
def AddsRealAt {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (β : ZFSet.{u}) : Prop :=
  ∀ (hβ : β ∈ κ) K (hK : IsGeneric (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hβ)) K),
    AddsReal (M.extend _ hK) ((csIterStageQ M spec hβ).eval hK)

variable {spec : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- With the `ℵ₂`-chain condition, a subset of a ground-model set of size at most `ℵ₁` belongs to
the models of all late enough stages. -/
theorem exists_stage_of_subset
    (hcc : HasAleph2CC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)))
    (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G) {a X : ZFSet.{u}}
    (ha : a ∈ M.carrier) (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier))
    (hX : X ∈ (M.extend _ hG).carrier) (hXa : X ⊆ a) :
    ∃ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β →
      X ∈ (M.extend _ (generic_upTo hG hβ)).carrier := by
  let P := csIterPoset M spec (ZFSet.mem_insert _ _)
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨σ, hσ, hσn, rfl⟩ := hX
  obtain ⟨F, hF, -, hv⟩ := ccc_nice_antichain_map M P ha hσ hσn
  obtain ⟨hFm, hFf⟩ := (mem_funsIn ha (antichainsIn_mem P)).mp hF
  have hA {n} (h : n ∈ a) := (mem_antichainsIn P).mp (apply_mem_codomain hFf h)
  obtain ⟨α, hα, hαs⟩ := csIter_exists_stage_containing spec (sUnion_mem (ran_mem hFm))
    (fun p hp ↦ by
      obtain ⟨A, hA', hpA⟩ := ZFSet.mem_sUnion.mp hp
      obtain ⟨n, hn⟩ := mem_ran.mp hA'
      exact ((mem_antichainsIn P).mp (ZFSet.pair_mem_prod.mp (hFf.1 hn)).2).2.1 hpA)
    (hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) ha ha1 hFm (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf)
      fun n hn ↦ hcc _ (hA hn).1 (hA hn).2)
  refine ⟨α, hα, fun β hβ hαβ ↦ ?_⟩
  have hK := generic_upTo hG hβ
  have : TransitiveModel (M.extend _ hK).carrier := (M.extend _ hK).model
  have hM : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  refine mem_of_nice_support (hM ha) (hM hFm) hFf
    (genericSet_mem_genericExtension _ hK.toIsFilter) hXa (G := G)
    (fun n hn ↦ hv n hn G hG) fun p hp ↦ ?_
  rw [mem_genericSet hK.subset]
  exact ⟨fun h ↦ ⟨csIterP_mono spec (trans h2 hα) (trans h2 hβ) hαβ (hαs hp), h⟩, And.right⟩

section CHStages

variable (hAll : CHStages spec) (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

include hAll

/-- If `2^ℵ₁ > ℵ₂` in the ground model, then this holds in the last model. -/
theorem CHStages.not_powerset_aleph1_le (h : ¬ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ¬ HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier))
      (aleph2In (M.extend _ hG).carrier) := by
  let N := (M.extend _ hG).carrier
  intro hi
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1N : aleph1In N ∈ N := aleph1In_mem
  have h2N : aleph2In N ∈ N := aleph2In_mem
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hG 1
  have e3 : alephNatIn N 3 = alephNatIn M.carrier 3 := hAll.alephNatIn_eq hG 3
  have hP : powersetIn M.carrier (aleph1In M.carrier) ∈ M.carrier := powersetIn_mem h1
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP
    (aleph2In_mem (M := M.carrier)) h
  have h3 : HasInjectionIn N (alephNatIn N 3) (powersetIn M.carrier (aleph1In M.carrier)) := by
    rw [e3]; exact ⟨f, hs hf, hfi⟩
  have hsub : powersetIn M.carrier (aleph1In M.carrier) ⊆ powersetIn N (aleph1In N) :=
    fun x hx ↦ by
      obtain ⟨hxM, hx⟩ := (mem_powersetIn h1).mp hx
      exact (mem_powersetIn h1N).mpr ⟨hs hxM, e1.symm ▸ hx⟩
  have h3N : alephNatIn N 3 ∈ N := cardSuccIn_mem h2N
  exact not_hasInjectionIn_cardSuccIn (M := N) h2N (hasInjectionIn_trans h3N (hs hP) h2N h3
    (hasInjectionIn_trans (hs hP) (powersetIn_mem h1N) h2N
      (hasInjectionIn_of_subset (hs hP) hsub) hi))

/-- If cofinally many iterands add reals, then the continuum hypothesis fails in the last
model. -/
theorem CHStages.not_chIn (hr : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
      AddsRealAt spec β) : ¬ CHIn (M.extend _ hG).carrier := by
  let N := (M.extend _ hG).carrier
  rintro ⟨e, he, hei⟩
  replace he : e ∈ N := he
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hwN : ZFSet.omega.{u} ∈ N := omega_mem
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have e1 : aleph1In N = aleph1In M.carrier := hAll.alephNatIn_eq hG 1
  have ha := prod_mem h1 hw
  have hPw : powersetIn N ZFSet.omega ∈ N := powersetIn_mem hwN
  let X := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, z = ZFSet.pair ξ n ∧
    ∃ x ∈ powersetIn N ZFSet.omega, ZFSet.pair x ξ ∈ e ∧ n ∈ x)
    (ZFSet.prod (aleph1In M.carrier) ZFSet.omega)
  have hX : X ∈ N := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ∃ n ∈ ρ 2,
        ρ 0 = ZFSet.pair ξ n ∧ ∃ x ∈ ρ 3, ZFSet.pair x ξ ∈ ρ 4 ∧ n ∈ x) :=
      .bex 1 (.bex 3 ((PureDelta0.isPair 1 0 2).and
        (.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.mem 1 0)))))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := N)
      [aleph1In M.carrier, ZFSet.omega, powersetIn N ZFSet.omega, e]
      (by simp [hs h1, hwN, hPw, he])).of_iff fun _ _ ↦ Iff.rfl) (hs ha)
  obtain ⟨α, hα, hαX⟩ := exists_stage_of_subset hAll.aleph2CC hG ha
    (hasInjectionIn_trans ha (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map h1 hw h1 h1 (hasInjectionIn_refl h1)
        (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 1)))
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
    hX ZFSet.sep_subset
  obtain ⟨β, hβ, hαβ, hadd⟩ := hr α hα
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  obtain ⟨x, hx, hxw, hxn⟩ := hadd hβ _ (generic_upTo hG hβ) H hH
  have : TransitiveModel (M.extend _ (generic_upTo hG hβ)).carrier :=
    (M.extend _ (generic_upTo hG hβ)).model
  have hXβ := hαX β hβ hαβ
  have hxP : x ∈ powersetIn N ZFSet.omega := (mem_powersetIn hwN).mpr ⟨hsub hx, hxw⟩
  obtain ⟨ξ, hξ, -⟩ := hei.1.2 x hxP
  have hξ1 : ξ ∈ aleph1In M.carrier := e1 ▸ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2
  have hMK : M.carrier ⊆ (M.extend _ (generic_upTo hG hβ)).carrier :=
    subset_genericExtension _ (generic_upTo hG hβ).one_mem
  apply hxn
  have hxe : x = ZFSet.sep (fun n ↦ ZFSet.pair ξ n ∈ X) ZFSet.omega := by
    ext n
    rw [ZFSet.mem_sep]
    constructor
    · intro hn
      exact ⟨hxw hn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hxw hn⟩, ξ, hξ1, n, hxw hn,
        rfl, x, hxP, hξ, hn⟩⟩
    · rintro ⟨-, h⟩
      obtain ⟨-, _, -, _, -, h, y, hy, hyξ, hny⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact hei.2 x hxP y hy ξ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2 hξ hyξ ▸ hny
  rw [hxe]
  exact sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 [ξ, X]
    (by simp [hMK (trans h1 hξ1), hXβ])).of_iff fun _ _ ↦ Iff.rfl) omega_mem

end CHStages

section AllPic

variable (hAll : AllPic spec) (hCH : CHIn M.carrier)

include hAll hCH

/-- The `ℵ₂`-chain condition in terms of antichains of size at most `ℵ₁`. -/
theorem AllPic.aleph2CC : HasAleph2CC M.carrier (csIterPoset M spec (ZFSet.mem_insert _ _)) :=
  (hAll.chStages hCH).aleph2CC

variable (hG : IsGeneric (csIterPoset M spec (ZFSet.mem_insert _ _)) G)

/-- The iteration preserves alephs. -/
theorem AllPic.alephNatIn_eq (n : ℕ) :
    alephNatIn (M.extend _ hG).carrier n = alephNatIn M.carrier n :=
  (hAll.chStages hCH).alephNatIn_eq hG n

/-- If `2^ℵ₁ > ℵ₂` in the ground model, then this holds in the last model. -/
theorem AllPic.not_powerset_aleph1_le (h : ¬ HasInjectionIn M.carrier
      (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier)) :
    ¬ HasInjectionIn (M.extend _ hG).carrier
      (powersetIn (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier))
      (aleph2In (M.extend _ hG).carrier) :=
  (hAll.chStages hCH).not_powerset_aleph1_le hG h

/-- If cofinally many iterands add reals, then the continuum hypothesis fails in the last
model. -/
theorem AllPic.not_chIn (hr : ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧
      AddsRealAt spec β) : ¬ CHIn (M.extend _ hG).carrier :=
  (hAll.chStages hCH).not_chIn hG hr

end AllPic

end TopologyByExample.Forcing.ProperIteration
