/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import all TopologyByExample.OpenProblems.Resolved.ClosedSeparablePFA
import TopologyByExample.OpenProblems.Resolved.CompactHereditaryCardinals
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067

/-!
# Function spaces of countable spread under the Proper Forcing Axiom

Let `X` be a Tychonoff space for which `C_p(X)` has countable spread. Under the Proper Forcing
Axiom all finite powers of `X` are hereditarily Lindelöf. We deduce that the countable power of
`C_p(X)` is hereditarily separable and hereditarily Lindelöf, and that `X`, which embeds in
`C_p(C_p(X))`, is hereditarily separable. In particular `X` is separable and countably tight.

These are the positive answers to TBE-OP-1106, TBE-OP-1469 and TBE-OP-1470, which are Open Problems
4.4.22, 4.4.23 and 4.4.24 in volume 2 of Tkachuk's *A Cp-Theory Problem Book* without their
additional hypotheses.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.CountableSpreadPFA

open TopologyByExample.SetTheory SpreadPowers TkachukCpOpenProblems ClosedSeparablePFA

variable {X : Type} [TopologicalSpace X] [T35Space X]

private theorem powers (hPFA : PFA) (h : topSpread (CpSpace X) ≤ Cardinal.aleph0) : Powers X :=
  have : CountableSpread (CpSpace X) :=
    ⟨fun _ hs ↦ Solutions.TbeOp0179.countable_of_isDiscrete h hs⟩
  powers_of_cp hPFA

/-- If `C_p(X)` has countable spread, then `X` is hereditarily separable. -/
private theorem hereditarilySeparable (hPFA : PFA)
    (h : topSpread (CpSpace X) ≤ Cardinal.aleph0) : HereditarilySeparableSpace X := by
  have hs : HereditarilySeparableSpace (CpSpace (CpSpace X)) := ((powers hPFA h).cp hPFA).separable
  let e : X → CpSpace (CpSpace X) := fun x ↦
    ⟨fun f ↦ f.val x, (continuous_apply x).comp continuous_subtypeVal⟩
  have hec : Continuous e :=
    continuous_induced_rng.2 (continuous_pi fun f : CpSpace X ↦ f.property)
  have he : IsEmbedding e := by
    refine IsInducing.isEmbedding (isInducing_iff_nhds.2 fun x ↦ le_antisymm
      (tendsto_iff_comap.1 (hec.tendsto x)) fun U hU ↦ ?_)
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
    obtain ⟨f, hf, hfx, hfV⟩ := CompletelyRegularSpace.completely_regular x Vᶜ hV.isClosed_compl
      (not_not.2 hxV)
    let g : CpSpace X := ⟨fun z ↦ f z, continuous_subtypeVal.comp hf⟩
    have hW : {φ : CpSpace (CpSpace X) | φ.val g < 1} ∈ 𝓝 (e x) := by
      refine (isOpen_Iio.preimage ((continuous_apply g).comp continuous_subtypeVal)).mem_nhds ?_
      change (f x : ℝ) < 1
      simp [hfx]
    refine mem_comap.2 ⟨_, hW, fun z hz ↦ hVU (by_contra fun hzV ↦ ?_)⟩
    have hz1 : (f z : ℝ) < 1 := hz
    simp [hfV hzV] at hz1
  refine ⟨fun S ↦ ?_⟩
  have := hs.out (e '' S)
  exact (he.homeomorphImage S).symm.surjective.denseRange.separableSpace
    (he.homeomorphImage S).symm.continuous

/-- **TBE-OP-1106**, positive answer under the Proper Forcing Axiom. -/
public theorem op1106 (hPFA : PFA) : MaNotChCpCountableSpreadImpliesOmegaPowerHlHs :=
  fun X _ _ h ↦ by
    have hs : HereditarilySeparableSpace (ℕ → CpSpace X) := (powers hPFA h).separable_power
    have := countableSpread_of_hereditarilySeparable (X := ℕ → CpSpace X)
    exact ⟨NoS.pfa_regular hPFA, hs⟩

/-- **TBE-OP-1469**, positive answer under the Proper Forcing Axiom. -/
public theorem op1469 (hPFA : PFA) : MaNotChCpCountableSpreadImpliesCountablyTight :=
  fun X _ _ h ↦ ⟨fun A x hx ↦ by
    have := (hereditarilySeparable hPFA h).out A
    obtain ⟨D, hD, hDd⟩ := exists_countable_dense A
    refine ⟨Subtype.val '' D, by simp, hD.image _, ?_⟩
    have h1 : A ⊆ closure (Subtype.val '' D) := fun a ha ↦ by
      have := image_closure_subset_closure_image (continuous_subtypeVal (p := (· ∈ A))) (s := D)
      exact this ⟨⟨a, ha⟩, hDd _, rfl⟩
    exact closure_minimal h1 isClosed_closure hx⟩

/-- **TBE-OP-1470**, positive answer under the Proper Forcing Axiom. -/
public theorem op1470 (hPFA : PFA) : MaNotChCpCountableSpreadImpliesSeparable := fun X _ _ h ↦ by
  have := (hereditarilySeparable hPFA h).out univ
  exact (Homeomorph.Set.univ X).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ X).continuous

end TopologyByExample.OpenProblems.Resolved.CountableSpreadPFA
