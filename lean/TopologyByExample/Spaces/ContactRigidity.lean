/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactGraph
import all TopologyByExample.Spaces.IncidenceActions
import all TopologyByExample.Theorems.IncidenceAxesRigidity
import all TopologyByExample.Theorems.IncidenceNeighbours

/-!
# Automorphisms and connectedness of the contact graph

The leaves are characterized by the property that their neighbors form a clique.
Each leaf determines its corresponding point. The induced point permutation respects
the incidence blocks, so the original incidence space determines the automorphism.

Any two points can be joined through a third point sharing a block with each of them.
Thus a predicate constant across edges is constant on the whole graph.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

public section

open Set

namespace TopologyByExample.Spaces.ContactGraph

open V

variable {M : Incidence.Model} {A : Type}

private def CliqueAt (x : V M A) : Prop :=
  ∀ y z, Touch x y → Touch x z → Touch y z

private theorem clique_leaf (x : M.G) : CliqueAt (leaf x : V M A) := by
  intro y z hy hz
  cases y <;> cases z <;> simp_all [Touch]

private theorem leaf_of_clique {v : V M A} (hv : CliqueAt v) :
    ∃ x, v = leaf x := by
  cases v with
  | leaf x => exact ⟨x, rfl⟩
  | pt x =>
    obtain ⟨s, hs⟩ := M.labels.infinite.nonempty
    have h : Touch (pt x : V M A) (block (x * s⁻¹)) := by
      simpa [Touch, mul_assoc] using hs
    exact False.elim (hv (leaf x) _ rfl h)
  | block i =>
    obtain ⟨s, hs, t, ht, hne⟩ := M.labels.infinite.nontrivial
    have h₁ : Touch (block i : V M A) (pt (i * s)) := by simpa [Touch] using hs
    have h₂ : Touch (block i : V M A) (pt (i * t)) := by simpa [Touch] using ht
    have he : i * s = i * t := hv _ _ h₁ h₂
    exact (hne (mul_left_cancel he)).elim
  | apex _ =>
    exact False.elim (hv (leaf 1) (block 1) trivial trivial)

private theorem inverse_touch (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (x y : V M A) :
    Touch (e.symm x) (e.symm y) ↔ Touch x y := by
  simpa using (h (e.symm x) (e.symm y)).symm

private theorem map_leaf (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (x : M.G) :
    ∃ y, e (leaf x) = leaf y := by
  apply leaf_of_clique
  intro u v
  obtain ⟨y, rfl⟩ := e.surjective u
  obtain ⟨z, rfl⟩ := e.surjective v
  exact fun hy hz ↦ (h y z).mpr (clique_leaf x y z ((h _ _).mp hy) ((h _ _).mp hz))

private theorem map_pair (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (x : M.G) :
    ∃ y, e (pt x) = pt y ∧ e (leaf x) = leaf y := by
  obtain ⟨y, hy⟩ := map_leaf e h x
  refine ⟨y, ?_, hy⟩
  have ht : Touch (e (pt x)) (leaf y) := by
    rw [← hy]
    exact (h (pt x) (leaf x)).mpr rfl
  have hn : e (pt x) ≠ leaf y :=
    fun he ↦ by cases e.injective (he.trans hy.symm)
  obtain ⟨z, hz⟩ := exists_ne x
  have hm : ¬ Touch (e (pt x)) (e (leaf z)) := fun hu ↦ hz.symm ((h _ _).mp hu)
  revert ht hn hm
  cases e (pt x) with
  | pt w => exact fun hw _ _ ↦ congrArg V.pt (show w = y from hw)
  | block _ => exact fun hw _ _ ↦ False.elim hw
  | leaf w => exact fun hw ne _ ↦ (ne (congrArg V.leaf (show w = y from hw))).elim
  | apex _ => exact fun _ _ no ↦ (no (by cases e (leaf z) <;> trivial)).elim

private theorem map_block (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) (i : M.G) :
    ∃ j, e (block i) = block j := by
  have hn (x : M.G) : ¬ Touch (e (block i)) (leaf x) := by
    obtain ⟨y, hy⟩ := map_leaf e.symm (inverse_touch e h) x
    intro ht
    rw [← e.apply_symm_apply (leaf x), hy] at ht
    exact (h (block i) (leaf y)).mp ht
  revert hn
  cases e (block i) with
  | pt x => exact fun no ↦ (no x rfl).elim
  | block j => exact fun _ ↦ ⟨j, rfl⟩
  | leaf x => exact fun no ↦ (no x rfl).elim
  | apex _ => exact fun no ↦ (no 1 trivial).elim

private def vertex (x : M.X) : V M A := pt x.val

private theorem vertex_inj : Function.Injective (vertex : M.X → V M A) :=
  fun _ _ he ↦ Incidence.Point.ext (V.pt.inj he)

private theorem maps_points (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) :
    MapsTo e (range vertex) (range vertex) := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨y, hy, _⟩ := map_pair e h x.val
  exact ⟨⟨y⟩, hy.symm⟩

private theorem maps_blocks (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) {f : M.X ≃ M.X}
    (hf : ∀ x, e (vertex x) = vertex (f x)) (i : M.G) :
    ∃ j, MapsTo f (Incidence.block M.S i) (Incidence.block M.S j) := by
  obtain ⟨j, hj⟩ := map_block e h i
  refine ⟨j, fun x hx ↦ ?_⟩
  have ht := (h (vertex x) (block i)).mpr hx
  rw [hf, hj] at ht
  exact ht

private theorem point_shift (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) :
    ∃ g : M.G, ∀ x : M.G, e (pt x) = pt (g * x) := by
  have hi := inverse_touch e h
  obtain ⟨f, hf⟩ := Incidence.Axes.line_equiv
    (vertex_inj (M := M) (A := A)) (vertex_inj (M := M) (A := A)) e
    (maps_points e h) (maps_points e.symm hi)
  have hk (x : M.X) : e.symm (vertex x) = vertex (f.symm x) := by
    apply e.injective
    rw [e.apply_symm_apply, hf, f.apply_symm_apply]
  have hu := maps_blocks e h (f := f) hf
  have hv := maps_blocks e.symm hi (f := f.symm) hk
  let F : M.X ≃ₜ M.X :=
    ⟨f, Incidence.Axes.block_continuous f hu hv, Incidence.Axes.block_continuous f.symm hv hu⟩
  obtain ⟨g, hg⟩ := Incidence.shift_form M.sharp F
  exact ⟨g, fun x ↦ (hf ⟨x⟩).trans (congrArg V.pt (hg ⟨x⟩))⟩

private theorem apex_of_universal {x : V M A} (h : ∀ y, Touch x y) :
    ∃ a, x = apex a := by
  cases x with
  | pt x =>
    obtain ⟨y, hy⟩ := exists_ne x
    exact (hy.symm (h (pt y))).elim
  | block _ => exact False.elim (h (leaf 1))
  | leaf _ => exact False.elim (h (block 1))
  | apex a => exact ⟨a, rfl⟩

/-- Every contact-preserving permutation is a left translation. -/
theorem rigid [Subsingleton A] (e : V M A ≃ V M A)
    (h : ∀ x y, Touch (e x) (e y) ↔ Touch x y) :
    ∃ g : M.G, ∀ x, e x = shift g x := by
  obtain ⟨g, hg⟩ := point_shift e h
  refine ⟨g, ?_⟩
  intro v
  cases v with
  | pt x => exact hg x
  | leaf x =>
    obtain ⟨y, hy, hl⟩ := map_pair e h x
    exact hl.trans (congrArg V.leaf (V.pt.inj (hy.symm.trans (hg x))))
  | block i =>
    obtain ⟨j, hj⟩ := map_block e h i
    have he : Incidence.block M.S j = Incidence.block M.S (g * i) := by
      ext x
      have ht := h (pt (g⁻¹ * x.val)) (block i)
      rw [hg, mul_inv_cancel_left, hj] at ht
      change j⁻¹ * x.val ∈ M.S ↔ (g * i)⁻¹ * x.val ∈ M.S
      change j⁻¹ * x.val ∈ M.S ↔ i⁻¹ * (g⁻¹ * x.val) ∈ M.S at ht
      simpa only [mul_inv_rev, mul_assoc] using ht
    exact hj.trans (congrArg V.block (Incidence.block_injective M.labels M.fc he))
  | apex a =>
    have ha (y : V M A) : Touch (e (apex a)) y := by
      obtain ⟨z, rfl⟩ := e.surjective y
      exact (h (apex a) z).mpr (by cases z <;> trivial)
    obtain ⟨b, hb⟩ := apex_of_universal ha
    exact hb.trans (congrArg V.apex (Subsingleton.elim b a))

/-- A predicate agreeing at touching vertices is constant on the contact graph. -/
theorem constant_of_touch {P : V M A → Prop}
    (h : ∀ x y, Touch x y → (P x ↔ P y)) (x y : V M A) : P x ↔ P y := by
  have pts (u v : M.X) : P (pt u.val) ↔ P (pt v.val) := by
    let bad (p : M.X) :=
      {q : M.X | ¬ ∃ i, p ∈ Incidence.block M.S i ∧ q ∈ Incidence.block M.S i}
    have hf (p : M.X) : (bad p).Finite := M.exceptional p
    obtain ⟨w, hw⟩ := ((hf u).union (hf v)).exists_notMem
    have step (p : M.X) (hp : w ∉ bad p) : P (pt p.val) ↔ P (pt w.val) := by
      change ¬¬ ∃ i, p ∈ Incidence.block M.S i ∧ w ∈ Incidence.block M.S i at hp
      obtain ⟨i, hi, hj⟩ := not_not.mp hp
      exact (h (pt p.val) (block i) hi).trans (h (block i) (pt w.val) hj)
    exact (step u (fun hu ↦ hw (Or.inl hu))).trans (step v (fun hv ↦ hw (Or.inr hv))).symm
  have to_one (z : V M A) : P z ↔ P (pt 1) := by
    cases z with
    | pt a => exact pts ⟨a⟩ ⟨1⟩
    | block i =>
      obtain ⟨s, hs⟩ := M.labels.infinite.nonempty
      have ht : Touch (block i : V M A) (pt (i * s)) := by simpa [Touch] using hs
      exact (h _ _ ht).trans (pts ⟨i * s⟩ ⟨1⟩)
    | leaf a => exact (h (leaf a) (pt a) rfl).trans (pts ⟨a⟩ ⟨1⟩)
    | apex a => exact h (apex a) (pt 1) trivial
  exact (to_one x).trans (to_one y).symm

end TopologyByExample.Spaces.ContactGraph
