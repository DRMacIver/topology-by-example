/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UnseparatedSteps.Iterate
public import TopologyByExample.Forcing.ProperPreservation.Tests
public import TopologyByExample.Forcing.ProperModels.Stem
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.SequentialModels.Transport
import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.RandomTreeIteration.Copy

/-!
# Posets which are unions of countably many linked sets

Colour the conditions of a poset by natural numbers in such a way that any two conditions of one
colour are compatible. Such a poset preserves the sets which meet all suitable sets of codes in a
countable elementary submodel, where a set of codes is suitable if it contains the code of `(m, 0)`
or of `(m, 1)` for each `m`. For let a suitable set be named, and consider for each colour the
codes which no condition of this colour excludes from the named set. Two conditions of this colour
have a common extension, and so they do not exclude both codes belonging to a number `m`. Hence
these codes form a suitable set of the ground model. Its elements belong to the named set below some
extension of each condition of the colour.

This covers posets in which conditions with the same stem are compatible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarQSetRows

open TransitiveModel RowHitting ProperIteration ProperPreservation StageReflect
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q R : ForcingPoset V}

/-- The conditions have a colouring by natural numbers in the model, such that any two conditions of
the same colour are compatible. -/
@[expose] def HasLinkedColouring (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) :
    Prop :=
  ∃ c ∈ V, ZFSet.IsFunc Q.P ZFSet.omega c ∧ ∀ x ∈ Q.P, ∀ y ∈ Q.P, ∀ n, ZFSet.pair x n ∈ c →
    ZFSet.pair y n ∈ c → Q.Compat x y

/-- A poset with such a colouring satisfies the countable chain condition. -/
theorem HasLinkedColouring.hasCCC (h : HasLinkedColouring V Q) : HasCCC V Q := by
  obtain ⟨c, hc, hcf, h⟩ := h
  refine Narrow.hasCCC_of_colouring hc hcf fun x hx y hy n hxn hyn ↦ ?_
  obtain ⟨r, hr, h1, h2⟩ := h x hx y hy n hxn hyn
  exact ⟨r, hr, h1, h2⟩

/-- **Linked posets preserve descriptions of sets.** A poset with a colouring in which conditions of
the same colour are compatible preserves the sets which meet all suitable sets of codes. -/
theorem HasLinkedColouring.rowPreservingFor (h : HasLinkedColouring V Q) {p : ZFSet.{u}}
    (hp : IsCoding p) : RowPreservingFor V Q (pairRows p) := by
  refine (HasTests.rowPreservingOn h.hasCCC fun D hD hDt ↦ ?_).rowPreservingFor
  obtain ⟨c, hc, hcf, hlink⟩ := h
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  let U := ZFSet.pairSep (fun n i ↦ ∀ z ∈ Q.P, ZFSet.pair z n ∈ c → ∃ a ∈ Q.P,
    ZFSet.pair a z ∈ Q.le ∧ ZFSet.pair a i ∈ D) ZFSet.omega ZFSet.omega
  have hU : U ∈ V := pairSep_mem (by zfdef) hω hω
  refine ⟨ZFSet.omega, hω, isCountableIn_omega, U, hU, fun H hH _ hit ξ hξ ↦ ?_⟩
  obtain ⟨n, hn, -⟩ := hcf.2 ξ hξ
  have hnω := (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2
  have hUi {i : ZFSet.{u}} : i ∈ sec U n ↔ i ∈ ZFSet.omega ∧ ∀ z ∈ Q.P, ZFSet.pair z n ∈ c →
      ∃ a ∈ Q.P, Q.Le a z ∧ ZFSet.pair a i ∈ D := by
    refine ZFSet.mem_sep.trans (and_congr_right fun hi ↦ Filling.pair_mem_pairSep.trans ?_)
    exact ⟨fun h z hz hzn ↦ by
      obtain ⟨a, ha, haz, h⟩ := h.2.2 z hz hzn
      exact ⟨a, ha, haz, h⟩, fun h ↦ ⟨hnω, hi, fun z hz hzn ↦ by
        obtain ⟨a, ha, haz, h⟩ := h z hz hzn
        exact ⟨a, ha, haz, h⟩⟩⟩
  obtain ⟨i, hi, hiH⟩ := hit n hnω ⟨ZFSet.sep_subset, fun m hm ↦ by
    -- conditions of one colour do not exclude both codes
    obtain ⟨i₀, hi₀, hm₀⟩ := hp.exists_code hm empty_mem_zfNat_two
    obtain ⟨i₁, hi₁, hm₁⟩ := hp.exists_code hm one_mem_zfNat_two
    by_contra! hno
    have hex {i d : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hd : d ∈ zfNat.{u} 2)
        (h : ZFSet.pair (ZFSet.pair m d) i ∈ p) : ∃ z ∈ Q.P, ZFSet.pair z n ∈ c ∧
          ∀ a ∈ Q.P, Q.Le a z → ZFSet.pair a i ∉ D := by
      by_contra! h'
      exact hno i (hUi.mpr ⟨hi, h'⟩) (Filling.pair_mem_pairSep.mpr ⟨hm, hi, d, hd, h⟩)
    obtain ⟨z₀, hz₀, hc₀, h₀⟩ := hex hi₀ empty_mem_zfNat_two hm₀
    obtain ⟨z₁, hz₁, hc₁, h₁⟩ := hex hi₁ one_mem_zfNat_two hm₁
    obtain ⟨r, hr, hr₀, hr₁⟩ := hlink z₀ hz₀ z₁ hz₁ n hc₀ hc₁
    obtain ⟨i, hi, hmi, a, ha, har, haD⟩ := hDt r hr m hm
    obtain ⟨-, -, d, hd, hdi⟩ := Filling.pair_mem_pairSep.mp hmi
    rcases mem_zfNat_two_iff.mp hd with rfl | rfl
    · obtain rfl := (isFunction_of_isFunc hp.1).2 _ _ _ hdi hm₀
      exact h₀ a ha (har.trans hr₀) haD
    · obtain rfl := (isFunction_of_isFunc hp.1).2 _ _ _ hdi hm₁
      exact h₁ a ha (har.trans hr₁) haD⟩
  obtain ⟨hi, h⟩ := hUi.mp hi
  obtain ⟨a, ha, haξ, haD⟩ := h ξ hξ hn
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, i, hiH, haD⟩, a, ha, haξ, .refl ha⟩

/-- The colouring passes to copies of the poset. -/
theorem HasLinkedColouring.of_isCopy (h : HasLinkedColouring V Q) {π : ZFSet.{u}}
    (C : NamedOrder.IsCopy R Q π) : HasLinkedColouring V R := by
  obtain ⟨c, hc, hcf, hlink⟩ := h
  have hP := Q.P_mem
  have hπ := C.mem
  let d := ZFSet.pairSep (fun a n ↦ ∃ q ∈ Q.P, ZFSet.pair a q ∈ π ∧ ZFSet.pair q n ∈ c)
    R.P ZFSet.omega
  have hd : d ∈ V := pairSep_mem (by zfdef) R.P_mem omega_mem
  have hdi {a n : ZFSet.{u}} (ha : a ∈ R.P) : ZFSet.pair a n ∈ d ↔
      ZFSet.pair (apply π a) n ∈ c := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨ha, (ZFSet.pair_mem_prod.mp (hcf.1 h)).2,
      _, C.map_mem ha, (C.pair_iff ha).mpr rfl, h⟩⟩
    rintro ⟨-, -, q, -, hq, h⟩
    exact (C.pair_iff ha).mp hq ▸ h
  refine ⟨d, hd, ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩, fun a ha b hb n han hbn ↦ ?_⟩
  · obtain ⟨a, ha, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩
  · obtain ⟨n, hn, h⟩ := hcf.2 _ (C.map_mem ha)
    exact ⟨n, (hdi ha).mpr hn, fun m hm ↦ h m ((hdi ha).mp hm)⟩
  · obtain ⟨r, hr, h1, h2⟩ := hlink _ (C.map_mem ha) _ (C.map_mem hb) n ((hdi ha).mp han)
      ((hdi hb).mp hbn)
    obtain ⟨e, he, rfl⟩ := C.onto r hr
    exact ⟨e, he, (C.le_iff e he a ha).mpr h1, (C.le_iff e he b hb).mpr h2⟩

/-- Posets in which conditions with the same stem are compatible have such a colouring. -/
theorem hasLinkedColouring_of_stems
    (hs : ∀ x ∈ Q.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, HasStem s x)
    (h : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ x ∈ Q.P, ∀ y ∈ Q.P, HasStem s x → HasStem s y →
      Q.Compat x y) : HasLinkedColouring V Q := by
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_finSeqs_omega (M := V)
  have hP := Q.P_mem
  let c := ZFSet.pairSep (fun x n ↦ ∃ s ∈ finSeqs ZFSet.omega.{u}, HasStem s x ∧
    ZFSet.pair s n ∈ J) Q.P ZFSet.omega
  have hcm {x n : ZFSet.{u}} : ZFSet.pair x n ∈ c ↔ x ∈ Q.P ∧ n ∈ ZFSet.omega.{u} ∧
      ∃ s ∈ finSeqs ZFSet.omega.{u}, HasStem s x ∧ ZFSet.pair s n ∈ J :=
    Filling.pair_mem_pairSep
  have hc : c ∈ V := pairSep_mem (by unfold HasStem; zfdef) hP omega_mem
  refine ⟨c, hc, ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩, fun x _ y _ n hx hy ↦ ?_⟩
  · obtain ⟨x, hx, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  · obtain ⟨s, hsF, hsx⟩ := hs x hx
    obtain ⟨n, hn, hu⟩ := hJi.1.2 s hsF
    refine ⟨n, hcm.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hJi.1.1 hn)).2, s, hsF, hsx, hn⟩,
      fun m hm ↦ ?_⟩
    obtain ⟨-, -, t, ht, htx, htm⟩ := hcm.mp hm
    exact hu m (HasStem.unique ht hsF htx hsx ▸ htm)
  · obtain ⟨hxP, hn, s, hsF, hsx, hsn⟩ := hcm.mp hx
    obtain ⟨hyP, -, t, htF, hty, htn⟩ := hcm.mp hy
    obtain rfl := hJi.2 s hsF t htF n hn hsn htn
    exact h s hsF x hxP y hyP hsx hty

/-- A `σ`-centred poset has such a colouring. -/
theorem _root_.TopologyByExample.Forcing.IsSigmaCentredIn.hasLinkedColouring
    (h : IsSigmaCentredIn V Q) : HasLinkedColouring V Q := by
  obtain ⟨𝒞, h𝒞, ⟨e, he, hei⟩, hcen, hcov⟩ := h
  have hP := Q.P_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable (M := V) hP hω
    (P := fun x n ↦ ∃ C ∈ 𝒞, x ∈ C ∧ ZFSet.pair C n ∈ e) (by zfdef) fun x hx ↦ by
      obtain ⟨C, hC, hxC⟩ := hcov x hx
      obtain ⟨n, hn, -⟩ := hei.1.2 C hC
      exact ⟨n, (ZFSet.pair_mem_prod.mp (hei.1.1 hn)).2, C, hC, hxC, hn⟩
  have hfun := isFunction_of_isFunc hcf
  refine ⟨c, hc, hcf, fun x hx y hy n hxn hyn ↦ ?_⟩
  obtain ⟨C, hC, hxC, hCn⟩ := apply_eq_of_mem hfun hxn ▸ hcs x hx
  obtain ⟨C', hC', hyC, hCn'⟩ := apply_eq_of_mem hfun hyn ▸ hcs y hy
  obtain rfl := hei.2 C hC C' hC' n (ZFSet.pair_mem_prod.mp (hei.1.1 hCn)).2 hCn hCn'
  have hxV := trans hP hx
  have hyV := trans hP hy
  have h0 := empty_mem V
  have hy0 := insert_mem hyV h0
  obtain ⟨q, hq, h⟩ := (hcen C hC).2 (insert x (insert y ∅)) (insert_mem hxV hy0) (fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hxC
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        exacts [hyC, (ZFSet.notMem_empty _ hz).elim])
    (isFiniteIn_insert hxV hy0 (isFiniteIn_insert hyV h0 isFiniteIn_empty))
  exact ⟨q, hq, h x (ZFSet.mem_insert _ _), h y
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))⟩

/-- **Mixed iterations.** Let every iterand satisfy the isomorphism condition, and suppose that it
is totally proper or has a colouring in which conditions of the same colour are compatible. Then in
the last model over a model of CH every increasing `ω₁`-tower has two classes of steps with disjoint
intervals which no set separates. -/
theorem unseparatedStepsIn_of_supplies {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (h : ∀ γ (hγ : γ ∈ aleph2In M.carrier) K
      (hK : IsGeneric (LaverHitting.Successor.stage S hγ) K),
      TotallyProper (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) ∨
        HasLinkedColouring (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G) :
    UnseparatedStepsIn (finalModel hG).carrier := by
  obtain ⟨p, hpM, hp⟩ := exists_isCoding M.carrier
  refine unseparatedStepsIn_finalModel hAll hCH hpM hp (fun γ hγ K hK ↦ ?_) hG
  rcases h γ hγ K hK with h | h
  · exact h.rowPreserving _
  · exact h.rowPreservingFor hp

end TopologyByExample.Forcing.FarQSetRows
