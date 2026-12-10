/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FedorchukDim.Correction

/-!
# Monotonicity of `L-Ind` and `tr-L-Ind` under homotopy domination

If an ANR-compactum `L₁` is homotopy dominated by `L₂`, then on every normal space `X` we have
`L₁-Ind X ≤ L₂-Ind X` (`lIndLe_of_dominated`) and `tr-L₁-Ind X ≤ tr-L₂-Ind X`
(`trLIndLe_of_dominated`). The witness for `L₁` is the witness for `L₂` restricted to closed sets:
in a step for a closed set `S`, a map `f` on `S ∩ F` is pushed to `L₂`, the `L₂`-step gives an open
`U` and an extension over `S ∩ U`, and `exists_correction` turns that extension into an extension
of `f` over the same `S ∩ U`; the residual set `S \ U` is again closed.

This answers V. V. Fedorchuk's Question 8.5 of *Questions on dimensions modulo simplicial
complexes. I. Finite-dimensional spaces*, Questions Answers Gen. Topology 28 (2010) 1–25 (whose
Proposition 8.4 treats hereditarily normal spaces), and Question 3.3 of *III. Transfinite
dimensions*, same volume, 109–132 (Proposition 3.4 there). The source states these questions for
classes of ANR-compacta; `classLIndLe_of_dominated`, `classLIndLe_iff_of_dominated` and
`classTrLIndLe_of_dominated` are the class versions, proved by the same argument applied to each
member. The correction-on-the-given-domain argument was proposed by an AI model
(OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and was checked by the agents and
by Lean. It is not claimed to be new, and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

open TopologyByExample.OpenProblems.QagtPartQ1

/-- If the ANR-compactum `L₁` is homotopy dominated by `L₂`, then `L₂-Ind X ≤ n` implies
`L₁-Ind X ≤ n` for every normal space `X`. -/
theorem lIndLe_of_dominated {L₁ L₂ : Type} [TopologicalSpace L₁] [TopologicalSpace L₂]
    (hL₁ : IsANRCompact L₁) (hdom : IsHomotopyDominated L₁ L₂)
    {X : Type} [TopologicalSpace X] [NormalSpace X] {n : ℕ} (h : LIndLe n L₂ X) :
    LIndLe n L₁ X := by
  obtain ⟨u, v, H, hu, hv, hH, hH0, hH1⟩ := hdom
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  refine ⟨fun k S => IsClosed S ∧ R k S, ⟨isClosed_univ, hroot⟩, fun S hS => hbase S hS.2, ?_⟩
  rintro k S ⟨hSc, hRS⟩ F hF f hf
  obtain ⟨U, hU, hSFU, ⟨g, hg, hgf⟩, hR⟩ := hstep k S hRS F hF (u ∘ f) (hu.comp hf)
  obtain ⟨k', hk', hk'f⟩ := exists_correction hL₁ hv hH hH0 hH1
    (A := S ∩ F) (W := S ∩ U) (hSc.inter hF)
    (fun x hx => ⟨hx.1, hSFU hx⟩) f hf g hg hgf
  exact ⟨U, hU, hSFU, ⟨k', hk', hk'f⟩, hSc.sdiff hU, hR⟩

/-- If the ANR-compactum `L₁` is homotopy dominated by `L₂`, then `tr-L₂-Ind X ≤ α` implies
`tr-L₁-Ind X ≤ α` for every normal space `X`. -/
theorem trLIndLe_of_dominated {L₁ L₂ : Type} [TopologicalSpace L₁] [TopologicalSpace L₂]
    (hL₁ : IsANRCompact L₁) (hdom : IsHomotopyDominated L₁ L₂)
    {X : Type} [TopologicalSpace X] [NormalSpace X] {α : Ordinal} (h : TrLIndLe α L₂ X) :
    TrLIndLe α L₁ X := by
  obtain ⟨u, v, H, hu, hv, hH, hH0, hH1⟩ := hdom
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  refine ⟨fun β S => IsClosed S ∧ R β S, ⟨isClosed_univ, hroot⟩, fun S hS => hbase S hS.2, ?_⟩
  rintro β S hβ ⟨hSc, hRS⟩ F hF f hf
  obtain ⟨U, hU, hSFU, ⟨g, hg, hgf⟩, γ, hγ, hR⟩ :=
    hstep β S hβ hRS F hF (u ∘ f) (hu.comp hf)
  obtain ⟨k', hk', hk'f⟩ := exists_correction hL₁ hv hH hH0 hH1
    (A := S ∩ F) (W := S ∩ U) (hSc.inter hF)
    (fun x hx => ⟨hx.1, hSFU hx⟩) f hf g hg hgf
  exact ⟨U, hU, hSFU, ⟨k', hk', hk'f⟩, γ, hγ, hSc.sdiff hU, hR⟩

/-- **Class version.** Let `ℒ₁ = (L₁ i)` and `ℒ₂ = (L₂ j)` be families of spaces, each `L₁ i` an
ANR-compactum homotopy dominated by some `L₂ j` (Fedorchuk's `ℒ₁ ≤_h ℒ₂`). Then `ℒ₂-Ind X ≤ n`
implies `ℒ₁-Ind X ≤ n` for every normal space `X`. -/
theorem classLIndLe_of_dominated {ι₁ ι₂ : Type} {L₁ : ι₁ → Type} {L₂ : ι₂ → Type}
    {t₁ : ∀ i, TopologicalSpace (L₁ i)} {t₂ : ∀ j, TopologicalSpace (L₂ j)}
    (hL₁ : ∀ i, @IsANRCompact (L₁ i) (t₁ i))
    (hdom : ∀ i, ∃ j, @IsHomotopyDominated (L₁ i) (L₂ j) (t₁ i) (t₂ j))
    {X : Type} [TopologicalSpace X] [NormalSpace X] {n : ℕ} (h : ClassLIndLe n L₂ t₂ X) :
    ClassLIndLe n L₁ t₁ X := by
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  refine ⟨fun k S => IsClosed S ∧ R k S, ⟨isClosed_univ, hroot⟩, fun S hS => hbase S hS.2, ?_⟩
  rintro k S ⟨hSc, hRS⟩ i F hF f hf
  obtain ⟨j, hdij⟩ := hdom i
  let _ := t₁ i
  let _ := t₂ j
  obtain ⟨u, v, H, hu, hv, hH, hH0, hH1⟩ := hdij
  obtain ⟨U, hU, hSFU, ⟨g, hg, hgf⟩, hR⟩ := hstep k S hRS j F hF (u ∘ f) (hu.comp hf)
  obtain ⟨k', hk', hk'f⟩ := exists_correction (hL₁ i) hv hH hH0 hH1
    (A := S ∩ F) (W := S ∩ U) (hSc.inter hF)
    (fun x hx => ⟨hx.1, hSFU hx⟩) f hf g hg hgf
  exact ⟨U, hU, hSFU, ⟨k', hk', hk'f⟩, hSc.sdiff hU, hR⟩

/-- **Class version, mutual domination.** If every member of each of the families `ℒ₁`, `ℒ₂` of
ANR-compacta is homotopy dominated by some member of the other, then `ℒ₁-Ind X ≤ n` if and only if
`ℒ₂-Ind X ≤ n`, for every normal space `X`. -/
theorem classLIndLe_iff_of_dominated {ι₁ ι₂ : Type} {L₁ : ι₁ → Type} {L₂ : ι₂ → Type}
    {t₁ : ∀ i, TopologicalSpace (L₁ i)} {t₂ : ∀ j, TopologicalSpace (L₂ j)}
    (hL₁ : ∀ i, @IsANRCompact (L₁ i) (t₁ i)) (hL₂ : ∀ j, @IsANRCompact (L₂ j) (t₂ j))
    (h₁₂ : ∀ i, ∃ j, @IsHomotopyDominated (L₁ i) (L₂ j) (t₁ i) (t₂ j))
    (h₂₁ : ∀ j, ∃ i, @IsHomotopyDominated (L₂ j) (L₁ i) (t₂ j) (t₁ i))
    {X : Type} [TopologicalSpace X] [NormalSpace X] {n : ℕ} :
    ClassLIndLe n L₁ t₁ X ↔ ClassLIndLe n L₂ t₂ X :=
  ⟨classLIndLe_of_dominated hL₂ h₂₁, classLIndLe_of_dominated hL₁ h₁₂⟩

/-- **Class version, transfinite.** If each member of the family `ℒ₁` is an ANR-compactum
homotopy dominated by some member of `ℒ₂`, then `tr-ℒ₂-Ind X ≤ α` implies `tr-ℒ₁-Ind X ≤ α` for
every normal space `X`. -/
theorem classTrLIndLe_of_dominated {ι₁ ι₂ : Type} {L₁ : ι₁ → Type} {L₂ : ι₂ → Type}
    {t₁ : ∀ i, TopologicalSpace (L₁ i)} {t₂ : ∀ j, TopologicalSpace (L₂ j)}
    (hL₁ : ∀ i, @IsANRCompact (L₁ i) (t₁ i))
    (hdom : ∀ i, ∃ j, @IsHomotopyDominated (L₁ i) (L₂ j) (t₁ i) (t₂ j))
    {X : Type} [TopologicalSpace X] [NormalSpace X] {α : Ordinal}
    (h : ClassTrLIndLe α L₂ t₂ X) : ClassTrLIndLe α L₁ t₁ X := by
  obtain ⟨R, hroot, hbase, hstep⟩ := h
  refine ⟨fun β S => IsClosed S ∧ R β S, ⟨isClosed_univ, hroot⟩, fun S hS => hbase S hS.2, ?_⟩
  rintro β S hβ ⟨hSc, hRS⟩ i F hF f hf
  obtain ⟨j, hdij⟩ := hdom i
  let _ := t₁ i
  let _ := t₂ j
  obtain ⟨u, v, H, hu, hv, hH, hH0, hH1⟩ := hdij
  obtain ⟨U, hU, hSFU, ⟨g, hg, hgf⟩, γ, hγ, hR⟩ :=
    hstep β S hβ hRS j F hF (u ∘ f) (hu.comp hf)
  obtain ⟨k', hk', hk'f⟩ := exists_correction (hL₁ i) hv hH hH0 hH1
    (A := S ∩ F) (W := S ∩ U) (hSc.inter hF)
    (fun x hx => ⟨hx.1, hSFU hx⟩) f hf g hg hgf
  exact ⟨U, hU, hSFU, ⟨k', hk', hk'f⟩, γ, hγ, hSc.sdiff hU, hR⟩

end TopologyByExample.OpenProblems.Solutions.FedorchukDim
