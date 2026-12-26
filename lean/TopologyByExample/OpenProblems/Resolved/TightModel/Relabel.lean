/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Copies

/-!
# Transporting compatibility on a bounded interval

A replacement which has the same trace through a cut works against
all the tokens in the interval below it.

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

/-- Replace a lower token by one with the same label and trace. -/
theorem lower (he : D.label x = D.label y) (hs : A.same (D.ht z) x y)
    (h : A.toArrays.Under x z) : A.toArrays.Under y z := by
  obtain ⟨hb, ⟨v, hv, hv'⟩, hi⟩ := h
  have hy := (A.equiv _).symm hs
  exact ⟨A.unique he ▸ hb, ⟨v, hv, (A.equiv _).trans hy hv'⟩,
    A.toArrays.compose (A.children hy) hi⟩

/-- Replace an upper token by one with the same label and trace. -/
theorem upper (he : D.label x = D.label y) (hs : A.same (D.ht x) x y)
    (h : A.toArrays.Under z x) : A.toArrays.Under z y := by
  obtain ⟨hb, ⟨v, hv, hv'⟩, hi⟩ := h
  obtain ⟨w, hw, hw'⟩ := A.children hs v hv
  unfold Arrays.Under
  rw [← D.ht_eq he]
  exact ⟨hb, ⟨w, hw, (A.equiv _).trans hv' hw'⟩, A.toArrays.compose hi (A.children hs)⟩

/-- Replace a token in a pair at equal heights. -/
theorem peer (he : D.label x = D.label y) (hs : A.same (D.ht x) x y)
    (h : A.toArrays.Peers x z) : A.toArrays.Peers y z := by
  obtain ⟨hz, hxz, hzx⟩ := h
  unfold Arrays.Peers
  rw [← D.ht_eq he]
  have ht : A.same (D.ht z) x y := D.ht_eq hz ▸ hs
  exact ⟨he.symm.trans hz, A.toArrays.compose (A.children ((A.equiv _).symm hs)) hxz,
    A.toArrays.compose hzx (A.children ht)⟩

/-- Agreement through the common cut preserves all pair tests below the cut. -/
theorem relabel (hx : x ∈ D.X) (hy : y ∈ D.X) (hz : z ∈ D.X)
    (he : D.label x = D.label y) (hs : A.same δ x y) (h₁ : D.ht x ⊆ δ) (h₂ : D.ht z ⊆ δ)
    (hl : D.Link x z) : D.Link y z := by
  obtain ⟨h, h', h''⟩ := (A.link hx hz).mp hl
  refine (A.link hy hz).mpr ⟨fun hu ↦ A.lower he (A.drop h₂ hs) (h ?_),
    fun hu ↦ A.upper he (A.drop h₁ hs) (h' ?_), fun hu ↦ A.peer he (A.drop h₁ hs) (h'' ?_)⟩
  all_goals rwa [D.ht_eq he]

/-- One of the submodel tokens lies strictly below the higher entry. -/
theorem link_under (hx : x ∈ D.X) (hy : y ∈ D.X)
    (hlt : D.ht x ∈ D.ht y) (hu : A.toArrays.Under x y) : D.Link x y := by
  refine (A.link hx hy).mpr ⟨fun _ ↦ hu, ?_, ?_⟩
  · intro hh
    exact (ZFSet.mem_irrefl _ (D.ht_sub hy hlt hh)).elim
  · intro he
    exact (ZFSet.mem_irrefl _ (he ▸ hlt)).elim

/-- For two tokens at the same height only the peer test is needed. -/
theorem link_peers (hx : x ∈ D.X) (hy : y ∈ D.X)
    (hp : A.toArrays.Peers x y) : D.Link x y := by
  have he := D.ht_eq hp.1
  refine (A.link hx hy).mpr ⟨?_, ?_, fun _ ↦ hp⟩
  · rw [he]
    exact fun h ↦ (ZFSet.mem_irrefl _ h).elim
  · rw [he]
    exact fun h ↦ (ZFSet.mem_irrefl _ h).elim

end Copies

end TopologyByExample.Forcing.LevelSelection
