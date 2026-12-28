/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import all TopologyByExample.OpenProblems.Resolved.StrongSCpNetwork
import all TopologyByExample.OpenProblems.Resolved.TopologicalGroups
import TopologyByExample.Spaces.TodorcevicStrongS
import TopologyByExample.Operators.OnePoint

/-!
# A σ-compact group of countable spread without a countable network under CH

Use the one-point compactification K of Todorčević's strong S-space.
Its finite powers are hereditarily separable by Deklan Webster's
`StrongSCpNetwork.powers`. Take the integer span of evaluations as in
`TierS.Op0081`. Each discrete subspace meets the image of each word map
in only countably many points. The same word maps present this group as
a continuous image of K^ℕ × ℕ.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
open TopologyByExample.OpenProblems.TierS.Op0081

namespace TopologyByExample.OpenProblems.Resolved.SigmaSpread

private abbrev Label := Σ n : ℕ, Fin n → ℤ

variable {X : Type} [TopologicalSpace X]

private noncomputable def word (a : Label) (x : Fin a.1 → X) : evalSpan X :=
  ∑ i, a.2 i • generator (x i)

private theorem continuous_word [RealcompactSpace X] (a : Label) :
    Continuous (word (X := X) a) :=
  continuous_finsetSum _ fun i _ =>
    (closedEmbedding_generator.continuous.comp (continuous_apply i)).zsmul _

private theorem covers (z : evalSpan X) : ∃ a : Label, z ∈ range (word a) := by
  obtain ⟨k, x, c, _, _, he⟩ := sum_representation z
  exact ⟨⟨k, c⟩, x, he⟩

private theorem sigma [CompactSpace X] [T2Space X] [Nonempty X] :
    IsLindelofSigmaSpace (evalSpan X) := by
  have : RealcompactSpace X := realcompactSpace_of_lindelofSpace
  have : Nonempty Label := ⟨⟨0, fun _ => 0⟩⟩
  obtain ⟨p, hp⟩ := exists_surjective_nat Label
  let f : (ℕ → X) × ℕ → evalSpan X := fun u => word (p u.2) (fun i => u.1 i)
  have take (j : ℕ) : Continuous (fun u : ℕ → X => fun i : Fin (p j).1 => u i.val) :=
    continuous_pi fun i : Fin (p j).1 => continuous_apply i.val
  have hc : Continuous f := continuous_prod_of_discrete_right.mpr fun j =>
    (continuous_word (p j)).comp (take j)
  refine ⟨inferInstance, ℕ → X, ℕ, inferInstance, inferInstance, Set.univ,
    fun v => f v.val, inferInstance, inferInstance, inferInstance, inferInstance,
    isClosed_univ, hc.comp continuous_subtypeVal, ?_⟩
  intro z
  obtain ⟨a, x, rfl⟩ := covers z
  obtain ⟨j, rfl⟩ := hp a
  let y (i : ℕ) : X :=
    if hi : i < (p j).1 then x ⟨i, hi⟩ else Classical.arbitrary _
  refine ⟨⟨(y, j), trivial⟩, congrArg (word (p j)) ?_⟩
  funext i
  simp [y, i.isLt]

private theorem discrete_part {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    [HereditarilySeparableSpace Y] {f : Y → Z} (hf : Continuous f)
    {D : Set Z} (hd : IsDiscrete D) : (D ∩ range f).Countable := by
  let A := D ∩ range f
  let p : (f ⁻¹' A) → A := fun x => ⟨f x.val, x.property⟩
  have hc : Continuous p := (hf.comp continuous_subtypeVal).subtype_mk _
  have hp : Function.Surjective p := by
    rintro ⟨_, ha, x, rfl⟩
    exact ⟨⟨x, ha, mem_range_self x⟩, rfl⟩
  have : SeparableSpace (f ⁻¹' A) := HereditarilySeparableSpace.out _
  have : DiscreteTopology A := (hd.mono (show A ⊆ D from inter_subset_left)).to_subtype
  exact countable_coe_iff.mp (separableSpace_iff_countable.mp (hp.denseRange.separableSpace hc))

private theorem spread [RealcompactSpace X]
    (h : ∀ n : ℕ, HereditarilySeparableSpace (Fin n → X)) :
    topSpread (evalSpan X) ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro _ ⟨D, hd, rfl⟩
  have hc (a : Label) : (D ∩ range (word a)).Countable := by
    have := h a.1
    exact discrete_part (continuous_word a) hd
  apply le_aleph0_iff_set_countable.mpr
  apply (countable_iUnion hc).mono
  intro z hz
  obtain ⟨a, ha⟩ := covers z
  exact mem_iUnion.mpr ⟨a, hz, ha⟩

/-- TBE-OP-1127 fails under CH, already for an abelian σ-compact group. -/
public theorem not_of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ At534LindelofSigmaGroupCountableSpreadCosmic := by
  have hb := TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch ch
  have := TodorcevicStrongSSpace.t2Space hb
  have := TodorcevicStrongSSpace.locallyCompactSpace hb
  let K := OnePoint TodorcevicStrongSSpace
  have : RealcompactSpace K := realcompactSpace_of_lindelofSpace
  intro hall
  have hc : IsCosmicSpace (evalSpan K) :=
    hall (Multiplicative (evalSpan K)) inferInstance (inferInstanceAs (T2Space (evalSpan K)))
      sigma (spread (StrongSCpNetwork.powers ch))
  have := Solutions.TbeOp1242.hereditarilyLindelofSpace_of_isCosmicSpace hc
  have he := (closedEmbedding_generator (X := K)).isEmbedding.comp
    (OnePoint.isOpenEmbedding_coe (X := TodorcevicStrongSSpace)).isEmbedding
  exact TodorcevicStrongSSpace.not_lindelofSpace
    ⟨he.isLindelof_iff.mpr (HereditarilyLindelofSpace.isLindelof _)⟩

end TopologyByExample.OpenProblems.Resolved.SigmaSpread
