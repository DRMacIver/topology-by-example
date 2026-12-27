/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Portions
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Suffix
public import TopologyByExample.Forcing.Capture.Localize.Transport.Apart
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Limit
public import TopologyByExample.Forcing.Capture.Iteration.Wide.PatternBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The trace chain condition at limits of wide guided iterations

Choose a pattern preserving positivity for each row of a putative
uncountable antichain. One disjoint suffix agrees with unboundedly
many of them. In that suffix extension the projected rows are disjoint
Borel tests, so eventually their possible witnesses are thin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRank CaptureWide CaptureStart
open CaptureTransport (Apart separate)

variable {M : CTM.{u}} {C : Plan M.carrier true} {H G : Set ZFSet.{u}}
  {i δ f X m g α β t : ZFSet.{u}} {I : C.Iter f i} {K : C.Iter f δ}

/-- Disjoint rows remain disjoint after projection to a shorter cut. -/
theorem projected_disjoint (hi : i ⊆ δ) (ha : Apart K.poset X m g)
    (hG : IsGeneric I.augmented G) (hα : α ∈ aleph1In M.carrier)
    (hβ : β ∈ aleph1In M.carrier) (ht : t ∈ tuples M.carrier X m)
    (h : Happens (projected K i (tuples M.carrier X m) (apply g α)) G t)
    (h' : Happens (projected K i (tuples M.carrier X m) (apply g β)) G t) : α = β := by
  obtain ⟨L, H, hL, hH, rfl⟩ := Product.exists_eq_joint hG
  rw [projected, I.happens_rho K hi hL hH ht] at h h'
  obtain ⟨p, hp, hpg, hm, hf⟩ := h
  obtain ⟨q, hq, hqg, hm', hf'⟩ := h'
  have hfn := System.total_function hH
  obtain ⟨r, hrp, hrq, -⟩ := K.meet_generic I hi hL (K.mem_iff.mp hp) (K.mem_iff.mp hq)
    hpg hqg (hm.agree hm' hfn)
  have h₀ : ∅ ∈ (C.sys.tail K.mem).P := (C.sys.tail K.mem).one_mem_P
  exact ha.unique hα hβ ht ⟨_, hrp.mem_left, hrp, hrq⟩
    (((plain_reads _ (ha.test _ hα).toCode).support h₀ hfn (ZFSet.empty_subset _) hp ht).mp hf)
    (((plain_reads _ (ha.test _ hβ).toCode).support h₀ hfn (ZFSet.empty_subset _) hq ht).mp hf')

/-- The ordinal bound in a fixed disjoint suffix extension. -/
theorem eventually_thin (hi : i ⊆ δ) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (ha : Apart K.poset X m g) (hb : Projects I K X m) (hs : Safe I)
    (ht : TraceStable I X) (hH : IsGeneric (C.sys.tail I.mem) H) :
    EventuallyThin (M.extend _ hH).carrier X m fun α t ↦ ∃ p ∈ I.poset.P,
      At (portion I.poset H (tuples M.carrier X m)
        (projected K i (tuples M.carrier X m) (apply g α))) p t := by
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  have hg := ha.mem
  have hI := I.mem
  have he (α) (hα : α ∈ aleph1In M.carrier) :
      Borel I.augmented X m (projected K i (tuples M.carrier X m) (apply g α)) :=
    hb _ (plain_borel _ hx hm (ha.test _ hα))
  have hd : Definable2 M.carrier fun α E ↦
      E = projected K i (tuples M.carrier X m) (apply g α) := by
    zfdef [def_lower K hT, projected_mem K hT]
  have hf := hs.prepared.fixed hH
  have hm' := Map.identity (hf.sub hx) (trans omega_mem hm)
  obtain ⟨β, hβ, hthin⟩ := possible_disjoint_portions hH hf (hs.stays hH)
    hx hm hm hm' hd he (ht _ hH) (fun _ hG _ hα _ hβ _ ht ↦ projected_disjoint hi ha hG hα hβ ht)
  refine ⟨_, hβ, fun α hα hle ↦ ?_⟩
  obtain ⟨D, hd, hdx, hc, hh⟩ := hthin _ hα hle
  refine ⟨_, hd, hdx, hc, fun t ht hdis hav h ↦ hh _ ht hdis hav ?_⟩
  simpa only [← (pair_mem_idFunc.mp (pair_apply_mem_of_isFunc hm'.func ht)).2] using h

/-- In a limit extension the trace chain condition follows by choosing one old
pattern per positive test. There is no chain condition assumption on the full
pattern forcing, and no common support is needed for uncountably many tests. -/
theorem traceCCC_limit (K : C.Iter f δ) (h₀ : ∅ ∈ δ) (hl : ∀ i ∈ δ, insert i i ∈ δ)
    (hx : X ∈ M.carrier) (hb : Below K X) (hd : Descends K X)
    (hs : ∀ i, ∀ hi : i ∈ δ, Safe (K.stage i hi))
    (ht : ∀ i, ∀ hi : i ∈ δ, TraceStable (K.stage i hi) X)
    (hG : IsGeneric K.poset G) : TraceCCC (M.extend _ hG).carrier X := by
  have hc := limit_ccc K h₀ hl hs
  have hv : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  by_contra hn
  obtain ⟨m, hm, f, hf⟩ := separate (hv hx) hn
  obtain ⟨g, hg, he⟩ := hf.name hc hx hm hG
  have hgv := hg.mem
  have hpos := def_positiveOn K hx (trans omega_mem hm)
  have hdef : Definable2 M.carrier fun α u ↦ PositiveOn K X m (apply g α) u := by
    zfdef [hpos]
  obtain ⟨u, hu, hu', hp⟩ := exists_selector_of_definable aleph1In_mem
    (C.sys.poset K.mem).P_mem hdef (by
      intro α hα
      refine hd _ hm _ (hg.test _ hα) ?_
      rintro ⟨D, hD, hs', ⟨e, hev, hi⟩, h⟩
      have hα' : α ∈ aleph1In (M.extend _ hG).carrier := by
        rw [ccc_aleph1In_eq M K.poset hc hG]
        exact hα
      obtain ⟨t, htt, hdis, hav, htf⟩ := hf.positive _ hα' _ (hv hD) hs' ⟨_, hv hev, hi⟩
      rw [tuples_ext hv hx hm] at htt
      rw [← he _ hα] at htf
      obtain ⟨-, p, hpg, hAt⟩ := ZFSet.mem_sep.mp htf
      exact h _ htt hdis hav ⟨_, hG.subset hpg, agree_empty.symm, (hg.test _ hα).forces hAt⟩)
  obtain ⟨i, hi, H, hH, ha⟩ := unbounded_agreement K h₀ hl (hs _ h₀).prepared hu
    (fun _ hα ↦ apply_mem_codomain hu' hα)
  have hsub := K.ord.isTransitive i hi
  obtain ⟨β, hβ, hthin⟩ := eventually_thin hsub hx hm hg (hb i (K.stage _ hi) hsub m hm)
    (hs _ hi) (ht _ hi) hH
  have ho := ((hs _ hi).prepared.fixed hH).aleph1
  rw [ho] at hβ
  obtain ⟨α, hα, hle, hag⟩ := ha β hβ
  exact (hp _ hα).portion hx hm (hg.test _ hα).toCode (hs _ hi) hH hag
    (hthin _ (ho.symm ▸ hα) hle)

end TopologyByExample.Forcing.CaptureProjection
