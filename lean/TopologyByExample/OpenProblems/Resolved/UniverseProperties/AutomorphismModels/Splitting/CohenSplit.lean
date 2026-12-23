/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.Fillers

/-!
# A Cohen real splits unfilled towers

Let `H` be generic over `N` for a preorder which is equivalent to Cohen forcing, and let `A` be an
increasing sequence of sets in `N` with union `ω`. The rank of `i` is the least `k` with `i ∈ A k`.
The bits of the Cohen real are arranged in a matrix. Let `c` be the set of all `i` such that the
first `i + 1` bits in the row given by the rank of `i` are `1`, and `c'` the same with `0`. Then `c`
and `c'` are disjoint and have finite intersections with all `A k`, and if a tower of functions in
`N` whose domains have finite intersections with all `A k` has no filler in `N`, then its
restrictions to `c` and to `c'` have no fillers in the extension (`exists_split_cohen`).

For a condition decides only finitely many rows. So it can be extended so as to put any two given
points of large rank into `c`. If a condition forces the restriction of a term to `c` into a filler,
up to a finite set, then the points of large rank of the term are pairwise compatible with the
points obtained in the same way from other terms and the same condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.OCAZFC Forcing.PartitionForcing Forcing.FilterMiller
  IndependentSplitting

/-! ### Finite conditions -/

/-- The condition `s` extends `t`. The first coordinate is the number of bits that are decided. -/
@[expose] def Above (s t : ℕ × Finset ℕ) : Prop := t.1 ≤ s.1 ∧ ∀ i < t.1, (i ∈ s.2 ↔ i ∈ t.2)

/-- The bit `m` is decided by `s`, with value `b`. -/
@[expose] def Dec (b : Prop) (s : ℕ × Finset ℕ) (m : ℕ) : Prop := m < s.1 ∧ (m ∈ s.2 ↔ b)

/-- The number `i` has rank `k` with respect to the sequence `A`. -/
@[expose] def Rank (A : ℕ → Set ℕ) (k i : ℕ) : Prop := i ∈ A k ∧ ∀ l < k, i ∉ A l

/-- The condition puts `i` into the set given by the rows with value `b`. -/
@[expose] def Keeps (A : ℕ → Set ℕ) (b : Prop) (s : ℕ × Finset ℕ) (i : ℕ) : Prop :=
  ∀ k, Rank A k i → ∀ j ≤ i, Dec b s (Nat.pair k j)

theorem Dec.mono {b : Prop} {s t : ℕ × Finset ℕ} {m : ℕ} (h : Dec b t m) (hs : Above s t) :
    Dec b s m := ⟨h.1.trans_le hs.1, (hs.2 m h.1).trans h.2⟩

theorem Keeps.mono {A : ℕ → Set ℕ} {b : Prop} {s t : ℕ × Finset ℕ} {i : ℕ} (h : Keeps A b t i)
    (hs : Above s t) : Keeps A b s i := fun k hk j hj ↦ (h k hk j hj).mono hs

/-- Conditions can be extended with constant values. -/
theorem exists_above (b : Prop) (s : ℕ × Finset ℕ) (L : ℕ) :
    ∃ s', Above s' s ∧ ∀ m, s.1 ≤ m → m < L → Dec b s' m := by
  classical
  refine ⟨(max L s.1, s.2.filter (· < s.1) ∪ (Finset.Ico s.1 (max L s.1)).filter fun _ ↦ b),
    ⟨le_max_right _ _, fun i hi ↦ ?_⟩, fun m h1 h2 ↦ ⟨h2.trans_le (le_max_left _ _), ?_⟩⟩
  · simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_Ico]
    exact ⟨fun h ↦ h.elim (·.1) fun h ↦ (not_le.mpr hi h.1.1).elim, fun h ↦ .inl ⟨h, hi⟩⟩
  · simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_Ico]
    exact ⟨fun h ↦ h.elim (fun h ↦ (not_le.mpr h.2 h1).elim) (·.2),
      fun h ↦ .inr ⟨⟨h1, h2.trans_le (le_max_left _ _)⟩, h⟩⟩

theorem exists_rank {A : ℕ → Set ℕ} (hu : ∀ i, ∃ k, i ∈ A k) (i : ℕ) : ∃ k, Rank A k i := by
  classical
  exact ⟨Nat.find (hu i), Nat.find_spec (hu i), fun l hl ↦ Nat.find_min (hu i) hl⟩

theorem Rank.unique {A : ℕ → Set ℕ} {i k l : ℕ} (h : Rank A k i) (h' : Rank A l i) : k = l :=
  le_antisymm (not_lt.mp fun hlt ↦ h.2 l hlt h'.1) (not_lt.mp fun hlt ↦ h'.2 k hlt h.1)

/-- Two points whose ranks are at least the length of a condition can both be put into the set. -/
theorem exists_keeps {A : ℕ → Set ℕ} (hu : ∀ i, ∃ k, i ∈ A k) (b : Prop) (s : ℕ × Finset ℕ)
    {i i' : ℕ} (hi : ∀ k, Rank A k i → s.1 ≤ k) (hi' : ∀ k, Rank A k i' → s.1 ≤ k) :
    ∃ s', Above s' s ∧ Keeps A b s' i ∧ Keeps A b s' i' := by
  obtain ⟨k, hk⟩ := exists_rank hu i
  obtain ⟨k', hk'⟩ := exists_rank hu i'
  obtain ⟨s', h1, h2⟩ := exists_above b s (max (Nat.pair k i) (Nat.pair k' i') + 1)
  refine ⟨s', h1, fun l hl j hj ↦ ?_, fun l hl j hj ↦ ?_⟩
  · obtain rfl := hl.unique hk
    refine h2 _ ((hi _ hl).trans (Nat.left_le_pair _ _)) (Nat.lt_succ_of_le (le_trans ?_
      (le_max_left _ _)))
    rcases hj.lt_or_eq with h | rfl
    exacts [(Nat.pair_lt_pair_right _ h).le, le_rfl]
  · obtain rfl := hl.unique hk'
    refine h2 _ ((hi' _ hl).trans (Nat.left_le_pair _ _)) (Nat.lt_succ_of_le (le_trans ?_
      (le_max_right _ _)))
    rcases hj.lt_or_eq with h | rfl
    exacts [(Nat.pair_lt_pair_right _ h).le, le_rfl]

/-! ### Preorders equivalent to Cohen forcing -/

/-- The finite condition given by an element of the preorder. -/
@[expose] noncomputable def finCond (e p : ZFSet.{u}) : ℕ × Finset ℕ :=
  de (ℕ × Finset ℕ) (apply e p)

/-- The map `e` shows that the preorder `R` of `P` is equivalent to Cohen forcing. -/
structure CohenRel (N : Set ZFSet.{u}) (P R e : ZFSet.{u}) : Prop where
  mem : e ∈ N
  func : ZFSet.IsFunc P ZFSet.omega e
  le_iff : ∀ p ∈ P, ∀ q ∈ P, ZFSet.pair q p ∈ R ↔ Above (finCond e q) (finCond e p)
  surj : ∀ s, ∃ p ∈ P, finCond e p = s

theorem Above.refl (s : ℕ × Finset ℕ) : Above s s := ⟨le_rfl, fun _ _ ↦ Iff.rfl⟩

theorem CohenRel.linked {N : Set ZFSet.{u}} {P R e : ZFSet.{u}} (h : CohenRel N P R e) :
    LinkedRel N P R := by
  refine ⟨e, h.mem, fun p hp ↦ ⟨_, apply_mem_codomain h.func hp,
    (pair_mem_iff_apply h.func hp).mpr rfl⟩, fun n _ p hp q hq h1 h2 ↦ ⟨p, hp, ?_, ?_⟩⟩
  · exact (h.le_iff p hp p hp).mpr (.refl _)
  · refine (h.le_iff q hq p hp).mpr ?_
    rw [finCond, finCond, ← (pair_mem_iff_apply h.func hp).mp h1,
      ← (pair_mem_iff_apply h.func hq).mp h2]
    exact .refl _

section Definability

variable {N : Set ZFSet.{u}} [TransitiveModel N] {e : ZFSet.{u}} {A : ℕ → Set ℕ}

theorem finCond_term (he : e ∈ N) (j : ℕ) : Term N (fun ρ ↦ finCond e (ρ j)) := by
  have hr := ran_mem he
  refine .ofDef ⟨fun ρ hρ ↦ apply_mem he (hρ j), ?_⟩
  have h : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
      (∀ z ∈ ρ 0, ∃ b ∈ ran e, ZFSet.pair (ρ (j + 1)) b ∈ e ∧ z ∈ b) ∧
        ∀ b ∈ ran e, ZFSet.pair (ρ (j + 1)) b ∈ e → ∀ z ∈ b, z ∈ ρ 0) := by zfdef
  refine h.of_iff fun ρ _ ↦ ?_
  have hm (z : ZFSet.{u}) : z ∈ apply e (ρ (j + 1)) ↔
      ∃ b ∈ ran e, ZFSet.pair (ρ (j + 1)) b ∈ e ∧ z ∈ b := by
    rw [apply, ZFSet.mem_sUnion]
    simp only [ZFSet.mem_sep, and_assoc]
  constructor
  · rintro ⟨h1, h2⟩
    ext z
    rw [hm]
    exact ⟨h1 z, fun ⟨b, hb, h3, h4⟩ ↦ h2 b hb h3 z h4⟩
  · intro h1
    rw [h1]
    exact ⟨fun z hz ↦ (hm z).mp hz, fun b hb h3 z hz ↦ (hm z).mpr ⟨b, hb, h3, hz⟩⟩

theorem dec_def (b : Prop) {s : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} {m : (ℕ → ZFSet.{u}) → ℕ}
    (hs : Term N s) (hm : Term N m) : DefinablePred N (fun ρ ↦ Dec b (s ρ) (m ρ)) :=
  .and (Term.lt hm hs.fst) (.iff (Term.finMem hm hs.snd) (.prop' b))

theorem rank_def (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1}) {k i : (ℕ → ZFSet.{u}) → ℕ}
    (hk : Term N k) (hi : Term N i) : DefinablePred N (fun ρ ↦ Rank A (k ρ) (i ρ)) := by
  have h {k i : (ℕ → ZFSet.{u}) → ℕ} (hk : Term N k) (hi : Term N i) :
      DefinablePred N (fun ρ ↦ i ρ ∈ A (k ρ)) :=
    (Term.mem (.prodMk hk hi) (.const hA)).of_iff fun _ _ ↦ Iff.rfl
  exact .and (h hk hi) (all_coded (.imp (Term.lt (.ofDef (.var 0)) hk.shift)
    (.not (h (.ofDef (.var 0)) hi.shift))))

theorem keeps_def (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1}) (b : Prop)
    {s : (ℕ → ZFSet.{u}) → ℕ × Finset ℕ} {i : (ℕ → ZFSet.{u}) → ℕ} (hs : Term N s)
    (hi : Term N i) : DefinablePred N (fun ρ ↦ Keeps A b (s ρ) (i ρ)) :=
  all_coded (.imp (rank_def hA (.ofDef (.var 0)) hi.shift) (all_coded (.imp
    (Term.le (.ofDef (.var 0)) hi.shift.shift) (dec_def b hs.shift.shift
      (.natPair (.ofDef (.var 1)) (.ofDef (.var 0)))))))

end Definability

section Extension

variable {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N'] {P R S e : ZFSet.{u}}
  {H : Set ZFSet.{u}} {A : ℕ → Set ℕ}

/-- The set given by the rows with value `b`. -/
@[expose] def cut (A : ℕ → Set ℕ) (H : Set ZFSet.{u}) (e : ZFSet.{u}) (b : Prop) : Set ℕ :=
  {i | ∃ q ∈ H, Keeps A b (finCond e q) i}

theorem cut_disjoint (hX : IsGenExt N N' P R H) (hC : CohenRel N P R e)
    (hu : ∀ i, ∃ k, i ∈ A k) : Disjoint (cut A H e True) (cut A H e False) := by
  refine Set.disjoint_left.mpr fun i ⟨q, hq, h⟩ ⟨q', hq', h'⟩ ↦ ?_
  obtain ⟨r, hr, h1, h2⟩ := hX.directed q hq q' hq'
  have hs := hX.subset
  obtain ⟨k, hk⟩ := exists_rank hu i
  have h3 := (h.mono ((hC.le_iff q (hs q hq) r (hs r hr)).mp h1)) k hk 0 i.zero_le
  have h4 := (h'.mono ((hC.le_iff q' (hs q' hq') r (hs r hr)).mp h2)) k hk 0 i.zero_le
  exact h4.2.mp (h3.2.mpr trivial)

theorem cut_orth (hX : IsGenExt N N' P R H) (hC : CohenRel N P R e) (b : Prop) :
    Orth A (cut A H e b) := by
  have hbound (k : ℕ) : ∃ J, ∀ i ∈ cut A H e b, Rank A k i → i < J := by
    obtain ⟨q, hq, j, hj⟩ := hX.meets_dense
      (Φ := fun q ↦ ∃ j, Dec (¬ b) (finCond e q) (Nat.pair k j))
      (ex_coded (dec_def _ (finCond_term hC.mem 1) (.natPair (.const k) (.ofDef (.var 0)))))
      fun q hq ↦ by
        obtain ⟨s, h1, h2⟩ := exists_above (¬ b) (finCond e q) (Nat.pair k (finCond e q).1 + 1)
        obtain ⟨q', hq', rfl⟩ := hC.surj s
        exact ⟨q', hq', (hC.le_iff q hq q' hq').mpr h1, _, h2 _ (Nat.right_le_pair _ _)
          (Nat.lt_succ_self _)⟩
    refine ⟨j, fun i ⟨q', hq', h⟩ hk ↦ not_le.mp fun hji ↦ ?_⟩
    obtain ⟨r, hr, h1, h2⟩ := hX.directed q hq q' hq'
    have hs := hX.subset
    have h3 := hj.mono ((hC.le_iff q (hs q hq) r (hs r hr)).mp h1)
    have h4 := (h.mono ((hC.le_iff q' (hs q' hq') r (hs r hr)).mp h2)) k hk j hji
    exact iff_not_self (h4.2.symm.trans h3.2)
  choose J hJ using hbound
  intro n
  refine ((Set.finite_Iic n).biUnion fun k _ ↦ Set.finite_Iio (J k)).subset fun i ⟨hi, hin⟩ ↦ ?_
  obtain ⟨k, hk⟩ := exists_rank (A := fun k ↦ A k ∪ {_i | n < k})
    (fun i ↦ ⟨n + 1, .inr n.lt_succ_self⟩) i
  have hkn : k ≤ n := not_lt.mp fun h ↦ hk.2 n h (.inl hin)
  exact mem_biUnion hkn (hJ k i hi ⟨hk.1.resolve_right (not_lt.mpr hkn),
    fun l hl h ↦ hk.2 l hl (.inl h)⟩)

theorem cut_real (hX : IsGenExt N N' P R H) (hC : CohenRel N P R e)
    (hH : ∃ X ∈ N', ∀ p, p ∈ X ↔ p ∈ H) (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1})
    (b : Prop) : FilterMiller.Real N' (cut A H e b) := by
  obtain ⟨X, hXN, hXH⟩ := hH
  have hN := hX.subset_model
  have h : DefinablePred N' (fun ρ : ℕ → ZFSet.{u} ↦ Keeps A b (finCond e (ρ 0)) (de ℕ (ρ 1))) :=
    keeps_def (hN hA) b (finCond_term (hN hC.mem) 0) (.ofDef (.var 1))
  have h' : STerm N' (fun _ : ℕ → ZFSet.{u} ↦ {i | ∃ q ∈ X, Keeps A b (finCond e q) i}) := by
    have : DefinablePred N' (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q ∈ X,
        Keeps A b (finCond e q) (de ℕ (ρ 0))) :=
      by zfdef [h]
    exact this
  simpa only [cut, hXH] using h'.real

/-- The restriction of an unfilled tower to the set given by the Cohen real has no filler. -/
theorem cut_unfilled (hX : IsGenExt N N' P R H) (hC : CohenRel N P R e)
    (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1}) (hm : Monotone A)
    (hu : ∀ i, ∃ k, i ∈ A k) (hS : FunTower N S) (hSu : Unfilled N N S)
    (hd : ∀ ξ ∈ aleph1In N, Orth A (domain (term S ξ))) (b : Prop) :
    UnfilledOn N N' S (cut A H e b) := by
  intro r hr hri
  by_contra! hno
  obtain ⟨Y, hY, hYm, hT, q₀, hq₀, hc⟩ := hX.exists_consistent hr hri
  have hP := hX.P_mem
  have hR := hX.R_mem
  have he := hC.mem
  have hs := hX.subset
  have hq₀P := hs q₀ hq₀
  have hq₀N := trans hP hq₀P
  have ht := hX.le_trans
  let U (k : ZFSet.{u}) : Set (ℕ × ℕ) := {p | ∃ q ∈ P,
    (ZFSet.pair q q₀ ∈ R ∧ ZFSet.pair q k ∈ e) ∧
    (∀ n, Rank A n p.1 → (finCond e q).1 ≤ n) ∧ ∀ q' ∈ P, ZFSet.pair q' q ∈ R →
      Keeps A b (finCond e q') p.1 → p ∈ forced P R Y q'}
  have w (i : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ i)) := .ofDef (.var i)
  have hU : STerm N (fun ρ ↦ U (ρ 0)) := by
    have h1 := mem_forced_def hP hR hY 2 0
    have h2 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
        Keeps A b (finCond e (ρ 0)) (de (ℕ × ℕ) (ρ 2)).1) :=
      keeps_def hA b (finCond_term he 0) (w 2).fst
    have h3 : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦
        ∀ n, Rank A n (de (ℕ × ℕ) (ρ 1)).1 → (finCond e (ρ 0)).1 ≤ n) :=
      all_coded (.imp (rank_def hA (.ofDef (.var 0)) (w 2).fst)
        (Term.le (finCond_term he 1).fst (.ofDef (.var 0))))
    have h' : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ ∃ q ∈ P, (ZFSet.pair q q₀ ∈ R ∧
        ZFSet.pair q (ρ 1) ∈ e) ∧ (∀ n, Rank A n (de (ℕ × ℕ) (ρ 0)).1 → (finCond e q).1 ≤ n) ∧
          ∀ q' ∈ P, ZFSet.pair q' q ∈ R → Keeps A b (finCond e q') (de (ℕ × ℕ) (ρ 0)).1 →
            de (ℕ × ℕ) (ρ 0) ∈ forced P R Y q') := by zfdef [h1, h2, h3]
    exact h'
  obtain ⟨k, hk, h⟩ := hS.exists_single omega_mem isCountableIn_omega hU fun ξ hξ ↦ by
    have hξr := hS.real hξ
    -- some condition forces the restriction of the term into the filler up to a finite set
    obtain ⟨q, hq, hqq, n, hn⟩ : ∃ q ∈ P, ZFSet.pair q q₀ ∈ R ∧ ∃ n : ℕ, ∀ p ∈ term S ξ,
        n ≤ Coded.enc p → ∀ q' ∈ P, ZFSet.pair q' q ∈ R → Keeps A b (finCond e q') p.1 →
          p ∈ forced P R Y q' := by
      by_contra! hbad
      obtain ⟨n, hn⟩ := ((hno ξ hξ).image Coded.enc).bddAbove
      obtain ⟨s, hsH, -, p, hp, hpn, hps, hpY⟩ := hX.meets_below (Φ := fun s ↦ ∃ p : ℕ × ℕ,
        p ∈ term S ξ ∧ n + 1 ≤ Coded.enc p ∧ Keeps A b (finCond e s) p.1 ∧
          ∀ s' ∈ P, ZFSet.pair s' s ∈ R → p ∉ tab Y s') (by
        have h := mem_tab_def hY 1 0
        refine ex_coded (P := fun p ρ ↦ p ∈ term S ξ ∧ n + 1 ≤ Coded.enc p ∧
          Keeps A b (finCond e (ρ 0)) p.1 ∧ ∀ s' ∈ P, ZFSet.pair s' (ρ 0) ∈ R → p ∉ tab Y s')
          (.and (Term.mem (w 0) (.const hξr)) (.and (Term.le (.const _) (Term.enc (w 0)))
            (.and (keeps_def hA b (finCond_term he 1) (w 0).fst) ?_)))
        zfdef [h]) hq₀ fun q hq hqq ↦ by
          obtain ⟨p, hp, hpn, q', hq', h1, h2, h3⟩ := hbad q hq hqq (n + 1)
          obtain ⟨s, hs, h4, h5⟩ := exists_not_tab h3
          exact ⟨s, hs, ht s hs q' hq' q hq h4 h1, p, hp, hpn,
            h2.mono ((hC.le_iff q' hq' s hs).mp h4), h5⟩
      have hpr : p ∈ r := by
        by_contra h1
        have := hn (mem_image_of_mem _ ⟨hp, ⟨s, hsH, hps⟩, h1⟩)
        omega
      obtain ⟨q₁, hq₁, h1⟩ := (hT p).mp hpr
      obtain ⟨s', hs', h2, h3⟩ := hX.directed s hsH q₁ hq₁
      exact hpY s' (hs s' hs') h2 (hYm q₁ (hs q₁ hq₁) s' (hs s' hs') h3 h1)
    refine ⟨_, apply_mem_codomain hC.func hq, ?_⟩
    have h1 : {p : ℕ × ℕ | p ∈ term S ξ ∧ p.1 ∈ A (finCond e q).1}.Finite :=
      Set.Finite.of_finite_image ((hd ξ hξ (finCond e q).1).subset (by
        rintro _ ⟨p, ⟨hp, hpA⟩, rfl⟩
        exact ⟨⟨p.2, hp⟩, hpA⟩)) fun p hp p' hp' h ↦
          Prod.ext h ((hS.inj ξ hξ p hp.1 p' hp'.1).mp h)
    have h2 : {p : ℕ × ℕ | Coded.enc p < n}.Finite := finite_of_enc_lt fun _ h ↦ h
    refine (h1.union h2).subset fun p ⟨hp, hpU⟩ ↦ ?_
    by_contra hp'
    rw [mem_union, not_or] at hp'
    refine hpU ⟨q, hq, ⟨hqq, (pair_mem_iff_apply hC.func hq).mpr rfl⟩, fun l hl ↦ ?_,
      hn p hp (not_lt.mp hp'.2)⟩
    exact not_lt.mp fun h ↦ hp'.1 ⟨hp, hm h.le hl.1⟩
  have hUr : FilterMiller.Real N (U k) :=
    hU.real_of (ρ := fun _ ↦ k) fun _ ↦ trans (omega_mem (M := N)) hk
  obtain ⟨ξ, hξ, h1⟩ := hSu _ hUr fun p ⟨q, hq, ⟨hqq, hqk⟩, hpA, hp⟩ p'
      ⟨q', hq', ⟨_, hqk'⟩, hpA', hp'⟩ ↦ by
    have hqe : finCond e q' = finCond e q := by
      rw [finCond, finCond, ← (pair_mem_iff_apply hC.func hq).mp hqk,
        ← (pair_mem_iff_apply hC.func hq').mp hqk']
    rw [hqe] at hpA'
    obtain ⟨s, h2, h3, h4⟩ := exists_keeps hu b (finCond e q) hpA hpA'
    obtain ⟨t, htP, rfl⟩ := hC.surj s
    have h5 := (hC.le_iff q hq t htP).mpr h2
    have h6 := (hC.le_iff q' hq' t htP).mpr (hqe ▸ h2)
    obtain ⟨s₁, hs₁, h7, h8⟩ := hp t htP h5 h3 t htP (hX.le_refl t htP)
    obtain ⟨s₂, hs₂, h9, h10⟩ := hp' t htP h6 h4 s₁ hs₁ h7
    exact hc s₂ hs₂ (ht s₂ hs₂ q hq q₀ hq₀P (ht s₂ hs₂ t htP q hq (ht s₂ hs₂ s₁ hs₁ t htP h9 h7)
      h5) hqq) p (hYm s₁ hs₁ s₂ hs₂ h9 h8) p' h10
  exact h1 (h ξ hξ)

/-- **Cohen reals split unfilled towers.** -/
theorem exists_split_cohen (hX : IsGenExt N N' P R H) (hC : CohenRel N P R e)
    (hH : ∃ X ∈ N', ∀ p, p ∈ X ↔ p ∈ H) (hA : FilterMiller.Real N {p : ℕ × ℕ | p.2 ∈ A p.1})
    (hm : Monotone A) (hu : ∀ i, ∃ k, i ∈ A k) (hS : FunTower N S) (hSu : Unfilled N N S)
    (hd : ∀ ξ ∈ aleph1In N, Orth A (domain (term S ξ))) :
    ∃ c c', FilterMiller.Real N' c ∧ FilterMiller.Real N' c' ∧ Disjoint c c' ∧ Orth A c ∧
      Orth A c' ∧ UnfilledOn N N' S c ∧ UnfilledOn N N' S c' :=
  ⟨_, _, cut_real hX hC hH hA True, cut_real hX hC hH hA False, cut_disjoint hX hC hu,
    cut_orth hX hC _, cut_orth hX hC _, cut_unfilled hX hC hA hm hu hS hSu hd _,
    cut_unfilled hX hC hA hm hu hS hSu hd _⟩

end Extension

end TopologyByExample.TrivialAutomorphisms
