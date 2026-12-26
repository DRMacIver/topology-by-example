/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CaptureModel

/-!
# Movement of the finite list under an isomorphism

The singleton compatibility clause gives movement for the literal
order of the forcing. No further refinement of the stronger list is
required.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {D : Deck V} {x y z a b c d e f i j k p q r u v w m n K L θ h α β δ γ : ZFSet.{u}}

namespace Copies

variable (A : Copies D)

/-- The order retains neighbourhood information when replacing
the old condition by an equivalent list of labels. -/
theorem replace_base (h : D.Strong v p) (hp : D.Keeps p q) (hq : D.Keeps q p)
    (hfit : ∀ z ∈ D.X, D.Fits z v → D.Fits z q) : D.Strong v q := by
  refine ⟨?_, ?_, hfit⟩
  · intro a ha
    obtain ⟨b, hb, hb'⟩ := hp _ ha
    obtain ⟨c, hc, hc'⟩ := h.1 _ hb
    exact ⟨c, hc, hc'.trans hb'⟩
  intro a ha e he hae i hi hie hn
  obtain ⟨b, hb, hb'⟩ := hp _ ha
  obtain ⟨f, hf, hf'⟩ := hp _ he
  obtain ⟨j, hj, hij, hjf, hj'⟩ := h.2.1 b hb f hf
    (by rwa [D.ht_eq hf', D.ht_eq hb']) i hi (by rwa [D.ht_eq hf'])
    (by unfold Deck.Pass; rw [hb', hf']; exact hn)
  obtain ⟨k, hk, heq⟩ := hq j hj
  exact ⟨k, hk, by rwa [D.ht_eq heq], by rwa [D.ht_eq heq, ← D.ht_eq hf'],
    by unfold Deck.Pass; rw [heq, ← hb', ← hf']; exact hj'⟩

/-- The two representing tokens can be placed above any condition in K. -/
theorem double (H : A.Represents K m) (H' : A.Represents L n)
    (h : A.toArrays.Peers m n) (hp : p ∈ D.lists) (hk : p ⊆ K) :
    D.poset.Le (insert n (insert m p)) p := by
  have h₁ := H.append hp hk
  have he := D.ht_eq h.1
  have hl := A.link_peers H.valid H'.valid h
  have hle : D.ht m ⊆ D.ht n := by rw [he]
  refine D.poset.le_trans (D.append (D.le_iff.mp h₁).1 H'.valid ?_ ?_) h₁
  · intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact D.flip hl
    exact D.flip (H.above (hk hi) (D.entry hp hi) H'.valid hle hl)
  intro i hi
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · exact hle
  exact D.ht_sub H'.valid (hle (H.height i (hk hi) (D.entry hp hi)).1)

/-- Any singleton still available below the master and the old list
is compatible with all entries of the new list. -/
theorem transfer_fit (H : A.Represents K m) (H' : A.Represents L n)
    (he : D.ht m = D.ht n) (hp : p ∈ D.lists) (hq : q ∈ D.lists)
    (hk : p ⊆ K) (hl : q ⊆ L) (hz : z ∈ D.X) (hn : D.Link z n) (hf : D.Fits z p)
    (hc : ∀ y ∈ q, ∃ x ∈ p, D.label x = D.label y ∧ A.same (D.ht m) x y) :
    D.Fits z q := by
  intro y hy
  have hy' := D.entry hq hy
  have high (ht : D.ht n ⊆ D.ht z) := D.flip (H'.above (hl hy) hy' hz ht (D.flip hn))
  rcases (D.ordinal hz).mem_trichotomous (D.ordinal H'.valid) with h | h | h
  · obtain ⟨x, hx, hxy, hs⟩ := hc _ hy
    have hx' := D.entry hp hx
    exact D.flip (A.relabel hx' hy' hz hxy hs
      (D.ht_sub H.valid (H.height _ (hk hx) hx').1) (D.ht_sub H.valid (he.symm ▸ h))
      (D.flip (hf _ hx)))
  · exact high (by rw [h])
  exact high (D.ht_sub hz h)

/-- Literal movement of all stronger conditions between two corresponding lists. -/
theorem move (H : A.Represents K m) (H' : A.Represents L n)
    (he : D.ht m = D.ht n) (hp : p ∈ D.lists) (hq : q ∈ D.lists)
    (hk : p ⊆ K) (hl : q ⊆ L) (hkeep : D.Keeps q p)
    (hc : ∀ y ∈ q, ∃ x ∈ p, D.label x = D.label y ∧ A.same (D.ht m) x y)
    (hv : D.poset.Le v (insert n r)) (h : D.poset.Le v p) : D.poset.Le v q := by
  obtain ⟨hv', -, hs⟩ := D.le_iff.mp h
  refine D.le_iff.mpr ⟨hv', hq, replace_base hs ?_ hkeep ?_⟩
  · intro y hy
    obtain ⟨x, hx, heq, -⟩ := hc _ hy
    exact ⟨x, hx, heq⟩
  intro z hz hf
  exact A.transfer_fit H H' he hp hq hk hl hz
    ((D.le_iff.mp hv).2.2.2.2 _ hz hf _ (ZFSet.mem_insert_iff.mpr (.inl rfl))) (hs.2.2 _ hz hf) hc

end Copies

end TopologyByExample.Forcing.LevelSelection
