/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Slots

/-!
# Putting the assembled solid on a lattice

Choose a mesh fine enough to leave a collar of each lifted brick
inside its chart and to realise every face on a lattice level.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}
  {h : ℝ} {v w u : Vertices π T h} {s : Steps (Vertices π T h)} {d e : Site}

/-- A sufficiently fine lattice around the solid. -/
structure Frame (π : X → Pt) (U : ι → Set Pt) (A : Nerve ι) (V : ι → Set X)
    (P : ι → Block) (T : Set X) (h : ℝ) : Prop where
  pack : Packed π U A V P
  grid : Grid π T h
  pad : Padded T (solid π V P) h
  collar (i : ι) : Padded (V i) (brick π V P i) h
  aligned (i : ι) : (P i).Aligned h

theorem Packed.frame [Finite ι] (r : Packed π U A V P)
    (ht : IsCompact T) (hs : solid π V P ⊆ interior T) :
    ∀ᶠ h in fine, Frame π U A V P T h := by
  have he (i : ι) : brick π V P i ⊆ interior (V i) := by
    rw [(r.source i).interior_eq]
    exact inter_subset_left
  filter_upwards [r.sheet.fine ht, padded_fine r.compact hs,
    eventually_all.mpr (fun i ↦ padded_fine (r.compact_brick i) (he i)),
    eventually_all.mpr (fun i ↦ (P i).aligned)] with h hg hp hc ha
  exact ⟨r, hg, hp, hc, ha⟩

/-- The lower corner of a small cube in the specified brick. -/
def owns (V : ι → Set X) (P : ι → Block) (i : ι) (v : Vertices π T h) : Prop :=
  v.val ∈ V i ∧ indices h (π v.val) ∈ (P i).slots h

/-- The selected cubes. -/
def taken (V : ι → Set X) (P : ι → Block) (v : Vertices π T h) : Prop :=
  ∃ i, owns V P i v

namespace Frame

variable (r : Frame π U A V P T h)

include r in
theorem inside : solid π V P ⊆ T :=
  fun x hx ↦ r.pad x hx (mem_ball_self (by linarith [r.grid.pos]))

theorem room (hx : v.val ∈ solid π V P) : r.grid.mesh.Room v :=
  r.grid.room ((ball_subset_ball (show 2 * h ≤ 4 * h by linarith [r.grid.pos])).trans
    (r.pad _ hx))

include r in
theorem origin (hv : owns V P i v) : v.val ∈ brick π V P i := by
  have he := (r.aligned i).region r.grid.pos hv.2
  rw [locate_indices v.property.2 r.grid.pos] at he
  exact ⟨hv.1, he⟩

theorem near (he : r.grid.mesh.edge v w) (hx : v.val ∈ brick π V P i) : w.val ∈ V i :=
  r.collar i _ hx (r.grid.near_chart (show dist w.val v.val ≤ h from r.grid.mesh.symm he))

theorem corner (hc : r.grid.mesh.corner v w) :
    owns V P i v ↔ w.val ∈ brick π V P i ∧
      (P i).mask (π w.val) (Mesh.facing (r.grid.mesh.pos v) (r.grid.mesh.pos w)) := by
  have he := (r.aligned i).corner r.grid.pos w.property.2
    (r.grid.mesh.close hc.1) hc.2
  refine ⟨fun hv ↦ ⟨⟨r.near hc.1 (r.origin hv), (he.mp hv.2).1⟩,
    (he.mp hv.2).2⟩, fun hw ↦ ?_⟩
  exact ⟨r.near (r.grid.mesh.symm hc.1) hw.1, he.mpr ⟨hw.1.2, hw.2⟩⟩

theorem filling : r.grid.mesh.Filling (taken V P) (fun x ↦ occupy π V P x.val) := by
  refine ⟨fun x v h' ↦ exists_congr fun _ ↦ r.corner h', ?_,
    fun _ ↦ ⟨_, r.pack.inc _⟩⟩
  rintro v b ⟨_, hx, -⟩
  exact r.room (in_solid hx)

end Frame

end TopologyByExample.FixedPointIndex.Cubical
