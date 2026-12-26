/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpBlocks
import Mathlib.Topology.DiscreteSubset
import Mathlib.Analysis.Real.Cardinality

/-!
# Discrete selection after deleting the block limits

At stage n we only have finitely many pointwise requirements to meet.
Off their support, set the function far from its value at the apex on
the first n blocks and equal to its apex value on all later blocks. This
defines a continuous function. Each candidate limit is continuous at the
apex, so it stays close to its apex value at some point outside the union
of the countably many finite supports. Comparison at that point and at
the apex rules out the entire tail of the selection.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology Filter
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpBlocks

private theorem inj (n : ℕ) : Function.Injective (b n) := by
  intro r s h
  have he : X.d n r = X.d n s := congrArg Subtype.val h
  exact (X.d.inj he).2

private theorem open_tail (U : Set Y) :
    IsOpen U ↔ (a ∈ U → ∀ᶠ n in atTop, {r | b n r ∉ U}.Countable) := by
  have hi : IsInducing (Subtype.val : Y → X) := ⟨rfl⟩
  rw [hi.isOpen_iff]
  constructor
  · rintro ⟨W, hw, rfl⟩ ha
    obtain ⟨hp, hq⟩ := (open_iff W).mp hw
    exact (hp ha).mono fun n hn ↦ hq n hn
  intro h
  let I := {n | {r | b n r ∉ U}.Countable}
  let W := Subtype.val '' U ∪ X.q '' I
  have he (y : Y) : y.val ∈ W ↔ y ∈ U := by
    constructor
    · rintro (⟨z, hz, he⟩ | ⟨n, _, he⟩)
      · exact Subtype.val_injective he ▸ hz
      · exact (y.property n he.symm).elim
    exact fun hy ↦ Or.inl (mem_image_of_mem _ hy)
  refine ⟨W, (open_iff W).mpr ⟨?_, ?_⟩, Set.ext he⟩
  · intro ha
    exact (h ((he a).mp ha)).mono fun n hn ↦ Or.inr ⟨n, hn, rfl⟩
  · rintro n (⟨y, _, heq⟩ | ⟨m, hm, heq⟩)
    · exact (y.property n heq).elim
    have hm' : n ∈ I := X.q.inj heq ▸ hm
    refine (show {r | b n r ∉ U}.Countable from hm').mono ?_
    intro r hr
    change b n r ∉ U
    exact fun hru ↦ hr ((he (b n r)).mpr hru)

private theorem step (n : ℕ) (U : Set (CpUnitInterval Y)) (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ (g : CpUnitInterval Y) (S : Set Y), g ∈ U ∧ S.Countable ∧
      ∀ i < n, ∀ r, b i r ∉ S → 1 / 2 ≤ |(g.val (b i r)).val - (g.val a).val| := by
  classical
  obtain ⟨f, hf⟩ := hn
  have hi : IsInducing (Subtype.val : CpUnitInterval Y → Y → unitInterval) := ⟨rfl⟩
  obtain ⟨V, hv, rfl⟩ := hi.isOpen_iff.mp ho
  obtain ⟨F, W, hw, hF⟩ := isOpen_pi_iff.mp hv f.val hf
  let S := (F : Set Y)
  let c := f.val a
  let v : unitInterval := if c.val ≤ 1 / 2 then 1 else 0
  have hfar : 1 / 2 ≤ |v.val - c.val| := by
    by_cases h : c.val ≤ 1 / 2
    · refine le_trans ?_ (le_abs_self _)
      change 1 / 2 ≤ (if c.val ≤ 1 / 2 then (1 : unitInterval) else 0).val - c.val
      rw [ite_eq_left h]
      change 1 / 2 ≤ 1 - c.val
      linarith
    · refine le_trans ?_ (neg_le_abs _)
      change 1 / 2 ≤ -((if c.val ≤ 1 / 2 then (1 : unitInterval) else 0).val - c.val)
      rw [ite_eq_right h]
      change 1 / 2 ≤ -(0 - c.val)
      linarith
  let H := {y : Y | ∃ i < n, ∃ r, y.val = X.d i r}
  let g (y : Y) := if y ∈ S then f.val y else if y ∈ H then v else c
  have ha : g a = c := by
    have hn : a ∉ H := by simp [a, H]
    simp [g, hn, c]
  have he (i : ℕ) (r : ℝ) (hs : b i r ∉ S) :
      g (b i r) = if i < n then v else c := by
    have h : b i r ∈ H ↔ i < n := by simp [b, H]
    simp only [g, ite_eq_right hs, h]
  have hg : Continuous g := by
    refine continuous_def.mpr fun A _ ↦ (open_tail _).mpr fun hm ↦ ?_
    have hc : c ∈ A := ha ▸ (show g a ∈ A from hm)
    filter_upwards [eventually_ge_atTop n] with i hn
    refine (F.countable_toSet.preimage (inj i)).mono ?_
    intro r hr
    by_contra hs
    apply hr
    change g (b i r) ∈ A
    rw [he _ _ hs, ite_eq_right (not_lt.mpr hn)]
    exact hc
  refine ⟨⟨g, hg⟩, S, hF ?_, F.countable_toSet, fun i hi r hr ↦ ?_⟩
  · intro y hy
    change g y ∈ W y
    exact (show g y = f.val y from ite_eq_left hy).symm ▸ (hw y hy).2
  · change 1 / 2 ≤ |(g (b i r)).val - (g a).val|
    rw [ha, he _ _ hr, ite_eq_left hi]
    exact hfar

/-- On the dense subspace with all block limits removed, the pointwise
function space with interval values is discretely selective. -/
public theorem positive : IsDiscretelySelective (CpUnitInterval Y) := by
  intro U hu
  choose g S hg hs he using fun n ↦ step n (U n) (hu n).1 (hu n).2
  refine ⟨g, hg, isClosed_and_discrete_iff.mpr fun f ↦ disjoint_principal_right.mpr ?_⟩
  let A := {y : Y | |(f.val y).val - (f.val a).val| < 1 / 2}
  have ho : IsOpen A := isOpen_lt
    (((continuous_subtypeVal.comp f.property).sub continuous_const).abs) continuous_const
  have ha : a ∈ A := by simp [A]
  obtain ⟨i, hi⟩ := ((open_tail A).mp ho ha).exists
  have hc := hi.union ((countable_iUnion hs).preimage (inj i))
  obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).mp fun h ↦
    not_countable_univ (α := ℝ) (h ▸ hc)
  have hrA : b i r ∈ A := by_contra fun hn ↦ hr (Or.inl hn)
  let V := {w : CpUnitInterval Y | |(w.val (b i r)).val - (w.val a).val| < 1 / 2}
  have ev (y : Y) : Continuous (fun w : CpUnitInterval Y ↦ (w.val y).val) :=
    continuous_subtypeVal.comp ((continuous_apply y).comp continuous_subtypeVal)
  have hv : IsOpen V := isOpen_lt ((ev _).sub (ev _)).abs continuous_const
  let D := g '' Iic i \ {f}
  have hd : D.Finite := ((finite_Iic i).image g).subset sdiff_subset
  refine mem_nhdsWithin.mpr ⟨V ∩ Dᶜ, hv.inter hd.isClosed.isOpen_compl,
    ⟨hrA, fun hf ↦ hf.2 rfl⟩, ?_⟩
  rintro _ ⟨⟨hw, hwd⟩, hne⟩ ⟨n, rfl⟩
  rcases le_or_gt n i with hle | hgt
  · exact hwd ⟨⟨n, hle, rfl⟩, hne⟩
  · exact not_lt_of_ge (he n i hgt r fun h ↦ hr (Or.inr (mem_iUnion.mpr ⟨n, h⟩))) hw

end TopologyByExample.OpenProblems.Resolved.CpBlocks
