/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Selection.Pixley.Face

/-!
# Extending by closed convex carriers

A monotone assignment of closed convex sets to compact faces allows
an extension from a subcomplex. At each stage extend over all faces
of a fixed size at once. Their boundaries are already filled, and
the new values agree with the previous values on all overlaps.
The resulting map is continuous separately on each face.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.FaceExtension

variable {X V E : Type*} [TopologicalSpace X] [T2Space X]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {σ : X → Finset V} {S K : Set (Finset V)} {C : Finset V → Set E}

private def Filled (σ : X → Finset V) (S K : Set (Finset V))
    (C : Finset V → Set E) (n : ℕ) (f : X → E) :=
  ∀ s ∈ S, s ∈ K ∨ s.card < n → ContinuousOn f (face σ s) ∧ MapsTo f (face σ s) (C s)

private theorem advance (hσ : ∀ x, σ x ∈ S) (hk : ∀ s ∈ K, ∀ t ∈ S, t ⊆ s → t ∈ K)
    (hc : ∀ s ∈ S, IsCompact (face σ s))
    (hC : ∀ s ∈ S, (C s).Nonempty ∧ Convex ℝ (C s) ∧ IsClosed (C s))
    (hmono : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → C s ⊆ C t)
    {n : ℕ} {f : X → E} (hf : Filled σ S K C n f) :
    ∃ g : X → E, Filled σ S K C (n + 1) g ∧
      ∀ x, σ x ∈ K ∨ (σ x).card < n → g x = f x := by
  classical
  have hface (s) (hs : s ∈ S) (he : s.card = n) :
      ∃ g : X → E, ContinuousOn g (face σ s) ∧ MapsTo g (face σ s) (C s) ∧
        EqOn g f (boundary σ s) := by
    obtain ⟨hcl, hcont⟩ := boundary_closed_continuous (s := s) (f := f) hσ hc
      (fun t ht h ↦ (hf t ht (Or.inr ((Finset.card_lt_card h).trans_eq he))).1)
    refine exists_extension_on_compact (hc s hs) hcl (boundary_subset _ _)
      (hC s hs).1 (hC s hs).2.1 (hC s hs).2.2 hcont ?_
    intro x hx
    exact hmono _ (hσ x) s hs hx.1
      ((hf _ (hσ x) (Or.inr ((Finset.card_lt_card hx).trans_eq he))).2 (Finset.Subset.refl _))
  choose u hu hm he using hface
  let g (x : X) := if h : σ x ∉ K ∧ (σ x).card = n then u (σ x) (hσ x) h.2 x else f x
  have hstay (x : X) (h : σ x ∈ K ∨ (σ x).card < n) : g x = f x := by
    refine dite_eq_right fun hh ↦ ?_
    exact h.elim hh.1 (fun h' ↦ h'.ne hh.2)
  refine ⟨g, fun s hs h ↦ ?_, hstay⟩
  by_cases hprev : s ∈ K ∨ s.card < n
  · have hsame : EqOn g f (face σ s) := fun x hx ↦ hstay x
      (hprev.imp (fun h ↦ hk s h _ (hσ x) hx) (fun h ↦
        (Finset.card_le_card hx).trans_lt h))
    exact ⟨(hf s hs hprev).1.congr hsame, fun x hx ↦
      (hsame hx).symm ▸ (hf s hs hprev).2 hx⟩
  push Not at hprev
  have hn : s.card = n := le_antisymm (Nat.le_of_lt_succ (h.resolve_left hprev.1)) hprev.2
  have hsame : EqOn g (u s hs hn) (face σ s) := by
    intro x hx
    by_cases hx' : σ x = s
    · subst s
      exact dite_eq_left ⟨hprev.1, hn⟩
    have hlt : σ x ⊂ s := ⟨hx, fun ht ↦ hx' (Finset.Subset.antisymm hx ht)⟩
    exact (hstay x (Or.inr ((Finset.card_lt_card hlt).trans_eq hn))).trans
      (he s hs hn hlt).symm
  exact ⟨(hu s hs hn).congr hsame, fun x hx ↦ (hsame hx).symm ▸ hm s hs hn hx⟩

/-- Facewise extension under monotone closed convex constraints.
Here σ records the least face supporting each point, S indexes
all faces and K indexes the prescribed subcomplex. -/
theorem exists_extension (hσ : ∀ x, σ x ∈ S) (hk : ∀ s ∈ K, ∀ t ∈ S, t ⊆ s → t ∈ K)
    (hc : ∀ s ∈ S, IsCompact (face σ s))
    (hC : ∀ s ∈ S, (C s).Nonempty ∧ Convex ℝ (C s) ∧ IsClosed (C s))
    (hmono : ∀ s ∈ S, ∀ t ∈ S, s ⊆ t → C s ⊆ C t)
    {f : X → E}
    (hf : ∀ s ∈ S, s ∈ K → ContinuousOn f (face σ s) ∧ MapsTo f (face σ s) (C s)) :
    ∃ g : X → E, (∀ s ∈ S, ContinuousOn g (face σ s) ∧ MapsTo g (face σ s) (C s)) ∧
      ∀ x, σ x ∈ K → g x = f x := by
  classical
  let T (n) := {g : X → E // Filled σ S K C n g}
  have hstep (n : ℕ) (u : T n) : ∃ v : T (n + 1),
      ∀ x, σ x ∈ K ∨ (σ x).card < n → v.val x = u.val x := by
    obtain ⟨v, hv, he⟩ := advance hσ hk hc hC hmono u.property
    exact ⟨⟨v, hv⟩, he⟩
  choose step hs using hstep
  let u : ∀ n, T n := Nat.rec ⟨f, fun s h h' ↦ hf s h (h'.resolve_right (Nat.not_lt_zero _))⟩ step
  have he (x) (n m : ℕ) (hn : σ x ∈ K ∨ (σ x).card < n) (h : n ≤ m) :
      (u m).val x = (u n).val x := by
    induction m, h using Nat.le_induction with
    | base => rfl
    | succ m h ih => exact (hs m (u m) x (hn.imp_right (fun h' ↦ h'.trans_le h))).trans ih
  let g (x) := (u ((σ x).card + 1)).val x
  refine ⟨g, fun s h ↦ ?_, fun x hx ↦ he x 0 ((σ x).card + 1)
    (Or.inl hx) (Nat.zero_le _)⟩
  have hsame : EqOn g (u (s.card + 1)).val (face σ s) := fun x hx ↦
    (he x _ _ (Or.inr (Nat.lt_succ_self _)) (Nat.succ_le_succ (Finset.card_le_card hx))).symm
  have hdone := (u (s.card + 1)).property s h (Or.inr (Nat.lt_succ_self _))
  exact ⟨hdone.1.congr hsame, fun x hx ↦ (hsame hx).symm ▸ hdone.2 hx⟩

end TopologyByExample.Banach.FaceExtension
