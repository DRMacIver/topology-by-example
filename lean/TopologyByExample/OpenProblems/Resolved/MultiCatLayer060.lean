/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman,
  Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.NumberTheory.Padics.ProperSpace
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.SetTheory.Cardinal.Subfield
import Mathlib.Tactic.LinearCombination
import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Lawrence.Main
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0316
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer049
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer052
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer060`

DAG-level domain-clustered bundle of 11 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CpFiniteImage/DoubleJump.lean
section _Consolidated_001

/-!
# A noncosmic σ-compact image from the double arrow

Threshold the jumps of a real-valued function across the adjacent pairs. To see that only
finitely many jumps remain, cover the compact set of ordered pairs with a large increase by
open rectangles that straddle an adjacent cut. An adjacent pair belongs to precisely one
such rectangle. A finite sum of continuous step functions realizes any finite profile.

This file was written by Codex (OpenAI's GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.FiniteCoordinates

private abbrev I := unitInterval
private abbrev K := DoubleArrow
private def label (d : I) : I := ⟨((d:ℝ) + 1) / 3, by
  constructor <;> linarith [d.property.1, d.property.2]⟩

private theorem label_pos (d : I) : 0 < label d := show (0:ℝ) < _ by
  change 0 < ((d:ℝ) + 1) / 3
  linarith [d.property.1]

private theorem label_lt (d : I) : label d < 1 := show _ < (1:ℝ) by
  change ((d:ℝ) + 1) / 3 < 1
  linarith [d.property.2]

private theorem label_inj : Injective label := by
  intro a b h
  apply Subtype.ext
  have he := congrArg Subtype.val h
  change ((a:ℝ) + 1) / 3 = ((b:ℝ) + 1) / 3 at he
  linarith

private abbrev lo (d : I) := DoubleArrow.lower (label d) (label_pos d)
private abbrev hi (d : I) := DoubleArrow.upper (label d) (label_lt d)
private theorem gap (d : I) : lo d ⋖ hi d := DoubleArrow.lower_covBy_upper

private theorem finite_jumps (f : CpSpace K) :
    {d : I | 1 ≤ f.val (hi d) - f.val (lo d)}.Finite := by
  classical
  let A : Set (K × K) := {q | q.1 ≤ q.2} ∩ {q | f.val q.1 + 1 ≤ f.val q.2}
  have hc : IsCompact A := ((isClosed_le continuous_fst continuous_snd).inter
    (isClosed_le ((f.property.comp continuous_fst).add continuous_const)
      (f.property.comp continuous_snd))).isCompact
  let Cut := {c : K × K // c.1 ⋖ c.2}
  let rect (c : Cut) : Set (K × K) := Iio c.val.2 ×ˢ Ioi c.val.1
  have cov : A ⊆ ⋃ c : Cut, rect c := by
    rintro ⟨a, b⟩ ⟨hab, hf⟩
    have hlt : a < b := hab.lt_of_ne (by
      rintro rfl
      change f.val a + 1 ≤ f.val a at hf
      linarith)
    obtain ⟨c, d, hac, hcd, hdb⟩ := DoubleArrow.exists_covBy_between hlt
    exact mem_iUnion.mpr ⟨⟨(c, d), hcd⟩, hac.trans_lt hcd.lt, hcd.lt.trans_le hdb⟩
  obtain ⟨T, hT⟩ := hc.elim_finite_subcover rect (fun _ ↦ isOpen_Iio.prod isOpen_Ioi) cov
  have hlo : Injective lo := fun i j h ↦ label_inj (congrArg DoubleArrow.proj h)
  refine ((T.finite_toSet.image (fun c : Cut ↦ c.val.1)).preimage hlo.injOn).subset ?_
  intro i h
  have ha : (lo i, hi i) ∈ A := ⟨(gap _).le, by
    change f.val (lo i) + 1 ≤ f.val (hi i)
    change 1 ≤ f.val (hi i) - f.val (lo i) at h
    linarith⟩
  obtain ⟨c, hc, hm⟩ := mem_iUnion₂.mp (hT ha)
  exact ⟨c, hc, le_antisymm ((gap i).le_of_lt hm.2) (c.property.le_of_lt hm.1)⟩

private def step (d : I) (x : K) : ℝ := if lo d < x then 1 else 0

private theorem continuous_step (d : I) : Continuous (step d) := by
  have hcl : IsClosed (Ioi (lo d)) := (gap d).Ioi_eq ▸ isClosed_Ici
  apply continuous_if _ continuous_const.continuousOn continuous_const.continuousOn
  intro z hz
  change z ∈ frontier (Ioi (lo d)) at hz
  rw [(show IsClopen (Ioi (lo d)) from ⟨hcl, isOpen_Ioi⟩).frontier_eq] at hz
  exact hz.elim

private theorem step_diff (i j : I) :
    step i (hi j) - step i (lo j) = if i=j then 1 else 0 := by
  change (if lo i < hi j then (1:ℝ) else 0) - (if lo i < lo j then 1 else 0) = _
  by_cases h : i=j
  · subst j
    simp only [(gap i).lt, ↓reduceIte, lt_self_iff_false, sub_zero]
  · have hl := label_inj.ne h
    rcases lt_or_gt_of_ne hl with hh|hh <;> simp [lo, hi, hh, hh.le, hh.not_gt, hh.not_ge, h]

/-- The finite-support cube is also a continuous image of functions on the double arrow. -/
theorem double_surjection :
    ∃ φ : CpSpace DoubleArrow → Y unitInterval, Continuous φ ∧ Surjective φ := by
  classical
  let φ (f : CpSpace K) : Y I := ⟨fun d ↦ clip (f.val (hi d) - f.val (lo d)),
    (finite_jumps f).subset (fun d h ↦ le_of_not_ge (fun h' ↦ h (clip_zero h')))⟩
  have ev (x : K) : Continuous fun f : CpSpace K ↦ f.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  refine ⟨φ, (continuous_pi fun d : I ↦ continuous_clip.comp ((ev (hi d)).sub
    (ev (lo d)))).subtype_mk _, ?_⟩
  intro y
  let T := y.property.toFinset
  let f (x : K) := ∑ i ∈ T, ((y.val i : ℝ) + 1) * step i x
  have hf : Continuous f :=
    continuous_finsetSum _ fun i _ ↦ continuous_const.mul (continuous_step i)
  refine ⟨⟨f, hf⟩, Subtype.ext (funext fun d ↦ ?_)⟩
  change clip ((∑ i ∈ T, _ * step i (hi d)) - ∑ i ∈ T, _ * step i (lo d)) = _
  rw [← Finset.sum_sub_distrib]
  simp_rw [← mul_sub, step_diff, mul_ite, mul_one, mul_zero]
  by_cases hd : d ∈ T
  · simpa only [ne_eq, Finset.sum_ite_eq', hd, ↓reduceIte] using clip_shift (y.val d)
  · have hy : y.val d = 0 := by
      by_contra h
      exact hd (y.property.mem_toFinset.mpr h)
    simp only [ne_eq, Finset.sum_ite_eq', hd, ↓reduceIte, clip_zero (by norm_num : (0 : ℝ) ≤ 1), hy]

/-- Tkachuk's perfectly normal compact example question. -/
theorem not_perfect_countableNetwork :
    ¬ TkachukCpOpenProblems.PerfectlyNormalCompactCpSigmaCompactImageCountableNetwork := by
  obtain ⟨φ, hφ, hs⟩ := double_surjection
  intro h
  exact no_network I (h K (Y I) φ inferInstance inferInstance inferInstance inferInstance
    inferInstance (sigmaCompact I) hφ hs)

/-- The same question is repeated in Tkachuk’s survey. -/
theorem not_perfect_cosmic :
    ¬ QagtPartQ2.TkachukPerfectlyNormalCompactCpOntoSigmaCompactCosmic := by
  obtain ⟨φ, hφ, hs⟩ := double_surjection
  intro h
  exact no_network I (h K (Y I) φ inferInstance inferInstance inferInstance inferInstance
    (sigmaCompact I) hφ hs)

end TopologyByExample.OpenProblems.Solutions.FiniteCoordinates

end

end _Consolidated_001

-- Source: CriticalPowers.lean
section _Consolidated_002

/-!
# Finite critical powers of strongly pseudocompact abelian groups

For every positive n we construct a strongly pseudocompact abelian group H
of weight at least continuum whose nth power is totally minimal but whose
(n + 1)st power fails minimality. This answers Questions 5.6(c), 5.7(A) and
5.7(B) of Dikranjan, He and Peng, *Open questions on products of minimal
groups*, QAGT 42 (2024). For 5.7(B) we need no cardinal arithmetic hypothesis.
Taking n = 1 also gives negative answers to the product and square questions.

Write F for the 2-adic field and R for its ring of integers. We first build
an additive subgroup V of F^(n + 1). For every n vectors, some common unit
multiple of them belongs to V. Yet the only t for which V contains t times
every standard basis vector is zero.

Enumerate the n-tuples of vectors in order type the initial ordinal of |F|.
At each step the subfield L generated by the coordinates seen through that
step and the earlier units has cardinality less than |F|. Choose a unit u
outside L. Add the u-multiples of the current tuple to the generators of V.

If all t times the basis vectors belonged to V, finitely many stages would
witness this. At the last such stage every coordinate splits uniquely as an
old contribution in L and a new one in uL. Thus the new contributions form
a common scalar multiple of the basis. But they lie in the span of only n
vectors, so this scalar is zero. Inductively t is zero.

Choose an F-linear functional on F^ℝ vanishing on the countably supported
vectors and sending 1 to 1. In K = (R^ℝ)^(n + 1) let H be the preimage of V
under coordinatewise application of this functional. H contains the sigma
product. The unit condition gives total density of H^n in K^n, since closed
subgroups are stable under multiplication by R. In K^(n + 1), the tuple of
constant blocks equal to t times the basis vectors, as t ranges over R,
gives a nontrivial closed subgroup missing H^(n + 1) except at the identity.

This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function Filter Topology TopologicalSpace Cardinal
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.CriticalPowers

local notation "F" => ℚ_[2]
local notation "Z₂" => ℤ_[2]

private theorem unit_outside (L : Subfield F) (h : #L < #F) :
    ∃ u : Z₂ˣ, ((u : Z₂) : F) ∉ L := by
  let B := Metric.ball (1 : F) 1
  have he : #B = #F := cardinal_eq_of_mem_nhds F (Metric.ball_mem_nhds _ zero_lt_one)
  obtain ⟨x, hx, hn⟩ := Set.not_subset.mp
    (show ¬ B ⊆ (L : Set F) from fun hs ↦ h.not_ge (he ▸ mk_le_mk_of_subset hs))
  have hx' : ‖x - 1‖ < 1 := by simpa [B, Metric.mem_ball, dist_eq_norm] using hx
  have he' : ‖x‖ = 1 := (Padic.norm_eq_of_norm_sub_lt_right
    (show ‖x - 1‖ < ‖(1 : F)‖ by rwa [norm_one])).trans norm_one
  let a : Z₂ := ⟨x, he'.le⟩
  have hu : IsUnit a := PadicInt.isUnit_iff.mpr he'
  exact ⟨hu.unit, hn⟩

private abbrev Vec (n : ℕ) := Fin (n + 1) → F
private abbrev Batch (n : ℕ) := Fin n → Vec n

variable {n : ℕ}

/-- Select a fresh scalar outside the field generated at each stage. -/
private theorem successive_units {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hs : ∀ i : I, #(Iic i) < #F) (b : I → Batch n) :
    ∃ u : I → Z₂ˣ, ∀ i : I, ∃ L : Subfield F, ((u i : Z₂) : F) ∉ L ∧
      (∀ j < i, ((u j : Z₂) : F) ∈ L) ∧ (∀ j ≤ i, ∀ k l, b j k l ∈ L) := by
  have hκ : ℵ₀ < #F := aleph0_lt_continuum.trans_le
    (continuum_le_cardinal_of_nontriviallyNormedField F)
  let S (i : I) := range fun p : Iic i × Fin n × Fin (n + 1) ↦ b p.1.val p.2.1 p.2.2
  let L (i : I) (v : ∀ j : I, j < i → Z₂ˣ) :=
    Subfield.closure (S i ∪ range (fun j : Iio i ↦ ((v j.val j.property : Z₂) : F)))
  have hl (i : I) (v : ∀ j : I, j < i → Z₂ˣ) : #(L i v) < #F := by
    apply (Subfield.cardinalMk_closure_le_max _).trans_lt
    refine max_lt ((mk_union_le _ _).trans_lt (add_lt_of_lt hκ.le ?_ ?_)) hκ
    · apply mk_range_le.trans_lt
      rw [mk_prod, lift_id, lift_id]
      exact mul_lt_of_lt hκ.le (hs i) ((lt_aleph0_of_finite _).trans hκ)
    · exact mk_range_le.trans_lt ((mk_le_mk_of_subset Iio_subset_Iic_self).trans_lt (hs i))
  choose pick hp using fun i v ↦ unit_outside _ (hl i v)
  let u := (wellFounded_lt (α := I)).fix (C := fun _ ↦ Z₂ˣ) pick
  refine ⟨u, fun i ↦ ⟨L i (fun j _ ↦ u j), ?_, ?_, ?_⟩⟩
  · have he : u i = pick i (fun j _ ↦ u j) := WellFounded.fix_eq _ _ _
    rw [he]
    exact hp i (fun j _ ↦ u j)
  · intro j hj
    exact Subfield.subset_closure (.inr ⟨⟨j, hj⟩, rfl⟩)
  · intro j hj k l
    exact Subfield.subset_closure (.inl ⟨(⟨j, hj⟩, k, l), rfl⟩)

private def Avoids (V : AddSubgroup (Vec n)) : Prop :=
  ∀ t : F, (∀ i, Pi.single i t ∈ V) → t = 0

private theorem avoids_batch (b : Batch n) (u : F) :
    Avoids (AddSubgroup.closure (range fun j ↦ u • b j)) := by
  let V := Submodule.span F (range b)
  have hle : AddSubgroup.closure (range fun j ↦ u • b j) ≤ V.toAddSubgroup := by
    apply (AddSubgroup.closure_le _).mpr
    rintro _ ⟨j, rfl⟩
    exact V.smul_mem u (Submodule.subset_span (mem_range_self j))
  intro t ht
  by_contra hn
  have he : V = ⊤ := by
    apply eq_top_iff.mpr
    rw [← (Pi.basisFun F (Fin (n + 1))).span_eq]
    apply Submodule.span_le.mpr
    rintro _ ⟨i, rfl⟩
    rw [Pi.basisFun_apply, ← inv_mul_cancel₀ hn, ← smul_eq_mul, Pi.single_smul']
    exact V.smul_mem t⁻¹ (hle (ht i))
  have hdim : Module.finrank F V ≤ n := by
    simpa only [Set.finrank, Fintype.card_fin] using (finrank_range_le_card (R := F) b)
  rw [he, finrank_top] at hdim
  simp only [Vec, Module.finrank_fintype_fun_eq_card, Fintype.card_fin, add_le_iff_nonpos_right,
      nonpos_iff_eq_zero, one_ne_zero] at hdim

/-- Split each coordinate uniquely into its old and new contributions. -/
private theorem avoids_sup (A B : AddSubgroup (Vec n)) (ha : Avoids A) (hb : Avoids B)
    (L : Subfield F) (u : F) (hu : u ∉ L)
    (haL : ∀ x ∈ A, ∀ i, x i ∈ L)
    (hbL : ∀ x ∈ B, ∀ i, ∃ y ∈ L, x i = u * y) : Avoids (A ⊔ B) := by
  intro t ht
  choose a ha' b hb' hab using fun i ↦ AddSubgroup.mem_sup.mp (ht i)
  have split (i j) : ∃ y ∈ L, a i j + u * y = (Pi.single i t : Vec n) j := by
    obtain ⟨y, hy, he⟩ := hbL _ (hb' i) j
    exact ⟨y, hy, by rw [← he]; exact congrFun (hab i) j⟩
  have uniq {x y z w : F} (hx : x ∈ L) (hy : y ∈ L) (hz : z ∈ L) (hw : w ∈ L)
      (he : x + u*y = z + u*w) : x = z := by
    by_cases hn : w = y
    · rw [hn] at he
      exact add_right_cancel he
    apply (hu _).elim
    have he' : u = (x-z)/(w-y) := (eq_div_iff (sub_ne_zero.mpr hn)).mpr
      (by rw [mul_sub]; linear_combination -he)
    rw [he']
    exact L.div_mem (L.sub_mem hx hz) (L.sub_mem hw hy)
  let s := a 0 0
  have hax (i) : a i = Pi.single i s := by
    funext j
    obtain ⟨y, hy, he⟩ := split i j
    by_cases h : j = i
    · subst j
      obtain ⟨w, hw, he'⟩ := split 0 0
      rw [Pi.single_eq_same] at he he' ⊢
      exact uniq (haL _ (ha' i) i) hy (haL _ (ha' 0) 0) hw (he.trans he'.symm)
    · rw [Pi.single_eq_of_ne h] at he ⊢
      exact uniq (haL _ (ha' i) j) hy L.zero_mem L.zero_mem (by simpa using he)
  have hs : s = 0 := ha s (fun i ↦ hax i ▸ ha' i)
  apply hb t
  intro i
  have h := hab i
  simp only [hax, hs, Pi.single_zero, zero_add] at h
  exact h ▸ hb' i

/-- The algebraic subgroup meeting every tuple after a common unit rescaling. -/
private theorem exists_vectors (n : ℕ) (hn : 0 < n) :
    ∃ V : AddSubgroup (Vec n), Avoids V ∧
      ∀ b : Batch n, ∃ u : Z₂ˣ, ∀ j, ((u : Z₂) : F) • b j ∈ V := by
  classical
  have hκ : ℵ₀ < #F := aleph0_lt_continuum.trans_le
    (continuum_le_cardinal_of_nontriviallyNormedField F)
  let I := (#F).ord.ToType
  have hi : #I = #(Batch n) := by
    simp only [I, Batch, Vec, mk_toType, card_ord, mk_arrow, lift_id, mk_fintype,
      Fintype.card_fin, power_natCast, power_nat_eq hκ.le (show 1 ≤ n+1 by omega),
      power_nat_eq hκ.le hn]
  let b : I ≃ Batch n := Classical.choice (Cardinal.eq.mp hi)
  have small (i : I) : #(Iic i) < #F := by
    have hio : #(Iio i) < #F := by simpa [I] using mk_Iio_lt i (by simp [I])
    rw [show Iic i = insert i (Iio i) by ext; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]]
    exact mk_insert_le.trans_lt (add_lt_of_lt hκ.le hio (one_lt_aleph0.trans hκ))
  obtain ⟨u, hu⟩ := successive_units small b
  let r (i : I) : F := (u i : Z₂)
  let C (i : I) := range fun j ↦ r i • b i j
  let D (s : Finset I) := AddSubgroup.closure (⋃ i ∈ s, C i)
  have hm : Monotone D := fun s t h ↦ AddSubgroup.closure_mono
    (fun x hx ↦ by
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨i, h hi, hi'⟩)
  have hd : Directed (· ≤ ·) D := hm.directed_le
  refine ⟨⨆ s, D s, ?_, ?_⟩
  · have hgood (s : Finset I) : Avoids (D s) := by
      induction s using Finset.induction_on_max with
      | empty =>
        intro t ht
        have h := ht 0
        simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
          AddSubgroup.closure_empty, AddSubgroup.mem_bot, Pi.single_eq_zero_iff, D] at h
        exact h
      | insert i s hs ih =>
        have he : D (insert i s) = D s ⊔ AddSubgroup.closure (C i) := by
          unfold D
          rw [← AddSubgroup.closure_union, union_comm]
          congr 1
          ext
          simp only [Finset.mem_insert, iUnion_iUnion_eq_or_left, mem_union, mem_iUnion,
              exists_prop]
        rw [he]
        obtain ⟨L, hr, hl, hc⟩ := hu i
        apply avoids_sup _ _ ih (avoids_batch (b i) (r i)) L _ hr
        · intro x hx j
          induction hx using AddSubgroup.closure_induction with
          | mem x hx =>
            obtain ⟨k, hk, l, rfl⟩ := mem_iUnion₂.mp hx
            exact L.mul_mem (hl _ (hs k hk)) (hc _ (hs k hk).le l j)
          | zero => exact L.zero_mem
          | add _ _ _ _ h₁ h₂ => exact L.add_mem h₁ h₂
          | neg _ _ h => exact L.neg_mem h
        · intro x hx j
          induction hx using AddSubgroup.closure_induction with
          | mem x hx =>
            obtain ⟨l, rfl⟩ := hx
            exact ⟨_, hc i le_rfl l j, rfl⟩
          | zero => exact ⟨0, L.zero_mem, (mul_zero _).symm⟩
          | add x y _ _ h₁ h₂ =>
            obtain ⟨a, ha, hx⟩ := h₁
            obtain ⟨c, hc, hy⟩ := h₂
            exact ⟨a+c, L.add_mem ha hc, by rw [Pi.add_apply, hx, hy, mul_add]⟩
          | neg x _ h =>
            obtain ⟨a, ha, hx⟩ := h
            exact ⟨-a, L.neg_mem ha, by rw [Pi.neg_apply, hx, mul_neg]⟩
    intro t ht
    choose s hs using fun j ↦ (AddSubgroup.mem_iSup_of_directed hd).mp (ht j)
    refine hgood (Finset.univ.biUnion s) t fun j ↦ hm ?_ (hs j)
    exact Finset.subset_biUnion_of_mem s (Finset.mem_univ j)
  · intro v
    obtain ⟨i, rfl⟩ := b.surjective v
    refine ⟨u i, fun j ↦ le_iSup D {i} (AddSubgroup.subset_closure ?_)⟩
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _, mem_range_self j⟩

/-- A linear functional ignoring countable supports and preserving constants. -/
private theorem project_exists :
    ∃ f : (ℝ → F) →ₗ[F] F, f 1 = 1 ∧
      ∀ x : ℝ → F, (support x).Countable → f x = 0 := by
  let P : Submodule F (ℝ → F) := {
    carrier := {x | (support x).Countable}
    zero_mem' := by simp only [mem_ofPred_eq, support_zero, countable_empty]
    add_mem' := fun {x y} hx hy ↦ (Set.Countable.union hx hy).mono (support_add x y)
    smul_mem' := by
      intro a x hx
      apply (show (support x).Countable from hx).mono
      intro i hi h
      apply hi
      rw [Pi.smul_apply, show x i = 0 from h, smul_zero] }
  have h1 : (1 : ℝ → F) ∉ P := by
    change ¬ (support (1 : ℝ → F)).Countable
    simpa only [support, Pi.one_apply, ne_eq, one_ne_zero, not_false_eq_true,
        ofPred_true] using (not_countable_univ (α := ℝ))
  obtain ⟨f, hf, hp⟩ := Submodule.exists_le_ker_of_notMem h1
  refine ⟨(f 1)⁻¹ • f, ?_, ?_⟩
  · exact inv_mul_cancel₀ hf
  · intro x hx
    have he : f x = 0 := hp hx
    rw [LinearMap.smul_apply, he, smul_zero]

private abbrev A := Multiplicative Z₂
private abbrev Idx (n : ℕ) := ℝ × Fin (n + 1)
private abbrev K (n : ℕ) := Idx n → A

local instance : T2Space (Multiplicative Z₂) := inferInstanceAs (T2Space Z₂)
local instance : CompactSpace (Multiplicative Z₂) := inferInstanceAs (CompactSpace Z₂)

private noncomputable def scale {ι : Type} (a : Z₂) (x : ι → A) : ι → A :=
  fun i ↦ Multiplicative.ofAdd (a * (x i).toAdd)

private def ev (f : (ℝ → F) →ₗ[F] F) (x : K n) : Vec n :=
  fun i ↦ f fun t ↦ (((x (t, i)).toAdd : Z₂) : F)

private theorem ev_scale (f : (ℝ → F) →ₗ[F] F) (x : K n) (a : Z₂) :
    ev f (scale a x) = (a : F) • ev f x := by
  ext i
  change f (fun t ↦ ((a * (x (t,i)).toAdd : Z₂) : F)) = _
  simp_rw [PadicInt.coe_mul]
  exact map_smul f (a : F) (fun t ↦ ((x (t,i)).toAdd : F))

private def groupOf (f : (ℝ → F) →ₗ[F] F) (V : AddSubgroup (Vec n)) : Subgroup (K n) where
  carrier := {x | ev f x ∈ V}
  one_mem' := by
    have he : ev (n := n) f 1 = 0 := by
      ext i
      simp only [ev, Pi.one_apply, toAdd_one, PadicInt.coe_zero, Pi.zero_apply]
      exact map_zero f
    change ev (n := n) f 1 ∈ V
    exact he.symm ▸ V.zero_mem
  mul_mem' := by
    intro x y hx hy
    have he : ev f (x * y) = ev f x + ev f y := by
      ext i
      change f (fun t ↦ (((x (t,i)).toAdd + (y (t,i)).toAdd : Z₂) : F)) = _
      simp_rw [PadicInt.coe_add]
      exact map_add f (fun t ↦ ((x (t,i)).toAdd : F)) (fun t ↦ ((y (t,i)).toAdd : F))
    change ev f (x*y) ∈ V
    exact he.symm ▸ V.add_mem hx hy
  inv_mem' := by
    intro x hx
    have he : ev f x⁻¹ = -ev f x := by
      ext i
      change f (fun t ↦ ((-(x (t,i)).toAdd : Z₂) : F)) = _
      simp_rw [PadicInt.coe_neg]
      exact map_neg f (fun t ↦ ((x (t,i)).toAdd : F))
    change ev f x⁻¹ ∈ V
    exact he.symm ▸ V.neg_mem hx

private theorem sigma_le (f : (ℝ → F) →ₗ[F] F)
    (hf : ∀ x : ℝ → F, (support x).Countable → f x = 0) (V : AddSubgroup (Vec n))
    (x : K n) (hx : (mulSupport x).Countable) : x ∈ groupOf f V := by
  have he : ev f x = 0 := by
    ext i
    apply hf
    apply (hx.image Prod.fst).mono
    intro t ht
    refine ⟨(t,i), ?_, rfl⟩
    intro h
    apply ht
    change (((x (t,i)).toAdd : Z₂) : F) = 0
    rw [show x (t,i) = 1 from h]
    rfl
  change ev f x ∈ V
  exact he.symm ▸ V.zero_mem

private theorem scale_mem {ι J : Type} (N : Subgroup (J → ι → A))
    (h : IsClosed (N : Set (J → ι → A)))
    {x : J → ι → A} (hx : x ∈ N) (a : Z₂) : (fun j ↦ scale a (x j)) ∈ N := by
  let f (a : Z₂) : J → ι → A := fun j ↦ scale a (x j)
  have hc : Continuous f := continuous_pi fun j ↦ continuous_pi fun i ↦
    (show Continuous (fun a : Z₂ ↦ a * (x j i).toAdd) by fun_prop)
  apply PadicInt.denseRange_natCast.induction_on a (p := fun a ↦ f a ∈ N) (h.preimage hc)
  intro k
  have he : f k = x ^ k := by
    funext j i
    rw [Pi.pow_apply, Pi.pow_apply]
    apply Multiplicative.toAdd.injective
    change (k : Z₂) * (x j i).toAdd = k • (x j i).toAdd
    exact (nsmul_eq_mul _ _).symm
  rw [he]
  exact N.pow_mem hx _

private def embed (H : Subgroup (K n)) (J : Type) : (J → H) →* (J → K n) where
  toFun x j := (x j).val
  map_one' := rfl
  map_mul' _ _ := rfl

/-- Unit rescaling puts every point of every closed subgroup in the required closure. -/
private theorem total_power (f : (ℝ → F) →ₗ[F] F) (V : AddSubgroup (Vec n))
    (hv : ∀ b : Batch n, ∃ u : Z₂ˣ, ∀ j, ((u : Z₂) : F) • b j ∈ V)
    (J : Type) (hJ : #J ≤ n) : IsTotallyMinimalGroup (J → groupOf f V) := by
  classical
  let H := groupOf f V
  let ι := embed H J
  have hi : IsEmbedding ι := IsEmbedding.piMap (fun _ : J ↦ IsEmbedding.subtypeVal)
  apply total_of_dense ι hi
  intro N hc x hx
  obtain ⟨e⟩ := (show #J ≤ #(Fin n) by simpa only [mk_fintype, Fintype.card_fin] using hJ)
  let v (j : J) := ev f (x j)
  let b : Batch n := Function.extend e v 0
  obtain ⟨u, hu⟩ := hv b
  let y (j : J) := scale (u : Z₂) (x j)
  have hy (j : J) : y j ∈ H := by
    change ev f (scale (u : Z₂) (x j)) ∈ V
    rw [ev_scale]
    have he : b (e j) = v j := e.injective.extend_apply _ _ _
    have hm := hu (e j)
    rw [he] at hm
    exact hm
  let P := N ⊓ ι.range
  have hp : y ∈ P := ⟨scale_mem _ hc hx u, ⟨fun j ↦ ⟨y j, hy j⟩, rfl⟩⟩
  have hx' := scale_mem P.topologicalClosure P.isClosed_topologicalClosure
    (show y ∈ P.topologicalClosure from P.le_topologicalClosure hp) (↑u⁻¹ : Z₂)
  have heq : (fun j ↦ scale (↑u⁻¹ : Z₂) (y j)) = x := by
    funext j i
    apply Multiplicative.toAdd.injective
    change (↑u⁻¹ : Z₂) * (u * (x j i).toAdd) = _
    rw [← mul_assoc, Units.inv_mul, one_mul]
  rw [heq] at hx'
  exact hx'

private noncomputable def diag (n : ℕ) : A →* (Fin (n + 1) → K n) where
  toFun x i p := if p.2 = i then x else 1
  map_one' := by funext i p; simp only [ite_self, Pi.one_apply]
  map_mul' := by intro x y; funext i p; simp; split <;> simp

private theorem diag_eval (f : (ℝ → F) →ₗ[F] F) (hf : f 1 = 1) (a : A) (i : Fin (n + 1)) :
    ev f (diag n a i) = Pi.single i (a.toAdd : F) := by
  funext j
  have hc (c : F) : f (fun _ ↦ c) = c := by
    have he : (fun _ : ℝ ↦ c) = c • (1 : ℝ → F) := by ext; simp only [Pi.smul_apply, Pi.one_apply,
        smul_eq_mul, mul_one]
    rw [he, map_smul, hf, smul_eq_mul, mul_one]
  rw [Pi.single_apply]
  by_cases h : j = i
  · simp only [ev, diag, h, MonoidHom.coe_mk, OneHom.coe_mk, ↓reduceIte, hc]
  · simp only [ev, diag, MonoidHom.coe_mk, OneHom.coe_mk, h, ↓reduceIte, toAdd_one,
      PadicInt.coe_zero]
    exact hc 0

/-- The diagonal line witnesses the failure of minimality at the next power. -/
private theorem nonminimal {D : Type} [Group D] [TopologicalSpace D]
    (f : (ℝ → F) →ₗ[F] F) (hf : f 1 = 1)
    (V : AddSubgroup (Vec n)) (hv : Avoids V)
    (g : D →* (Fin (n + 1) → K n)) (hc : Continuous g)
    (hi : Injective g) (hd : DenseRange g)
    (hg : ∀ d i, g d i ∈ groupOf f V) : ¬ IsMinimalGroup D := by
  have hc' : Continuous (diag n) := by
    refine continuous_pi fun i ↦ continuous_pi fun p ↦ ?_
    by_cases h : p.2 = i
    · simpa only [diag, MonoidHom.coe_mk, OneHom.coe_mk, h, ↓reduceIte,
        Function.id_def] using (continuous_id : Continuous (id : A → A))
    · simpa only [diag, MonoidHom.coe_mk, OneHom.coe_mk, h,
        ↓reduceIte] using (continuous_const : Continuous (fun _ : A ↦ (1 : A)))
  have hN : IsClosed ((diag n).range : Set (Fin (n + 1) → K n)) := (isCompact_range hc').isClosed
  have hn : (diag n).range ≠ ⊥ := by
    obtain ⟨a, ha⟩ := exists_ne (1 : A)
    intro h
    have hm : diag n a ∈ (diag n).range := ⟨a, rfl⟩
    rw [h, Subgroup.mem_bot] at hm
    exact ha (by simpa [diag] using congrFun (congrFun hm 0) (0, 0))
  apply TbeOp1153.not_isMinimalGroup_of_closedSubgroup g hc hd _ hN hn
  rintro d ⟨a, ha⟩
  have he : (a.toAdd : F) = 0 := by
    apply hv
    intro i
    rw [← diag_eval f hf a i, ha]
    exact hg d i
  have ha1 : a = 1 := Multiplicative.toAdd.injective (PadicInt.coe_eq_zero.mp he)
  apply hi
  rw [← ha, ha1, map_one, map_one]

open QagtPartQ3 TopologicalGroups

private theorem minimal_of_total {G : Type} [Group G] [t : TopologicalSpace G]
    (hm : IsTotallyMinimalGroup G) : IsMinimalGroup G := by
  refine ⟨hm.1, hm.2.1, ?_⟩
  intro t' ht hg hT
  have ho := @hm.2.2 G _ t' (MonoidHom.id G) hg hT (continuous_id_iff_le.mpr ht)
    surjective_id
  apply le_antisymm _ ht
  intro U hU
  simpa only [MonoidHom.coe_id, image_id] using ho U hU

private theorem total_single {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [T2Space G] (ht : IsTotallyMinimalGroup (Unit → G)) : IsTotallyMinimalGroup G := by
  let e : (Unit → G) →* G := Pi.evalMonoidHom _ ()
  have he : Continuous e := continuous_apply ()
  have hs : Surjective e := fun g ↦ ⟨fun _ ↦ g, rfl⟩
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Q _ _ f hq ht' hf hsf U hU
  have ho := ht.2.2 Q (f.comp e) hq ht' (hf.comp he) (hsf.comp hs)
  simpa only [MonoidHom.coe_comp, image_comp, image_preimage_eq _ hs] using
    ho (e ⁻¹' U) (hU.preimage he)

private theorem critical_eq {G : Type} [Group G] [TopologicalSpace G]
    (ht : ∀ J : Type, #J ≤ n → IsTotallyMinimalGroup (J → G))
    (hn : ¬ IsMinimalGroup (Fin (n + 1) → G)) :
    critPowerMinimality G = ((n+1 : ℕ) : Cardinal) := by
  let S := {κ : Cardinal | ∃ J : Type, #J = κ ∧ ¬ IsMinimalGroup (J → G)} ∪
    {κ : Cardinal | κ = 1 ∧ ∀ J : Type, IsMinimalGroup (J → G)}
  have h : ((n+1 : ℕ) : Cardinal) ∈ S := .inl ⟨Fin (n + 1), by simp, hn⟩
  refine le_antisymm (csInf_le' h) (le_csInf ⟨_, h⟩ ?_)
  rintro _ (⟨J, rfl, hj⟩ | ⟨_, he⟩)
  · by_contra! hlt
    apply hj
    apply minimal_of_total
    apply ht
    have : Finite J := lt_aleph0_iff_finite.mp (hlt.trans natCast_lt_aleph0)
    let := Fintype.ofFinite J
    rw [mk_fintype] at hlt ⊢
    exact_mod_cast Nat.le_of_lt_succ (show Fintype.card J < n+1 by exact_mod_cast hlt)
  · exact (hn (he _)).elim

/-- The construction needs no additional set-theoretic assumptions. -/
private theorem examples (n : ℕ) (hn : 0 < n) :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsTotallyMinimalGroup G ∧ IsStronglyPseudocompactGroup G ∧ PseudocompactSpace G ∧
      𝔠 ≤ topWeight G ∧ IsTotallyMinimalGroup (Fin n → G) ∧
      ¬ IsMinimalGroup (Fin (n + 1) → G) ∧ critPowerMinimality G = ((n+1 : ℕ) : Cardinal) ∧
      (n = 1 → ¬ IsMinimalGroup (G × G)) := by
  obtain ⟨V, hv, hu⟩ := exists_vectors n hn
  obtain ⟨f, hf, hs⟩ := project_exists
  let H := groupOf f V
  obtain ⟨hd, hp, hp', hw⟩ := sigma_properties H (sigma_le f hs V)
  have hd' : DenseRange (@Subtype.val (K n) (fun x ↦ x ∈ H)) := by
    exact hd.mono (fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩)
  have hg (J : Type) : DenseRange (embed H J) := DenseRange.piMap (fun _ : J ↦ hd')
  have hth := total_power f V hu
  have hnt : ¬ IsMinimalGroup (Fin (n + 1) → H) := nonminimal f hf V hv (embed H _)
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).continuous
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).injective (hg _) (fun x i ↦ (x i).property)
  have h1 : #Unit ≤ (n : Cardinal) := by
    simpa using (show (1 : Cardinal.{0}) ≤ n by exact_mod_cast hn)
  refine ⟨H, inferInstance, inferInstance, total_single (hth Unit h1), hp, hp', ?_,
    hth _ (by simp only [mk_fintype, Fintype.card_fin, Std.le_refl]), hnt, critical_eq hth hnt, ?_⟩
  · have hi : Injective (fun x : ℝ ↦ ((x, 0) : Idx n)) :=
      fun _ _ he ↦ congrArg Prod.fst he
    exact (mk_real.symm.le.trans (mk_le_of_injective hi)).trans hw
  · rintro rfl
    let e : H × H →* (Fin 2 → H) := {
      toFun := Homeomorph.finTwoArrow.symm
      map_one' := by funext i; fin_cases i <;> rfl
      map_mul' := by intro x y; funext i; fin_cases i <;> rfl }
    have he : IsEmbedding e := Homeomorph.finTwoArrow.symm.isEmbedding
    have hes : Surjective e := Homeomorph.finTwoArrow.symm.surjective
    have hb : IsEmbedding (embed H (Fin 2)) :=
      IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
    exact nonminimal f hf V hv ((embed H (Fin 2)).comp e)
      (hb.continuous.comp he.continuous) (hb.injective.comp he.injective)
      ((hg _).comp hes.denseRange hb.continuous) (fun x i ↦ (e x i).property)

/-- Every finite critical power greater than one occurs for a pseudocompact group. -/
public theorem op1166 : DikranjanHePengZfcPseudocompactAbelianFiniteCritPower := by
  intro n hn
  obtain ⟨G, g, t, ht, _, hp, _, _, _, hκ, _⟩ := examples n hn
  exact ⟨G, g, t, minimal_of_total ht, hp, hκ⟩

/-- The example with critical power two has weight at least continuum. -/
public theorem op1992 : DikranjanHePengPseudocompactMinimalCritPowerBetweenOneAndCWeightGeC := by
  obtain ⟨G, g, t, ht, _, hp, hw, _, _, hκ, _⟩ := examples 1 Nat.one_pos
  refine ⟨G, g, t, minimal_of_total ht, hp, ?_, ?_, hw⟩
  · rw [hκ]
    exact_mod_cast (show 1 < 1 + 1 by decide)
  · rw [hκ]
    exact natCast_lt_aleph0.trans aleph0_lt_continuum

/-- The strongly pseudocompact version holds even without the cardinal hypothesis. -/
public theorem op1993 :
    DikranjanHePengStronglyPseudocompactFiniteCritPowerUnderTwoPowAleph1EqC := by
  intro n hn
  obtain ⟨G, g, t, _, hs, _, _, hn, he, _⟩ := examples n hn
  exact ⟨G, g, t, hs, hn, he⟩

/-- The product of two pseudocompact minimal groups can fail minimality. -/
public theorem op2011 : ¬ DikranjanHePengProductOfTwoPseudocompactMinimalGroups := by
  intro h
  obtain ⟨G, _, _, ht, _, hp, _, _, _, _, he⟩ := examples 1 Nat.one_pos
  exact he rfl (h G G (minimal_of_total ht) hp (minimal_of_total ht) hp)

/-- The square of a totally minimal group can fail total minimality. -/
public theorem op2451 : ¬ DikranjanHePengTotallyMinimalSquareTotallyMinimal := by
  intro h
  obtain ⟨G, _, _, ht, _, _, _, _, _, _, he⟩ := examples 1 Nat.one_pos
  have := ht.1
  have := ht.2.1
  apply he rfl
  apply minimal_of_total
  refine ⟨inferInstance, inferInstance, ?_⟩
  intro Q _ _ φ hq hT hc hs
  exact h G ht.1 ht.2.1 (fun Q _ _ hq hT φ ↦ ht.2.2 Q φ hq hT) Q hq hT φ hc hs

end TopologyByExample.OpenProblems.Solutions.CriticalPowers

end _Consolidated_002

-- Source: LawrenceBoxProduct.lean
section _Consolidated_003

/-!
# Lawrence's theorem on box products of `ω + 1`

L. B. Lawrence (Trans. Amer. Math. Soc. 348 (1996) 187–203) proved in ZFC that the box product
of `ω₁` copies of `ω + 1` is not normal, and that if `2 ^ ℵ₁ = 𝔠` then its `Σ`-product (the
functions equal to `∞` on all but countably many coordinates) is not normal either. Both results
are proved in `TopologyByExample.Lawrence`; this file applies them to the catalogue statements.

* TBE-OP-0268 (normality of `□(ω+1)^{ω₁}`) is refuted.
* TBE-OP-1698 (paracompactness of `□(ω+1)^{ω₁}`) is refuted, since a paracompact Hausdorff
  space is normal.
* TBE-OP-1258 (a paracompact box product of uncountably many non-discrete locally compact
  metrizable spaces) is refuted: such a box product contains a closed copy of the box product of
  `ℵ₁` copies of `ω + 1`, which is not normal.
* TBE-OP-2960 (non-normality of the `Σ`-product) is proved under `2 ^ ℵ₁ = 𝔠`.
* TBE-OP-3404 (paracompactness of the `Σ`-product) is refuted under `2 ^ ℵ₁ = 𝔠`. That
  hypothesis contradicts CH, so this does not address the source's question of whether CH
  implies that the `Σ`-product is paracompact.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Function Filter Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.LawrenceBoxProduct

/-- TBE-OP-0268, refuted (Lawrence): the box product of `ω₁` copies of `ω + 1` is not normal. -/
public theorem not_op0268 : ¬ SetTheoreticFlagship.BoxOmegaPlusOneOmegaOneNormal :=
  Lawrence.not_normalSpace_box_omegaPlusOne

/-- TBE-OP-1698, refuted: the box product of `ω₁` copies of `ω + 1` is not paracompact, since it
is Hausdorff and not normal. -/
public theorem not_op1698 : ¬ Opit1SetTheoretic.RudinBoxOmegaPlusOneOmegaOneParacompact :=
  fun h => not_op0268 (BoxAndShiftImplications.box_normal_of_paracompact h)

/-- A non-isolated point of a metrizable space is the limit of a convergent injective sequence
of other points; the resulting map from `ω + 1` is a closed embedding. -/
public theorem exists_isClosedEmbedding_onePoint_nat {X : Type*} [TopologicalSpace X]
    [MetrizableSpace X] (hX : ¬ DiscreteTopology X) :
    ∃ e : OnePoint ℕ → X, IsClosedEmbedding e := by
  let := TopologicalSpace.metrizableSpaceMetric X
  simp only [discreteTopology_iff_isOpen_singleton, Metric.isOpen_iff] at hX
  push Not at hX
  obtain ⟨b, a, hab, ha⟩ := hX
  obtain rfl : a = b := hab
  have hex : ∀ y : {y : X // y ≠ a}, ∃ z : {y : X // y ≠ a}, dist z.val a < dist y.val a / 2 := by
    intro y
    have hy : 0 < dist y.val a / 2 := half_pos (dist_pos.2 y.property)
    obtain ⟨z, hz, hza⟩ := not_subset.1 (ha _ hy)
    exact ⟨⟨z, hza⟩, hz⟩
  choose F hF using hex
  obtain ⟨y₀, hy₀, hy₀a⟩ := not_subset.1 (ha 1 one_pos)
  let s : ℕ → X := fun n => (F^[n] ⟨y₀, hy₀a⟩).val
  have hsucc (n : ℕ) : dist (s (n + 1)) a < dist (s n) a / 2 := by
    simp only [s, iterate_succ_apply']
    exact hF _
  have hbound (n : ℕ) : dist (s n) a ≤ dist y₀ a / 2 ^ n := by
    induction n with
    | zero => simp only [ne_eq, iterate_zero, id_eq, pow_zero, div_one, Std.le_refl, s]
    | succ n ih =>
      rw [pow_succ, ← div_div]
      exact (hsucc n).le.trans (div_le_div_of_nonneg_right ih zero_le_two)
  have hne (n : ℕ) : s n ≠ a := (F^[n] ⟨y₀, hy₀a⟩).property
  have hanti : StrictAnti fun n => dist (s n) a := strictAnti_nat_of_succ_lt fun n =>
    (hsucc n).trans (half_lt_self (dist_pos.2 (hne n)))
  have hs_inj : Injective s := fun m n hmn => hanti.injective (by simp only [hmn])
  have hlim : Tendsto s atTop (𝓝 a) := by
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero (fun n => dist_nonneg) hbound ?_
    simp_rw [div_eq_mul_inv, ← inv_pow]
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
      (by norm_num)).const_mul (dist y₀ a)
  let e : OnePoint ℕ → X := fun x => OnePoint.elim x a s
  have he : Continuous e := (OnePoint.continuous_iff_from_nat e).2 hlim
  refine ⟨e, he.isClosedEmbedding ?_⟩
  intro x y hxy
  induction x using OnePoint.rec <;> induction y using OnePoint.rec
  · rfl
  · exact absurd hxy.symm (hne _)
  · exact absurd hxy (hne _)
  · exact congrArg _ (hs_inj hxy)

/-- TBE-OP-1258, refuted: a box product of uncountably many non-discrete metrizable spaces is
never paracompact (local compactness is not needed). It contains a closed copy of the box product
of `ℵ₁` copies of `ω + 1`, which is not normal by Lawrence's theorem. -/
public theorem not_op1258 :
    ¬ EncyclopediaAndHandbook.UncountableBoxProductLocallyCompactMetricNormal := by
  rintro ⟨I, X, _, hI, hX, hP⟩
  have (i : I) : MetrizableSpace (X i) := (hX i).2.2
  have he (i : I) : ∃ e : OnePoint ℕ → X i, IsClosedEmbedding e :=
    exists_isClosedEmbedding_onePoint_nat (hX i).1
  choose e he using he
  have hmk : Cardinal.aleph 1 ≤ Cardinal.mk I :=
    Cardinal.aleph_one_le_iff.2 (Cardinal.aleph0_lt_mk_iff.2 hI)
  apply Lawrence.not_normalSpace_box_of_aleph_one_le hmk
  have : ∀ i, T2Space (X i) := fun i => by
    let := TopologicalSpace.metrizableSpaceMetric (X i)
    infer_instance
  let : TopologicalSpace (∀ i, X i) := BoxProduct.boxTopology X
  have : T2Space (∀ i, X i) := BoxProduct.t2Space
  have : ParacompactSpace (∀ i, X i) := hP
  exact @IsClosedEmbedding.normalSpace _ _ (BoxProduct.boxTopology fun _ : I => OnePoint ℕ) _ _ _
    (BoxProduct.isClosedEmbedding_map he)

/-- TBE-OP-2960 under `2 ^ ℵ₁ = 𝔠` (Lawrence): the `Σ`-product of `ω₁` copies of `ω + 1`, as a
subspace of the box product, is not normal. -/
public theorem op2960_of_two_pow_aleph_one_eq_continuum
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    EncyclopediaAndHandbook.BoxSigmaProductOmegaOneNonNormalZfc :=
  Lawrence.not_normalSpace_sigma_box_omegaPlusOne h

/-- TBE-OP-3404, refuted under `2 ^ ℵ₁ = 𝔠`: the `Σ`-product of `ω₁` copies of `ω + 1` is not
paracompact, since it is Hausdorff and not normal. The hypothesis contradicts CH, so this does
not decide whether CH implies paracompactness. -/
public theorem not_op3404_of_two_pow_aleph_one_eq_continuum
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ¬ EncyclopediaAndHandbook.ChImpliesBoxSigmaProductOmegaOneParacompact := by
  intro hP
  apply op2960_of_two_pow_aleph_one_eq_continuum h
  let : TopologicalSpace (OmegaOne → OnePoint ℕ) :=
    BoxProduct.boxTopology fun _ : OmegaOne => OnePoint ℕ
  have : T2Space (OmegaOne → OnePoint ℕ) := BoxProduct.t2Space
  have : ParacompactSpace EncyclopediaAndHandbook.BoxSigmaOmegaOne := hP
  exact inferInstanceAs (NormalSpace EncyclopediaAndHandbook.BoxSigmaOmegaOne)

end TopologyByExample.OpenProblems.Solutions.LawrenceBoxProduct

end _Consolidated_003

-- Source: SakaiSplitInterval.lean
section _Consolidated_004

/-!
# Sakai's counterexample to five function-space embedding statements

The split interval is first countable and Tychonoff. Sakai's theorem excludes both
arbitrary and closed embeddings in a pointwise function space over a Lindelöf domain.
If the function space has countable tightness then its Tychonoff domain is Lindelöf.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval

open Topology CompactHausdorff

/-- The split interval has countable tightness but cannot embed in a pointwise
function space on a Lindelöf space. -/
theorem disproved : ¬ TkachukCpOpenProblems.CountablyTightEmbedsInCpOfLindelof := by
  intro h
  obtain ⟨X, _, f, _, _, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  exact SakaiCut.not_embedding f hf

/-- The same counterexample for the second catalogue formulation. -/
theorem disproved_coLindelof : ¬ Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCpOfLindelof :=
  disproved

/-- In particular a closed embedding in a pointwise function space on a Lindelöf
space cannot exist. -/
theorem disproved_closed : ¬ CpTheoryAndFunctionSpaces.CountableTightnessClosedInCpOfLindelof := by
  intro h
  obtain ⟨X, _, f, _, _, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  exact SakaiCut.not_embedding f hf.isEmbedding

/-- Countable tightness of the function space forces its domain to be Lindelöf. -/
theorem disproved_tight :
    ¬ Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCountablyTightCp := by
  intro h
  obtain ⟨X, _, f, _, ht, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  have := lindelofSpace_of_countablyTight_cp ht
  exact SakaiCut.not_embedding f hf

/-- Requiring the embedding to be closed also fails for countably tight function spaces. -/
theorem disproved_closed_tight :
    ¬ CpTheoryAndFunctionSpaces.CountableTightnessClosedInCountablyTightCp := by
  intro h
  obtain ⟨X, _, f, _, ht, hf⟩ := h DoubleArrow inferInstance sequential_countablyTight
  have := lindelofSpace_of_countablyTight_cp ht
  exact SakaiCut.not_embedding f hf.isEmbedding

end TopologyByExample.OpenProblems.Solutions.SakaiSplitInterval

end

end _Consolidated_004

-- Source: TbeOp0235.lean
section _Consolidated_005

/-!
# A countably compact group topology on the free abelian group of rank `𝔠`, in ZFC

Problem TBE-OP-0235 (Tkachenko; Comfort's chapter of *Open Problems in Topology*, Question 3C.1)
asks whether the free abelian group on continuum many generators admits a Hausdorff countably
compact group topology in ZFC. Fraga and Rodrigues (arXiv:2608.17317, preprint) answer it
positively: every torsion-free abelian group of cardinality `𝔠` admits such a topology, which
moreover has no nontrivial convergent sequences. The catalogue statement quantifies over every
group `G` free on a family `ι : ℝ → G`; such a group is isomorphic to the free abelian group on
the initial ordinal of `𝔠`, and the topology is pulled back along the isomorphism.

The construction is in the modules `TopologyByExample.OpenProblems.Solutions.Wallace.*`, adapted
from the authors' Lean companion (Apache-2.0).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0235

open TopologyByExample.Wallace

/-- The free abelian group on `𝔠` generators admits a Hausdorff countably compact group
topology (Fraga–Rodrigues). -/
theorem proved :
    OpenProblems.Opit1GeneralContinuaAlgCp.TkachenkoFreeAbelianContinuumCountablyCompactZfc := by
  obtain ⟨t, htg, ht2, hcc⟩ := continuumFreeGroup_topology
  exact tkachenko_of_topology mk_continuumIndex_eq_mk_real t htg ht2 hcc

end TopologyByExample.OpenProblems.Solutions.TbeOp0235

end

end _Consolidated_005

-- Source: TbeOp0238.lean
section _Consolidated_006

/-!
# A countably compact free abelian group in ZFC

Problem TBE-OP-0238 (Tomita; Pearl's problem list, Contributed Problems S22) asks whether in ZFC
some nontrivial free abelian group admits a Hausdorff countably compact group topology. Fraga and
Rodrigues (arXiv:2608.17317, preprint) construct such a topology on the free abelian group of
rank `𝔠`; we use it on `ContinuumIndex →₀ ℤ`, written multiplicatively.

The construction is in the modules `TopologyByExample.OpenProblems.Solutions.Wallace.*`, adapted
from the authors' Lean companion (Apache-2.0).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0238

open TopologyByExample.Wallace

/-- Some nontrivial free abelian group admits a Hausdorff countably compact group topology
(Fraga–Rodrigues). -/
theorem proved :
    OpenProblems.PearlTopologyProceedings1.PearlS22FreeAbelianGroupCountablyCompactZfc := by
  obtain ⟨t, htg, ht2, hcc⟩ := continuumFreeGroup_topology
  exact pearlS22_of_topology t htg ht2 hcc

end TopologyByExample.OpenProblems.Solutions.TbeOp0238

end

end _Consolidated_006

-- Source: TbeOp0316/Assembly.lean
section _Consolidated_007

/-!
# The three classical dimensions of σ-compact topological groups

The covering dimension bound gives the inductive bound by passing to a map to the
countable cube and testing finite covers of compact pieces of successive frontiers.
The two converse implications only use general dimension comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- The three dimension bounds coincide on a regular Lindelöf space if the covering
dimension bound implies the large inductive dimension bound. -/
theorem coincide {X : Type} [TopologicalSpace X] [T2Space X] [RegularSpace X]
    [LindelofSpace X] {n : ℕ} (h : CoveringDimLe n X → LargeInductiveDimLe n X) :
    (CoveringDimLe n X ↔ SmallInductiveDimLe n X) ∧
    (SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X) :=
  ⟨⟨fun hd ↦ TbeOp1242.smallInductiveDimLe_of_largeInductiveDimLe (h hd), dim_of_small⟩,
    ⟨fun hi ↦ h (dim_of_small hi), TbeOp1242.smallInductiveDimLe_of_largeInductiveDimLe⟩⟩

/-- The dimension coincidence asked for by Arhangel'skii and Tkachenko (8.8.2). -/
theorem proved : ArhangelskiiTkachenkoGroups2.SigmaCompactGroupClassicalDimensionsCoincide := by
  intro G _ _ _ _ _ n
  rw [cozero_iff]
  exact coincide sigma_large

/-- The equivalent form of the σ-compact group question in Open Problems in Topology II. -/
theorem sigma_compact : Opit2Ch38To55.DikranjanShakhmatovSigmaCompactGroupIndEqDim := by
  intro G _ _ n hG ht hs
  obtain ⟨h, h'⟩ := proved G hG ht hs n
  exact ⟨h.symm, (h.trans h').symm⟩

/-- The countable compact cover in a kω-space gives σ-compactness. -/
theorem k_omega : Opit2Ch38To55.ChascoKOmegaGroupIndEqDim := by
  intro G _ _ n hG ht hK
  obtain ⟨K, hc, hcov, _⟩ := hK
  exact sigma_compact G n hG ht (isSigmaCompact_univ_iff.mp ⟨K, hc, hcov⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end

end _Consolidated_007

-- Source: TbeOp0646.lean
section _Consolidated_008

/-!
# A compact metrizable space failing both linear stability and S-stability

For TBE-OP-0646, TBE-OP-0448, TBE-OP-1482 and TBE-OP-1417 we use a compact
metric space in which every nonempty open set contains a whole graph that cannot
be embedded into its complement. These graphs are chains of parallel arcs of
different lengths.

Both stability conditions would give two independent output readings over each
point. Finite coordinate controls force a match away from that point. A Baire
argument on countably many closed matchings then gives a continuous injection
of an open set off itself.

The negative answers also follow from Krupski and Marciszewski (arXiv:1503.04229,
Proposition 5.5). For a Cook continuum they exclude even a continuous linear
surjection onto the square, strengthening the obstruction attributed there to R. Pol.
For linear stability take the whole space as the embedded subspace. For S-stability
restrict functions on the product to two isolated slices of the convergent sequence.
The graph construction here uses the linear homeomorphism in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open TopologicalSpace TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Op0646

/-- One compact metric space built from planar graphs violates both stability conditions. -/
theorem exists_not_stable :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ CompactSpace X ∧ MetrizableSpace X ∧
      ¬ IsLStable X ∧ ¬ IsSStable X := by
  obtain ⟨X, t, hinf, hcomp, hmet, hr⟩ :=
    exists_compact_no_disjoint_injection (fun n ↦ ↥(Chain.graph n)) Chain.antichain
  refine ⟨X, t, hinf, hcomp, hmet, ?_, ?_⟩
  · intro h
    obtain ⟨V, ho, hv, g, hc, hi, hm⟩ := injection_of_lStable h
    obtain ⟨x, hx⟩ := hr V ho hv g hc hi
    exact hm x hx
  · intro h
    obtain ⟨V, ho, hv, g, hc, hi, hm⟩ := injection_of_sStable h
    obtain ⟨x, hx⟩ := hr V ho hv g hc hi
    exact hm x hx

/-- Negative answer to the linear stability part of Tkachuk's Problem 4.4.7. -/
theorem disproved : ¬ InfiniteCompactMetrizableIsLStable := by
  obtain ⟨X, _, hinf, hcomp, hmet, h, _⟩ := exists_not_stable
  exact fun hs ↦ h (hs X inferInstance hinf hcomp hmet)

/-- Negative answer to the S-stability part of Tkachuk's Problem 4.4.7. -/
theorem disproved_sStable : ¬ InfiniteCompactMetrizableIsSStable := by
  obtain ⟨X, _, hinf, hcomp, hmet, _, h⟩ := exists_not_stable
  exact fun hs ↦ h (hs X inferInstance hinf hcomp hmet)

/-- Negative answer to the linear stability part of Tkachuk's Problem 4.4.8. -/
theorem disproved_metrizable : ¬ InfiniteMetrizableIsLStable :=
  fun h ↦ disproved fun X _ hX hinf _ hmet ↦ h X hX hinf hmet

/-- Negative answer to the compact metrizable linear square problem. -/
theorem disproved_square : ¬ CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable := by
  obtain ⟨X, _, hinf, hcomp, hmet, hr⟩ :=
    exists_compact_no_disjoint_injection (fun n ↦ ↥(Chain.graph n)) Chain.antichain
  intro h
  let s : Bool → X → X ⊕ X
    | false => Sum.inl
    | true => Sum.inr
  have hc : ∀ i, Continuous (s i) := by
    rintro (_ | _)
    · exact continuous_inl
    · exact continuous_inr
  have hi : ∀ i, Function.Injective (s i) := by
    rintro (_ | _)
    · exact Sum.inl_injective
    · exact Sum.inr_injective
  obtain ⟨V, ho, hv, g, hcg, hig, hm⟩ :=
    injection_of_equiv s hc hi (by intro x; simp [s]) (h X inferInstance hinf hcomp hmet)
  obtain ⟨x, hx⟩ := hr V ho hv g hcg hig
  exact hm x hx

end TopologyByExample.OpenProblems.Op0646

end

end _Consolidated_008

-- Source: TbeOp2408/Extension.lean
section _Consolidated_009

/-!
# Dense extensions of the rationals of the unit interval

The ingredients of the argument for TBE-OP-2408, for the group `Aut` of order automorphisms of
the set `D` of rational points of `(0, 1)`:

* `exists_act_eq`: `Aut` acts transitively on the points of `(0, 1)` outside `D` (by Cantor's
  back-and-forth theorem on the two sides of the point);
* `exists_isGδ_tendsto`: a continuous map from `D` to a Polish space has a limit along `D` at
  every point of a `Gδ` subset of the unit interval containing `D`;
* `tendsto_act`: for an equivariant map, the set of such points is `Aut`-invariant;
* `connectedSpace_of_tendsto`: a space containing a dense continuous image of `D` with limits at
  all points of `(0, 1)` is connected;
* `not_coveringDimLe_zero` and `coveringDimLe_zero_D`: a connected `T₁` space with two points
  has no covering dimension `0`, while `D` has covering dimension `0`.

The transitivity statement is the interval analogue of Lemma 3.1 of J. van Mill, *On the
`G`-compactifications of the rational numbers*, Monatsh. Math. 157 (2009). The use of the
`Gδ` set of limit points in place of van Mill's argument through the Čech–Stone compactification
of `D` (his Proposition 3.2) is a departure made for this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2408

/-! ### Transitivity off `D` -/

/-- The points of `D` strictly between `l` and `r`. -/
def seg (l r : I) : Set D := {d | l < (d : I) ∧ (d : I) < r}

/-- A nondegenerate segment of `D` is nonempty. -/
theorem seg_nonempty {l r : I} (h : l < r) : Nonempty (seg l r) := by
  obtain ⟨z, hz, hlz, hzr⟩ := dense_D.exists_between h
  exact ⟨⟨⟨z, hz⟩, hlz, hzr⟩⟩

/-- A segment of `D` is densely ordered. -/
theorem seg_denselyOrdered (l r : I) : DenselyOrdered (seg l r) := by
  constructor
  intro x y hxy
  obtain ⟨z, hz, hxz, hzy⟩ := dense_D.exists_between (show (x : I) < y from hxy)
  exact ⟨⟨⟨z, hz⟩, x.property.1.trans hxz, hzy.trans y.property.2⟩, hxz, hzy⟩

/-- A segment of `D` has no least element. -/
theorem seg_noMinOrder (l r : I) : NoMinOrder (seg l r) := by
  constructor
  intro x
  obtain ⟨z, hz, hlz, hzx⟩ := dense_D.exists_between x.property.1
  exact ⟨⟨⟨z, hz⟩, hlz, hzx.trans x.property.2⟩, hzx⟩

/-- A segment of `D` has no greatest element. -/
theorem seg_noMaxOrder (l r : I) : NoMaxOrder (seg l r) := by
  constructor
  intro x
  obtain ⟨z, hz, hxz, hzr⟩ := dense_D.exists_between x.property.2
  exact ⟨⟨⟨z, hz⟩, x.property.1.trans hxz, hzr⟩, hxz⟩

/-- Cantor's back-and-forth theorem for two segments of `D`. -/
theorem exists_seg_orderIso {l r l' r' : I} (h : l < r) (h' : l' < r') :
    Nonempty (seg l r ≃o seg l' r') := by
  have := seg_nonempty h
  have := seg_nonempty h'
  have := seg_denselyOrdered l r
  have := seg_denselyOrdered l' r'
  have := seg_noMinOrder l r
  have := seg_noMinOrder l' r'
  have := seg_noMaxOrder l r
  have := seg_noMaxOrder l' r'
  exact Order.iso_of_countable_dense _ _

/-- The automorphism group of `D` acts transitively on the points of `(0, 1)` outside `D`. -/
theorem exists_act_eq {a b : I} (ha : a ∉ D) (hb : b ∉ D) (ha0 : 0 < a) (ha1 : a < 1)
    (hb0 : 0 < b) (hb1 : b < 1) : ∃ g : Aut, act g a = b := by
  classical
  obtain ⟨f⟩ := exists_seg_orderIso ha0 hb0
  obtain ⟨f'⟩ := exists_seg_orderIso ha1 hb1
  have hne : ∀ d : D, (d : I) ≠ a := fun d h ↦ ha (h ▸ d.property)
  have hne' : ∀ d : D, (d : I) ≠ b := fun d h ↦ hb (h ▸ d.property)
  let φ : D → D := fun d ↦
    if h : (d : I) < a then (f ⟨d, mem_D_pos d.property, h⟩ : D)
    else (f' ⟨d, lt_of_le_of_ne (not_lt.1 h) (hne d).symm, mem_D_lt_one d.property⟩ : D)
  -- `φ` sends the points below `a` exactly to the points below `b`.
  have hφ : ∀ d : D, (d : I) < a ↔ (φ d : I) < b := by
    intro d
    by_cases h : (d : I) < a
    · simp only [φ, h, true_iff, ↓reduceDIte]
      exact (f _).property.2
    · simp only [φ, h, false_iff, not_lt, ↓reduceDIte]
      exact (f' _).property.1.le
  have hmono : StrictMono φ := by
    intro x y hxy
    by_cases hx : (x : I) < a <;> by_cases hy : (y : I) < a
    · simp only [φ, hx, hy, ↓reduceDIte]
      exact f.strictMono (show (⟨x, _⟩ : seg 0 a) < ⟨y, _⟩ from hxy)
    · change ((φ x : D) : I) < φ y
      exact lt_of_lt_of_le ((hφ x).1 hx) (not_lt.1 ((hφ y).not.1 hy))
    · exact absurd (lt_trans (show (x : I) < y from hxy) hy) hx
    · simp only [φ, hx, hy, ↓reduceDIte]
      exact f'.strictMono (show (⟨x, _⟩ : seg a 1) < ⟨y, _⟩ from hxy)
  have hsurj : Surjective φ := by
    intro y
    rcases lt_or_gt_of_ne (hne' y) with hy | hy
    · set x := f.symm ⟨y, mem_D_pos y.property, hy⟩
      refine ⟨x, ?_⟩
      simp only [φ]
      split_ifs with h
      · exact congr_arg Subtype.val (f.apply_symm_apply ⟨y, mem_D_pos y.property, hy⟩)
      · exact absurd x.property.2 h
    · set x := f'.symm ⟨y, hy, mem_D_lt_one y.property⟩
      refine ⟨x, ?_⟩
      simp only [φ]
      split_ifs with h
      · exact absurd h (not_lt.2 x.property.1.le)
      · exact congr_arg Subtype.val (f'.apply_symm_apply ⟨y, hy, mem_D_lt_one y.property⟩)
  let g : Aut := hmono.orderIsoOfSurjective φ hsurj
  have hg : ∀ d, g d = φ d := fun _ ↦ rfl
  refine ⟨g, ?_⟩
  rcases lt_trichotomy (act g a) b with hlt | heq | hgt
  · obtain ⟨y, hy, h1, h2⟩ := dense_D.exists_between hlt
    set d := g.symm ⟨y, hy⟩
    have hd : g d = ⟨y, hy⟩ := g.apply_symm_apply _
    have had : a < d := by
      rw [← (strictMono_act g).lt_iff_lt, act_apply, hd]
      exact h1
    have : (φ d : I) < b := by rw [← hg, hd]; exact h2
    exact absurd ((hφ d).2 this) (not_lt.2 had.le)
  · exact heq
  · obtain ⟨y, hy, h1, h2⟩ := dense_D.exists_between hgt
    set d := g.symm ⟨y, hy⟩
    have hd : g d = ⟨y, hy⟩ := g.apply_symm_apply _
    have hda : (d : I) < a := by
      rw [← (strictMono_act g).lt_iff_lt, act_apply, hd]
      exact h2
    have : (φ d : I) < b := (hφ d).1 hda
    rw [← hg, hd] at this
    exact absurd h1 (not_lt.2 this.le)

/-! ### Limits of the embedding along `D` -/

section Limits

variable {Y : Type*} [TopologicalSpace Y]

/-- For a continuous map from `D` to a Polish space, the points of the unit interval at which
it has a limit along `D` contain a `Gδ` set containing `D`. -/
theorem exists_isGδ_tendsto [PolishSpace Y] {e : D → Y} (he : Continuous e) :
    ∃ S : Set I, IsGδ S ∧ D ⊆ S ∧
      ∀ x ∈ S, ∃ y, Tendsto e (comap Subtype.val (𝓝 x)) (𝓝 y) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable Y
  let U : ℕ → Set I := fun n ↦ ⋃₀ {V | IsOpen V ∧
    ∀ a b : D, (a : I) ∈ V → (b : I) ∈ V → dist (e a) (e b) < 1 / (n + 1)}
  refine ⟨⋂ n, U n, IsGδ.iInter_of_isOpen fun n ↦ isOpen_sUnion fun V hV ↦ hV.1, ?_, ?_⟩
  · intro x hx
    refine mem_iInter.2 fun n ↦ ?_
    have hε : (0 : ℝ) < 1 / (n + 1) / 2 := by positivity
    have hmem : e ⁻¹' Metric.ball (e ⟨x, hx⟩) (1 / (n + 1) / 2) ∈ 𝓝 (⟨x, hx⟩ : D) :=
      he.continuousAt (Metric.ball_mem_nhds _ hε)
    obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype D _ _).1 hmem
    obtain ⟨V, hVu, hVo, hxV⟩ := mem_nhds_iff.1 hu
    refine ⟨V, ⟨hVo, fun a b ha hb ↦ ?_⟩, hxV⟩
    have ha' := hsub (hVu ha)
    have hb' := hsub (hVu hb)
    simp only [mem_preimage, Metric.mem_ball] at ha' hb'
    calc dist (e a) (e b) ≤ dist (e a) (e ⟨x, hx⟩) + dist (e b) (e ⟨x, hx⟩) :=
          dist_triangle_right _ _ _
      _ < 1 / (n + 1) / 2 + 1 / (n + 1) / 2 := add_lt_add ha' hb'
      _ = 1 / (n + 1) := add_halves _
  · intro x hx
    have hne : (comap (Subtype.val : D → I) (𝓝 x)).NeBot :=
      mem_closure_iff_comap_neBot.1 (dense_D.closure_eq ▸ mem_univ x)
    have hcau : Cauchy (map e (comap (Subtype.val : D → I) (𝓝 x))) := by
      refine Metric.cauchy_iff.2 ⟨inferInstance, fun ε hε ↦ ?_⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      obtain ⟨V, ⟨hVo, hV⟩, hxV⟩ := mem_sUnion.1 (mem_iInter.1 hx n)
      refine ⟨e '' (Subtype.val ⁻¹' V), image_mem_map (preimage_mem_comap (hVo.mem_nhds hxV)),
        ?_⟩
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      exact (hV a b ha hb).trans hn
    exact CompleteSpace.complete hcau

/-- The set of points with a limit is invariant under the action. -/
theorem tendsto_act {actY : Aut → Y → Y} (hcont : ∀ g, Continuous (actY g)) {e : D → Y}
    (heq : ∀ g d, e (actD g d) = actY g (e d)) {x : I} {y : Y}
    (h : Tendsto e (comap Subtype.val (𝓝 x)) (𝓝 y)) (g : Aut) :
    Tendsto e (comap Subtype.val (𝓝 (act g x))) (𝓝 (actY g y)) := by
  have he : e = fun d ↦ actY g (e (g⁻¹ d)) := by
    funext d
    rw [← heq]
    exact congr_arg e (g.apply_inv_self d).symm
  rw [he]
  refine ((hcont g).tendsto y).comp (h.comp (tendsto_comap_iff.2 ?_))
  have : ((Subtype.val : D → I) ∘ fun d ↦ g⁻¹ d) = act g⁻¹ ∘ Subtype.val := by
    funext d
    exact (act_apply g⁻¹ d).symm
  rw [this]
  exact ((continuous_act g⁻¹).tendsto' (act g x) x (act_inv_act g x)).comp tendsto_comap

/-- If a continuous map from `D` with dense range has a limit at every point of `(0, 1)`,
its target is connected. -/
theorem connectedSpace_of_tendsto [T3Space Y] {e : D → Y} (he : Continuous e)
    (hd : DenseRange e)
    (hlim : ∀ x : I, 0 < x → x < 1 → ∃ y, Tendsto e (comap Subtype.val (𝓝 x)) (𝓝 y)) :
    ConnectedSpace Y := by
  let i : D → Ioo (0 : I) 1 := fun d ↦ ⟨d, mem_D_pos d.property, mem_D_lt_one d.property⟩
  have hi : IsDenseInducing i := by
    refine ⟨(IsInducing.of_comp_iff IsInducing.subtypeVal).1 IsInducing.subtypeVal, ?_⟩
    have : range i = Subtype.val ⁻¹' D := by
      ext x
      exact ⟨fun ⟨d, hd⟩ ↦ hd ▸ d.property, fun hx ↦ ⟨⟨x, hx⟩, rfl⟩⟩
    rw [DenseRange, this]
    exact dense_D.preimage isOpen_Ioo.isOpenMap_subtypeVal
  have hcont : Continuous (hi.extend e) := by
    refine hi.continuous_extend fun b ↦ ?_
    rw [nhds_subtype, comap_comap]
    exact hlim b b.property.1 b.property.2
  have hconn : ConnectedSpace (Ioo (0 : I) 1) := Subtype.connectedSpace (isConnected_Ioo (by simp))
  have hsub : range e ⊆ range (hi.extend e) := by
    rintro _ ⟨d, rfl⟩
    exact ⟨i d, hi.extend_eq he d⟩
  rw [connectedSpace_iff_univ, ← (hd.mono hsub).closure_eq]
  exact (isConnected_range hcont).closure

end Limits

/-! ### Dimension -/

/-- A connected `T₁` space with two distinct points does not have covering dimension `0`. -/
theorem not_coveringDimLe_zero {Y : Type*} [TopologicalSpace Y] [T1Space Y] [ConnectedSpace Y]
    {y₁ y₂ : Y} (hne : y₁ ≠ y₂) : ¬ CoveringDimLe 0 Y := by
  intro h
  obtain ⟨O, hO, h₁, h₂⟩ := TbeOp2421.exists_isClopen_of_coveringDimLe_zero h isClosed_singleton
    isClosed_singleton (disjoint_singleton.2 hne)
  have hOu := hO.eq_univ ⟨y₁, h₁ rfl⟩
  exact disjoint_left.1 h₂ (hOu ▸ mem_univ y₂) rfl

/-- The rationals of the unit interval have covering dimension `0`. -/
theorem coveringDimLe_zero_D : CoveringDimLe 0 D := by
  have := TbeOp1242.zeroDimensionalSpace_of_countable (X := D)
  intro k U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := D)
      k U hUo hUcov
  exact ⟨k, V, fun j ↦ ⟨hVo j, j, hVU j⟩, hVcov, hord⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2408

end
end

end _Consolidated_009

-- Source: Wallace/Bridge.lean
section _Consolidated_010

/-!
# The Fraga–Rodrigues topology as an ordered limit topology

Fraga and Rodrigues (arXiv:2608.17317, preprint) build in ZFC a Hausdorff group topology on the
free abelian group `ContinuumIndex →₀ ℤ`, where `ContinuumIndex` is the initial ordinal of `𝔠`
viewed as a well-ordered type. In their Section 5 every injective sequence `s_α` receives a
coordinate `ι(α)` lying strictly above all coordinates occurring in `s_α`, and in Section 8 a
subsequence of `s_α` converges along a free ultrafilter to the basis vector `e_ι(α)`. The ported
interface `SeparationPackage` records the limits but not the support bound; here we recover the
support bound from the concrete construction (`TriangularPreprocess.codedSequence_supportedBelow`)
and package everything as an `OrderedLimitTopology`.

## Main results

* `continuumOrderedLimitTopology`: the ordered limit topology on `ContinuumIndex →₀ ℤ`.
* `exists_lt_iic_countable`: an order fact about the index type used by the catalogue wrappers.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Cardinal

namespace TopologyByExample.Wallace

open TriangularPreprocess

/-- The Fraga–Rodrigues topology on `ContinuumIndex →₀ ℤ`, with its ordered limits. -/
noncomputable def continuumOrderedLimitTopology : OrderedLimitTopology ContinuumIndex where
  topology := continuumFullSeparationPackage.initialTopology
  isTopologicalAddGroup := continuumFullSeparationPackage.initial_isTopologicalAddGroup
  t2Space := continuumFullSeparationPackage.initial_t2Space
  limit := by
    intro s hs
    let C := continuumFullSeparationPackage
    let c : C.Code := C.codeEquiv.symm ⟨s, hs⟩
    have hcoded : (C.codeEquiv c).val = s :=
      congrArg Subtype.val (C.codeEquiv.apply_symm_apply ⟨s, hs⟩)
    refine ⟨C.subsequence c, C.ultrafilter c, C.codeIndex c, C.subsequence_strictMono c,
      C.ultrafilter_free c, ?_, ?_⟩
    · rw [← hcoded]
      exact C.prepared_tendsto_basis c
    · intro n j hj
      rw [← hcoded] at hj
      exact codedSequence_supportedBelow c n j hj
  eventually_eq := continuumFullSeparationPackage.initial_onlyEventuallyConstantConvergentSequences

/-- The index type has two elements `j < i₀` with only countably many elements below `i₀`:
take the least element and the least element above it. -/
theorem exists_lt_iic_countable :
    ∃ j i₀ : ContinuumIndex, j < i₀ ∧ (Set.Iic i₀).Countable := by
  have := continuumIndex_infinite
  obtain ⟨j, hj⟩ : ∃ j : ContinuumIndex, ∀ x, j ≤ x :=
    ⟨wellFounded_lt.min Set.univ Set.univ_nonempty,
      fun x => not_lt.mp (wellFounded_lt.not_lt_min _ (Set.mem_univ x))⟩
  have hne : {x : ContinuumIndex | j < x}.Nonempty := by
    obtain ⟨x, hx⟩ := exists_ne j
    exact ⟨x, lt_of_le_of_ne (hj x) (Ne.symm hx)⟩
  obtain ⟨i₀, hi₀, hmin⟩ : ∃ i₀ : ContinuumIndex, j < i₀ ∧ ∀ x, j < x → ¬ x < i₀ :=
    ⟨wellFounded_lt.min _ hne, wellFounded_lt.min_mem _ hne,
      fun x hx => wellFounded_lt.not_lt_min _ hx⟩
  refine ⟨j, i₀, hi₀, (Set.toFinite ({j, i₀} : Set ContinuumIndex)).countable.mono ?_⟩
  intro x hx
  rcases (Set.mem_Iic.mp hx).lt_or_eq with hlt | heq
  · left
    by_contra hxj
    exact hmin x (lt_of_le_of_ne (hj x) (Ne.symm hxj)) hlt
  · right
    exact heq

end TopologyByExample.Wallace

end

end _Consolidated_010

-- Source: WeakDimension/Residual.lean
section _Consolidated_011

/-!
# Weak infinite-dimensionality of compact light restrictions

A closed subspace of the domain of a continuous map between compact metrizable spaces maps onto
a closed subspace of the codomain. If its intersections with the fibers are totally disconnected,
the restricted fibers are zero-dimensional. Thus a positive answer to the zero-dimensional-fiber
question gives weak infinite-dimensionality of the closed subspace when the target has that
property.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- Weak infinite-dimensionality is inherited by closed subspaces. -/
theorem weak_of_isClosed {X : Type*} [TopologicalSpace X] (hw : IsWeaklyInfiniteDimensional X)
    {S : Set X} (hs : IsClosed S) : IsWeaklyInfiniteDimensional S := by
  have := weak_iff_weaklyInfiniteDimensionalSpace.mp hw
  exact weak_iff_weaklyInfiniteDimensionalSpace.mpr
    (PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
      hs.isClosedEmbedding_subtypeVal)

/-- Assume TBE-OP-0699 and let the codomain be weakly infinite-dimensional. A closed
subspace meeting each fiber in a totally disconnected set is weakly infinite-dimensional. -/
theorem weak_of_light_restriction (h : ContinuaAndDimension.ZeroDimFiberMapOntoWeaklyInfiniteDim)
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [MetrizableSpace X] [MetrizableSpace Y]
    {f : X → Y} (hf : Continuous f) (hy : IsWeaklyInfiniteDimensional Y)
    {S : Set X} (hs : IsClosed S) (ht : ∀ y, IsTotallyDisconnected (S ∩ f ⁻¹' {y})) :
    IsWeaklyInfiniteDimensional S := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs.isCompact
  have himage := hs.isCompact.image hf
  have : CompactSpace ↥(f '' S) := isCompact_iff_compactSpace.mp himage
  let g := imageFactorization f S
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hw := weak_iff_partitions.mp (weak_of_isClosed hy himage.isClosed)
  refine weak_iff_partitions.mpr
    (h S (f '' S) inferInstance inferInstance inferInstance inferInstance g hg
      imageFactorization_surjective ?_ hw)
  intro y
  let T : Set S := g ⁻¹' {y}
  have : CompactSpace T :=
    isCompact_iff_compactSpace.mp ((isClosed_singleton.preimage hg).isCompact)
  have hsub : Subtype.val '' T ⊆ S ∩ f ⁻¹' {y.val} := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x.property, congrArg Subtype.val (mem_singleton_iff.mp hx)⟩
  have htd : IsTotallyDisconnected (Subtype.val '' T) :=
    fun C hC ↦ ht y.val C (hC.trans hsub)
  have : TotallyDisconnectedSpace T :=
    totallyDisconnectedSpace_subtype_iff.mpr (IsEmbedding.subtypeVal.isTotallyDisconnected htd)
  exact Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := T))

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_011
