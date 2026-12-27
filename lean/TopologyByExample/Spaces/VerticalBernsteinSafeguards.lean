/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinProtect
public import TopologyByExample.Spaces.VerticalBernsteinTasks
public import TopologyByExample.Spaces.VerticalBernsteinVariation

/-!
# Safeguards for each reduced word

The generator must preserve admissibility and keep the two designated orbits apart.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

/-- Every word with a direct variation test. -/
def variations (G : Subgroup Motion) (m : Mode) : Set (Set Motion) :=
  range fun t : {t : G × Steps G // Reduced t.2 ∧ Need m t.1 t.2} ↦
    {f | Varies (word t.val.1 t.val.2 f)}

/-- Separate the accepted and forbidden points under every word. -/
def protections (G : Subgroup Motion) (P Q : Set V) : Set (Set Motion) :=
  range fun t : G × Steps G × P × Q ↦
    {f | word t.1 t.2.1 f t.2.2.1.val ≠ t.2.2.2.val}

variable {G : Subgroup Motion} {P Q : Set V} {m : Mode} {A : Set (V × V)}

theorem variation_task (hG : Admissible G) {E : Set Motion}
    (he : E ∈ variations G m) : Task m A E := by
  obtain ⟨⟨⟨a, w⟩, hw, hn⟩, rfl⟩ := he
  apply task_open (open_test a w)
  intro T U f hr _
  obtain ⟨g, hg, hv⟩ := varies_dense hG hr hw hn
  exact ⟨g, hv, hg⟩

theorem protection_task (hQ : Stable G Q) (hc : Q.Countable) (hd : Disjoint P Q)
    (ha : A ⊆ P ×ˢ P) {E : Set Motion} (he : E ∈ protections G P Q) :
    Task m A E := by
  obtain ⟨⟨a, w, x, y⟩, rfl⟩ := he
  apply task_open (isOpen_ne_fun (continuous_test a w x.val) continuous_const)
  intro T U f hr hl
  have ht : Clear T Q := by
    intro p hp
    obtain ⟨hx, hy⟩ := ha (hl p hp)
    exact ⟨Set.disjoint_left.mp hd hx, Set.disjoint_left.mp hd hy⟩
  have hx := Set.disjoint_left.mp hd x.property
  obtain ⟨W, hw, g, hg, z, hz, h⟩ :=
    protect_run hQ hc hr ht (hQ.outside a.property hx) w
  have hr' : Room m T U g :=
    ⟨hg.ok, fun _ hp ↦ hg.fits _ (hw hp), hg.openU, hg.mem⟩
  refine ⟨g, ?_, hr'⟩
  intro he'
  have e : y.val = z := he'.symm.trans (h _ hg.fits)
  exact hz (e ▸ y.property)

end TopologyByExample.VerticalBernstein
