/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Localized
public import TopologyByExample.Theorems.Banach.Shrinking.BoundarySet

/-!
# A nested sequence of neighbourhoods of the boundary

On each ray choose a ramp supported over one neighbourhood of the
contracted fibres. Its value is one on every fibre over the next
neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

universe u

variable {X E : Type u} [MetricSpace X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [Nontrivial E] (f : FibreMap X (Disk E))

/-- A neighbourhood of all the contracted fibres on the boundary. -/
structure Tube where
  /-- An open set containing all boundary parameters. -/
  s : Set X
  open_s : IsOpen s
  contains : f.edge ⊆ s

variable {f}

/-- A ramp supported over one neighbourhood, and already one over a
smaller neighbourhood. -/
theorem Tube.step (hf : CoversBoundary f) (p : Tube f)
    {V : Set X} (ho : IsOpen V) (he : f.edge ⊆ V) :
    ∃ (q : Tube f) (r : Ramp (Tip X E)), closure q.s ⊆ p.s ∩ V ∧
      (∀ x : X × Disk E, x.1 ∉ p.s → r.u (coords (f.g x)) = 0) ∧
      ∀ x : X × Disk E, x.1 ∈ q.s → r.u (coords (f.g x)) = 1 := by
  let U := {a : Tip X E × I | f.ρ (ray a.1 a.2) ∈ p.s}
  have hu : IsOpen U := p.open_s.preimage (f.contρ.comp continuous_ray)
  have ht (w : Tip X E) : (w, (1 : I)) ∈ U :=
    p.contains (f.mem_edge hf (norm_ray w 1))
  obtain ⟨r, hs, h₁⟩ := exists_localized_ramp hu ht
  let T := {z : X | ∀ b, r.u (coords (f.g (z, b))) = 1}
  have hT : f.edge ⊆ interior T := fun _ hx ↦
    mem_interior_iff_mem_nhds.mpr (f.eventually_coords hf hx (h₁ _))
  obtain ⟨W, hw, hew, hm⟩ := normal_exists_closure_subset f.isClosed_edge
    ((p.open_s.inter ho).inter isOpen_interior) (subset_inter (subset_inter p.contains he) hT)
  refine ⟨⟨W, hw, hew⟩, r, fun x hx ↦ (hm hx).1, fun x hx ↦ hs _ ?_,
    fun x hx ↦ interior_subset (hm (subset_closure hx)).2 x.2⟩
  change f.ρ (ray (tip (f.g x)) (radius (f.g x))) ∉ p.s
  rwa [ray_tip, f.recover]

/-- A sequence of ramps separating successive neighbourhoods. -/
structure Layers (f : FibreMap X (Disk E)) where
  /-- Nested open neighbourhoods of the boundary parameters. -/
  P : ℕ → Set X
  /-- Ramps separating successive neighbourhoods. -/
  r : ℕ → Ramp (Tip X E)
  open_P : ∀ n, IsOpen (P n)
  nested : ∀ n, closure (P (n + 1)) ⊆ P n
  limit : ∀ x, (∀ n, x ∈ P n) → x ∈ f.edge
  off : ∀ n (x : X × Disk E), x.1 ∉ P n → (r n).u (coords (f.g x)) = 0
  on : ∀ n (x : X × Disk E), x.1 ∈ P (n + 1) → (r n).u (coords (f.g x)) = 1

/-- The outer neighbourhood may have its closure placed in any
prescribed open set containing the boundary parameters. -/
theorem exists_layers (hf : CoversBoundary f) {V : Set X} (ho : IsOpen V)
    (he : f.edge ⊆ V) : ∃ L : Layers f, closure (L.P 0) ⊆ V := by
  obtain ⟨U, hu, heq⟩ := f.isClosed_edge.isGδ.eq_iInter_nat
  obtain ⟨W, hw, h₁, h₂⟩ := normal_exists_closure_subset f.isClosed_edge ho he
  choose next r hs hoff hon using fun n (p : Tube f) ↦
    p.step hf (hu n) (heq.le.trans (iInter_subset U n))
  let t : ℕ → Tube f := Nat.rec ⟨W, hw, h₁⟩ next
  refine ⟨{
    P := fun n ↦ (t n).s
    r := fun n ↦ r n (t n)
    open_P := fun n ↦ (t n).open_s
    nested := fun n _ h ↦ (hs n (t n) h).1
    limit := fun x hx ↦ heq.ge (mem_iInter.mpr fun n ↦
      (hs n (t n) (subset_closure (hx (n + 1)))).2)
    off := fun n ↦ hoff n (t n)
    on := fun n ↦ hon n (t n) }, h₂⟩

theorem Layers.antitone (L : Layers f) : Antitone L.P :=
  antitone_nat_of_succ_le fun n ↦ subset_closure.trans (L.nested n)

end TopologyByExample.Banach.Shrinking
