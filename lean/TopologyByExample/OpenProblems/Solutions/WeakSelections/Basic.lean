/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions

/-!
# Tournaments from continuous weak selections

A weak selection `f` on `X` decides every pair of points: `f (x, y) = x` says that `x` is chosen
from `{x, y}`. We work with the relation `R x y :↔ f (x, y) = x` abstractly. It is a
*tournament* (`IsTourn`): total and antisymmetric, but in general not transitive. When `f` is
continuous on `X × X` and `X` is Hausdorff, it has the *separation property* `Sep`: if `R s t`
and `s ≠ t`, then `s` and `t` have neighbourhoods `G` and `H` with `R g h` and `g ≠ h` for all
`g ∈ G` and `h ∈ H`. Everything later is proved for an abstract tournament with the separation
property, so that the order-reversed relation `flip R` can be used for the dual statements.

Consequences recorded here: the graph of `R` is closed; the closed rays `{y | R y x}` and
`{y | R x y}` are closed; the open rays are open (this is Gutev and Nogura's observation that the
selection topology is coarser than the topology of `X`, *Selections and order-like relations*,
Appl. Gen. Topol. 2 (2001), Thm 3.5, as quoted by Motooka, *Weak selections and countable
compactness*, Topology Proc. 53 (2019), Thm 2.2; Gutev and Nogura's paper was not consulted);
and, for `R c a` with `c ≠ a`, the point `a` has a neighbourhood whose closure lies in the open
ray above `c`. The proofs are short and were written directly for this file.

The separation property is the condition under which `TbeOp0906/Selection.lean`
(`hasWeakSelection_of_tournament`) builds a continuous weak selection from a relation on pairs;
`sep_of_selection` below is the converse direction on Hausdorff spaces. The two files use
opposite conventions for which point a relation marks as chosen.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

open TopologyByExample.OpenProblems

variable {X : Type*} [TopologicalSpace X]

/-- A *tournament* on `X`: a total antisymmetric relation (`R x y` reads "`x` is chosen from
`{x, y}`"). -/
structure IsTourn (R : X → X → Prop) : Prop where
  /-- Any two points are comparable. -/
  total : ∀ x y, R x y ∨ R y x
  /-- Antisymmetry. -/
  antisymm : ∀ x y, R x y → R y x → x = y

/-- The *separation property* of a relation: whenever `R s t` with `s ≠ t`, there are
neighbourhoods `G` of `s` and `H` of `t` with `R g h` and `g ≠ h` for all `g ∈ G`, `h ∈ H`. -/
def Sep (R : X → X → Prop) : Prop :=
  ∀ s t, R s t → s ≠ t → ∃ G ∈ 𝓝 s, ∃ H ∈ 𝓝 t, ∀ g ∈ G, ∀ h ∈ H, R g h ∧ g ≠ h

omit [TopologicalSpace X] in
/-- The reversed relation of a tournament is a tournament. -/
theorem IsTourn.flip {R : X → X → Prop} (hR : IsTourn R) : IsTourn (flip R) :=
  ⟨fun x y => hR.total y x, fun x y h1 h2 => hR.antisymm x y h2 h1⟩

omit [TopologicalSpace X] in
/-- In a tournament, `R x y` fails exactly when `y` is strictly below `x`. -/
theorem IsTourn.not_iff {R : X → X → Prop} (hR : IsTourn R) {x y : X} :
    ¬ R x y ↔ R y x ∧ y ≠ x := by
  constructor
  · intro h
    refine ⟨(hR.total x y).resolve_left h, ?_⟩
    rintro rfl
    rcases hR.total y y with h' | h' <;> exact h h'
  · rintro ⟨h1, h2⟩ h3
    exact h2 (hR.antisymm _ _ h1 h3)

omit [TopologicalSpace X] in
/-- In a tournament, every point is related to itself. -/
theorem IsTourn.refl {R : X → X → Prop} (hR : IsTourn R) (x : X) : R x x :=
  (hR.total x x).elim id id

/-- The separation property passes to the reversed relation. -/
theorem Sep.flip {R : X → X → Prop} (hS : Sep R) : Sep (flip R) := by
  intro s t hst hne
  obtain ⟨G, hG, H, hH, h⟩ := hS t s hst (Ne.symm hne)
  exact ⟨H, hH, G, hG, fun g hg k hk => ⟨(h k hk g hg).1, (h k hk g hg).2.symm⟩⟩

/-- The graph of a tournament with the separation property is closed. -/
theorem Sep.isClosed_graph {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) :
    IsClosed {q : X × X | R q.1 q.2} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨s, t⟩ hq
  obtain ⟨h1, h2⟩ := hR.not_iff.1 hq
  obtain ⟨H, hH, G, hG, h⟩ := hS t s h1 h2
  filter_upwards [prod_mem_nhds hG hH] with q hq hR'
  exact (h q.2 hq.2 q.1 hq.1).2 (hR.antisymm _ _ (h q.2 hq.2 q.1 hq.1).1 hR')

/-- The closed lower ray `{y | R y x}` is closed. -/
theorem Sep.isClosed_le {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) (x : X) :
    IsClosed {y | R y x} :=
  (hS.isClosed_graph hR).preimage (continuous_id.prodMk continuous_const)

/-- The closed upper ray `{y | R x y}` is closed. -/
theorem Sep.isClosed_ge {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) (x : X) :
    IsClosed {y | R x y} :=
  (hS.isClosed_graph hR).preimage (continuous_const.prodMk continuous_id)

/-- The open lower ray below `p` is a neighbourhood of each of its points. -/
theorem Sep.lt_mem_nhds {R : X → X → Prop} (hS : Sep R) {a p : X} (h : R a p) (hne : a ≠ p) :
    {w | R w p ∧ w ≠ p} ∈ 𝓝 a := by
  obtain ⟨G, hG, H, hH, hGH⟩ := hS a p h hne
  exact mem_of_superset hG fun g hg => hGH g hg p (mem_of_mem_nhds hH)

/-- If `R c a` and `c ≠ a`, then `a` has a neighbourhood whose closure lies in the open upper
ray above `c`. -/
theorem Sep.exists_nhds_closure {R : X → X → Prop} (hR : IsTourn R) (hS : Sep R) {c a : X}
    (h : R c a) (hne : c ≠ a) : ∃ Q ∈ 𝓝 a, ∀ v ∈ closure Q, R c v ∧ c ≠ v := by
  obtain ⟨G, hG, H, hH, hGH⟩ := hS c a h hne
  refine ⟨H, hH, fun v hv => ⟨?_, ?_⟩⟩
  · exact closure_minimal (fun k hk => (hGH c (mem_of_mem_nhds hG) k hk).1)
      (hS.isClosed_ge hR c) hv
  · rintro rfl
    obtain ⟨k, hkG, hkH⟩ := mem_closure_iff_nhds.1 hv G hG
    exact (hGH k hkG k hkH).2 rfl

omit [TopologicalSpace X] in
/-- The tournament of a weak selection. -/
theorem isTourn_of_selection {f : X × X → X} (hsym : ∀ x y, f (x, y) = f (y, x))
    (hsel : ∀ x y, f (x, y) = x ∨ f (x, y) = y) : IsTourn fun x y => f (x, y) = x := by
  refine ⟨fun x y => ?_, fun x y h1 h2 => ?_⟩
  · rcases hsel x y with h | h
    · exact Or.inl h
    · exact Or.inr (by rw [hsym]; exact h)
  · rw [← h1, hsym, h2]

/-- The tournament of a continuous weak selection on a Hausdorff space has the separation
property. -/
theorem sep_of_selection [T2Space X] {f : X × X → X} (hf : Continuous f)
    (hsel : ∀ x y, f (x, y) = x ∨ f (x, y) = y) : Sep fun x y => f (x, y) = x := by
  intro s t hst hne
  obtain ⟨P, W, hP, hW, hsP, htW, hPW⟩ := t2_separation hne
  have hfs : f (s, t) ∈ P := by rw [hst]; exact hsP
  have hpre : f ⁻¹' P ∈ 𝓝 (s, t) := hf.continuousAt.preimage_mem_nhds (hP.mem_nhds hfs)
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hpre
  refine ⟨u ∩ P, inter_mem hu (hP.mem_nhds hsP), v ∩ W, inter_mem hv (hW.mem_nhds htW),
    fun g hg k hk => ⟨?_, ?_⟩⟩
  · have hfP : f (g, k) ∈ P := huv ⟨hg.1, hk.1⟩
    rcases hsel g k with h | h
    · exact h
    · rw [h] at hfP
      exact absurd hk.2 (Set.disjoint_left.1 hPW hfP)
  · rintro rfl
    exact Set.disjoint_left.1 hPW hg.2 hk.2

/-- A Hausdorff space with a continuous weak selection carries a tournament with the separation
property. -/
theorem exists_tourn_sep [T2Space X] (h : HasWeakSelection X) :
    ∃ R : X → X → Prop, IsTourn R ∧ Sep R := by
  obtain ⟨f, hf, hsym, hsel⟩ := h
  exact ⟨_, isTourn_of_selection hsym hsel, sep_of_selection hf hsel⟩

end TopologyByExample.OpenProblems.Solutions.WeakSelections
