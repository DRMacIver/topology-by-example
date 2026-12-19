/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PPointStep
public import TopologyByExample.Forcing.Internal.Reachability
public import TopologyByExample.Forcing.Internal.Selector

/-!
# Paths of Miller conditions

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPPoint

/-- An internal family reached from one condition, with at most one
step at a given child index of each stem. -/
structure Family (M : Set ZFSet.{u}) [TransitiveModel M] (T C : ZFSet.{u})
    (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  internal : C ∈ M
  root : T ∈ C
  tree : ∀ ⦃R⦄, R ∈ C → IsMillerTree M R
  parent : ∀ ⦃R⦄, R ∈ C → R = T ∨ ∃ P ∈ C, ∃ k ∈ ZFSet.omega, E P k R
  step : ∀ ⦃R k S⦄, E R k S → Step R k S
  det : ∀ ⦃R k S V⦄, E R k S → E R k V → S = V

/-- A path inside C, oriented from weaker to stronger. -/
inductive Route (C : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :
    ZFSet.{u} → ZFSet.{u} → Prop where
  | nil {R} (hr : R ∈ C) : Route C E R R
  | cons {R k S V} (hr : R ∈ C) (hk : k ∈ ZFSet.omega)
      (he : E R k S) (tail : Route C E S V) : Route C E R V

variable {R S T C V W k r s v w : ZFSet.{u}}
  {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

theorem Route.start (p : Route C E R S) : R ∈ C := by cases p <;> assumption

theorem Route.finish (p : Route C E R S) : S ∈ C := by induction p <;> assumption

theorem Route.snoc_step (p : Route C E R S) (hk : k ∈ ZFSet.omega)
    (he : E S k V) (hv : V ∈ C) : Route C E R V := by
  induction p with
  | nil hr => exact .cons hr hk he (.nil hv)
  | cons hr hj h _ ih => exact .cons hr hj h (ih he)

namespace Family

variable (h : Family M T C E)

include h

theorem below (p : Route C E R S) : S ⊆ R := by
  induction p with
  | nil => exact fun _ hx ↦ hx
  | cons _ _ e _ ih => exact fun _ hx ↦ (h.step e).1 (ih hx)

theorem path (hr : R ∈ C) : Route C E T R := by
  obtain ⟨r, hs⟩ := (h.tree hr).exists_stem
  generalize hn : dom r = n
  induction n using ZFSet.inductionOn generalizing R r with
  | h n ih =>
    rcases h.parent hr with rfl | ⟨P, hp, k, hk, he⟩
    · exact .nil h.root
    obtain ⟨p, hsp⟩ := (h.tree hp).exists_stem
    have hd := (h.step he).longer (h.tree hp) (h.tree hr) hsp hs
    exact (ih (dom p) (hn ▸ hd) hp p hsp rfl).snoc_step hk he hr

/-- Two paths from a common root either extend one another, or diverge
at different immediate successors of the stem of a common state. -/
theorem compare (p : Route C E R V) (q : Route C E R W)
    (hv : IsMillerStem V v) (hw : IsMillerStem W w) :
    Route C E V W ∨ Route C E W V ∨
      ∃ S ∈ C, ∃ s, IsMillerStem S s ∧ ∃ i j, i ≠ j ∧ snoc s i ⊆ v ∧ snoc s j ⊆ w := by
  induction p with
  | nil => exact .inl q
  | @cons R k P V hr hk he tail ih =>
    cases q with
    | nil => exact .inr (.inl (.cons hr hk he tail))
    | @cons _ j Q _ _ _ he' rest =>
      by_cases heq : k = j
      · subst j
        obtain rfl := h.det he he'
        exact ih rest hv
      obtain ⟨r, hs⟩ := (h.tree hr).exists_stem
      obtain ⟨a, ha⟩ := (h.tree tail.start).exists_stem
      obtain ⟨b, hb⟩ := (h.tree rest.start).exists_stem
      have h1 := (h.step he).child (h.tree hr) (h.tree tail.start) hs ha
      have h2 := (h.step he').child (h.tree hr) (h.tree rest.start) hs hb
      have h3 := hv.subset_of_tree_subset (h.tree tail.start).2.1 (h.below tail) ha
      have h4 := hw.subset_of_tree_subset (h.tree rest.start).2.1 (h.below rest) hb
      exact .inr (.inr ⟨R, hr, r, hs, k, j, heq, fun _ hx ↦ h3 (h1 hx),
        fun _ hx ↦ h4 (h2 hx)⟩)

theorem path_eq (p : Route C E R V) (hr : IsMillerStem R r)
    (hv : IsMillerStem V v) (hs : v ⊆ r) : R = V := by
  cases p with
  | nil => rfl
  | cons hr' _ he tail =>
    obtain ⟨a, ha⟩ := (h.tree tail.start).exists_stem
    have hd := (h.step he).longer (h.tree hr') (h.tree tail.start) hr ha
    have h1 := hv.subset_of_tree_subset (h.tree tail.start).2.1 (h.below tail) ha
    exact (ZFSet.mem_irrefl (dom r) (finSeqs_subset_dom_of_subset hs
      (finSeqs_subset_dom_of_subset h1 hd))).elim

theorem follows (hv : V ∈ C) (hw : W ∈ C)
    (hv' : IsMillerStem V v) (hw' : IsMillerStem W w) (hvw : v ⊆ w) : Route C E V W := by
  rcases h.compare (h.path hv) (h.path hw) hv' hw' with p | p | ⟨_, -, s, -, i, j, hn, hi, hj⟩
  · exact p
  · exact h.path_eq p hw' hv' hvw ▸ Route.nil hw
  exact (hn (snoc_index_eq_of_subset ((h.tree hw).2.1 hw'.1) (fun _ hx ↦ hvw (hi hx)) hj)).elim

/-- Distinct reachable states have distinct stems. -/
theorem unique (hv : V ∈ C) (hw : W ∈ C)
    (hv' : IsMillerStem V v) (hw' : IsMillerStem W v) : V = W :=
  h.path_eq (h.follows hv hw hv' hw' (fun _ hx ↦ hx)) hv' hw' (fun _ hx ↦ hx)

/-- The stem map embeds the reachable states into the finite sequences. -/
theorem countable : IsCountableIn M C := by
  have hd : Definable2 M IsMillerStem := DefinablePred.millerStem 0 1
  have hf : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem omega_mem
  have he : ∀ V ∈ C, ∃ v ∈ finSeqs ZFSet.omega, IsMillerStem V v := by
    intro V hv
    obtain ⟨v, hs⟩ := (h.tree hv).exists_stem
    exact ⟨v, (h.tree hv).2.1 hs.1, hs⟩
  obtain ⟨f, hm, hF, hs⟩ := exists_selector_of_definable h.internal hf hd he
  refine isCountableIn_of_hasInjectionIn h.internal hf ⟨f, hm, hF, ?_⟩
    isCountableIn_finSeqs_omega
  intro V hv W hw x _ hx hy
  have h1 := hs V hv
  have h2 := hs W hw
  rw [apply_eq_of_mem (isFunction_of_isFunc hF) hx] at h1
  rw [apply_eq_of_mem (isFunction_of_isFunc hF) hy] at h2
  exact h.unique hv hw h1 h2

end Family

end MillerPPoint

end TopologyByExample.Forcing
