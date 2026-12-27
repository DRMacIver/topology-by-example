/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.TwoSteps
public import TopologyByExample.Forcing.PnRows.CentredOrder
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector

/-!
# Centred families and σ-centred iterands

Let a stage of a finite support iteration have the property `HasCentred` for a class of models, and
let the relation used at this stage be a σ-centred order in all extensions. We show that the next
stage has the property. Given an uncountable family of conditions, choose for each of them a
stronger condition of the present stage which decides the colour of the last coordinate. One colour
occurs uncountably often. If finitely many of the stronger conditions with this colour have a lower
bound, then it forces that the last coordinates have one.

* `HasCentred.next_of_centredOrder`: the next stage has the property.
* `exists_next_centred`: a listed relation which has a σ-centred companion in all extensions
  containing a condition `p` is treated by a σ-centred iterand.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel Runs

variable {M : CTM.{u}} {Nice : CTM.{u} → Prop} {α : ZFSet.{u}}

/-- **σ-centred iterands.** If a stage has the property of centred families, and if the relation
used there is a σ-centred order in all extensions, then the next stage has the property. -/
theorem HasCentred.next_of_centredOrder (B : Book M) (hα : α ∈ aleph2In M.carrier)
    (hP : HasCentred M Nice (B.poset (B.index_lt hα)))
    (hR : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hα K)) :
    HasCentred M Nice (B.poset (B.index_succ hα)) := by
  classical
  intro f hf hff I hI hIO hIu
  obtain ⟨E, hE, hEc⟩ := exists_colours_name B hα hR
  have hEM : E ∈ M.carrier := trans fsNicePreorders_mem hE
  let P := B.poset (B.index_lt hα)
  have hPM := P.P_mem
  have hle := P.le_mem
  have hO := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hi := B.index_succ hα
  have hαM := trans aleph2In_mem hα
  have hfi := isFunction_of_isFunc hff
  have hEf := ((mem_funsIn (prod_mem hO hO) (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hE).2
  have hEi := isFunction_of_isFunc hEf
  have hfp {i} (h : i ∈ aleph1In M.carrier) : ZFSet.pair i (apply f i) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ h)
  have hfm {i} (h : i ∈ aleph1In M.carrier) := apply_mem_codomain hff h
  -- the condition `q` decides that the last coordinate of `c` has the colour `n`
  let D (c q n : ZFSet.{u}) : Prop := ZFSet.pair q (restrict c α) ∈ P.le ∧ (α ∈ dom c →
    ∃ x ∈ aleph1In M.carrier, ZFSet.pair α x ∈ c ∧ ∃ S ∈ M.carrier,
      ZFSet.pair (ZFSet.pair x n) S ∈ E ∧ ∃ t ∈ S, ZFSet.pair q t ∈ P.le)
  let W (i q n : ZFSet.{u}) : Prop := ∃ c ∈ M.carrier, ZFSet.pair i c ∈ f ∧ D c q n
  have hW : Definable3 M.carrier W := by unfold W D; zfdef
  have hWf {i q n} (h : W i q n) : D (apply f i) q n := by
    obtain ⟨c, -, hc, h⟩ := h
    rwa [apply_eq_of_mem hfi hc]
  have hex (i) (hiI : i ∈ I) : ∃ n ∈ ZFSet.omega.{u}, ∃ q ∈ P.P, W i q n := by
    have hc := hfm (hIO hiI)
    have hr : restrict (apply f i) α ∈ P.P := Book.restrict_mem_domain hi (B.index_lt hα)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hc
    by_cases hd : α ∈ dom (apply f i)
    · obtain ⟨hx, hxc⟩ := Book.dom_apply hi hc hd
      obtain ⟨K, hK, hrK⟩ := exists_generic M P hr
      obtain ⟨n, hn, h⟩ := (hEc K hK).total _ hx
      obtain ⟨-, hnO, t, ht, htK⟩ := mem_fsEvalRel.mp h
      have htK := (mem_genericSet hK.subset).mp htK
      obtain ⟨q, hq, hqr, hqt⟩ := hK.directed hrK htK
      have hz := ZFSet.pair_mem_prod.mpr ⟨hx, hnO⟩
      exact ⟨n, hn, q, hK.subset hq, _, trans (B.poset hi).P_mem hc, hfp (hIO hiI), hqr,
        fun _ ↦ ⟨_, hx, hxc, _, trans (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))
          (apply_mem_codomain hEf hz), pair_apply_mem hEi ((dom_eq_of_isFunc hEf).symm ▸ hz),
            t, ht, hqt⟩⟩
    · exact ⟨∅, ZFSet.omega_zero, _, hr, _, trans (B.poset hi).P_mem hc, hfp (hIO hiI),
        P.le_refl _ hr, fun h ↦ (hd h).elim⟩
  obtain ⟨n, hn, hu⟩ := hIu.exists_fibre hI hIO hω isCountableIn_omega
    (K := fun i n ↦ ∃ q ∈ P.P, W i q n) (by zfdef [hW]) hex
  have hnM := trans hω hn
  set L := ZFSet.sep (fun i ↦ ∃ q ∈ P.P, W i q n) I with hLe
  have hL : L ∈ M.carrier := sep_mem_of_definable (by zfdef [hW]) hI
  have hLI : L ⊆ I := ZFSet.sep_subset
  obtain ⟨q, hq, hqf, hqe⟩ := exists_selector_of_definable hO hPM
    (P := fun i q ↦ i ∈ L → W i q n) (by zfdef [hW]) fun i _ ↦ by
      by_cases hi : i ∈ L
      · obtain ⟨q, hq, h⟩ := (ZFSet.mem_sep.mp hi).2
        exact ⟨q, hq, fun _ ↦ h⟩
      · exact ⟨_, P.one_mem_P, fun h ↦ (hi h).elim⟩
  obtain ⟨N, hN, J, hJ, hJL, hJu, hJc⟩ := hP q hq hqf L hL (fun i hi ↦ hIO (hLI hi)) hu
  refine ⟨N, hN, J, hJ, fun i hi ↦ hLI (hJL hi), hJu, fun F hF ↦ ?_⟩
  have hFO {i} (h : i ∈ F) : i ∈ aleph1In M.carrier := hIO (hLI (hJL (hF i h)))
  obtain ⟨p, hp, hpF⟩ := hJc F hF
  obtain ⟨K, hK, hpK⟩ := exists_generic M P hp
  have hD {i} (h : i ∈ F) : D (apply f i) (apply q i) n := hWf (hqe i (hFO h) (hJL (hF i h)))
  have hqK {i} (h : i ∈ F) : apply q i ∈ K :=
    hK.upward hpK (hpF i h).mem_right (hpF i h)
  -- the last coordinates of the members which have one
  obtain ⟨ζ, hζ, hb⟩ := (hEc K hK).bound n hn
    ((F.filter fun i ↦ α ∈ dom (apply f i)).image fun i ↦ apply (apply f i) α) fun x hx ↦ by
      obtain ⟨i, hi', rfl⟩ := Finset.mem_image.mp hx
      obtain ⟨hiF, hd⟩ := Finset.mem_filter.mp hi'
      obtain ⟨x, hx, hxc, S, -, hS, t, ht, hqt⟩ := (hD hiF).2 hd
      obtain ⟨hx', hxc'⟩ := Book.dom_apply hi (hfm (hFO hiF)) hd
      obtain rfl := ((mem_fsDomain (B.index_mem hi)).mp (hfm (hFO hiF))).2.2.1.2 _ _ _ hxc hxc'
      have hnO := omega_subset_aleph1In (M := M.carrier) hn
      refine ⟨hx, mem_fsEvalRel.mpr ⟨hx, hnO, t, (apply_eq_of_mem hEi hS).symm ▸ ht, ?_⟩⟩
      exact (mem_genericSet hK.subset).mpr
        (hK.upward (hqK hiF) (ForcingPoset.Le.mem_right (poset := P) hqt) hqt)
  obtain ⟨c, hc, h⟩ := B.exists_lower hα hK hζ (F.image (apply f)) fun c hc ↦ by
    obtain ⟨i, hiF, rfl⟩ := Finset.mem_image.mp hc
    have h : P.Le (apply q i) (restrict (apply f i) α) := (hD hiF).1
    exact ⟨hfm (hFO hiF), hK.upward (hqK hiF) h.mem_right h, fun hd ↦
      hb _ (Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr ⟨hiF, hd⟩, rfl⟩)⟩
  exact ⟨c, hc, fun i hi ↦ h _ (Finset.mem_image_of_mem _ hi)⟩

/-- **σ-centred companions.** Let a stage have the property of centred families, and suppose that
the relation named by `F₀` has a σ-centred companion with the first-order property `Θ` in all
extensions whose generic filter contains `p`. Then the iteration can be continued by a σ-centred
order which is such a companion, and the next stage has the property. -/
theorem exists_next_centred (B : Book M) (hα : α ∈ aleph2In M.carrier)
    (hP : HasCentred M Nice (B.poset (B.index_lt hα)))
    {Θ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hΘ : PureFormula Θ) {F₀ c p : ZFSet.{u}}
    (hF₀ : F₀ ∈ fsNicePreorders M.carrier) (hc : c ∈ M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, p ∈ K →
      ∃ R ∈ (M.extend _ hK).carrier,
        IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) R ∧ Θ (M.extend _ hK).carrier
          (Avoid.env R (B.listed (B.index_lt hα) F₀ K) (aleph1In M.carrier) c)) :
    ∃ B' : Book M, (∀ β ∈ α, apply B'.f β = apply B.f β) ∧ B'.Good α ∧
      (∀ K, ∀ hK : IsGeneric (B'.poset (B'.index_lt hα)) K, p ∈ K → Θ (M.extend _ hK).carrier
        (Avoid.env (B'.rel hα K) (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) ∧
      HasCentred M Nice (B'.poset (B'.index_succ hα)) := by
  obtain ⟨F, hF, hFK⟩ := exists_centred_name B hα hΘ hF₀ hc
  obtain ⟨B', h1, h2⟩ := B.exists_update hα hF
  have hPe : B'.poset (B'.index_lt hα) = B.poset (B.index_lt hα) :=
    Book.poset_congr (B.index_lt hα) h1
  -- the extensions by the two iterations are the same
  have key (K : Set ZFSet.{u}) (hK : IsGeneric (B'.poset (B'.index_lt hα)) K) :
      IsCentredOrder (M.extend _ hK).carrier (aleph1In M.carrier) (B'.rel hα K) ∧
        (p ∈ K → Θ (M.extend _ hK).carrier (Avoid.env (B'.rel hα K)
          (B'.listed (B'.index_lt hα) F₀ K) (aleph1In M.carrier) c)) := by
    have hK' : IsGeneric (B.poset (B.index_lt hα)) K := hPe ▸ hK
    have h3 := hFK K hK'
    have h4 := fun hp ↦ h3.2 (h K hK' hp)
    unfold Book.rel
    unfold Book.listed at h3 h4 ⊢
    simp only [hPe, h2]
    exact ⟨h3.1, h4⟩
  exact ⟨B', h1, (B'.good_iff hα).mpr fun K hK ↦ (key K hK).1.isCccOrder, fun K hK ↦ (key K hK).2,
    HasCentred.next_of_centredOrder B' hα (hPe.symm ▸ hP) fun K hK ↦ (key K hK).1⟩

assert_standard_axioms HasCentred.next_of_centredOrder
assert_standard_axioms exists_next_centred

end TopologyByExample.Forcing.PnRows
