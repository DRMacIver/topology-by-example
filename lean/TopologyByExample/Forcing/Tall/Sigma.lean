/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Model
public import TopologyByExample.Forcing.Tall.Narrow
public import TopologyByExample.Forcing.Tall.SigmaBook

/-!
# The narrow σ-centred iteration

The same bookkeeping as for the full Martin iteration now gives a filter for every
σ-centred order of size at most ℵ₁ and at most ℵ₁ dense requirements. The tower number
is large and any family of at most ℵ₂ infinite sets of integers admits a common splitter.
Normal binary Souslin trees are preserved.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel

/-- Bookkeeping with the test for a countable colouring. -/
theorem exists_sigma (M : CTM.{u})
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
      (aleph3In M.carrier)) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (narrow M.carrier).L (narrow M.carrier).names book),
      ∃ raw, SigmaBook (narrow M.carrier) hb hbf raw ∧
        ∀ F ∈ (narrow M.carrier).names, ∀ β ∈ (narrow M.carrier).L,
          ∃ α ∈ (narrow M.carrier).L, β ∈ α ∧ apply raw α = F := by
  let I := narrow M.carrier
  obtain ⟨raw, hr, hrf, hhit⟩ := listing_of_card I isCardinalIn_aleph3In
    (omega_subset_alephNatIn 3) (narrow_names hp)
  obtain ⟨book, hb, hbf, h⟩ := exists_sigmaBook I hr hrf
  exact ⟨book, hb, hbf, raw, h, hhit⟩

variable {M : CTM.{u}} {I : FSFrame M.carrier} {book raw : ZFSet.{u}} {hb : book ∈ M.carrier}
  {G : Set ZFSet.{u}}

/-- A product with the ground tree remains ccc. -/
theorem SigmaBook.preserves {hbf : ZFSet.IsFunc I.L I.names book} (h : SigmaBook I hb hbf raw)
    (hG : IsGeneric (I.poset book hb hbf I.L (ZFSet.mem_insert _ _)) G)
    {S : ZFSet.{u}} (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier S :=
  prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hS hT
    (I.prod_ccc hb hbf _ (souslinTreePoset_hasCCC S hS hT) _ _
      (fun α hα _ ↦ h.stages _ α hα)) hG

/-- Any narrow iteration that handles every σ-centred order gives the same
bounds, even if the iteration itself also uses other ccc orders. -/
theorem Policy.sigma_values {A : Set ZFSet.{u} → ZFSet.{u} → Prop}
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph2In M.carrier))
      (aleph3In M.carrier))
    {hbf : ZFSet.IsFunc (narrow M.carrier).L (narrow M.carrier).names book}
    (h : Policy (narrow M.carrier) hb hbf raw A)
    (hhit : ∀ F ∈ (narrow M.carrier).names, ∀ β ∈ (narrow M.carrier).L,
      ∃ α ∈ (narrow M.carrier).L, β ∈ α ∧ apply raw α = F)
    (hG : IsGeneric ((narrow M.carrier).poset book hb hbf
      (narrow M.carrier).L (ZFSet.mem_insert _ _)) G)
    (hr : Reflects (narrow M.carrier) hb hbf hG A)
    (ht : Pulls (M.extend _ hG).carrier (aleph1In M.carrier) (A (M.extend _ hG).carrier)
      (IsSigmaCentredIn (M.extend _ hG).carrier)) :
    MeetFor (M.extend _ hG).carrier (aleph1In (M.extend _ hG).carrier)
        (IsSigmaCentredIn (M.extend _ hG).carrier) ∧
      ¬ TowerNumberEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph3In (M.extend _ hG).carrier ∧
      PowerAleph2LeContinuumIn (M.extend _ hG).carrier ∧
      SplitsSmall (M.extend _ hG).carrier := by
  let I := narrow M.carrier
  have hW : I.W ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem I.W_mem
  have hm := (h.rowsAt narrow_long hhit hG hr).meetAt hW I.zero ht
  have hs := splitsSmall_of_stages rfl h.ccc hG
    fun _ hβ ↦ h.splits_stage narrow_long hhit hG hr ht hβ
  change MeetFor _ (aleph1In M.carrier) _ at hm
  rw [← ccc_aleph1In_eq M _ h.ccc hG] at hm
  exact ⟨hm, hm.not_tower, hs.values (preserve_power hp h.ccc narrow_conds hG)⟩

assert_standard_axioms exists_sigma
assert_standard_axioms Policy.sigma_values
assert_standard_axioms SigmaBook.preserves

end TopologyByExample.Forcing.Tall
