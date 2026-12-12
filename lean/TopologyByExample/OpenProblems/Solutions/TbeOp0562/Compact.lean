/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0562.Shells

/-!
# Compactness by a recursive choice of bits

For each point `p` and ordinal `i`, let a binary test of `x` depend on the
centre `p` only through the bits strictly below `i`. A neighbourhood of `p`
requires finitely many tests to return the corresponding bits of `p`.
If an open cover has no finite subcover, choose the bits of `p` in turn so
no such neighbourhood has a finite subcover. At a successor step, the two
possible return values partition every previous neighbourhood. At limits
every finite requirement was handled previously. The entire recursion takes
place in the given transitive model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X R κ J p x F : ZFSet.{0}}

/-- The outcome of the test at index `i` with centre `p`. -/
def Test (M : Set ZFSet.{0}) (R i p x : ZFSet.{0}) : Prop :=
  ∃ D ∈ M, ZFSet.pair i D ∈ R ∧ ZFSet.pair p x ∈ D

/-- The input passes one neighbourhood test. -/
def Match (M : Set ZFSet.{0}) (R i p x : ZFSet.{0}) : Prop := Test M R i p x ↔ i ∈ p

/-- The centre can be changed without affecting a test if its earlier bits agree. -/
def Triangular (M : Set ZFSet.{0}) (κ R : ZFSet.{0}) [TransitiveModel M] : Prop :=
  ∀ i ∈ κ, ∀ p ∈ powersetIn M κ, ∀ q ∈ powersetIn M κ, (∀ j ∈ i, j ∈ p ↔ j ∈ q) →
    ∀ x ∈ powersetIn M κ, Test M R i p x ↔ Test M R i q x

/-- The input passes each test from the specified set of indices. -/
def Near (M : Set ZFSet.{0}) (R J p x : ZFSet.{0}) : Prop :=
  ∀ i ∈ J, Match M R i p x

/-- The sets containing a basic neighbourhood of each of their points. -/
def testTopology (M : Set ZFSet.{0}) [TransitiveModel M] (κ R : ZFSet.{0}) : ZFSet.{0} :=
  let X := powersetIn M κ
  ZFSet.sep (fun U ↦ ∀ p ∈ U, ∃ J ∈ M, IsFiniteIn M J ∧ J ⊆ κ ∧
    ∀ x ∈ X, Near M R J p x → x ∈ U) (powersetIn M X)

/-- The single test condition is definable in the model. -/
theorem definable_match (hr : R ∈ M) (i p x : ℕ) :
    DefinablePred M (fun ρ ↦ Match M R (ρ i) (ρ p) (ρ x)) :=
  ((Delta0Pred.pair_mem_const trans nonempty hr (i + 1) 0).and
    (Delta0Pred.pair_mem trans nonempty (p + 1) (x + 1) 0)).toDefinable.ex.iff
      (Delta0Pred.mem nonempty i p).toDefinable

/-- A family of test conditions is definable in the model. -/
theorem definable_near (hr : R ∈ M) (j p x : ℕ) :
    DefinablePred M (fun ρ ↦ Near M R (ρ j) (ρ p) (ρ x)) :=
  DefinablePred.ball trans j (definable_match hr 0 (p + 1) (x + 1))

/-- Separation gives the entire topology inside the model. -/
theorem testTopology_mem (hk : κ ∈ M) (hr : R ∈ M) : testTopology M κ R ∈ M := by
  unfold testTopology
  dsimp only
  apply sep_mem_of_definable _ (powersetIn_mem (powersetIn_mem hk))
  exact DefinablePred.ball trans 0 (DefinablePred.ex (definable1_isFiniteIn.and
    ((Delta0Pred.ball trans 0 (Delta0Pred.mem_const hk 0)).toDefinable.and
      (DefinablePred.ball_const trans (powersetIn_mem hk)
        ((definable_near hr 1 2 0).imp (Delta0Pred.mem nonempty 0 3).toDefinable)))))

/-- A set is open when it contains a finite basic neighbourhood of each point. -/
theorem mem_testTopology {U : ZFSet.{0}} (hk : κ ∈ M) :
    U ∈ testTopology M κ R ↔ U ∈ M ∧ U ⊆ powersetIn M κ ∧
      ∀ p ∈ U, ∃ J ∈ M, IsFiniteIn M J ∧ J ⊆ κ ∧
        ∀ x ∈ powersetIn M κ, Near M R J p x → x ∈ U := by
  rw [testTopology, ZFSet.mem_sep, mem_powersetIn (powersetIn_mem hk), and_assoc]

/-- Combining finite sets of tests handles intersections of two opens. -/
theorem testTopology_isTopology (hk : κ ∈ M) :
    IsTopologyIn M (powersetIn M κ) (testTopology M κ R) := by
  refine ⟨(mem_testTopology hk).mpr ⟨powersetIn_mem hk, fun _ h ↦ h,
    fun _ _ ↦ ⟨∅, empty_mem M, isFiniteIn_empty, ZFSet.empty_subset _, fun _ hx _ ↦ hx⟩⟩,
    fun _ h ↦ ((mem_testTopology hk).mp h).2.1, ?_, ?_⟩
  · intro U hu V hv
    obtain ⟨huM, hus, hU⟩ := (mem_testTopology hk).mp hu
    obtain ⟨hvM, _, hV⟩ := (mem_testTopology hk).mp hv
    refine ⟨V ∩ U, (mem_testTopology hk).mpr ⟨inter_mem hvM huM, fun _ h ↦
      hus (ZFSet.mem_inter.mp h).2, ?_⟩, fun _ _ ↦ ZFSet.mem_inter⟩
    intro p hp
    obtain ⟨J, hj, hjf, hjs, hjU⟩ := hU p (ZFSet.mem_inter.mp hp).2
    obtain ⟨K, hk', hkf, hks, hkV⟩ := hV p (ZFSet.mem_inter.mp hp).1
    exact ⟨J ∪ K, union_mem hj hk', isFiniteIn_union hj hk' hjf hkf,
      fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h' ↦ hjs h') (fun h' ↦ hks h'),
      fun x hx h ↦ ZFSet.mem_inter.mpr
        ⟨hkV x hx (fun i hi ↦ h i (ZFSet.mem_union.mpr (Or.inr hi))),
        hjU x hx (fun i hi ↦ h i (ZFSet.mem_union.mpr (Or.inl hi)))⟩⟩
  · intro F hf hs
    refine ⟨ZFSet.sUnion F, (mem_testTopology hk).mpr ⟨sUnion_mem hf, ?_, ?_⟩,
      fun _ _ ↦ ZFSet.mem_sUnion⟩
    · intro x hx
      obtain ⟨U, hu, hxU⟩ := ZFSet.mem_sUnion.mp hx
      exact ((mem_testTopology hk).mp (hs hu)).2.1 hxU
    · intro p hp
      obtain ⟨U, hu, hpU⟩ := ZFSet.mem_sUnion.mp hp
      obtain ⟨J, hj, hjf, hjs, hjU⟩ := ((mem_testTopology hk).mp (hs hu)).2.2 p hpU
      exact ⟨J, hj, hjf, hjs, fun x hx h ↦ ZFSet.mem_sUnion.mpr ⟨U, hu, hjU x hx h⟩⟩

/-- Every basic neighbourhood determined by the bits through `i` escapes
every finite part of the cover. -/
private def Good (M : Set ZFSet.{0}) (X R F i p : ZFSet.{0}) : Prop :=
  ∀ J ∈ M, IsFiniteIn M J → (∀ j ∈ J, j ∈ i ∨ j = i) →
    ∀ G ∈ M, IsFiniteIn M G → G ⊆ F →
      ∃ x ∈ X, Near M R J p x ∧ ∀ U ∈ G, x ∉ U

private def Step (M : Set ZFSet.{0}) (X R F i f p : ZFSet.{0}) : Prop :=
  (∀ j ∈ i, j ∈ p ↔ ∃ y ∈ X, ZFSet.pair j y ∈ f ∧ j ∈ y) ∧ Good M X R F i p

private theorem step_definable (hx : X ∈ M) (hr : R ∈ M) (hf : F ∈ M) :
    Definable3 M (Step M X R F) :=
  (Delta0Pred.ball trans 0 ((Delta0Pred.mem nonempty 0 3).iff
    (Delta0Pred.bex_const trans hx ((Delta0Pred.pair_mem trans nonempty 1 0 3).and
      (Delta0Pred.mem nonempty 1 0))))).toDefinable.and
    (DefinablePred.all (definable1_isFiniteIn.imp
      ((Delta0Pred.ball trans 0 ((Delta0Pred.mem nonempty 0 2).or
        (Delta0Pred.eq nonempty 0 2))).toDefinable.imp
        (DefinablePred.all (definable1_isFiniteIn.imp
          ((Delta0Pred.ball trans 0 (Delta0Pred.mem_const hf 0)).toDefinable.imp
            (DefinablePred.bex_const trans hx ((definable_near hr 2 5 0).and
              (Delta0Pred.ball trans 1 (Delta0Pred.mem nonempty 1 0).not).toDefinable))))))))

private def diagonal (X i f : ZFSet.{0}) :=
  ZFSet.sep (fun j ↦ ∃ y ∈ X, ZFSet.pair j y ∈ f ∧ j ∈ y) i

variable {i f : ZFSet.{0}}

private theorem diagonal_mem (hx : X ∈ M) (hi : i ∈ M) (hf : f ∈ M) :
    diagonal X i f ∈ M := by
  apply sep_mem_of_definable _ hi
  exact (Delta0Pred.bex_const trans hx ((Delta0Pred.pair_mem_const trans nonempty hf 1 0).and
    (Delta0Pred.mem nonempty 1 0))).toDefinable

private theorem mem_diagonal (h : ZFSet.IsFunc i X f) {j : ZFSet.{0}} (hj : j ∈ i) :
    j ∈ diagonal X i f ↔ j ∈ apply f j := by
  rw [diagonal, ZFSet.mem_sep, and_iff_right hj]
  constructor
  · rintro ⟨y, _, hjy, hy⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc h) hjy]
  · intro hy
    exact ⟨_, apply_mem_codomain h hj,
      pair_apply_mem (isFunction_of_isFunc h) ((dom_eq_of_isFunc h).symm ▸ hj), hy⟩

private theorem avoid_previous (ht : Triangular M κ R)
    (hi : i ⊆ κ) (hio : i.IsOrdinal)
    (hbad : ¬ FiniteSubcoverIn M (powersetIn M κ) F)
    (hf : ZFSet.IsFunc i (powersetIn M κ) f)
    (hstep : ∀ j ∈ i, Step M (powersetIn M κ) R F j (restrict f j) (apply f j))
    (hp : p ∈ powersetIn M κ)
    (hbit : ∀ j ∈ i, j ∈ p ↔ j ∈ apply f j)
    (hj : J ∈ M) (hjf : IsFiniteIn M J) (hjs : J ⊆ i)
    {G : ZFSet.{0}} (hg : G ∈ M) (hgf : IsFiniteIn M G) (hgs : G ⊆ F) :
    ∃ x ∈ powersetIn M κ, Near M R J p x ∧ ∀ U ∈ G, x ∉ U := by
  rcases ZFSet.eq_empty_or_nonempty J with rfl | hne
  · by_contra! h
    exact hbad ⟨G, hg, hgs, fun x hx ↦ h x hx (fun j hj ↦ (ZFSet.notMem_empty j hj).elim),
      (isFiniteIn_iff_exists_hasInjectionIn_omega hg).mp hgf⟩
  obtain ⟨a, ha, hmax⟩ := Set.Finite.exists_maximalFor ZFSet.rank J.toSet
    ((finite_internal_iff hj).mp hjf) hne
  have hbound : ∀ j ∈ J, j ∈ a ∨ j = a := by
    intro j hj'
    rcases (hio.mem (hjs hj')).mem_trichotomous (hio.mem (hjs ha)) with h | h | h
    · exact Or.inl h
    · exact Or.inr h
    · have hlt := ZFSet.rank_lt_of_mem h
      exact (hlt.not_ge (hmax hj' hlt.le)).elim
  obtain ⟨hcoh, hgood⟩ := hstep a (hjs ha)
  obtain ⟨x, hx, hnear, hmiss⟩ := hgood J hj hjf hbound G hg hgf hgs
  have he : ∀ j, j ∈ a ∨ j = a → (j ∈ p ↔ j ∈ apply f a) := by
    rintro j (hja | rfl)
    · rw [hcoh j hja, hbit j (hio.mem_trans hja (hjs ha))]
      exact ⟨fun h ↦ ⟨_, apply_mem_codomain hf (hio.mem_trans hja (hjs ha)),
        pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hf)
          ((dom_eq_of_isFunc hf).symm ▸ hio.mem_trans hja (hjs ha)), hja⟩, h⟩,
        fun ⟨y, _, hjy, hy⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc hf)
          (pair_mem_restrict.mp hjy).1).symm ▸ hy⟩
    · exact hbit _ (hjs ha)
  refine ⟨x, hx, fun j hj' ↦ ?_, hmiss⟩
  have hb := hbound j hj'
  have eqn : ∀ k ∈ j, k ∈ p ↔ k ∈ apply f a := by
    intro k hk'
    exact he k (Or.inl (hb.elim (fun h ↦ (hio.mem (hjs ha)).mem_trans hk' h)
      (fun h ↦ h ▸ hk')))
  exact (ht j (hi (hjs hj')) p hp _ (apply_mem_codomain hf (hjs ha)) eqn x hx).trans
    ((hnear j hj').trans (he j hb).symm)

private theorem choose_bit (hk : κ ∈ M) (ho : κ.IsOrdinal) (ht : Triangular M κ R)
    (hi : i ∈ κ) (hbad : ¬ FiniteSubcoverIn M (powersetIn M κ) F)
    (hf : f ∈ M) (hfun : ZFSet.IsFunc i (powersetIn M κ) f)
    (hstep : ∀ j ∈ i, Step M (powersetIn M κ) R F j (restrict f j) (apply f j)) :
    ∃ p ∈ powersetIn M κ, Step M (powersetIn M κ) R F i f p := by
  let X := powersetIn M κ
  let p := diagonal X i f
  let q := insert i p
  have hpm := diagonal_mem (powersetIn_mem hk) (trans hk hi) hf
  have hps : p ⊆ i := ZFSet.sep_subset
  have hp : p ∈ X := (mem_powersetIn hk).mpr ⟨hpm, hps.trans (ho.isTransitive _ hi)⟩
  have hq : q ∈ X := (mem_powersetIn hk).mpr ⟨insert_mem (trans hk hi) hpm,
    fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (fun he ↦ he ▸ hi)
      (fun h' ↦ ho.mem_trans (hps h') hi)⟩
  have he : ∀ j ∈ i, j ∈ p ↔ j ∈ q := by
    intro j hj
    exact ⟨ZFSet.mem_insert_of_mem _, fun h ↦ (ZFSet.mem_insert_iff.mp h).resolve_left
      fun hji ↦ ZFSet.mem_irrefl i (hji ▸ hj)⟩
  by_cases h₀ : Good M X R F i p
  · exact ⟨p, hp, fun _ hj ↦ ZFSet.mem_sep.trans (and_iff_right hj), h₀⟩
  refine ⟨q, hq, fun j hj ↦ (he j hj).symm.trans (ZFSet.mem_sep.trans (and_iff_right hj)), ?_⟩
  by_contra h₁
  simp only [Good] at h₀ h₁
  push Not at h₀ h₁
  obtain ⟨J, hj, hjf, hjs, G, hg, hgf, hgs, hjg⟩ := h₀
  obtain ⟨K, hk', hkf, hks, H, hh, hhf, hhs, hkh⟩ := h₁
  have hiM := trans hk hi
  have hboth := union_mem hj hk'
  have hfin := isFiniteIn_of_subset (inter_mem hboth hiM) hboth
    (fun _ h ↦ (ZFSet.mem_inter.mp h).1) (isFiniteIn_union hj hk' hjf hkf)
  obtain ⟨x, hx, hn, hm⟩ := avoid_previous ht (ho.isTransitive _ hi) (ho.mem hi) hbad
    hfun hstep hp (fun _ hj ↦ mem_diagonal hfun hj) (inter_mem hboth hiM) hfin
    (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (union_mem hg hh) (isFiniteIn_union hg hh hgf hhf)
    (fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h' ↦ hgs h') (fun h' ↦ hhs h'))
  by_cases htest : Test M R i p x
  · have hnear : Near M R K q x := by
      intro j hj'
      rcases hks j hj' with hji | rfl
      · have eqn := ht j (ho.mem_trans hji hi) p hp q hq
          (fun _ h ↦ he _ ((ho.mem hi).mem_trans h hji)) x hx
        exact eqn.symm.trans ((hn j (ZFSet.mem_inter.mpr
          ⟨ZFSet.mem_union.mpr (Or.inr hj'), hji⟩)).trans (he j hji))
      · exact iff_of_true ((ht _ hi p hp q hq he x hx).mp htest) (ZFSet.mem_insert _ _)
    obtain ⟨U, hu, hU⟩ := hkh x hx hnear
    exact hm U (ZFSet.mem_union.mpr (Or.inr hu)) hU
  · have hnear : Near M R J p x := by
      intro j hj'
      rcases hjs j hj' with hji | rfl
      · exact hn j (ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (Or.inl hj'), hji⟩)
      · exact iff_of_false htest (fun h ↦ ZFSet.mem_irrefl _ (hps h))
    obtain ⟨U, hu, hU⟩ := hjg x hx hnear
    exact hm U (ZFSet.mem_union.mpr (Or.inl hu)) hU

/-- Compactness is a consequence of the triangular dependence alone. -/
theorem Triangular.compact (ht : Triangular M κ R) (hk : κ ∈ M)
    (ho : κ.IsOrdinal) (hr : R ∈ M) :
    CompactIn M (powersetIn M κ) (testTopology M κ R) false := by
  rintro F hf ⟨hs, hcov⟩
  change FiniteSubcoverIn M (powersetIn M κ) F
  by_contra hbad
  have hx := powersetIn_mem hk
  have he : (∅ : ZFSet.{0}) ∈ powersetIn M κ :=
    (mem_powersetIn hk).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  obtain ⟨f, hf', hstep⟩ := exists_ord_seq_of_step hk ho hx he (step_definable hx hr hf)
    (fun _ hi _ hf' hfun ↦ choose_bit hk ho ht hi hbad hf' hfun)
  obtain ⟨hfM, hfun⟩ := (mem_funsIn hk hx).mp hf'
  let p := diagonal (powersetIn M κ) κ f
  have hp : p ∈ powersetIn M κ :=
    (mem_powersetIn hk).mpr ⟨diagonal_mem hx hk hfM, ZFSet.sep_subset⟩
  obtain ⟨U, hu, hpu⟩ := hcov p hp
  obtain ⟨J, hj, hjf, hjs, hn⟩ := ((mem_testTopology hk).mp (hs hu)).2.2 p hpu
  have huM := trans hf hu
  have hfin : IsFiniteIn M {U} := isFiniteIn_insert huM (empty_mem M) isFiniteIn_empty
  obtain ⟨x, hx', hnear, hmiss⟩ := avoid_previous ht (fun _ h ↦ h) ho hbad hfun hstep hp
    (fun _ hi ↦ mem_diagonal hfun hi) hj hjf hjs (singleton_mem huM) hfin
    (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hu)
  exact hmiss U (ZFSet.mem_singleton.mpr rfl) (hn x hx' hnear)

end TopologyByExample.OpenProblems.Solutions.TbeOp0562
