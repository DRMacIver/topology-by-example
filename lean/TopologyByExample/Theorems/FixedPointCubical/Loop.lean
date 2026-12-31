/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Trace
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A transverse intersection is locally two rays

At least one mask is planar. Look along its unique normal and erase
that common sign from the two wall quadrants containing the ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Mask

open Function

variable {f g : Mask} {p b c : Bits} {d e : Dir} {i j k : Axis}

private theorem two_traces (hf : f.Inc p) (hw : f.wall center) (hi : ¬f.uses i) :
    ∃ a b, IsRay a ∧ IsRay b ∧ a ≠ b ∧
      ∀ d, IsRay d → (f.wall d ∧ d i = none ↔ d = a ∨ d = b) := by
  let r := ray i true
  have hr : f.wall r := (independent hi _).mpr hw
  obtain ⟨a, b, hab, he⟩ := hf.two ⟨_, _, rfl⟩ hr
  have ha := (he a).mpr (.inl rfl)
  have hb := (he b).mpr (.inr rfl)
  have go (d : Dir) (hd : f.sector Mask.all r d) :
      f.wall (update d i none) ∧ update d i none i = none :=
    ⟨(independent hi _).mpr hd.2.2.1, update_self ..⟩
  refine ⟨_, _, trace_ray ha.1 ha.2.1, trace_ray hb.1 hb.2.1,
    fun h ↦ hab (trace_unique ha.2.1 hb.2.1 h), fun d hd ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · have hs : f.sector Mask.all r (update d i (some true)) :=
      ⟨trace_quad hd h.2 _, ray_part.mpr (update_self ..), (independent hi _).mpr h.1,
        meets_all _⟩
    have eq : d = update (update d i (some true)) i none := by
      rw [update_idem, ← h.2, update_eq_self]
    exact ((he _).mp hs).imp (fun hu ↦ eq.trans (congrArg (fun x ↦ update x i none) hu))
      (fun hu ↦ eq.trans (congrArg (fun x ↦ update x i none) hu))
  rintro (rfl | rfl)
  · exact go _ ha
  exact go _ hb

theorem apart.two_rays (ha : f.apart g) (hf : f.Inc p) (hg : g.Inc b)
    (hw : f.wall center) (hv : g.wall center) :
    ∃ a b, IsRay a ∧ IsRay b ∧ a ≠ b ∧
      ∀ d, IsRay d → (f.wall d ∧ g.wall d ↔ d = a ∨ d = b) := by
  rcases ha.singleton hw hv with ⟨i, hi, hs⟩ | ⟨i, hi, hs⟩
  · obtain ⟨a, c, h₁, h₂, hn, he⟩ := two_traces hg hv (ha hi)
    refine ⟨a, c, h₁, h₂, hn, fun d hd ↦ ?_⟩
    rw [hi.singleton hs, and_comm, he d hd]
  obtain ⟨a, c, h₁, h₂, hn, he⟩ := two_traces hf hw (ha.symm hi)
  refine ⟨a, c, h₁, h₂, hn, fun d hd ↦ ?_⟩
  rw [hi.singleton hs, he d hd]

theorem apart.loop (ha : f.apart g) (hf : f.Inc p) (hg : g.Inc b)
    (hw : f.wall center) (hv : g.wall center) :
    ∃ a b, IsRay a ∧ IsRay b ∧ a ≠ b ∧
      ∀ d, f.wall d ∧ g.wall d ↔ d = center ∨ d = a ∨ d = b := by
  obtain ⟨a, c, h₁, h₂, hn, he⟩ := ha.two_rays hf hg hw hv
  refine ⟨a, c, h₁, h₂, hn, fun d ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · rcases direction_cases d with rfl | hr | ⟨i, x, rfl⟩ | ⟨x, rfl⟩
    · exact .inl rfl
    · exact .inr ((he d hr).mp h)
    · exact (ha h.1.normal h.2.normal).elim
    exact (no_wall_full h.1).elim
  rintro (rfl | rfl | rfl)
  · exact ⟨hw, hv⟩
  · exact (he _ h₁).mpr (.inl rfl)
  exact (he _ h₂).mpr (.inr rfl)

assert_standard_axioms apart.loop

end TopologyByExample.FixedPointIndex.Cubical.Mask
