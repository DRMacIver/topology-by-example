/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.OpenProblems.Resolved.LadderPoints
import TopologyByExample.Spaces.BiconnectedGroups.Example
import TopologyByExample.Theorems.SparseTwin022

/-!
# Selecting reals for a Scott space

For countably many continuous real coordinates on each of countably many Polish spaces,
we select continuum many values. Every nonempty closed subspace has a point at which
all coordinates taking selected values are locally constant on that subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter Cardinal Function
open TopologyByExample.BernsteinRecursion

namespace TopologyByExample.OpenProblems.Resolved.ScottCover

/-- For a small set of values, one point already has the desired local constancy property.
Otherwise mark each point by a violating coordinate and its value. Mycielski's theorem
gives continuum many points with pairwise distinct marks. -/
private theorem exists_stable {X J : Type} [TopologicalSpace X] [PolishSpace X] [Nonempty X]
    [Countable J] (p : J → X → ℝ) (hp : ∀ j, Continuous (p j)) {Z : Set ℝ}
    (hZ : #Z < continuum) :
    ∃ x, ∀ j, p j x ∈ Z → ∀ᶠ y in 𝓝 x, p j y = p j x := by
  classical
  by_contra h
  have bad (x : X) : ∃ j, p j x ∈ Z ∧ ¬ ∀ᶠ y in 𝓝 x, p j y = p j x := by
    by_contra hn
    exact h ⟨x, fun j hj ↦ Classical.byContradiction fun he ↦ hn ⟨j, hj, he⟩⟩
  choose i hi hbad using bad
  have : PerfectSpace X := by
    constructor
    rw [preperfect_iff_nhds]
    intro x _ U hU
    by_contra hn
    apply hbad x
    filter_upwards [hU] with y hy
    exact congrArg (p (i x))
      (Classical.byContradiction fun hne ↦ hn ⟨y, ⟨hy, trivial⟩, hne⟩)
  let V (j : J) := {x : X | ∀ᶠ y in 𝓝 x, p j y = p j x}
  have hv (j) : IsOpen (V j) := by
    refine isOpen_iff_eventually.mpr fun x hx ↦ ?_
    change ∀ᶠ y in 𝓝 x, p j y = p j x at hx
    filter_upwards [hx.eventually_nhds] with y hy
    exact hy.mono fun z hz ↦ hz.trans hy.self_of_nhds.symm
  let R (j : J) := {w : Bool → X | p j (w false) = p j (w true)} ∩
    (fun w ↦ w false) ⁻¹' (V j)ᶜ
  have hc (j) : IsClosed (R j) :=
    (isClosed_eq ((hp j).comp (continuous_apply false))
      ((hp j).comp (continuous_apply true))).inter
        ((hv j).isClosed_compl.preimage (continuous_apply false))
  have hn (j) : IsNowhereDense (R j) := by
    rw [isNowhereDense_iff_forall_notMem_nhds, (hc j).closure_eq]
    intro w hw hmem
    let g (x : X) (b : Bool) := cond b (w true) x
    have hg : Continuous g := continuous_pi fun b ↦ by
      cases b
      · exact continuous_id
      · exact continuous_const
    have he : g (w false) = w := funext fun b ↦ by cases b <;> rfl
    refine hw.2 ?_
    change ∀ᶠ y in 𝓝 (w false), p j y = p j (w false)
    have hpre : g ⁻¹' R j ∈ 𝓝 (w false) :=
      hg.continuousAt.preimage_mem_nhds (by rw [he]; exact hmem)
    filter_upwards [hpre] with y hy
    exact (show p j y = p j (w true) from hy.1).trans
      (show p j (w false) = p j (w true) from hw.1).symm
  obtain ⟨f, -, hf⟩ := BiconnectedGroups.mycielski (A := fun _ : J ↦ Bool) R hc hn
  let mark (s : ℕ → Bool) : J × Z := (i (f s), ⟨_, hi (f s)⟩)
  have hinj : Injective mark := by
    intro s t he
    by_contra hst
    have he₁ : i (f s) = i (f t) := congrArg Prod.fst he
    have he₂ : p (i (f s)) (f s) = p (i (f t)) (f t) := congrArg (fun z ↦ z.2.val) he
    rw [← he₁] at he₂
    exact hf (i (f s)) (fun b ↦ cond b t s) (Bool.injective_iff.mpr hst)
      ⟨he₂, hbad (f s)⟩
  have hle := mk_le_of_injective hinj
  rw [show #(ℕ → Bool) = continuum by simp, ← mul_def] at hle
  exact hle.not_gt (mul_lt_of_lt aleph0_le_continuum
    (mk_le_aleph0.trans_lt aleph0_lt_continuum) hZ)

/-- At each stage reserve countably many values to ensure the current requirement forever,
and add one fresh real outside all reservations made so far. -/
private theorem select_avoiding {T : Type} [Nonempty T] (hT : #T ≤ continuum)
    (P : T → Set ℝ → Prop) (step : ∀ t (Z : Set ℝ), #Z < continuum →
      ∃ B : Set ℝ, B.Countable ∧ Disjoint Z B ∧ ∀ A, Disjoint A B → P t A) :
    ∃ A : Set ℝ, #A = continuum ∧ ∀ t, P t A := by
  classical
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hT.trans_eq cardinal_index.symm)
  let task := invFun e
  let Good (x : Index → ℝ × Set ℝ) (a : Index) (u : ℝ × Set ℝ) :=
    u.2.Countable ∧ (∀ A, Disjoint A u.2 → P (task a) A) ∧ u.1 ∉ u.2 ∧
      ∀ b < a, (x b).1 ∉ u.2 ∧ u.1 ∉ insert (x b).1 (x b).2
  have extend (x : Index → ℝ × Set ℝ) (a : Index) (ih : ∀ b < a, Good x b (x b)) :
      ∃ u, Good x a u := by
    let Z := (fun b ↦ (x b).1) '' Iio a
    obtain ⟨B, hB, hdisj, hP⟩ := step (task a) Z (mk_image_le.trans_lt (cardinal_initial a))
    let W := ⋃ b : Iio a, insert (x b).1 (x b).2
    have hW : #W < continuum := by
      refine (mk_iUnion_le _).trans_lt (mul_lt_of_lt aleph0_le_continuum
        (cardinal_initial a) ((ciSup_le' fun b ↦ ?_).trans_lt aleph0_lt_continuum))
      exact le_aleph0_iff_set_countable.mpr ((ih b b.property).1.insert _)
    have hs : #(B ∪ W : Set ℝ) < continuum := (mk_union_le _ _).trans_lt
      (add_lt_of_lt aleph0_le_continuum
        ((le_aleph0_iff_set_countable.mpr hB).trans_lt aleph0_lt_continuum) hW)
    obtain ⟨r, -, hr⟩ := exists_outside (C := univ) (by rw [mk_univ, mk_real]) hs
    exact ⟨(r, B), hB, hP, fun h ↦ hr (Or.inl h), fun b hb ↦
      ⟨disjoint_left.mp hdisj ⟨b, hb, rfl⟩,
        fun h ↦ hr (Or.inr (mem_iUnion.mpr ⟨⟨b, hb⟩, h⟩))⟩⟩
  obtain ⟨x, hx⟩ := LadderPoints.exists_recursive Good (fun _ _ _ _ h hu ↦
    ⟨hu.1, hu.2.1, hu.2.2.1, fun b hb ↦ h b hb ▸ hu.2.2.2 b hb⟩) extend
  refine ⟨range fun a ↦ (x a).1, ?_, fun t ↦ ?_⟩
  · have hinj : Injective fun a ↦ (x a).1 := by
      intro a b he
      rcases lt_trichotomy a b with h | h | h
      · exact (((hx b).2.2.2 a h).2 (Or.inl he.symm)).elim
      · exact h
      · exact (((hx a).2.2.2 b h).2 (Or.inl he)).elim
    rw [mk_range_eq _ hinj, cardinal_index]
  · obtain ⟨a, rfl⟩ := invFun_surjective e.injective t
    apply (hx a).2.1
    refine disjoint_left.mpr ?_
    rintro _ ⟨b, rfl⟩ hb
    rcases lt_trichotomy b a with h | h | h
    · exact ((hx a).2.2.2 b h).1 hb
    · subst b
      exact (hx a).2.2.1 hb
    · exact ((hx b).2.2.2 a h).2 (Or.inr hb)

private theorem mk_closed {X : Type} [TopologicalSpace X] [SecondCountableTopology X] :
    #{F : Set X // IsClosed F} ≤ continuum := by
  obtain ⟨B, hB, -, hb⟩ := TopologicalSpace.exists_countable_basis X
  let code (F : {F : Set X // IsClosed F}) : Set B := {b | b.val ⊆ F.valᶜ}
  have hinj : Injective code := by
    intro F G he
    refine Subtype.ext (compl_injective (hb.eq_of_forall_subset_iff F.property.isOpen_compl
      G.property.isOpen_compl fun U hU ↦ ?_))
    exact Set.ext_iff.mp he ⟨U, hU⟩
  refine (mk_le_of_injective hinj).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hB)

/-- Choose continuum many real values so that every nonempty closed subspace has a
point at which every coordinate with a chosen value is locally constant. -/
public theorem exists_sparse_continuum (E I : ℕ → Type) [∀ n, TopologicalSpace (E n)]
    [∀ n, PolishSpace (E n)] [∀ n, Countable (I n)] (p : ∀ n, I n → E n → ℝ)
    (hp : ∀ n i, Continuous (p n i)) :
    ∃ A : Set ℝ, #A = continuum ∧ ∀ (n : ℕ) (F : Set (E n)), IsClosed F → F.Nonempty →
      ∃ x : F, ∀ i, p n i x.val ∈ A → ∀ᶠ y : F in 𝓝 x, p n i y.val = p n i x.val := by
  let T := Σ n, {F : Set (E n) // IsClosed F}
  have : Nonempty T := ⟨⟨0, ∅, isClosed_empty⟩⟩
  have hT : #T ≤ continuum := by
    unfold T
    rw [mk_sigma]
    refine (sum_le_sum _ (fun _ : ℕ ↦ continuum.{0}) ?_).trans_eq (by simp)
    exact fun n ↦ mk_closed (X := E n)
  let P (t : T) (A : Set ℝ) := t.2.val.Nonempty → ∃ x : t.2.val, ∀ i, p t.1 i x.val ∈ A →
    ∀ᶠ y : t.2.val in 𝓝 x, p t.1 i y.val = p t.1 i x.val
  suffices ∃ A : Set ℝ, #A = continuum ∧ ∀ t, P t A by
    obtain ⟨A, hA, hP⟩ := this
    exact ⟨A, hA, fun n F hF ↦ hP ⟨n, F, hF⟩⟩
  refine select_avoiding hT P ?_
  rintro ⟨n, F, hF⟩ Z hZ
  by_cases hn : F.Nonempty
  · have : Nonempty F := hn.to_subtype
    have : PolishSpace F := hF.polishSpace
    obtain ⟨x, hx⟩ := exists_stable (fun i (x : F) ↦ p n i x.val)
      (fun i ↦ (hp n i).comp continuous_subtypeVal) hZ
    refine ⟨range (fun i ↦ p n i x.val) \ Z, (countable_range _).mono sdiff_subset,
      disjoint_sdiff_right, fun A hA _ ↦ ⟨x, fun i hi ↦ hx i ?_⟩⟩
    exact Classical.byContradiction fun h ↦ disjoint_left.mp hA hi ⟨⟨i, rfl⟩, h⟩
  · exact ⟨∅, countable_empty, disjoint_empty _, fun _ _ h ↦ (hn h).elim⟩

/-- In particular we can select uncountably many values. -/
public theorem exists_sparse (E I : ℕ → Type) [∀ n, TopologicalSpace (E n)]
    [∀ n, PolishSpace (E n)] [∀ n, Countable (I n)] (p : ∀ n, I n → E n → ℝ)
    (hp : ∀ n i, Continuous (p n i)) :
    ∃ A : Set ℝ, ¬ A.Countable ∧ ∀ (n : ℕ) (F : Set (E n)), IsClosed F → F.Nonempty →
      ∃ x : F, ∀ i, p n i x.val ∈ A → ∀ᶠ y : F in 𝓝 x, p n i y.val = p n i x.val := by
  obtain ⟨A, hA, hs⟩ := exists_sparse_continuum E I p hp
  exact ⟨A, fun h ↦ aleph0_lt_continuum.not_ge
    (hA.ge.trans (le_aleph0_iff_set_countable.mpr h)), hs⟩

end TopologyByExample.OpenProblems.Resolved.ScottCover
