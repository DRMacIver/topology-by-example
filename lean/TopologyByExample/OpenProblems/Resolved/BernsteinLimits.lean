/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LimitPoints
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SparseTwin085
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.NumberTheory.Real.Irrational
import TopologyByExample.Operators.PairedSpace
import TopologyByExample.Theorems.Consolidated.GeneralLayer019
import TopologyByExample.Theorems.CompleteBiconnectedPart02
import TopologyByExample.Theorems.TinyBundle038
import TopologyByExample.Theorems.UltranormalAndRealcompact
import TopologyByExample.Spaces.RealExtensions

/-!
# A realcompact, extremally disconnected space that is not countably metacompact

Let `D` be a subset of the real line such that every uncountable closed set has `𝔠` points outside
`D`, and `D` has `𝔠` points. For each sequence in `D` with uncountable closure and each natural
number `n` choose a point outside `D` in the closure, different points for different pairs, and
an injective sequence of terms that converges to it. The points of `D` are taken as isolated points
and the chosen points are limits of these sequences along a free ultrafilter.

The topology is finer than that of the real line. If `D` is the union of an increasing sequence of
sets `A n`, then some `A n` is uncountable, and it contains one of the convergent sequences with
label `n`. So the closed sets of all limits with label at least `n` do not have open neighbourhoods
with empty intersection.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LimitPoints

/-- Sequences of real numbers with chosen limits. -/
structure RealData (D J : Type) where
  /-- The sequences. -/
  s : J → ℕ → D
  /-- The position of an isolated point. -/
  x : D → ℝ
  /-- The position of a limit point. -/
  z : J → ℝ
  /-- The label of a limit point. -/
  n : J → ℕ
  x_injective : Function.Injective x
  z_injective : Function.Injective z
  x_ne_z : ∀ d j, x d ≠ z j
  irrational : ∀ j, Irrational (z j)
  s_injective : ∀ j, Function.Injective (s j)
  tendsto : ∀ j, Tendsto (fun k ↦ x (s j k)) atTop (𝓝 (z j))
  infinite : Infinite J
  mk_D : #D = 𝔠
  mk_J : #J ≤ 𝔠
  exists_bound : ∀ f : D → ℕ, ∃ j, ∀ k, f (s j k) ≤ n j

private theorem mk_closure {A : Set ℝ} (hA : ¬ (closure A).Countable) :
    #(closure A \ range ((↑) : ℚ → ℝ) : Set ℝ) = #ℝ := by
  refine le_antisymm (mk_set_le _) (not_lt.mp fun h ↦ ?_)
  obtain ⟨f, hfA, -, hf⟩ := isClosed_closure.exists_nat_bool_injection_of_not_countable hA
  have h1 : 𝔠 ≤ #(closure A) := by
    calc 𝔠 = #(ℕ → Bool) := by simp
      _ = #(range f) := (mk_range_eq f hf).symm
      _ ≤ #(closure A) := mk_le_mk_of_subset hfA
  have h2 : closure A ⊆ (closure A \ range ((↑) : ℚ → ℝ)) ∪ range ((↑) : ℚ → ℝ) := fun x hx ↦ by
    by_cases h : x ∈ range ((↑) : ℚ → ℝ)
    · exact Or.inr h
    · exact Or.inl ⟨hx, h⟩
  rw [mk_real] at h
  exact lt_irrefl _ ((h1.trans (mk_le_mk_of_subset h2)).trans_lt ((mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_le_continuum h
      ((mk_le_aleph0_iff.mpr (countable_range _)).trans_lt aleph0_lt_continuum))))

theorem exists_realData : ∃ D J : Type, Nonempty (RealData D J) := by
  classical
  let I := {e : ℕ → ℝ // ¬ (closure (range e)).Countable}
  have hI : #I ≤ #ℝ := (mk_subtype_le _).trans (by simp [mk_real])
  obtain ⟨Z, hZ⟩ := BrandenburgMysior.exists_partition (X := ℝ) (aleph0_le_mk ℝ)
    (fun e : I ↦ closure (range e.val) \ range ((↑) : ℚ → ℝ)) hI
  have hZ' (e : I) (l : ℤ) := hZ e (mk_closure e.property) l
  let D := {r : ℝ // Z r = 0}
  let J := {p : (ℕ → D) × ℕ // ¬ (closure (range fun k ↦ (p.1 k : ℝ))).Countable}
  have hD : #D = 𝔠 := by
    refine le_antisymm ((mk_subtype_le _).trans mk_real.le) ?_
    obtain ⟨e, he⟩ := exists_dense_seq ℝ
    have h1 : ¬ (closure (range e)).Countable := by
      rw [he.closure_range]
      exact not_countable_univ
    rw [← mk_real, ← hZ' ⟨e, h1⟩ 0]
    exact mk_le_mk_of_subset (t := {r | Z r = 0}) fun r hr ↦ hr.2
  have hJ : #J ≤ 𝔠 := by
    refine (mk_subtype_le _).trans ?_
    rw [mk_prod, lift_id, lift_id, mk_nat, ← power_def, hD]
    simp
  obtain ⟨z, hz, hzG⟩ := exists_injective_choice (ι := J)
    (fun j ↦ (closure (range fun k ↦ (j.val.1 k : ℝ)) \ range ((↑) : ℚ → ℝ)) ∩ Z ⁻¹' {1})
    (fun j ↦ (hJ.trans mk_real.ge).trans (hZ' ⟨_, j.property⟩ 1).ge)
  have hseq (j : J) : ∃ u : ℕ → D, Function.Injective u ∧ (∀ k, u k ∈ range j.val.1) ∧
      Tendsto (fun k ↦ (u k : ℝ)) atTop (𝓝 (z j)) := by
    have h1 : z j ∉ range fun k ↦ (j.val.1 k : ℝ) := by
      rintro ⟨k, hk⟩
      have h1 : Z (z j) = 1 := (hzG j).2
      rw [← hk, (j.val.1 k).property] at h1
      exact zero_ne_one h1
    obtain ⟨a, ha, haR, hat⟩ :=
      Conj5CantorHomeomorph.exists_injective_sequence_tendsto (hzG j).1.1 h1
    choose m hm using haR
    have h2 (k : ℕ) : ((j.val.1 (m k) : D) : ℝ) = a k := hm k
    exact ⟨fun k ↦ j.val.1 (m k), fun k l h ↦ ha (by rw [← h2, ← h2]; exact congrArg _ h),
      fun k ↦ ⟨_, rfl⟩, hat.congr fun k ↦ (h2 k).symm⟩
  choose u hu hur hut using hseq
  have key (f : D → ℕ) : ∃ m, ¬ {d | f d = m}.Countable := by
    by_contra! h
    have h1 : (⋃ m, {d | f d = m}).Countable := countable_iUnion h
    have h2 : (⋃ m, {d | f d = m}) = Set.univ := eq_univ_of_forall fun d ↦ mem_iUnion.mpr ⟨f d, rfl⟩
    rw [h2, ← le_aleph0_iff_set_countable, mk_univ, hD] at h1
    exact absurd h1 (not_le.mpr aleph0_lt_continuum)
  have hdense (A : Set D) (hA : ¬ A.Countable) : ∃ e : ℕ → D, (∀ k, e k ∈ A) ∧
      ¬ (closure (range fun k ↦ (e k : ℝ))).Countable := by
    have hne : Nonempty A := by
      by_contra h
      exact hA (not_nonempty_iff_eq_empty'.mp h ▸ countable_empty)
    obtain ⟨e, he⟩ := exists_dense_seq A
    refine ⟨fun k ↦ (e k).val, fun k ↦ (e k).property, fun h ↦ hA ?_⟩
    have h1 : A ⊆ Subtype.val ⁻¹' closure (range fun k ↦ ((e k).val : ℝ)) := fun a ha ↦ by
      have h2 := image_closure_subset_closure_image
        (continuous_subtypeVal.comp continuous_subtypeVal : Continuous fun a : A ↦ (a.val : ℝ))
        ⟨⟨a, ha⟩, he ⟨a, ha⟩, rfl⟩
      rwa [← range_comp] at h2
    exact (h.preimage Subtype.val_injective).mono h1
  refine ⟨D, J, ⟨{
    s := u
    x := Subtype.val
    z := z
    n := fun j ↦ j.val.2
    x_injective := Subtype.val_injective
    z_injective := hz
    x_ne_z := fun d j h ↦ by
      have h1 : Z (z j) = 1 := (hzG j).2
      rw [← h, d.property] at h1
      exact zero_ne_one h1
    irrational := fun j ↦ (hzG j).1.2
    s_injective := hu
    tendsto := hut
    infinite := ?_
    mk_D := hD
    mk_J := hJ
    exists_bound := fun f ↦ ?_ }⟩⟩
  · obtain ⟨m, hm⟩ := key fun _ ↦ 0
    obtain ⟨e, -, he⟩ := hdense _ hm
    exact Infinite.of_injective (fun n : ℕ ↦ (⟨(e, n), he⟩ : J)) fun a b h ↦
      (Prod.ext_iff.mp (Subtype.ext_iff.mp h)).2
  · obtain ⟨m, hm⟩ := key f
    obtain ⟨e, hem, he⟩ := hdense _ hm
    refine ⟨⟨(e, m), he⟩, fun k ↦ ?_⟩
    obtain ⟨i, hi⟩ := hur ⟨(e, m), he⟩ k
    exact hi ▸ (hem i).le

namespace RealData

variable {D J : Type} (R : RealData D J)

theorem sparse : Space.Sparse R.s := by
  refine ⟨R.s_injective, fun i j hij ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hUV⟩ := t2_separation_nhds (R.z_injective.ne hij)
  have h1 : {k | R.x (R.s i k) ∉ U}.Finite := by
    have h := (R.tendsto i).eventually hU
    rwa [← Nat.cofinite_eq_atTop] at h
  have h2 : {k | R.x (R.s j k) ∉ V}.Finite := by
    have h := (R.tendsto j).eventually hV
    rwa [← Nat.cofinite_eq_atTop] at h
  refine (h1.union ((h2.image (R.s j)).preimage (R.s_injective i).injOn)).subset ?_
  rintro k ⟨m, hm⟩
  by_cases h : R.x (R.s i k) ∈ U
  · exact Or.inr ⟨m, fun h' ↦ hUV.le_bot ⟨h, hm ▸ h'⟩, hm⟩
  · exact Or.inl h

/-- The space of the points of `D` and the chosen limits. -/
abbrev X : Type := Space R.s

/-- The map to the real line. -/
def toReal : R.X → ℝ
  | .pt d => R.x d
  | .lim j => R.z j

theorem continuous_toReal : Continuous R.toReal := by
  refine continuous_def.mpr fun U hU j hj ↦ ?_
  have h : ∀ᶠ k in atTop, R.x (R.s j k) ∈ U := (R.tendsto j).eventually (hU.mem_nhds hj)
  exact (Nat.hyperfilter_le_atTop h)

theorem toReal_injective : Function.Injective R.toReal := by
  rintro (a | a) (b | b) h
  · exact congrArg _ (R.x_injective h)
  · exact (R.x_ne_z a b h).elim
  · exact (R.x_ne_z b a h.symm).elim
  · exact congrArg _ (R.z_injective h)

instance : SubmetrizableSpace R.X :=
  RealExtension.submetrizableSpace_of_continuous_injective R.continuous_toReal R.toReal_injective

theorem mk_le : #R.X ≤ 𝔠 := (mk_le_of_injective R.toReal_injective).trans mk_real.le

theorem mk_eq : #R.X = 𝔠 :=
  le_antisymm R.mk_le (R.mk_D.ge.trans (mk_le_of_injective Space.pt_injective))

instance : ZeroDimensionalSpace R.X := Space.zeroDimensionalSpace R.sparse

instance : T1Space R.X := Space.t1Space R.sparse

instance : T35Space R.X where

instance : RealcompactSpace R.X :=
  have : HereditarilyRealcompactSpace R.X :=
    SatV3.hereditarilyRealcompactSpace_of_submetrizable
      (R.mk_le.trans (cantor 𝔠).le)
  realcompact_of_hereditary

/-- The part of the space to the left of a rational number is open and closed. -/
theorem isClopen_lt (q : ℚ) : IsClopen {p : R.X | R.toReal p < q} := by
  refine ⟨Space.isClosed_iff.mpr fun j hj ↦ ?_, isOpen_Iio.preimage R.continuous_toReal⟩
  have h1 : (q : ℝ) < R.z j :=
    lt_of_le_of_ne (not_lt.mp hj) fun h ↦ R.irrational j ⟨q, h⟩
  have h2 : ∀ᶠ k in atTop, (q : ℝ) < R.x (R.s j k) := (R.tendsto j).eventually (Ioi_mem_nhds h1)
  exact Nat.hyperfilter_le_atTop (h2.mono fun k hk ↦ not_lt.mpr hk.le)

theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace R.X := by
  classical
  intro _
  obtain ⟨G, hG, hFG, hGa, hGe⟩ := PortAdjunction.exists_antitone_open_envelopes
    (fun n ↦ (Space.lim '' {j | n ≤ R.n j} : Set R.X)) (fun n ↦ Space.isClosed_image_lim _)
    (fun a b hab ↦ image_mono fun j hj ↦ le_trans hab hj) (by
      refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
      obtain ⟨j, -, rfl⟩ := mem_iInter.mp hx 0
      obtain ⟨i, hi, h⟩ := mem_iInter.mp hx (R.n j + 1)
      cases h
      exact absurd hi (not_le.mpr (Nat.lt_succ_self _)))
  have hex (d : D) : ∃ n, Space.pt d ∉ G n := by
    by_contra! h
    exact (hGe ▸ mem_iInter.mpr h : Space.pt d ∈ (∅ : Set R.X))
  choose f hf using hex
  obtain ⟨j, hj⟩ := R.exists_bound f
  obtain ⟨k, hk⟩ := (hG (R.n j) j (hFG _ ⟨j, (le_rfl : R.n j ≤ R.n j), rfl⟩)).exists
  exact hf _ (hGa (hj k) hk)

end RealData

end TopologyByExample.OpenProblems.Resolved.LimitPoints
