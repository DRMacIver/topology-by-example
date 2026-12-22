/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionFork

/-!
# Moving pairs with intersecting least neighbourhoods

The paired minima witness failure of collectionwise Hausdorffness.
All minima move if and only if every original minimum receives a pair.
Leaves at the marked points can be retained as singletons, or thickened
if commutativity is not required.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Moving

open Set FastCap Decoration FrameOrder FiniteT0

/-- Rigid order in which no maximum or minimum is a beat point. -/
def Base (r : Slices.Row 32) (p : Bool) : Prop :=
  ∃ (X : Type) (_ : PartialOrder X) (_ : TopologicalSpace X) (_ : Topology.IsUpperSet X)
    (_ : Finite X), Form X r p false ∧ NoBeat X ∧ NoBeat Xᵒᵈ ∧
      ∀ x : X, IsMax x → ¬ IsMin x

variable {r : Slices.Row 32} {p s a d c l : Bool}

/-- A single-leaf decoration followed by a rigid product supplies the base. -/
theorem base {u v : Bool} (hr : Pointed r u v p)
    (hn : r 8 = false) (he : r 11 = false) (hg : r 6 = true) : Base r p := by
  obtain ⟨A, _, _, _, h, _, _, hp⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  obtain ⟨Y, _, _, _, _, _, _, _, hy, hu, _, _⟩ := Marker.trivial
  let : Topology.IsUpperSet (Single.Space A × Y) := Topology.IsUpperSet.prod
  have h' := Form.single h hp hn he hg
  have hl : ShortLeaves (Single.Space A) := short (fun _ _ ↦ trivial)
  have hs : ∀ x : Single.Space A, IsMax x → ¬ IsMin x := by
    rintro (x | t) hx hm
    · exact not_top_le_of ⟨x, trivial⟩ x (hx (of_le_top.mpr le_rfl))
    exact not_top_le_of t t.val (hm (of_le_top.mpr le_rfl))
  exact ⟨Single.Space A × Y, inferInstance, inferInstance, inferInstance, inferInstance,
    h'.product hl hy (hu.mpr rfl), RootedProduct.noBeat hs, no_beat_dual hl,
    fun _ k m ↦ hs _ (Prod.isMax_iff.mp k).1 (Prod.isMin_iff.mp m).1⟩

/-- A marked pair can be put under one minimum or under every minimum. -/
theorem Base.forks (f : Base r p) (hd : r 12 = false)
    (hc : c = true → r 13 = true) (hl : l = true → a = false → s = false ∧ c = false) :
    Model r p s (a = true) True False (d = true) (c = true) (l = true) := by
  obtain ⟨X, _, _, _, _, h, hb, hu, hn⟩ := f
  have nn := h.not_normal
  rw [normalSpace_iff_unique_minimum_below] at nn
  push Not at nn
  obtain ⟨_, b, u, mb, mu, _, _, bu⟩ := nn
  let S : Set X := {x | x = b ∨ d = true ∧ IsMin x}
  let t : S := ⟨b, Or.inl rfl⟩
  have hD : (∀ x : X, IsMin x → x ∈ S) ↔ d = true :=
    ⟨fun k ↦ ((k u mu).resolve_left bu.symm).1, fun k _ m ↦ Or.inr ⟨k, m⟩⟩
  have f' := Fork.body (Body.of_form h) hd t
  let e := Fork.action (L := l = true) (S := S) hu h.rigid
  have h' := Fork.marks hn t hD
  by_cases k : l = true → a = true
  · exact f'.leaves e h' False.elim (fun _ ↦ Fork.noBeat hb hn) k hc s
  push Not at k
  have ha : a = false := by simpa using k.2
  obtain ⟨hs, hc⟩ := hl k.1 ha
  rw [hs, hc, ha, show (false = true) = False from propext (iff_false_intro Bool.false_ne_true)]
  exact f'.model e h' (iff_false_intro Fork.no_cuts)

/-- Boolean interface to the moving model. The parameters after the word
give pointed contractions, semiregularity, isolated points, closed points,
collectionwise Hausdorffness, the D-space property, cut points and control
of the action for doubletons. -/
def Certified (w : ℕ) (p s a b h d c l : Bool) : Prop :=
  Model (wordRow32 w) p s (a = true) (b = true) (h = true)
    (d = true) (c = true) (l = true)

/-- Packed witness with marked closed points having a common generisation. -/
theorem forkWord {w : ℕ} (h : Pointed (wordRow32 w) false false p)
    (ht : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 6 = true ∧
      w.testBit 12 = false ∧ (c = true → w.testBit 13 = true) ∧
      (l = true → a = false → s = false ∧ c = false)) :
    Certified w p s a true false d c l := by
  simpa [Certified] using (base h ht.1 ht.2.1 ht.2.2.1).forks (d := d)
    ht.2.2.2.1 ht.2.2.2.2.1 ht.2.2.2.2.2

end TopologyByExample.FinitePoset.Extended.Moving
