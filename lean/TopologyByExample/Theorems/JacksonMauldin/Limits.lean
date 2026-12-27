/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.JacksonMauldin.Colour

/-!
# Propagation across an accumulating family of bands

Child bands accumulate along the upper edge of the next parent band.
A surviving point of the common edge is a limit of points on the
child bands. Continuity transfers the color across that edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.JacksonMauldin

open DescriptiveSetTheory

namespace Colouring

variable {z : Cantor} {D : Set Plane} {f : Plane → Bool}
variable (c : Colouring z D f)

/-- The color of a band tends to the color at every remaining point
of its bottom accumulation edge. -/
theorem limit (u : Word) {x : ℝ} (hx : x ∈ Icc (edge u.length) 1)
    (h : (x, (gap u).lo) ∈ blocks z \ D) :
    Tendsto (c.code u) atTop (𝓝 (f (x, (gap u).lo))) := by
  let p (i : ℕ) : Plane := (x, ((gap u).solid i).hi)
  have hp : Tendsto p atTop (𝓝 (x, (gap u).lo)) :=
    tendsto_const_nhds.prodMk_nhds (gap u).solid_limit
  have hd : ∀ᶠ i in atTop, p i ∉ D := hp.eventually (c.closed.isOpen_compl.eventually_mem h.2)
  have hb (i) : p i ∈ band u i := ⟨hx, ((gap u).solid i).lt.le, le_rfl⟩
  have ht : Tendsto p atTop (𝓝[blocks z \ D] (x, (gap u).lo)) :=
    tendsto_nhdsWithin_iff.mpr ⟨hp, hd.mono fun i hi ↦ ⟨band_in z _ _ (hb i), hi⟩⟩
  exact ((c.cont _ h).tendsto.comp ht).congr'
    (hd.mono fun i hi ↦ c.on_band _ _ _ (hb i) hi)

/-- Equal colors along the child's rows force equal colors on the
parent bands immediately above and below that child. -/
theorem propagate (u : Word) (i : ℕ)
    (h : ∀ j, c.code (u ++ [i]) j = c.code (u ++ [i]) (j + 1)) :
    c.code u i = c.code u (i + 1) := by
  let v := u ++ [i]
  obtain ⟨x, hx, hx'⟩ := horizontal_point c.thin v.length (gap v).lo
  have hb : (x, (gap v).lo) ∈ band u (i + 1) := by
    refine ⟨edge_weaken (u := u) (i := i) hx, ?_⟩
    change (gap v).lo ∈ ((gap u).solid (i + 1)).closed
    unfold v
    rw [gap_append]
    exact ⟨((gap u).solid (i + 1)).lt.le, le_rfl⟩
  have ht := c.limit v hx ⟨band_in z _ _ hb, hx'⟩
  rw [c.on_band _ _ _ hb hx'] at ht
  have he : c.code v = fun _ ↦ c.code u i := by
    funext n
    induction n with
    | zero => exact c.first u i
    | succ n ih => exact (h n).symm.trans ih
  rw [he] at ht
  exact tendsto_nhds_unique tendsto_const_nhds ht

end Colouring

end TopologyByExample.JacksonMauldin
