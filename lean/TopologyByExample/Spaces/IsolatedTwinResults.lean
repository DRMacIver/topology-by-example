/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinCounterexample
public import TopologyByExample.Spaces.IsolatedTwinPowers
public import TopologyByExample.Spaces.IsolatedTwinProfile
public import TopologyByExample.Spaces.IsolatedTwinEscape

/-!
# Deleting one twin outside prescribed isolated fibres

The two kinds of deletion share the local cut basis, clopen diagonal
exceptions and obstruction to a separable compression.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins

open Set Filter Topology TopologicalSpace TwinPatches Cardinal

namespace Data

variable (D : Data)

theorem cuts : T2Space D.Space ∧ Continuous D.code ∧
    ∀ x, (𝓝 x).HasBasis (fun _ ↦ True) (D.cut x) ∧
      (∀ k, IsClopen (D.cut x k)) ∧ InjOn D.code (D.cut x 0) := by
  refine ⟨inferInstance, D.continuous_code, fun x ↦
    ⟨D.cut_basis x, D.cut_clopen x, fun a ha b hb he ↦ ?_⟩⟩
  exact Subtype.ext (D.system.sheet_inj _ ha.1 hb.1 he)

theorem tests (hs : D.Selective) :
    (SubmetrizableSpace D.Space ↔ D.extra.Countable) ∧
      (SeparableCompression D.Space ↔ D.extra.Countable) :=
  ⟨D.submetrizable_iff hs, D.compression_iff hs⟩

theorem card_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) : #D.Space = ℵ₁ := D.size.trans h

theorem card_not_ch (h : (𝔠 : Cardinal.{0}) ≠ ℵ₁) : ¬#D.Space = ℵ₁ :=
  fun e ↦ h (D.size.symm.trans e)

end Data

theorem countable_of_size {A : Set Code} (he : #A = ℵ₀) : A.Countable :=
  le_aleph0_iff_set_countable.mp he.le

theorem uncountable_of_first {A : Set Code} (he : #A = ℵ₁) : ¬A.Countable :=
  fun h ↦ aleph0_lt_aleph_one.not_ge (he.symm.trans_le h.le_aleph0)

theorem uncountable_of_full {A : Set Code} (he : #A = 𝔠) : ¬A.Countable :=
  fun h ↦ aleph0_lt_continuum.not_ge (he.symm.trans_le h.le_aleph0)

end TopologyByExample.IsolatedTwins
