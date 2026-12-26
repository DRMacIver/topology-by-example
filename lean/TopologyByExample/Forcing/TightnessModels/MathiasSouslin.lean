/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Souslin
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.Examples.PFAModelCore
import TopologyByExample.Forcing.ProperIteration.Iterands
import all TopologyByExample.Forcing.PartitionForcing.Iterate

/-!
# Mathias forcing preserves Souslin trees

An extension by the first iterand of an iteration is the extension by the iteration of length one.
Since the iteration of Mathias forcing of every length preserves Souslin trees, one Mathias forcing
also preserves them.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}}

/-- **Extending an iteration by one stage.** A generic extension by the iterand at the stage `γ` is
a generic extension of the ground model by the iteration up to the next stage. -/
theorem exists_join (S : CSIterSpec M κ) {γ : ZFSet.{u}} (hγ : γ ∈ κ)
    (hs : insert γ γ ∈ insert κ κ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K) {H : Set ZFSet.{u}}
    (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H) :
    ∃ J, ∃ hJ : IsGeneric (csIterPoset M S hs) J,
      (M.extend _ hJ).carrier = ((M.extend _ hK).extend _ hH).carrier := by
  obtain ⟨hJ, hKJ, hHJ⟩ := csIter_extend_succ_generic S hγ hK hH
  let s : CSIterSucc.Stage := ⟨M, _, S, γ, hγ, hs, _, hJ⟩
  have hdom {p} (hp : p ∈ (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)).P) :
      restrict p γ = p := by
    have h := (mem_csIterP S (ZFSet.mem_insert_of_mem κ hγ)).mp hp
    ext z
    rw [mem_restrict]
    refine ⟨And.left, fun hz ↦ ?_⟩
    obtain ⟨a, y, rfl⟩ := h.2.1.1 z hz
    exact ⟨hz, a, h.2.2.1 (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩
  have hk : s.K = K := by
    refine Set.ext fun p ↦ ⟨fun h ↦ hdom h.1 ▸ h.2.2.1, fun h ↦
      ⟨hK.subset h, (hKJ p h).1, (hKJ p h).2⟩⟩
  obtain ⟨H', hH', h, h1, h2⟩ := split_full s hK hk rfl
  obtain rfl : H' = H := by
    refine Set.ext fun q ↦ ⟨fun hq ↦ ?_, fun hq ↦ ?_⟩
    · obtain ⟨p, hp, hd, rfl⟩ := h1 q hq
      exact hp.2.2 hd
    · obtain ⟨p, hp, hd, rfl⟩ := hHJ q hq
      exact h2 p hp hd
  exact ⟨_, hJ, h⟩

/-- The iteration of length zero does not change the model. -/
theorem extend_zero (S : CSIterSpec M κ) (h₀ : (∅ : ZFSet.{u}) ∈ insert κ κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M S h₀) G) : M.extend _ hG = M := by
  have eq (p : ZFSet.{u}) : p ∈ ({∅} : ZFSet.{u}) ↔ p ∈ G := by
    rw [ZFSet.mem_singleton]
    refine ⟨fun e ↦ e.symm ▸ (show (∅ : ZFSet.{u}) ∈ G from hG.one_mem), fun hp ↦ ?_⟩
    have h := (mem_csIterP S h₀).mp (hG.subset hp)
    refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
    obtain ⟨γ, v, rfl⟩ := h.2.1.1 z hz
    exact ZFSet.notMem_empty γ (h.2.2.1 (mem_dom.mpr ⟨v, hz⟩))
  have hc : (M.extend _ hG).carrier = M.carrier := by
    refine Set.Subset.antisymm ?_ (subset_genericExtension _ hG.one_mem)
    rintro x ⟨τ, hτ, _, rfl⟩
    exact val_mem_of_transitiveModel (singleton_mem (empty_mem M.carrier)) eq hτ
  generalize M.extend _ hG = N at hc
  cases N
  cases M
  cases hc
  rfl

/-- If the iteration of length one preserves Souslin trees, then so does its first iterand. -/
theorem preservesSouslin_of_iterate (S : CSIterSpec M κ) (h₀ : (∅ : ZFSet.{u}) ∈ κ)
    (hs : (insert ∅ ∅ : ZFSet.{u}) ∈ insert κ κ)
    {Q : ∀ N : CTM.{u}, ForcingPoset N.carrier}
    (hQ : ∀ K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ h₀)) K),
      (csIterStageQ M S h₀).eval hK = Q (M.extend _ hK))
    (h : ∀ J (hJ : IsGeneric (csIterPoset M S hs) J),
      ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hJ).carrier T) :
    Different.PreservesSouslin M (Q M) := by
  obtain ⟨K, hK, -⟩ := exists_generic M (csIterPoset M S (ZFSet.mem_insert_of_mem κ h₀))
    (ForcingPoset.one_mem_P _)
  have hN := extend_zero S (ZFSet.mem_insert_of_mem κ h₀) hK
  suffices h' : Different.PreservesSouslin (M.extend _ hK) (Q (M.extend _ hK)) from hN ▸ h'
  rw [← hQ K hK]
  intro H hH T hT hTS
  rw [hN] at hT hTS
  obtain ⟨J, hJ, he⟩ := exists_join S h₀ hs hK hH
  simpa only [he] using h J hJ T hT hTS

/-- **Mathias forcing preserves Souslin trees.** -/
theorem preservesSouslin_mathias (N : CTM.{u}) :
    Different.PreservesSouslin N (mathiasPoset N.carrier) := by
  have h₀ : (∅ : ZFSet.{u}) ∈ aleph2In N.carrier := omega_subset_alephNatIn 2 ZFSet.omega_zero
  refine preservesSouslin_of_iterate (mathiasIterSpec N) h₀
    (csIter_succ_mem_insert (mathiasIterSpec N) h₀) (Q := fun N ↦ mathiasPoset N.carrier)
    (fun K hK ↦ ProperIteration.supplies_mathias ∅ h₀ _ rfl _ (csIterStageQ_QP _ h₀)
      (csIterStageQ_Qle _ h₀) (csIterStageQ_Qone _ h₀) K hK) fun J hJ T hT hTS ↦ ?_
  exact letI := mathiasTreeIteration.{u}
    letI := mathias_souslinDecides.{u}
    treeIter_preserves_binarySouslinTree N _ hT hTS hJ

end TopologyByExample.Forcing.PartitionForcing
