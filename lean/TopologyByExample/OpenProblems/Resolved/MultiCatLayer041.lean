/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
public import TopologyByExample.Forcing.Layer012
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer040

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer041`

DAG-level domain-clustered bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0562/Compact.lean
section _Consolidated_001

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
  obtain ⟨hfM, hfun⟩ := (TransitiveModel.mem_funsIn hk hx).mp hf'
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

end

end _Consolidated_001

-- Source: TbeOp0562/Enumeration.lean
section _Consolidated_002

/-!
# Enumerating all predecessors at countable stages

Choose an injection of each countable ordinal into the natural numbers, simultaneously
within the transitive model. Restricting one of these injections to the inverse
image of a natural number gives a certificate of internal finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel PerfectNormal

variable {M : Set ZFSet.{0}} [TransitiveModel M]

/-- The choice of an injection at each countable stage can be made in the model. -/
theorem exists_enum : ∃ E ∈ M, ∀ α ∈ aleph1In M, ∃ e ∈ M,
    ZFSet.pair α e ∈ E ∧ IsInjection α ZFSet.omega e ∧ ∀ e', ZFSet.pair α e' ∈ E → e' = e := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hk := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hw := omega_mem (M := M)
  have hp := prod_mem hk hw
  let A := powersetIn M ((aleph1In M).prod ZFSet.omega)
  have hA : A ∈ M := powersetIn_mem hp
  have h0 : ∅ ∈ A := (mem_powersetIn hp).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
  have hd : Definable3 M (fun α _ e ↦ IsInjection α ZFSet.omega e) := by
    apply Delta0Pred.toDefinable
    refine (Delta0Pred.bex_const ht (singleton_mem hw)
      (Delta0Pred.isInjection ht hn 1 0 3)).of_iff ?_
    intro ρ _
    change (∃ y ∈ ({ZFSet.omega} : ZFSet), IsInjection (ρ 0) y (ρ 2)) ↔ _
    simp
  obtain ⟨E, hE, hsteps⟩ := exists_ord_seq_of_step hk ho hA h0 hd (by
    intro α hα _ _ _ _
    obtain ⟨e, he, hi⟩ := isCountableIn_of_mem_aleph1In hα
    refine ⟨e, (mem_powersetIn hp).mpr ⟨he, ?_⟩, hi⟩
    intro p hp'
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hp')
    exact ZFSet.pair_mem_prod.mpr ⟨ho.isTransitive _ hα hx, hy⟩)
  obtain ⟨hEM, hf⟩ := (TransitiveModel.mem_funsIn hk hA).mp hE
  have h := isFunction_of_isFunc hf
  refine ⟨E, hEM, fun α hα ↦ ⟨apply E α, ht hA (apply_mem_codomain hf hα),
    pair_apply_mem h ?_, hsteps α hα, fun _ hp' ↦ (apply_eq_of_mem h hp').symm⟩⟩
  rwa [dom_eq_of_isFunc hf]

/-- Only an internally finite set of indices gets a number below the given bound. -/
theorem finite_first {α e N : ZFSet.{0}} (ha : α ∈ M) (he : e ∈ M)
    (hi : IsInjection α ZFSet.omega e) (hn : N ∈ ZFSet.omega) :
    ∃ J ∈ M, IsFiniteIn M J ∧ J ⊆ α ∧ ∀ i ∈ α, apply e i ∈ N → i ∈ J := by
  let J := ZFSet.sep (fun x ↦ ∃ y ∈ N, ZFSet.pair x y ∈ e) α
  have ht := trans (M := M)
  have hj : J ∈ M := sep_mem_of_definable
    (P := fun x ↦ ∃ y ∈ N, ZFSet.pair x y ∈ e) (Delta0Pred.bex_const ht (ht omega_mem hn)
    (Delta0Pred.pair_mem_const ht nonempty he 1 0)).toDefinable ha
  have hs : J ⊆ α := fun _ hx ↦ (ZFSet.mem_sep.mp hx).1
  refine ⟨J, hj, ?_, hs, fun i hi' hb ↦ ZFSet.mem_sep.mpr ⟨hi', apply e i, hb,
    pair_apply_mem (isFunction_of_isFunc hi.1) (by rwa [dom_eq_of_isFunc hi.1])⟩⟩
  refine (isFiniteIn_iff_exists_hasInjectionIn_omega hj).mpr
    ⟨N, hn, restrict e J, restrict_mem he hj, ⟨?_, ?_⟩, ?_⟩
  · intro p hp
    obtain ⟨hp', i, h, y, rfl⟩ := mem_restrict.mp hp
    obtain ⟨z, hz, hpair⟩ := (ZFSet.mem_sep.mp h).2
    rw [← apply_eq_of_mem (isFunction_of_isFunc hi.1) hp',
      apply_eq_of_mem (isFunction_of_isFunc hi.1) hpair]
    exact ZFSet.pair_mem_prod.mpr ⟨h, hz⟩
  · intro i h
    obtain ⟨y, hy, hu⟩ := hi.1.2 i (hs h)
    exact ⟨y, pair_mem_restrict.mpr ⟨hy, h⟩, fun z hz ↦ hu z (pair_mem_restrict.mp hz).1⟩
  · intro x hx y hy z _ hxz hyz
    have hxz' := (pair_mem_restrict.mp hxz).1
    exact hi.2 x (hs hx) y (hs hy) z (ZFSet.pair_mem_prod.mp (hi.1.1 hxz')).2
      hxz' (pair_mem_restrict.mp hyz).1

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end

end _Consolidated_002

-- Source: TbeOp0562/Schedule.lean
section _Consolidated_003

/-!
# Scheduling each splitting requirement after the stage it concerns

Inside the model inject triples of a stage, a splitting set and a dummy index
into the first uncountable ordinal. Fixing the first two components still gives
an unbounded set of stages. The copies of a label at stage zero leave
uncountably many coordinates available for clopen tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0562

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {A κ a j : ZFSet.{0}}

private def fibre (j A κ a : ZFSet.{0}) :=
  ZFSet.pairSep (fun d b ↦ ∃ w ∈ A.prod κ, w = ZFSet.pair a d ∧ ZFSet.pair w b ∈ j) κ κ

private theorem fibre_mem (ha : a ∈ A) (hA : A ∈ M) (hk : κ ∈ M) (hj : j ∈ M) :
    fibre j A κ a ∈ M := by
  apply pairSep_mem _ hk hk
  have t := trans (M := M)
  have n := nonempty (M := M)
  have eq : ∀ d b, (∃ w ∈ A.prod κ, w = ZFSet.pair a d ∧ ZFSet.pair w b ∈ j) ↔
      ∃ w ∈ A.prod κ, ∃ x ∈ A, x = a ∧ w = ZFSet.pair x d ∧ ZFSet.pair w b ∈ j :=
    fun _ _ ↦ ⟨by rintro ⟨w, hw, h, e⟩; exact ⟨w, hw, a, ha, rfl, h, e⟩,
      by rintro ⟨w, hw, x, _, rfl, h, e⟩; exact ⟨w, hw, h, e⟩⟩
  simp_rw [eq]
  exact (Delta0Pred.bex_const t (prod_mem hA hk) (Delta0Pred.bex_const t hA
    ((Delta0Pred.eq_const (t hA ha) 0).and ((Delta0Pred.isPair t n 0 2 1).and
      (Delta0Pred.pair_mem_const t n hj 1 3))))).toDefinable

private theorem mem_fibre {b d : ZFSet.{0}} (ha : a ∈ A) :
    ZFSet.pair d b ∈ fibre j A κ a ↔
      d ∈ κ ∧ b ∈ κ ∧ ZFSet.pair (ZFSet.pair a d) b ∈ j := by
  rw [fibre, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨x, hx, y, hy, e, w, _, rfl, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨hx, hy, h⟩
  · rintro ⟨hd, hb, h⟩
    exact ⟨d, hd, b, hb, rfl, _, ZFSet.pair_mem_prod.mpr ⟨ha, hd⟩, rfl, h⟩

private theorem column (ha : a ∈ A) (hA : A ∈ M) (hj : j ∈ M)
    (hi : IsInjection (A.prod (aleph1In M)) (aleph1In M) j) :
    ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧
      ∀ b ∈ I, ∃ d ∈ aleph1In M, ZFSet.pair (ZFSet.pair a d) b ∈ j := by
  let κ := aleph1In M
  have hk : κ ∈ M := aleph1In_mem
  let F := fibre j A κ a
  have hf : F ∈ M := fibre_mem ha hA hk hj
  have sub : ran F ⊆ κ := by
    intro b hb
    obtain ⟨d, hd⟩ := mem_ran.mp hb
    exact ((mem_fibre ha).mp hd).2.1
  refine ⟨ran F, ran_mem hf, sub, ?_, ?_⟩
  · intro h
    apply not_isCountableIn_aleph1In (M := M)
    apply isCountableIn_of_hasInjectionIn hk (ran_mem hf) _ h
    refine ⟨F, hf, ⟨?_, ?_⟩, ?_⟩
    · intro p hp
      obtain ⟨d, hd, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hd, mem_ran.mpr ⟨_, hp⟩⟩
    · intro d hd
      obtain ⟨b, hb, hu⟩ := hi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨ha, hd⟩)
      have hb' := (ZFSet.pair_mem_prod.mp (hi.1.1 hb)).2
      exact ⟨b, (mem_fibre ha).mpr ⟨hd, hb', hb⟩, fun y hy ↦ hu _ ((mem_fibre ha).mp hy).2.2⟩
    · intro d hd e he b hb h₁ h₂
      exact (ZFSet.pair_inj.mp (hi.2 _ (ZFSet.pair_mem_prod.mpr ⟨ha, hd⟩)
        _ (ZFSet.pair_mem_prod.mpr ⟨ha, he⟩) _ (sub hb)
        ((mem_fibre ha).mp h₁).2.2 ((mem_fibre ha).mp h₂).2.2)).2
  · intro b hb
    obtain ⟨d, hd⟩ := mem_ran.mp hb
    exact ⟨d, ((mem_fibre ha).mp hd).1, ((mem_fibre ha).mp hd).2.2⟩

/-- Internally schedule all small splitting requirements, with uncountably
many stages either unassigned or using the empty initial segment. -/
theorem exists_schedule {𝒮 : ZFSet.{0}} (hs : 𝒮 ∈ M) (hi : HasInjectionIn M 𝒮 (aleph1In M)) :
    ∃ L ∈ M, (∀ β ∈ aleph1In M, ∀ α ∈ β, ∀ S ∈ 𝒮, ∀ γ ∈ β, ∀ T ∈ 𝒮,
      ZFSet.pair β (ZFSet.pair α S) ∈ L → ZFSet.pair β (ZFSet.pair γ T) ∈ L → α = γ ∧ S = T) ∧
    (∀ α ∈ aleph1In M, ∀ S ∈ 𝒮, ∃ β ∈ aleph1In M, α ∈ β ∧
      ZFSet.pair β (ZFSet.pair α S) ∈ L) ∧
    ∃ I ∈ M, I ⊆ aleph1In M ∧ ¬ IsCountableIn M I ∧
      ∀ β ∈ I, ∀ α ∈ β, ∀ S ∈ 𝒮, ZFSet.pair β (ZFSet.pair α S) ∈ L → α = ∅ := by
  let κ := aleph1In M
  have hk : κ ∈ M := aleph1In_mem
  have ho : κ.IsOrdinal := isOrdinal_aleph1In
  by_cases h : ∃ S, S ∈ 𝒮
  case neg =>
    exact ⟨∅, empty_mem M, fun _ _ _ _ S hS ↦ (h ⟨S, hS⟩).elim,
      fun _ _ S hS ↦ (h ⟨S, hS⟩).elim, κ, hk, fun _ h ↦ h,
      not_isCountableIn_aleph1In, fun _ _ _ _ S hS ↦ (h ⟨S, hS⟩).elim⟩
  obtain ⟨S₀, h₀⟩ := h
  let A := κ.prod 𝒮
  have hA : A ∈ M := prod_mem hk hs
  have hprod := hasInjectionIn_card_prod_self hk isCardinalIn_aleph1In omega_subset_aleph1In
  have hAK : HasInjectionIn M A κ := hasInjectionIn_trans hA (prod_mem hk hk) hk
    (hasInjectionIn_prod_map hk hs hk hk (hasInjectionIn_refl hk) hi) hprod
  have hp := prod_mem hA hk
  obtain ⟨f, hf, hin⟩ := hasInjectionIn_trans hp (prod_mem hk hk) hk
    (hasInjectionIn_prod_map hA hk hk hk hAK (hasInjectionIn_refl hk)) hprod
  let L := ZFSet.pairSep (fun b a ↦ ∃ w ∈ A.prod κ, ∃ d ∈ κ,
    w = ZFSet.pair a d ∧ ZFSet.pair w b ∈ f) κ A
  have hL : L ∈ M := by
    apply pairSep_mem _ hk hA
    exact (Delta0Pred.bex_const trans hp (Delta0Pred.bex_const trans hk
      ((Delta0Pred.isPair trans nonempty 3 0 1).and
       (Delta0Pred.pair_mem_const trans nonempty hf 1 2)))).toDefinable
  have get {b a} (h : ZFSet.pair b a ∈ L) :
      ∃ w ∈ A.prod κ, ∃ d, w = ZFSet.pair a d ∧ ZFSet.pair w b ∈ f := by
    obtain ⟨b', _, a', _, e, w, hw, d, _, hwd, hfw⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨w, hw, d, hwd, hfw⟩
  refine ⟨L, hL, ?_, ?_, ?_⟩
  · intro b hb a _ S _ c _ T _ h1 h2
    obtain ⟨u, hu, d, rfl, hdu⟩ := get h1
    obtain ⟨v, hv, e, rfl, hev⟩ := get h2
    exact ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hin.2 _ hu _ hv b hb hdu hev)).1
  · intro a ha S hS
    have hap : ZFSet.pair a S ∈ A := ZFSet.pair_mem_prod.mpr ⟨ha, hS⟩
    obtain ⟨I, hI, hsub, huc, mem⟩ := column hap hA hf hin
    have hsucc := isLimitOrdinal_aleph1In.2.2 a ha
    have large : ¬ I ⊆ insert a a := fun hle ↦ huc (isCountableIn_of_subset hI
      (trans hk hsucc) hle (isCountableIn_of_mem_aleph1In hsucc))
    obtain ⟨b, hb, hba⟩ := Set.not_subset.mp (show ¬ I.toSet ⊆ (insert a a).toSet from large)
    have hab : a ∈ b := by
      rcases (ho.mem ha).mem_trichotomous (ho.mem (hsub hb)) with e | e | e
      · exact e
      · exact (hba (ZFSet.mem_insert_iff.mpr (.inl e.symm))).elim
      · exact (hba (ZFSet.mem_insert_of_mem _ e)).elim
    obtain ⟨d, hd, hd'⟩ := mem b hb
    exact ⟨b, hsub hb, hab, ZFSet.mem_pairSep.mpr ⟨b, hsub hb, _, hap, rfl,
      _, ZFSet.pair_mem_prod.mpr ⟨hap, hd⟩, d, hd, rfl, hd'⟩⟩
  · have ze : (∅ : ZFSet) ∈ κ := omega_subset_aleph1In (zfNat_mem_omega 0)
    have hz : ZFSet.pair ∅ S₀ ∈ A := ZFSet.pair_mem_prod.mpr ⟨ze, h₀⟩
    obtain ⟨I, hI, hsub, huc, mem⟩ := column hz hA hf hin
    refine ⟨I, hI, hsub, huc, fun b hb a _ S _ H ↦ ?_⟩
    obtain ⟨d, hd, hd'⟩ := mem b hb
    obtain ⟨w, hw, e, rfl, he⟩ := get H
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (hin.2 _ hw _
      (ZFSet.pair_mem_prod.mpr ⟨hz, hd⟩) _ (hsub hb) he hd')).1).1

end TopologyByExample.OpenProblems.Solutions.TbeOp0562

end

end _Consolidated_003

-- Source: TbeOp2253.lean
section _Consolidated_004

/-!
# TBE-OP-2253: the countable power of Johnstone's dcpo is `C_σ`-determined

Problem 9 of Zhao's list (*Directed complete posets determined by Scott closed set lattices and
related work*, Questions and Answers in General Topology 40(2) (2022), 91–106) asks whether the
countable power `J^ℕ` of Johnstone's non-sober dcpo `J = ℕ × (ℕ ∪ {∞})`, ordered by
`(m, n) ≤ (m', n')` iff `m = m'` and `n ≤ n'`, or `n' = ∞` and `n ≤ m'`, is `C_σ`-determined.
Chen and He answer it positively (*Cσ-unique dcpos: intrinsic characterizations and
counterexamples*, arXiv:2609.40191, preprint, Theorem 4.7, for every power `J^I`); both were read
directly. `proved` proves `ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined`.

The proof (`TbeOp2253.Reconstruct`, `TbeOp2253.Johnstone`, `TbeOp2253.Power`) follows the
structure of Chen–He's Theorems 4.3, 4.6 and 4.7, with our own streamlining: generators with
finite principal ideals instead of generators with `C_σ`-unique (quasicontinuous) principal
ideals, and a direct order-theoretic argument for the step that uses local domination. The
results of Ho, Goubault-Larrecq, Jung and Xi that Chen–He quote (their Proposition 4.1) were not
read; the parts we need are proved here. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221
open TopologyByExample.OpenProblems.Solutions.TbeOp4380

/-! ### Invariance of `C_σ`-determinacy under order isomorphisms -/

section Invariance

variable {P P' : Type} [PartialOrder P] [PartialOrder P']

/-- Images of Scott-closed sets under order isomorphisms are Scott-closed. -/
theorem ScottClosed.image_orderIso (φ : P ≃o P') {F : Set P} (hF : ScottClosed F) :
    ScottClosed (φ '' F) := by
  refine ⟨fun a b hba ha ↦ ?_, fun d hd hne hdir a ha ↦ ?_⟩
  · obtain ⟨x, hx, rfl⟩ := ha
    refine ⟨φ.symm b, hF.1 ?_ hx, φ.apply_symm_apply b⟩
    rwa [← φ.le_iff_le, φ.apply_symm_apply]
  · have hd' : φ.symm '' d ⊆ F := by
      rintro _ ⟨y, hy, rfl⟩
      obtain ⟨x, hx, rfl⟩ := hd hy
      rwa [φ.symm_apply_apply]
    have hmem := hF.2 hd' (hne.image _)
      (directedOn_image_of_monotone φ.symm.monotone hdir) ((φ.symm.isLUB_image').2 ha)
    exact ⟨_, hmem, φ.apply_symm_apply a⟩

/-- An order isomorphism induces an order isomorphism of Scott-closed-set lattices. -/
def clMap (φ : P ≃o P') : Cl P ≃o Cl P' where
  toFun F := Cl.mk (φ '' F.val) (ScottClosed.image_orderIso φ F.scottClosed)
  invFun G := Cl.mk (φ.symm '' G.val) (ScottClosed.image_orderIso φ.symm G.scottClosed)
  left_inv F := Subtype.ext (φ.toEquiv.symm_image_image F.val)
  right_inv G := Subtype.ext (φ.toEquiv.image_symm_image G.val)
  map_rel_iff' := image_subset_image_iff φ.injective

/-- **`C_σ`-determinacy is invariant under order isomorphisms.** -/
theorem isCSigmaDetermined_of_orderIso (φ : P ≃o P') (h : IsCSigmaDetermined P) :
    IsCSigmaDetermined P' := by
  refine ⟨fun D hne hdir ↦ ?_, fun Q _ hQ ⟨e, he⟩ ↦ ?_⟩
  · have hdir' : DirectedOn (· ≤ ·) D := hdir
    obtain ⟨s, hs1, hs2⟩ := h.1 (φ.symm '' D) (hne.image _) fun x hx y hy ↦
      directedOn_image_of_monotone φ.symm.monotone hdir' x hx y hy
    have hs : IsLUB (φ.symm '' D) s := ⟨fun x hx ↦ hs1 x hx, fun u hu ↦ hs2 u hu⟩
    have hs' : IsLUB D (φ s) := by
      have := φ.symm.isLUB_image.1 hs
      rwa [OrderIso.symm_symm] at this
    exact ⟨φ s, fun x hx ↦ hs'.1 hx, fun u hu ↦ hs'.2 hu⟩
  · obtain ⟨g, hg⟩ := h.2 Q hQ ⟨(clMap φ).toEquiv.trans e, fun F₁ F₂ ↦ by
      change F₁ ≤ F₂ ↔ e (clMap φ F₁) ≤ e (clMap φ F₂)
      rw [← (clMap φ).le_iff_le]
      exact he _ _⟩
    refine ⟨φ.symm.toEquiv.trans g, fun x y ↦ ?_⟩
    change x ≤ y ↔ g (φ.symm x) ≤ g (φ.symm y)
    rw [← hg, φ.symm.le_iff_le]

end Invariance

/-! ### Johnstone's order on `ℕ × Option ℕ` -/

/-- The identification of `ℕ × Option ℕ` with `JPt`. -/
def toJPt : JohnstoneCarrier ≃ JPt where
  toFun a := match a.2 with
    | some n => JPt.fin a.1 n
    | none => JPt.inf a.1
  invFun x := match x with
    | JPt.fin m n => (m, some n)
    | JPt.inf m => (m, none)
  left_inv a := by rcases a with ⟨m, _ | n⟩ <;> rfl
  right_inv x := by cases x <;> rfl

/-- The catalogue's `johnstoneLe` is the order of `JPt`. -/
theorem johnstoneLe_iff (a b : JohnstoneCarrier) : johnstoneLe a b ↔ toJPt a ≤ toJPt b := by
  rcases a with ⟨m, _ | n⟩ <;> rcases b with ⟨m', _ | n'⟩ <;> exact Iff.rfl

/-- **TBE-OP-2253 (Chen–He, Theorem 4.7, `I = ℕ`).** The countable power of Johnstone's dcpo is
`C_σ`-determined. -/
theorem proved : ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined := by
  intro J _ e he
  let ψ : J ≃o JPt := ⟨e.trans toJPt, fun {a b} ↦ by
    change toJPt (e a) ≤ toJPt (e b) ↔ a ≤ b
    rw [he, johnstoneLe_iff]⟩
  let Ψ : (ℕ → J) ≃o (ℕ → JPt) := ⟨Equiv.piCongrRight fun _ ↦ ψ.toEquiv, fun {f g} ↦ by
    change (fun i ↦ ψ (f i)) ≤ (fun i ↦ ψ (g i)) ↔ f ≤ g
    simp only [Pi.le_def, ψ.le_iff_le]⟩
  exact isCSigmaDetermined_of_orderIso Ψ.symm isCSigmaDetermined_jPow

end TopologyByExample.OpenProblems.Solutions.TbeOp2253

end

end _Consolidated_004
