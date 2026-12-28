/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlockTowers

/-!
# Combinatorial properties of two towers

Under the continuum hypothesis there are two families of infinite sets of natural numbers, closed
under finite changes and linearly ordered by almost inclusion, with the following properties. No
infinite set is almost contained in all members of one of the families. Each sequence of open sets
of the Cantor space that contains each finite part of a family infinitely often has a subsequence
the traces of which are linearly ordered by almost inclusion. For each family of intervals with
finite sections, some member of one of the two families meets only finitely many intervals, or
there are members of the two families that are separated by infinitely many intervals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BlockSequences

/-- Almost inclusion of sets of natural numbers. -/
def Almost (t t' : Set ℕ) : Prop := ∀ᶠ m in atTop, m ∈ t → m ∈ t'

theorem Same.symm {t t' : Set ℕ} (h : Same t t') : Same t' t := h.mono fun _ ↦ Iff.symm

theorem Same.trans {t t' t'' : Set ℕ} (h : Same t t') (h' : Same t' t'') : Same t t'' :=
  (h.and h').mono fun _ hm ↦ hm.1.trans hm.2

theorem Same.almost {t t' : Set ℕ} (h : Same t t') : Almost t t' := h.mono fun _ ↦ Iff.mp

theorem Almost.trans {t t' t'' : Set ℕ} (h : Almost t t') (h' : Almost t' t'') : Almost t t'' :=
  (h.and h').mono fun _ hm ↦ hm.2 ∘ hm.1

/-- A chain of infinite sets of natural numbers that is unbounded and uniformizes sequences of open
sets. -/
structure IsTower (S : Set (Set ℕ)) : Prop where
  nonempty : S.Nonempty
  infinite : ∀ t ∈ S, t.Infinite
  same : ∀ t ∈ S, ∀ t', Same t' t → t' ∈ S
  chain : ∀ t ∈ S, ∀ t' ∈ S, Almost t t' ∨ Almost t' t
  unbounded : ∀ P : Set ℕ, P.Infinite → ∃ t ∈ S, ¬Almost P t
  uniform : ∀ U : ℕ → Set (ℕ → Bool), (∀ n, IsOpen (U n)) →
    (∀ F : Set (Set ℕ), F.Finite → F ⊆ S → {n | ∀ t ∈ F, t ∈ fam (U n)}.Infinite) →
    ∃ n : ℕ → ℕ, StrictMono n ∧
      (∀ t ∈ S, ∀ c : Bool, {j | t ∈ fam (U (n (2 * j + c.toNat)))}.Infinite) ∧
      ∀ t ∈ S, ∀ t' ∈ S, (∀ᶠ j in atTop, t ∈ fam (U (n j)) → t' ∈ fam (U (n j))) ∨
        ∀ᶠ j in atTop, t' ∈ fam (U (n j)) → t ∈ fam (U (n j))

theorem IsBlock.eventually_index {z : ℕ → Finset ℕ} (hz : IsBlock z) {p : ℕ → Prop}
    (hp : ∀ᶠ m in atTop, p m) : ∀ᶠ j in atTop, ∀ m ∈ z j, p m := by
  obtain ⟨M, hM⟩ := eventually_atTop.mp hp
  filter_upwards [eventually_ge_atTop M] with j hj m hm
  exact hM m (hj.trans (hz.le_of_mem hm))

theorem IsBlock.almost_index {z : ℕ → Finset ℕ} (hz : IsBlock z) {s s' : Set ℕ}
    (h : Almost (uni z s) (uni z s')) : ∀ᶠ j in atTop, j ∈ s → j ∈ s' := by
  filter_upwards [hz.eventually_index h] with j hj hjs
  obtain ⟨m, hm⟩ := hz.nonempty j
  obtain ⟨i, hi, hmi⟩ := hj m hm ⟨j, hjs, hm⟩
  rwa [hz.index_unique hm hmi]

theorem IsBlock.tot_infinite {z : ℕ → Finset ℕ} (hz : IsBlock z) : (tot z).Infinite := by
  refine infinite_of_forall_exists_gt fun M ↦ ?_
  obtain ⟨m, hm⟩ := hz.nonempty (M + 1)
  exact ⟨m, ⟨_, hm⟩, (Nat.lt_succ_self M).trans_le (hz.le_of_mem hm)⟩

theorem Same.infinite {t t' : Set ℕ} (h : Same t t') (ht : t'.Infinite) : t.Infinite := by
  rw [← Nat.frequently_atTop_iff_infinite] at ht ⊢
  exact (ht.and_eventually h).mono fun _ hm ↦ hm.2.mpr hm.1

/-- The two towers. -/
theorem exists_towers (hCH : continuum.{0} = aleph 1) :
    ∃ T : Bool → Set (Set ℕ), (∀ c, IsTower (T c)) ∧
      ∀ W : Set (ℕ × ℕ), (∀ m, {p ∈ W | p.1 = m}.Finite) →
        (∃ c, ∃ t ∈ T c, {p ∈ W | Meets t p}.Finite) ∨
        ∃ t ∈ T true, ∃ t' ∈ T false, {p ∈ W | Meets t p ∧ ¬Meets t' p}.Infinite ∧
          {p ∈ W | Meets t' p ∧ ¬Meets t p}.Infinite := by
  obtain ⟨f, hf, hfb, hfd⟩ := exists_sequence hCH
  have hle {a b} (hab : b ≤ a) (c) : Below (f a c) (f b c) := by
    rcases hab.eq_or_lt with rfl | h
    · exact .refl _
    · exact hfb a b h c
  have hal {a b} (hab : b ≤ a) (c) : Almost (tot (f a c)) (tot (f b c)) := (hle hab c).tot (hf a c)
  have hmem (a c) : tot (f a c) ∈ {t | ∃ a, Same t (tot (f a c))} :=
    ⟨a, .of_forall fun _ ↦ Iff.rfl⟩
  refine ⟨fun c ↦ {t | ∃ a, Same t (tot (f a c))}, fun c ↦ ⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨a, -⟩ := hfd (.inr (.inl ∅))
    exact ⟨_, hmem a c⟩
  · rintro t ⟨a, ha⟩
    exact ha.infinite (hf a c).tot_infinite
  · rintro t ⟨a, ha⟩ t' ht'
    exact ⟨a, ht'.trans ha⟩
  · rintro t ⟨a, ha⟩ t' ⟨b, hb⟩
    rcases le_total a b with h | h
    · exact .inr (hb.almost.trans ((hal h c).trans ha.symm.almost))
    · exact .inl (ha.almost.trans ((hal h c).trans hb.symm.almost))
  · intro P hP
    obtain ⟨a, ha⟩ := hfd (.inr (.inl P))
    exact ⟨_, hmem a c, ha hP c⟩
  · intro U hU hinf
    obtain ⟨a, ha⟩ := hfd (.inl (c, fun n ↦ ⟨U n, hU n⟩))
    rcases ha with ⟨F, hF, hFo, hFi⟩ | ⟨z, n, h⟩
    · refine (hFi (hinf F hF fun t ht ↦ ?_)).elim
      rcases hFo ht with ⟨b, -, hb⟩ | hb
      · exact ⟨b, hb⟩
      · exact ⟨a, hb⟩
    have key : ∀ t, (∃ a, Same t (tot (f a c))) → (∀ᶠ j in atTop, t ∈ fam (U (n j))) ∨
        ∃ s : Set ℕ, s.Infinite ∧ Same t (uni z {j | j / 2 ∈ s}) ∧
          ∀ᶠ j in atTop, (t ∈ fam (U (n j)) ↔ j / 2 ∈ s) := by
      rintro t ⟨b, hb⟩
      rcases lt_or_ge b a with hba | hab
      · exact .inl (h.old t ⟨b, hba, hb⟩)
      · have h1 : Below (f b c) (merge z) := (hle hab c).trans (hf a c) (hf b c) h.below
        obtain ⟨s, hs, hsame⟩ := h1.exists_uni h.block.merge (hf b c) infinite_univ
        rw [uni_univ, uni_merge] at hsame
        have h2 : {j | j / 2 ∈ s}.Infinite := infinite_of_forall_exists_gt fun M ↦ by
          obtain ⟨i, hi, hMi⟩ := hs.exists_gt M
          exact ⟨2 * i, by simpa using hi, by lia⟩
        refine (h.new _ h2 t (hb.trans hsame)).imp id fun h3 ↦ ⟨s, hs, hb.trans hsame, h3⟩
    refine ⟨n, h.mono, fun t ht d ↦ ?_, fun t ht t' ht' ↦ ?_⟩
    · have hφ : Tendsto (fun j ↦ 2 * j + d.toNat) atTop atTop :=
        tendsto_atTop_mono (fun j ↦ show j ≤ 2 * j + d.toNat by lia) tendsto_id
      rcases key t ht with h1 | ⟨s, hs, -, h1⟩
      · exact Nat.frequently_atTop_iff_infinite.mp (hφ.eventually h1).frequently
      · rw [← Nat.frequently_atTop_iff_infinite] at hs ⊢
        refine (hs.and_eventually (hφ.eventually h1)).mono fun j hj ↦ hj.2.mpr ?_
        rw [show (2 * j + d.toNat) / 2 = j by have := d.toNat_lt; lia]
        exact hj.1
    · rcases key t ht with h1 | ⟨s, hs, hts, h1⟩
      · exact .inr (h1.mono fun j hj _ ↦ hj)
      rcases key t' ht' with h2 | ⟨s', hs', hts', h2⟩
      · exact .inl (h2.mono fun j hj _ ↦ hj)
      have h3 : Almost t t' ∨ Almost t' t := by
        obtain ⟨a, ha⟩ := ht
        obtain ⟨b, hb⟩ := ht'
        rcases le_total a b with h | h
        · exact .inr (hb.almost.trans ((hal h c).trans ha.symm.almost))
        · exact .inl (ha.almost.trans ((hal h c).trans hb.symm.almost))
      rcases h3 with h3 | h3
      · left
        have h4 := h.block.almost_index (hts.symm.almost.trans (h3.trans hts'.almost))
        filter_upwards [h1, h2, h4] with j hj hj' hjs h5
        exact hj'.mpr (hjs (hj.mp h5))
      · right
        have h4 := h.block.almost_index (hts'.symm.almost.trans (h3.trans hts.almost))
        filter_upwards [h1, h2, h4] with j hj hj' hjs h5
        exact hj.mpr (hjs (hj'.mp h5))
  · intro W hW
    obtain ⟨a, ha⟩ := hfd (.inr (.inr W))
    rcases ha hW with ⟨c, hc⟩ | h
    · exact .inl ⟨c, _, hmem a c, not_infinite.mp hc⟩
    · exact .inr ⟨_, hmem a true, _, hmem a false, h true, h false⟩

end TopologyByExample.OpenProblems.Resolved.BlockSequences
