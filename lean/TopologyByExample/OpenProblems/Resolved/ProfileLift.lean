/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePieces
import Mathlib.Tactic

/-!
# Adding a compact subgroup that captures a subsequence

Take the graph of countably many characters separating the ultrafilter
limit from successive compact pieces. Adjoin the cube on the old
coordinates, with zeros on all new ones. Every element still has a
new zero coordinate, while the ultrafilter limit has only ones there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProfileEscape

open SpecialAronszajn CountableStages

/-- The named generators are continuous, and the limit is excluded. -/
structure Sound (p : Ultrafilter ℕ) (P : Row) (C : Set B) : Prop where
  base (n : ℕ) : Sum.inl n ∈ C
  cont (b : B) : b ∈ C → Continuous (P b)
  avoid : Avoid p P C

/-- Preserve old coordinates and the representation of words within
a single compact subgroup. -/
structure Lifts (C : Set B) (P Q : Row) : Prop where
  coord (b : B) : b ∈ C → ∀ d, ∀ i : I, i.1 ∈ C → Q b d i = P b d i
  rel (w : Word) : Valid C w → ∀ b ∈ C, ∀ d, val P w = P b d → val Q w = Q b d

theorem Lifts.trans {C E : Set B} {P Q T : Row} (h : Lifts C P Q) (g : Lifts E Q T)
    (he : C ⊆ E) : Lifts C P T where
  coord b hb d i hi := (g.coord b (he hb) d i (he hi)).trans (h.coord b hb d i hi)
  rel w hw b hb d e := g.rel w (hw.mono he) b (he hb) d (h.rel w hw b hb d e)

theorem val_coord {C : Set B} {P Q : Row} {i : I}
    (h : ∀ b ∈ C, ∀ d, Q b d i = P b d i) {w : Word} (hw : Valid C w) :
    val Q w i = val P w i := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    obtain ⟨ha, ht⟩ := (valid_cons _ _ _).mp hw
    rw [val_cons, val_cons, Pi.add_apply, Pi.add_apply, h _ ha, ih ht]

theorem word_map {C : Set B} {P Q : Row} (f : A →ₗ[F] A)
    (h : ∀ b ∈ C, ∀ d, Q b d = f (P b d)) {w : Word} (hw : Valid C w) :
    val Q w = f (val P w) := by
  induction w with
  | nil => simp [val]
  | cons a w ih =>
    obtain ⟨ha, ht⟩ := (valid_cons _ _ _).mp hw
    rw [val_cons, val_cons, map_add, h _ ha, ih ht]

/-- Infinitely many terms belong to a single compact generator. -/
def Hit (x : ℕ → Word) (P : Row) (b : B) : Prop :=
  {n | ∃ d, val P (x n) = P b d}.Infinite

theorem Hit.lift {x : ℕ → Word} {P Q : Row} {b : B} {C : Set B}
    (h : Hit x P b) (hb : b ∈ C) (hx : ∀ n, Valid C (x n)) (hl : Lifts C P Q) :
    Hit x Q b := by
  apply h.mono
  rintro n ⟨d, he⟩
  exact ⟨d, hl.rel _ (hx n) b hb d he⟩

open Classical in
private theorem fill (i : Stage) :
    ∃ u : D →ₗ[F] A, Continuous u ∧ ∀ x, x ∈ LinearMap.range u ↔
      ∀ k : I, k.1 ∉ below i → x k = 0 := by
  let S : Set I := (below i) ×ˢ univ
  have hc : Countable S := ((countable_below i).prod countable_univ).to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  let φ (k : I) : D →ₗ[F] F := if h : k ∈ S then LinearMap.proj (e ⟨k, h⟩) else 0
  let u : D →ₗ[F] A := LinearMap.pi φ
  refine ⟨u, continuous_pi fun k ↦ ?_, fun x ↦ ⟨?_, ?_⟩⟩
  · change Continuous fun d ↦ φ k d
    unfold φ
    split
    · exact continuous_apply _
    exact continuous_const
  · rintro ⟨d, rfl⟩ k hk
    change φ k d = 0
    unfold φ
    rw [dite_eq_right (fun h ↦ hk h.1)]
    rfl
  intro hx
  let d : D := Function.extend e (fun k : S ↦ x k.val) 0
  refine ⟨d, funext fun k ↦ ?_⟩
  change φ k d = x k
  unfold φ
  by_cases h : k ∈ S
  · rw [dite_eq_left h]
    exact he.extend_apply (fun j : S ↦ x j.val) (0 : D) ⟨k, h⟩
  rw [dite_eq_right h, hx k (fun hk ↦ h ⟨hk, trivial⟩)]
  rfl

open Classical in
private def graph (i : Stage) (g : ℕ → A →ₗ[F] F) : A →ₗ[F] A :=
  LinearMap.pi (fun k ↦
    if k.1 ∈ below i then LinearMap.proj k
    else if k.1 = .inr i then g k.2 else 0)

private theorem graph_old (i : Stage) (g : ℕ → A →ₗ[F] F) (x : A) (k : I)
    (hk : k.1 ∈ below i) : graph i g x k = x k := by
  simp [graph, hk]

private theorem graph_new (i : Stage) (g : ℕ → A →ₗ[F] F) (x : A) (k : ℕ) :
    graph i g x (.inr i, k) = g k x := by
  simp [graph, inr_below]

theorem extend {p : Ultrafilter ℕ} {P : Row} {i : Stage} (hp : Sound p P (below i))
    (x : ℕ → Word) (hx : ∀ n, Valid (below i) (x n)) :
    ∃ Q : Row, Sound p Q (through i) ∧ Lifts (below i) P Q ∧ Hit x Q (.inr i) := by
  classical
  obtain ⟨g, hg, hz, hc, ht⟩ := simultaneous hp.cont hp.avoid x hx
  obtain ⟨u, hu, hr⟩ := fill i
  let Q : Row := fun b ↦ if b = .inr i then u else (graph i g).comp (P b)
  have new : Q (.inr i) = u := ite_eq_left rfl
  have old (b) (hb : b ∈ below i) : Q b = (graph i g).comp (P b) := by
    refine ite_eq_right ?_
    rintro rfl
    exact lt_irrefl _ (inr_below.mp hb)
  have he (w) (hw : Valid (below i) w) : val Q w = graph i g (val P w) :=
    word_map _ (fun b hb d ↦ by rw [old b hb]; rfl) hw
  refine ⟨Q, ⟨inl_through i, ?_, ?_⟩, ⟨?_, ?_⟩, ?_⟩
  · rw [through_eq]
    rintro b (rfl | hb)
    · rwa [new]
    rw [old b hb]
    refine continuous_pi fun k ↦ ?_
    change Continuous fun d ↦ graph i g (P b d) k
    by_cases hk : k.1 ∈ below i
    · simp_rw [graph_old _ _ _ _ hk]
      exact (continuous_apply _).comp (hp.cont b hb)
    simp only [graph, LinearMap.pi_apply, hk, ↓reduceIte]
    split
    · exact hc b hb _
    exact continuous_const
  · rw [through_eq]
    intro w hw
    obtain ⟨z, hz'⟩ := show ∃ z ∈ span Q (below i), ∃ d, val Q w = u d + z by
      have h : val Q w ∈ span Q (insert (.inr i) (below i)) := ⟨w, hw, rfl⟩
      rw [span_insert, new] at h
      obtain ⟨_, ⟨d, rfl⟩, z, hz', e⟩ := Submodule.mem_sup.mp h
      exact ⟨z, hz', d, e.symm⟩
    obtain ⟨⟨v, hv, rfl⟩, d, hd⟩ := hz'
    obtain ⟨k, hk⟩ := hz v hv
    have hu0 := (hr (u d)).mp ⟨d, rfl⟩ (.inr i, k) (by simp [inr_below])
    refine ⟨(.inr i, k), mem_insert _ _, ?_⟩
    filter_upwards [hg k] with n hn
    rw [term, old _ (inl_below i n), LinearMap.comp_apply, graph_new, hd, Pi.add_apply,
      hu0, he _ hv, graph_new, hk, zero_add]
    exact hn.symm ▸ one_ne_zero
  · intro b hb d k hk
    rw [old b hb, LinearMap.comp_apply, graph_old _ _ _ _ hk]
  · intro w hw b hb d e
    rw [he _ hw, old b hb, LinearMap.comp_apply, e]
  apply ht.mono
  intro n hn
  rw [mem_ofPred_eq, he _ (hx n), new]
  suffices h : graph i g (val P (x n)) ∈ LinearMap.range u from
    h.imp fun _ hh ↦ hh.symm
  rw [hr]
  intro k hk
  simp only [graph, LinearMap.pi_apply, hk, ↓reduceIte]
  split
  · exact hn _
  rfl

end TopologyByExample.OpenProblems.Resolved.ProfileEscape
