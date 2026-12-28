/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Forward
public import TopologyByExample.Forcing.Cichon.Reflection.Interpret
public import TopologyByExample.Forcing.Cichon.Reflection.Selection

/-!
# Witnesses in the extension

One fixed upper family in the ambient algebra gives a single internal
graph covering every visible real. In the other direction a visible
parameter for a shorter sequence produces an internal real missed by
the whole sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter Preparation BooleanRelation Point

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
variable {R : RealName B → RealName B → B} {κ : Cardinal.{u}}
variable {r : Set ZFSet.{u} → (ℕ → ℕ) → (ℕ → ℕ) → Prop}

/-- One internal family, covering every real read from a visible name. -/
theorem visible_cover (h : Minimum R κ) (hc : BooleanCCC B) (hr : Interprets R r) :
    ∀ᶠ t in frames B, ∃ T, Family t.N (t.s.π κ.ord.toZFSet) T ∧
      ∀ x, t.visible x → ∃ i ∈ t.s.π κ.ord.toZFSet,
        ∃ y, Reads T i y ∧ r t.N (real t.w x) y := by
  obtain ⟨F, hf⟩ := indexed_cover h
  filter_upwards [hr, eventually_cover hc hf,
    eventually_forward (fun _ => F) (Function.Embedding.refl _),
    eventually_frame (eventually_mem κ.ord.toZFSet)] with t hrel hcov hgraph hK
  obtain ⟨T, hT, he⟩ := hgraph _ hK _ hK
  refine ⟨T, hT, fun x hx => ?_⟩
  obtain ⟨i, hi, his, hF, hw⟩ := hcov x hx
  exact ⟨_, (t.s.mem_iff his).mpr hi, _, he i hi his, (hrel x _ hx hF).mp hw⟩

/-- The missed real is internal, even when the ladder of names was chosen
in the ambient universe as a function of the visible ground parameter. -/
theorem visible_escape (h : Minimum R κ) (hc : BooleanCCC B) (hr : Interprets R r)
    (F : ZFSet.{u} → ZFSet.{u} → RealName B) :
    ∀ᶠ t in frames B, ∀ A ∈ t.s.carrier, ∀ I ∈ κ.ord.toZFSet, I ∈ t.s.carrier →
      ∃ x, Inside t.N x ∧ ∀ i ∈ I, i ∈ t.s.carrier → ¬r t.N x (real t.w (F A i)) := by
  filter_upwards [hr, eventually_escape h hc F, eventually_name_inside,
    eventually_frame (eventually_closed fun A i => nameCode B (F A i))]
    with t hrel hmiss hx hv A ha I hi hs
  obtain ⟨x, hx', h⟩ := hmiss A ha I hi hs
  exact ⟨_, hx x hx', fun i hI his => mt (hrel x _ hx' (hv A ha i his)).mpr (h i hI)⟩

end TopologyByExample.Forcing.Reflection
