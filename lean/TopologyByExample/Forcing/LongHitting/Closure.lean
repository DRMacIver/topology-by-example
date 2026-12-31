/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongHitting.Family
import TopologyByExample.Forcing.Cardinals.Dominating

/-!
# A closed stage for the choices of hits

For each stage `x`, the sequences available at that stage are coded by at most `ℵ₂` reals.
Choose hits for those sequences and bound the stages where the hits appear. The set of stages
closed under these bounds contains an ordinal of uncountable cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open Forcing.RowHitting Forcing.ProperPreservation Forcing.MillerReflect

namespace Schedule

variable {M : CTM.{u}} {B H : ZFSet.{u}} (s : Schedule M B)
  {G : Set ZFSet.{u}} (hG : IsGeneric s.poset G)

/-- A sequence of subsets of the naturals is coded on this countable set. -/
abbrev pairs : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega

/-- Every sequence available at `x` has a hit from the family available before `y`. -/
def Answered (W S H T x y : ZFSet.{u}) : Prop :=
  ∀ D ∈ W, ZFSet.pair x D ∈ S → Sequence ZFSet.omega tailRows D →
    ∃ j ∈ y, ∃ X ∈ H, ZFSet.pair j X ∈ T ∧ MeetsAll ZFSet.omega D X

/-- The ground length is still regular in the extension. -/
theorem regular : IsRegularCardinalIn (M.extend _ hG).carrier (frame M).L := by
  have he : aleph3In (M.extend _ hG).carrier = (frame M).L := by
    change cardSuccIn _ (aleph2In _) = _
    rw [ccc_aleph2In_eq M _ s.ccc hG, ccc_cardSuccIn_eq M _ s.ccc hG
      aleph2In_mem isCardinalIn_aleph2In]
    rfl
  rw [← he]
  exact (isRegularCardinalIn_cardSuccIn aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2)).1

/-- Some stage of uncountable cofinality contains hits for every earlier sequence. -/
theorem closure (hp : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    (hH : H ∈ (M.extend _ hG).carrier) (hi : ∀ X ∈ H, IsInfiniteSubOmega X)
    (hh : CatchesRows (M.extend _ hG).carrier ZFSet.omega tailRows H) :
    ∃ α, ∃ hα : α ∈ (frame M).L, CountablyBounded (M.extend _ hG).carrier α ∧
      ∀ β ∈ α, ∀ D ∈ (frame M).level G β, D ⊆ pairs → Sequence ZFSet.omega tailRows D →
        ∃ X ∈ H, X ∈ (s.model hG hα).carrier ∧ MeetsAll ZFSet.omega D X := by
  let I := frame M
  let V := (M.extend _ hG).carrier
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  have hk : I.L ∈ V := hsub I.L_mem
  have h1 : aleph1In V ∈ I.L := by
    rw [ccc_aleph1In_eq M _ s.ccc hG]
    exact alephNatIn_mem_of_lt (m := 1) (n := 3) (by decide)
  have h2 : aleph2In M.carrier ∈ I.L := alephNatIn_mem_of_lt (m := 2) (n := 3) (by decide)
  have hw := omega_mem (M := M.carrier)
  have hA := prod_mem hw hw
  obtain ⟨S, hS, hs⟩ := I.exists_level s.mem s.func hG hA
  obtain ⟨T, hT, ht⟩ := I.exists_level s.mem s.func hG hw
  let W := powersetIn V pairs
  let P := Answered W S H T
  have hW : W ∈ V := powersetIn_mem (hsub hA)
  have he := tailRows_mem (V := V)
  have hd : Definable2 V P := by
    unfold P Answered Sequence MeetsAll
    zfdef
  have hm (x y z) (hz : z ∈ I.L) (hyz : y ∈ z) (hp : P x y) : P x z := by
    intro D hD hs hd
    obtain ⟨j, hj, h⟩ := hp D hD hs hd
    exact ⟨j, (I.L_ord.mem hz).isTransitive _ hyz hj, h⟩
  have hb : ∀ x ∈ I.L, ∃ y ∈ I.L, x ∈ y ∧ P x y := by
    intro x hx
    let U := (s.model hG hx).carrier
    have hUV := s.subset hG hx
    have hU := (s.extension hG hx).subset_model
    have hW' := powersetIn_mem (hU hA)
    have hi' := hasInjectionIn_trans hW' (powersetIn_mem (hU hw)) (hU aleph2In_mem)
      (hasInjectionIn_powersetIn_of_hasInjectionIn (hU hA) (hU hw)
        (hasInjectionIn_omega_prod_omega (M := U))) (s.early_bound hG hp hx)
    let Q (D j) := Sequence ZFSet.omega tailRows D →
      ∃ X ∈ H, ZFSet.pair j X ∈ T ∧ MeetsAll ZFSet.omega D X
    have hq : Definable2 V Q := by
      unfold Q Sequence MeetsAll
      zfdef
    obtain ⟨y, hy, h⟩ := regular_bound hk (s.regular hG) h2 (hUV hW')
      (hi'.in_larger_model hUV) hq fun D hD ↦ by
        by_cases hd : Sequence ZFSet.omega tailRows D
        · obtain ⟨X, hX, hm⟩ := hh D (hUV (trans hW' hD)) hd
          obtain ⟨j, hj, hxj⟩ := s.early_real hG (trans hH hX) (hi X hX).1
          exact ⟨j, hj, fun _ ↦ ⟨X, hX, (ht j hj X (hi X hX).1).mpr hxj, hm⟩⟩
        · exact ⟨_, h2, fun h ↦ (hd h).elim⟩
    have hxy : P x y := by
      intro D hD hDx hseq
      have hsD := ((mem_powersetIn (hsub hA)).mp hD).2
      obtain ⟨j, hj, hq⟩ := h D ((mem_powersetIn (hU hA)).mpr
        ⟨(hs x hx D hsD).mp hDx, hsD⟩)
      exact ⟨j, hj, hq hseq⟩
    rcases (I.L_ord.mem hx).mem_trichotomous (I.L_ord.mem hy) with h | rfl | h
    · exact ⟨y, hy, h, hxy⟩
    · exact ⟨_, Tall.limit.2.2 _ hx, ZFSet.mem_insert _ _,
        hm _ _ _ (Tall.limit.2.2 _ hx) (ZFSet.mem_insert _ _) hxy⟩
    · exact ⟨_, Tall.limit.2.2 _ hx, ZFSet.mem_insert _ _,
        hm _ _ _ (Tall.limit.2.2 _ hx) (ZFSet.mem_insert_of_mem _ h) hxy⟩
  obtain ⟨α, hα, hc, hcl⟩ := exists_closure hk (s.regular hG) h1 hd hb
    fun x _ y _ z hz ↦ hm x y z hz
  refine ⟨α, hα, hc, fun β hβ D hD hsD hseq ↦ ?_⟩
  obtain ⟨γ, hγ, hβγ, hg⟩ := hcl β hβ
  have hb := I.L_ord.isTransitive.mem_trans hβ hα
  have hγ' := I.L_ord.isTransitive.mem_trans hγ hα
  have hDV := s.subset hG hb hD
  obtain ⟨j, hj, X, hX, hjX, hh⟩ := hg D ((mem_powersetIn (hsub hA)).mpr ⟨hDV, hsD⟩)
    ((hs γ hγ' D hsD).mpr (s.mono hG hb hγ' hβγ hD)) hseq
  have hj' := I.L_ord.isTransitive.mem_trans hj hα
  exact ⟨X, hX, s.mono hG hj' hα hj ((ht j hj' X (hi X hX).1).mp hjX), hh⟩

end Schedule

end TopologyByExample.LongHitting
