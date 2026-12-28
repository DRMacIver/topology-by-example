/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MixedIteration.CccOrder
public import TopologyByExample.Forcing.OpenColouring.CliqueMap
import TopologyByExample.Forcing.OpenColouring.Avoiding

/-!
# An order on `ω₁` which adds an uncountable clique

Assume `CH`, and let `X` be a set of reals of size at most `ℵ₁` with an open symmetric colouring
which is not a countable union of sets without pairs of the first colour. We code the points of `X`
by countable ordinals. Then there is an order on `ω₁` with the countable chain condition which has a
clique map for the pairs of the first colour (`exists_isCccOrder_cliqueMap`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- **The order for an open colouring.** -/
theorem exists_isCccOrder_cliqueMap {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M)
    {X B A idx : ZFSet.{u}} (hX : X ∈ M) (hB : B ∈ M) (hXs : X ⊆ omegaFunsIn M) (hi : idx ∈ M)
    (hii : IsInjection X (aleph1In M) idx) (hsymm : OCABasisSymm B)
    (hnot : ¬ OCASigmaK1HomIn M X B)
    (hA : ∀ x ∈ X, ∀ x' ∈ X, x ≠ x' → OCAOpenPair B x x' →
      ZFSet.pair (apply idx x) (apply idx x') ∈ A) :
    ∃ R ∈ M, R ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧ Book.IsCccOrder M (aleph1In M) R ∧
      ∃ e ∈ M, IsCliqueMap (aleph1In M) A R e := by
  obtain ⟨e, he, hef, hes⟩ := oca_ch_enum_cntFinSeqs hCH hX ⟨idx, hi, hii⟩
  obtain ⟨y, hy, hyi, hya⟩ := oca_build_y_seq hX hB he hef hnot
  obtain ⟨Q₀, hQ₀, hQc⟩ := exists_isCliquePoset hX hB hy hXs hsymm hyi hes hya
  obtain ⟨r, Q, hQ, hQc, hQu⟩ := hQ₀.exists_unbounded hQc hy hyi hi hii
  obtain ⟨π, hπ, R, hR, hπf, -, hπs, hRs, hRπ, hRc⟩ :=
    Book.exists_isCccOrder Q hQ.hasInjectionIn hQc
  exact ⟨R, hR, hRs, hRc, hQ.exists_cliqueMap hy hyi hi hii hQu hA hπ hπf hπs hRπ⟩

end TopologyByExample.Forcing
