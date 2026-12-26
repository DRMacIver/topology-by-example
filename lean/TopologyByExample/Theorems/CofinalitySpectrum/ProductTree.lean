/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Represented
public import TopologyByExample.Theorems.CofinalitySpectrum.Definable
public import TopologyByExample.Theorems.CofinalitySpectrum.Tree

/-!
# The tree on the order coding quadruples

The two endpoint assertions in the intermediate word-tree interface follow by applying
pseudofiniteness to formulas over the ordered sorts and the word sorts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

universe v

namespace Language

variable {A : Type v} {X : A → Type u} {M : Language X} {a : A}

variable [∀ i, LinearOrder (X i)] [∀ i, BoundedOrder (X i)]
  {w : Word (X (M.quad a)) (X a)} {z : M.W (M.quad a)}

theorem Represents.longest (h : M.Represents a z w) (hM : M.ESTT) {P}
    (hp : Test (X := X a) P) :
    ∃ b, IsGreatest {c | c ≤ w.len ∧ P (w.trim c).used} b := by
  have hn : P ((M.unpack a z).trim ⊥).used := by
    rw [Word.used_root (by rfl)]
    exact hp.empty
  obtain ⟨b, ⟨hb, he⟩, hmax⟩ :=
    (hM.finite _ _ (test_definable (M := M) a z hp) ⟨⊥, bot_le, hn⟩).2
  have hbw : b ≤ w.len := hb.trans_eq h.1.symm
  refine ⟨b, ⟨hbw, by rwa [h.trim hbw]⟩, ?_⟩
  rintro c ⟨hc, hpc⟩
  exact hmax ⟨hc.trans_eq h.1, by rwa [← h.trim hc]⟩

theorem Represents.extrema (h : M.Represents a z w) (hM : M.ESTT)
    {f g} (hf : Coord (X := X a) f) (hg : Coord g) (v : X a) :
    let S := g '' {r ∈ w.used | f r = v}
    S.Nonempty → (∃ x, IsLeast S x) ∧ (∃ y, IsGreatest S y) := by
  rw [h.used]
  exact hM.finite a _ (fibre_definable (M := M) a z hf hg v)

/-- The product tree with its alphabet read in four coordinates. -/
def ESTT.tree (h : M.ESTT) (a : A) : Tree (X (M.quad a)) (X a) where
  d := M.d (M.quad a)
  infinite := h.infinite _
  pred := h.finite.pred
  node := {w | ∃ z, M.Represents a z w}
  root := by
    obtain ⟨z, hz⟩ := h.empty (M.quad a)
    exact ⟨_, ⟨z, M.represents_unpack a z⟩, hz⟩
  bound w := by
    rintro ⟨z, hz⟩
    exact hz.1.trans_le (h.bound z)
  restrict w := by
    rintro ⟨z, hz⟩ _ hb
    exact hz.restrict h hb
  append w := by
    rintro ⟨z, hz⟩
    exact hz.append h
  longest w := by
    rintro ⟨z, hz⟩ _ hp
    exact hz.longest h hp
  extrema w := by
    rintro ⟨z, hz⟩ _ _ hf hg
    exact hz.extrema h hf hg

end Language

end TopologyByExample.CofinalitySpectrum
