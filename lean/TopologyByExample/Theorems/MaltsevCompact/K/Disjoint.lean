/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Vanishing

/-!
# Equivariant K of a disjoint compact union

Classes over a disjoint union are determined by their two restrictions.
A class on either component has a canonical extension by zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Cover

variable {f : Base.Map X Z} {g : Base.Map Y Z}

theorem vanish_disjoint (h : Cover f g) (hf : Injective f) (hg : Injective g)
    (hd : ∀ x y, f x ≠ g y) {q : K₀ Z} (ha : pull f q = 0) (hb : pull g q = 0) : q = 0 := by
  obtain ⟨E,W,hq,⟨a⟩⟩ := represent_trivial f ha
  rw [hq, map_sub, pull_k, pull_k] at hb
  obtain ⟨V, hv⟩ := stable (sub_eq_zero.mp hb)
  let P := E.add (.full Z V)
  let U := W.add V
  let a' : Bridge (P.pull f) (.full X U) := a.add (.ident (.full X V))
  obtain ⟨b⟩ := Bridge.nonempty hv
  let b' : Bridge (P.pull g) (.full Y U) := b
  have hi : P.Iso (.full Z U) := h.descend a' b'
    (fun _ _ e _ _ ↦ congrArg (fun x ↦ a'.f.a x _) (hf e))
    (fun _ _ e _ _ ↦ congrArg (fun y ↦ b'.f.a y _) (hg e))
    (fun x y e ↦ (hd x y e).elim)
  have he : k E + k (Bundle.full Z V) = k (Bundle.full Z W) + k (Bundle.full Z V) :=
    (k_add _ _).symm.trans (hi.eq.trans (k_add (Bundle.full Z W) (Bundle.full Z V)))
  exact hq.trans (sub_eq_zero.mpr (add_right_cancel he))

theorem extend_disjoint (h : Cover f g) (hf : Injective f) (hd : ∀ x y, f x ≠ g y)
    (q : K₀ X) : ∃ r : K₀ Z, pull f r = q ∧ pull g r = 0 := by
  have ext (E : Bundle X) : ∃ r : K₀ Z, pull f r = k E ∧ pull g r = 0 := by
    let c : Idem E.V := ⟨0, fun _ ↦ rfl, fun t _ ↦ (map_zero (E.V.act t)).symm⟩
    obtain ⟨P,hp,hq⟩ := h.projectors E c (fun _ _ e ↦ congrArg E.p (hf e))
      (fun x y e ↦ (hd x y e).elim)
    exact ⟨k P, by rw [pull_k, hp], by rw [pull_k, hq]; exact Bundle.null_zero Y E.V⟩
  obtain ⟨E,F,rfl⟩ := represent q
  obtain ⟨a,ha,ea⟩ := ext E
  obtain ⟨b,hb,eb⟩ := ext F
  exact ⟨a-b, by rw [map_sub, ha, hb], by rw [map_sub, ea, eb, sub_zero]⟩

end Cover

end TopologyByExample.MaltsevCompact.K
