/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Rows.Local
public import TopologyByExample.Forcing.Symmetric.WellOrdering
public import TopologyByExample.Forcing.Cardinals.CountableUnions

/-!
# Countable unions with finite supports

Even when countable choice fails, a well-orderable family of
well-orderable sets has pointwise supported union. Thus short sequences
of its members descend. In particular, when the full extension adds no
countable sequences of ground objects, countable unions of countable sets
are countable in the symmetric extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Symmetric.RowForcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {D f B : ZFSet.{u}} {R : RowForcing M}

namespace FiniteSupports

variable {F κ : ZFSet.{u}} (hs : R.FiniteSupports) (hM : M.Countable)
  (hG : IsGeneric R.poset G)

include hs hM hG

/-- There is no need to choose well-orderings simultaneously. -/
theorem pointwise_sUnion (hf : F ∈ R.system.extension G)
    (hw : WellOrderableIn (R.system.extension G) F)
    (hk : ∀ w ∈ F, WellOrderableIn (R.system.extension G) w) :
    ∃ a, R.system.Pointwise G a (ZFSet.sUnion F) := by
  let inst := R.system.model hG
  have hord {I : ZFSet.{u}} (hi : I ∈ R.system.extension G) (ho : I.IsOrdinal) : I ∈ M :=
    (isOrdinal_mem_genericExtension_iff hG ho).mp (R.system.subset_generic G hi)
  obtain ⟨I, hi, ho, f, hf', hfn, hon⟩ := hw
  obtain ⟨φ, hφ, rfl⟩ := System.mem_extension.mp hf'
  obtain ⟨a, ha, haf⟩ := hφ.supported
  refine ⟨a, System.pointwise_of_local hG ha (sUnion_mem hf) ?_⟩
  intro x hx he
  obtain ⟨w, hw, hxw⟩ := ZFSet.mem_sUnion.mp he
  obtain ⟨i, hi', he'⟩ := hon w hw
  obtain ⟨D, hd, hd', g, hg, hgn, hcon⟩ := hk w hw
  obtain ⟨γ, hγ, rfl⟩ := System.mem_extension.mp hg
  obtain ⟨τ, hτ, rfl⟩ := System.mem_extension.mp (trans hf hw)
  exact R.local_of_cover hs hM hG ha hφ haf hτ (trans (hord hi ho) hi')
    (isFunction_of_isFunc hfn) he' hγ (hord hd hd') (isFunction_of_isFunc hgn) hcon hx hxw

end FiniteSupports

namespace FiniteSupports

variable {M : Set ZFSet.{u}} [TransitiveModel M] {R : RowForcing M} {κ : ZFSet.{u}}

/-- A well-orderable family of well-orderable sets has well-orderable
union. No chain condition or closure of the forcing is required. -/
theorem wellOrderable_sUnion (hs : R.FiniteSupports) (hM : M.Countable) (hG : IsGeneric R.poset G)
    {F : ZFSet.{u}} (hf : F ∈ R.system.extension G)
    (hw : WellOrderableIn (R.system.extension G) F)
    (hk : ∀ w ∈ F, WellOrderableIn (R.system.extension G) w) :
    WellOrderableIn (R.system.extension G) (ZFSet.sUnion F) := by
  let inst := R.system.model hG
  obtain ⟨a, ha⟩ := hs.pointwise_sUnion hM hG hf hw hk
  exact ha.wellOrderable hG (sUnion_mem hf)

/-- For CUC it suffices to reflect countability on pointwise supported sets. -/
theorem unions_of_reflection (hs : R.FiniteSupports) (hM : M.Countable)
    (hG : IsGeneric R.poset G)
    (href : ∀ {a X}, R.system.Pointwise G a X → X ∈ R.system.extension G →
      IsCountableIn (genericExtension M R.poset.P G) X → IsCountableIn (R.system.extension G) X) :
    CountableUnionsIn (R.system.extension G) := by
  let inst := transitiveModel_genericExtension hG
  let inst' := R.system.model hG
  intro F hf hc he
  have hsub := R.system.subset_generic G
  obtain ⟨a, ha⟩ := hs.pointwise_sUnion hM hG hf (hc.wellOrderable hf)
    fun w h ↦ (he w h).wellOrderable (trans hf h)
  exact href ha (sUnion_mem hf)
    (TransitiveModel.countableChoice.unions _ (hsub hf)
      (HasInjectionIn.mono hc hsub) (fun w h ↦ HasInjectionIn.mono (he w h) hsub))

/-- CUC descends from the full extension with no appeal to CC in the
intermediate model. -/
theorem unions (hs : R.FiniteSupports) (hM : M.Countable) (hG : IsGeneric R.poset G)
    (ho : ShortSequences M (genericExtension M R.poset.P G) κ) (hw : ZFSet.omega ∈ κ) :
    CountableUnionsIn (R.system.extension G) :=
  hs.unions_of_reflection hM hG fun h ↦ h.countable hG ho hw

end FiniteSupports


end TopologyByExample.Forcing.Symmetric.RowForcing
