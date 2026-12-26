/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedCountable
public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# The Banach–Mazur game on a function space and the moving-off game

Let `X` be an infinite pseudocompact Tychonoff space in which every countable set is closed and
discrete. The second player wins the game `G₁(Ω*, Γ*)` on `X` by choosing pairwise disjoint sets,
since compact subsets of `X` are finite and countable subsets are discrete. But the first player
wins the Banach–Mazur game on `C(X, ℝ)` with the compact-open topology, by making the functions
unbounded. So the characterizations of the Banach–Mazur game by this game, which hold for locally
compact spaces by theorems of G. Gruenhage and D. K. Ma, fail for Tychonoff spaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MovingOff

open Opit2Ch01To17

/-- Each point can be isolated from each sequence. -/
abbrev Sep (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (s : ℕ → X) (y : X), ∃ O, IsOpen O ∧ y ∈ O ∧ ∀ n, s n ∈ O → s n = y

/-- There is an infinite pseudocompact Tychonoff space in which points can be isolated from
sequences. -/
theorem exists_space : ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧ Infinite X ∧ Sep X ∧
    ∀ h : C(X, ℝ), ∃ M, ∀ x, |h x| ≤ M := by
  obtain ⟨B, X, hB, hinf, hX, hs⟩ := ClosedCountable.exists_set
  have hsep : Sep X := fun s y => by
    obtain ⟨b, hb, h⟩ := hs (fun n => (s n).val) y.val (fun n => (s n).property) y.property
    refine ⟨{x | x.val b = true}, ?_, hb, fun n hn => Subtype.ext (h n hn)⟩
    have hc : Continuous fun x : X => x.val b := (continuous_apply b).comp continuous_subtypeVal
    exact hc.isOpen_preimage _ (isOpen_discrete ({true} : Set Bool))
  refine ⟨X, inferInstance, inferInstance, hinf.to_subtype, hsep,
    fun h => ClosedCountable.bounded hX h.continuous⟩

variable {X : Type} [TopologicalSpace X]

theorem finite_of_isCompact (hsep : Sep X) {K : Set X} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  let s := (Set.not_finite.1 hinf |> Set.Infinite.natEmbedding K)
  obtain ⟨y, -, hy⟩ := hK.exists_mapClusterPt (f := atTop) (u := fun n => (s n).val)
    (by simp)
  obtain ⟨O, hO, hyO, h⟩ := hsep (fun n => (s n).val) y
  have hf := hy.frequently (hO.mem_nhds hyO)
  obtain ⟨m, -, hm⟩ := frequently_atTop.1 hf 0
  obtain ⟨n, hn, hn'⟩ := frequently_atTop.1 hf (m + 1)
  have : m = n := s.injective (Subtype.ext ((h m hm).trans (h n hn').symm))
  omega

/-! ### The selection game -/

open Classical in
/-- A member of a family that is disjoint from a given set. -/
noncomputable def pick (ℱ : Set (Set X)) (L : Set X) : Set X :=
  if h : ∃ K ∈ ℱ, Disjoint L K then h.choose else ∅

/-- The union of the first moves. -/
noncomputable def used (A : ℕ → Set (Set X)) : ℕ → Set X
  | 0 => ∅
  | n + 1 => used A n ∪ pick (A n) (used A n)

omit [TopologicalSpace X] in
theorem used_congr {A A' : ℕ → Set (Set X)} (n : ℕ) (h : ∀ i < n, A i = A' i) :
    used A n = used A' n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [used, used, ih fun i hi => h i (by omega), h n (by omega)]

theorem twoWins (hsep : Sep X) :
    TwoWinsG1 (compactAvoidingFamilies X) (locallyFiniteCompactFamilies X) := by
  classical
  let ext : ∀ n : ℕ, (Fin (n + 1) → Set (Set X)) → ℕ → Set (Set X) := fun n h i =>
    if hi : i < n + 1 then h ⟨i, hi⟩ else ∅
  refine ⟨fun n h => pick (ext n h n) (used (ext n h) n), fun A hA => ?_⟩
  have hext : ∀ n i, i ≤ n → ext n (fun i => A i.val) i = A i := fun n i hi =>
    dite_eq_left (Nat.lt_succ_of_le hi)
  have hmove : ∀ n, pick (ext n (fun i => A i.val) n) (used (ext n fun i => A i.val) n) =
      pick (A n) (used A n) := fun n => by
    rw [hext n n le_rfl, used_congr n fun i hi => hext n i hi.le]
  simp only [hmove]
  have hspec : ∀ n L, IsCompact L → pick (A n) L ∈ A n ∧ Disjoint L (pick (A n) L) := by
    intro n L hL
    have h := (hA n).2 L hL
    rw [pick, dite_eq_left h]
    exact h.choose_spec
  have hused : ∀ n, IsCompact (used A n) := fun n => by
    induction n with
    | zero => exact isCompact_empty
    | succ n ih => exact ih.union ((hA n).1 _ (hspec n _ ih).1).1
  let K : ℕ → Set X := fun n => pick (A n) (used A n)
  have hKA : ∀ n, K n ∈ A n := fun n => (hspec n _ (hused n)).1
  have hKc : ∀ n, IsCompact (K n) ∧ (K n).Nonempty := fun n => (hA n).1 _ (hKA n)
  have hsub : ∀ m n, m < n → K m ⊆ used A n := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact subset_union_right
    | succ n _ ih => exact ih.trans subset_union_left
  have hlt : ∀ m n, m < n → Disjoint (K m) (K n) := fun m n hmn =>
    (hspec n _ (hused n)).2.mono_left (hsub m n hmn)
  have hdisj : ∀ x m n, x ∈ K m → x ∈ K n → m = n := fun x m n hm hn => by
    rcases lt_trichotomy m n with h | h | h
    · exact (disjoint_left.1 (hlt m n h) hm hn).elim
    · exact h
    · exact (disjoint_left.1 (hlt n m h) hn hm).elim
  refine ⟨hKA, ⟨⟨?_, fun L hL => ?_⟩, fun x => ?_⟩⟩
  · rintro _ ⟨n, rfl⟩
    exact hKc n
  · by_contra hne
    have h : ∀ n, ∃ x ∈ L, x ∈ K n := fun n => by
      by_contra h
      exact hne ⟨_, mem_range_self n, disjoint_left.2 fun x hx hn => h ⟨x, hx, hn⟩⟩
    choose f hfL hfK using h
    have hinj : Function.Injective f := fun m n hmn => hdisj _ _ _ (hfK m) (hmn ▸ hfK n)
    exact infinite_of_injective_forall_mem hinj hfL (finite_of_isCompact hsep hL)
  · have hco : (⋃ n, K n).Countable :=
      countable_iUnion fun n => (finite_of_isCompact hsep (hKc n).1).countable
    obtain ⟨y, hy⟩ := (hKc 0).2
    obtain ⟨s, hs⟩ := hco.exists_eq_range ⟨y, mem_iUnion.2 ⟨0, hy⟩⟩
    obtain ⟨O, hO, hxO, h⟩ := hsep s x
    refine ⟨O, hO.mem_nhds hxO, Set.Subsingleton.finite ?_⟩
    have hmem : ∀ n, (K n ∩ O).Nonempty → x ∈ K n := by
      rintro n ⟨z, hz, hzO⟩
      obtain ⟨m, rfl⟩ := hs.le (mem_iUnion.2 ⟨n, hz⟩)
      exact h m hzO ▸ hz
    rintro ⟨_, m, rfl⟩ hm ⟨_, n, rfl⟩ hn
    have := hdisj x m n (hmem m hm) (hmem n hn)
    subst this
    rfl

private theorem exists_history {α : Type} (G : ∀ n : ℕ, (Fin n → α) → α) :
    ∃ t : ℕ → α, ∀ n, t n = G n fun i => t i.val :=
  ⟨fun n => Nat.strongRec (fun n ih => G n fun i => ih i.val i.isLt) n,
    fun n => by
      beta_reduce
      rw [Nat.strongRec_eq]⟩

/-- The two players of `G₁` cannot both have winning strategies. -/
theorem not_both {α : Type} {𝒜 ℬ : Set (Set α)} (h1 : OneWinsG1 𝒜 ℬ) : ¬ TwoWinsG1 𝒜 ℬ := by
  rintro ⟨τ, hτ⟩
  obtain ⟨σ, hσ, hwin⟩ := h1
  obtain ⟨t, ht⟩ := exists_history fun n h =>
    τ n fun i => σ i.val fun j => h ⟨j.val, j.isLt.trans_le (Nat.le_of_lt_succ i.isLt)⟩
  obtain ⟨h1, h2⟩ := hτ (fun n => σ n fun j => t j.val) fun n => hσ n _
  simp only [← ht] at h1 h2
  exact hwin t h1 h2

/-! ### The Banach–Mazur game -/

theorem oneWinsBM [T35Space X] [Infinite X] (hsep : Sep X)
    (hb : ∀ h : C(X, ℝ), ∃ M, ∀ x, |h x| ≤ M) : OneWinsBM C(X, ℝ) := by
  classical
  have hO : ∀ n : ℕ, IsOpen {g : C(X, ℝ) | ∃ x, (n : ℝ) < g x} := fun n => by
    rw [ofPred_exists]
    exact isOpen_iUnion fun x => isOpen_lt continuous_const (continuous_eval_const x)
  have hne : ∀ (n : ℕ) (T : Set C(X, ℝ)), IsOpen T → T.Nonempty →
      (T ∩ {g | ∃ x, (n : ℝ) < g x}).Nonempty := by
    rintro n T hT ⟨f, hf⟩
    have h : ∀ F : Finset X, ∃ g : C(X, ℝ), (∀ x ∈ F, g x = f x) ∧ ∃ x, (n : ℝ) < g x := by
      intro F
      obtain ⟨x, hx⟩ := Infinite.exists_notMem_finset F
      obtain ⟨u, hu, hux, huF⟩ := CompletelyRegularSpace.completely_regular x (F : Set X)
        F.finite_toSet.isClosed hx
      let v : C(X, ℝ) := ⟨fun y => (u y : ℝ), continuous_subtypeVal.comp hu⟩
      refine ⟨f + (ContinuousMap.const X (n + 1 - f x)) * (1 - v), fun y hy => ?_, x, ?_⟩
      · have : v y = 1 := congrArg Subtype.val (huF hy)
        simp [this]
      · have : v x = 0 := congrArg Subtype.val hux
        simp [this]
    choose g hg hgx using h
    have hlim : Tendsto g atTop (𝓝 f) := by
      rw [ContinuousMap.tendsto_nhds_compactOpen]
      intro K hK U _ hKU
      have hfin := finite_of_isCompact hsep hK
      filter_upwards [eventually_ge_atTop hfin.toFinset] with F hF x hx
      rw [hg F x (hF (hfin.mem_toFinset.2 hx))]
      exact hKU hx
    obtain ⟨F, hF⟩ := (hlim.eventually (hT.mem_nhds hf)).exists
    exact ⟨g F, hF, hgx F⟩
  refine ⟨fun n => Nat.casesOn n (fun _ => univ)
    fun n h => h ⟨n, Nat.lt_succ_self n⟩ ∩ {g | ∃ x, (n : ℝ) < g x},
    ⟨isOpen_univ, univ_nonempty⟩, fun n h hh => ⟨(hh _).1.inter (hO n), hne n _ (hh _).1 (hh _).2,
      inter_subset_left⟩, fun T hT => ?_⟩
  refine eq_empty_of_forall_notMem fun h hh => ?_
  obtain ⟨M, hM⟩ := hb h
  obtain ⟨n, hn⟩ := exists_nat_gt M
  obtain ⟨x, hx⟩ := ((hT (n + 1)).2.2 (mem_iInter.1 hh (n + 1))).2
  exact (hn.trans hx).not_ge ((le_abs_self _).trans (hM x))

/-- The two players of the Banach–Mazur game cannot both have winning strategies. -/
theorem not_bothBM {Y : Type} [TopologicalSpace Y] (h1 : OneWinsBM Y) : ¬ TwoWinsBM Y := by
  rintro ⟨τ, hτ, hwin₂⟩
  obtain ⟨σ, hσ0, hσ, hwin₁⟩ := h1
  obtain ⟨t, ht⟩ := exists_history fun n h =>
    τ n fun i => σ i.val fun j => h ⟨j.val, j.isLt.trans_le (Nat.le_of_lt_succ i.isLt)⟩
  let O : ℕ → Set Y := fun n => σ n fun j => t j.val
  have ht' : ∀ n, t n = τ n fun i => O i.val := ht
  have hOt : ∀ n, (IsOpen (O n) ∧ (O n).Nonempty) ∧
      IsOpen (t n) ∧ (t n).Nonempty ∧ t n ⊆ O n := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      have hOn : IsOpen (O n) ∧ (O n).Nonempty := by
        cases n with
        | zero =>
          have : O 0 = σ 0 fun i => i.elim0 := congrArg (σ 0) (funext fun i => i.elim0)
          rw [this]
          exact hσ0
        | succ n =>
          have := hσ n (fun j => t j.val) fun i =>
            ⟨(ih i.val i.isLt).2.1, (ih i.val i.isLt).2.2.1⟩
          exact ⟨this.1, this.2.1⟩
      refine ⟨hOn, ?_⟩
      rw [ht' n]
      refine hτ n (fun i => O i.val) fun i => ?_
      rcases (Nat.le_of_lt_succ i.isLt).eq_or_lt with h | h
      · rw [h]
        exact hOn
      · exact (ih i.val h).1
  have h1 := hwin₁ t fun n => (hOt n).2
  have h2 := hwin₂ O (fun n => (hOt n).1) fun n => by
    rw [← ht' n]
    exact (hσ n (fun j => t j.val) fun i => ⟨(hOt i.val).2.1, (hOt i.val).2.2.1⟩).2.2
  simp only [← ht'] at h2
  exact h2.ne_empty h1

/-- The equivalence for the first player fails for a Tychonoff space. -/
theorem op2158 : ¬ GruenhageBanachMazurCkVsMovingOffOneStrategy := by
  intro h
  obtain ⟨X, _, _, _, hsep, hb⟩ := exists_space
  have hc : ¬ CompactSpace X := fun h => infinite_univ (finite_of_isCompact hsep h.isCompact_univ)
  exact (h X inferInstance hc).2 (fun h1 => not_both h1 (twoWins hsep)) (oneWinsBM hsep hb)

/-- The equivalence for the second player fails for a Tychonoff space. -/
theorem op2159 : ¬ GruenhageBanachMazurCkVsMovingOffTwoStrategy := by
  intro h
  obtain ⟨X, _, _, _, hsep, hb⟩ := exists_space
  have hc : ¬ CompactSpace X := fun h => infinite_univ (finite_of_isCompact hsep h.isCompact_univ)
  exact not_bothBM (oneWinsBM hsep hb) ((h X inferInstance hc).2 (twoWins hsep))

end TopologyByExample.OpenProblems.Resolved.MovingOff
