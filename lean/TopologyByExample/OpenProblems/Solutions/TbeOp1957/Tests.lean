/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp1957.Orbit
import Mathlib.Topology.Compactness.Lindelof

/-!
# Countably many tests for pairs in common fibers

An open projection onto a second-countable space lets one retain countably many
witnesses to the presence of separated pairs in its fibers. Each witness consists of
two continuous functions defining open rectangles outside a closed relation.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1957

variable {X Q : Type} [TopologicalSpace X] [TopologicalSpace Q]

/-- The interval-valued continuous tests on a space. -/
abbrev Test (X : Type) [TopologicalSpace X] := C(X, unitInterval)

/-- The vector of values of a family of tests at a point. -/
def evaluate (S : Set (Test X)) (x : X) (f : S) := f.val x

/-- Evaluation of a family of continuous tests is continuous. -/
theorem continuous_evaluate (S : Set (Test X)) : Continuous (evaluate S) :=
  continuous_pi fun f => f.val.continuous

/-- Equality of the evaluation vectors for a larger family implies equality for a subfamily. -/
theorem evaluate_mono {S T : Set (Test X)} (hST : S ⊆ T) {a b : X}
    (h : evaluate T a = evaluate T b) : evaluate S a = evaluate S b :=
  funext fun f => congrFun h ⟨f.val, hST f.property⟩

private def window (f : Test X) : Set X := f ⁻¹' ({1} : Set unitInterval)ᶜ

private theorem window_open (f : Test X) : IsOpen (window f) :=
  isClosed_singleton.isOpen_compl.preimage f.continuous

private theorem inside_window [CompletelyRegularSpace X] {O : Set X} (ho : IsOpen O)
    {x : X} (hx : x ∈ O) : ∃ f : Test X, x ∈ window f ∧ window f ⊆ O := by
  obtain ⟨f, hf, hx0, h1⟩ := CompletelyRegularSpace.completely_regular_isOpen x O ho hx
  refine ⟨⟨f, hf⟩, by simp [window, hx0], fun a ha => ?_⟩
  by_contra haO
  exact ha (h1 haO)

/-- A family detects two points if its evaluation vectors exclude every pair in the relation. -/
def Detects (T : Set (Test X)) (R : Set (X × X)) (a b : X) : Prop :=
  ∀ u v, evaluate T u = evaluate T a → evaluate T v = evaluate T b → (u, v) ∉ R

/-- Enlarging a detecting family preserves detection. -/
theorem Detects.mono {T S : Set (Test X)} {R : Set (X × X)} {a b : X} (h : Detects T R a b)
    (ht : T ⊆ S) : Detects S R a b :=
  fun u v hu hv => h u v (evaluate_mono ht hu) (evaluate_mono ht hv)

/-- Every fiber meeting a test neighborhood in a pair outside the closed relation has
such a pair detected by a single countable family of functions. -/
theorem select_tests [SecondCountableTopology Q] [CompletelyRegularSpace X] (q : X → Q)
    (hq : IsOpenMap q) {W : Set X} (hW : IsOpen W) {R : Set (X × X)} (hR : IsClosed R) :
    ∃ T : Set (Test X), T.Countable ∧ ∀ x ∈ W, ∀ y ∈ W, q x = q y → (x, y) ∉ R →
      ∃ a ∈ W, ∃ b ∈ W, q a = q x ∧ q b = q x ∧ Detects T R a b := by
  classical
  let P := {p : Test X × Test X // window p.1 ×ˢ window p.2 ⊆ Rᶜ}
  let E (p : P) := q '' (W ∩ window p.val.1) ∩ q '' (W ∩ window p.val.2)
  have hE (p : P) : IsOpen (E p) :=
    (hq _ (hW.inter (window_open _))).inter (hq _ (hW.inter (window_open _)))
  obtain ⟨L, hc, he⟩ := eq_open_union_countable E hE
  let T := (fun p : P => p.val.1) '' L ∪ (fun p : P => p.val.2) '' L
  refine ⟨T, (hc.image _).union (hc.image _), ?_⟩
  intro x hx y hy hxy hsep
  obtain ⟨U, V, hU, hxU, hV, hyV, hUV⟩ := mem_nhds_prod_iff'.mp (hR.isOpen_compl.mem_nhds hsep)
  obtain ⟨f, hxf, hf⟩ := inside_window hU hxU
  obtain ⟨g, hyg, hg⟩ := inside_window hV hyV
  let p : P := ⟨(f, g), (Set.prod_mono hf hg).trans hUV⟩
  have hm : q x ∈ ⋃ p ∈ L, E p := he ▸ mem_iUnion.mpr ⟨p, ⟨x, ⟨hx, hxf⟩, rfl⟩,
    ⟨y, ⟨hy, hyg⟩, hxy.symm⟩⟩
  obtain ⟨s, hs, ⟨a, ⟨ha, haf⟩, hax⟩, b, ⟨hb, hbg⟩, hbx⟩ := mem_iUnion₂.mp hm
  refine ⟨a, ha, b, hb, hax, hbx, fun u v hu hv => s.property ?_⟩
  have h₁ := congrFun hu ⟨s.val.1, Or.inl (mem_image_of_mem _ hs)⟩
  have h₂ := congrFun hv ⟨s.val.2, Or.inr (mem_image_of_mem _ hs)⟩
  exact ⟨fun heq => haf (h₁.symm.trans heq), fun heq => hbg (h₂.symm.trans heq)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1957
