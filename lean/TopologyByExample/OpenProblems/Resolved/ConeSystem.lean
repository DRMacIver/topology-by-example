/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Ordinal.Family
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Cone systems

A cone system on a set `X` consists of a rank `rk p` and a cone `{y | R y p}` for each `p ∈ X`. The
cone of `p` contains `p`, and all other elements of it have smaller rank than `p`. If `p` is not in
the cone of `q`, then the part of the cone of `p` in the cone of `q` is covered by finitely many
cones of points of smaller rank; if `p` is in the cone of `q`, then the same holds for the part of
the cone of `p` outside of the cone of `q`.

The topology in which the cones are clopen is then compact, Hausdorff and scattered. This file
contains the combinatorial part: a sequence in a countable cone system has a convergent
subsequence, and if it converges to a point of too large rank, one can add a new limit point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Codex (OpenAI's AI model) generalised the cone insertion argument
under the direction of David R. MacIver.
-/


public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.ConeSystem

variable {P : Type}

/-- Finitely many cones of points of rank less than `ρ` cover `A ∩ X`. -/
@[expose] def Cov (X : Set P) (R : P → P → Prop) (rk : P → Ordinal.{0}) (ρ : Ordinal.{0})
    (A : Set P) : Prop :=
  ∃ Φ : Set P, Φ.Finite ∧ Φ ⊆ X ∧ (∀ r ∈ Φ, rk r < ρ) ∧ ∀ y ∈ X, y ∈ A → ∃ r ∈ Φ, R y r

/-- The ranks of the elements of the infinite set `S` converge to `ε` from below. -/
@[expose] def RankLim (rk : P → Ordinal.{0}) (S : Set P) (ε : Ordinal.{0}) : Prop :=
  S.Infinite ∧ (∀ y ∈ S, rk y ≤ ε) ∧ ∀ γ < ε, {y ∈ S | rk y ≤ γ}.Finite

/-- Cone systems. The last two conditions say that every point of positive rank is a limit of points
of the largest possible ranks, and that some cone contains all points. -/
structure Cones (X : Set P) (R : P → P → Prop) (rk : P → Ordinal.{0}) : Prop where
  refl : ∀ p ∈ X, R p p
  lt : ∀ p ∈ X, ∀ y ∈ X, R y p → y ≠ p → rk y < rk p
  inter : ∀ p ∈ X, ∀ q ∈ X, ¬ R p q → Cov X R rk (rk p) {y | R y p ∧ R y q}
  diff : ∀ p ∈ X, ∀ q ∈ X, R p q → Cov X R rk (rk p) {y | R y p ∧ ¬ R y q}
  pos : ∀ p ∈ X, rk p = 0 ∨
    ∃ ε S, rk p = ε + 1 ∧ S ⊆ X ∧ (∀ y ∈ S, R y p) ∧ RankLim rk S ε
  top : ∃ t ∈ X, 0 < rk t ∧ ∀ y ∈ X, R y t

variable {X : Set P} {R : P → P → Prop} {rk : P → Ordinal.{0}}

/-! ### Coverings -/

theorem Cov.mono {ρ : Ordinal.{0}} {A B : Set P} (h : Cov X R rk ρ B)
    (hAB : ∀ y ∈ X, y ∈ A → y ∈ B) : Cov X R rk ρ A := by
  obtain ⟨Φ, h1, h2, h3, h4⟩ := h
  exact ⟨Φ, h1, h2, h3, fun y hy hyA ↦ h4 y hy (hAB y hy hyA)⟩

theorem cov_empty (ρ : Ordinal.{0}) : Cov X R rk ρ ∅ :=
  ⟨∅, finite_empty, empty_subset _, fun _ h ↦ h.elim, fun _ _ h ↦ h.elim⟩

theorem cov_iUnion {ρ : Ordinal.{0}} {ι : Type} {I : Set ι} (hI : I.Finite) {A : ι → Set P}
    (h : ∀ i ∈ I, Cov X R rk ρ (A i)) : Cov X R rk ρ (⋃ i ∈ I, A i) := by
  choose! Φ h1 h2 h3 h4 using h
  refine ⟨⋃ i ∈ I, Φ i, hI.biUnion h1, iUnion₂_subset h2, fun r hr ↦ ?_, fun y hy hyA ↦ ?_⟩
  · obtain ⟨i, hi, hr⟩ := mem_iUnion₂.1 hr
    exact h3 i hi r hr
  · obtain ⟨i, hi, hyA⟩ := mem_iUnion₂.1 hyA
    obtain ⟨r, hr, hyr⟩ := h4 i hi y hy hyA
    exact ⟨r, mem_iUnion₂.2 ⟨i, hi, hr⟩, hyr⟩

theorem Cov.union {ρ : Ordinal.{0}} {A B : Set P} (hA : Cov X R rk ρ A) (hB : Cov X R rk ρ B) :
    Cov X R rk ρ (A ∪ B) := by
  refine (cov_iUnion (I := (univ : Set Bool)) finite_univ (A := fun b ↦ cond b A B) ?_).mono ?_
  · rintro (_ | _) -
    exacts [hB, hA]
  · rintro y - (hy | hy)
    exacts [mem_iUnion₂.2 ⟨true, trivial, hy⟩, mem_iUnion₂.2 ⟨false, trivial, hy⟩]

/-! ### Limits of ranks -/

theorem RankLim.subset {S S' : Set P} {ε : Ordinal.{0}} (h : RankLim rk S ε) (hS : S' ⊆ S)
    (hi : S'.Infinite) : RankLim rk S' ε :=
  ⟨hi, fun y hy ↦ h.2.1 y (hS hy), fun γ hγ ↦ (h.2.2 γ hγ).subset fun _ hy ↦ ⟨hS hy.1, hy.2⟩⟩

/-- Every infinite set has an infinite subset with a limit of ranks. -/
theorem exists_rankLim {S : Set P} (hS : S.Infinite) : ∃ ε, ∃ S' ⊆ S, RankLim rk S' ε := by
  have h : ∃ ε, {y ∈ S | rk y ≤ ε}.Infinite := by
    refine ⟨⨆ y : P, rk y, hS.mono fun y hy ↦ ⟨hy, Ordinal.le_iSup rk y⟩⟩
  refine ⟨sInf {ε | {y ∈ S | rk y ≤ ε}.Infinite}, _, sep_subset _ _,
    csInf_mem (s := {ε | {y ∈ S | rk y ≤ ε}.Infinite}) h,
    fun y hy ↦ hy.2, fun γ hγ ↦ ?_⟩
  refine (not_infinite.1 (notMem_of_lt_csInf' hγ)).subset fun y hy ↦ ⟨hy.1.1, hy.2⟩

theorem Cones.rk_eq (h : Cones X R rk) {p : P} (hp : p ∈ X) : rk p = 0 ∨ ∃ ε, rk p = ε + 1 :=
  (h.pos p hp).imp id fun ⟨ε, _, h, _⟩ ↦ ⟨ε, h⟩

/-- Only finitely many elements of `S` belong to cones of points of rank at most `ε`. -/
theorem Cones.finite_inter (h : Cones X R rk) {S : Set P} (hSX : S ⊆ X) {ε : Ordinal.{0}}
    (hS : RankLim rk S ε) {r : P} (hr : r ∈ X) (hrε : rk r ≤ ε) : {y ∈ S | R y r}.Finite := by
  have h1 : {y ∈ S | rk y < rk r}.Finite := by
    rcases h.rk_eq hr with h0 | ⟨σ, hσ⟩
    · simp [h0]
    · refine (hS.2.2 σ ?_).subset fun y hy ↦ ⟨hy.1, ?_⟩
      · rw [hσ] at hrε
        exact Order.succ_le_iff.1 hrε
      · have := hy.2
        rw [hσ] at this
        exact Order.lt_succ_iff.1 this
  refine (h1.union (finite_singleton r)).subset fun y hy ↦ ?_
  by_cases hyr : y = r
  · exact Or.inr hyr
  · exact Or.inl ⟨hy.1, h.lt r hr y (hSX hy.1) hy.2 hyr⟩

/-- A subset of a cone converges to its vertex if the ranks are as large as possible. -/
theorem Cones.finite_of_subset (h : Cones X R rk) {S : Set P} (hSX : S ⊆ X) {ε : Ordinal.{0}}
    (hS : RankLim rk S ε) {z : P} (hz : z ∈ X) (hzε : rk z = ε + 1) (hSz : ∀ y ∈ S, R y z) {q : P}
    (hq : q ∈ X) : {y ∈ S | ¬ (R y q ↔ R z q)}.Finite := by
  have key {A : Set P} (hA : Cov X R rk (rk z) A) : (S ∩ A).Finite := by
    obtain ⟨Φ, hΦ, hΦX, hΦr, hΦA⟩ := hA
    refine (hΦ.biUnion (t := fun r ↦ {y ∈ S | R y r}) fun r hr ↦ h.finite_inter hSX hS (hΦX hr)
      ?_).subset fun y hy ↦ ?_
    · have := hΦr r hr
      rw [hzε] at this
      exact Order.lt_succ_iff.1 this
    · obtain ⟨r, hr, hyr⟩ := hΦA y (hSX hy.1) hy.2
      exact mem_iUnion₂.2 ⟨r, hr, hy.1, hyr⟩
  by_cases hzq : R z q
  · refine (key (h.diff z hz q hq hzq)).subset fun y hy ↦ ⟨hy.1, hSz y hy.1, fun hyq ↦ hy.2 ?_⟩
    exact iff_of_true hyq hzq
  · refine (key (h.inter z hz q hq hzq)).subset fun y hy ↦ ⟨hy.1, hSz y hy.1, ?_⟩
    exact by_contra fun hyq ↦ hy.2 (iff_of_false hyq hzq)

/-! ### Convergence -/

/-- An ultrafilter on a cone system converges to the point of least rank whose cone belongs to
it. -/
theorem Cones.exists_limit (h : Cones X R rk) (u : Ultrafilter P) (hu : X ∈ u) :
    ∃ x ∈ X, ∀ q ∈ X, {y | R y q} ∈ u ↔ R x q := by
  obtain ⟨t, ht, -, htop⟩ := h.top
  have hne : {p ∈ X | {y | R y p} ∈ u}.Nonempty := ⟨t, ht, mem_of_superset hu htop⟩
  obtain ⟨x, ⟨hx, hxu⟩, hmin⟩ := (InvImage.wf rk Ordinal.lt_wf).has_min _ hne
  have key {A : Set P} (hA : Cov X R rk (rk x) A) : A ∉ u := by
    obtain ⟨Φ, hΦ, hΦX, hΦr, hΦA⟩ := hA
    intro hAu
    have h1 : ⋃ r ∈ Φ, {y | R y r} ∈ u := mem_of_superset (inter_mem hu hAu) fun y hy ↦ by
      obtain ⟨r, hr, hyr⟩ := hΦA y hy.1 hy.2
      exact mem_iUnion₂.2 ⟨r, hr, hyr⟩
    obtain ⟨r, hr, hru⟩ := (Ultrafilter.finite_biUnion_mem_iff hΦ).1 h1
    exact hmin r ⟨hΦX hr, hru⟩ (hΦr r hr)
  refine ⟨x, hx, fun q hq ↦ ⟨fun hqu ↦ by_contra fun hxq ↦ ?_, fun hxq ↦ by_contra fun hqu ↦ ?_⟩⟩
  · exact key (h.inter x hx q hq hxq) (inter_mem hxu hqu)
  · exact key (h.diff x hx q hq hxq) (inter_mem hxu (Ultrafilter.compl_mem_iff_notMem.2 hqu))

/-- A decreasing sequence of infinite sets has an injective selection. -/
theorem exists_injective {A : ℕ → Set P} (hA : ∀ n, (A n).Infinite) (hanti : Antitone A) :
    ∃ s : ℕ → P, Function.Injective s ∧ ∀ n, s n ∈ A n := by
  classical
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists (fun p : ℕ × P ↦ p.2 ∈ A p.1)
    (fun p q ↦ p.1 < q.1 ∧ p.2 ≠ q.2) fun s _ ↦ by
      obtain ⟨y, hy, hys⟩ := ((hA (s.sup Prod.fst + 1)).sdiff
        (s.image Prod.snd).finite_toSet).nonempty
      refine ⟨(s.sup Prod.fst + 1, y), hy, fun p hp ↦ ⟨Nat.lt_succ_of_le (Finset.le_sup hp), ?_⟩⟩
      rintro rfl
      exact hys (Finset.mem_coe.2 (Finset.mem_image_of_mem _ hp))
  have h1 : StrictMono fun n ↦ (f n).1 := fun m n hmn ↦ (hr m n hmn).1
  refine ⟨fun n ↦ (f n).2, fun m n hmn ↦ ?_, fun n ↦ hanti (h1.le_apply) (hf n)⟩
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  exacts [(hr m n h).2 hmn, (hr n m h).2 hmn.symm]

/-- In a countable cone system every infinite set contains a convergent sequence. -/
theorem Cones.exists_seq (h : Cones X R rk) (hX : X.Countable) {S : Set P} (hSX : S ⊆ X)
    (hS : S.Infinite) : ∃ x ∈ X, ∃ s : ℕ → P, Function.Injective s ∧ (∀ n, s n ∈ S ∧ s n ≠ x) ∧
      ∀ q ∈ X, ∀ᶠ n in atTop, (R (s n) q ↔ R x q) := by
  have : (cofinite ⊓ 𝓟 S).NeBot := cofinite_inf_principal_neBot_iff.2 hS
  let u : Ultrafilter P := Ultrafilter.of (cofinite ⊓ 𝓟 S)
  have hu : (u : Filter P) ≤ cofinite ⊓ 𝓟 S := Ultrafilter.of_le _
  have hSu : S ∈ u := hu.trans inf_le_right (mem_principal_self S)
  obtain ⟨x, hx, hxu⟩ := h.exists_limit u (mem_of_superset hSu hSX)
  obtain ⟨e, he⟩ := hX.exists_eq_range ⟨x, hx⟩
  let A (n : ℕ) : Set P := {y | y ∈ S ∧ y ≠ x ∧ ∀ i < n, (R y (e i) ↔ R x (e i))}
  have hAu (n : ℕ) : A n ∈ u := by
    have h1 : {y | y ≠ x} ∈ u :=
      hu.trans inf_le_left (mem_cofinite.2 ((finite_singleton x).subset fun y hy ↦ not_not.1 hy))
    have h2 : (⋂ i ∈ Iio n, {y | R y (e i) ↔ R x (e i)}) ∈ (u : Filter P) := by
      refine (biInter_mem (finite_Iio n)).2 fun i _ ↦ ?_
      have hi : e i ∈ X := he ▸ mem_range_self i
      by_cases hxi : R x (e i)
      · exact mem_of_superset ((hxu _ hi).2 hxi) fun y hy ↦ iff_of_true hy hxi
      · exact mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 fun h ↦ hxi ((hxu _ hi).1 h))
          fun y hy ↦ iff_of_false hy hxi
    filter_upwards [hSu, h1, h2] with y hy hy' hy''
    exact ⟨hy, hy', fun i hi ↦ mem_iInter₂.1 hy'' i hi⟩
  have hAi (n : ℕ) : (A n).Infinite := fun hfin ↦
    Ultrafilter.compl_mem_iff_notMem.1 (hu.trans inf_le_left hfin.compl_mem_cofinite) (hAu n)
  obtain ⟨s, hs, hsA⟩ := exists_injective hAi fun m n hmn y hy ↦
    ⟨hy.1, hy.2.1, fun i hi ↦ hy.2.2 i (hi.trans_le hmn)⟩
  refine ⟨x, hx, s, hs, fun n ↦ ⟨(hsA n).1, (hsA n).2.1⟩, fun q hq ↦ ?_⟩
  obtain ⟨i, rfl⟩ := he ▸ hq
  filter_upwards [eventually_gt_atTop i] with n hn using (hsA n).2.2 i hn

/-! ### Adding a point -/

/-- The conditions for a new point of rank `μ` with the cone `W`, which is a copy of `x` for the old
cones. -/
structure Adm (X : Set P) (R : P → P → Prop) (rk : P → Ordinal.{0}) (x : P) (W : Set P)
    (μ : Ordinal.{0}) : Prop where
  mem : x ∈ X
  lt : μ < rk x
  sub : ∀ y ∈ W, y ∈ X ∧ R y x ∧ rk y < μ
  cov : ∀ q ∈ X, Cov X R rk μ {y | y ∈ W ∧ ¬ (R y q ↔ R x q)}
  diff : ∀ q ∈ W, Cov X R rk (rk q) {y | R y q ∧ y ∉ W}
  inter : ∀ q ∈ X, q ∉ W → ¬ R x q → Cov X R rk (rk q) {y | R y q ∧ y ∈ W}
  pos : μ = 0 ∨ ∃ ε S, μ = ε + 1 ∧ S ⊆ W ∧ RankLim rk S ε

/-- The new point gives a cone system. -/
theorem Cones.insert_point (h : Cones X R rk) {x : P} {W : Set P} {μ : Ordinal.{0}}
    (ha : Adm X R rk x W μ) {ξ : P} (hξ : ξ ∉ X) {R' : P → P → Prop} {rk' : P → Ordinal.{0}}
    (hR : ∀ y ∈ X, ∀ p ∈ X, (R' y p ↔ R y p)) (hrk : ∀ y ∈ X, rk' y = rk y) (hμ : rk' ξ = μ)
    (hξR : ∀ p ∈ X, (R' ξ p ↔ R x p)) (hRξ : ∀ y ∈ X, (R' y ξ ↔ y ∈ W)) (hξξ : R' ξ ξ) :
    Cones (insert ξ X) R' rk' := by
  have hlim {S : Set P} (hS : S ⊆ X) {ε : Ordinal.{0}} (hl : RankLim rk S ε) :
      RankLim rk' S ε := by
    refine ⟨hl.1, fun y hy ↦ hrk y (hS hy) ▸ hl.2.1 y hy, fun γ hγ ↦ (hl.2.2 γ hγ).subset ?_⟩
    exact fun y hy ↦ ⟨hy.1, hrk y (hS hy.1) ▸ hy.2⟩
  -- old coverings stay coverings
  have hcov {ρ : Ordinal.{0}} {A B : Set P} (hA : Cov X R rk ρ A) (hB : ∀ y ∈ X, y ∈ B → y ∈ A)
      (hB' : ξ ∈ B → x ∈ A) : Cov (insert ξ X) R' rk' ρ B := by
    obtain ⟨Φ, h1, h2, h3, h4⟩ := hA
    refine ⟨Φ, h1, h2.trans (subset_insert _ _), fun r hr ↦ (hrk r (h2 hr)).symm ▸ h3 r hr, ?_⟩
    rintro y (rfl | hy) hyB
    · obtain ⟨r, hr, hxr⟩ := h4 x ha.mem (hB' hyB)
      exact ⟨r, hr, (hξR r (h2 hr)).2 hxr⟩
    · obtain ⟨r, hr, hyr⟩ := h4 y hy (hB y hy hyB)
      exact ⟨r, hr, (hR y hy r (h2 hr)).2 hyr⟩
  have hle {p : P} (hp : p ∈ X) (hxp : R x p) : rk x ≤ rk p := by
    by_cases hx : x = p
    · rw [hx]
    · exact (h.lt p hp x ha.mem hxp hx).le
  constructor
  · rintro p (rfl | hp)
    exacts [hξξ, (hR p hp p hp).2 (h.refl p hp)]
  · rintro p (rfl | hp) y (rfl | hy) hyp hne
    · exact (hne rfl).elim
    · rw [hrk y hy, hμ]
      exact (ha.sub y ((hRξ y hy).1 hyp)).2.2
    · rw [hrk p hp, hμ]
      exact ha.lt.trans_le (hle hp ((hξR p hp).1 hyp))
    · rw [hrk p hp, hrk y hy]
      exact h.lt p hp y hy ((hR y hy p hp).1 hyp) hne
  · rintro p (rfl | hp) q (rfl | hq) hpq
    · exact (hpq hξξ).elim
    · rw [hμ]
      rw [hξR q hq] at hpq
      refine hcov (ha.cov q hq) (fun y hy h1 ↦ ?_) fun h1 ↦ (hpq ((hξR q hq).1 h1.2)).elim
      exact ⟨(hRξ y hy).1 h1.1, fun h2 ↦ hpq (h2.1 ((hR y hy q hq).1 h1.2))⟩
    · rw [hrk p hp]
      by_cases hxp : R x p
      · refine ⟨{q}, finite_singleton q, singleton_subset_iff.2 (mem_insert _ _), ?_, ?_⟩
        · rintro _ rfl
          rw [hμ]
          exact ha.lt.trans_le (hle hp hxp)
        · exact fun y _ hy ↦ ⟨q, rfl, hy.2⟩
      · refine hcov (ha.inter p hp (fun hW ↦ hpq ((hRξ p hp).2 hW)) hxp) (fun y hy h1 ↦
          ⟨(hR y hy p hp).1 h1.1, (hRξ y hy).1 h1.2⟩) fun h1 ↦ (hxp ((hξR p hp).1 h1.1)).elim
    · rw [hrk p hp]
      refine hcov (h.inter p hp q hq fun h1 ↦ hpq ((hR p hp q hq).2 h1)) (fun y hy h1 ↦
        ⟨(hR y hy p hp).1 h1.1, (hR y hy q hq).1 h1.2⟩) fun h1 ↦
          ⟨(hξR p hp).1 h1.1, (hξR q hq).1 h1.2⟩
  · rintro p (rfl | hp) q (rfl | hq) hpq
    · exact (cov_empty _).mono fun y _ hy ↦ (hy.2 hy.1).elim
    · rw [hμ]
      refine hcov (ha.cov q hq) (fun y hy h1 ↦ ?_) fun h1 ↦ (h1.2 hpq).elim
      exact ⟨(hRξ y hy).1 h1.1, fun h2 ↦ h1.2 ((hR y hy q hq).2 (h2.2 ((hξR q hq).1 hpq)))⟩
    · rw [hrk p hp]
      exact hcov (ha.diff p ((hRξ p hp).1 hpq)) (fun y hy h1 ↦
        ⟨(hR y hy p hp).1 h1.1, fun h2 ↦ h1.2 ((hRξ y hy).2 h2)⟩) fun h1 ↦ (h1.2 hξξ).elim
    · rw [hrk p hp]
      refine hcov (h.diff p hp q hq ((hR p hp q hq).1 hpq)) (fun y hy h1 ↦
        ⟨(hR y hy p hp).1 h1.1, fun h2 ↦ h1.2 ((hR y hy q hq).2 h2)⟩) fun h1 ↦
          ⟨(hξR p hp).1 h1.1, fun h2 ↦ h1.2 ((hξR q hq).2 h2)⟩
  · rintro p (rfl | hp)
    · rw [hμ]
      refine ha.pos.imp id fun ⟨ε, S, h1, h2, h3⟩ ↦ ?_
      have hSX : S ⊆ X := fun y hy ↦ (ha.sub y (h2 hy)).1
      exact ⟨ε, S, h1, hSX.trans (subset_insert _ _), fun y hy ↦ (hRξ y (hSX hy)).2 (h2 hy),
        hlim hSX h3⟩
    · rw [hrk p hp]
      refine (h.pos p hp).imp id fun ⟨ε, S, h1, h2, h3, h4⟩ ↦ ?_
      exact ⟨ε, S, h1, h2.trans (subset_insert _ _), fun y hy ↦ (hR y (h2 hy) p hp).2 (h3 y hy),
        hlim h2 h4⟩
  · obtain ⟨t, ht, h0, htop⟩ := h.top
    refine ⟨t, mem_insert_of_mem _ ht, hrk t ht ▸ h0, ?_⟩
    rintro y (rfl | hy)
    exacts [(hξR t ht).2 (htop x ha.mem), (hR y hy t ht).2 (htop y hy)]

/-- A new isolated point can be added. -/
theorem Cones.exists_adm (h : Cones X R rk) : ∃ x, Adm X R rk x ∅ 0 := by
  obtain ⟨t, ht, h0, -⟩ := h.top
  exact ⟨t, ht, h0, fun _ h ↦ h.elim, fun _ _ ↦ (cov_empty _).mono fun _ _ hy ↦ hy.1.elim,
    fun _ h ↦ h.elim, fun _ _ _ _ ↦ (cov_empty _).mono fun _ _ hy ↦ hy.2.elim, Or.inl rfl⟩

/-- Insert one cone containing a family of candidates. Only finitely many candidates
may use any bounded number of tests for agreement with the reference point. -/
theorem Cones.exists_adm_family (h : Cones X R rk) {x : P} (hx : x ∈ X)
    {ε : Ordinal.{0}} (hxε : ε + 1 < rk x) {e : ℕ → P} (he : X = range e)
    {ι : Type} (c : ι → P) (d : ι → ℕ) (hfin : ∀ i, {k | d k ≤ i}.Finite)
    (hsX : ∀ k, c k ∈ X) (hcrk : ∀ k, rk (c k) < ε + 1)
    (hc : ∀ k, R (c k) x ∧ ∀ i < d k, (R (c k) (e i) ↔ R x (e i)))
    {A : Set P} (hA : A ⊆ range c) (hlim : RankLim rk A ε) :
    ∃ W, Adm X R rk x W (ε + 1) ∧ range c ⊆ W := by
  have heX (i) : e i ∈ X := he ▸ mem_range_self i
  let B (k : ι) : Set P := {y | R y (c k) ∧ R y x ∧ ∀ i < d k, (R y (e i) ↔ R x (e i))}
  let W : Set P := {y | y ∈ X ∧ ∃ k, y ∈ B k}
  have hcW (k) : c k ∈ W := ⟨hsX k, k, h.refl _ (hsX k), (hc k).1, (hc k).2⟩
  -- the traces of the sets `B k` on cones
  have hB {q : P} (hq : q ∈ X) (k : ι) (hqk : q ∈ B k) :
      Cov X R rk (rk q) {y | R y q ∧ y ∉ B k} := by
    have h1 (i : ℕ) : Cov X R rk (rk q) {y | R y q ∧ i < d k ∧ ¬ (R y (e i) ↔ R x (e i))} := by
      by_cases hik : i < d k
      · have h2 := hqk.2.2 i hik
        by_cases hxi : R x (e i)
        · exact (h.diff q hq _ (heX i) (h2.2 hxi)).mono fun y _ hy ↦
            ⟨hy.1, fun h3 ↦ hy.2.2 (iff_of_true h3 hxi)⟩
        · exact (h.inter q hq _ (heX i) fun h3 ↦ hxi (h2.1 h3)).mono fun y _ hy ↦
            ⟨hy.1, by_contra fun h3 ↦ hy.2.2 (iff_of_false h3 hxi)⟩
      · exact (cov_empty _).mono fun y _ hy ↦ (hik hy.2.1).elim
    refine (((h.diff q hq _ (hsX k) hqk.1).union (h.diff q hq x hx hqk.2.1)).union
      (cov_iUnion (finite_Iio (d k)) fun i _ ↦ h1 i)).mono fun y _ hy ↦ ?_
    by_contra hy'
    simp only [mem_union, mem_ofPred_eq, mem_iUnion, not_or, not_and, not_not, not_exists] at hy'
    exact hy.2 ⟨hy'.1.1 hy.1, hy'.1.2 hy.1, fun i hi ↦ hy'.2 i hi hy.1 hi⟩
  have hB' {q : P} (hq : q ∈ X) (k : ι) (hqk : q ∉ B k) :
      Cov X R rk (rk q) {y | R y q ∧ y ∈ B k} := by
    by_cases h1 : R q (c k)
    · by_cases h2 : R q x
      · obtain ⟨i, hi, h3⟩ : ∃ i < d k, ¬ (R q (e i) ↔ R x (e i)) := by
          by_contra! h3
          exact hqk ⟨h1, h2, h3⟩
        by_cases hxi : R x (e i)
        · exact (h.inter q hq _ (heX i) fun h4 ↦ h3 (iff_of_true h4 hxi)).mono fun y _ hy ↦
            ⟨hy.1, (hy.2.2.2 i hi).2 hxi⟩
        · exact (h.diff q hq _ (heX i) (by_contra fun h4 ↦ h3 (iff_of_false h4 hxi))).mono
            fun y _ hy ↦ ⟨hy.1, fun h4 ↦ hxi ((hy.2.2.2 i hi).1 h4)⟩
      · exact (h.inter q hq x hx h2).mono fun y _ hy ↦ ⟨hy.1, hy.2.2.1⟩
    · exact (h.inter q hq _ (hsX k) h1).mono fun y _ hy ↦ ⟨hy.1, hy.2.1⟩
  refine ⟨W, ⟨hx, hxε, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro y ⟨hy, k, hyk⟩
    refine ⟨hy, hyk.2.1, ?_⟩
    by_cases hyc : y = c k
    · exact hyc ▸ hcrk k
    · exact (h.lt _ (hsX k) y hy hyk.1 hyc).trans (hcrk k)
  · intro q hq
    obtain ⟨i, rfl⟩ := he ▸ hq
    refine ⟨c '' {k | d k ≤ i}, (hfin i).image _, ?_, ?_, ?_⟩
    · rintro _ ⟨k, -, rfl⟩
      exact hsX k
    · rintro _ ⟨k, -, rfl⟩
      exact hcrk k
    · rintro y - ⟨⟨-, k, hyk⟩, hy⟩
      exact ⟨c k, ⟨k, not_lt.1 (fun hik ↦ hy (hyk.2.2 i hik)), rfl⟩, hyk.1⟩
  · rintro q ⟨hq, k, hqk⟩
    exact (hB hq k hqk).mono fun y hyX hy ↦ ⟨hy.1, fun h1 ↦ hy.2 ⟨hyX, k, h1⟩⟩
  · intro q hq hqW hxq
    obtain ⟨i, hi⟩ : q ∈ range e := he ▸ hq
    refine (cov_iUnion (hfin i) fun k _ ↦ hB' hq k fun h1 ↦ hqW ⟨hq, k, h1⟩).mono ?_
    rintro y - ⟨hyq, -, k, hyk⟩
    refine mem_iUnion₂.2 ⟨k, show d k ≤ i from not_lt.1 (fun hik ↦ hxq ?_), hyq, hyk⟩
    exact hi ▸ (hyk.2.2 i hik).1 (hi.symm ▸ hyq)
  · exact Or.inr ⟨ε, A, rfl, hA.trans (range_subset_iff.2 hcW), hlim⟩
  · exact range_subset_iff.2 hcW

/-- A sequence converging to a point of too large rank gets a new limit. -/
theorem Cones.exists_adm_seq (h : Cones X R rk) (hX : X.Countable) {x : P} (hx : x ∈ X)
    {ε : Ordinal.{0}} (hxε : ε + 1 < rk x) {s : ℕ → P} (hs : Function.Injective s)
    (hsX : ∀ n, s n ∈ X) (hlim : RankLim rk (range s) ε)
    (hconv : ∀ q ∈ X, ∀ᶠ n in atTop, (R (s n) q ↔ R x q)) :
    ∃ W, Adm X R rk x W (ε + 1) ∧ (W ∩ range s).Infinite := by
  obtain ⟨e, he⟩ := hX.exists_eq_range ⟨x, hx⟩
  have heX (i) : e i ∈ X := he ▸ mem_range_self i
  obtain ⟨φ, hφ, hφs⟩ := extraction_forall_of_eventually' (P := fun k n ↦
    R (s n) x ∧ ∀ i < k, (R (s n) (e i) ↔ R x (e i))) fun k ↦ by
      have h1 : ∀ᶠ n in atTop, ∀ i ∈ Finset.range k, (R (s n) (e i) ↔ R x (e i)) :=
        (Finset.eventually_all _).2 fun i _ ↦ hconv _ (heX i)
      obtain ⟨N, hN⟩ := eventually_atTop.1 ((hconv x hx).and h1)
      exact ⟨N, fun n hn ↦ ⟨(hN n hn).1.2 (h.refl x hx), fun i hi ↦
        (hN n hn).2 i (Finset.mem_range.2 hi)⟩⟩
  let c (k : ℕ) : P := s (φ k)
  have hcrk (k) : rk (c k) < ε + 1 :=
    Order.lt_succ_iff.2 (hlim.2.1 _ (mem_range_self _))
  have hlim' : RankLim rk (range c) ε :=
    hlim.subset (range_subset_iff.2 fun _ ↦ mem_range_self _)
      (infinite_range_of_injective (hs.comp hφ.injective))
  obtain ⟨W, hW, hcW⟩ := h.exists_adm_family hx hxε he c id (fun i ↦ finite_Iic i)
    (fun _ ↦ hsX _) hcrk hφs subset_rfl hlim'
  refine ⟨W, hW, hlim'.1.mono ?_⟩
  rintro _ ⟨k, rfl⟩
  exact ⟨hcW (mem_range_self _), mem_range_self _⟩

/-- The step of the recursion: after adding one point, the set `S` has a limit of the right rank. -/
theorem Cones.exists_step (h : Cones X R rk) (hX : X.Countable) {S : Set P} (hSX : S ⊆ X)
    {ε : Ordinal.{0}} (hS : RankLim rk S ε) :
    ∃ x W μ, Adm X R rk x W μ ∧ ((∃ z ∈ X, rk z = ε + 1 ∧ {y ∈ S | R y z}.Infinite) ∨
      μ = ε + 1 ∧ (S ∩ W).Infinite) := by
  by_cases hz : ∃ z ∈ X, rk z = ε + 1 ∧ {y ∈ S | R y z}.Infinite
  · obtain ⟨x, hx⟩ := h.exists_adm
    exact ⟨x, ∅, 0, hx, Or.inl hz⟩
  obtain ⟨x, hx, s, hs, hsS, hconv⟩ := h.exists_seq hX hSX hS.1
  have hinf : {y ∈ S | R y x}.Infinite := by
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hconv x hx)
    refine ((infinite_range_of_injective (hs.comp (add_left_injective N)))).mono ?_
    rintro _ ⟨n, rfl⟩
    exact ⟨(hsS _).1, (hN _ (Nat.le_add_left _ _)).2 (h.refl x hx)⟩
  have hlt : ε < rk x := not_le.1 fun h1 ↦ hinf (h.finite_inter hSX hS hx h1)
  have hlt' : ε + 1 < rk x :=
    lt_of_le_of_ne (Order.succ_le_of_lt hlt) fun h1 ↦ hz ⟨x, hx, h1.symm, hinf⟩
  have hrange : range s ⊆ S := range_subset_iff.2 fun n ↦ (hsS n).1
  obtain ⟨W, hW, hWs⟩ := h.exists_adm_seq hX hx hlt' hs (fun n ↦ hSX (hsS n).1)
    (hS.subset hrange (infinite_range_of_injective hs)) hconv
  refine ⟨x, W, ε + 1, hW, Or.inr ⟨rfl, hWs.mono ?_⟩⟩
  exact fun y hy ↦ ⟨hrange hy.2, hy.1⟩

/-! ### Transfer and unions -/

theorem Cones.map {Q : Type} (h : Cones X R rk) {f : P → Q} (hf : InjOn f X) {R' : Q → Q → Prop}
    {rk' : Q → Ordinal.{0}} (hR : ∀ y ∈ X, ∀ p ∈ X, (R' (f y) (f p) ↔ R y p))
    (hrk : ∀ y ∈ X, rk' (f y) = rk y) : Cones (f '' X) R' rk' := by
  have hcov {ρ : Ordinal.{0}} {A : Set P} {B : Set Q} (hA : Cov X R rk ρ A)
      (hB : ∀ y ∈ X, f y ∈ B → y ∈ A) : Cov (f '' X) R' rk' ρ B := by
    obtain ⟨Φ, h1, h2, h3, h4⟩ := hA
    refine ⟨f '' Φ, h1.image f, image_mono h2, ?_, ?_⟩
    · rintro _ ⟨r, hr, rfl⟩
      exact (hrk r (h2 hr)).symm ▸ h3 r hr
    · rintro _ ⟨y, hy, rfl⟩ hyB
      obtain ⟨r, hr, hyr⟩ := h4 y hy (hB y hy hyB)
      exact ⟨f r, mem_image_of_mem f hr, (hR y hy r (h2 hr)).2 hyr⟩
  constructor
  · rintro _ ⟨p, hp, rfl⟩
    exact (hR p hp p hp).2 (h.refl p hp)
  · rintro _ ⟨p, hp, rfl⟩ _ ⟨y, hy, rfl⟩ hyp hne
    rw [hrk p hp, hrk y hy]
    exact h.lt p hp y hy ((hR y hy p hp).1 hyp) fun h1 ↦ hne (h1 ▸ rfl)
  · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hpq
    rw [hrk p hp]
    exact hcov (h.inter p hp q hq fun h1 ↦ hpq ((hR p hp q hq).2 h1)) fun y hy h1 ↦
      ⟨(hR y hy p hp).1 h1.1, (hR y hy q hq).1 h1.2⟩
  · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hpq
    rw [hrk p hp]
    exact hcov (h.diff p hp q hq ((hR p hp q hq).1 hpq)) fun y hy h1 ↦
      ⟨(hR y hy p hp).1 h1.1, fun h2 ↦ h1.2 ((hR y hy q hq).2 h2)⟩
  · rintro _ ⟨p, hp, rfl⟩
    rw [hrk p hp]
    refine (h.pos p hp).imp id fun ⟨ε, S, h1, h2, h3, h4, h5, h6⟩ ↦ ?_
    refine ⟨ε, f '' S, h1, image_mono h2, ?_, h4.image (hf.mono h2), ?_, fun γ hγ ↦ ?_⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact (hR y (h2 hy) p hp).2 (h3 y hy)
    · rintro _ ⟨y, hy, rfl⟩
      exact (hrk y (h2 hy)).symm ▸ h5 y hy
    · refine ((h6 γ hγ).image f).subset ?_
      rintro _ ⟨⟨y, hy, rfl⟩, h7⟩
      exact ⟨y, ⟨hy, hrk y (h2 hy) ▸ h7⟩, rfl⟩
  · obtain ⟨t, ht, h0, htop⟩ := h.top
    refine ⟨f t, mem_image_of_mem f ht, (hrk t ht).symm ▸ h0, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    exact (hR y hy t ht).2 (htop y hy)

/-- A set is a cone system if any two of its points belong to a subsystem to which the set
retracts. -/
theorem Cones.of_retract {𝒜 : Set (Set P)} (h : ∀ A ∈ 𝒜, Cones A R rk ∧ A ⊆ X ∧
    ∀ y ∈ X, ∃ y' ∈ A, ∀ r ∈ A, (R y r ↔ R y' r))
    (h𝒜 : ∀ p ∈ X, ∀ q ∈ X, ∃ A ∈ 𝒜, p ∈ A ∧ q ∈ A) (hne : X.Nonempty) : Cones X R rk := by
  have hcov {A : Set P} (hA : A ∈ 𝒜) {ρ : Ordinal.{0}} {B : Set P} (hB : Cov A R rk ρ B)
      (hB' : ∀ y y', (∀ r ∈ A, (R y r ↔ R y' r)) → y ∈ B → y' ∈ B) : Cov X R rk ρ B := by
    obtain ⟨-, hAX, hret⟩ := h A hA
    obtain ⟨Φ, h1, h2, h3, h4⟩ := hB
    refine ⟨Φ, h1, h2.trans hAX, h3, fun y hy hyB ↦ ?_⟩
    obtain ⟨y', hy', hyy⟩ := hret y hy
    obtain ⟨r, hr, hyr⟩ := h4 y' hy' (hB' y y' hyy hyB)
    exact ⟨r, hr, (hyy r (h2 hr)).2 hyr⟩
  constructor
  · intro p hp
    obtain ⟨A, hA, hpA, -⟩ := h𝒜 p hp p hp
    exact (h A hA).1.refl p hpA
  · intro p hp y hy
    obtain ⟨A, hA, hpA, hyA⟩ := h𝒜 p hp y hy
    exact (h A hA).1.lt p hpA y hyA
  · intro p hp q hq hpq
    obtain ⟨A, hA, hpA, hqA⟩ := h𝒜 p hp q hq
    exact hcov hA ((h A hA).1.inter p hpA q hqA hpq) fun y y' hyy hy ↦
      ⟨(hyy p hpA).1 hy.1, (hyy q hqA).1 hy.2⟩
  · intro p hp q hq hpq
    obtain ⟨A, hA, hpA, hqA⟩ := h𝒜 p hp q hq
    exact hcov hA ((h A hA).1.diff p hpA q hqA hpq) fun y y' hyy hy ↦
      ⟨(hyy p hpA).1 hy.1, fun h1 ↦ hy.2 ((hyy q hqA).2 h1)⟩
  · intro p hp
    obtain ⟨A, hA, hpA, -⟩ := h𝒜 p hp p hp
    refine ((h A hA).1.pos p hpA).imp id fun ⟨ε, S, h1, h2, h3⟩ ↦ ⟨ε, S, h1, ?_, h3⟩
    exact h2.trans (h A hA).2.1
  · obtain ⟨p, hp⟩ := hne
    obtain ⟨A, hA, -⟩ := h𝒜 p hp p hp
    obtain ⟨h1, h2, h3⟩ := h A hA
    obtain ⟨t, ht, h0, htop⟩ := h1.top
    refine ⟨t, h2 ht, h0, fun y hy ↦ ?_⟩
    obtain ⟨y', hy', hyy⟩ := h3 y hy
    exact (hyy t ht).2 (htop y' hy')

end TopologyByExample.OpenProblems.Resolved.ConeSystem

end
