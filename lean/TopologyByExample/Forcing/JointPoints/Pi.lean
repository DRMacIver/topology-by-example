/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Closure

/-!
# Countable local π-bases on finite products

For a set of tuples and a point of its closure, we find countably many open sets
meeting the set whose traces refine every neighbourhood of the point. In the
induction step we use the absence of a free sequence at the new coordinate to
find a countable family of open sets there. Each can then be handled using the
inductive hypothesis on the other coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel FarRelationRows TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I i A B T U W x y z v w b C D E f : ZFSet.{u}}

/-- Membership in the range of a function. -/
theorem in_range (hf : ZFSet.IsFunc I T f) : y ∈ ran f ↔ ∃ i ∈ I, y = apply f i := by
  constructor
  · intro hy
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hf.1 hi)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hf) hi).symm⟩
  · rintro ⟨i, hi, rfl⟩
    exact mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hf) (dom_eq_of_isFunc hf ▸ hi)⟩

/-- A family of open sets meeting `T` whose intersections with `T` refine all
neighbourhoods of `x` on the coordinates `v`. -/
def PiFamily (V : Set ZFSet.{u}) [TransitiveModel V] (I v x T D : ZFSet.{u}) :=
  D ∈ ctbl V (opens V I v) ∧ (∀ W ∈ D, ∃ y ∈ T, y ∈ W) ∧
    ∀ U ∈ opens V I v, x ∈ U → ∃ W ∈ D, ∀ y ∈ T, y ∈ W → y ∈ U

namespace System

variable (S : System V I)
include S

/-- Countably many tests at one more coordinate suffice, modulo errors
which are negligible in the other coordinates. -/
private theorem exists_tests (hi : i ∈ I) (hv : v ∈ V) (hT : T ∈ V)
    (hx : x ∈ closure V I (insert i v) T) :
    ∃ C ∈ ctbl V (realsIn V), (∀ O ∈ C, x ∈ closure V I v (T ∩ slice V I i O)) ∧
      ∀ A ∈ realsIn V, Within V i x A → ∃ O ∈ C, ∃ U ∈ opens V I v, x ∈ U ∧
        ∀ y ∈ T, y ∈ U → Within V i y O → Has i y A := by
  have hiV := trans S.mem hi
  have hP := realsIn_mem (V := V)
  have hO := opens_mem S.mem hv
  obtain ⟨hxt, hx⟩ := mem_closure.mp hx
  have hxV := trans (tuples_mem S.mem) hxt
  let J := ZFSet.sep (fun K ↦ ∃ B ∈ realsIn V, Far (rel i) (co B) K ∧
    ∃ U ∈ opens V I v, x ∈ U ∧ ∀ y ∈ T, y ∈ U → ¬ Within V i y B) (realsIn V)
  have hR := (S.far hi).rel_mem
  have hd : Definable2 V fun B K ↦ Far (rel i) (co B) K :=
    .mem' (.pair (defTerm_co (.var 0)) (.var 1)) (.const hR)
  have hw := definable_within (V := V)
  have hj : J ∈ V := sep_mem_of_definable (by zfdef [hd, hw]) hP
  have h0 : ∅ ∈ realsIn V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  have h0j : ∅ ∈ J := by
    obtain ⟨D, hd, -, a, ha, h⟩ := S.has_far_omitted hi hxt
    have he := far_empty_of_far (S.far hi) hd (S.sub_omitted i hi ha) h
    refine ZFSet.mem_sep.mpr ⟨h0, ∅, h0, (S.far hi).mono (co_mem h0) omega_reals h0
      (sub_omega (co_mem h0)) ((S.far hi).symm h0 omega_reals he),
      _, opens_all S.mem, hxt, fun y _ hy hw ↦ ?_⟩
    obtain ⟨n, hn⟩ := (S.ultra hi hy).nonempty (S.has_of_within hi hy h0 hw)
    exact ZFSet.notMem_empty _ hn
  let z := ZFSet.sep (Has i x) (realsIn V)
  have hz : z ∈ V := sep_mem_of_definable (by zfdef [definable_has]) hP
  have hz' {K} : K ∈ z ↔ Has i x K :=
    ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨S.has_mem hi h, h⟩⟩
  have hm : ∀ K ∈ z, K ∉ J := by
    intro K hK hn
    obtain ⟨hK', B, hB, hf, U, hU, hxu, he⟩ := ZFSet.mem_sep.mp hn
    have hu := opens_mono (v := v) (w := insert i v)
      (fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr h)) hU
    obtain ⟨y, hy, h⟩ := hx _ (opens_inter S.mem hu (slice_open S.mem hi (ZFSet.mem_insert _ _) hB))
      (ZFSet.mem_inter.mpr ⟨hxu, mem_slice.mpr ⟨hxt, K, hK', hz'.mp hK, hf⟩⟩)
    exact he y hy (ZFSet.mem_inter.mp h).1 (mem_slice.mp (ZFSet.mem_inter.mp h).2).2
  have hi' : ∀ K ∈ z, ∀ L ∈ z, K ∩ L ∈ z := fun _ hk _ hl ↦
    hz'.mpr ((S.ultra hi hxt).inter (hz'.mp hk) (hz'.mp hl))
  have ha {A} (h : Within V i x A) : Around V (rel i) z A := by
    obtain ⟨a, ha, h, hf⟩ := h
    exact ⟨a, ha, hz'.mpr h, hf⟩
  obtain ⟨C, hc, hs, hcc, hp, hd⟩ := (S.far hi).exists_family (S.noFree i hi) hj h0j hz hm hi'
    omega_reals (ha (S.within_omega hi hxt))
  refine ⟨C, (mem_ctbl hP).mpr ⟨hc, hs, hcc⟩, fun O ho ↦ ?_, fun A hA hw ↦ ?_⟩
  · obtain ⟨K, hK, hf, hn⟩ := (hp O ho).1
    refine mem_closure.mpr ⟨hxt, fun U hU hu ↦ ?_⟩
    by_contra! h
    refine hn (ZFSet.mem_sep.mpr ⟨hK, O, hs ho, hf, U, hU, hu, fun y hy hyU hy' ↦ ?_⟩)
    exact h y (ZFSet.mem_inter.mpr ⟨hy, mem_slice.mpr
      ⟨((mem_opens S.mem).mp hU).2.1 hyU, hy'⟩⟩) hyU
  · obtain ⟨O, ho, hj⟩ := hd A hA (ha hw)
    obtain ⟨hK, B, -, hf, U, hU, hxu, hn⟩ := ZFSet.mem_sep.mp hj
    refine ⟨O, ho, U, hU, hxu, fun y hy hyU hw ↦ ?_⟩
    have hyt := ((mem_opens S.mem).mp hU).2.1 hyU
    have h := S.ultra hi hyt
    exact (h.ultra hA).resolve_right fun h' ↦ hn y hy hyU
      ⟨_, hK, h.inter (S.has_of_within hi hyt (hs ho) hw) h', hf⟩

private theorem pi_step (hi : i ∈ I) (hv : v ∈ V) (hA : A ∈ realsIn V)
    (hd : PiFamily V I v x (T ∩ slice V I i A) D) :
    ∃ E ∈ ctbl V (opens V I (insert i v)), (∀ W ∈ E, ∃ y ∈ T, y ∈ W) ∧
      ∀ U ∈ opens V I v, x ∈ U → ∃ W ∈ E, ∀ y ∈ T, y ∈ W → y ∈ U ∧ Within V i y A := by
  obtain ⟨hd, ht, hp⟩ := hd
  obtain ⟨hd, hs, hc⟩ := (mem_ctbl (opens_mem S.mem hv)).mp hd
  have hO := opens_mem S.mem (insert_mem (trans S.mem hi) hv)
  have ha := slice_open S.mem hi (ZFSet.mem_insert i v) hA
  have haV := trans hO ha
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hd hO
    (P := fun W Z ↦ Z = W ∩ slice V I i A) (by zfdef [definable_inter])
    fun W hW ↦ ⟨_, opens_inter S.mem (opens_mono
      (fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr h)) (hs hW)) ha, rfl⟩
  refine ⟨ran f, (mem_ctbl hO).mpr ⟨ran_mem hf, ran_subset_of_isFunc hff,
    isCountableIn_ran hd hc hf hff⟩, fun Z hz ↦ ?_, fun U hU hxu ↦ ?_⟩
  · obtain ⟨W, hW, rfl⟩ := (in_range hff).mp hz
    obtain ⟨y, hy, h⟩ := ht W hW
    rw [he W hW]
    exact ⟨y, (ZFSet.mem_inter.mp hy).1, ZFSet.mem_inter.mpr ⟨h, (ZFSet.mem_inter.mp hy).2⟩⟩
  · obtain ⟨W, hW, h⟩ := hp U hU hxu
    refine ⟨_, (in_range hff).mpr ⟨W, hW, rfl⟩, fun y hy hz ↦ ?_⟩
    rw [he W hW] at hz
    obtain ⟨hw, ha⟩ := ZFSet.mem_inter.mp hz
    exact ⟨h y (ZFSet.mem_inter.mpr ⟨hy, ha⟩) hw, (mem_slice.mp ha).2⟩

/-- Countably many open sets refining all neighbourhoods on `T`, even when
the point belongs only to the closure of `T`. -/
theorem piFamily (hv : v ∈ finSubsetsIn V I) (hT : T ∈ V) (hx : x ∈ closure V I v T) :
    ∃ D, PiFamily V I v x T D := by
  revert hT hx
  refine fin_induction S.mem hv (P := fun v ↦ ∀ T ∈ V, x ∈ closure V I v T →
    ∃ D, PiFamily V I v x T D) ?_ ?_ T
  · intro T _ hx
    obtain ⟨hxt, h⟩ := mem_closure.mp hx
    refine ⟨{tuples V I}, (mem_ctbl (opens_mem S.mem (empty_mem V))).mpr
      ⟨singleton_mem (tuples_mem S.mem), fun _ hw ↦ ZFSet.mem_singleton.mp hw ▸ opens_all S.mem,
        isCountableIn_singleton (tuples_mem S.mem)⟩, fun W hW ↦ ?_, fun U hU hu ↦ ?_⟩
    · obtain rfl := ZFSet.mem_singleton.mp hW
      exact h _ (opens_all S.mem) hxt
    · exact ⟨_, ZFSet.mem_singleton.mpr rfl, fun _ _ hy ↦ agree_mem hU
        (fun i hi ↦ (ZFSet.notMem_empty _ hi).elim) hu hy⟩
  intro i hi v hv ih T hT hx
  have hiV := trans S.mem hi
  have hvV := mem_of_mem_finSubsetsIn S.mem hv
  have hxV := trans (tuples_mem S.mem) (mem_closure.mp hx).1
  have hO := opens_mem S.mem hvV
  have hO' := opens_mem S.mem (insert_mem hiV hvV)
  obtain ⟨C, hc, ht, h⟩ := S.exists_tests hi hvV hT hx
  obtain ⟨hc, hs, hcc⟩ := (mem_ctbl realsIn_mem).mp hc
  let P (A D : ZFSet.{u}) := (∀ W ∈ D, ∃ y ∈ T, y ∈ W) ∧
    ∀ U ∈ opens V I v, x ∈ U → ∃ W ∈ D, ∀ y ∈ T, y ∈ W → y ∈ U ∧ Within V i y A
  have hp : Definable2 V P := by zfdef [definable_within]
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hc (ctbl_mem hO') hp fun A hA ↦ by
    have ha := trans hO' (slice_open S.mem hi (ZFSet.mem_insert i v) (hs hA))
    obtain ⟨D, hD⟩ := ih _ (inter_mem hT ha) (ht A hA)
    exact S.pi_step hi hvV (hs hA) hD
  have hm {D} (hD : D ∈ ran f) := (mem_ctbl hO').mp (ran_subset_of_isFunc hff hD)
  refine ⟨ZFSet.sUnion (ran f), (mem_ctbl hO').mpr ⟨sUnion_mem (ran_mem hf), ?_,
    isCountableIn_sUnion_of_isCountableIn (ran_mem hf) (isCountableIn_ran hc hcc hf hff)
      fun _ hD ↦ (hm hD).2.2⟩, fun W hW ↦ ?_, fun U hU hu ↦ ?_⟩
  · intro W hW
    obtain ⟨D, hD, hw⟩ := ZFSet.mem_sUnion.mp hW
    exact (hm hD).2.1 hw
  · obtain ⟨D, hD, hw⟩ := ZFSet.mem_sUnion.mp hW
    obtain ⟨A, hA, rfl⟩ := (in_range hff).mp hD
    exact (he A hA).1 W hw
  · obtain ⟨W, hw, hxw, A, ha, hxa, h'⟩ := S.split hi hU hu
    obtain ⟨O, ho, B, hb, hxb, h''⟩ := h A ha hxa
    obtain ⟨Z, hz, hZ⟩ := (he O ho).2 _ (opens_inter S.mem hw hb)
      (ZFSet.mem_inter.mpr ⟨hxw, hxb⟩)
    refine ⟨_, ZFSet.mem_sUnion.mpr ⟨_, (in_range hff).mpr ⟨O, ho, rfl⟩, hz⟩, fun y hy hyz ↦ ?_⟩
    obtain ⟨h, hO⟩ := hZ y hy hyz
    exact h' _ (ZFSet.mem_inter.mp h).1 (h'' _ hy (ZFSet.mem_inter.mp h).2 hO)

end System

end TopologyByExample.Forcing.CompactPoints.Joint
