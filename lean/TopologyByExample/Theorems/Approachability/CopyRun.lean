/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ReadRun
public import TopologyByExample.Theorems.Approachability.Span
public import TopologyByExample.Theorems.Approachability.PairLevels

/-!
# Transport of computations along a copy of a structure

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T : Type} [LinearOrder T] {M N : Frame T} {π : T → T}
    {D : ℕ → Query} {p v w : List T} {S H : Set T} {a : Sketch}

theorem Copy.run (h : Copy π M N) (hp : Inside M.carrier p)
    (hv : Inside M.carrier v) (hw : Inside M.carrier w) :
    a.Computes M D p v w ↔ a.Computes N D (p.map π) (v.map π) (w.map π) := by
  let F : Bool → Frame T := fun | false => M | true => N
  let u := p ++ v ++ w
  have hs : p ⊆ u ∧ v ⊆ u ∧ w ⊆ u := by simp [u]
  obtain ⟨q, hq⟩ := Sketch.read_run (M := F) (D := D) a
    (List.map_subset (pair π) hs.1) (List.map_subset (pair π) hs.2.1)
    (List.map_subset (pair π) hs.2.2)
  have h₀ := hq false
  have h₁ := hq true
  simp only [values_left, values_right] at h₀ h₁
  have hi : Inside M.carrier u := inside_append.mpr ⟨inside_append.mpr ⟨hp, hv⟩, hw⟩
  exact h₀.symm.trans ((h.eval q hi).trans h₁)

theorem Inside.map_fixed [WellFoundedLT T] {t : Set T} {b : T} (hv : Inside (Iio b) v)
    (hg : Compression π S t) (hs : Iio b ⊆ S) : v.map π = v := by
  suffices v.map π = v.map id from this.trans (List.map_id _)
  exact List.map_congr_left fun i hi ↦ hg.fixed (hs (hv i hi))
    ((Iio_subset_Iio (show i < b from hv i hi).le).trans hs)

theorem Copy.generates [WellFoundedLT T] {J : Set T} (h : Copy π (M.on H) N)
    (he : H = Sketch.span M D p S) (hs : H ⊆ M.carrier)
    (hd : Tests D) (hp : Inside M.carrier p) (hb : S ⊆ M.carrier)
    (hm : MapsTo π S J) :
    N.carrier ⊆ Sketch.span N D (p.map π) J := by
  intro y hy
  obtain ⟨x, hx, rfl⟩ := h.order.surj hy
  have hk : S ⊆ H := he.symm ▸ Sketch.subset_span
  have hh : Inside H p := he.symm ▸ Sketch.param_span
  have hc : ClosedFor M D H := he.symm ▸ Sketch.span_closed hp hb
  obtain ⟨a, v, hv, hv'⟩ := (show x ∈ Sketch.span M D p S from he ▸ (show x ∈ H from hx))
  have hi : Inside H [x] := inside_cons.mpr ⟨hx, inside_nil _⟩
  have hr := (Sketch.closed_iff hc hd hs hh (hv.mono hk)).mp hv'
  have hg := (h.run hh (hv.mono hk) hi).mp hr
  exact ⟨_, _, hv.map hm, hg⟩

end TopologyByExample.Approachability
