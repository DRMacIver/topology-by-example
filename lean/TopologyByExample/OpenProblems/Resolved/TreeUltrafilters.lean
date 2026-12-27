/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Order.Filter.Cofinite
import all TopologyByExample.OpenProblems.Resolved.ThreeSpace
import TopologyByExample.Theorems.TinyBundle005
import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard04
import Mathlib.Topology.Compactification.StoneCech

/-!
# A family of ultrafilters whose sequences have almost disjoint witnesses

There is a family of distinct non-principal ultrafilters on the natural numbers such that every
infinite set belongs to at least two of them, and such that every sequence of distinct members has
a subsequence with pairwise disjoint sets `A i` in its terms, where each member of the family
contains a set that meets almost all `A i` in finite sets.

The members of the family are chosen above distinct paths of a maximal family of sets that are
pairwise almost disjoint or comparable modulo finite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TreeUltrafilters

open ThreeSpace

/-- Inclusion modulo a finite set. -/
private def Sub (a b : Set ℕ) : Prop := (a \ b).Finite

private theorem Sub.trans {a b c : Set ℕ} (h1 : Sub a b) (h2 : Sub b c) : Sub a c := by
  refine (h1.union h2).subset fun x hx ↦ ?_
  by_cases hb : x ∈ b
  · exact Or.inr ⟨hb, hx.2⟩
  · exact Or.inl ⟨hx.1, hb⟩

private theorem Sub.inter {a b c : Set ℕ} (h1 : Sub a b) (h2 : (b ∩ c).Finite) :
    (a ∩ c).Finite := by
  refine (h1.union h2).subset fun x hx ↦ ?_
  by_cases hb : x ∈ b
  · exact Or.inr ⟨hb, hx.2⟩
  · exact Or.inl ⟨hx.1, hb⟩

private theorem mem_of_sub {u : Ultrafilter ℕ} (hu : (u : Filter ℕ) ≤ cofinite) {a b : Set ℕ}
    (ha : a ∈ u) (h : Sub a b) : b ∈ u := by
  have h1 : (a \ b)ᶜ ∈ (u : Filter ℕ) := hu (show ((a \ b)ᶜᶜ).Finite by rwa [compl_compl])
  filter_upwards [ha, h1] with x hx hx'
  exact by_contra fun hb ↦ hx' ⟨hx, hb⟩

private theorem infinite_of_mem {u : Ultrafilter ℕ} (hu : (u : Filter ℕ) ≤ cofinite) {a : Set ℕ}
    (ha : a ∈ u) : a.Infinite := fun h ↦ by
  have h1 : aᶜ ∈ (u : Filter ℕ) := hu (by simpa using h)
  exact (Ultrafilter.compl_mem_iff_notMem.1 h1) ha

private theorem eventually_not {Bad : ℕ → Prop} (h : ∀ i j, i < j → Bad i → ¬ Bad j) :
    ∀ᶠ i in atTop, ¬ Bad i := by
  by_cases h' : ∃ i, Bad i
  · obtain ⟨i, hi⟩ := h'
    filter_upwards [eventually_gt_atTop i] with j hj using h i j hj hi
  · exact Eventually.of_forall fun i hi ↦ h' ⟨i, hi⟩

private theorem exists_seq' {𝒱 : Ultrafilter ℕ} (h𝒱 : (𝒱 : Filter ℕ) ≤ atTop) {P : ℕ → Prop}
    {r : ℕ → ℕ → Prop} (hP : ∀ᶠ n in 𝒱, P n) (hr : ∀ n, P n → ∀ᶠ m in 𝒱, r n m) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ (∀ k, P (φ k)) ∧ ∀ j k, j < k → r (φ j) (φ k) := by
  obtain ⟨φ, h1, h2⟩ := exists_seq_of_forall_finset_exists P (fun n m ↦ n < m ∧ r n m)
    fun s hs ↦ by
      have h : ∀ᶠ m in 𝒱, ∀ n ∈ s, n < m ∧ r n m :=
        (Filter.eventually_all_finset s).2 fun n hn ↦
          ((eventually_gt_atTop n).filter_mono h𝒱).and (hr n (hs n hn))
      exact (hP.and h).exists
  exact ⟨φ, strictMono_nat_of_lt_succ fun k ↦ (h2 _ _ k.lt_succ_self).1, h1,
    fun j k h ↦ (h2 j k h).2⟩

/-- The sets that decide the limit of a convergent sequence of paths. -/
private theorem exists_sets {𝒯 : Set (Set ℕ)} (hT : Laminar 𝒯) {u : ℕ → Ultrafilter ℕ}
    (hu : ∀ n, (u n : Filter ℕ) ≤ cofinite) {q : Set ℕ → Prop}
    (hq : ∀ t ∈ 𝒯, ∀ᶠ k in atTop, (t ∈ u k ↔ q t))
    (hne : ∀ j k, j < k → ∃ t ∈ 𝒯, ¬ (t ∈ u j ↔ t ∈ u k)) :
    ∃ (ψ : ℕ → ℕ) (A : ℕ → Set ℕ), StrictMono ψ ∧ (∀ i, A i ∈ u (ψ i)) ∧
      (∀ i j, i < j → (A i ∩ A j).Finite) ∧
      ∀ t ∈ 𝒯, (q t → ∀ᶠ i in atTop, (A i \ t).Finite) ∧
        (¬ q t → ∀ᶠ i in atTop, (A i ∩ t).Finite) := by
  classical
  have chain : ∀ n, ∀ s ∈ 𝒯, ∀ t ∈ 𝒯, s ∈ u n → t ∈ u n → Sub s t ∨ Sub t s :=
    fun n s hs t ht h1 h2 ↦ (hT s hs t ht).resolve_left
      (infinite_of_mem (hu n) (inter_mem h1 h2))
  have qup : ∀ s ∈ 𝒯, ∀ t ∈ 𝒯, q s → Sub s t → q t := fun s hs t ht h1 h2 ↦ by
    obtain ⟨k, h3, h4⟩ := ((hq s hs).and (hq t ht)).exists
    exact h4.1 (mem_of_sub (hu k) (h3.2 h1) h2)
  have qchain : ∀ s ∈ 𝒯, ∀ t ∈ 𝒯, q s → q t → Sub s t ∨ Sub t s := fun s hs t ht h1 h2 ↦ by
    obtain ⟨k, h3, h4⟩ := ((hq s hs).and (hq t ht)).exists
    exact chain k s hs t ht (h3.2 h1) (h4.2 h2)
  by_cases hI : ∃ᶠ k in atTop, ∃ t ∈ 𝒯, t ∈ u k ∧ ¬ q t
  · have hneb : (atTop ⊓ 𝓟 {k | ∃ t ∈ 𝒯, t ∈ u k ∧ ¬ q t}).NeBot :=
      frequently_mem_iff_neBot.1 hI
    obtain ⟨𝒱, h𝒱⟩ := Ultrafilter.exists_le (atTop ⊓ 𝓟 {k | ∃ t ∈ 𝒯, t ∈ u k ∧ ¬ q t})
    have h𝒱' : (𝒱 : Filter ℕ) ≤ atTop := h𝒱.trans inf_le_left
    have hP : ∀ᶠ k in 𝒱, ∃ t ∈ 𝒯, t ∈ u k ∧ ¬ q t :=
      (h𝒱.trans inf_le_right) (mem_principal_self _)
    choose! a haT hau haq using fun k (h : ∃ t ∈ 𝒯, t ∈ u k ∧ ¬ q t) ↦ h
    have hout : ∀ k, (∃ t ∈ 𝒯, t ∈ u k ∧ ¬ q t) → ∀ᶠ m in 𝒱, a k ∉ u m := fun k hk ↦
      ((hq _ (haT k hk)).filter_mono h𝒱').mono fun m hm h ↦ haq k hk (hm.1 h)
    -- how a member of the family that contains some `a i` behaves
    have qin : ∀ t ∈ 𝒯, q t → ∀ k, (∃ t ∈ 𝒯, t ∈ u k ∧ ¬ q t) → t ∈ u k → Sub (a k) t :=
      fun t ht hqt k hk htk ↦ (chain k _ (haT k hk) t ht (hau k hk) htk).resolve_right
        fun h ↦ haq k hk (qup t ht _ (haT k hk) hqt h)
    have qout : ∀ t ∈ 𝒯, ∀ k, (∃ t ∈ 𝒯, t ∈ u k ∧ ¬ q t) → t ∉ u k → ¬ (a k ∩ t).Finite →
        Sub t (a k) := fun t ht k hk htk hinf ↦
      ((hT _ (haT k hk) t ht).resolve_left hinf).resolve_left
        fun h ↦ htk (mem_of_sub (hu k) (hau k hk) h)
    by_cases hC : ∀ᶠ k in 𝒱, ∀ᶠ m in 𝒱, (a k ∩ a m).Finite
    · obtain ⟨ψ, hψ, h1, h2⟩ := exists_seq' h𝒱' (hP.and hC) fun k hk ↦ hk.2
      refine ⟨ψ, fun i ↦ a (ψ i), hψ, fun i ↦ hau _ (h1 i).1, fun i j hij ↦ h2 i j hij,
        fun t ht ↦ ⟨fun hqt ↦ ?_, fun hqt ↦ ?_⟩⟩
      · filter_upwards [hψ.tendsto_atTop.eventually (hq t ht)] with i hi
        exact qin t ht hqt _ (h1 i).1 (hi.2 hqt)
      · have h3 := eventually_not (Bad := fun i ↦ t ∉ u (ψ i) ∧ ¬ (a (ψ i) ∩ t).Finite) (by
          rintro i j hij ⟨h3, h4⟩ ⟨h5, h6⟩
          have h7 := qout t ht _ (h1 i).1 h3 h4
          have h8 := qout t ht _ (h1 j).1 h5 h6
          refine h4 (((h7.inter (h2 i j hij)).union h8).subset fun x hx ↦ ?_)
          by_cases hb : x ∈ a (ψ j)
          · exact Or.inl ⟨hx.2, hb⟩
          · exact Or.inr ⟨hx.2, hb⟩)
        filter_upwards [hψ.tendsto_atTop.eventually (hq t ht), h3] with i hi hi'
        by_contra h
        exact hi' ⟨fun h' ↦ hqt (hi.1 h'), h⟩
    · have hC' := Ultrafilter.eventually_not.2 hC
      obtain ⟨ψ, hψ, h1, h2⟩ := exists_seq' (r := fun k m ↦ a k ∉ u m ∧ Sub (a k) (a m)) h𝒱'
        (hP.and hC') fun k hk ↦ by
          filter_upwards [Ultrafilter.eventually_not.2 hk.2, hout k hk.1, hP] with m h3 h4 h5
          exact ⟨h4, ((hT _ (haT k hk.1) _ (haT m h5)).resolve_left h3).resolve_right
            fun h ↦ h4 (mem_of_sub (hu m) (hau m h5) h)⟩
      have h2' : ∀ i j, i ≤ j → Sub (a (ψ i)) (a (ψ j)) := fun i j hij ↦ by
        rcases hij.eq_or_lt with rfl | hij
        · simp [Sub]
        · exact (h2 i j hij).2
      refine ⟨fun i ↦ ψ (i + 1), fun i ↦ a (ψ (i + 1)) \ a (ψ i),
        fun i j hij ↦ hψ (by omega), fun i ↦ ?_, fun i j hij ↦ ?_,
        fun t ht ↦ ⟨fun hqt ↦ ?_, fun hqt ↦ ?_⟩⟩
      · exact inter_mem (hau _ (h1 _).1) (Ultrafilter.compl_mem_iff_notMem.2
        (h2 i _ i.lt_succ_self).1)
      · exact (h2' (i + 1) j hij).subset fun x hx ↦ ⟨hx.1.1, hx.2.2⟩
      · filter_upwards [(hψ.tendsto_atTop.comp (tendsto_add_atTop_nat 1)).eventually (hq t ht)]
          with i hi
        exact (qin t ht hqt _ (h1 _).1 (hi.2 hqt)).subset (sdiff_subset_sdiff_left sdiff_subset)
      · have h3 := eventually_not (Bad := fun i ↦ (t ∉ u (ψ i) ∧ t ∉ u (ψ (i + 1))) ∧
            ¬ ((a (ψ (i + 1)) \ a (ψ i)) ∩ t).Finite) (by
          have key : ∀ i, (t ∉ u (ψ i) ∧ t ∉ u (ψ (i + 1))) ∧
              ¬ ((a (ψ (i + 1)) \ a (ψ i)) ∩ t).Finite →
              Sub t (a (ψ (i + 1))) ∧ (a (ψ i) ∩ t).Finite := by
            rintro i ⟨⟨h3, h4⟩, h5⟩
            refine ⟨qout t ht _ (h1 _).1 h4 fun h ↦ h5 (h.subset
              (inter_subset_inter_left _ sdiff_subset)), by_contra fun h6 ↦ ?_⟩
            exact h5 ((qout t ht _ (h1 _).1 h3 h6).subset fun x hx ↦ ⟨hx.2, hx.1.2⟩)
          intro i j hij hi hj
          have h7 := (key i hi).1.trans (h2' (i + 1) j hij)
          have h8 : t.Finite := by
            refine (h7.union (key j hj).2).subset fun x hx ↦ ?_
            by_cases hb : x ∈ a (ψ j)
            · exact Or.inr ⟨hb, hx⟩
            · exact Or.inl ⟨hx, hb⟩
          exact hj.2 (h8.subset inter_subset_right))
        filter_upwards [hψ.tendsto_atTop.eventually (hq t ht),
          (hψ.tendsto_atTop.comp (tendsto_add_atTop_nat 1)).eventually (hq t ht),
            h3] with i hi hi1 hi'
        by_contra h
        exact hi' ⟨⟨fun h' ↦ hqt (hi.1 h'), fun h' ↦ hqt (hi1.1 h')⟩, h⟩
  · have hI' : ∀ᶠ k in atTop, ∀ t ∈ 𝒯, t ∈ u k → q t := by
      filter_upwards [not_frequently.1 hI] with k hk t ht htk
      exact by_contra fun h ↦ hk ⟨t, ht, htk, h⟩
    have hbad := eventually_not (Bad := fun k ↦ ∀ t ∈ 𝒯, (t ∈ u k ↔ q t)) (by
      intro i j hij hi hj
      obtain ⟨t, ht, h⟩ := hne i j hij
      exact h ((hi t ht).trans (hj t ht).symm))
    have hP : ∀ᶠ k in atTop, ∃ t ∈ 𝒯, q t ∧ t ∉ u k := by
      filter_upwards [hI', hbad] with k h1 h2
      by_contra! h3
      exact h2 fun t ht ↦ ⟨h1 t ht, h3 t ht⟩
    choose! b hbT hbq hbu using fun k (h : ∃ t ∈ 𝒯, q t ∧ t ∉ u k) ↦ h
    obtain ⟨ψ, hψ, h1, h2⟩ := exists_seq' (r := fun k m ↦ b k ∈ u m) Nat.hyperfilter_le_atTop
      (hP.filter_mono Nat.hyperfilter_le_atTop) fun k hk ↦
        ((hq _ (hbT k hk)).filter_mono Nat.hyperfilter_le_atTop).mono fun m hm ↦ hm.2 (hbq k hk)
    have h2' : ∀ i j, i ≤ j → Sub (b (ψ j)) (b (ψ i)) := fun i j hij ↦ by
      rcases hij.eq_or_lt with rfl | hij
      · simp [Sub]
      · exact (qchain _ (hbT _ (h1 i)) _ (hbT _ (h1 j)) (hbq _ (h1 i)) (hbq _ (h1 j))).resolve_left
          fun h ↦ hbu _ (h1 j) (mem_of_sub (hu _) (h2 i j hij) h)
    refine ⟨fun i ↦ ψ (i + 1), fun i ↦ b (ψ i) \ b (ψ (i + 1)),
      fun i j hij ↦ hψ (by omega), fun i ↦ ?_, fun i j hij ↦ ?_,
      fun t ht ↦ ⟨fun hqt ↦ ?_, fun hqt ↦ ?_⟩⟩
    · exact inter_mem (h2 i _ i.lt_succ_self) (Ultrafilter.compl_mem_iff_notMem.2 (hbu _ (h1 _)))
    · exact (h2' (i + 1) j hij).subset fun x hx ↦ ⟨hx.2.1, hx.1.2⟩
    · filter_upwards [hψ.tendsto_atTop.eventually (hq t ht)] with i hi
      have : Sub (b (ψ i)) t :=
        (qchain _ (hbT _ (h1 i)) t ht (hbq _ (h1 i)) hqt).resolve_right
          fun h ↦ hbu _ (h1 i) (mem_of_sub (hu _) (hi.2 hqt) h)
      exact this.subset (sdiff_subset_sdiff_left sdiff_subset)
    · have key : ∀ i, ¬ (b (ψ i) ∩ t).Finite → Sub t (b (ψ i)) := fun i h ↦
        ((hT _ (hbT _ (h1 i)) t ht).resolve_left h).resolve_left
          fun h' ↦ hqt (qup _ (hbT _ (h1 i)) t ht (hbq _ (h1 i)) h')
      refine eventually_not (Bad := fun i ↦ ¬ ((b (ψ i) \ b (ψ (i + 1))) ∩ t).Finite) ?_ |>.mono
        fun i hi ↦ not_not.1 hi
      intro i j hij hi hj
      have h3 : (b (ψ (i + 1)) ∩ t).Finite := by_contra fun h ↦
        hi ((key _ h).subset fun x hx ↦ ⟨hx.2, hx.1.2⟩)
      exact hj (((h2' (i + 1) j hij).inter h3).subset (inter_subset_inter_left _ sdiff_subset))

/-- The property of the sequences of the family. -/
@[expose] public def Thin {I : Type} (p : I → Ultrafilter ℕ) : Prop :=
  ∀ x : ℕ → I, Injective x → ∃ (φ : ℕ → ℕ) (A : ℕ → Set ℕ), StrictMono φ ∧
    (∀ i, A i ∈ p (x (φ i))) ∧ Pairwise (Disjoint on A) ∧
    ∀ s, ∃ V ∈ p s, ∀ᶠ i in atTop, (V ∩ A i).Finite

private theorem thin {𝒯 : Set (Set ℕ)} (hT : Laminar 𝒯) {I : Type} {p : I → Ultrafilter ℕ}
    (hp : ∀ i, (p i : Filter ℕ) ≤ cofinite)
    (hinj : ∀ i j, (∀ t ∈ 𝒯, (t ∈ p i ↔ t ∈ p j)) → i = j) : Thin p := by
  classical
  intro x hx
  obtain ⟨φ, hφ, q, hq⟩ := exists_path (T := 𝒯) (fun s t ↦ Sub s.val t.val)
    (fun n t ↦ t.val ∈ p (x n))
    (fun n s t hs ht ↦ (hT s s.property t t.property).resolve_left
      (infinite_of_mem (hp _) (inter_mem hs ht)))
    (fun n s t hts ht ↦ mem_of_sub (hp _) ht hts)
  obtain ⟨ψ, A, hψ, hA, hd, hdec⟩ := exists_sets hT (u := fun k ↦ p (x (φ k)))
    (q := fun t ↦ ∃ h : t ∈ 𝒯, q ⟨t, h⟩) (fun n ↦ hp _)
    (fun t ht ↦ (hq ⟨t, ht⟩).mono fun k hk ↦ hk.trans ⟨fun h ↦ ⟨ht, h⟩, fun h ↦ h.2⟩)
    (fun j k hjk ↦ by
      by_contra! h
      exact hjk.ne (hφ.injective (hx (hinj _ _ h))))
  let A' : ℕ → Set ℕ := fun i ↦ A i \ ⋃ j ∈ Finset.range i, A j
  have hA' : ∀ i, A' i ∈ p (x (φ (ψ i))) := fun i ↦ by
    refine mem_of_sub (hp _) (hA i) ?_
    refine (((Finset.range i).finite_toSet.biUnion fun j hj ↦
      hd j i (Finset.mem_range.1 hj))).subset fun y hy ↦ ?_
    have h1 : y ∈ ⋃ j ∈ Finset.range i, A j := by_contra fun h ↦ hy.2 ⟨hy.1, h⟩
    obtain ⟨j, hj, hy'⟩ := mem_iUnion₂.1 h1
    exact mem_iUnion₂.2 ⟨j, hj, hy', hy.1⟩
  have hdis : Pairwise (Disjoint on A') := by
    have : ∀ i j, i < j → Disjoint (A' i) (A' j) := fun i j hij ↦
      disjoint_left.2 fun y h1 h2 ↦ h2.2 (mem_iUnion₂.2 ⟨i, Finset.mem_range.2 hij, h1.1⟩)
    intro i j hij
    rcases hij.lt_or_gt with h | h
    · exact this i j h
    · exact (this j i h).symm
  -- one of the two halves avoids the member of the family above the limit path
  obtain ⟨c, hc⟩ : ∃ c : ℕ, ∀ s, (∀ t (ht : t ∈ 𝒯), (t ∈ p s ↔ q ⟨t, ht⟩)) →
      ⋃ i, A' (2 * i + c) ∉ p s := by
    by_cases h : ∃ s, ∀ t (ht : t ∈ 𝒯), (t ∈ p s ↔ q ⟨t, ht⟩)
    · obtain ⟨s, hs⟩ := h
      have huniq : ∀ s', (∀ t (ht : t ∈ 𝒯), (t ∈ p s' ↔ q ⟨t, ht⟩)) → s' = s := fun s' hs' ↦
        hinj _ _ fun t ht ↦ (hs' t ht).trans (hs t ht).symm
      by_cases h0 : ⋃ i, A' (2 * i + 0) ∈ p s
      · refine ⟨1, fun s' hs' h1 ↦ ?_⟩
        rw [huniq s' hs'] at h1
        obtain ⟨y, hy0, hy1⟩ := (p s).nonempty_of_mem (inter_mem h0 h1)
        obtain ⟨i, hi⟩ := mem_iUnion.1 hy0
        obtain ⟨j, hj⟩ := mem_iUnion.1 hy1
        exact disjoint_left.1 (hdis (show 2 * i + 0 ≠ 2 * j + 1 by omega)) hi hj
      · exact ⟨0, fun s' hs' ↦ huniq s' hs' ▸ h0⟩
    · exact ⟨0, fun s hs ↦ (h ⟨s, hs⟩).elim⟩
  have hθ : StrictMono fun i : ℕ ↦ 2 * i + c := fun i j hij ↦ by
    change 2 * i + c < 2 * j + c
    omega
  refine ⟨fun i ↦ φ (ψ (2 * i + c)), fun i ↦ A' (2 * i + c), hφ.comp (hψ.comp hθ),
    fun i ↦ hA' _, fun i j hij ↦ hdis (hθ.injective.ne hij), fun s ↦ ?_⟩
  by_cases h : ∀ t (ht : t ∈ 𝒯), (t ∈ p s ↔ q ⟨t, ht⟩)
  · refine ⟨_, Ultrafilter.compl_mem_iff_notMem.2 (hc s h), Eventually.of_forall fun i ↦ ?_⟩
    refine finite_empty.subset fun y hy ↦ hy.1 (mem_iUnion.2 ⟨i, hy.2⟩)
  · push Not at h
    obtain ⟨t, ht, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩ := h
    · refine ⟨t, h1, (hθ.tendsto_atTop.eventually ((hdec t ht).2 fun h ↦ h2 h.2)).mono
        fun i hi ↦ hi.subset fun y hy ↦ ⟨hy.2.1, hy.1⟩⟩
    · refine ⟨tᶜ, Ultrafilter.compl_mem_iff_notMem.2 h1,
        (hθ.tendsto_atTop.eventually ((hdec t ht).1 ⟨ht, h2⟩)).mono
          fun i hi ↦ hi.subset fun y hy ↦ ⟨hy.2.1, hy.1⟩⟩

/-- The traces on `𝒯` of the non-principal ultrafilters that contain `B`. -/
private def traces (𝒯 : Set (Set ℕ)) (B : Set ℕ) : Set (𝒯 → Bool) :=
  {χ | ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite ∧ B ∈ u ∧ ∀ t, χ t = true ↔ t.val ∈ u}

private theorem exists_ultrafilter {B : Set ℕ} (hB : B.Infinite) :
    ∃ u : Ultrafilter ℕ, (u : Filter ℕ) ≤ cofinite ∧ B ∈ u := by
  have : (cofinite ⊓ 𝓟 B).NeBot := frequently_mem_iff_neBot.1
    (frequently_cofinite_iff_infinite.2 hB)
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 B)
  exact ⟨u, hu.trans inf_le_left, (hu.trans inf_le_right) (mem_principal_self _)⟩

private theorem continuum_le_traces {𝒯 : Set (Set ℕ)}
    (hs : ∀ A : Set ℕ, A.Infinite → ∃ t ∈ 𝒯, (A ∩ t).Infinite ∧ (A \ t).Infinite)
    {B : Set ℕ} (hB : B.Infinite) : 𝔠 ≤ #(traces 𝒯 B) := by
  classical
  let f : Ultrafilter ℕ → 𝒯 → Bool := fun u t ↦ decide (t.val ∈ u)
  have hf : Continuous f := continuous_pi fun t ↦ by
    refine (IsLocallyConstant.iff_continuous _).1 ?_
    refine (IsLocallyConstant.iff_exists_open _).2 fun u ↦ ?_
    by_cases hu : t.val ∈ u
    · exact ⟨_, ultrafilter_isOpen_basic t.val, hu, fun v hv ↦ by
        change decide (t.val ∈ v) = decide (t.val ∈ u)
        simp only [hu, show t.val ∈ v from hv]⟩
    · exact ⟨_, ultrafilter_isOpen_basic t.valᶜ, Ultrafilter.compl_mem_iff_notMem.2 hu,
      fun v hv ↦ by
        have : t.val ∉ v := Ultrafilter.compl_mem_iff_notMem.1 hv
        change decide (t.val ∈ v) = decide (t.val ∈ u)
        simp only [hu, this]⟩
  have himg : traces 𝒯 B = f '' ({u | B ∈ u} ∩ ⋂ n : ℕ, {u | {n}ᶜ ∈ u}) := by
    ext χ
    constructor
    · rintro ⟨u, hu, hBu, h⟩
      refine ⟨u, ⟨hBu, mem_iInter.2 fun n ↦ hu (by simp)⟩, funext fun t ↦ ?_⟩
      rw [Bool.eq_iff_iff, h t]
      simp [f]
    · rintro ⟨u, ⟨hBu, hu⟩, rfl⟩
      refine ⟨u, fun s hs ↦ ?_, hBu, fun t ↦ by simp [f]⟩
      have h1 : (⋂ n ∈ (hs : sᶜ.Finite).toFinset, ({n}ᶜ : Set ℕ)) ∈ (u : Filter ℕ) :=
        (Filter.biInter_finset_mem _).2 fun n _ ↦ mem_iInter.1 hu n
      refine mem_of_superset h1 fun y hy ↦ by_contra fun hys ↦ ?_
      exact (mem_iInter₂.1 hy y ((Finite.mem_toFinset hs).2 hys)) rfl
  have hcomp : IsCompact (traces 𝒯 B) := by
    rw [himg]
    exact (((ultrafilter_isClosed_basic B).inter (isClosed_iInter fun n ↦
      ultrafilter_isClosed_basic _)).isCompact).image hf
  have := isCompact_iff_compactSpace.1 hcomp
  have hneT : Nonempty (traces 𝒯 B) := by
    obtain ⟨u, hu, hBu⟩ := exists_ultrafilter hB
    exact ⟨⟨f u, u, hu, hBu, fun t ↦ by simp [f]⟩⟩
  have hperf : PerfectSpace (traces 𝒯 B) := by
    refine ⟨preperfect_iff_nhds.2 fun χ _ U hU ↦ ?_⟩
    obtain ⟨O, hO, hχO, hOU⟩ := mem_nhds_subtype .. |>.1 hU |> fun ⟨W, hW, h⟩ ↦
      let ⟨O, h1, h2, h3⟩ := mem_nhds_iff.1 hW
      (⟨O, h2, h3, (preimage_mono h1).trans h⟩ : ∃ O : Set (𝒯 → Bool), IsOpen O ∧ χ.val ∈ O ∧
        Subtype.val ⁻¹' O ⊆ U)
    obtain ⟨F, v, hv, hFv⟩ := isOpen_pi_iff.1 hO _ hχO
    obtain ⟨u, hu, hBu, huχ⟩ := χ.property
    let B' : Set ℕ := B ∩ ⋂ t ∈ F, {n | n ∈ t.val ↔ t.val ∈ u}
    have hB' : B' ∈ u := by
      refine inter_mem hBu ((Filter.biInter_finset_mem F).2 fun t _ ↦ ?_)
      by_cases ht : t.val ∈ u
      · filter_upwards [ht] with n hn using iff_of_true hn ht
      · filter_upwards [Ultrafilter.compl_mem_iff_notMem.2 ht] with n hn using iff_of_false hn ht
    obtain ⟨t, ht, h1, h2⟩ := hs B' (infinite_of_mem hu hB')
    have key : ∀ C : Set ℕ, C ⊆ B' → C.Infinite → ∃ w : Ultrafilter ℕ, C ∈ w ∧
        ∃ y : traces 𝒯 B, y ∈ U ∧ ∀ t, y.val t = true ↔ t.val ∈ w := by
      intro C hC hCi
      obtain ⟨w, hw, hCw⟩ := exists_ultrafilter hCi
      have hBw : B' ∈ w := mem_of_superset hCw hC
      refine ⟨w, hCw, ⟨f w, w, hw, mem_of_superset hBw inter_subset_left, fun t ↦ by simp [f]⟩,
        hOU (hFv fun t ht ↦ ?_), fun t ↦ by simp [f]⟩
      have h3 : t.val ∈ w ↔ t.val ∈ u := by
        have h4 : {n | n ∈ t.val ↔ t.val ∈ u} ∈ w := mem_of_superset hBw fun n hn ↦
          mem_iInter₂.1 hn.2 t ht
        by_cases htu : t.val ∈ u
        · refine iff_of_true (mem_of_superset h4 fun n hn ↦ ?_) htu
          exact hn.2 htu
        · refine iff_of_false (Ultrafilter.compl_mem_iff_notMem.1
            (mem_of_superset h4 fun n hn h ↦ htu (hn.1 h))) htu
      have : f w t = χ.val t := by
        rw [Bool.eq_iff_iff, huχ t, ← h3]
        simp [f]
      change f w t ∈ v t
      rw [this]
      exact (hv t ht).2
    obtain ⟨w1, hw1, y1, hy1, hy1'⟩ := key _ inter_subset_left h1
    obtain ⟨w2, hw2, y2, hy2, hy2'⟩ := key _ sdiff_subset h2
    by_cases hy : y1 = χ
    · refine ⟨y2, ⟨hy2, mem_univ _⟩, fun h ↦ ?_⟩
      have h3 : y2.val ⟨t, ht⟩ = true := by
        rw [h, ← hy]
        exact (hy1' ⟨t, ht⟩).2 (mem_of_superset hw1 inter_subset_right)
      have h4 := inter_mem ((hy2' ⟨t, ht⟩).1 h3) hw2
      obtain ⟨n, hn1, hn2⟩ := w2.nonempty_of_mem h4
      exact hn2.2 hn1
    · exact ⟨y1, ⟨hy1, mem_univ _⟩, hy⟩
  exact CardinalFunctions.PerfectCardinality.continuum_le_cardinal
    ⟨Set.univ, PerfectSpace.univ_perfect _, univ_nonempty⟩

/-- There is a thin family of distinct non-principal ultrafilters such that every infinite set
belongs to two of them. -/
public theorem exists_thin : ∃ (I : Type) (p : I → Ultrafilter ℕ), Injective p ∧
    (∀ i, (p i : Filter ℕ) ≤ cofinite) ∧
    (∀ B : Set ℕ, B.Infinite → ∃ i j, i ≠ j ∧ B ∈ p i ∧ B ∈ p j) ∧ Thin p := by
  obtain ⟨𝒯, hT, hs⟩ := exists_laminar
  let I : Type := {B : Set ℕ // B.Infinite} × Bool
  have hI : #I ≤ 𝔠 := by
    rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    refine (mul_le_mul' ((mk_subtype_le _).trans_eq (by rw [mk_set, mk_nat, two_power_aleph0]))
      ((lt_aleph0_of_finite Bool).le.trans aleph0_le_continuum)).trans ?_
    rw [continuum_mul_self]
  obtain ⟨g, hg, hgC⟩ := Solutions.TbeOp8393.LayeredRemainder.exists_injective_mem hI
    (fun i ↦ traces 𝒯 i.1.val) fun i ↦ continuum_le_traces hs i.1.property
  choose p hp hBp hgp using hgC
  have hinj : ∀ i j, (∀ t ∈ 𝒯, (t ∈ p i ↔ t ∈ p j)) → i = j := fun i j h ↦ hg (funext fun t ↦ by
    rw [Bool.eq_iff_iff, hgp i t, hgp j t]
    exact h t.val t.property)
  exact ⟨I, p, fun i j h ↦ hinj i j fun t _ ↦ by rw [h], hp,
    fun B hB ↦ ⟨(⟨B, hB⟩, true), (⟨B, hB⟩, false),
      fun h ↦ Bool.noConfusion (congrArg Prod.snd h), hBp (⟨B, hB⟩, true),
      hBp (⟨B, hB⟩, false)⟩, thin hT hp hinj⟩

end TopologyByExample.OpenProblems.Resolved.TreeUltrafilters
