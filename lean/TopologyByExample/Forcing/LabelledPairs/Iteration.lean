/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Schedule
public import TopologyByExample.Forcing.LabelledPairs.Statement
import TopologyByExample.Forcing.Cardinals.Dominating
import TopologyByExample.Forcing.LabelledPairs.Action
import TopologyByExample.Forcing.LabelledPairs.Guess
import TopologyByExample.Forcing.LabelledPairs.Reflection
import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# Labelled crossing in the final model

Every rich family has an enumeration of length `ω₂`. Reflect the availability of fresh
labels to a correct guess of an initial segment of the enumeration, and use the
generic filter at that stage to extract a clique.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel OCAZFC

private theorem exists_sections {N : Set ZFSet.{u}} [TransitiveModel N] {O EX : ZFSet.{u}}
    (hO : O ∈ N) (hE : EX ∈ N) (f : ZFSet.{u} → ZFSet.{u})
    (hf : ∀ i ∈ O, ZFSet.IsFunc ZFSet.omega ZFSet.omega (f i))
    (he : ∀ i ∈ O, ∀ k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      ZFSet.pair i k ∈ EX ↔ k ∈ f i) :
    ∃ x ∈ N, ZFSet.IsFunc O (omegaFunsIn N) x ∧ ∀ i ∈ O, apply x i = f i := by
  let D := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
  have hD : D ∈ N := prod_mem omega_mem omega_mem
  let P (i y : ZFSet.{u}) := ∀ k ∈ D, ZFSet.pair i k ∈ EX ↔ k ∈ y
  have hd : Definable2 N P := by unfold P; zfdef
  have hex (i) (hi : i ∈ O) : ∃ y ∈ omegaFunsIn N, P i y := by
    have hiN := trans hO hi
    refine ⟨_, mem_omegaFunsIn.mpr ⟨?_, hf i hi⟩, he i hi⟩
    have eq : f i = ZFSet.sep (fun k ↦ ZFSet.pair i k ∈ EX) D := by
      refine ZFSet.ext fun k ↦ Iff.trans ?_ ZFSet.mem_sep.symm
      exact ⟨fun hk ↦ ⟨(hf i hi).1 hk, (he i hi k ((hf i hi).1 hk)).mpr hk⟩,
        fun h ↦ (he i hi k h.1).mp h.2⟩
    rw [eq]
    exact sep_mem_of_definable (by zfdef) hD
  obtain ⟨x, hx, hxf, hs⟩ := exists_selector_of_definable hO omegaFunsIn_mem hd hex
  refine ⟨x, hx, hxf, fun i hi ↦ ZFSet.ext fun k ↦ ?_⟩
  have h (hk : k ∈ D) : k ∈ apply x i ↔ k ∈ f i := (hs i hi k hk).symm.trans (he i hi k hk)
  exact ⟨fun hk ↦ (h ((mem_omegaFunsIn.mp (apply_mem_codomain hxf hi)).2.1 hk)).mp hk,
    fun hk ↦ (h ((hf i hi).1 hk)).mpr hk⟩

variable {M : CTM.{u}} {B : Book M} {T : ForcingPoset M.carrier}
  {G : Set ZFSet.{u}} {X : ZFSet.{u}}

private theorem Rich.exists_enum (hGCH : GCHIn M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G) (h : Rich (M.extend _ hG).carrier X)
    (hX : X ∈ (M.extend _ hG).carrier) (hXs : X ⊆ omegaFunsIn (M.extend _ hG).carrier) :
    ∃ Y ∈ (M.extend _ hG).carrier, IsSurjection (aleph2In M.carrier) X Y := by
  let N := (M.extend _ hG).carrier
  have hN : TransitiveModel N := (M.extend _ hG).model
  have hcc : HasCCC M.carrier (B.poset B.index_top) := fsIter_hasCCC M B.mem B.func _ B.index_top
  have hi : HasInjectionIn M.carrier (B.poset B.index_top).P (aleph2In M.carrier) :=
    hasInjectionIn_fsDomain_aleph2
  obtain ⟨hc, -, -⟩ := ccc_aleph2_poset_cardinal_bounds M _ hcc hi hGCH hG
  have hXi : HasInjectionIn N X (aleph2In N) :=
    hasInjectionIn_trans hX omegaFunsIn_mem aleph2In_mem (hasInjectionIn_of_subset hX hXs)
      (hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem omega_mem) aleph2In_mem
        rnd_hasInjectionIn_omegaFunsIn_powerset hc)
  obtain ⟨A, hA, hs, hu, -⟩ := h ∅ (empty_mem _) (ZFSet.empty_subset _)
    (hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _))
  obtain ⟨x, hx⟩ : ∃ x, x ∈ A := by
    by_contra! he
    exact hu (hasInjectionIn_of_subset hA fun _ hx ↦ (he _ hx).elim)
  have h := hasSurjectionIn_of_hasInjectionIn hX aleph2In_mem (hs hx) hXi
  have h2 : aleph2In N = aleph2In M.carrier := ccc_aleph2In_eq M _ hcc hG
  unfold HasSurjectionIn at h
  rwa [h2] at h

/-- The combined iteration forces labelled crossing. -/
theorem Schedule.labelledCrossingIn (S : Schedule B T) (hT : HasCCC M.carrier T)
    (hGCH : GCHIn M.carrier) (hG : IsGeneric (B.poset B.index_top) G) :
    LabelledCrossingIn (M.extend _ hG).carrier := by
  intro X hX hXs hr
  obtain ⟨Y, hY, hyf, hys⟩ := hr.exists_enum hGCH hG hX hXs
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨b, hb, hbf, hf⟩ := hr.exists_bound hCH hG hY hys
  obtain ⟨α, hα, hc, hcl, e, he, hef, hes, EX, hEX, hEXs, hE, hans⟩ :=
    S.guess_sections hCH hG hb hbf hY
  have hK := Book.res_generic B.index_top (B.index_lt hα)
    (B.subset_of_mem B.index_top hα) hG
  have h1 : aleph1In (earlier hG hα).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hα)) hK
  have hxi {i} (hi : i ∈ aleph1In M.carrier) : apply Y (apply e i) ∈ X :=
    apply_mem_codomain hyf (isOrdinal_aleph2In.isTransitive _ hα (apply_mem_codomain hef hi))
  obtain ⟨x, hx, hxf, hxe⟩ := exists_sections (earlier_ground hG hα aleph1In_mem) hEX
    (fun i ↦ apply Y (apply e i)) (fun _ hi ↦ (mem_omegaFunsIn.mp (hXs (hxi hi))).2) hE
  refine S.hasClique hT hG hK hc he hef hes hx (by rwa [h1]) (hf _ hα hcl hK _ ?_) ?_
    hEXs ?_ hans
  · intro j hj z hz
    obtain ⟨i, hi, rfl⟩ := hes j hj
    rw [(pair_mem_iff_eq_apply hyf (isOrdinal_aleph2In.isTransitive _ hα hj)).mp hz, ← hxe i hi]
    exact apply_mem_ran_of_isFunc hxf hi
  · intro z hz
    obtain ⟨i, hi⟩ := mem_ran.mp hz
    have hi' := (ZFSet.pair_mem_prod.mp (hxf.1 hi)).1
    rw [← apply_eq_of_mem (isFunction_of_isFunc hxf) hi, hxe i hi']
    exact hxi hi'
  · intro i hi n hn m hm
    rw [hxe i hi]
    exact hE i hi _ (ZFSet.pair_mem_prod.mpr ⟨hn, hm⟩)

end TopologyByExample.Forcing.LabelledPairs
