/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedGraphRoutes

/-!
# The fixed point property after marking all vertices

An analysis of the avoiding-walk criterion gives a test by connectivity
and bridges. Loops are irrelevant to the test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.MarkedGraph

open CWComplexes FinGraph

variable {G : FinGraph}

/-- Connectivity and the bridge condition on every nonloop edge. -/
def TreeModuloLoops (G : FinGraph) : Prop :=
  (∀ x y, G.GraphReach Finset.univ x y) ∧
    ∀ e, G.GraphReach (Finset.univ.erase e) (G.src e) (G.tgt e) → G.src e = G.tgt e

private theorem avoiding_of_disconnected {a b : G.V} (h : ¬ G.GraphReach Finset.univ a b) :
    ∃ f, AvoidsEdges G f := by
  classical
  let f (x : G.V) := if G.GraphReach Finset.univ a x then b else a
  refine ⟨f, fun x ↦ ?_, fun e ↦ ?_⟩
  · unfold f
    split
    · exact fun he ↦ h (he.symm ▸ ‹G.GraphReach Finset.univ a x›)
    · rintro rfl
      exact ‹¬ G.GraphReach Finset.univ a a› Relation.ReflTransGen.refl
  have he : G.GraphReach Finset.univ a (G.src e) ↔ G.GraphReach Finset.univ a (G.tgt e) :=
    ⟨fun h ↦ h.tail ⟨e, Finset.mem_univ _, Or.inl ⟨rfl, rfl⟩⟩,
      fun h ↦ h.tail ⟨e, Finset.mem_univ _, Or.inr ⟨rfl, rfl⟩⟩⟩
  have : f (G.src e) = f (G.tgt e) := by simp only [f, he]
  rw [this]
  exact Relation.ReflTransGen.refl

private theorem avoiding_of_cycle (e : G.E)
    (h : G.GraphReach (Finset.univ.erase e) (G.src e) (G.tgt e)) (hne : G.src e ≠ G.tgt e) :
    ∃ f, AvoidsEdges G f := by
  let f (x : G.V) := if x = G.src e then G.tgt e else G.src e
  refine ⟨f, fun x ↦ ?_, fun d ↦ ?_⟩
  · unfold f
    split <;> grind
  have hd : G.GraphReach (Finset.univ.erase d) (G.src e) (G.tgt e) := by
    by_cases he : e = d
    · exact he ▸ h
    exact Relation.ReflTransGen.single ⟨e, Finset.mem_erase.mpr ⟨he, Finset.mem_univ _⟩,
      Or.inl ⟨rfl, rfl⟩⟩
  unfold f
  split <;> split
  · exact Relation.ReflTransGen.refl
  · exact graphReach_symm hd
  · exact hd
  exact Relation.ReflTransGen.refl

/-- A walk to another vertex admits a first step that need never be retraced. -/
private theorem first_step {x z : G.V} (h : G.GraphReach Finset.univ x z) :
    x = z ∨ ∃ d y, Incident G d x ∧ Incident G d y ∧ x ≠ y ∧
      G.GraphReach (Finset.univ.erase d) y z := by
  induction h with
  | refl => exact Or.inl rfl
  | @tail w z _ step ih =>
    by_cases hx : x = z
    · exact Or.inl hx
    obtain ⟨c, hc, he⟩ := step
    right
    rcases ih with rfl | ⟨d, y, hdx, hdy, hne, hr⟩
    · exact ⟨c, z, by unfold Incident; grind, by unfold Incident; grind,
        hx, Relation.ReflTransGen.refl⟩
    refine ⟨d, y, hdx, hdy, hne, ?_⟩
    by_cases hcd : c = d
    · have : z = y := by unfold Incident at *; grind
      rw [this]
      exact Relation.ReflTransGen.refl
    exact hr.tail ⟨c, Finset.mem_erase.mpr ⟨hcd, hc⟩, he⟩

private def part (G : FinGraph) (d : G.E) (y : G.V) : Set G.V :=
  {z | G.GraphReach (Finset.univ.erase d) y z}

private theorem toward_image (ht : TreeModuloLoops G) {f : G.V → G.V} (hf : AvoidsEdges G f)
    (x : G.V) :
    ∃ d y, Incident G d y ∧ x ∉ part G d y ∧ f x ∈ part G d y ∧ f y ∈ part G d y := by
  rcases first_step (ht.1 x (f x)) with he | ⟨d, y, hdx, hdy, hne, hr⟩
  · exact (hf.1 x he.symm).elim
  have hcases : (G.src d = x ∧ G.tgt d = y) ∨ (G.src d = y ∧ G.tgt d = x) := by
    unfold Incident at *
    grind
  refine ⟨d, y, hdy, ?_, hr, Relation.ReflTransGen.trans hr ?_⟩
  · intro hx
    have hsame : G.src d = G.tgt d := by
      apply ht.2
      rcases hcases with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ <;> rw [h₁, h₂]
      · exact graphReach_symm hx
      exact hx
    grind
  have h := hf.2 d
  rcases hcases with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ <;> rw [h₁, h₂] at h
  · exact h
  exact graphReach_symm h

/-- A walk in a part missing an endpoint of an edge never uses that edge. -/
private theorem misses_edge {d e : G.E} {x y z : G.V} (he : Incident G e x)
    (hx : x ∉ part G d y) (hz : z ∈ part G d y) : z ∈ part G e y := by
  change G.GraphReach _ _ _ at hz ⊢
  induction hz with
  | refl => exact Relation.ReflTransGen.refl
  | @tail w v hw step ih =>
    have hv : v ∈ part G d y := hw.tail step
    obtain ⟨c, _, hc⟩ := step
    have hce : c ≠ e := by
      have hm : w ∈ part G d y := hw
      unfold Incident at he
      grind
    exact ih.tail ⟨c, Finset.mem_erase.mpr ⟨hce, Finset.mem_univ _⟩, hc⟩

/-- In a tree with arbitrary loops, a fixed-point-free vertex prescription
cannot meet the avoiding-walk criterion. -/
theorem not_avoidsEdges [Nonempty G.V] (ht : TreeModuloLoops G) {f : G.V → G.V}
    (hf : AvoidsEdges G f) : False := by
  classical
  let Good (n : ℕ) := ∃ e x, Incident G e x ∧ f x ∈ part G e x ∧ (part G e x).ncard = n
  have h : ∃ n, Good n := by
    obtain ⟨d, y, hd, _, _, hy⟩ := toward_image ht hf (Classical.arbitrary _)
    exact ⟨_, d, y, hd, hy, rfl⟩
  obtain ⟨e, x, he, hfx, hcard⟩ := Nat.find_spec h
  obtain ⟨d, y, hd, hx, hxy, hy⟩ := toward_image ht hf x
  have hss : part G d y ⊂ part G e x := by
    have hfy : f x ∈ part G e y := misses_edge he hx hxy
    refine ⟨fun z hz ↦ ?_, fun hh ↦ hx (hh Relation.ReflTransGen.refl)⟩
    exact Relation.ReflTransGen.trans hfx
      (Relation.ReflTransGen.trans (graphReach_symm hfy) (misses_edge he hx hz))
  have hlt := ncard_lt_ncard hss
  rw [hcard] at hlt
  exact Nat.find_min h hlt ⟨d, y, hd, hy, rfl⟩

/-- **Fully marked graph theorem.** On a nonempty finite graph without isolated
vertices the fully marked space has FPP exactly when deleting loops leaves a tree. -/
theorem fixedPointProperty_iff_tree [Nonempty G.V] (h : NoIsolates G) :
    FixedPointProperty (Full G) ↔ TreeModuloLoops G := by
  rw [fixedPointProperty_iff h]
  refine ⟨fun hn ↦ ⟨fun a b ↦ by_contra fun hab ↦ hn (avoiding_of_disconnected hab),
    fun e he ↦ by_contra fun hne ↦ hn (avoiding_of_cycle e he hne)⟩, ?_⟩
  rintro ht ⟨f, hf⟩
  exact not_avoidsEdges ht hf

/-- Filtering out loops from any set of allowed edges preserves reachability. -/
theorem reach_nonloops (S : Finset G.E) (x y : G.V) :
    G.GraphReach (S.filter fun e ↦ G.src e ≠ G.tgt e) x y ↔ G.GraphReach S x y := by
  refine ⟨graphReach_mono (Finset.filter_subset _ _), fun h ↦ ?_⟩
  induction h with
  | refl => exact Relation.ReflTransGen.refl
  | @tail a b _ step ih =>
    obtain ⟨d, hd, he⟩ := step
    by_cases hl : G.src d = G.tgt d
    · have hab : a = b := by grind
      exact hab ▸ ih
    exact ih.tail ⟨d, Finset.mem_filter.mpr ⟨hd, hl⟩, he⟩

/-- The same fixed point test entirely within the graph of nonloop edges. -/
theorem fixedPointProperty_iff_delete_loops [Nonempty G.V] (h : NoIsolates G) :
    FixedPointProperty (Full G) ↔
      let S := Finset.univ.filter (fun e ↦ G.src e ≠ G.tgt e)
      (∀ x y, G.GraphReach S x y) ∧
        ∀ e ∈ S, ¬ G.GraphReach (S.erase e) (G.src e) (G.tgt e) := by
  rw [fixedPointProperty_iff_tree h]
  dsimp only
  have he (e : G.E) :
      (Finset.univ.filter (fun d ↦ G.src d ≠ G.tgt d)).erase e =
        (Finset.univ.erase e).filter (fun d ↦ G.src d ≠ G.tgt d) := by
    ext d
    simp
  simp only [he, reach_nonloops, Finset.mem_filter, Finset.mem_univ, true_and, TreeModuloLoops]
  exact and_congr_right fun _ ↦ ⟨fun hb e hn hr ↦ hn (hb e hr),
    fun hb e hr ↦ by_contra fun hn ↦ hb e hn hr⟩

end TopologyByExample.MarkedGraph
