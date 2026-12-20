/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import all TopologyByExample.Theorems.SignSphereHomotopy
import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.CountableDispersionSet
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# A semi-Hausdorff space with countable dispersion and higher homotopy

Factor the sign map on the sphere by recording the sign and the
distance to the complement of its open upper set. Fibres are closed.
At a maximal sign met by a connected set, a rational cut in the
distance coordinate separates points unless the set meets the cut.

Adjoining a private convergent sequence to each point separates the
original points by regular open sets. Projection to the signs still
detects a nonzero higher homotopy group.

The final homotopy argument adapts SignSphereHomotopy, written by Codex
under the direction of David R. MacIver. This file was written by Codex
(OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Metric
open scoped unitInterval
noncomputable section

namespace TopologyByExample.OpenProblems.SignDispersion

open SignTriples Topology.IsUpperSet

private abbrev Sphere := EuclSphere 2

private theorem gauge (i : Sheet) :
    ∃ u : C(Sphere, ℝ), ∀ a, 0 < u a ↔ i ≤ signMap a := by
  let A := {a | i ≤ signMap a}
  have ho : IsOpen A := (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici i)).preimage signMap.continuous
  rcases Aᶜ.eq_empty_or_nonempty with he | hn
  · have h : A = univ := compl_empty_iff.mp he
    exact ⟨ContinuousMap.const _ 1, fun a ↦ iff_of_true zero_lt_one
      (show a ∈ A from h ▸ mem_univ a)⟩
  exact ⟨⟨_, continuous_infDist_pt (s := Aᶜ)⟩, fun a ↦
    (ho.isClosed_compl.notMem_iff_infDist_pos hn).symm.trans not_not⟩

private def g (i : Sheet) := (gauge i).choose

private theorem g_pos (i : Sheet) (a : Sphere) : 0 < g i a ↔ i ≤ signMap a :=
  (gauge i).choose_spec a

private structure Y where
  tag : Sheet
  ht : ℝ
  pos : 0 < ht

private def liftSign (a : Sphere) : Y :=
  ⟨signMap a, g (signMap a) a, (g_pos _ _).mpr le_rfl⟩

private instance : TopologicalSpace Y := TopologicalSpace.coinduced liftSign inferInstance

private theorem closed_cut (i : Sheet) (B : Set ℝ) (hb : IsClosed B)
    (hp : ∀ r ∈ B, 0 < r) : IsClosed {y : Y | y.tag = i ∧ y.ht ∈ B} := by
  have he : liftSign ⁻¹' {y : Y | y.tag = i ∧ y.ht ∈ B} =
      signMap ⁻¹' Iic i ∩ g i ⁻¹' B := by
    ext a
    change (signMap a = i ∧ g (signMap a) a ∈ B) ↔ signMap a ≤ i ∧ g i a ∈ B
    constructor
    · rintro ⟨e, h⟩
      exact ⟨e.le, e ▸ h⟩
    rintro ⟨hle, h⟩
    have e := le_antisymm hle ((g_pos _ _).mp (hp _ h))
    exact ⟨e, e.symm ▸ h⟩
  have hc : IsClosed (Iic i) := isOpen_compl_iff.mp (isOpen_iff_isUpperSet.mpr
    fun _ _ h hn hle ↦ hn (h.trans hle))
  apply isClosed_coinduced.mpr
  rw [he]
  exact (hc.preimage signMap.continuous).inter (hb.preimage (g i).continuous)

private instance : T1Space Y where
  t1 y := by
    have h := closed_cut y.tag {y.ht} isClosed_singleton (by rintro _ rfl; exact y.pos)
    convert h using 1
    ext z
    cases y
    cases z
    simp

private theorem open_cut (i : Sheet) (r : ℝ) :
    IsOpen {y : Y | i < y.tag ∨ i = y.tag ∧ r < y.ht} := by
  have he : liftSign ⁻¹' {y : Y | i < y.tag ∨ i = y.tag ∧ r < y.ht} =
      signMap ⁻¹' Ioi i ∪ (signMap ⁻¹' Ici i ∩ g i ⁻¹' Ioi r) := by
    ext a
    change (i < signMap a ∨ i = signMap a ∧ r < g (signMap a) a) ↔
      i < signMap a ∨ i ≤ signMap a ∧ r < g i a
    by_cases h : i = signMap a
    · simp [h]
    exact ⟨fun e ↦ e.elim Or.inl fun e ↦ (h e.1).elim,
      fun e ↦ e.elim Or.inl fun e ↦ Or.inl (lt_of_le_of_ne e.1 h)⟩
  apply isOpen_coinduced.mpr
  rw [he]
  exact ((isOpen_iff_isUpperSet.mpr (IsUpperSet.Ioi _)).preimage signMap.continuous).union
    (((isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici _)).preimage signMap.continuous).inter
      (isOpen_Ioi.preimage (g i).continuous))

private theorem disp : HasCountableDispersionSet Y := by
  let D := {y : Y | ∃ q : ℚ, y.ht = q}
  have hc : D.Countable := by
    let f (y : Y) := (y.tag, y.ht)
    have hi : Function.Injective f := by rintro ⟨a,b,_⟩ ⟨c,d,_⟩; simp [f]
    apply ((countable_univ (α := Sheet)).prod
      (countable_range ((↑) : ℚ → ℝ))).preimage hi |>.mono
    intro y h
    exact
        ⟨trivial, by obtain ⟨q, hq⟩ := h; exact ⟨q, hq.symm⟩⟩
  refine ⟨D, hc, fun S hs hcon ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact subsingleton_empty
  obtain ⟨i, ⟨x, hx, rfl⟩, hmax⟩ :=
    (Y.tag '' S).toFinite.exists_maximal (hn.image Y.tag)
  have aux (q : ℚ) (hq : 0 < (q : ℝ)) (y z : Y) (hy : y ∈ S) (hz : z ∈ S)
      (he : x.tag = y.tag) (hlt : (q : ℝ) < y.ht) :
      x.tag = z.tag ∧ (q : ℝ) ≤ z.ht := by
    by_contra h
    have hcl := closed_cut x.tag (Ici (q : ℝ)) isClosed_Ici (fun _ hr ↦ hq.trans_le hr)
    obtain ⟨w, hw, hw', hno⟩ := hcon _ _ (open_cut x.tag q) hcl.isOpen_compl
      (fun v hv ↦ by
        by_cases h : v.tag = x.tag ∧ (q : ℝ) ≤ v.ht
        · exact Or.inl (Or.inr ⟨h.1.symm, h.2.lt_of_ne
            (fun e ↦ hs hv ⟨q, e.symm⟩)⟩)
        exact Or.inr h)
      ⟨y, hy, Or.inr ⟨he, hlt⟩⟩ ⟨z, hz, fun h' ↦ h ⟨h'.1.symm, h'.2⟩⟩
    rcases hw' with h' | h'
    · exact h'.not_ge (hmax (mem_image_of_mem _ hw) h'.le)
    exact hno ⟨h'.1.symm, h'.2.le⟩
  apply Set.subsingleton_of_forall_eq x
  intro y hy
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn x.pos
  have he := (aux q hq x y hx hy rfl hq').1
  have hh : y.ht = x.ht := by
    rcases lt_trichotomy y.ht x.ht with h | h | h
    · obtain ⟨a, ha, ha'⟩ := exists_rat_btwn h
      exact (ha.not_ge (aux a (y.pos.trans ha) x y hx hy rfl ha').2).elim
    · exact h
    obtain ⟨a, ha, ha'⟩ := exists_rat_btwn h
    exact (ha.not_ge (aux a (x.pos.trans ha) y x hy hx he ha').2).elim
  cases x
  cases y
  simp only [Y.mk.injEq]
  exact ⟨he.symm, hh⟩

private structure E where
  old : Y
  idx : Option ℕ

private def core (y : Y) : E := ⟨y, none⟩

private def leaf (y : Y) (n : ℕ) : E := ⟨y, some n⟩

private instance : TopologicalSpace E where
  IsOpen U := IsOpen (core ⁻¹' U) ∧ ∀ y, core y ∈ U → ∀ᶠ n in atTop, leaf y n ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1,
    fun y hy ↦ (hu.2 y hy.1).and (hv.2 y hy.2)⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro y ⟨U, hu, hy⟩
    exact ((h U hu).2 _ hy).mono fun _ hn ↦ mem_sUnion_of_mem hn hu

private theorem proj_cont : Continuous E.old :=
  continuous_def.mpr fun _ hu ↦ ⟨hu, fun _ hx ↦ Eventually.of_forall fun _ ↦ hx⟩

private theorem clopen_leaf (y : Y) (n : ℕ) : IsClopen ({leaf y n} : Set E) := by
  have he : core ⁻¹' {leaf y n} = ∅ := by ext; simp [core, leaf]
  constructor
  · rw [← isOpen_compl_iff]
    refine ⟨by rw [preimage_compl, he, compl_empty]; exact isOpen_univ, fun x _ ↦ ?_⟩
    filter_upwards [eventually_gt_atTop n] with m hm
    exact fun h ↦ hm.ne' (Option.some.inj (congrArg E.idx h))
  exact ⟨by rw [he]; exact isOpen_empty, fun _ h ↦ by cases h⟩

private theorem semi : SemiHausdorffSpace E := by
  constructor
  rintro ⟨x, i⟩ ⟨y, j⟩ hne
  cases i with
  | some n =>
    have hc := clopen_leaf x n
    exact ⟨_, isRegularOpen_iff.mpr (by rw [hc.1.closure_eq, hc.2.interior_eq]), rfl, Ne.symm hne⟩
  | none =>
    cases j with
    | some m =>
      have hc := (clopen_leaf y m).compl
      exact ⟨({leaf y m} : Set E)ᶜ,
        isRegularOpen_iff.mpr (by rw [hc.1.closure_eq, hc.2.interior_eq]), hne,
        fun h ↦ h rfl⟩
    | none =>
      let U := E.old ⁻¹' ({y}ᶜ : Set Y)
      have ho : IsOpen U := isOpen_compl_singleton.preimage proj_cont
      have hx : core x ∈ U := fun h ↦ hne (congrArg core h)
      refine ⟨_, isRegularOpen_interior_closure U, interior_maximal subset_closure ho hx, ?_⟩
      intro hy
      obtain ⟨n, hn⟩ := ((show IsOpen (interior (closure U)) from isOpen_interior).2 y hy).exists
      obtain ⟨_, rfl, he⟩ := mem_closure_iff.mp (interior_subset hn) _ (clopen_leaf y n).2 rfl
      exact he rfl

private theorem dispE : HasCountableDispersionSet E := by
  obtain ⟨D, hd, ht⟩ := disp.exists_set
  refine ⟨core '' D, hd.image _, fun S hs hc ↦ ?_⟩
  by_cases h : ∃ y n, leaf y n ∈ S
  · obtain ⟨y, n, hn⟩ := h
    have hsub := hc.subset_isClopen (clopen_leaf y n) ⟨_, hn, rfl⟩
    exact fun _ hx _ hy ↦ subsingleton_singleton (hsub hx) (hsub hy)
  have he (p : E) (hp : p ∈ S) : core p.old = p := by
    rcases p with ⟨y, _ | n⟩
    · rfl
    exact (h ⟨y, n, hp⟩).elim
  have hsub : E.old '' S ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩ hd'
    exact hs hx ⟨_, hd', he _ hx⟩
  have hh := ht _ hsub (hc.image _ proj_cont.continuousOn)
  intro x hx y hy
  exact (he _ hx).symm.trans ((congrArg core
    (hh (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))).trans (he _ hy))

private def a : C(Sphere, E) :=
  ⟨core ∘ liftSign, (show Continuous core from continuous_def.mpr fun _ h ↦ h.1).comp
    continuous_coinduced_rng⟩

private def b : C(E, Sheet) :=
  ⟨Y.tag ∘ E.old, (show Continuous Y.tag from
    continuous_coinduced_dom.mpr signMap.continuous).comp proj_cont⟩

private theorem higher : ¬AsphericalSpace E := by
  intro he
  apply CWManifolds.sphere_not_aspherical
  refine ⟨fun x n hn ↦ ⟨fun p r ↦ ?_⟩⟩
  refine Quotient.inductionOn₂ p r fun u v ↦ Quotient.sound ?_
  let proj (w : GenLoop (Fin n) Sphere x) : GenLoop (Fin n) E (a x) :=
    ⟨a.comp w.val, fun t ht ↦ congrArg a (w.property t ht)⟩
  have eq := (he.out (a x) n hn).elim
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (a x)) (proj u))
    (Quotient.mk (GenLoop.Homotopic.setoid (Fin n) (a x)) (proj v))
  have hd : IsClosed (Cube.boundary (Fin n)) := by
    have h : Cube.boundary (Fin n) =
        ⋃ i : Fin n, (fun x : Fin n → I ↦ x i) ⁻¹' {0, 1} := by
      ext z
      simp [Cube.boundary]
    rw [h]
    exact isClosed_iUnion_of_finite fun i ↦ (Set.toFinite _).isClosed.preimage (continuous_apply i)
  have hh : (a.comp u.val).HomotopicRel (a.comp v.val) (Cube.boundary (Fin n)) :=
    Quotient.exact eq
  exact reflects hd u.property v.property (hh.comp_continuousMap b)

/-- TBE-OP-11305 has an affirmative answer. -/
public theorem op11305 : FrontierMined.RankedTriple0193 := ⟨E, inferInstance, higher, dispE, semi⟩

end TopologyByExample.OpenProblems.SignDispersion
