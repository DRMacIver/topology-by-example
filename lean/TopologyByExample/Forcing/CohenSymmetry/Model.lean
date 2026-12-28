/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.CohenSymmetry.Cover
public import TopologyByExample.Forcing.CohenSymmetry.Selections
public import TopologyByExample.Forcing.Constructible.Consequences

/-!
# The internal hypothesis in a Cohen model

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X L I : ZFSet.{u}}

/-- On an ordinal the filter assumption for two columns implies the one
used in the independent submatrix theorem. -/
theorem CapturesTwo.captures (h : CapturesTwo (powersetIn N ZFSet.omega) I (ordOrder I) X L)
    (ho : I.IsOrdinal) : Captures N I columns L (Matrix X) := by
  intro E hE hsub he
  apply h E ((mem_powersetIn omega_mem).mpr ⟨hE, hsub⟩)
  intro γ hγ
  obtain ⟨i, hi, hγi, c, hc, he'⟩ := he γ hγ
  refine ⟨i, hi, (mem_ordOrder hγ hi).mpr ((ho.mem hi).subset_of_mem hγi), ?_⟩
  rcases ZFSet.mem_pair.mp hc with rfl | rfl
  · exact .inl he'
  exact .inr he'

/-- In the Cohen extension with continuum ω₂, reindex the independent
rows by all reals. -/
theorem twoColumns_extension (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Add M.carrier) G)
    (hc : ContinuumEqAleph2In (M.extend (Add M.carrier) hG).carrier) :
    let E := (M.extend (Add M.carrier) hG).carrier
    TwoColumnsIn E (powersetIn E ZFSet.omega) (aleph2In E) (ordOrder (aleph2In E)) := by
  let E := (M.extend (Add M.carrier) hG).carrier
  have hk : aleph2In E = aleph2In M.carrier :=
    ccc_aleph2In_eq M (Add M.carrier) (cohenPoset_hasCCC aleph2In_mem) hG
  have hsub : M.carrier ⊆ E := subset_genericExtension (Add M.carrier) hG.one_mem
  have hret : HasInjectionIn E (powersetIn E ZFSet.omega) (aleph2In M.carrier) := hk ▸ hc.2
  change TwoColumnsIn E _ _ _
  rw [hk]
  intro X hx L _ hl hcap
  obtain ⟨J, hj, ht⟩ := independent_submatrix M hCH hG columns_mem columns_countable hx hl
    (hcap.captures isOrdinal_aleph2In)
  obtain ⟨g, hg, hgi⟩ :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hj.mem aleph1In_mem hj.big
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_trans (powersetIn_mem omega_mem)
    (hsub aleph2In_mem) (hsub hj.mem) hret ⟨g, hsub hg, hgi⟩
  exact ⟨f, hf, realises_of_independent hfi hj.sub ht⟩


/-- Adding ω₂ Cohen reals over a model of GCH supplies both parts of the
compact Hausdorff hypothesis in one extension. -/
theorem hypothesis_extension (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (Add M.carrier) G) :
    HypothesisIn (M.extend (Add M.carrier) hG).carrier := by
  obtain ⟨hc, hp, _, _⟩ := cohenPoset_aleph2_cardinal_axioms M hGCH hG
  obtain ⟨D, hd, hcov⟩ := initial_segments hc hp
  exact ⟨_, aleph2In_mem, _, ordOrder_mem aleph2In_mem, D, hd, ordOrder_linear isOrdinal_aleph2In,
    hcov, twoColumns_extension M (gchIn_implies_chIn hGCH) hG hc⟩

/-- The two-column hypothesis holds inside a countable transitive model. -/
theorem exists_model : ∃ N : CTM.{u}, HypothesisIn N.carrier := by
  obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨G, hG, _⟩ := exists_generic M (Add M.carrier) (Add M.carrier).one_mem_P
  exact ⟨M.extend (Add M.carrier) hG, hypothesis_extension M hGCH hG⟩

end TopologyByExample.Forcing.CohenSymmetry
