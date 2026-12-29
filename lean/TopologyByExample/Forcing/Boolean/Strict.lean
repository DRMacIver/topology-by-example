/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Souslin.Poset

/-!
# Strictness from incompatible refinements

If every condition splits, the complement of a filter is dense. Applying
this to a generic filter shows that the generic cannot belong to the
ground. This tests strictness when all tracked properties might be preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}

/-- Every condition has two incompatible refinements. -/
def Splits (P : ForcingPoset M) : Prop :=
  ∀ p ∈ P.P, ∃ q ∈ P.P, ∃ r ∈ P.P, P.Le q p ∧ P.Le r p ∧ ¬ P.Compat q r

theorem Splits.not_mem (h : P.Splits) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    genericSet P G ∉ M := by
  intro hg
  have hd : P.IsDense (P.P \ genericSet P G) := by
    intro p hp
    obtain ⟨q, hq, r, hr, hqp, hrp, hn⟩ := h p hp
    by_cases hqG : q ∈ genericSet P G
    · exact ⟨r, ZFSet.mem_sdiff.mpr ⟨hr, fun hrG => hn (hG.toIsFilter.compat
        ((mem_genericSet hG.subset).mp hqG) ((mem_genericSet hG.subset).mp hrG))⟩, hrp⟩
    · exact ⟨q, ZFSet.mem_sdiff.mpr ⟨hq, hqG⟩, hqp⟩
  obtain ⟨p, hp, hn⟩ := hG.meets_dense _ (sdiff_mem P.P_mem hg) hd
  exact (ZFSet.mem_sdiff.mp hn).2 ((mem_genericSet hG.subset).mpr hp)

/-- The extension is proper, independently of any formula distinguishing the models. -/
theorem Splits.strict {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    (h : Q.Splits) {G : Set ZFSet.{u}} (hG : IsGeneric Q G) :
    N.carrier ⊂ (N.extend Q hG).carrier :=
  ⟨subset_genericExtension _ hG.one_mem, fun hs =>
    h.not_mem hG (hs (genericSet_mem_genericExtension Q hG.toIsFilter))⟩

end ForcingPoset

/-- Adding a nonempty family of Cohen reals splits every condition. -/
theorem cohenPoset_splits {M : Set ZFSet.{u}} [TransitiveModel M] {κ α : ZFSet.{u}}
    (hκ : κ ∈ M) (hα : α ∈ κ) : (cohenPoset M κ hκ).Splits := by
  intro p hp
  obtain ⟨hpM, hsub, hfn, hfin⟩ := (mem_cohenPoset_P hκ).mp hp
  obtain ⟨n, hn, _⟩ := exists_nat_notMem_pair_dom hfin α α
  let a := ZFSet.pair α (zfNat.{u} n)
  have ha : a ∈ M := pair_mem (trans hκ hα) (trans omega_mem (zfNat_mem_omega n))
  let q (i : ℕ) := insert (ZFSet.pair a (zfNat.{u} i)) p
  have hq (i : ℕ) (hi : i < 2) : (cohenPoset M κ hκ).Le (q i) p := by
    rw [cohenPoset_le_iff, mem_cohenPoset_P]
    refine ⟨⟨insert_mem (pair_mem ha (trans omega_mem (zfNat_mem_omega i))) hpM,
      ?_, isFunction_insert_pair hfn hn, ?_⟩, hp, fun _ h => ZFSet.mem_insert_of_mem _ h⟩
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, zfNat_mem_omega n⟩,
          zfNat_mem_iff.mpr hi⟩
      · exact hsub hz
    · rw [show q i = insert (ZFSet.pair a (zfNat i)) p from rfl, dom_insert_pair]
      exact isFiniteIn_insert ha (dom_mem hpM) hfin
  have h0 := hq 0 (by decide)
  have h1 := hq 1 (by decide)
  refine ⟨q 0, h0.mem_left, q 1, h1.mem_left, h0, h1, ?_⟩
  rintro ⟨r, hr, hr0, hr1⟩
  have hrf := ((mem_cohenPoset_P hκ).mp hr).2.2.1
  exact Nat.zero_ne_one (zfNat_injective (hrf.2 a _ _
    (((cohenPoset_le_iff hκ).mp hr0).2.2 (ZFSet.mem_insert _ _))
    (((cohenPoset_le_iff hκ).mp hr1).2.2 (ZFSet.mem_insert _ _))))

/-- The two one-step extensions of a node of a binary Souslin tree are incompatible. -/
theorem souslinTreePoset_splits {M : Set ZFSet.{u}} [TransitiveModel M] {S : ZFSet.{u}}
    (hS : S ∈ M) (ht : IsBinarySouslinTreeIn M S) : (souslinTreePoset S hS ht).Splits := by
  intro p hp
  let q (i : ℕ) := insert (ZFSet.pair (dom p) (zfNat.{u} i)) p
  have hq (i : ℕ) (hi : i < 2) : (souslinTreePoset S hS ht).Le (q i) p :=
    (souslinTreePoset_le_iff hS ht).mpr
      ⟨ht.2.2.2.1 p hp _ (zfNat_mem_iff.mpr hi), hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩
  have h0 := hq 0 (by decide)
  have h1 := hq 1 (by decide)
  refine ⟨q 0, h0.mem_left, q 1, h1.mem_left, h0, h1, ?_⟩
  rintro ⟨r, hr, hr0, hr1⟩
  obtain ⟨_, _, hf⟩ := ht.1 r hr
  exact Nat.zero_ne_one (zfNat_injective ((isFunction_of_isFunc hf).2 (dom p) _ _
    (((souslinTreePoset_le_iff hS ht).mp hr0).2.2 (ZFSet.mem_insert _ _))
    (((souslinTreePoset_le_iff hS ht).mp hr1).2.2 (ZFSet.mem_insert _ _))))

end TopologyByExample.Forcing
