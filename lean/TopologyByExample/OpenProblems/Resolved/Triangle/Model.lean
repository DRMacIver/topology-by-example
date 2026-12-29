/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Triangle.Avoid
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The generic space of rows

The model assertions use finite neighborhoods only. The second states that every
such assignment can be captured on a countable square. The third precludes
Lindelöf subspaces corresponding to bounded uncountable families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Triangle

open ZFSet TransitiveModel

open CoverRows (left right left_pair right_pair left_mem right_mem EqOn line line_mem mem_line
  prm K km pieces pieces_mem pieces_bound mem_pieces)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {τ p : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem reaches (hg : IsGeneric (poset M) G) (ht : τ ∈ M) (hname : IsName (pool M) τ)
    (hc : ∀ s ∈ finSubsetsIn M (K M), ∃ u ∈ finSubsetsIn M (bits (K M)),
      pair s u ∈ val G τ) (hp : p ∈ G) : Reaches M τ p := by
  intro s hs
  have hm := lm (hg.subset hp)
  obtain ⟨u, hu, he⟩ := hc _ (fin_mono hm (km M) (sub (hg.subset hp)) hs)
  obtain ⟨q, hq, hv⟩ := (chosen_iff hg ht hname (pair_mem
    (mem_of_mem_finSubsetsIn hm hs) (mem_of_mem_finSubsetsIn (bits_mem (km M)) hu))).mp he
  obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
  obtain ⟨t, ht', htr, hu'⟩ := all_bits hg hr hu
  exact ⟨t, hg.subset ht', (le_iff.mp (htr.trans hrp)).2.2, u, hu',
    ForcesMem.mono hv (htr.trans hrq)⟩

/-- The matrix properties, interpreted in the given universe. -/
def InModel (V : Set ZFSet.{u}) [TransitiveModel V] (L W : ZFSet.{u}) : Prop :=
  ∃ m ∈ V,
    (∀ s ∈ finSubsetsIn V L, ∀ j ∈ L, ((∃ i ∈ W, pair j i ∈ line m s) ↔ j ∉ s)) ∧
    (∀ U ∈ V, (∀ s ∈ finSubsetsIn V L, ∃ u ∈ finSubsetsIn V (bits L), pair s u ∈ U) →
      ∃ A ∈ V, A ⊆ L ∧ IsCountableIn V A ∧
        (∀ t ∈ finSubsetsIn V A, ∃ u ∈ finSubsetsIn V (bits A), pair t u ∈ U) ∧
        ∀ s ∈ finSubsetsIn V L, ∃ t ∈ finSubsetsIn V A,
          EqOn (bits A) (line m s) (line m t)) ∧
    ∀ Y ∈ V, Y ⊆ finSubsetsIn V L → ¬ IsCountableIn V Y → ∀ a ∈ L,
      ∃ d ∈ L, a ∈ d ∧ ∀ i ∈ W, ∃ s ∈ Y, ∀ j ∈ i, pair d j ∉ line m s

omit [TransitiveModel M] in
theorem count_up {V : Set ZFSet.{u}} {A : ZFSet.{u}} (hs : M ⊆ V)
    (hc : IsCountableIn M A) : IsCountableIn V A := by
  obtain ⟨f, hf, he⟩ := hc
  exact ⟨f, hs hf, he⟩

theorem generic (X : CTM.{u}) (hgch : GCHIn X.carrier) (hg : IsGeneric (poset X.carrier) G) :
    InModel (X.extend _ hg).carrier (K X.carrier) (aleph1In X.carrier) := by
  let V := (X.extend _ hg).carrier
  have : TransitiveModel V := (X.extend _ hg).model
  have hs : X.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have hm : genericSet (poset X.carrier) G ∈ V := genericSet_mem_genericExtension _ hg.toIsFilter
  have hk := km X.carrier
  have hf := finSubsetsIn_eq_of_subset hs hk
  unfold InModel
  rw [hf, finSubsetsIn_eq_of_subset hs (bits_mem hk)]
  refine ⟨_, matrix_mem hs hm, fun _ h _ hj ↦ matrix_one hg h hj, ?_, ?_⟩
  · rintro U ⟨τ, ht, hname, rfl⟩ hc
    obtain ⟨p, hp, hr⟩ := capture hg ht fun _ hp ↦ reaches hg ht hname hc hp
    have hp' := hg.subset hp
    have ha := lm hp'
    refine ⟨_, hs ha, sub hp', count_up hs (small hp'), ?_, ?_⟩
    · rw [finSubsetsIn_eq_of_subset hs ha, finSubsetsIn_eq_of_subset hs (bits_mem ha)]
      intro s h
      obtain ⟨u, hu, he⟩ := hr _ h
      exact ⟨u, hu, (chosen_iff hg ht hname (pair_mem (mem_of_mem_finSubsetsIn ha h)
        (mem_of_mem_finSubsetsIn (bits_mem ha) hu))).mpr ⟨_, hp, he⟩⟩
    rw [finSubsetsIn_eq_of_subset hs ha]
    exact fun _ h ↦ projects hg hp h
  intro Y hy hy' hu a ha
  have hu' : ∀ A ∈ X.carrier, IsCountableIn X.carrier A →
      ¬ Y ⊆ finSubsetsIn X.carrier A :=
    fun _ h hc e ↦ hu (isCountableIn_of_subset hy (hs (finSubsetsIn_mem h)) e
      (count_up hs (isCountableIn_finSubsetsIn h hc)))
  obtain ⟨τ, ht, hname, rfl⟩ := hy
  exact avoid hg hgch ht hname hy' hu' ha

theorem exists_model :
    ∃ X : CTM.{u}, InModel X.carrier (aleph2In X.carrier) (aleph1In X.carrier) := by
  obtain ⟨X, _, hgch, _⟩ := exists_ctm_constructible.{u}
  let P := poset X.carrier
  obtain ⟨G, hg, _⟩ := exists_generic X P P.one_mem_P
  have hc : IsCountablyClosedIn X.carrier P := (isCountablyClosedIn_iff_isSigmaClosed P).mpr closed
  have hcc : HasAleph2CC X.carrier P := (hasKappaCC_aleph2In_iff P).mp (chain_condition hgch)
  refine ⟨X.extend P hg, ?_⟩
  rw [← alephNatIn_two, ← alephNatIn_one,
    aleph2CC_and_countablyClosed_preserves_alephNat X P hc hcc hg,
    aleph2CC_and_countablyClosed_preserves_alephNat X P hc hcc hg]
  exact generic X hgch hg

end TopologyByExample.Forcing.Triangle
