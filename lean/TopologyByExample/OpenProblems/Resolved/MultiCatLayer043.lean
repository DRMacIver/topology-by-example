/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer041
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer042
public import Mathlib.SetTheory.ZFC.Ordinal

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer043`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0562/Local.lean
section _Consolidated_001

/-!
# Local constancy of the internal tests

First failure is a local condition away from a fibre. Knowing finitely many
earlier tests fixes the first failed one. Induction therefore shows that a
test with any centre is locally constant in the topology defined by tests
at the point itself.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M]
  {R κ p x i α e S m n J : ZFSet.{0}}

omit [TransitiveModel M] in
/-- Two least failure numbers agree. -/
theorem First.unique (h : First M R α e p x n) (h' : First M R α e p x m)
    (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) : n = m := by
  rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hm) with hlt | he | hgt
  · obtain ⟨j, hj, hjn, hbad⟩ := h.1
    exact (hbad (h'.2 j hj n hlt hjn)).elim
  · exact he
  · obtain ⟨j, hj, hjm, hbad⟩ := h'.1
    exact (hbad (h.2 j hj m hgt hjm)).elim

omit [TransitiveModel M] in
/-- The number of the first failure is a natural number. -/
theorem First.mem_omega (h : First M R α e p x n) (he : IsInjection α ZFSet.omega e) :
    n ∈ ZFSet.omega := by
  obtain ⟨j, _, hjn, _⟩ := h.1
  exact (ZFSet.pair_mem_prod.mp (he.1.1 hjn)).2

omit [TransitiveModel M] in
private theorem exists_first_of_failure (he : IsInjection α ZFSet.omega e)
    (h : ¬ Near M R α p x) : ∃ n ∈ ZFSet.omega, First M R α e p x n := by
  let A := {n | ∃ j ∈ α, ZFSet.pair j n ∈ e ∧ ¬ Match M R j p x}
  have hne : A.Nonempty := by
    unfold Near at h
    push Not at h
    obtain ⟨j, hj, hbad⟩ := h
    obtain ⟨n, hjn, _⟩ := he.1.2 j hj
    exact ⟨n, j, hj, hjn, hbad⟩
  obtain ⟨n, hn, hmin⟩ := ZFSet.mem_wf.has_min A hne
  have hfirst : First M R α e p x n := ⟨hn, fun j hj m hm hjm ↦
    by_contra fun hbad ↦ hmin m ⟨j, hj, hjm, hbad⟩ hm⟩
  exact ⟨n, hfirst.mem_omega he, hfirst⟩

/-- On the fibre over all earlier stages the test reads the current bit. -/
theorem Stages.agree_test (h : Stages M κ R) (ho : κ.IsOrdinal) (hi : i ∈ κ)
    (hp : p ∈ powersetIn M κ) (hx : x ∈ powersetIn M κ) (he : Agree i p x) :
    Test M R i p x ↔ i ∈ x := by
  rcases h i hi with h₀ | ⟨α, ha, e, _, _, S, h₁⟩
  · exact h₀ p hp x hx
  · have hα : Agree α p x := fun j hj ↦ he j ((ho.mem hi).mem_trans hj ha)
    simp only [h₁ p hp x hx, Value, hα, true_and, not_true_eq_false, false_and, or_false]

/-- Agreement with all earlier tests is equivalent to agreement on the bits. -/
theorem Stages.near_iff (h : Stages M κ R) (ho : κ.IsOrdinal) (ha : α ∈ κ)
    (hp : p ∈ powersetIn M κ) (hx : x ∈ powersetIn M κ) :
    Near M R α p x ↔ Agree α p x := by
  constructor
  · intro hn
    by_contra he
    unfold Agree at he
    simp only [not_forall, exists_prop] at he
    obtain ⟨j, ⟨hj, hne⟩, hmin⟩ := ZFSet.mem_wf.has_min
      {j | j ∈ α ∧ ¬ (j ∈ p ↔ j ∈ x)} he
    have heq : Agree j p x := fun k hk ↦ by_contra fun hbad ↦
      hmin k ⟨(ho.mem ha).mem_trans hk hj, hbad⟩ hk
    exact hne ((hn j hj).symm.trans (h.agree_test ho (ho.mem_trans hj ha) hp hx heq))
  · intro he j hj
    exact (h.agree_test ho (ho.mem_trans hj ha) hp hx
      (fun k hk ↦ he k ((ho.mem ha).mem_trans hk hj))).trans (he j hj).symm

/-- Points off the fibre have a first failed test. -/
theorem Stages.first (h : Stages M κ R) (ho : κ.IsOrdinal) (ha : α ∈ κ)
    (he : IsInjection α ZFSet.omega e) (hp : p ∈ powersetIn M κ)
    (hx : x ∈ powersetIn M κ) (hd : ¬ Agree α p x) :
    ∃ n ∈ ZFSet.omega, First M R α e p x n :=
  exists_first_of_failure he (mt (h.near_iff ho ha hp hx).mp hd)

/-- A failed test witnesses that the two points lie on different fibres. -/
theorem Stages.disagree (h : Stages M κ R) (ho : κ.IsOrdinal) (ha : α ∈ κ)
    (hp : p ∈ powersetIn M κ) (hx : x ∈ powersetIn M κ) (hfirst : First M R α e p x n) :
    ¬ Agree α p x := by
  obtain ⟨j, hj, _, hbad⟩ := hfirst.1
  exact fun he ↦ hbad ((h.near_iff ho ha hp hx).mpr he j hj)

/-- A predicate holds on a finite basic neighbourhood of `x`. -/
def Local (M : Set ZFSet.{0}) [TransitiveModel M] (κ R x : ZFSet.{0})
    (P : ZFSet.{0} → Prop) :=
  ∃ J ∈ M, IsFiniteIn M J ∧ J ⊆ κ ∧ ∀ y ∈ powersetIn M κ, Near M R J x y → P y

variable {P Q : ZFSet.{0} → Prop}

/-- Weakening a local condition preserves locality. -/
theorem Local.mono (h : Local M κ R x P) (hp : ∀ y ∈ powersetIn M κ, P y → Q y) :
    Local M κ R x Q := by
  obtain ⟨J, hj, hjf, hjs, h⟩ := h
  exact ⟨J, hj, hjf, hjs, fun y hy hn ↦ hp y hy (h y hy hn)⟩

/-- Two local conditions hold simultaneously near the same point. -/
theorem Local.and (h : Local M κ R x P) (h' : Local M κ R x Q) :
    Local M κ R x (fun y ↦ P y ∧ Q y) := by
  obtain ⟨J, hj, hjf, hjs, h⟩ := h
  obtain ⟨K, hk, hkf, hks, h'⟩ := h'
  exact ⟨J ∪ K, union_mem hj hk, isFiniteIn_union hj hk hjf hkf,
    fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h' ↦ hjs h') (fun h' ↦ hks h'),
    fun y hy hn ↦ ⟨h y hy (fun j hj' ↦ hn j (ZFSet.mem_union.mpr (Or.inl hj'))),
      h' y hy (fun j hj' ↦ hn j (ZFSet.mem_union.mpr (Or.inr hj')))⟩⟩

private theorem local_finite {A : Set ZFSet.{0}} (hf : A.Finite)
    {P : ZFSet.{0} → ZFSet.{0} → Prop} (h : ∀ i ∈ A, Local M κ R x (P i)) :
    Local M κ R x (fun y ↦ ∀ i ∈ A, P i y) := by
  induction A, hf using Set.Finite.induction_on with
  | empty => exact ⟨∅, empty_mem M, isFiniteIn_empty, ZFSet.empty_subset _,
      fun _ _ _ _ hi ↦ (Set.notMem_empty _ hi).elim⟩
  | @insert i A _ _ ih =>
    refine ((h i (Set.mem_insert _ _)).and
      (ih fun j hj ↦ h j (Set.mem_insert_of_mem i hj))).mono ?_
    rintro y _ ⟨hi, hA⟩ j (rfl | hj)
    · exact hi
    · exact hA j hj

/-- Every individual test at the centre holds locally. -/
theorem local_match (hk : κ ∈ M) (hi : i ∈ κ) : Local M κ R x (Match M R i x) :=
  ⟨{i}, singleton_mem (trans hk hi), isFiniteIn_insert (trans hk hi) (empty_mem M) isFiniteIn_empty,
    fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hi,
    fun _ _ h ↦ h i (ZFSet.mem_singleton.mpr rfl)⟩

/-- Once the first failed test is fixed, it suffices to know the outcomes of
the finitely many tests up to and including it. -/
theorem local_first (ha : α ∈ M) (he : e ∈ M) (hinj : IsInjection α ZFSet.omega e)
    (hfirst : First M R α e p x n)
    (ht : ∀ j ∈ α, Local M κ R x (fun y ↦ Test M R j p y ↔ Test M R j p x)) :
    Local M κ R x (fun y ↦ First M R α e p y n) := by
  obtain ⟨J, hj, hjf, hjs, hb⟩ := finite_first ha he hinj
    (isLimitOrdinal_omega.2.2 n (hfirst.mem_omega hinj))
  have hnear := local_finite (M := M) (κ := κ) (R := R) (x := x)
    (P := fun j y ↦ Test M R j p y ↔ Test M R j p x)
    ((finite_internal_iff hj).mp hjf) (fun j hj' ↦ ht j (hjs hj'))
  refine hnear.mono fun y _ h ↦ ?_
  obtain ⟨j, hja, hjn, hbad⟩ := hfirst.1
  refine ⟨⟨j, hja, hjn, ?_⟩, fun k hk m hm hkm ↦ ?_⟩
  · have hjJ : j ∈ J := hb j hja (by
      rw [apply_eq_of_mem (isFunction_of_isFunc hinj.1) hjn]
      exact ZFSet.mem_insert _ _)
    exact mt (fun H ↦ (h j hjJ).symm.trans H) hbad
  · have hkJ : k ∈ J := hb k hk (by
      rw [apply_eq_of_mem (isFunction_of_isFunc hinj.1) hkm]
      exact ZFSet.mem_insert_of_mem _ hm)
    exact (h k hkJ).trans (hfirst.2 k hk m hm hkm)

private theorem assigned_congr (ht : Triangular M κ R) (ho : κ.IsOrdinal)
    (hp : p ∈ powersetIn M κ) (hx : x ∈ powersetIn M κ)
    (ha : α ∈ κ) (hag : Agree α p x) (h : Assigned M (powersetIn M κ) R i α e S)
    {y : ZFSet.{0}} (hy : y ∈ powersetIn M κ) : Test M R i p y ↔ Test M R i x y := by
  rw [h p hp y hy, h x hx y hy]
  have hsame : Agree α p y ↔ Agree α x y := forall_congr' fun j ↦
    forall_congr' fun hj ↦ iff_congr (hag j hj) Iff.rfl
  refine or_congr (and_congr hsame Iff.rfl) (and_congr (not_congr hsame)
    (exists_congr fun n ↦ and_congr Iff.rfl (first_congr fun j hj ↦ ?_)))
  exact iff_congr (ht j (ho.mem_trans hj ha) p hp x hx
    (fun k hk ↦ hag k ((ho.mem ha).mem_trans hk hj)) y hy) (hag j hj)

/-- Off the fibre the splitter decides the value of its assigned test. -/
theorem test_first (h : Stages M κ R) (ho : κ.IsOrdinal)
    (hp : p ∈ powersetIn M κ) (hx : x ∈ powersetIn M κ) (ha : α ∈ κ)
    (he : IsInjection α ZFSet.omega e) (hf : First M R α e p x n)
    (hrule : Assigned M (powersetIn M κ) R i α e S) : Test M R i p x ↔ n ∈ S := by
  have hd := h.disagree ho ha hp hx hf
  rw [hrule p hp x hx]
  refine ⟨?_, fun hn ↦ Or.inr ⟨hd, n, hn, hf⟩⟩
  rintro (⟨h', _⟩ | ⟨_, m, hm, hmf⟩)
  · exact (hd h').elim
  · exact (hmf.unique hf (hmf.mem_omega he) (hf.mem_omega he)) ▸ hm

/-- All tests with any fixed centre are locally constant. -/
theorem Stages.local_test (h : Stages M κ R) (hk : κ ∈ M) (ho : κ.IsOrdinal)
    (hp : p ∈ powersetIn M κ) (hx : x ∈ powersetIn M κ) (hi : i ∈ κ) :
    Local M κ R x (fun y ↦ Test M R i p y ↔ Test M R i p x) := by
  induction i using ZFSet.mem_wf.induction with
  | h i ih =>
    rcases h i hi with h₀ | ⟨α, ha, e, he, hinj, S, h₁⟩
    · refine (local_match (R := R) (x := x) hk hi).mono fun y hy hm ↦ ?_
      exact (h₀ p hp y hy).trans ((h₀ x hx y hy).symm.trans
        (hm.trans (h₀ p hp x hx).symm))
    have ha' := ho.mem_trans ha hi
    by_cases hag : Agree α p x
    · refine (local_match (R := R) (x := x) hk hi).mono fun y hy hm ↦ ?_
      have agree := h.agree_test ho hi hx hx (fun _ _ ↦ Iff.rfl)
      have heq {z} (hz : z ∈ powersetIn M κ) :=
        assigned_congr (h.triangular ho) ho hp hx ha' hag h₁ hz
      exact (heq hy).trans (hm.trans (agree.symm.trans (heq hx).symm))
    · obtain ⟨n, _, hfirst⟩ := h.first ho ha' hinj hp hx hag
      have hloc : Local M κ R x (fun y ↦ First M R α e p y n) :=
        local_first (trans hk ha') he hinj hfirst
          (fun j hj ↦ ih j ((ho.mem hi).mem_trans hj ha) (ho.mem_trans hj ha'))
      exact hloc.mono fun _ hy hf ↦ (test_first h ho hp hy ha' hinj hf h₁).trans
        (test_first h ho hp hx ha' hinj hfirst h₁).symm

/-- A finite basic neighbourhood is open, so local predicates hold throughout
an open neighbourhood in the model. -/
theorem Local.exists_open (hl : Local M κ R x P) (h : Stages M κ R)
    (hk : κ ∈ M) (hr : R ∈ M) (ho : κ.IsOrdinal) (hx : x ∈ powersetIn M κ) :
    ∃ U ∈ testTopology M κ R, x ∈ U ∧ ∀ y ∈ U, P y := by
  obtain ⟨J, hj, hjf, hjs, hnear⟩ := hl
  let U := ZFSet.sep (Near M R J x) (powersetIn M κ)
  have hu : U ∈ M := sep_mem_of_definable (P := Near M R J x)
    (((definable_near hr 0 1 2).spec hj).spec ((mem_powersetIn hk).mp hx).1) (powersetIn_mem hk)
  refine ⟨U, (mem_testTopology hk).mpr ⟨hu, ZFSet.sep_subset, ?_⟩,
    ZFSet.mem_sep.mpr ⟨hx, fun i hi ↦ h.agree_test ho (hjs hi) hx hx (fun _ _ ↦ Iff.rfl)⟩,
    fun y hy ↦ hnear y (ZFSet.mem_sep.mp hy).1 (ZFSet.mem_sep.mp hy).2⟩
  intro z hz
  obtain ⟨hzX, hnz⟩ := ZFSet.mem_sep.mp hz
  have hl' : Local M κ R z (fun y ↦ ∀ i ∈ J, Test M R i x y ↔ Test M R i x z) :=
    local_finite (P := fun i y ↦ Test M R i x y ↔ Test M R i x z)
      ((finite_internal_iff hj).mp hjf) (fun _ hi ↦ h.local_test hk ho hx hzX (hjs hi))
  exact hl'.mono fun y hy htest ↦ ZFSet.mem_sep.mpr
    ⟨hy, fun i hi ↦ (htest i hi).trans (hnz i hi)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end

end _Consolidated_001
