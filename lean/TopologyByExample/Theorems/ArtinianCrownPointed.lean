/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCrownActions
public import TopologyByExample.Theorems.ArtinianFiniteUnit
import all TopologyByExample.Theorems.PointedContractionLaws
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.TypeStar

/-!
# Pointed contractions under paired closed points

Collapse each link to the corresponding isolated point, unless it
is the base point. Contract the old space, keeping the tips and
any retained link fixed. The remaining image has a common lower
bound and contracts relative to the base point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set ContinuousMap
open scoped unitInterval

namespace TopologyByExample.TipPair

open MinChains (Marks)
open PointedContractions (relative_of_specializes)

variable {X : Type*} [TopologicalSpace X] (z : TipPair X)

open scoped Classical in
private noncomputable def extend {B : Type*} (g : X → B) (c : TipPair X → B) : TipPair X → B
  | old x => g x
  | link i => if link i = z then c (link i) else g i.val
  | tip i => c (tip i)

private theorem continuous_extend {B : Type*} [TopologicalSpace B] (g : X → B) (c : TipPair X → B)
    (hg : Continuous g) (hc : Continuous c) (he : g (label z) = c (old (label z)))
    (ha : ∀ x i, g x ⤳ c (tip i)) : Continuous (extend z g c) := by
  refine continuous_of_parts hg ?_ ?_ ha
  · intro i
    by_cases hi : link i = z
    · subst z
      change g i.val = c (old i.val) at he
      simpa [extend, he] using (to_link i).map hc
    simp [extend, hi, specializes_rfl]
  intro i
  by_cases hi : link i = z
  · simpa [extend, hi] using (to_tip i).map hc
  simpa [extend, hi] using ha i.val i

private noncomputable def start : C(TipPair X, TipPair X) :=
  ⟨extend z old id, continuous_extend z _ _ old_open.continuous continuous_id rfl across⟩

private noncomputable def stop : C(TipPair X, TipPair X) :=
  ⟨extend z (fun _ ↦ old (label z)) id,
    continuous_extend z _ _ continuous_const continuous_id rfl (fun _ _ ↦ across _ _)⟩

private theorem start_base : start z z = z := by
  cases z <;> simp [start, extend]

private theorem stop_base : stop z z = z := by
  cases z <;> simp [stop, extend, label]

private theorem clamp :
    HomotopicRel (ContinuousMap.id _) (start z) {z} := by
  refine (relative_of_specializes (f := start z) (g := ContinuousMap.id _)
    z ?_ (start_base z)).symm
  rintro (x | i | i)
  · exact specializes_rfl
  · by_cases hi : link i = z
    · subst z; simp [start, extend, specializes_rfl]
    simp [start, extend, hi, to_link]
  exact specializes_rfl

private theorem collapse_old
    (h : HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X (label z)) {label z}) :
    HomotopicRel (start z) (stop z) {z} := by
  obtain ⟨H⟩ := h
  let G : C(X × I, TipPair X) :=
    ⟨fun x ↦ old (H (x.2, x.1)), old_open.continuous.comp (H.continuous.comp continuous_swap)⟩
  let F (x : TipPair X) := ContinuousMap.const I x
  have he : G.curry (label z) = F (old (label z)) := by
    refine ContinuousMap.ext fun t ↦ ?_
    change old (H (t, label z)) = old (label z)
    rw [H.eq_fst t (mem_singleton _)]
    rfl
  have ha (x : X) (i : Marks X) : G.curry x ⤳ F (tip i) := by
    rw [← ContinuousMap.specializes_coe, specializes_pi]
    exact fun _ ↦ across _ _
  let L : C(TipPair X, C(I, TipPair X)) :=
    ⟨extend z G.curry F, continuous_extend z _ _ G.curry.continuous
      ContinuousMap.continuous_const' he ha⟩
  refine ⟨{
    toFun := fun x ↦ L x.2 x.1
    continuous_toFun := (L.continuous.comp continuous_snd).eval continuous_fst
    map_zero_left := ?_
    map_one_left := ?_
    prop' := ?_ }⟩
  · rintro (x | i | i)
    · exact congrArg old (H.apply_zero x)
    · by_cases hi : link i = z
      · subst z; simp [L, F, start, extend]
      simp [L, G, start, extend, hi]
    rfl
  · rintro (x | i | i)
    · exact congrArg old (H.apply_one x)
    · by_cases hi : link i = z
      · subst z; simp [L, F, stop, extend]
      simp [L, G, stop, extend, hi]
    rfl
  intro t x hx
  have h : x = z := hx
  subst x
  cases z with
  | old x => exact congrArg old (H.eq_fst t (mem_singleton _))
  | link i => simp [L, F, start, extend]
  | tip i => rfl

private theorem finish :
    HomotopicRel (stop z) (ContinuousMap.const _ z) {z} := by
  classical
  let b := old (label z)
  have hs (y : TipPair X) : b ⤳ stop z y := by
    cases y with
    | old x => exact specializes_rfl
    | link i =>
      by_cases hi : link i = z
      · subst z
        simpa [b, label, stop, extend] using to_link i
      simp [b, stop, extend, hi, specializes_rfl]
    | tip i => exact across _ _
  have hb : b ⤳ z := stop_base z ▸ hs z
  let S := stop z ⁻¹' closure ({z} : Set (TipPair X))
  have hc : IsClosed S := isClosed_closure.preimage (stop z).continuous
  let K : C(TipPair X, TipPair X) :=
    ⟨S.piecewise (fun _ ↦ z) (fun _ ↦ b),
      hc.continuous_piecewise_of_specializes continuous_const continuous_const (fun _ ↦ hb)⟩
  have hm : z ∈ S := show stop z z ∈ closure {z} by
    rw [stop_base]; exact subset_closure (mem_singleton _)
  have he : K z = z := by simp [K, Set.piecewise, hm]
  refine (relative_of_specializes (f := K) (g := stop z) z ?_
    (he.trans (stop_base z).symm)).symm.trans
    (relative_of_specializes z ?_ he)
  · intro x
    by_cases hx : x ∈ S
    · simpa only [K, coe_mk, piecewise_eq_of_mem _ _ _ hx] using
        (show z ⤳ stop z x from specializes_iff_mem_closure.mpr hx)
    simpa only [K, coe_mk, piecewise_eq_of_notMem _ _ _ hx] using hs x
  intro x
  by_cases hx : x ∈ S <;> simp [K, Set.piecewise, hx, hb, specializes_rfl]

/-- A contraction at the label lifts to a contraction at the given point. -/
theorem pointed (h : HomotopicRel (ContinuousMap.id X)
    (ContinuousMap.const X (label z)) {label z}) :
    HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z} :=
  (clamp z).trans ((collapse_old z h).trans (finish z))

end TopologyByExample.TipPair
