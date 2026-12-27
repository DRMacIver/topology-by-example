/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinZero

/-!
# How many binary tests distinguish the points?

Add the clopen tails to the countably many key bits. Restriction
to the old points supplies the matching lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set Cardinal Space

variable (G : Graph)

/-- Three countable families of bits, together with the old lower labels. -/
def test (x : G.Space) : (ℕ ⊕ ℕ ⊕ ℕ) ⊕ G.base.extra → Bool :=
  Sum.elim (Sum.elim (fun n ↦ (G.key x n).1)
    (Sum.elim (fun n ↦ (G.key x n).2.1) (fun n ↦ (G.key x n).2.2)))
    (fun a ↦ (G.tail a false 0).boolIndicator x)

theorem continuous_test : Continuous G.test := by
  apply continuous_pi
  rintro ((k | k | k) | a)
  · exact continuous_fst.comp ((continuous_apply k).comp G.continuous_key)
  · exact continuous_fst.comp (continuous_snd.comp ((continuous_apply k).comp G.continuous_key))
  · exact continuous_snd.comp (continuous_snd.comp ((continuous_apply k).comp G.continuous_key))
  exact (continuous_boolIndicator_iff_isClopen _).mpr ⟨G.tail_closed _ _ _, G.tail_open _ _ _⟩

theorem test_injective : Function.Injective G.test := by
  intro x y h
  have he : G.key x = G.key y := funext fun n ↦ Prod.ext (congrFun h (.inl (.inl n)))
    (Prod.ext (congrFun h (.inl (.inr (.inl n)))) (congrFun h (.inl (.inr (.inr n)))))
  by_contra hn
  obtain ⟨a, i, j, rfl, rfl, hij⟩ := G.anchors_of_eq he hn
  have hm (k : Bool) : G.test (old (G.anchor a k)) (.inr a) = true ↔ k = false :=
    (mem_iff_boolIndicator _ _).symm.trans
      ⟨fun h ↦ (G.anchor_injective (G.old_tail.mp h)).2, by rintro rfl; exact G.old_tail.mpr rfl⟩
  have hh : i = false ↔ j = false := (hm i).symm.trans
    ((iff_of_eq (congrArg (· = true) (congrFun h (.inr a)))).trans (hm j))
  exact hij (by cases i <;> cases j <;> simp_all)

theorem binary_iff (hs : G.base.Selective) (I : Type) [Infinite I] :
    (∃ f : G.Space → I → Bool, Continuous f ∧ Function.Injective f) ↔ #G.base.extra ≤ #I := by
  refine ⟨fun ⟨f, hf, hi⟩ ↦ (G.base.binary_iff hs I).mp
    ⟨_, hf.comp G.continuous_old, hi.comp G.old_embedding.injective⟩, fun ha ↦ ?_⟩
  have hh : #((ℕ ⊕ ℕ ⊕ ℕ) ⊕ G.base.extra) ≤ #I := by
    rw [mk_sum, lift_id, lift_id]
    exact add_le_of_le (aleph0_le_mk I) (mk_le_aleph0.trans (aleph0_le_mk I)) ha
  let e : (ℕ ⊕ ℕ ⊕ ℕ) ⊕ G.base.extra ↪ I := hh.some
  let g := Function.invFun e
  have hg : Function.LeftInverse g e := Function.leftInverse_invFun e.injective
  refine ⟨fun x i ↦ G.test x (g i), continuous_pi fun i ↦
    (continuous_apply _).comp G.continuous_test, fun x y he ↦ G.test_injective ?_⟩
  exact funext fun j ↦ by simpa only [hg j] using congrFun he (e j)

end TopologyByExample.IncidentTwins.Graph
