/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoTorusExamples
public import TopologyByExample.Spaces.AlphaTwoTorusLarge
public import TopologyByExample.Spaces.AlphaTwoTorusCompact
public import TopologyByExample.Spaces.AlphaTwoGroup
public import TopologyByExample.Spaces.AlphaTwoSparseGroup

/-!
# Two gaps for connected pseudocompact Ramsey groups

The group of finite-coordinate binary functions on the sparse
tower and the group defined by triangular selections have opposite
behaviour at α₂. Embed each in the torus and take translated copies.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology Cardinal

namespace TopologyByExample.Alpha.Torus

open CardinalCharacteristics OpenProblems.Solutions.OkunevProduct

/-- The sparse tower supplies a countable base group with α₂ but without α₁.₅. -/
theorem two_gap (h : pseudoIntersectionNumber = boundingNumber) :
    ∃ b : Base, b.Two ∧ Countable b.group := by
  obtain ⟨B, -, -, hc, hi, -, hs, hr, hn, -⟩ := SparseScale.boolean_group h
  have hb : #B ≤ 𝔠 := by
    refine (mk_set_le _).trans ?_
    simp only [GammaPair.Bits, mk_arrow, mk_nat, mk_bool, lift_id, two_power_aleph0]
    exact le_rfl
  obtain ⟨b, ⟨e⟩⟩ := binary hb (f := (Hgrp B).subtype) IsEmbedding.subtypeVal hr
  exact ⟨b, ⟨(space_iff e).mp hs.alphaTwo, fun h ↦ hn ((space_iff e).mpr h)⟩,
    e.symm.injective.countable⟩

open RamseyGroup in
private theorem characters_small (h : pseudoIntersectionNumber = 𝔠) : #(characters h) ≤ 𝔠 := by
  have hf : #C ≤ #(V → F) :=
    ⟨⟨fun c ↦ ⇑c, fun _ _ he ↦ AddMonoidHom.ext (congrFun he)⟩⟩
  refine (mk_set_le _).trans (hf.trans ?_)
  rw [mk_arrow, lift_id, lift_id]
  exact ((power_le_power_right mk_le_aleph0).trans
    (power_le_power_left aleph0_pos.ne' mk_le_aleph0)).trans_eq
    aleph0_power_aleph0

/-- The group constructed by triangular selection supplies a countable
base with α₃ but without α₂. -/
theorem three_gap (h : pseudoIntersectionNumber = 𝔠) :
    ∃ b : Base, b.Three ∧ Countable b.group := by
  obtain ⟨b, ⟨e⟩⟩ := binary (characters_small h) (f := RamseyGroup.eval h)
    (RamseyGroup.embedding h) (RamseyGroup.ramsey h)
  exact ⟨b, fun hb ↦ RamseyGroup.not_alpha_two h ((space_iff e).mpr hb),
    e.symm.injective.countable⟩

/-- The extension of the sparse tower input has the same α₂ gap. -/
theorem two_gap_extension (h : pseudoIntersectionNumber = boundingNumber) :
    ∃ b : Base, b.Two ∧ Countable b.group ∧ Space .two b.Carrier ∧ ¬Space .half b.Carrier :=
  let ⟨b, hb, hc⟩ := two_gap h
  ⟨b, hb, hc, b.alpha_two hb, b.not_half hb⟩

/-- The extension of the triangular selection input has α₃ but not α₂. -/
theorem three_gap_extension (h : pseudoIntersectionNumber = 𝔠) :
    ∃ b : Base, b.Three ∧ Countable b.group ∧ Space .three b.Carrier ∧ ¬Space .two b.Carrier :=
  let ⟨b, hb, hc⟩ := three_gap h
  ⟨b, hb, hc, b.alpha_three, b.not_two hb⟩

/-- The two chosen inputs use the same axiom, although the α₂ gap only needs 𝔭 = 𝔟. -/
theorem both (h : pseudoIntersectionNumber = 𝔠) :
    (∃ b : Base, b.Two ∧ Countable b.group) ∧ ∃ b : Base, b.Three ∧ Countable b.group :=
  ⟨two_gap (h.trans (boundingNumber_eq_continuum_of_p_eq_c h).symm), three_gap h⟩

end TopologyByExample.Alpha.Torus
