/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Copy

/-!
# Finite common extensions and meeting definable sets

For Cohen forcing finite pairwise compatibility implies compatibility.
For any forcing, a definable set meeting every cone below a member of
a generic filter meets the filter itself.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q : ZFSet.{u}} (hk : κ ∈ M)

/-- The union of two compatible Cohen conditions is a condition. -/
theorem compatible_union (h : (cohenPoset M κ hk).Compat p q) :
    p ∪ q ∈ (cohenPoset M κ hk).P := by
  obtain ⟨r, hr, hp, hq⟩ := h
  have hs : p ∪ q ⊆ r := fun _ hz ↦ (ZFSet.mem_union.mp hz).elim
    (fun h ↦ ((cohenPoset_le_iff hk).mp hp).2.2 h)
    (fun h ↦ ((cohenPoset_le_iff hk).mp hq).2.2 h)
  have hm := union_mem (trans (cohenPoset M κ hk).P_mem hp.mem_right)
    (trans (cohenPoset M κ hk).P_mem hq.mem_right)
  obtain ⟨hrm, hsub, hf, hfin⟩ := (mem_cohenPoset_P hk).mp hr
  refine (mem_cohenPoset_P hk).mpr ⟨hm, fun _ hz ↦ hsub (hs hz),
    ⟨fun x hx ↦ hf.1 x (hs hx), fun x y z hy hz ↦ hf.2 x y z (hs hy) (hs hz)⟩,
    isFiniteIn_of_subset (dom_mem hm) (dom_mem hrm) ?_ hfin⟩
  intro x hx
  obtain ⟨b, hb⟩ := mem_dom.mp hx
  exact mem_dom.mpr ⟨b, hs hb⟩

/-- Finite pairwise compatible Cohen conditions have a common extension
whose assignments all come from the original conditions. -/
theorem common_extension {s : Set ZFSet.{u}} (hs : s.Finite)
    (hp : ∀ p ∈ s, p ∈ (cohenPoset M κ hk).P)
    (hc : ∀ p ∈ s, ∀ q ∈ s, (cohenPoset M κ hk).Compat p q) :
    ∃ r ∈ (cohenPoset M κ hk).P, (∀ p ∈ s, p ⊆ r) ∧ ∀ z ∈ r, ∃ p ∈ s, z ∈ p := by
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    refine ⟨_, (cohenPoset M κ hk).one_mem_P, by simp, ?_⟩
    change ∀ z ∈ (∅ : ZFSet.{u}), _
    simp
  | @insert x t _ _ ih =>
    have ht := Set.subset_insert x t
    have hx := Set.mem_insert x t
    obtain ⟨r, hr, hrp, hrz⟩ := ih (fun _ h ↦ hp _ (ht h))
      (fun _ h _ h' ↦ hc _ (ht h) _ (ht h'))
    have hxr : (cohenPoset M κ hk).Compat x r := by
      apply compatible_of_bits hk (hp x hx) hr
      intro i m b c hb hc'
      obtain ⟨q, hq, hq'⟩ := hrz _ hc'
      exact compatible_bits hk (hc _ hx q (ht hq)) hb hq'
    refine ⟨x ∪ r, compatible_union hk hxr, ?_, ?_⟩
    · rintro p (rfl | hpt) z hz
      · exact ZFSet.mem_union.mpr (.inl hz)
      exact ZFSet.mem_union.mpr (.inr (hrp p hpt hz))
    intro z hz
    rcases ZFSet.mem_union.mp hz with h | h
    · exact ⟨x, hx, h⟩
    obtain ⟨q, hq, hq'⟩ := hrz z h
    exact ⟨q, ht hq, hq'⟩

/-- A definable set meeting every cone based in the generic filter must
meet the filter. This only requires density along the filter. -/
theorem meets_of_cofinal {P : ForcingPoset M} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {Q : ZFSet.{u} → Prop} (hd : Definable1 M Q)
    (h : ∀ p ∈ G, ∃ r ∈ P.P, P.Le r p ∧ Q r) : ∃ r ∈ G, Q r := by
  let A (p : ZFSet.{u}) := ∃ r ∈ P.P, P.Le r p ∧ Q r
  have ha : Definable1 M A :=
    DefinablePred.bex_const trans P.P_mem ((P.delta0_le 0 1).toDefinable.and hd)
  have d : Definable1 M (fun p ↦ Q p ∨ ¬A p) := hd.or ha.not
  obtain ⟨p, hp, hq, _⟩ := hG.meets_definable_denseBelow hG.one_mem d (by
    intro s hs _
    by_cases hx : A s
    · obtain ⟨r, hr, hle, hq⟩ := hx
      exact ⟨r, hr, hle, .inl hq⟩
    exact ⟨s, hs, .refl hs, .inr hx⟩)
  exact ⟨p, hp, hq.resolve_right (not_not.mpr (h p hp))⟩

/-- A nonempty directed family of nonempty subsets of ω. -/
def Proper (L : ZFSet.{u}) : Prop :=
  (∃ x, x ∈ L) ∧ (∀ x ∈ L, ∃ n ∈ ZFSet.omega, n ∈ x) ∧
  ∀ x ∈ L, ∀ y ∈ L, ∃ z ∈ L, z ⊆ x ∧ z ⊆ y

/-- A finite family in a proper filter base has a common integer. -/
theorem Proper.meet {L : ZFSet.{u}} (h : Proper L) {α : Type*} {s : Set α} (hs : s.Finite)
    (f : α → ZFSet.{u}) (hf : ∀ x ∈ s, f x ∈ L) :
    ∃ n ∈ ZFSet.omega, ∀ x ∈ s, n ∈ f x := by
  suffices ∃ z ∈ L, ∀ x ∈ s, z ⊆ f x by
    obtain ⟨z, hz, h'⟩ := this
    obtain ⟨n, hn, hn'⟩ := h.2.1 z hz
    exact ⟨n, hn, fun x hx ↦ h' x hx hn'⟩
  induction s, hs using Set.Finite.induction_on with
  | empty =>
    obtain ⟨z, hz⟩ := h.1
    exact ⟨z, hz, by simp⟩
  | @insert x t _ _ ih =>
    obtain ⟨z, hz, hzt⟩ := ih (fun _ h ↦ hf _ (Set.mem_insert_of_mem x h))
    obtain ⟨w, hw, hwx, hwz⟩ := h.2.2 _ (hf x (Set.mem_insert _ _)) z hz
    refine ⟨w, hw, ?_⟩
    rintro y (rfl | hy)
    · exact hwx
    exact fun _ h ↦ hzt y hy (hwz h)

end TopologyByExample.Forcing.CohenSymmetry
