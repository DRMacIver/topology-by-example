/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Model
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Bounds
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Coding
import TopologyByExample.Forcing.Boolean.Strict

/-!
# Remembering the Cohen preparation

The coding iterations require a sequence in one model, together with the
description of its labels in the preceding model. `Prepared` makes that
information available to each construction. After either choice of tree
bookkeeping the Q-set is the set of reals of the original ground.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- The two models and the sequence retained from the Cohen stage, with a Souslin tree. -/
structure Prepared (M₀ M : CTM.{u}) (d : EscapeData.{u}) : Prop extends CohenStart M₀ M d where
  /-- A tree in the prepared model. -/
  tree : ExistsBinarySouslinTreeIn M.carrier

/-- Coding after preparation, uniform in all the prepared data. -/
@[expose] def AfterCohen (x : Pattern) (sh : Bool) : Prop :=
  ∀ {M₀ M : CTM.{u}} {d : EscapeData.{u}}, Prepared M₀ M d → x.CodeStep sh M

variable {M₀ M : CTM.{u}} {d : EscapeData.{u}} {x : Pattern} {sh : Bool}

/-- Cohen forcing over GCH with a tree supplies the data for each of the three recipes. -/
theorem prepared_cohen (hg : GCHIn M₀.carrier) (ht : ExistsBinarySouslinTreeIn M₀.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOne M₀) G) :
    Prepared M₀ (M₀.extend _ hG) (cohenData hG) := by
  obtain ⟨T, hT, hST⟩ := ht
  have h := cohenStart hg hG
  exact ⟨h, T, h.sub hT, cohenPoset_preserves_binarySouslinTree M₀ aleph1In_mem hG hT hST⟩

/-- Some model is prepared over another one. -/
theorem exists_prepared : ∃ (M₀ M : CTM.{u}) (d : EscapeData.{u}), Prepared M₀ M d := by
  obtain ⟨M₀, hg, ht⟩ := exists_commonGround.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M₀ (addOne M₀) (addOne M₀).one_mem_P
  exact ⟨M₀, _, _, prepared_cohen hg ht hG⟩

/-- The first stage as a reusable construction rule, retaining the original
ground and the parameters of the Cohen family. -/
theorem prepare_cohen :
    CTM.Builds CommonGround (fun N : CTM.{u} => ∃ M₀ d, Prepared M₀ N d) := by
  apply CTM.Builds.single
  rintro W ⟨hg, ht⟩
  refine ⟨addOne W, fun G hG => ⟨?_, W, _, prepared_cohen hg ht hG⟩⟩
  exact (cohenPoset_splits aleph1In_mem
    (omega_subset_aleph1In ZFSet.omega_zero)).strict hG

/-- Use the two successive steps, retaining the final forcing. -/
theorem AfterCohen.uniform (h : x.AfterCohen.{u} sh) :
    UniformlyPresented.{u} (x.coding sh) := by
  apply prepare_cohen.step
  rintro N ⟨W, data, hp⟩
  exact (h hp).uniform (gchIn_implies_chIn hp.gch)

/-- All three iterations turn the Cantor space of the original ground into an
uncountable Q-set, with large covering. The remaining inputs specify bounding,
splitting, uniformity and preservation of the tree when requested. -/
theorem Prepared.codeAt (h : Prepared M₀ M d) {B : Book M} {I : ZFSet.{u}} {s n : Bool}
    (hr : B.Ready d I sh) (hi : IsCountableIn M.carrier I)
    (hfit : ∀ G (hG : IsGeneric (B.poset B.index_top) G),
      (s ↔ SplittingNumberEqAleph1In (M.extend _ hG).carrier) ∧
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      (n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier) ∧
      (¬ sh → ∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hG).carrier T)) :
    (splitBD s true n).CodeAt (M := M) sh (B.poset B.index_top) := by
  refine CodeAt.of_small (by cases s <;> rfl) (B.poset B.index_top) fun G hG ↦ ?_
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨hs, hb, hn, ht⟩ := hfit G hG
  refine ⟨⟨fun hsh ↦ hr.not_existsBinarySouslinTreeIn hsh hi hG, fun hS ↦ ?_⟩,
    h.existsQSetIn hr hG, fits_smallB_largeC hs hb (hr.not_meagreCoveringEqAleph1In hG) hn⟩
  by_contra hsh
  obtain ⟨T, hT, hTS⟩ := h.tree
  exact hS ⟨T, hMN hT, ht hsh T hT hTS⟩

end TopologyByExample.Forcing.UniverseProfile.Pattern
