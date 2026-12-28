/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Promises
public import TopologyByExample.OpenProblems.Resolved.TowerCH
public import Mathlib.Topology.Sets.Opens

/-!
# Countable stages of a construction of two sets of points

A stage consists of countably many points of the Cantor space and countably many promises, each
labelled with one of two letters, such that the points keep all promises with the same letter and no
set of natural numbers is bad for one letter while its complement is bad for the other. We show that
every stage can be enlarged so as to deal with a given set of natural numbers, or with a given
sequence of open sets, and that countable chains of stages have upper bounds. Under the continuum
hypothesis this gives a chain of stages that deals with all of them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SplitPromises

/-- Labelled points and labelled promises. -/
abbrev Stage := Set (Bool × (ℕ → Bool)) × Set (Bool × Promise)

/-- The sets that are finite or bad for a promise with the given label. -/
def ideal (σ : Stage) (c : Bool) : Set (ℕ → Bool) :=
  {A | (∃ m, ∀ n ≥ m, A n = false) ∨ ∃ p, (c, p) ∈ σ.2 ∧ A ∈ bad p}

/-- The complement of a set of natural numbers. -/
def co (A : ℕ → Bool) : ℕ → Bool := fun n ↦ !A n

theorem co_co (A : ℕ → Bool) : co (co A) = A := funext fun _ ↦ Bool.not_not _

/-- The conditions on a stage of the construction. -/
structure Good (σ : Stage) : Prop where
  points : σ.1.Countable
  promises : σ.2.Countable
  isOpen : ∀ q ∈ σ.2, ∀ i, IsOpen (q.2.1 i)
  infinite : ∀ q ∈ σ.1, ∀ m, ∃ n ≥ m, q.2 n = true
  keeps : ∀ c s p, (c, s) ∈ σ.1 → (c, p) ∈ σ.2 → Keeps s p
  apart : ∀ c A, A ∈ ideal σ c → co A ∉ ideal σ (!c)

/-- Ideals grow with the stage. -/
theorem ideal_mono {σ τ : Stage} (h : σ ≤ τ) (c : Bool) : ideal σ c ⊆ ideal τ c :=
  fun _ hA ↦ hA.imp_right fun ⟨p, hp, hAp⟩ ↦ ⟨p, h.2 hp, hAp⟩

/-- A countable chain of stages has an upper bound. -/
theorem Good.exists_le {S : Set Stage} (hS : S.Countable) (hn : S.Nonempty)
    (hc : IsChain (· ≤ ·) S) (hg : ∀ σ ∈ S, Good σ) : ∃ τ, Good τ ∧ ∀ σ ∈ S, σ ≤ τ := by
  have hdir {σ τ : Stage} (h : σ ∈ S) (h' : τ ∈ S) : ∃ ρ ∈ S, σ ≤ ρ ∧ τ ≤ ρ :=
    (hc.total h h').elim (fun hl ↦ ⟨τ, h', hl, le_rfl⟩) fun hl ↦ ⟨σ, h, le_rfl, hl⟩
  let τ : Stage := (⋃ σ ∈ S, σ.1, ⋃ σ ∈ S, σ.2)
  have h1 {q} : q ∈ τ.1 ↔ ∃ σ ∈ S, q ∈ σ.1 := by simp [τ]
  have h2 {q} : q ∈ τ.2 ↔ ∃ σ ∈ S, q ∈ σ.2 := by simp [τ]
  have hI {c A} (h : A ∈ ideal τ c) : ∃ σ ∈ S, A ∈ ideal σ c := by
    rcases h with h | ⟨p, hp, hA⟩
    · exact hn.imp fun σ hσ ↦ ⟨hσ, .inl h⟩
    · obtain ⟨σ, hσ, hpσ⟩ := h2.mp hp
      exact ⟨σ, hσ, .inr ⟨p, hpσ, hA⟩⟩
  refine ⟨τ, ⟨hS.biUnion fun σ hσ ↦ (hg σ hσ).points, hS.biUnion fun σ hσ ↦ (hg σ hσ).promises,
    fun q hq ↦ ?_, fun q hq ↦ ?_, fun c s p hs hp ↦ ?_, fun c A hA hA' ↦ ?_⟩, fun σ hσ ↦
      ⟨fun q hq ↦ h1.mpr ⟨σ, hσ, hq⟩, fun q hq ↦ h2.mpr ⟨σ, hσ, hq⟩⟩⟩
  · obtain ⟨σ, hσ, hq⟩ := h2.mp hq
    exact (hg σ hσ).isOpen q hq
  · obtain ⟨σ, hσ, hq⟩ := h1.mp hq
    exact (hg σ hσ).infinite q hq
  · obtain ⟨σ, hσ, hs⟩ := h1.mp hs
    obtain ⟨σ', hσ', hp⟩ := h2.mp hp
    obtain ⟨ρ, hρ, h, h'⟩ := hdir hσ hσ'
    exact (hg ρ hρ).keeps c s p (h.1 hs) (h'.2 hp)
  · obtain ⟨σ, hσ, hA⟩ := hI hA
    obtain ⟨σ', hσ', hA'⟩ := hI hA'
    obtain ⟨ρ, hρ, h, h'⟩ := hdir hσ hσ'
    exact (hg ρ hρ).apart c A (ideal_mono h c hA) (ideal_mono h' _ hA')

/-- A new point that keeps all promises with its label can be added to a stage. -/
theorem Good.insert_point {σ : Stage} (hσ : Good σ) {c : Bool} {s : ℕ → Bool}
    (hs : ∀ m, ∃ n ≥ m, s n = true) (hk : ∀ p, (c, p) ∈ σ.2 → Keeps s p) :
    Good (insert (c, s) σ.1, σ.2) := by
  refine ⟨hσ.points.insert _, hσ.promises, hσ.isOpen, ?_, ?_, hσ.apart⟩
  · rintro q (rfl | hq)
    · exact hs
    · exact hσ.infinite q hq
  · rintro d r p (h | h) hp
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      exact hk p hp
    · exact hσ.keeps d r p h hp

/-- Below a set of natural numbers that is not in the ideal of a label there is a new point with
that label. -/
theorem Good.exists_point {σ : Stage} (hσ : Good σ) {c : Bool} {A : ℕ → Bool} (hA : A ∉ ideal σ c)
    (k : ℕ) (t : Finset ℕ) :
    ∃ s ∈ slab k t A, Good (insert (c, s) σ.1, σ.2) := by
  have hA1 : ∀ m, ∃ n ≥ m, A n = true := by
    intro m
    by_contra! h
    exact hA (.inl ⟨m, fun n hn ↦ by simpa using h n hn⟩)
  obtain ⟨s, hs, hs1, hs2⟩ := exists_keeps hA1 (Φ := {p | (c, p) ∈ σ.2})
    (hσ.promises.preimage (Prod.mk_right_injective c)) (fun p hp ↦ hσ.isOpen _ hp)
    (fun p hp hb ↦ hA (.inr ⟨p, hp, hb⟩)) k t
  exact ⟨s, hs, hσ.insert_point hs1 hs2⟩

/-- A stage deals with a set of natural numbers if it has a point below the set with one label, or a
point below the complement with the other label. A stage deals with a labelled sequence of open sets
if it has a point with that label in only finitely many of them, or a promise for the sequence. -/
def Handles (σ : Stage) : (ℕ → Bool) ⊕ Bool × (ℕ → Opens (ℕ → Bool)) → Prop
  | .inl A => (∃ s, (true, s) ∈ σ.1 ∧ ∀ n, s n = true → A n = true) ∨
      ∃ s, (false, s) ∈ σ.1 ∧ ∀ n, s n = true → A n = false
  | .inr q => (∃ s, (q.1, s) ∈ σ.1 ∧ ∃ m, ∀ i ≥ m, s ∉ q.2 i) ∨
      ∃ B, (q.1, fun i ↦ (q.2 i : Set (ℕ → Bool)), B) ∈ σ.2

/-- Every stage can be enlarged so as to deal with a given set of natural numbers. -/
theorem Good.exists_split {σ : Stage} (hσ : Good σ) (A : ℕ → Bool) :
    ∃ τ, σ ≤ τ ∧ Good τ ∧ Handles τ (.inl A) := by
  by_cases hA : A ∈ ideal σ true
  · obtain ⟨s, hs, hg⟩ := hσ.exists_point (hσ.apart true A hA) 0 ∅
    refine ⟨(insert (false, s) σ.1, σ.2), ⟨subset_insert _ _, subset_rfl⟩, hg,
      .inr ⟨s, mem_insert _ _, fun n hn ↦ ?_⟩⟩
    simpa [co] using hs.2 n (Nat.zero_le n) hn
  · obtain ⟨s, hs, hg⟩ := hσ.exists_point hA 0 ∅
    exact ⟨(insert (true, s) σ.1, σ.2), ⟨subset_insert _ _, subset_rfl⟩, hg,
      .inl ⟨s, mem_insert _ _, fun n hn ↦ hs.2 n (Nat.zero_le n) hn⟩⟩

theorem continuous_co : Continuous co :=
  continuous_pi fun n ↦ continuous_of_discreteTopology.comp (continuous_apply n)

/-- Every stage can be enlarged so as to deal with a given sequence of open sets. -/
theorem Good.exists_cover {σ : Stage} (hσ : Good σ) (c : Bool) (U : ℕ → Opens (ℕ → Bool)) :
    ∃ τ, σ ≤ τ ∧ Good τ ∧ Handles τ (.inr (c, U)) := by
  classical
  by_cases h0 : ∃ s, (c, s) ∈ σ.1 ∧ ∃ m, ∀ i ≥ m, s ∉ U i
  · exact ⟨σ, le_rfl, hσ, .inl h0⟩
  push Not at h0
  have hD (A : ℕ → Bool) (hA : co A ∈ ideal σ (!c)) : A ∉ ideal σ c :=
    fun h ↦ hσ.apart c A h hA
  by_cases h1 : ∃ A, co A ∈ ideal σ (!c) ∧ ∃ k t m, ∀ i ≥ m, ¬(slab k t A ∩ U i).Nonempty
  · obtain ⟨A, hA, k, t, m, hm⟩ := h1
    obtain ⟨s, hs, hg⟩ := hσ.exists_point (hD A hA) k t
    exact ⟨(insert (c, s) σ.1, σ.2), ⟨subset_insert _ _, subset_rfl⟩, hg,
      .inl ⟨s, mem_insert _ _, m, fun i hi hsi ↦ hm i hi ⟨s, hs, hsi⟩⟩⟩
  push Not at h1
  have := hσ.promises.to_subtype
  let K : ℕ ⊕ {q : Bool × Promise // q ∈ σ.2} × Bool × ℕ × ℕ × Finset ℕ → Set (ℕ → Bool) :=
    Sum.elim (fun m ↦ {A | ∀ n ≥ m, co A n = false})
      fun r ↦ {A | r.1.val.1 = !c ∧ co A ∈ miss r.1.val.2 r.2}
  have hK : ∀ j, IsClosed (K j) := by
    rintro (m | r)
    · change IsClosed {A : ℕ → Bool | ∀ n ≥ m, co A n = false}
      simp only [ofPred_forall]
      exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
        (isClosed_discrete {false}).preimage ((continuous_apply n).comp continuous_co)
    · by_cases hr : r.1.val.1 = !c
      · convert (isClosed_miss (hσ.isOpen _ r.1.property) r.2).preimage continuous_co using 1
        ext A
        exact and_iff_right hr
      · convert isClosed_empty using 1
        exact eq_empty_of_forall_notMem fun A hA ↦ hr hA.1
  have hKD (A : ℕ → Bool) : co A ∈ ideal σ (!c) ↔ ∃ j, A ∈ K j := by
    constructor
    · rintro (⟨m, hm⟩ | ⟨p, hp, hA⟩)
      · exact ⟨.inl m, hm⟩
      · obtain ⟨q, hq⟩ := mem_iUnion.mp hA
        exact ⟨.inr (⟨_, hp⟩, q), rfl, hq⟩
    · rintro ⟨m | ⟨⟨⟨d, p⟩, hp⟩, q⟩, hA⟩
      · exact .inl ⟨m, hA⟩
      · obtain rfl : d = !c := hA.1
        exact .inr ⟨p, hp, mem_iUnion.mpr ⟨q, hA.2⟩⟩
  obtain ⟨B, hB, hBk⟩ := exists_promise hK (fun i ↦ (U i).isOpen)
    (fun j A hA k t m ↦ h1 A ((hKD A).mpr ⟨j, hA⟩) k t m) (X := {s | (c, s) ∈ σ.1})
    (hσ.points.preimage (Prod.mk_right_injective c)) h0
  have hbad {A} (hA : A ∈ bad (fun i ↦ (U i : Set (ℕ → Bool)), B)) : co A ∉ ideal σ (!c) :=
    fun h ↦ ((hKD A).mp h).elim fun j hj ↦ hB j A hj hA
  let τ : Stage := (σ.1, insert (c, (fun i ↦ (U i : Set (ℕ → Bool))), B) σ.2)
  have hI {d A} (hA : A ∈ ideal τ d) :
      A ∈ ideal σ d ∨ d = c ∧ A ∈ bad (fun i ↦ (U i : Set (ℕ → Bool)), B) := by
    rcases hA with h | ⟨p, hp | hp, hA⟩
    · exact .inl (.inl h)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hp
      exact .inr ⟨rfl, hA⟩
    · exact .inl (.inr ⟨p, hp, hA⟩)
  refine ⟨τ, ⟨subset_rfl, subset_insert _ _⟩, ⟨hσ.points, hσ.promises.insert _, ?_, hσ.infinite, ?_,
    fun d A hA hA' ↦ ?_⟩, .inr ⟨B, mem_insert _ _⟩⟩
  · rintro q (rfl | hq)
    · exact fun i ↦ (U i).isOpen
    · exact hσ.isOpen q hq
  · rintro d s p hs (hp | hp)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj hp
      exact hBk s hs
    · exact hσ.keeps d s p hs hp
  · rcases hI hA with h2 | ⟨rfl, h2⟩ <;> rcases hI hA' with h3 | ⟨h4, h3⟩
    · exact hσ.apart d A h2 h3
    · refine hbad h3 ?_
      rwa [co_co, ← h4, Bool.not_not]
    · exact hbad h2 h3
    · exact absurd h4 (by cases d <;> decide)

/-- The cofinite sets with one point in the complement, all with the first label. -/
def base : Stage := (range fun n ↦ (true, fun j ↦ decide (j ≠ n)), ∅)

theorem good_base : Good base := by
  refine ⟨countable_range _, countable_empty, fun _ h ↦ h.elim, ?_, fun _ _ _ _ h ↦ h.elim, ?_⟩
  · rintro _ ⟨n, rfl⟩ m
    exact ⟨max m (n + 1), le_max_left _ _, decide_eq_true (by have := le_max_right m (n + 1); lia)⟩
  · rintro c A (⟨m, hm⟩ | ⟨p, hp, -⟩) (⟨m', hm'⟩ | ⟨p', hp', -⟩)
    · have h1 := hm (max m m') (le_max_left _ _)
      have h2 := hm' (max m m') (le_max_right _ _)
      simp [co, h1] at h2
    · exact hp'.elim
    · exact hp.elim
    · exact hp.elim

theorem mk_opens : #(Opens (ℕ → Bool)) ≤ continuum := by
  let B := countableBasis (ℕ → Bool)
  have h : #(Opens (ℕ → Bool)) ≤ #(Set B) := by
    refine mk_le_of_injective (f := fun U ↦ {b | b.val ⊆ U}) fun U V h ↦ ?_
    have key (U V : Opens (ℕ → Bool)) (h : {b : B | b.val ⊆ U} ⊆ {b | b.val ⊆ V}) : U ≤ V := by
      intro x hx
      obtain ⟨b, hb, hxb, hbU⟩ :=
        (isBasis_countableBasis (ℕ → Bool)).exists_subset_of_mem_open hx U.isOpen
      exact h (show (⟨b, hb⟩ : B).val ⊆ U from hbU) hxb
    exact (key U V h.subset).antisymm (key V U h.superset)
  refine h.trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero
    (le_aleph0_iff_set_countable.mpr (countable_countableBasis (ℕ → Bool)))

/-- Under the continuum hypothesis there is a chain of stages that deals with all sets of natural
numbers and with all labelled sequences of open sets. -/
theorem exists_stages (hCH : continuum.{0} = aleph 1) :
    ∃ f : OmegaOne → Stage, (∀ a, Good (f a)) ∧ Monotone f ∧ (∀ a, base ≤ f a) ∧
      ∀ q, ∃ a, Handles (f a) q := by
  have hcard : #((ℕ → Bool) ⊕ Bool × (ℕ → Opens (ℕ → Bool))) ≤ #OmegaOne := by
    have h1 : #OmegaOne = continuum.{0} := by simp [OmegaOne, hCH]
    have h2 : #(ℕ → Opens (ℕ → Bool)) ≤ continuum := by
      rw [← power_def, mk_nat, ← continuum_power_aleph0]
      exact power_le_power_right mk_opens
    have h3 : #(ℕ → Bool) = continuum := by simp
    rw [h1, mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, h3]
    refine add_le_of_le aleph0_le_continuum le_rfl (mul_le_of_le aleph0_le_continuum ?_ h2)
    exact (mk_le_aleph0 (α := Bool)).trans aleph0_le_continuum
  obtain ⟨e⟩ := hcard
  let task (a : OmegaOne) := Function.invFun e a
  have htask : Function.Surjective task := Function.invFun_surjective e.injective
  obtain ⟨f, hf⟩ := TowerRecursion.exists_recursion (ι := OmegaOne) (β := Stage)
    (fun a f ↦ Good (f a) ∧ base ≤ f a ∧ (∀ b < a, f b ≤ f a) ∧ Handles (f a) (task a))
    (fun a f g hfg h ↦ by
      rw [← hfg a le_rfl]
      exact ⟨h.1, h.2.1, fun b hb ↦ hfg b hb.le ▸ h.2.2.1 b hb, h.2.2.2⟩)
    fun a f hf ↦ by
      obtain ⟨τ, hτ, hle⟩ := Good.exists_le (S := insert base (f '' Iio a))
        (((OmegaOne.countable_Iio a).image f).insert _) (insert_nonempty _ _) (by
          have h1 : IsChain (· ≤ ·) (f '' Iio a) := by
            rintro _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩ hbc
            rcases lt_trichotomy b c with h | rfl | h
            · exact .inl ((hf c hc).2.2.1 b h)
            · exact absurd rfl hbc
            · exact .inr ((hf b hb).2.2.1 c h)
          refine h1.insert ?_
          rintro _ ⟨b, hb, rfl⟩ _
          exact .inl (hf b hb).2.1) (by
          rintro _ (rfl | ⟨b, hb, rfl⟩)
          · exact good_base
          · exact (hf b hb).1)
      obtain ⟨ρ, h1, h2, h3⟩ : ∃ ρ, τ ≤ ρ ∧ Good ρ ∧ Handles ρ (task a) := by
        rcases task a with A | ⟨c, U⟩
        · exact hτ.exists_split A
        · exact hτ.exists_cover c U
      refine ⟨ρ, ?_⟩
      rw [Function.update_self]
      refine ⟨h2, (hle _ (mem_insert _ _)).trans h1, fun b hb ↦ ?_, h3⟩
      rw [Function.update_of_ne hb.ne]
      exact (hle _ (mem_insert_of_mem _ (mem_image_of_mem f hb))).trans h1
  refine ⟨f, fun a ↦ (hf a).1, fun a b hab ↦ ?_, fun a ↦ (hf a).2.1, fun q ↦ ?_⟩
  · rcases hab.eq_or_lt with rfl | h
    · exact le_rfl
    · exact (hf b).2.2.1 a h
  · obtain ⟨a, rfl⟩ := htask q
    exact ⟨a, (hf a).2.2.2⟩

end TopologyByExample.OpenProblems.Resolved.SplitPromises
