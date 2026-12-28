/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Operations
public import TopologyByExample.Forcing.Mathias.Coideal
public import TopologyByExample.Forcing.PPoint.Chain

/-!
# The coideal of a tower

Let `T` be a family of infinite sets of natural numbers which is directed downwards by almost
containment. The infinite sets which meet each member of `T` in an infinite set satisfy all
conditions on a selective coideal, except perhaps for the existence of diagonal intersections.
These exist if `T` has a countable cofinal subfamily, and also if for each decreasing sequence of
sets some member of `T` is a diagonal intersection up to a finite set, or has a finite
intersection with a member of the sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T A B S X Y f s k m : ZFSet.{u}}

/-- The sets which meet each member of `T` in an infinite set. -/
noncomputable def positive (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ ∀ S ∈ T, IsInfiniteSubOmega (A ∩ S)) (powersetIn N ZFSet.omega)

/-- The members of `positive N T`. -/
theorem mem_positive : A ∈ positive N T ↔ A ∈ N ∧ A ⊆ ZFSet.omega ∧
    ∀ S ∈ T, IsInfiniteSubOmega (A ∩ S) := by
  rw [positive, ZFSet.mem_sep, mem_powersetIn omega_mem, and_assoc]

/-- The set `S` is a diagonal intersection of the sequence `f` beyond `m`. -/
def Diagonal (f m S : ZFSet.{u}) : Prop :=
  (∀ k ∈ S, m ∈ k → k ∈ apply f ∅) ∧ ∀ a ∈ S, m ∈ a → ∀ k ∈ S, a ∈ k → k ∈ apply f (insert a a)

/-- A family of infinite sets directed downwards by almost containment. -/
structure AlmostDirected (N : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop where
  /-- The family belongs to the model. -/
  mem : T ∈ N
  /-- The set of all natural numbers is a member. -/
  top : ZFSet.omega ∈ T
  /-- The members are infinite. -/
  inf : ∀ S ∈ T, IsInfiniteSubOmega S
  /-- Two members almost contain a third one. -/
  dir : ∀ S ∈ T, ∀ S' ∈ T, ∃ S'' ∈ T, AlmostSubset S'' S ∧ AlmostSubset S'' S'

/-- The set `T` has a countable cofinal subfamily. -/
def HasCountableBase (N : Set ZFSet.{u}) (T : ZFSet.{u}) : Prop :=
  ∃ s ∈ N, ZFSet.IsFunc ZFSet.omega T s ∧ ∀ S ∈ T, ∃ n : ℕ, AlmostSubset (apply s (zfNat n)) S

/-- A smallest member gives a countable base. -/
theorem hasCountableBase_of_min (hTN : T ∈ N) (hA : A ∈ T) (h : ∀ B ∈ T, AlmostSubset A B) :
    HasCountableBase N T := by
  have hAN := trans hTN hA
  have hf : ZFSet.IsFunc ZFSet.omega T (ZFSet.prod ZFSet.omega {A}) := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ⟨A, ZFSet.pair_mem_prod.mpr
      ⟨hn, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨n, hn, B, hB, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mp hB ▸ hA⟩
  refine ⟨_, prod_mem omega_mem (singleton_mem hAN), hf, fun B hB ↦ ⟨0, ?_⟩⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) (ZFSet.pair_mem_prod.mpr
    ⟨zfNat_mem_omega 0, ZFSet.mem_singleton.mpr rfl⟩)]
  exact h B hB

/-- For each sequence some member of `T` is a diagonal intersection, or almost disjoint from some
member of the sequence. -/
def DecidesSequences (N : Set ZFSet.{u}) [TransitiveModel N] (T : ZFSet.{u}) : Prop :=
  ∀ f ∈ N, ZFSet.IsFunc ZFSet.omega (powersetIn N ZFSet.omega) f →
    (∀ n : ℕ, apply f (zfNat (n + 1)) ⊆ apply f (zfNat n)) → ∃ S ∈ T,
      (∃ n : ℕ, ¬ IsInfiniteSubOmega (apply f (zfNat n) ∩ S)) ∨ ∃ m ∈ ZFSet.omega, Diagonal f m S

omit [TransitiveModel N] in
/-- If an infinite set is the union of two sets, one of them is infinite. -/
theorem inf_or_of_union (h : IsInfiniteSubOmega X) (hXY : ∀ k ∈ X, k ∈ A ∨ k ∈ B)
    (hA : A ⊆ ZFSet.omega) (hB : B ⊆ ZFSet.omega) :
    IsInfiniteSubOmega A ∨ IsInfiniteSubOmega B := by
  by_contra hno
  rw [not_or] at hno
  obtain ⟨h1, h2⟩ := hno
  have hb {C : ZFSet.{u}} (hC : C ⊆ ZFSet.omega) (h : ¬ IsInfiniteSubOmega C) :
      ∃ n : ℕ, ∀ k ∈ C, zfNat n ∉ k := by
    by_contra hno
    push Not at hno
    exact h ⟨hC, fun n hn ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact hno n⟩
  obtain ⟨a, ha⟩ := hb hA h1
  obtain ⟨b, hb⟩ := hb hB h2
  obtain ⟨k, hk, hlt⟩ := h.2 _ (zfNat_mem_omega (max a b))
  have hko := h.1 hk
  have hle {n : ℕ} (hn : n ≤ max a b) : zfNat n ∈ k := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hko
    exact zfNat_mem_iff.mpr (hn.trans_lt (zfNat_mem_iff.mp hlt))
  exact (hXY k hk).elim (fun h ↦ ha k h (hle (le_max_left _ _)))
    fun h ↦ hb k h (hle (le_max_right _ _))

/-- Intersections with almost larger sets are infinite. -/
theorem inf_inter_almost (h : IsInfiniteSubOmega (A ∩ S)) (hA : A ⊆ ZFSet.omega)
    (hS : AlmostSubset S B) : IsInfiniteSubOmega (A ∩ B) := by
  have hAS : A ∩ S ⊆ A := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have hSS : A ∩ S ⊆ S := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨m, hm, h'⟩ := hS
  exact h.mono_almost ((AlmostSubset.of_subset hAS).inter
    ⟨m, hm, fun k hk hmk ↦ h' k (hSS hk) hmk⟩ h.1) fun _ h ↦ hA (ZFSet.mem_inter.mp h).1

variable (hT : AlmostDirected N T)

include hT

/-- One of two parts of a positive set is positive. -/
theorem positive_split (hA : A ∈ positive N T) (hB : B ∈ N) :
    A ∩ B ∈ positive N T ∨ A \ B ∈ positive N T := by
  obtain ⟨hAN, hAo, hA⟩ := mem_positive.mp hA
  by_contra hno
  rw [not_or] at hno
  obtain ⟨h1, h2⟩ := hno
  have h1o : A ∩ B ⊆ ZFSet.omega := fun _ h ↦ hAo (ZFSet.mem_inter.mp h).1
  have h2o : A \ B ⊆ ZFSet.omega := fun _ h ↦ hAo (ZFSet.mem_sdiff.mp h).1
  have h1 : ¬ ∀ S ∈ T, IsInfiniteSubOmega (A ∩ B ∩ S) := fun h ↦
    h1 (mem_positive.mpr ⟨inter_mem hAN hB, h1o, h⟩)
  have h2 : ¬ ∀ S ∈ T, IsInfiniteSubOmega ((A \ B) ∩ S) := fun h ↦
    h2 (mem_positive.mpr ⟨sdiff_mem hAN hB, h2o, h⟩)
  push Not at h1 h2
  obtain ⟨S, hS, h1⟩ := h1
  obtain ⟨S', hS', h2⟩ := h2
  obtain ⟨S'', hS'', h3, h4⟩ := hT.dir S hS S' hS'
  rcases inf_or_of_union (A := A ∩ B ∩ S'') (B := (A \ B) ∩ S'') (hA S'' hS'') (fun k hk ↦ by
      obtain ⟨hkA, hkS⟩ := ZFSet.mem_inter.mp hk
      by_cases hkB : k ∈ B
      · exact .inl (ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hkA, hkB⟩, hkS⟩)
      · exact .inr (ZFSet.mem_inter.mpr ⟨ZFSet.mem_sdiff.mpr ⟨hkA, hkB⟩, hkS⟩))
    (fun _ h ↦ h1o (ZFSet.mem_inter.mp h).1) fun _ h ↦ h2o (ZFSet.mem_inter.mp h).1 with h | h
  · exact h1 (inf_inter_almost h h1o h3)
  · exact h2 (inf_inter_almost h h2o h4)

omit [TransitiveModel N] in
/-- Finitely many members of a sequence in `T` almost contain a member of `T`. -/
theorem exists_common (hs : ZFSet.IsFunc ZFSet.omega T s) (n : ℕ) :
    ∃ S ∈ T, ∃ m : ℕ, ∀ k ∈ S, zfNat m ∈ k → ∀ i ≤ n, k ∈ apply s (zfNat i) := by
  have hsT (i : ℕ) : apply s (zfNat i) ∈ T := apply_mem_codomain hs (zfNat_mem_omega i)
  induction n with
  | zero => exact ⟨_, hsT 0, 0, fun k hk _ i hi ↦ Nat.le_zero.mp hi ▸ hk⟩
  | succ n ih =>
    obtain ⟨S, hS, m, h⟩ := ih
    obtain ⟨S', hS', ⟨a, ha, h1⟩, b, hb, h2⟩ := hT.dir S hS _ (hsT (n + 1))
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    refine ⟨S', hS', max m (max a b), fun k hk hlt i hi ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp ((hT.inf S' hS').1 hk)
    have hlt := zfNat_mem_iff.mp hlt
    rcases Nat.lt_succ_iff_lt_or_eq.mp (Nat.lt_succ_of_le hi) with hi | rfl
    · exact h _ (h1 _ hk (zfNat_mem_iff.mpr (by omega))) (zfNat_mem_iff.mpr (by omega)) i
        (by omega)
    · exact h2 _ hk (zfNat_mem_iff.mpr (by omega))

/-- Diagonal intersections exist if `T` has a countable cofinal subfamily. -/
theorem diag_of_countableBase (h : HasCountableBase N T) (hf : f ∈ N)
    (hff : ZFSet.IsFunc ZFSet.omega (positive N T) f)
    (hdec : ∀ n : ℕ, apply f (zfNat (n + 1)) ⊆ apply f (zfNat n)) :
    ∃ B ∈ positive N T, B ⊆ apply f ∅ ∧ ∀ n : ℕ, zfNat n ∈ B → ∀ k ∈ B, zfNat n ∈ k →
      k ∈ apply f (zfNat (n + 1)) := by
  obtain ⟨s, hsN, hs, hcof⟩ := h
  have hfn (n : ℕ) : apply f (zfNat n) ∈ positive N T := apply_mem_codomain hff (zfNat_mem_omega n)
  have hmono {i j : ℕ} (hij : i ≤ j) : apply f (zfNat j) ⊆ apply f (zfNat i) := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih => exact fun _ h ↦ ih (hdec j h)
  have hfin := isFunction_of_isFunc hff
  have hsin := isFunction_of_isFunc hs
  have hfd := dom_eq_of_isFunc hff
  have hsd := dom_eq_of_isFunc hs
  let Q (g : ZFSet.{u}) (i k : ZFSet.{u}) := ∃ X ∈ ran g, ZFSet.pair i X ∈ g ∧ k ∈ X
  have hQ {g : ZFSet.{u}} (hg : IsFunction g) (hd : dom g = ZFSet.omega) (n : ℕ) (k) :
      Q g (zfNat n) k ↔ k ∈ apply g (zfNat n) := by
    have hp := pair_apply_mem hg (hd.symm ▸ zfNat_mem_omega n)
    exact ⟨fun ⟨X, _, hX, hk⟩ ↦ apply_eq_of_mem hg hX ▸ hk, fun hk ↦
      ⟨_, mem_ran.mpr ⟨_, hp⟩, hp, hk⟩⟩
  have hrf := ran_mem hf
  have hrs := ran_mem hsN
  obtain ⟨k₀, hk₀, -⟩ := ((mem_positive.mp (hfn 0)).2.2 _ hT.top).2 _ ZFSet.omega_zero
  have hk₀ := (ZFSet.mem_inter.mp hk₀).1
  obtain ⟨g, hg, hg0, hgs⟩ := exists_omega_chain_of_step (M := N) omega_mem
    ((mem_positive.mp (hfn 0)).2.1 hk₀)
    (Step := fun n b b' ↦ b ∈ b' ∧ Q f (insert b b) b' ∧ ∀ i ∈ insert n n, Q s i b')
    (by unfold Q; zfdef) fun n hn b hb ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
      obtain ⟨S, hS, m, hm⟩ := exists_common hT hs n
      obtain ⟨k, hk, hlt⟩ := ((mem_positive.mp (hfn (b + 1))).2.2 S hS).2 _
        (zfNat_mem_omega (max m b))
      obtain ⟨hkf, hkS⟩ := ZFSet.mem_inter.mp hk
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp ((hT.inf S hS).1 hkS)
      have hlt := zfNat_mem_iff.mp hlt
      refine ⟨_, zfNat_mem_omega k, zfNat_mem_iff.mpr (by omega), (hQ hfin hfd (b + 1) _).mpr hkf,
        fun i hi ↦ ?_⟩
      obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp (show i ∈ zfNat (n + 1) from hi)
      exact (hQ hsin hsd i _).mpr (hm _ hkS (zfNat_mem_iff.mpr (by omega)) i (by omega))
  obtain ⟨hgN, hgf⟩ := (mem_funsIn omega_mem omega_mem).mp hg
  have hG (n : ℕ) : ∃ a : ℕ, apply g (zfNat n) = zfNat a := by
    exact mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega n))
  choose G hG using hG
  have hstep (n : ℕ) : G n < G (n + 1) ∧ zfNat (G (n + 1)) ∈ apply f (zfNat (G n + 1)) ∧
      ∀ i ≤ n, zfNat (G (n + 1)) ∈ apply s (zfNat i) := by
    obtain ⟨h1, h2, h3⟩ := hgs n
    rw [hG, hG] at h1 h2
    refine ⟨zfNat_mem_iff.mp h1, (hQ hfin hfd (G n + 1) _).mp h2, fun i hi ↦ ?_⟩
    have := h3 (zfNat i) (zfNat_mem_iff.mpr (show i < n + 1 by omega))
    rw [hG] at this
    exact (hQ hsin hsd i _).mp this
  have hGm : StrictMono G := strictMono_nat_of_lt_succ fun n ↦ (hstep n).1
  have hB {k} : k ∈ ran g ↔ ∃ n, k = zfNat (G n) := by
    rw [mem_ran]
    constructor
    · rintro ⟨n, hn⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hn)).1
      exact ⟨n, (apply_eq_of_mem (isFunction_of_isFunc hgf) hn).symm.trans (hG n)⟩
    · rintro ⟨n, rfl⟩
      exact ⟨zfNat n, hG n ▸ pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega n)⟩
  have hBo : ran g ⊆ ZFSet.omega := fun k hk ↦ by
    obtain ⟨n, rfl⟩ := hB.mp hk
    exact zfNat_mem_omega _
  refine ⟨ran g, mem_positive.mpr ⟨ran_mem hgN, hBo, fun S hS ↦ ⟨fun _ h ↦
    hBo (ZFSet.mem_inter.mp h).1, fun m hm ↦ ?_⟩⟩, fun k hk ↦ ?_, fun n hn k hk hnk ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, a, ha, h⟩ := hcof S hS
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    let j := max n (max m a)
    have hj : j + 1 ≤ G (j + 1) := hGm.le_apply
    exact ⟨_, ZFSet.mem_inter.mpr ⟨hB.mpr ⟨j + 1, rfl⟩, h _ ((hstep j).2.2 n (by omega))
      (zfNat_mem_iff.mpr (by omega))⟩, zfNat_mem_iff.mpr (by omega)⟩
  · obtain ⟨n, rfl⟩ := hB.mp hk
    cases n with
    | zero => exact (hG 0).symm.trans hg0 ▸ hk₀
    | succ n => exact hmono (Nat.zero_le _) (hstep n).2.1
  · obtain ⟨i, hi⟩ := hB.mp hn
    obtain rfl := zfNat_injective hi
    obtain ⟨j, rfl⟩ := hB.mp hk
    have hij := hGm.lt_iff_lt.mp (zfNat_mem_iff.mp hnk)
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show j ≠ 0 by omega)
    exact hmono (Nat.succ_le_succ (hGm.monotone (show i ≤ j by omega))) (hstep j).2.1

/-- Diagonal intersections exist if members of `T` decide all decreasing sequences. -/
theorem diag_of_decides (h : DecidesSequences N T) (hf : f ∈ N)
    (hff : ZFSet.IsFunc ZFSet.omega (positive N T) f)
    (hdec : ∀ n : ℕ, apply f (zfNat (n + 1)) ⊆ apply f (zfNat n)) :
    ∃ B ∈ positive N T, B ⊆ apply f ∅ ∧ ∀ n : ℕ, zfNat n ∈ B → ∀ k ∈ B, zfNat n ∈ k →
      k ∈ apply f (zfNat (n + 1)) := by
  obtain ⟨S, hS, h⟩ := h f hf ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.sep_subset hb⟩, hff.2⟩ hdec
  obtain ⟨m, hm, h0, h1⟩ := h.resolve_left fun ⟨n, hn⟩ ↦
    hn ((mem_positive.mp (apply_mem_codomain hff (zfNat_mem_omega n))).2.2 S hS)
  have hSo := (hT.inf S hS).1
  have hSN := trans hT.mem hS
  have hmN := trans omega_mem hm (M := N)
  refine ⟨beyond m S, mem_positive.mpr ⟨sep_mem_of_definable (by zfdef) hSN,
    fun _ h ↦ hSo (beyond_subset h), fun S' hS' ↦ ?_⟩, fun k hk ↦ ?_, fun n hn k hk hnk ↦ ?_⟩
  · obtain ⟨S'', hS'', h2, h3⟩ := hT.dir S hS S' hS'
    have h4 : AlmostSubset S (beyond m S) := ⟨m, hm, fun k hk hmk ↦ mem_beyond.mpr ⟨hk, hmk⟩⟩
    exact (hT.inf S'' hS'').mono_almost ((h2.trans h4 (hT.inf S'' hS'').1).inter h3
      (hT.inf S'' hS'').1) fun _ h ↦ hSo (beyond_subset (ZFSet.mem_inter.mp h).1)
  · exact h0 k (mem_beyond.mp hk).1 (mem_beyond.mp hk).2
  · exact h1 _ (mem_beyond.mp hn).1 (mem_beyond.mp hn).2 k (mem_beyond.mp hk).1 hnk

/-- **The positive sets of a tower form a selective coideal**, if the tower has a countable cofinal
subfamily or if its members decide all decreasing sequences. -/
theorem coideal_positive (h : HasCountableBase N T ∨ DecidesSequences N T) :
    Coideal N (positive N T) where
  mem := by
    have hTN := hT.mem
    have hi := definable1_infiniteSubOmega (M := N)
    refine sep_mem_of_definable ?_ (powersetIn_mem omega_mem)
    have h1 : Definable2 N (fun A S ↦ IsInfiniteSubOmega (A ∩ S)) := by
      have : Definable2 N (fun A S ↦ (∀ k ∈ A, k ∈ S → k ∈ ZFSet.omega) ∧
          ∀ n ∈ ZFSet.omega, ∃ k ∈ A, k ∈ S ∧ n ∈ k) := by zfdef
      exact this.of_iff fun _ _ ↦ ⟨fun h ↦ ⟨fun k hk ↦ h.1 k (ZFSet.mem_inter.mp hk).1
        (ZFSet.mem_inter.mp hk).2, fun n hn ↦ let ⟨k, h1, h2, h3⟩ := h.2 n hn
          ⟨k, ZFSet.mem_inter.mpr ⟨h1, h2⟩, h3⟩⟩, fun h ↦ ⟨fun k h1 h2 ↦
            h.1 (ZFSet.mem_inter.mpr ⟨h1, h2⟩), fun n hn ↦ let ⟨k, hk, h3⟩ := h.2 n hn
              ⟨k, (ZFSet.mem_inter.mp hk).1, (ZFSet.mem_inter.mp hk).2, h3⟩⟩⟩
    zfdef [h1]
  inf A hA := by
    obtain ⟨-, hAo, h⟩ := mem_positive.mp hA
    have := h _ hT.top
    exact ⟨hAo, fun n hn ↦ let ⟨k, hk, hnk⟩ := this.2 n hn
      ⟨k, (ZFSet.mem_inter.mp hk).1, hnk⟩⟩
  top := mem_positive.mpr ⟨omega_mem, fun _ h ↦ h, fun S hS ↦ by
    have h := hT.inf S hS
    exact ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).1, fun n hn ↦ let ⟨k, hk, hnk⟩ := h.2 n hn
      ⟨k, ZFSet.mem_inter.mpr ⟨h.1 hk, hk⟩, hnk⟩⟩⟩
  up A hA B hB hAB hBo := mem_positive.mpr ⟨hB, hBo, fun S hS ↦ by
    have h := (mem_positive.mp hA).2.2 S hS
    exact ⟨fun _ h ↦ hBo (ZFSet.mem_inter.mp h).1, fun n hn ↦ let ⟨k, hk, hnk⟩ := h.2 n hn
      ⟨k, ZFSet.mem_inter.mpr ⟨hAB (ZFSet.mem_inter.mp hk).1, (ZFSet.mem_inter.mp hk).2⟩, hnk⟩⟩⟩
  split _ hA _ hB := positive_split hT hA hB
  diag _ hf hff hdec := h.elim (fun h ↦ diag_of_countableBase hT h hf hff hdec)
    fun h ↦ diag_of_decides hT h hf hff hdec

end TopologyByExample.Forcing.Mathias
