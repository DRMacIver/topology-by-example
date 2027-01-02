/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.Orbit

/-!
# Realising a group from a rich colouring and a marked ultrafilter

This collects the common part of the contact topologies. Refine the coarse topology of a rich
colouring by a stable family of convergent free ultrafilters which contains one marked ultrafilter
and recognises it by its mark. The refinement is connected and its homeomorphisms are exactly
the elements of the group.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open TopologyByExample.Spaces

namespace TopologyByExample.ContactRigid

variable {G X : Type} [Group G] [MulAction G X]

/-- A refinement by a family of ultrafilters that recognises one marked ultrafilter realises
the group, is connected, and keeps the unmarked points open. -/
theorem realisation {D : Set X} {c : X → Color} {R : X → X → Prop} {z : X} {p : Ultrafilter X}
    (F : Set (Ultrafilter X)) (trans : ∀ x y : X, ∃ g : G, g • x = y) (eqv : Equivalence R)
    (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | R (g • x) x}.Finite)
    (r : Rich G c D) (sep : @Separation X (coarse G c) R)
    (conv : (p : Filter X) ≤ @nhds X (coarse G c) z)
    (cat : letI := coarse G c; ∀ S ∈ p, IsClosed S → (interior S).Nonempty)
    (mark : {x | (c x).2 = 1} ∈ p) (hp : p ∈ F) (free : ThinTopology.Free F)
    (lim : ∀ q ∈ F, ∃ x, (q : Filter X) ≤ @nhds X (coarse G c) x)
    (stable : ∀ g : G, ∀ q ∈ F, q.map (fun x ↦ g • x) ∈ F)
    (marks : ∀ q ∈ F, q = p ∨ {x | (c x).2 = 0} ∈ q)
    (orbit : ∀ q ∈ F, ∀ B ∈ q, (∀ v ∈ F, B ∈ v → v = q) →
      (∃ f : X → X, q = p.map f) → ∃ g : G, q = p.map (fun x ↦ g • x)) :
    letI := coarse G c
    letI := ThinTopology.topology F
    PreconnectedSpace X ∧ (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧ Contact X D ∧
      IsOpen {x | (c x).2 ≠ 2} := by
  let := coarse G c
  have hits : ThinTopology.Hits F := by
    rintro U hu ⟨x, hx⟩
    obtain ⟨a, rfl⟩ := trans z x
    exact ⟨_, stable a _ hp, Ultrafilter.mem_map.mpr
      (conv ((hu.preimage (coarse_shift c a)).mem_nhds hx))⟩
  have iso (q : Ultrafilter X) (hq : q ∈ F) (h : {x | (c x).2 = 1} ∈ q) : q = p := by
    rcases marks q hq with e | he
    · exact e
    obtain ⟨x, hx, hy⟩ := Ultrafilter.nonempty_of_mem (inter_mem h he)
    exact (one_ne_zero ((show (c x).2 = 1 from hx).symm.trans hy)).elim
  have test : ThinTopology.Large F {x | (c x).2 ≠ 2} := by
    intro q hq
    rcases marks q hq with rfl | he
    · exact mem_of_superset mark fun x hx ↦ by
        change (c x).2 ≠ 2; rw [show (c x).2 = 1 from hx]; decide
    exact mem_of_superset he fun x hx ↦ by
      change (c x).2 ≠ 2; rw [show (c x).2 = 0 from hx]; decide
  have contact := coarse_contact r
  exact ⟨connected_refinement contact hits,
    fun g ↦ ThinTopology.continuous F (coarse_shift c g) (stable g),
    rigidity eqv inv sep contact fin (coarse_shift c) free hits lim stable (trans z)
      hp conv cat mark iso orbit,
    contact_refinement contact hits,
    (ThinTopology.isOpen_iff F).mpr fun x hx ↦
      ⟨univ, _, isOpen_univ, mem_univ x, test, hx, inter_subset_right⟩⟩

end TopologyByExample.ContactRigid
