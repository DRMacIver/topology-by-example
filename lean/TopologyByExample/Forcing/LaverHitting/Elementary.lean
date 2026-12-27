/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Fusion
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.MartinAxiom.Hechler
import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
import TopologyByExample.Forcing.MartinAxiom.Towers
import TopologyByExample.Forcing.MartinAxiom.Unions
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Reflection of pure witnesses to countable elementary submodels

The tests and the possible witnessing trees with a prescribed stem can be
defined by bounded formulas. Elementarity consequently provides witnesses
in the submodel without requiring the hitting set itself to belong to it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverHitting

variable {M : Set ZFSet.{u}} [TransitiveModel M] {θ N T t s D H i A : ZFSet.{u}}

/-- The elementary submodel and the two poset parameters needed for reflection. -/
structure Context (M : Set ZFSet.{u}) [TransitiveModel M] (θ N : ZFSet.{u}) : Prop where
  mem : θ ∈ M
  regular : IsRegularCardinalIn M θ
  large : ZFSet.omega.{u} ∈ θ
  elem : IsCountableElemSubmodel M N (heredCardLtIn M θ)
  carrier : (laverPoset M).P ∈ N
  order : (laverPoset M).le ∈ N

namespace Context

variable (C : Context M θ N)

include C

theorem trans (h : A ∈ N) : A ∈ M := TransitiveModel.trans C.elem.1 h

theorem omega_mem : ZFSet.omega.{u} ∈ N :=
  elemSubmodel_omega_mem C.mem C.regular C.large C.elem.2.2 ⟨_, C.carrier⟩

theorem nat_mem (hi : i ∈ ZFSet.omega) : i ∈ N :=
  elemSubmodel_omega_subset C.mem C.regular C.large C.elem.2.2 ⟨_, C.carrier⟩ hi

theorem node_mem (hT : IsLaverTree M T) (ht : T ∈ N) (hu : t ∈ T) : t ∈ N :=
  elemSubmodel_countable_subset C.mem C.regular C.large C.elem.2.2 ht
    (isCountableIn_of_subset hT.1 (finSeqs_mem_of_mem TransitiveModel.omega_mem)
      hT.2.1 isCountableIn_finSeqs_omega) hu

private theorem reflect_sep (ha : A ∈ N) {P : ZFSet.{u} → Prop}
    {R : (ℕ → ZFSet.{u}) → Prop} (hr : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ N)
    (he : ∀ x ∈ A, R (envCons x (envOfList l)) ↔ P x) : ZFSet.sep P A ∈ N := by
  exact elemSubmodel_sep_mem_of_pureDelta0 C.mem C.regular C.large C.elem ha hr l hl he

private theorem pick (ha : A ∈ N) (hne : ∃ x, x ∈ A) : ∃ x ∈ N, x ∈ A := by
  obtain ⟨x, hx⟩ := hne
  have hh := heredCardLtIn_isTransitive C.mem C.regular.1
  exact elemSubmodel_witness C.elem.2.2 (φ := .mem 0 1) (ρ := fun _ ↦ A)
    (fun _ ↦ ha) ⟨x, hh _ (C.elem.2.2.1 ha) hx, hx⟩

theorem cones : ConeClosed M N := by
  intro W hw hW v hv
  exact C.reflect_sep hw ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0))
    [v] (by simpa using C.node_mem hW hw hv) fun _ _ ↦ Iff.rfl

private theorem dense_stem (hT : IsLaverTree M T) (ht : T ∈ N) (hu : t ∈ T)
    (hd : D ∈ N) {W} (hw : W ∈ D) (hle : (laverPoset M).Le W T) (hst : IsLaverStem W t) :
    ∃ V ∈ N, V ∈ D ∧ (laverPoset M).Le V T ∧ IsLaverStem V t := by
  have hu' := C.node_mem hT ht hu
  let P (V) := V ∈ D ∧ (laverPoset M).Le V T ∧ IsLaverStem V t
  have hm : ZFSet.sep P (laverPoset M).P ∈ N := by
    refine C.reflect_sep C.carrier ((PureDelta0.mem 0 1).and
      ((PureDelta0.pair_mem 0 2 3).and (pureDelta0_isLaverStem 4 0 5)))
      [D, T, (laverPoset M).le, ZFSet.omega, t] ?_ ?_
    · simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl) <;>
        first | assumption | exact C.order | exact C.omega_mem
    intro x hx
    exact and_congr Iff.rfl (and_congr Iff.rfl
      (isLaverStem_iff_pureDelta0 (s := t) (mem_laverP.mp hx).2.1))
  obtain ⟨V, hv, hp⟩ := C.pick hm ⟨W, ZFSet.mem_sep.mpr ⟨hle.mem_left, hw, hle, hst⟩⟩
  exact ⟨V, hv, (ZFSet.mem_sep.mp hp).2⟩

/-- A pure extension supported on trees making the trace of a dense set predense. -/
theorem dense (hd : D ∈ N) (hden : (laverPoset M).IsDense D)
    (ht : T ∈ N) (hT : IsLaverTree M T) (hs : IsLaverStem T s) :
    Good M (ready M N (D ∩ N)) T s := by
  have ha := ready_mem C.elem.1 (TransitiveModel.inter_mem (C.trans hd) C.elem.1)
  by_contra hbad
  obtain ⟨R, hr, -, hpr⟩ := laver_prune hT hs
    (P := fun t ↦ ¬ Good M (ready M N (D ∩ N)) T t) (definable_good hT ha).not hbad
    (fun t ht' hst hb b hb' ↦ by
      have hnt := mt (Good.of_succ hT ha ht') hb
      push Not at hnt
      obtain ⟨c, hc, hc'⟩ := hnt
      obtain ⟨k, hk, hbc, hu⟩ := hs.2.2 t ht' hst (b ∪ c)
        (union_mem_of_isOrdinal isOrdinal_omega hb' hc)
      obtain ⟨hbk, hck⟩ := mem_of_union_mem_omega hb' hc hk hbc
      exact ⟨k, hk, hbk, hu, hc' k hk hck hu⟩)
  obtain ⟨W, hw, hwr⟩ := hden R hr.mem_left
  obtain ⟨hW, _, hsub⟩ := laverPoset_le_iff.mp hwr
  obtain ⟨w, hw'⟩ := hW.2.2.2
  have hwt := hwr.trans hr
  have hsub' := (laverPoset_le_iff.mp hwt).2.2
  obtain ⟨V, hv, hvD, hvt, hv'⟩ := C.dense_stem hT ht (hsub' hw'.1) hd hw hwt hw'
  refine hpr w (hsub hw'.1) (hw'.subset_of_tree_subset hT.2.1 hsub' hs)
    ⟨V, hvt, hv', Supported.of_mem (ZFSet.mem_sep.mpr ⟨hv, ?_⟩)⟩
  exact fun _ h ↦ ⟨_, ZFSet.mem_inter.mpr ⟨hvD, hv⟩, .of_le h⟩

omit C in
private theorem color_witness_formula :
    ∃ R, PureDelta0 R ∧ ∀ S ∈ (laverPoset M).P, ∀ i t : ZFSet.{u},
      R (envCons S (envOfList [i, t, T, D, ZFSet.omega, (laverPoset M).P, (laverPoset M).le])) ↔
        (laverPoset M).Le S T ∧ IsLaverStem S t ∧
          IsPredenseBelow (laverPoset M) (column (laverPoset M) D i) S := by
  refine ⟨_, (PureDelta0.pair_mem 0 3 7).and ((pureDelta0_isLaverStem 5 0 2).and
    (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 1 8).imp
      (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 6).and
        (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 2 10).and (PureDelta0.pair_mem 0 1 10)))))))),
    fun S hs i t ↦ ?_⟩
  refine and_congr Iff.rfl (and_congr
    (isLaverStem_iff_pureDelta0 (s := t) (mem_laverP.mp hs).2.1) ?_)
  constructor
  · intro h V hv
    obtain ⟨a, ha, hp, hc⟩ := h V hv.mem_left hv
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, hp⟩, hc⟩
  intro h V _ hv
  obtain ⟨a, ha, hc⟩ := h V hv
  exact ⟨a, (ZFSet.mem_sep.mp ha).1, (ZFSet.mem_sep.mp ha).2, hc⟩

omit C in
private theorem color_formula :
    ∃ R, PureDelta0 R ∧ ∀ i t : ZFSet.{u},
      R (envCons i (envOfList [t, T, D, ZFSet.omega, (laverPoset M).P, (laverPoset M).le])) ↔
        LaverHasColor M T (column (laverPoset M) D i) t := by
  obtain ⟨R, hr, he⟩ := color_witness_formula (M := M) (T := T) (D := D)
  simp only [envOfList_cons] at he
  refine ⟨_, PureDelta0.bex 5 hr, fun i t ↦ ?_⟩
  constructor
  · rintro ⟨S, hs, hh⟩
    exact ⟨S, (he S hs i t).mp (by simpa only [envOfList_cons] using hh)⟩
  rintro ⟨S, hs, hh⟩
  exact ⟨S, hs.mem_left, by simpa only [envOfList_cons] using (he S hs.mem_left i t).mpr ⟨hs, hh⟩⟩

theorem color_witness (ht : T ∈ N) (hu : t ∈ N) (hd : D ∈ N) (hi : i ∈ ZFSet.omega)
    (h : LaverHasColor M T (column (laverPoset M) D i) t) :
    ∃ S ∈ N, (laverPoset M).Le S T ∧ IsLaverStem S t ∧
      IsPredenseBelow (laverPoset M) (column (laverPoset M) D i) S := by
  obtain ⟨R, hr, he⟩ := color_witness_formula (M := M) (T := T) (D := D)
  let P (S) := (laverPoset M).Le S T ∧ IsLaverStem S t ∧
    IsPredenseBelow (laverPoset M) (column (laverPoset M) D i) S
  have hm : ZFSet.sep P (laverPoset M).P ∈ N := by
    refine C.reflect_sep C.carrier hr
      [i, t, T, D, ZFSet.omega, (laverPoset M).P, (laverPoset M).le] ?_
      (fun S hs ↦ he S hs i t)
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    all_goals first | assumption | exact C.nat_mem hi | exact C.omega_mem |
      exact C.carrier | exact C.order
  obtain ⟨S, hs, hh⟩ := h
  obtain ⟨V, hv, hp⟩ := C.pick hm ⟨S, ZFSet.mem_sep.mpr ⟨hs.mem_left, hs, hh⟩⟩
  exact ⟨V, hv, (ZFSet.mem_sep.mp hp).2⟩

theorem stem_test (ht : T ∈ N) (hu : t ∈ N) (hd : D ∈ N) :
    ZFSet.sep (fun i ↦ LaverHasColor M T (column (laverPoset M) D i) t) ZFSet.omega ∈ N := by
  obtain ⟨R, hr, he⟩ := color_formula (M := M) (T := T) (D := D)
  refine C.reflect_sep C.omega_mem hr
    [t, T, D, ZFSet.omega, (laverPoset M).P, (laverPoset M).le] ?_ (fun i _ ↦ he i t)
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
  all_goals first | assumption | exact C.omega_mem | exact C.carrier | exact C.order

theorem child_test (hT : IsLaverTree M T) (ht : T ∈ N) (hu : t ∈ T) (hd : D ∈ N)
    {b} (hb : b ∈ ZFSet.omega) :
    ZFSet.sep (ChildTest M T (column (laverPoset M) D) t b) ZFSet.omega ∈ N := by
  obtain ⟨R, hr, he⟩ := color_formula (M := M) (T := T) (D := D)
  let f : ℕ → ℕ := fun | 0 => 2 | 1 => 0 | j+2 => j+5
  have hf (i k u) :
      envCons u (envCons k (envCons i (envOfList [t, b, T, D, ZFSet.omega,
        (laverPoset M).P, (laverPoset M).le]))) ∘ f =
        envCons i (envOfList [u, T, D, ZFSet.omega, (laverPoset M).P, (laverPoset M).le]) := by
    funext j
    rcases j with _ | _ | _ <;> rfl
  refine C.reflect_sep C.omega_mem
    (PureDelta0.bex 5 ((PureDelta0.mem 3 0).and (PureDelta0.bex 4
      ((pureDelta0_isSnoc 7 3 1 0).and (hr.reindex f)))))
    [t, b, T, D, ZFSet.omega, (laverPoset M).P, (laverPoset M).le] ?_ ?_
  · simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    all_goals first | assumption | exact C.node_mem hT ht hu | exact C.nat_mem hb |
      exact C.omega_mem | exact C.carrier | exact C.order
  intro i _
  constructor
  · rintro ⟨k, hk, hbk, u, hu', hs, hr'⟩
    have hcol := (he i u).mp ((congrArg R (hf i k u)).mp hr')
    obtain rfl := (isSnoc_iff_pureDelta0 (k := k) (u := u) (hT.2.1 hu)).mp hs
    exact ⟨k, hk, hbk, hu', hcol⟩
  rintro ⟨k, hk, hbk, htk, hcol⟩
  exact ⟨k, hk, hbk, snoc t k, htk, (isSnoc_iff_pureDelta0 (hT.2.1 hu)).mpr rfl,
    (congrArg R (hf i k (snoc t k))).mpr ((he i _).mpr hcol)⟩

end Context

/-- A set meeting all infinite subsets of ω in N. -/
def Hits (N H : ZFSet.{u}) : Prop :=
  ∀ X ∈ N, IsInfiniteSubOmega X → ∃ i ∈ X, i ∈ H

theorem Hits.test {P : ZFSet.{u} → Prop} (h : Hits N H)
    (hp : ZFSet.sep P ZFSet.omega ∈ N) : HitsTest H P := by
  intro hu
  obtain ⟨i, hi, hiH⟩ := h _ hp ⟨ZFSet.sep_subset, fun m hm ↦ by
    obtain ⟨j, hj, hmj, hpj⟩ := hu m hm
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, hpj⟩, hmj⟩⟩
  exact ⟨i, (ZFSet.mem_sep.mp hi).1, hiH, (ZFSet.mem_sep.mp hi).2⟩

/-- Every condition can be strengthened to witness an arbitrarily high index. -/
def UnboundedTable (Q : ForcingPoset M) (D : ZFSet.{u}) : Prop :=
  ∀ R ∈ Q.P, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧
    ∃ a ∈ Q.P, Q.Le a R ∧ ZFSet.pair a i ∈ D

/-- An infinite test from the generic submodel can be hit by pure extension. -/
theorem Context.table (C : Context M θ N) (hh : H ∈ M) (hit : Hits N H)
    (hd : D ∈ N) (hunb : UnboundedTable (laverPoset M) D)
    (ht : T ∈ N) (hT : IsLaverTree M T) (hs : IsLaverStem T s) :
    Good M (ready M N (choices (laverPoset M) D H)) T s := by
  refine Good.of_hits hT hs C.elem.1 (C.trans hd) hh ?_
    (hit.test (C.stem_test ht (C.node_mem hT ht hs.1) hd))
    (fun _ hu _ _ hb ↦ hit.test (C.child_test hT ht hu hd hb))
    (fun _ hu _ _ hi ↦ C.color_witness ht (C.node_mem hT ht hu) hd hi)
  intro R hr m hm
  obtain ⟨i, hi, hmi, a, ha, har, hp⟩ := hunb R hr.mem_left m hm
  exact ⟨i, hi, hmi, a, ZFSet.mem_sep.mpr ⟨ha, hp⟩, (ForcingPoset.Compat.of_le har).symm⟩

end TopologyByExample.Forcing.LaverHitting
