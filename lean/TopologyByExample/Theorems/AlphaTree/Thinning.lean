/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Construction
import all TopologyByExample.Theorems.AlphaProperties
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Thinning the tree to have distinct labels

There are countably many requests for a fresh successor. First choose
distinct labels for these requests, then follow the resulting subtree.
The argument allows repetitions in the original enumeration of the support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter TopologicalSpace

namespace TopologyByExample.Alpha.Obstruction

open Games

variable {X P : Type*} {f : ℕ → X} {B : P → Set X}

private theorem successors (T : Scheme f B) (hf : ∀ v n, T.label (v, n) ∉ f '' Iic n) :
    ∃ r : List ℕ → ℕ → ℕ, (∀ v n, n ≤ r v n) ∧
      Injective (fun e : Edge ↦ T.label (e.1, r e.1 e.2)) := by
  let S (e : Edge) := (fun n ↦ T.label (e.1, n)) '' Ici e.2
  have hi (e : Edge) : (S e).Infinite := by
    intro h
    have hev : ∀ᶠ k in atTop, ∀ z ∈ S e, z ∈ f '' Iic k := by
      refine (eventually_all_finite h).mpr ?_
      rintro _ ⟨m, -, rfl⟩
      exact (eventually_ge_atTop (T.index (e.1, m))).mono fun k hk ↦ ⟨_, hk, rfl⟩
    obtain ⟨k, hk, he⟩ := (hev.and (eventually_ge_atTop e.2)).exists
    exact hf _ _ (hk _ ⟨k, he, rfl⟩)
  obtain ⟨b⟩ : Nonempty (Edge ≃ ℕ) := nonempty_equiv_of_countable
  obtain ⟨g, hg, hm⟩ := choose_distinct (S ∘ b.symm) (fun _ ↦ hi _)
  have ht (e : Edge) : g (b e) ∈ S e := by
    simpa only [comp_apply, Equiv.symm_apply_apply] using hm (b e)
  choose r hr he using ht
  refine ⟨fun v n ↦ r (v, n), fun v n ↦ hr (v, n), ?_⟩
  exact fun a b' h ↦ b.injective (hg ((he a).symm.trans (h.trans (he b'))))

private def renumber (r : List ℕ → ℕ → ℕ) : List ℕ → List ℕ
  | [] => []
  | n :: v => r (renumber r v) n :: renumber r v

private theorem renumber_injective {r : List ℕ → ℕ → ℕ}
    (hi : ∀ v, Injective (r v)) : Injective (renumber r) := by
  intro v w
  induction v generalizing w with
  | nil =>
    cases w with
    | nil => exact fun _ ↦ rfl
    | cons m w => exact fun h ↦ (List.cons_ne_nil _ _ h.symm).elim
  | cons n v ih =>
    cases w with
    | nil => exact fun h ↦ (List.cons_ne_nil _ _ h).elim
    | cons m w =>
      intro h
      obtain ⟨h₁, h₂⟩ := List.cons.inj h
      cases ih h₂
      rw [hi _ h₁]

/-- Thin every row, keeping both tree conditions. -/
theorem Scheme.thin (T : Scheme f B) (hf : ∀ v n, T.label (v, n) ∉ f '' Iic n) :
    ∃ U : Scheme f B, Injective U.label := by
  obtain ⟨r, hr, hi⟩ := successors T hf
  have hs : ∀ v, Injective (r v) := by
    intro v n m h
    exact congr_arg Prod.snd (hi (a₁ := (v, n)) (a₂ := (v, m))
      (congr_arg (fun i ↦ T.label (v, i)) h))
  let e := renumber r
  let ι (a : Edge) := (e a.1, r (e a.1) a.2)
  have avoid (v) (p) : ∀ᶠ n in atTop, Disjoint (T.region (e (n :: v))) (B p) :=
    (tendsto_atTop_mono (hr (e v)) tendsto_id).eventually (T.avoid (e v) p)
  have branch (a : ℕ → ℕ) : ∃ p, ∀ n, T.label (ι (past a n, a n)) ∈ B p := by
    let b (n) := r (e (past a n)) (a n)
    have hb (n) : past b n = e (past a n) := by
      induction n with
      | zero => rfl
      | succ n ih => rw [past, ih]; rfl
    obtain ⟨p, hp⟩ := T.branch b
    refine ⟨p, fun n ↦ ?_⟩
    rw [← show (past b n, b n) = ι (past a n, a n) by rw [hb]]
    exact hp n
  refine ⟨⟨T.region ∘ e, T.index ∘ ι, fun v n ↦ T.sub (e v) (r (e v) n),
    fun v n ↦ T.mem (e v) (r (e v) n), avoid, branch⟩, ?_⟩
  rintro ⟨v, n⟩ ⟨w, m⟩ h
  have he : (e v, n) = (e w, m) := hi h
  obtain ⟨hv, hn⟩ := Prod.mk.inj he
  exact Prod.ext (renumber_injective hs hv) hn

/-- A Polish parametrization with open membership produces a tree of
distinct points when α₄ holds but countable control fails. -/
theorem obstruction [TopologicalSpace X] [TopologicalSpace P] [PolishSpace P] {x : X}
    (h : SelectsOn .four x (range f)) (hb : TestedBy x (range f) B)
    (ho : ∀ z ∈ range f, IsOpen {p | z ∈ B p}) (hn : ¬ CountablyTested x (range f)) :
    ∃ T : Scheme f B, Injective T.label := by
  let := upgradeIsCompletelyMetrizable P
  obtain ⟨T, ht⟩ := construct h hb ho hn
  exact T.thin ht

end TopologyByExample.Alpha.Obstruction
