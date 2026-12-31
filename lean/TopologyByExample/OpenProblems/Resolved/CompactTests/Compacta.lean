/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactTests.Local
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A countably tight nonseparable space with metrizable compacta in each Cₚ

Assuming CH, take the transpose of a generic family with suitable initial
segments. Compactness upgrades the finite patterns to the separation of
a condensation point from all other points of an uncountable subspace.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CompactTests

@[expose] public noncomputable section

local notation "Ω" => OmegaOne
open FinallyDense

open TopologicalSpace Cardinal

/-- Only metrizable compact sets occur in the pointwise function space of
any subspace of a rich family. -/
theorem Rich.metrizable {Y : Type} [TopologicalSpace Y] {x : Ω → Cube}
    {p : Y → Ω} (hx : Rich x) (he : IsEmbedding (x ∘ p))
    {K : Set (CpSpace Y)} (hk : IsCompact K) : MetrizableSpace K := by
  classical
  by_contra hn
  obtain ⟨A, hu, ε, hε, h⟩ := shatter hx he hk hn
  let q (b : A) := p b.val
  have hi : Injective q := fun _ _ e ↦ Subtype.ext (he.injective (congrArg x e))
  obtain ⟨a, ha⟩ := hx.cluster q fun α ↦ (OmegaOne.countable_Iio α).preimage hi
  let e (α : Ω) := decide (α = q a)
  let D (b : A) : Set (K × K) :=
    if e (q b) then {v | ε ≤ gap v b.val} else {v | gap v b.val ≤ ε / 2}
  have hd (b) : IsClosed (D b) := by
    unfold D
    split
    · exact isClosed_le continuous_const (gap_right _)
    exact isClosed_le (gap_right _) continuous_const
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨v, -, hv⟩ := isCompact_univ.inter_iInter_nonempty D hd (by
    intro B
    obtain ⟨v, hv⟩ := h B e
    refine ⟨v, mem_univ _, mem_iInter₂.mpr fun b hb ↦ ?_⟩
    by_cases he : e (p b.val) <;> simpa [D, q, he] using hv b hb)
  have hg : ε ≤ gap v a.val := by simpa [D, e] using mem_iInter.mp hv a
  obtain ⟨F, hf⟩ := cylinder he a.val (isOpen_lt (continuous_const (y := ε / 2)) (gap_left v))
    ((half_lt_self hε).trans_le hg)
  apply ha F
  refine (countable_singleton a).mono fun b hb ↦ ?_
  by_contra hn
  have hq : q b ≠ q a := fun he ↦ hn (hi he)
  have ht : gap v b.val ≤ ε / 2 := by simpa [D, e, hq] using mem_iInter.mp hv b
  exact ht.not_gt (hf b.val hb)

/-- Under CH, the space required in TBE-OP-1474 can be chosen
Fréchet–Urysohn. -/
theorem example_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ ¬ SeparableSpace X ∧
      FrechetUrysohnSpace X ∧ ∀ (Y : Set X) (K : Set (CpSpace Y)),
        IsCompact K → MetrizableSpace K := by
  obtain ⟨x, hx, hd, ht⟩ := exists_rich h
  choose p hp using fun z : range x ↦ z.property
  refine ⟨range x, inferInstance, inferInstance, ?_, ?_, ?_⟩
  · rintro ⟨A, hc, ha⟩
    obtain ⟨i, hi⟩ := OmegaOne.bddAbove_of_countable (hc.image p)
    obtain ⟨j, hj⟩ := exists_gt i
    let e (z : range x) := z.val j
    have he : Continuous e := (continuous_apply j).comp continuous_subtypeVal
    obtain ⟨z, hz, he'⟩ := ha.exists_mem_open ((isOpen_discrete {(1 : ZMod 2)}).preimage he)
      ⟨⟨x j, mem_range_self _⟩, hd j⟩
    change z.val j = 1 at he'
    rw [← hp z, ht (p z) j ((hi (mem_image_of_mem _ hz)).trans_lt hj)] at he'
    exact zero_ne_one he'
  · refine TightSigma.frechet_of_support ?_
    rintro _ ⟨α, rfl⟩
    exact (OmegaOne.countable_Iic α).mono fun i hi ↦ le_of_not_gt fun hl ↦ hi (ht α i hl)
  intro Y K hk
  refine hx.metrizable (p := fun y : Y ↦ p y.val) ?_ hk
  have h : x ∘ (fun y : Y ↦ p y.val) = fun y ↦ y.val.val := funext fun y ↦ hp y.val
  rw [h]
  exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

/-- TBE-OP-1474 has a positive answer under CH. -/
theorem op1474 (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TkachukCpOpenProblems.ZfcNonseparableCountablyTightAllSubspaceCpCompactaMetrizable := by
  obtain ⟨X, t, hT, hn, hf, hk⟩ := example_ch h
  refine ⟨X, t, hT, hn, ⟨fun S y hy ↦ ?_⟩, hk⟩
  obtain ⟨u, hu, h⟩ := mem_closure_iff_seq_limit.mp hy
  exact ⟨range u, range_subset_iff.mpr hu, countable_range _,
    mem_closure_of_tendsto h (Eventually.of_forall (fun n ↦ mem_range_self n))⟩

assert_standard_axioms op1474

end

end TopologyByExample.OpenProblems.Resolved.CompactTests
