/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Wip.FiniteT0FullGroupCertBasic

/-!
# Perfectness of the presented group for `22851dff`

The two generators vanish in the abelianization, as certified by the original relators
and the commutators of the generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert.Examples

/-- The recipe presentation for finite-space sample `22851dff`. -/
def sample22851dff : Pres := ⟨2, [[1, 2, 2, 1, 2, 1, 1, 3, 3, 1], [1, 1, 1, 2, 2, 1, 3, 1, 2, 0,
    3]]⟩

private def sample22851dffAbelianizationDerivation : Derivation :=
  ⟨[
    [
      [1, 2, 2, 1, 2, 1, 1, 3, 3, 1], [1, 1, 1, 2, 2, 1, 3, 1, 2, 0, 3], [0, 0, 1, 1],
      [0, 2, 1, 3], [2, 0, 3, 1], [2, 2, 3, 3], [2, 1, 3, 0], [1, 2, 0, 3], [2, 0, 3, 1],
      [1, 1, 1, 1, 1, 2], [1, 1, 1, 1, 2, 1], [1, 1, 1, 2, 1, 1], [1, 1, 2, 1, 1, 1], [0],
      [1, 1, 2], [1]],
    [
      [2]]],
  [
    [⟨[1], 3, false⟩], [⟨[], 6, true⟩], [⟨[0], 7, false⟩],
    [⟨[1, 1, 1, 1], 6, true⟩, ⟨[1, 1, 1], 6, true⟩, ⟨[1, 1, 1, 2], 6, true⟩, ⟨[1, 1, 1, 2, 2], 6,
      true⟩, ⟨[1, 1], 6, true⟩, ⟨[1, 1, 2], 6, true⟩, ⟨[1, 1, 2, 2], 6, true⟩, ⟨[1], 6, true⟩,
        ⟨[1, 2], 6, true⟩, ⟨[], 0, false⟩],
    [⟨[0], 9, false⟩], [⟨[0], 10, false⟩], [⟨[0], 11, false⟩],
    [⟨[], 8, true⟩, ⟨[0, 0], 6, true⟩, ⟨[], 11, true⟩, ⟨[], 1, false⟩],
    [⟨[], 12, false⟩, ⟨[], 13, false⟩, ⟨[], 13, false⟩, ⟨[], 13, false⟩], [⟨[], 13, true⟩],
    [⟨[], 15, true⟩, ⟨[], 15, true⟩, ⟨[], 14, false⟩]]⟩

private theorem sample22851dffAbelianizationDerivation_check :
    sample22851dffAbelianizationDerivation.check sample22851dff.withComm = true :=
  by decide +kernel

/-- The abelianization of the sample's group is trivial. -/
theorem sample22851dff_perfect : commutator sample22851dff.Group = ⊤ :=
  commutator_eq_top_of_trivialCheck_withComm sample22851dffAbelianizationDerivation_check
    (cl := [
      [⟨[], 13, false⟩], [⟨[], 16, false⟩]]) (by decide +kernel)

/-- For this perfect group, commutativity is equivalent to triviality. -/
theorem sample22851dff_isMulCommutative_iff :
    IsMulCommutative sample22851dff.Group ↔ Subsingleton sample22851dff.Group := by
  constructor
  · intro h
    have hb := (commutator_eq_bot_iff sample22851dff.Group).mpr h
    have he : (⊤ : Subgroup sample22851dff.Group) = ⊥ := sample22851dff_perfect.symm.trans hb
    exact ⟨fun x y => by
      have hx : x ∈ (⊥ : Subgroup sample22851dff.Group) := he ▸ Subgroup.mem_top x
      have hy : y ∈ (⊥ : Subgroup sample22851dff.Group) := he ▸ Subgroup.mem_top y
      simp only [Subgroup.mem_bot.mp hx, Subgroup.mem_bot.mp hy]⟩
  · intro h
    exact ⟨⟨fun x y => h.elim _ _⟩⟩

assert_standard_axioms sample22851dff_perfect

end TopologyByExample.GroupCert.Examples
