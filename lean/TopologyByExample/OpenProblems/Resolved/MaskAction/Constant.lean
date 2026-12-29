/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.MaskAction.Translation
import Mathlib.Tactic

/-!
# Failure of equivariant compactification

Any function uniformly continuous along the action is constant. Indeed
repeated erasure proves constancy on the states of finite support, and
any finite family of tests on a certified state survives a truncation.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.MaskAction

open TopologicalSpace

@[expose] public section

variable {G : Type} [Group G] [TopologicalSpace G]

open Opit2Ch38To55

variable [ZeroDimensionalSpace G] [IsTopologicalGroup G] [Countable G] [T1Space G]

/-- Uniform continuity along the action, with one modulus for all states. -/
def Uniform (f : Board G → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧
    ∀ v ∈ W, ∀ x, dist (f (act v x)) (f x) < ε

private theorem finite_constant (crowded : ∀ t : G, ¬IsOpen ({t} : Set G))
    {f : Board G → ℝ} (hf : Continuous f) (hu : Uniform f)
    (F : Finset (Node G)) (p : State G) (hp : Valid p) (hs : Supported p F) :
    readValue hf p = readValue hf (fun _ _ => false) := by
  classical
  induction F using Finset.strongInductionOn generalizing p with
  | _ F ih =>
    rcases F.eq_empty_or_nonempty with h | h
    · subst F
      have he : p = fun _ _ => false :=
        funext fun j => funext fun t => hs j (by simp) t
      rw [he]
    obtain ⟨i, hi, hm⟩ := F.exists_max_image List.length h
    have hl : Leaf p i := by
      intro j t
      apply hs
      intro hj
      simpa using hm (j :: i) hj
    let q := erase p i univ
    have hq : Valid q := erase_valid hp hl isClopen_univ
    have hz (t : G) : q i t = false := by simp [q, erase]
    have heq (j) (hj : j ≠ i) : p j = q j := (erase_of_ne hj p univ).symm
    have hs' : Supported q (F.erase i) := by
      intro j hj t
      by_cases he : j = i
      · subst j
        exact hz t
      rw [← heq j he]
      exact hs j (fun h => hj (Finset.mem_erase.mpr ⟨he, h⟩)) t
    refine Eq.trans ?_ (ih _ (Finset.erase_ssubset hi) q hq hs')
    by_contra hn
    have hd := dist_pos.mpr hn
    obtain ⟨W, hw, hw₁, hu'⟩ := hu (dist (readValue hf p) (readValue hf q) / 4)
      (by positivity)
    have hc := compare crowded hp hl hq hz heq (F.erase i).finite_toSet hs' hf
      (by positivity) hw ⟨1, hw₁⟩ hu'
    linarith

/-- Every continuous real function uniformly continuous along the action is constant. -/
theorem constant (crowded : ∀ t : G, ¬IsOpen ({t} : Set G))
    {f : Board G → ℝ} (hf : Continuous f) (hu : Uniform f) (x : Board G) :
    f x = readValue hf (fun _ _ => false) := by
  classical
  by_contra hn
  obtain ⟨C, hc, ht, he⟩ := control hf x (isClosed_singleton.isOpen_compl.mem_nhds
    (show f x ∈ ({readValue hf (fun _ _ => false)} : Set ℝ)ᶜ from hn))
  let p : State G := fun i => if i ∈ C then x.val i else fun _ => false
  have hp : Valid p := by
    constructor
    · intro i _
      by_cases hi : i ∈ C
      · simpa only [p, ite_eq_left hi] using x.property.1.1 i (mem_univ _)
      · simp [p, hi, continuous_const]
    · intro i j _
      by_cases h : j :: i ∈ C
      · simpa only [p, ite_eq_left h, ite_eq_left (ht i j h)] using
          x.property.1.2 i j (mem_univ _)
      · simp [Allowed, p, h]
  have hs : Supported p hc.toFinset := by
    intro i hi t
    simp [p, show i ∉ C from fun h => hi (hc.mem_toFinset.mpr h)]
  obtain ⟨D, hd, hv⟩ := readValue_spec hf hp
  obtain ⟨y, hy⟩ := agree hp (hc.countable.union hd)
  exact he y (fun i hi => (hy (Or.inl hi)).trans (ite_eq_left hi))
    ((hv y (hy.mono subset_union_right)).trans (finite_constant crowded hf hu _ p hp hs))

omit [Countable G] [T1Space G] in
private theorem root (b : Bool) : ∃ x : Board G, x.val [] 1 = b := by
  have ht : Tree ({[]} : Set (Node G)) := by simp [Tree]
  obtain ⟨x, hx⟩ := lift_state (p := fun _ _ => b) (countable_singleton _) ht
    ⟨fun _ _ => continuous_const, by simp⟩
  exact ⟨x, congrFun (hx (mem_singleton _)) 1⟩

/-- No countable crowded zero-dimensional Hausdorff group is a V-group. -/
theorem not_v (crowded : ∀ t : G, ¬IsOpen ({t} : Set G)) : ¬ IsVGroup G := by
  intro h
  obtain ⟨Y, t, a, e, _, _, ha, he, heq⟩ :=
    (h (Board G) act inferInstance action).2
  obtain ⟨x, hx⟩ := root (G := G) false
  obtain ⟨y, hy⟩ := root (G := G) true
  have hn : e x ≠ e y := by
    intro h
    rw [he.injective h] at hx
    exact Bool.false_ne_true (hx.symm.trans hy)
  obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hn)
  have hf : Continuous (g ∘ e) := g.continuous.comp he.continuous
  have hu : Uniform (g ∘ e) := by
    intro ε hε
    let O := {p : G × Y | dist (g (a p.1 p.2)) (g p.2) < ε}
    have ho : IsOpen O :=
      isOpen_lt ((g.continuous.comp ha.1).dist (g.continuous.comp continuous_snd))
        continuous_const
    have hsub : ({1} : Set G) ×ˢ (univ : Set Y) ⊆ O := by
      rintro ⟨_, z⟩ ⟨rfl, -⟩
      simpa [O, ha.2.1] using hε
    obtain ⟨W, V, hw, -, h₁, hv, hWV⟩ := generalized_tube_lemma isCompact_singleton
      isCompact_univ ho hsub
    refine ⟨W, hw, h₁ rfl, fun v huv z => ?_⟩
    simp only [comp_apply, heq]
    exact hWV (show (v, e z) ∈ W ×ˢ V from ⟨huv, hv (mem_univ _)⟩)
  have hc : g (e x) = g (e y) :=
    (constant crowded hf hu x).trans (constant crowded hf hu y).symm
  exact zero_ne_one ((show g (e x) = 0 from hg (mem_singleton _)).symm.trans
    (hc.trans (show g (e y) = 1 from hg' (mem_singleton _))))

end

end TopologyByExample.OpenProblems.Resolved.MaskAction
