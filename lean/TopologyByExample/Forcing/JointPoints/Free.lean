/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Cuts
public import TopologyByExample.Forcing.SequentialModels.FreeTransfer
import TopologyByExample.Forcing.SequentialModels.FreeCriterion
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Free sequences in the joint extension

Choose a strictly increasing sequence of cuts. For each cut the tuple entered
at its length witnesses the finite intersection property for all the pairs in
the sequence. This applies separately to every coordinate of one filter.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V L : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel L]
  {I J i p t α β : ZFSet.{u}} {G : Set ZFSet.{u}} {N : CTM.{u}}

namespace Ideal

variable (H : Ideal V I J)
include H

private theorem sequence_of_cuts (hG : IsGeneric H.poset G) (hi : i ∈ I) (hVL : V ⊆ L)
    (hω : aleph1In L = aleph1In V) (hg : genericSet H.poset G ∈ L) :
    ∃ f ∈ L, (∀ α ∈ aleph1In V, fst (apply f α) ∈ G ∧ snd (apply f α) ∈ rel i ∧
      Cut i H.poset.P H.poset.le (fst (apply f α)) (snd (apply f α))) ∧
      ∀ α ∈ aleph1In V, ∀ β ∈ α, len (fst (apply f β)) ∈ len (fst (apply f α)) := by
  have h1 := hVL (aleph1In_mem (M := V))
  have hr := hVL (H.far hi).rel_mem
  have hP := hVL H.poset.P_mem
  have hgm {p} := mem_genericSet hG.subset (p := p)
  let E := ZFSet.prod H.poset.P (rel i)
  have he : E ∈ L := prod_mem hP hr
  let Good (z : ZFSet.{u}) := fst z ∈ genericSet H.poset G ∧ snd z ∈ rel i ∧
    Cut i H.poset.P H.poset.le (fst z) (snd z)
  have hd : Definable1 L Good :=
    .and (.mem' (defTerm_fst (.var 0)) (.const hg)) (.and
      (.mem' (defTerm_snd (.var 0)) (.const hr))
      ((def_cut (hVL (trans H.mem hi)) hP (hVL H.poset.le_mem)).app
        (defTerm_fst (.var 0)) (defTerm_snd (.var 0))))
  have hl (n : ℕ) : DefTerm L fun ρ ↦ len (fst (ρ n)) :=
    .app1 def_len (fun _ ↦ len_mem) (defTerm_fst (.var n))
  let Step (α r z : ZFSet.{u}) := Good z ∧ ∀ β ∈ α, len (fst (apply r β)) ∈ len (fst z)
  have hs : Definable3 L Step :=
    .and (hd.app (.var 2)) (.ball' (.var 0) (.mem'
      (.app1 def_len (fun _ ↦ len_mem) (defTerm_fst (.apply (.var 2) (.var 0)))) (hl 3)))
  obtain ⟨p, hp, -, t, ht, -⟩ := H.generic_cut hG hi zero_mem_aleph1
  have h0 : ZFSet.pair p t ∈ E := ZFSet.pair_mem_prod.mpr ⟨hG.subset hp, ht⟩
  obtain ⟨f, hf, h⟩ := exists_ord_seq_of_step h1 isOrdinal_aleph1In he h0 hs
    fun α hα r hr _ hp ↦ by
      have hc : IsCountableIn L α := isCountableIn_of_mem_aleph1In (hω ▸ hα)
      obtain ⟨δ, hδ, hb⟩ := exists_countable_bound (trans h1 hα) hc
        (R := fun β γ ↦ γ = len (fst (apply r β)))
        (.eq' (.var 1) (.app1 def_len (fun _ ↦ len_mem)
          (defTerm_fst (.apply (.const hr) (.var 0)))))
        fun β hβ ↦ ⟨_, hω.symm ▸ (H.cond_iff.mp (hG.subset (hgm.mp (hp β hβ).1.1))).ord, rfl⟩
      obtain ⟨q, hq, hδq, u, hu, h⟩ := H.generic_cut hG hi (hω ▸ hδ)
      refine ⟨ZFSet.pair q u, ZFSet.pair_mem_prod.mpr ⟨hG.subset hq, hu⟩,
        by simpa [Good] using And.intro (hgm.mpr hq) (And.intro hu h), fun β hβ ↦ ?_⟩
      obtain ⟨γ, hγ, rfl⟩ := hb β hβ
      rw [fst_pair]
      exact (isOrdinal_aleph1In.mem (H.cond_iff.mp (hG.subset hq)).ord).isTransitive _ hδq hγ
  obtain ⟨hf, hff⟩ := (mem_funsIn h1 he).mp hf
  refine ⟨f, hf, fun α hα ↦ ⟨hgm.mp (h α hα).1.1, (h α hα).1.2⟩, fun α hα β hβ ↦ ?_⟩
  have h' := (h α hα).2 β hβ
  rwa [apply_restrict (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ isOrdinal_aleph1In.isTransitive _ hα hβ) hβ] at h'

omit H in
/-- Each coordinate has a free sequence in the extension if the first
uncountable ordinal is preserved. -/
theorem free (H : Ideal N.carrier I J) (hi : i ∈ I) (hG : IsGeneric H.poset G)
    (hω : aleph1In (N.extend H.poset hG).carrier = aleph1In N.carrier) :
    HasFreeSequenceOver N.carrier (N.extend H.poset hG).carrier (rel i) := by
  have hsub : N.carrier ⊆ (N.extend H.poset hG).carrier := subset_genericExtension _ hG.one_mem
  have ho := isOrdinal_aleph1In (M := N.carrier)
  have h1 := hsub (aleph1In_mem (M := N.carrier))
  have hR := hsub (realsIn_mem (V := N.carrier))
  obtain ⟨f, hf, hc, he⟩ := H.sequence_of_cuts hG hi hsub hω
    (genericSet_mem_genericExtension _ hG.toIsFilter)
  have hp {α} (hα : α ∈ aleph1In N.carrier) := H.cond_iff.mp (hG.subset (hc _ hα).1)
  have hp' {α} (hα : α ∈ aleph1In N.carrier) :
      fst (snd (apply f α)) ∈ realsIn N.carrier ∧ snd (snd (apply f α)) ∈ realsIn N.carrier ∧
      ZFSet.pair (fst (snd (apply f α))) (snd (snd (apply f α))) ∈ rel i := by
    obtain ⟨a, ha, b, hb, h⟩ := ZFSet.mem_prod.mp (H.sub_rel i hi (hc _ hα).2.1)
    have h' := (hc _ hα).2.1
    rw [h] at h'
    simpa [h] using And.intro ha (And.intro hb h')
  obtain ⟨A, hA, hAf, hAe⟩ := exists_selector_of_definable h1 hR
    (P := fun α a ↦ a = fst (snd (apply f α)))
    (.eq' (.var 1) (defTerm_fst (defTerm_snd (.apply (.const hf) (.var 0)))))
    fun _ h ↦ ⟨_, (hp' h).1, rfl⟩
  obtain ⟨B, hB, hBf, hBe⟩ := exists_selector_of_definable h1 hR
    (P := fun α b ↦ b = snd (snd (apply f α)))
    (.eq' (.var 1) (defTerm_snd (defTerm_snd (.apply (.const hf) (.var 0)))))
    fun _ h ↦ ⟨_, (hp' h).2.1, rfl⟩
  refine ⟨A, hA, B, hB, isFreeSequenceOn_of_filters hAf hBf (fun α hα ↦ ?_) fun β hβ ↦ ?_⟩
  · rw [hAe α hα, hBe α hα]
    exact (hp' hα).2.2
  · obtain ⟨q, hq, hlen, t, -, h⟩ := H.generic_cut hG hi (hp hβ).ord
    have hx := (H.cond_iff.mp (hG.subset hq)).point hlen
    have hu := H.ultra hi hx
    refine ⟨Has i _, H.has_omega hi hx, hu.inter, fun hw ↦ ?_, fun α hα ↦ ?_⟩
    · obtain ⟨n, hn⟩ := hu.nonempty hw
      exact ⟨n, sub_omega (H.has_mem hi hw) hn, hn⟩
    · rw [hAe α hα, hBe α hα]
      have h' := H.cut_entry hG (hc _ hα).1 hq (hc _ hα).2.2 h.1 hlen
      refine ⟨fun hs ↦ h'.2 fun ha ↦ ?_, fun h ↦ h'.1 (he α hα β h)⟩
      rcases (ho.mem hα).mem_trichotomous (ho.mem hβ) with h | rfl | h
      · exact ZFSet.mem_asymm ha (he β hβ α h)
      · exact ZFSet.mem_irrefl _ ha
      · exact ZFSet.mem_irrefl _ (hs h)

end Ideal

end TopologyByExample.Forcing.CompactPoints.Joint
