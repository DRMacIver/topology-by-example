/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.WidelyConnected.Code
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Connectedness from the finite projections

Finitely many coordinates distinguish the two sides of a compact separation.
For the space with a fixed tail only coordinates below that tail can help.
Its image on those coordinates is an arc by splicing and finite coding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.LiphamLarge

variable {ι : Type*} [LinearOrder ι]

theorem finite_separation {A B : Set (Cube ι)} (ha : IsCompact A) (hb : IsCompact B)
    (hd : Disjoint A B) : ∃ F : Finset ι,
      ∀ x ∈ A, ∀ y ∈ B, (∀ k ∈ F, x.val k = y.val k) → False := by
  let U (i : ι) := {p : Cube ι × Cube ι | p.1.val i ≠ p.2.val i}
  have hu (i : ι) : IsOpen (U i) := by
    have he : Continuous (fun x : Cube ι ↦ x.val i) :=
      (continuous_apply i).comp continuous_subtypeVal
    exact (isClosed_eq (he.comp continuous_fst) (he.comp continuous_snd)).isOpen_compl
  have hc : A ×ˢ B ⊆ ⋃ i, U i := by
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    rw [mem_iUnion]
    by_contra! he
    have he' : x = y := Subtype.ext (funext fun i ↦ not_ne_iff.mp (he i))
    exact disjoint_left.mp hd hx (he'.symm ▸ hy)
  obtain ⟨F, hF⟩ := (ha.prod hb).elim_finite_subcover U hu hc
  refine ⟨F, fun x hx y hy he ↦ ?_⟩
  obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hF (show (x, y) ∈ A ×ˢ B from ⟨hx, hy⟩))
  exact h (he i hi)

/-- Membership in the closure follows from realizing the same finite restrictions. -/
theorem mem_closure_of_codes [Nonempty ι] {S : Set (Cube ι)} {x : Cube ι}
    (h : ∀ F : {F : Finset ι // F.Nonempty}, (code F).value x ∈ (code F).value '' S) :
    x ∈ closure S := by
  by_contra hx
  obtain ⟨F, hF⟩ := finite_separation (isCompact_singleton (x := x)) isClosed_closure.isCompact
    (disjoint_singleton_left.mpr hx)
  obtain ⟨i⟩ : Nonempty ι := inferInstance
  let G : {G : Finset ι // G.Nonempty} := ⟨insert i F, Finset.insert_nonempty _ _⟩
  obtain ⟨y, hy, hxy⟩ := h G
  exact hF x rfl y (subset_closure hy) fun k hk ↦ ((code G).eq_iff x y).mp hxy.symm k
    (Finset.mem_insert_of_mem hk)

theorem preconnected_fixedTail (f : ι → Bool) (i : ι) : IsPreconnected (fixedTail f i) := by
  rw [isPreconnected_closed_iff]
  intro A B ha hb hcov ha' hb'
  by_contra h
  have h₁ := ((closed_fixedTail f i).inter ha).isCompact
  have h₂ := ((closed_fixedTail f i).inter hb).isCompact
  have hd : Disjoint (fixedTail f i ∩ A) (fixedTail f i ∩ B) :=
    disjoint_left.mpr fun x hx hy ↦ h ⟨x, hx.1, hx.2, hy.2⟩
  obtain ⟨F, hF⟩ := finite_separation h₁ h₂ hd
  let G := F.filter (· < i)
  have hg (x) (hx : x ∈ fixedTail f i ∩ A) (y) (hy : y ∈ fixedTail f i ∩ B)
      (he : ∀ k ∈ G, x.val k = y.val k) : False := by
    refine hF x hx y hy fun k hk ↦ ?_
    rcases lt_or_ge k i with hki | hki
    · exact he k (Finset.mem_filter.mpr ⟨hk, hki⟩)
    · exact (hx.1 k hki).trans (hy.1 k hki).symm
  obtain ⟨a, ha'⟩ := ha'
  obtain ⟨b, hb'⟩ := hb'
  have hne : G.Nonempty := by
    by_contra hn
    exact hg a ha' b hb' (fun k hk ↦ (hn ⟨k, hk⟩).elim)
  obtain ⟨c⟩ := exists_code G hne
  have hc : Icc 0 1 ⊆ c.value '' (fixedTail f i ∩ A) ∪ c.value '' (fixedTail f i ∩ B) := by
    intro u hu
    obtain ⟨x, hx⟩ := c.onto u hu
    obtain ⟨y, hy, he⟩ := splice f i x
    have hy' : c.value y = u := ((c.eq_iff _ _).mpr
      fun _ hk ↦ he _ (Finset.mem_filter.mp hk).2).trans hx
    rcases hcov hy with h | h
    · exact .inl ⟨y, ⟨hy, h⟩, hy'⟩
    · exact .inr ⟨y, ⟨hy, h⟩, hy'⟩
  obtain ⟨_, _, ⟨x, hx, hx'⟩, ⟨y, hy, hy'⟩⟩ :=
    isPreconnected_closed_iff.mp isPreconnected_Icc _ _ (h₁.image c.cont).isClosed
      (h₂.image c.cont).isClosed hc ⟨_, c.mem a, a, ha', rfl⟩ ⟨_, c.mem b, b, hb', rfl⟩
  exact hg x hx y hy ((c.eq_iff _ _).mp (hx'.trans hy'.symm))

/-- The points eventually equal to a specified labelling by cuts. -/
def tailClass (f : ι → Bool) : Set (Cube ι) := ⋃ i, fixedTail f i

theorem preconnected_tailClass (f : ι → Bool) : IsPreconnected (tailClass f) := by
  let x : Cube ι := ⟨fun i ↦ mark (f i), fun _ _ _ ↦ fits_mark _ _⟩
  exact isPreconnected_iUnion ⟨x, mem_iInter.mpr fun _ _ _ ↦ rfl⟩ (preconnected_fixedTail f)

theorem dense_tailClass [Nonempty ι] [NoMaxOrder ι] (f : ι → Bool) : Dense (tailClass f) := by
  intro x
  apply mem_closure_of_codes
  intro F
  obtain ⟨i, hi⟩ := exists_gt (F.val.max' F.property)
  obtain ⟨y, hy, he⟩ := splice f i x
  exact ⟨y, mem_iUnion.mpr ⟨i, hy⟩, ((code F).eq_iff _ _).mpr fun k hk ↦ he k
    ((Finset.le_max' _ k hk).trans_lt hi)⟩

end TopologyByExample.LiphamLarge
