/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTagLocal
public import TopologyByExample.OpenProblems.Resolved.CpTagDensity
public import TopologyByExample.OpenProblems.Resolved.CpTagRegions

/-!
# Getting enough test pairs at a singular π-weight

If a region does not support a bidiscrete system of the prescribed
size κ, its density and all its local π-characters are smaller than κ.
It therefore has a π-base partitionable into fewer than κ classes,
each smaller than κ. When the π-weight is at least κ, this is possible
only at a singular limit. Use two separate regions for the tests. The
first pair of evaluations identifies the class and the second identifies
the member of that class.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CpTag

variable {X : Type} [TopologicalSpace X] {U V G : Set X}
variable {I J : Type}

/-- At most two pairs of evaluations suffice to recognize each function. -/
@[expose] public def Double (U : Set X) (I : Type) : Prop :=
  ∃ t : I → C(X, ℝ), (∀ i, ∀ x ∉ U, t i x = 0) ∧
    ∀ i, ∃ x ∈ U, ∃ y ∈ U, ∃ z ∈ U, ∃ w ∈ U,
      t i x ≠ t i y ∧ t i z ≠ t i w ∧
      ∀ j, j ≠ i → t j x = t j y ∨ t j z = t j w

private theorem restrict_tags (h : Tags U J) (hij : #I ≤ #J) : Tags U I := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hij
  obtain ⟨t, ht, hp⟩ := h
  refine ⟨fun i ↦ t (e i), fun _ ↦ ht _, fun i ↦ ?_⟩
  obtain ⟨x, hx, y, hy, hn, he⟩ := hp (e i)
  exact ⟨x, hx, y, hy, hn, fun j hji ↦ he (e j) (e.injective.ne hji)⟩

private theorem single (h : Tags V J) (hij : #I ≤ #J) : Double V I := by
  obtain ⟨t, ht, hp⟩ := restrict_tags h hij
  refine ⟨t, ht, fun i ↦ ?_⟩
  obtain ⟨x, hx, y, hy, hn, he⟩ := hp i
  exact ⟨x, hx, y, hy, x, hx, y, hy, hn, hn, fun j hji ↦ .inl (he j hji)⟩

private theorem twice {L : J → Type} (hd : Disjoint U V)
    (h : Tags U J) (hh : ∀ j, Tags V (L j))
    (hi : #I ≤ #(Σ j, L j)) : Double (U ∪ V) I := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hi
  obtain ⟨t, ht, hp⟩ := h
  choose s hs hq using hh
  let g (a : Σ j, L j) := t a.1 + s a.1 a.2
  have hU (a : Σ j, L j) (x : X) (hx : x ∈ U) : g a x = t a.1 x := by
    exact add_eq_left.mpr (hs _ _ x (disjoint_left.mp hd hx))
  have hV (a : Σ j, L j) (x : X) (hx : x ∈ V) : g a x = s a.1 a.2 x := by
    exact add_eq_right.mpr (ht _ x (disjoint_left.mp hd.symm hx))
  have pair (a : Σ j, L j) (i : I) (ha : e i = a) :
      ∃ x ∈ U ∪ V, ∃ y ∈ U ∪ V, ∃ z ∈ U ∪ V, ∃ w ∈ U ∪ V,
        g a x ≠ g a y ∧ g a z ≠ g a w ∧
        ∀ j, j ≠ i → g (e j) x = g (e j) y ∨ g (e j) z = g (e j) w := by
    rcases a with ⟨k, l⟩
    obtain ⟨x, hx, y, hy, hn, he⟩ := hp k
    obtain ⟨z, hz, w, hw, hn', he'⟩ := hq k l
    refine ⟨x, .inl hx, y, .inl hy, z, .inr hz, w, .inr hw, ?_, ?_, fun j hji ↦ ?_⟩
    · rw [hU _ x hx, hU _ y hy]
      exact hn
    · rw [hV _ z hz, hV _ w hw]
      exact hn'
    · rw [hU _ x hx, hU _ y hy, hV _ z hz, hV _ w hw]
      have hne := e.injective.ne hji
      rw [ha] at hne
      generalize e j = b at hne ⊢
      rcases b with ⟨m, n⟩
      by_cases hmk : m = k
      · subst m
        exact .inr (he' n (fun hh ↦ hne (congrArg (Sigma.mk k) hh)))
      · exact .inl (he m hmk)
  refine ⟨fun i ↦ g (e i), fun i x hx ↦ ?_, fun i ↦ pair _ i rfl⟩
  simp only [g, ContinuousMap.add_apply, ht _ x (fun m ↦ hx (.inl m)),
    hs _ _ x (fun m ↦ hx (.inr m)), add_zero]

private theorem combine (D : Set X) (P : D → Set (Set X))
    (hD : U ⊆ closure D) (hp : ∀ x : D, Local U x.val (P x)) :
    Base U (⋃ x, P x) := by
  constructor
  · intro W hw
    obtain ⟨x, hx⟩ := mem_iUnion.mp hw
    exact (hp x).1 W hx
  · rintro W hw ⟨x, hx⟩ hwu
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hD (hwu hx)) W hw hx
    obtain ⟨B, hb, hs⟩ := (hp ⟨z, hz'⟩).2 W hw hz hwu
    exact ⟨B, mem_iUnion.mpr ⟨_, hb⟩, hs⟩

private theorem uncountable_base (h : Rich U) (ho : IsOpen U) (hn : U.Nonempty)
    {P : Set (Set X)} (hp : Base U P) : ℵ₀ < #P := by
  by_contra! hc
  have : Countable P := mk_le_aleph0_iff.mp hc
  choose a ha using fun p : P ↦ (hp.1 p.val p.property).2.1
  refine h U ho hn (Subset.refl U) _ (countable_range a) fun x hx ↦ ?_
  refine mem_closure_iff.mpr fun W hw hwx ↦ ?_
  obtain ⟨p, hP, hs⟩ := hp.2 (U ∩ W) (ho.inter hw) ⟨x, hx, hwx⟩ inter_subset_left
  exact ⟨_, (hs (ha ⟨p, hP⟩)).2, mem_range_self _⟩

variable [CompactSpace X] [T2Space X]

private theorem decompose (ho : IsOpen U)
    (hp : Lower U #I) (hi : ℵ₀ < #I) (hno : ¬Tags U I) :
    ∃ (D : Set X) (P : D → Set (Set X)), #D < #I ∧ (∀ x, #(P x) < #I) ∧ Base U (⋃ x, P x) := by
  have : Infinite I := aleph0_le_mk_iff.mp hi.le
  have hd : ¬ ∀ D : Set X, D ⊆ U → U ⊆ closure D → #I ≤ #D :=
    fun h ↦ hno (by_density U ho h hp hi)
  push Not at hd
  obtain ⟨D, hdu, hd, hc⟩ := hd
  have fetch (x : D) : ∃ P, Local U x.val P ∧ #P < #I := by
    by_contra! h
    exact hno (by_local U ho x.val (hdu x.property) h)
  choose P hP hsize using fetch
  exact ⟨D, P, hc, hsize, combine D P hd hP⟩

private theorem below (ho : IsOpen U) (hn : U.Nonempty) (hr : Rich U)
    {κ : Cardinal.{0}} (hp : Lower U κ) (hi : #I < κ) : Tags U I := by
  by_cases h : #I ≤ ℵ₀
  · let J := (ℵ₁ : Cardinal.{0}).ord.ToType
    have hj : #J = ℵ₁ := mk_ord_toType _
    refine restrict_tags (J := J) ?_ ((h.trans aleph0_lt_aleph_one.le).trans_eq hj.symm)
    refine by_density U ho ?_ ?_ (aleph0_lt_aleph_one.trans_eq hj.symm)
    · intro D _ hd
      rw [hj, aleph_one_le_iff, lt_iff_not_ge]
      exact fun h ↦ hr U ho hn (Subset.refl U) D (mk_le_aleph0_iff.mp h) hd
    · intro W hw hwn hwu P hP
      rw [hj, aleph_one_le_iff]
      exact uncountable_base (fun V hv hvn hvw ↦ hr V hv hvn (hvw.trans hwu)) hw hwn hP
  · by_contra hno
    obtain ⟨D, P, hd, hP, hb⟩ := decompose ho
      (fun V hv hvn hvu Q hq ↦ hi.le.trans (hp V hv hvn hvu Q hq)) (lt_of_not_ge h) hno
    have hl : #(⋃ x, P x) ≤ #I := by
      refine (mk_iUnion_le P).trans ?_
      exact (mul_le_mul' hd.le (ciSup_le' fun x ↦ (hP x).le)).trans_eq
        (mul_eq_self (lt_of_not_ge h).le)
    exact hi.not_ge ((hp U ho hn (Subset.refl U) _ hb).trans hl)

/-- A π-base in one region with a discrete code on a disjoint region. -/
public theorem families (ho : IsOpen G) (hn : G.Nonempty) (hr : Rich G)
    {P : Set (Set X)} (hp : Base G P) (hl : Lower G #P) :
    ∃ (U V : Set X) (Q : Set (Set X)), IsOpen U ∧ U.Nonempty ∧ U ⊆ G ∧ V ⊆ G ∧
      Disjoint U V ∧ Base U Q ∧ Double V Q := by
  obtain ⟨A, B, ha, han, hag, hb, hbn, hbg, hd⟩ := rich_split ho hn hr
  have hr' (W : Set X) (hw : W ⊆ G) : Rich W :=
    fun V hv hvn hvw ↦ hr V hv hvn (hvw.trans hw)
  have hl' (W : Set X) (hw : W ⊆ G) : Lower W #P :=
    fun V hv hvn hvw ↦ hl V hv hvn (hvw.trans hw)
  by_cases ht : Tags B P
  · let Q := {W ∈ P | W ⊆ A}
    refine ⟨A, B, Q, ha, han, hag, hbg, hd, ⟨?_, ?_⟩, single ht
      (mk_le_mk_of_subset (show Q ⊆ P from fun _ h ↦ h.1))⟩
    · exact fun W hw ↦ ⟨(hp.1 W hw.1).1, (hp.1 W hw.1).2.1, hw.2⟩
    · intro W hw hwn hwa
      obtain ⟨V, hv, hvw⟩ := hp.2 _ hw hwn (hwa.trans hag)
      exact ⟨V, ⟨hv, hvw.trans hwa⟩, hvw⟩
  obtain ⟨D, Q, hc, hq, hbase⟩ := decompose hb (hl' B hbg) (uncountable_base hr ho hn hp) ht
  obtain ⟨C, E, hC, hCn, hca, hE, hEn, hea, hce⟩ := rich_split ha han (hr' A hag)
  have hu := hca.trans hag
  have hv := hea.trans hag
  have h1 := below hC hCn (hr' C hu) (hl' C hu) hc
  have h2 (j : D) := below hE hEn (hr' E hv) (hl' E hv) (hq j)
  refine ⟨B, C ∪ E, ⋃ j, Q j, hb, hbn, hbg, union_subset hu hv,
    hd.symm.mono_right (union_subset hca hea), hbase, ?_⟩
  refine twice (L := fun j ↦ ↥(Q j)) hce h1 h2 ?_
  rw [mk_sigma]
  exact mk_iUnion_le_sum_mk

end TopologyByExample.OpenProblems.Resolved.CpTag
