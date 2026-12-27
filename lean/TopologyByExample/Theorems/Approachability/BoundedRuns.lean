/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Computation

/-!
# Absolute computations with bounded intermediate results

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

namespace Sketch

variable {T : Type} [LinearOrder T] {D : ℕ → Query} {M : Frame T}
    {S H : Set T} {p v w u z : List T} {a b : Sketch}

theorem Computes.bound (h : a.Computes M D p v w) {c} (hc : c ∈ M.carrier) :
    ∃ d ∈ M.carrier, c ≤ d ∧ a.Run M D (Iic d) p v w := by
  induction a generalizing v w c with
  | nil | input | param => exact ⟨_, hc, le_rfl, h⟩
  | join x y ih jh =>
    obtain ⟨d, hd, hcd, h'⟩ := ih h.1 hc
    obtain ⟨e, he, hde, g'⟩ := jh h.2 hd
    exact ⟨_, he, hcd.trans hde, h'.mono (Iic_subset_Iic.mpr hde), g'⟩
  | step _ _ _ _ _ ih =>
    obtain ⟨x, hx, hi, he, y, hy, hu, hf⟩ := h
    obtain ⟨d, hd, hcd, hl⟩ := (inside_append.mpr ⟨hi, hu⟩).bounds hc
    obtain ⟨e, he', hde, g⟩ := ih he hd
    obtain ⟨ht, ht'⟩ := inside_append.mp (hl.mono (Iic_subset_Iic.mpr hde))
    exact ⟨_, he', hcd.trans hde, x, hx, ht, g, y, hy, ht', hf⟩

theorem closed_iff [WellFoundedLT T] (h : ClosedFor M D H) (hd : Tests D)
    (hs : H ⊆ M.carrier) (hp : Inside H p) (hv : Inside H v) :
    a.Computes M D p v w ↔ a.Computes (M.on H) D p v w := by
  induction a generalizing v w with
  | nil | input | param => exact Iff.rfl
  | join x y ih jh =>
    exact and_congr (ih (fun _ hx ↦ hv _ (List.mem_of_mem_take hx)))
      (jh (fun _ hx ↦ hv _ (List.mem_of_mem_drop hx)))
  | step j k n i x ih =>
    constructor
    · rintro ⟨u, hu, _, he, z, hz, _, hf, hw⟩
      have he' := (ih (w := u) hv).mp he
      have hi := he'.inside hp hv
      exact ⟨u, hu, hi, he', z, hz, h j k _ _ hi hf, h.first_sub hd hs hi hf, hw⟩
    · rintro ⟨u, hu, hi, he, z, hz, hl, hf, hw⟩
      exact ⟨u, hu, hi.mono hs, (ih hv).mpr he, z, hz, hl.mono hs,
        (h.first_iff hd hs hi).mpr hf, hw⟩

end Sketch

end TopologyByExample.Approachability
