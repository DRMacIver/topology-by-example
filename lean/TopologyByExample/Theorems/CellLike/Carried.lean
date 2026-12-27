/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CellAttach
public import TopologyByExample.Theorems.CellLike.TriangleStep

/-!
# Carrier control under attachment

The map on every simplex is required to take values in
the prescribed two-dimensional skeleton. At a new point,
all vertices of its simplex are positive, so checking the
carrier of the last vertex suffices.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace TriangleStep

open Weights

variable {P Q : Type} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]
  {D : TriangleStep P Q} {n : ℕ} {f : Weights Q → Weights P}

/-- A continuous map on the n-vertex skeleton respecting the carriers. -/
structure Carried (D : TriangleStep P Q) (n : ℕ) (f : Weights Q → Weights P) : Prop where
  cont : ContinuousOn f (Cells Q n)
  maps : ∀ x ∈ Cells Q n, ∀ q, (∀ i ∈ body x, i ≤ q) → f x ∈ Skel 3 (D.carrier q)

namespace Carried

theorem empty (D : TriangleStep P Q) : D.Carried 0 0 := by
  constructor <;> simp [Cells.zero]

theorem mem (h : D.Carried n f) {x : Weights Q} (hx : x ∈ Cells Q n) :
    f x ∈ Cells P 3 := by
  obtain ⟨q, _, hq⟩ := (Cells.face hx).largest (Cells.nonempty hx)
  exact Cells.from_skel (D.face q) (h.maps x hx q hq)

theorem restrict (h : D.Carried n f) {m : ℕ} (hm : m ≤ n) : D.Carried m f :=
  ⟨h.cont.mono (Cells.mono hm), fun x hx ↦ h.maps x (Cells.mono hm hx)⟩

theorem attach (hf : D.Carried n f)
    (g : ∀ a : Fin (n + 1) →o Q, StrictMono a → Geo (n + 1) → Weights P)
    (hg : ∀ a ha, Continuous (g a ha))
    (hm : ∀ a ha z, g a ha z ∈ Skel 3 (D.carrier (a (Fin.last _))))
    (he : ∀ a ha i z, g a ha (Geo.face i z) = f (affine a (Geo.face i z))) :
    ∃ u, D.Carried (n + 1) u ∧ ∀ (a : Fin (n + 1) →o Q) ha z, u (affine a z) = g a ha z := by
  obtain ⟨u, hu, ho, eu⟩ := Cells.attach hf.cont g hg he
  refine ⟨u, ⟨hu, ?_⟩, eu⟩
  intro x hx q hq
  by_cases h : x ∈ Cells Q n
  · rw [ho h]
    exact hf.maps _ h _ hq
  obtain ⟨a, ha, z, rfl⟩ := Cells.present_new hx h
  have hlast : a (Fin.last _) ≤ q := by
    apply hq
    rw [Cells.simplex_body ha (mt (Cells.old_iff ha).mpr h)]
    exact Flags.mem_vertices.mpr ⟨_, rfl⟩
  rw [eu a ha]
  exact Skel.mono (D.carrier.monotone hlast) (hm a ha z)

end Carried

end TriangleStep

end TopologyByExample.CellLike
