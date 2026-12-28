/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Constructible.DiamondStat.Model
public import TopologyByExample.OpenProblems.Resolved.TightModel.TransferAt

/-!
# Higher diamond after an arbitrary small forcing

Cardinals and regularity descend to the ground model. The ordinal of
the second uncountable cardinal can only increase. Thus the local theorem
applies at every required regular cardinal in the extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.HighDiamond

open TransitiveModel MillerReflect

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ μ P : ZFSet.{u}}

/-- Diamond on all stationary subsets of regular cardinals above the second
uncountable cardinal, with no cofinality restriction on the subsets. -/
def AboveTwo (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ κ ∈ V, IsRegularUncountableIn V κ → aleph2In V ∈ κ → AllSets V κ

variable {W : Set ZFSet.{u}} [TransitiveModel W]

private theorem successor_mono (h : V ⊆ W) {a b : ZFSet.{u}}
    (ha : a ∈ V) (hb : b ∈ W) (hab : a ⊆ b) : cardSuccIn V a ⊆ cardSuccIn W b := by
  have ho := isOrdinal_cardSuccIn ha
  have ho' := isOrdinal_cardSuccIn hb
  rcases ho.mem_trichotomous ho' with hl | he | hg
  · exact ho'.isTransitive _ hl
  · exact he ▸ fun _ hx ↦ hx
  obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_mem_cardSuccIn ha hg
  exact (not_hasInjectionIn_cardSuccIn hb (hasInjectionIn_trans (cardSuccIn_mem hb)
    (h ha) hb ⟨f, h hf, hi⟩ (hasInjectionIn_of_subset (h ha) hab))).elim

/-- The old second uncountable cardinal is at most the new one. -/
theorem two_mono (h : V ⊆ W) : aleph2In V ⊆ aleph2In W :=
  successor_mono h aleph1In_mem aleph1In_mem
    (successor_mono h omega_mem omega_mem fun _ hx ↦ hx)

omit [TransitiveModel V] [TransitiveModel W] in
/-- Regularity in a larger model implies regularity in the smaller one. -/
theorem regular_down (h : V ⊆ W) (hr : IsRegularUncountableIn W κ) :
    IsRegularUncountableIn V κ := by
  refine ⟨⟨⟨hr.1.1.1, fun a ha hi ↦ ?_⟩, hr.1.2.1, fun a ha f hf ↦ hr.1.2.2 a ha f (h hf)⟩, hr.2⟩
  obtain ⟨f, hf, hfi⟩ := hi
  exact hr.1.1.2 a ha ⟨f, h hf, hfi⟩

/-- Transfer through any poset of size at most ℵ₂. This also applies when the
poset has the ℵ₂-chain condition and when the transfer is iterated. -/
theorem transfer (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    (hs : HasInjectionIn M.carrier Q.P (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) (hd : AboveTwo M.carrier) :
    AboveTwo (M.extend Q hG).carrier := by
  have sub : M.carrier ⊆ (M.extend Q hG).carrier := subset_genericExtension Q hG.one_mem
  intro κ hk hr h2
  have hk' := (isOrdinal_mem_genericExtension_iff hG hr.1.1.1).mp hk
  have hr' := regular_down sub hr
  have h2' := isOrdinal_aleph2In.mem_of_subset_of_mem hr.1.1.1 (two_mono sub) h2
  have h1 := hr.1.1.1.isTransitive _ h2' aleph1In_mem_aleph2In
  exact transfer_at hk' hr' h1 h2' hs hG (hd κ hk' hr' h2')

/-- Constructibility supplies the initial diamond instances. -/
theorem of_constructible (hl : Satisfies V axL.{u}) : AboveTwo V :=
  fun κ hk hr _ ↦ of_systems hk hr (diamondStatIn_of_satisfies_axL hl κ hk hr)

/-- In any extension of a constructible ground by a forcing of size at most
ℵ₂, diamond holds on every stationary set at every regular cardinal above ℵ₂. -/
theorem from_constructible (M : CTM.{u}) (hl : Satisfies M.carrier axL.{u})
    (Q : ForcingPoset M.carrier) (hs : HasInjectionIn M.carrier Q.P (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) : AboveTwo (M.extend Q hG).carrier :=
  transfer M Q hs hG (of_constructible hl)

end TopologyByExample.Forcing.HighDiamond
