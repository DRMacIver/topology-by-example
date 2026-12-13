/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
/-!
# Normal product characterizations of metrizability

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.Morita

/-- Morita's conjecture M(b) [van-mill-reed-1990-open-problems, Ch. 10, M(b), p. 189]: is a normal
`T₁` space `X` metrizable whenever `X × Y` is normal for every normal `T₁` space `Y` whose product
with every metrizable space is normal? -/
def MoritaConjectureB : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
      NormalSpace (X × Y)) →
    MetrizableSpace X

/-- Morita's conjecture M(c) [van-mill-reed-1990-open-problems, Ch. 10, M(c), p. 189]: is a normal
`T₁` space `X` metrizable and `σ`-locally compact whenever `X × Y` is normal for every normal `T₁`
countably paracompact space `Y`? -/
def MoritaConjectureC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      CountablyParacompactSpace Y → NormalSpace (X × Y)) →
    MetrizableSpace X ∧
      ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ LocallyCompactSpace (F n)) ∧ ⋃ n, F n = univ

end TopologyByExample.Morita
