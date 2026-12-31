/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Prefixes
public import TopologyByExample.Forcing.DowCompacta.Continuity

/-!
# Neighbourhoods and escaping families at a successor

Local constancy on old rows and the finite covers at the new point are
exactly what is needed to extend the system. The escape property only
requires avoiding the old rows together with the chosen new points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- The extension by one row, given on the old points by `U`. -/
def Next (d H J : ZFSet.{u}) (U : ZFSet.{u} → Prop) : Prop :=
  Same d H J ∧ Lower (insert d d) J ∧ ∀ t ∈ d, ZFSet.pair d t ∈ J ↔ U t

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d H J A : ZFSet.{u}}
  {U : ZFSet.{u} → Prop}

theorem Next.rows (h : Next d H J U) (hd : d ∈ V) (o : ZFSet.IsOrdinal d)
    (hR : Rows V d H) (hr : Ready V d H U) : Rows V (insert d d) J := by
  obtain ⟨he, hl, hu⟩ := h
  have hi : d ⊆ insert d d := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hdd := ZFSet.mem_insert d d
  have hself := (hl d hdd).1
  intro x hx
  refine ⟨(hl _ hx).1, (hl _ hx).2, ?_, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · obtain ⟨K, hK, hc, hs⟩ := hr.1
      refine ⟨insert x K, insert_mem hd hK, isCountableIn_insert hd hK hc, fun t ht hxt ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp ht with rfl | ht
      · exact ZFSet.mem_insert _ _
      exact ZFSet.mem_insert_of_mem _ (hs t ht ((hu _ ht).mp hxt))
    exact he.cover o hi hl hR hx
  intro y hy
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    · exact ⟨∅, empty_mem V, isFiniteIn_empty, ZFSet.empty_subset _,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ h _ ↦ iff_of_true h hself⟩
    obtain ⟨F, hf, hs, ha⟩ := hr.2.2 _ hy
    obtain ⟨hm, hsub, hfin⟩ := (mem_finSubsetsIn hd).mp hf
    refine ⟨F, hm, hfin, hsub, fun z hz ↦ (hu z (hsub hz)).mpr (hs z hz), ?_⟩
    intro t ht hxt hn
    rcases ZFSet.mem_insert_iff.mp ht with rfl | ht
    · exact Iff.rfl
    refine iff_of_false (fun hyt ↦ hn ((he.hit hsub ht).mp
      (ha t ht ((he y hy t ht).mpr hyt) ((hu t ht).mp hxt)))) ?_
    exact fun h ↦ ZFSet.mem_irrefl _ (hl.early o hy (hi hy) hdd h)
  rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
  · obtain ⟨F, hf, ⟨hs, hm⟩, ha⟩ := hr.2.1 x hx
    obtain ⟨hf, hsub, hfin⟩ := (mem_finSubsetsIn hd).mp hf
    refine ⟨F, hf, hfin, hs, he.trim o hx hs hm, fun t ht hxt hn ↦ ?_⟩
    have ht' := hl.early o hx (hi hx) ht hxt
    rw [hu _ ht', hu _ hx]
    exact ha t ht' ((he x hx t ht').mpr hxt) fun h ↦ hn ((he.hit hsub ht').mp h)
  obtain ⟨F, hf, hfin, hs, hm, ha⟩ := hR.agree hx hy
  exact ⟨F, hf, hfin, hs, he.trim o hx hs hm, he.agreement o hi hl hx hy hs ha⟩

theorem Next.escapes (h : Next d H J U) (hd : d ∈ V) (ha : Petals d A)
    (hu : ∀ F ∈ finSubsetsIn V d, ∃ a ∈ A, ∀ t ∈ a, ¬ Hit H F t ∧ ¬ U t) :
    Escapes (insert d d) J A := by
  intro F hs hf
  obtain ⟨R, hR, he⟩ := exists_mem_finSubsetsIn (S := {x | x ∈ F ∧ x ∈ d})
    hd (hf.subset fun _ h ↦ h.1) fun _ h ↦ h.2
  obtain ⟨a, ham, hm⟩ := hu R hR
  refine ⟨a, ham, ?_⟩
  rintro t ht ⟨y, hy, hyt⟩
  have htd := (ha a ham).1 ht
  rcases ZFSet.mem_insert_iff.mp (hs hy) with rfl | hyd
  · exact (hm t ht).2 ((h.2.2 _ htd).mp hyt)
  exact (hm t ht).1 ⟨y, (he _).mpr ⟨hy, hyd⟩, (h.1 y hyd t htd).mpr hyt⟩

theorem Next.singleton_escapes (h : Next d H J (fun _ ↦ False))
    (hd : d ∈ V) (ha : Petals d A) (he : Escapes d H A) : Escapes (insert d d) J A := by
  refine h.escapes hd ha fun F hF ↦ ?_
  obtain ⟨a, ham, hm⟩ := he F (subset_of_mem_finSubsetsIn hd hF) (finite_of_mem_finSubsetsIn hd hF)
  exact ⟨a, ham, fun t ht ↦ ⟨hm _ ht, id⟩⟩

end TopologyByExample.Forcing.DowCompacta
