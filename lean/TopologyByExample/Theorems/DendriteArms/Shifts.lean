/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteArms.Place
public import TopologyByExample.Theorems.DendriteArms.Prune

/-!
# An injective assignment to the retained directions

An increasing sequence of branching directions moves to its odd-indexed
terms. Accommodate simple directions in distinct even-indexed terms
other than the first one. The remaining branching directions stay put.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteIsolation

namespace TopologyByExample.DendriteArms

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X] {p : X} {A : Set X}

/-- Place each direction in a separate retained direction. -/
theorem shifts [SeparableSpace X] (hc : A.Countable) {d : ℕ → Direction p}
    (hi : Injective d) (hb : ∀ n, Branching (d n)) (hf : ∀ i j, i ≤ j → Fits A (d i) (d j)) :
    ∃ σ : Direction p → Direction p, Injective σ ∧ (∀ D, Keep (d 0) (σ D)) ∧
      ∀ D, Fits A D (σ D) := by
  classical
  have := Direction.countable p
  obtain ⟨code, hcode⟩ := Countable.exists_injective_nat (Direction p)
  let R (D : Direction p) (n : ℕ) :=
    (∃ i, D = d i ∧ n = 2 * i + 1) ∨ n = 2 * code D + 2
  have hu (D E : Direction p) (n : ℕ) (h : R D n) (g : R E n) : D = E := by
    rcases h with ⟨i, rfl, hi⟩ | hi <;> rcases g with ⟨j, rfl, hj⟩ | hj
    · exact congrArg d (by omega)
    · omega
    · omega
    exact hcode (by omega)
  have h (D : Direction p) : ∃ E, Keep (d 0) E ∧ Fits A D E ∧
      ((D = E ∧ E ∉ range d) ∨ ∃ n, E = d n ∧ R D n) := by
    by_cases hm : D ∈ range d
    · obtain ⟨i, rfl⟩ := hm
      exact ⟨d (2 * i + 1), ⟨hb _, hi.ne (by omega)⟩, hf _ _ (by omega),
        .inr ⟨_, rfl, .inl ⟨i, rfl, rfl⟩⟩⟩
    by_cases he : Branching D
    · exact ⟨D, ⟨he, fun g ↦ hm ⟨0, g.symm⟩⟩, Fits.refl _ _, .inl ⟨rfl, hm⟩⟩
    exact ⟨d (2 * code D + 2), ⟨hb _, hi.ne (by omega)⟩,
      Fits.simple hc he _, .inr ⟨_, rfl, .inr rfl⟩⟩
  choose σ hk he hs using h
  refine ⟨σ, ?_, hk, he⟩
  intro D E hde
  rcases hs D with ⟨hD, hd⟩ | ⟨i, hD, hd⟩ <;>
    rcases hs E with ⟨hE, he⟩ | ⟨j, hE, he⟩
  · exact hD.trans (hde.trans hE.symm)
  · exact (hd ⟨_, (hde.trans hE).symm⟩).elim
  · exact (he ⟨_, (hde.symm.trans hD).symm⟩).elim
  have hij := hi (hD.symm.trans (hde.trans hE))
  exact hu _ _ _ hd (hij.symm ▸ he)

/-- Combine placements into disjoint retained directions into a placement
of the whole rooted cut order. -/
theorem place_prune {D₀ : Direction p} {t : X} [DendriteC2.Tree (prune D₀ t)]
    {σ : Direction p → Direction p} (hi : Injective σ) (hk : ∀ D, Keep D₀ (σ D))
    (hf : ∀ D, Fits A D (σ D)) :
    ∃ e : Position p A → prune D₀ t, Placed (base D₀ t) e := by
  choose g hg hm using hf
  have h (x : Position p A) : ∃ y : prune D₀ t, (x.val = p → y.val = p) ∧
      ∀ (D : Direction p) (hx : x.val ∈ D.val), y.val = g D ⟨x.val, x.property, hx⟩ := by
    by_cases he : x.val = p
    · exact ⟨base D₀ t, fun _ ↦ rfl, fun D hx ↦ (Direction.ne hx he).elim⟩
    let u : Position p (A ∩ (dir he).val) := ⟨x.val, x.property, side_self he⟩
    refine ⟨⟨g (dir he) u, (hk _).subset t (hm _ u)⟩, fun e ↦ (he e).elim, fun D hx ↦ ?_⟩
    have : D = dir he := (Direction.dir_eq hx).symm
    subst D
    rfl
  choose e he eq using h
  have mem {x : Position p A} {D : Direction p} (hx : x.val ∈ D.val) :
      (e x).val ∈ (σ D).val := (eq x D hx).symm ▸ hm D _
  refine ⟨e, fun x y ↦ ?_⟩
  change Under p x.val y.val ↔ e x ∈ arcHull (base D₀ t) (e y)
  rw [← arc_subtype]
  change Under p x.val y.val ↔ Under p (e x).val (e y).val
  by_cases hx : x.val = p
  · rw [he x hx, hx]
    exact iff_of_true (.root _ _) (.root _ _)
  have hd : x.val ∈ (dir hx).val := side_self hx
  by_cases hy : y.val = p
  · rw [he y hy, hy]
    exact iff_of_false (fun h ↦ hx (h.antisymm (.root _ _))) fun h ↦
      Direction.ne (mem hd) (h.antisymm (.root _ _))
  have hd' : y.val ∈ (dir hy).val := side_self hy
  by_cases ha : dir hx = dir hy
  · have hy' : y.val ∈ (dir hx).val := ha.symm ▸ hd'
    rw [eq x _ hd, eq y _ hy']
    exact hg (dir hx) ⟨x.val, x.property, hd⟩ ⟨y.val, y.property, hy'⟩
  exact iff_of_false (fun h ↦ ha (Direction.eq (Direction.descendant hd h) hd'))
    fun h ↦ ha (hi (Direction.eq (Direction.descendant (mem hd) h) (mem hd')))

end TopologyByExample.DendriteArms
