/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorTree.TreeStage
public import TopologyByExample.Theorems.CantorTree.TreeRoot
public import TopologyByExample.Theorems.CantorTree.TreeSchedule

/-!
# Countable requests for bundle refinements and dense sets of pins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

attribute [local instance] cc td pe ne

namespace Growth

variable {R : Bundle}

/-- Combined request for a split and a pin over a basic window. -/
def Window (B : Bundle) (U : Set cantorSet) (t : Stage R) : Prop :=
  Split t.nodes B U ∧ ∃ x ∈ U, ∃ y : ℝ, (x.val, y) ∈ B.plane ∩ pins t.core

/-- Extending the transversal preserves compatibility. -/
theorem Compatible.mono {D E : Core} {A B : Bundle} (h : Compatible D A B)
    (he : D.points ⊆ E.points) : Compatible E A B := by
  rcases h with h | h | h | h
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  exact Or.inr (Or.inr (Or.inr (h.trans (pins_mono he))))

/-- Finite selections of the pins so far. -/
abbrev Choices (s : Stage R) := {F : Set (ℝ × ℝ) // F.Finite ∧ F ⊆ pins s.core}

instance (s : Stage R) : Countable (Choices s) :=
  (countable_ofPred_finite_subset (s.core.countable.image Subtype.val)).to_subtype

/-- Every construction stage generates countably many requirements on later stages. -/
def requests (s : Stage R) : Set (Stage R → Prop) :=
  range (fun p : s.nodes × countableBasis cantorSet ↦ Window p.1.val p.2.val) ∪
  range (fun p : s.nodes × Choices s × Choices s × ℕ ↦ fun t : Stage R ↦
    p.2.1.val ⊆ p.1.val.plane → Disjoint p.2.1.val p.2.2.1.val →
    Fork t.nodes p.1.val p.2.1.val p.2.2.1.val (1 / ((p.2.2.2 : ℝ) + 1)))

/-- Only countably many requests. -/
theorem countable_requests (s : Stage R) : (requests s).Countable := by
  let : Countable s.nodes := s.fin.countable.to_subtype
  let : Countable (countableBasis cantorSet) := (countable_countableBasis _).to_subtype
  exact (countable_range _).union (countable_range _)

/-- Every request is dense above its stage. -/
theorem dense_requests (s : Stage R) (p : Stage R → Prop) (hp : p ∈ requests s)
    (t : Stage R) (hst : s ≤ t) : ∃ u ≥ t, p u := by
  classical
  rcases hp with ⟨⟨B,U⟩, rfl⟩ | ⟨⟨B,F,H,n⟩, rfl⟩
  · have ho := isOpen_of_mem_countableBasis U.property
    have hn := nonempty_of_mem_countableBasis U.property
    obtain ⟨u, htu, hu⟩ := t.split (hst.2 B.property) ho hn
    obtain ⟨E, hE, he⟩ := B.val.add_pin u.core ho hn
    let v : Stage R := ⟨E, u.nodes, u.fin, u.sub,
      fun A ha C hc ↦ (u.ok A ha C hc).mono hE⟩
    exact ⟨v, htu.trans (show u ≤ v from ⟨hE, Subset.rfl⟩), hu, he⟩
  by_cases h : F.val ⊆ B.val.plane ∧ Disjoint F.val H.val
  · have hf := subset_inter h.1 (F.property.2.trans (pins_mono hst.1))
    obtain ⟨u, htu, hu⟩ := t.fork (hst.2 B.property) F.property.1 hf
      ((B.val.pin_inj t.core).mono hf) H.property.1 h.2
      (show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity)
    exact ⟨u, htu, fun _ _ ↦ hu⟩
  exact ⟨t, le_rfl, fun h1 h2 ↦ (h ⟨h1,h2⟩).elim⟩

/-- The countable transversal at the limit. -/
def limitCore {f : ℕ → Stage R} (hm : Monotone f) : Core where
  points := ⋃ n, (f n).core.points
  countable := countable_iUnion fun n ↦ (f n).core.countable
  dense := Dense.mono (subset_iUnion _ 0) (f 0).core.dense
  independent := by
    intro p hp q hq
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hq
    exact (f (max n m)).core.independent p ((hm (le_max_left n m)).1 hn)
      q ((hm (le_max_right n m)).1 hm')
  avoids := by
    intro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    exact (f n).core.avoids p hn

/-- Every finite set of limit pins is already available at a finite stage. -/
theorem pins_stage {f : ℕ → Stage R} (hm : Monotone f) {F : Set (ℝ × ℝ)}
    (hf : F.Finite) (h : F ⊆ pins (limitCore hm)) :
    ∃ n, F ⊆ pins (f n).core := by
  classical
  induction F, hf using Set.Finite.induction_on with
  | empty => exact ⟨0, empty_subset _⟩
  | @insert a s _ _ ih =>
    obtain ⟨n, hn⟩ := ih ((subset_insert _ _).trans h)
    obtain ⟨p, hp, rfl⟩ := h (mem_insert a s)
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hp
    exact ⟨max n m, insert_subset ⟨p, (hm (le_max_right n m)).1 hm', rfl⟩
      (hn.trans (pins_mono (hm (le_max_left n m)).1))⟩

end Growth
end TopologyByExample.MetricZFC
