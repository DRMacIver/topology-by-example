/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Group.Projection
public import TopologyByExample.Theorems.HigmanCores.Group.Star
public import TopologyByExample.Theorems.HigmanCores.Group.Checked

/-!
# Recovery of every edge label from four images

Pull a chart back to the original first wing. The star of the
merged point kills a generator, hence all four generators there.
This forces all labels of the common suborder to be trivial and
permits triangular elimination in the other region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

namespace Normal

variable {i : Fin 40} {G : Type*} [Group G] {L : ℕ → ℕ → G} (h : Normal i L)

include h

theorem image_unit {x y : ℕ} (he : link left.nodes x y = true)
    (ht : trivialImage i.val x y = true) : L (image i.val x) (image i.val y) = 1 := by
  rcases link_image i he with e | e
  · rw [e, h.refl]
  rw [trivialImage, Bool.or_eq_true, Bool.and_eq_true] at ht
  exact ht.elim (h.unit e) fun hs ↦ h.star_edge e hs.1 hs.2

theorem pull : left.Chart (fun x y ↦ L (image i.val x) (image i.val y)) where
  mul e e' := by
    rcases link_image i e with a | a
    · rw [a, h.refl, one_mul]
    rcases link_image i e' with b | b
    · rw [b, h.refl, mul_one]
    exact h.mul a b
  unit e ht := h.image_unit e (forced_trivial i e ht)

theorem left_trivial {x y : ℕ} (he : link (keep i.val) x y = true)
    (hx : node first.piece x = true) : L x y = 1 := by
  let M : ℕ → ℕ → G := fun a b ↦ L (image i.val a) (image i.val b)
  have hc : left.Chart M := h.pull
  have killed : left.read M (hit i) = 1 := by
    unfold Region.read M
    rw [h.image_unit (chosen i).1 (chosen i).2, inv_one]
  have hz := (hc.relations left_determines).trivialize killed
  obtain ⟨a, ha, heq⟩ := lift_first i he hx
  have hv : M a y = 1 := (hc.eq left_determines ha).trans (evaluate_trivial _ hz _)
  rw [show M a y = L x y by
    unfold M
    rw [heq, image_of_mem i (link_iff.mp he).2.1]] at hv
  exact hv

theorem restrict : outer.Chart L where
  mul e e' := h.mul (retained_link i e) (retained_link i e')
  unit he hm := by
    rw [Region.forced, Bool.or_eq_true, Bool.and_eq_true] at hm
    rcases hm with ht | ⟨hx, _⟩
    · exact h.unit (retained_link i he) ((same_mark i he).mpr ht)
    exact h.left_trivial (retained_link i he) ((locked (link_iff.mp he).1).mp hx)

theorem relations : Relations (outer.read L) := h.restrict.relations outer_determines

theorem eq {M : ℕ → ℕ → G} (h' : Normal i M) (he : outer.read L = outer.read M)
    {x y : ℕ} (e : link (keep i.val) x y = true) : L x y = M x y := by
  rcases cover (link_iff.mp e).1 with hx | hx
  · rw [h.left_trivial e hx, h'.left_trivial e hx]
  exact Region.Chart.eq_of_read outer_determines h.restrict h'.restrict he (outer_link e hx)

end Normal

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
