/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Nonregular
public import TopologyByExample.Forcing.Logic.Ordinals

/-!
# Ordinals survive a switch away from transitive sets

The moved containers are excluded in both structures. Each internal
subset used to test a least element has a matching subset on the other
side, even when its label is itself moved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Switch

variable (s : Switch M)

variable {a b x y w : M.Domain}

theorem mem_fixed (ha : s.turn a = a) : s.model.mem x a ↔ x ∈ a := by
  rw [s.mem, ha]
  rfl

theorem transitive_iff (ha : s.turn a = a) (ht : s.FixedOn a) :
    s.model.TransitiveSet a ↔ M.TransitiveSet a := by
  refine forall_congr' fun b => ?_
  change (s.model.mem b a → s.model.Included b a) ↔ _
  rw [s.mem_fixed ha]
  exact imp_congr_right fun hb =>
    forall_congr' fun _ => imp_congr (s.mem_fixed (ht _ hb)) (s.mem_fixed ha)

theorem founded_iff (ha : s.turn a = a) (ht : s.FixedOn a) :
    s.model.WellFoundedOn a ↔ M.WellFoundedOn a := by
  constructor
  · rintro h b hb ⟨x, hx⟩
    obtain ⟨z, hz, he⟩ := h (s.turn b) (fun y hy =>
      (s.mem_fixed ha).mpr (hb _ ((s.mem_turn _ _).mp hy))) ⟨x, (s.mem_turn _ _).mpr hx⟩
    have hz' := (s.mem_turn _ _).mp hz
    exact ⟨z, hz', fun y hy hyz =>
      he y ((s.mem_turn _ _).mpr hy) ((s.mem_fixed (ht z (hb _ hz'))).mpr hyz)⟩
  rintro h b hb ⟨x, hx⟩
  obtain ⟨z, hz, he⟩ := h (s.turn b) (fun y hy => (s.mem_fixed ha).mp (hb y hy)) ⟨x, hx⟩
  have hz' := (s.mem_fixed ha).mp (hb _ hz)
  exact ⟨z, hz, fun y hy hyz => he y hy ((s.mem_fixed (ht _ hz')).mp hyz)⟩

theorem ordinal_iff (ha : s.turn a = a) (ht : s.FixedOn a) :
    s.model.Ordinal a ↔ M.Ordinal a := by
  unfold Ordinal
  rw [s.transitive_iff ha ht]
  refine and_congr_right fun h => and_congr ?_ (and_congr ?_ (s.founded_iff ha ht))
  · refine forall_congr' fun b => ?_
    change (s.model.mem b a → _) ↔ _
    rw [s.mem_fixed ha]
    exact imp_congr_right fun hb => and_congr
      (s.transitive_iff (ht b hb) fun _ hc => ht _ (h _ hb _ hc))
      (not_congr (s.mem_fixed (ht b hb)))
  refine forall_congr' fun x => ?_
  change (s.model.mem x a → _) ↔ _
  rw [s.mem_fixed ha]
  refine imp_congr_right fun hx => forall_congr' fun y => ?_
  change (s.model.mem y a → _) ↔ _
  rw [s.mem_fixed ha]
  exact imp_congr_right fun hy =>
    or_congr (s.mem_fixed (ht _ hy)) (or_congr Iff.rfl (s.mem_fixed (ht _ hx)))

namespace Nonregular

variable {s} (h : s.Nonregular w)

include h

theorem old_fixed (ho : M.Ordinal a) : s.turn a = a := by
  obtain ⟨x, y, hx, hy, hn, _⟩ := h.gap
  have hn' : ¬ M.Ordinal s.left := fun hh => hn (hh.1 x hx y hy)
  apply s.fixed
  · exact fun e => hn' (e ▸ ho)
  · rintro rfl
    exact hn' (ho.mem ((h.singleton _).mpr rfl))

theorem new_fixed (ho : s.model.Ordinal a) : s.turn a = a := by
  apply s.fixed
  · rintro rfl
    exact ho.not_self ((h.self _).mpr rfl)
  · rintro rfl
    obtain ⟨x, y, hx, hy, hn, he⟩ := h.gap
    have hxy : s.model.mem y x := (s.mem_fixed he).mpr hy
    have hr : s.model.mem x s.right := by rw [s.mem, s.turn_right]; exact hx
    have h' : s.model.mem y s.right := ho.1 _ hr _ hxy
    rw [s.mem, s.turn_right] at h'
    exact hn h'

theorem ordinal : s.model.Ordinal a ↔ M.Ordinal a := by
  constructor
  · intro ho
    have ha := h.new_fixed ho
    exact (s.ordinal_iff ha fun _ hx => h.new_fixed (ho.mem ((s.mem_fixed ha).mpr hx))).mp ho
  intro ho
  exact (s.ordinal_iff (h.old_fixed ho) fun _ hx => h.old_fixed (ho.mem hx)).mpr ho

end Nonregular

end Switch

end TopologyByExample.Forcing.MembershipModel
