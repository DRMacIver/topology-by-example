/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Ground.StageExists
public import TopologyByExample.Wip.EightModels.Ground.DiamondRecursion
import TopologyByExample.Forcing.IndependentSplitting.Stationary
import TopologyByExample.Forcing.Layer020
import Mathlib.SetTheory.ZFC.Rank

/-!
# The family of perfect trees and its points

Under `♢` the recursion gives an increasing sequence of length `ω₁` of countable admissible families
of perfect trees, an increasing sequence of countable sets of predense sequences of tuples, and
pairwise different points. Every sequence of tuples which belongs to a stage remains predense. If it
belongs to an earlier stage, then every tuple of different later points is contained in one of its
rows.

The construction follows notes in this repository by Codex (OpenAI's AI model) under the direction
of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel PartitionTight Encodable RandomGuess IndependentSplitting

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- A sequence of stages. The set `r` is the function `α ↦ U α`, and `ι` numbers the sets of natural
numbers. -/
structure IsSystem (V : Set ZFSet.{u}) [TransitiveModel V] (ι r : ZFSet.{u})
    (G U : ZFSet.{u} → Set ℕ) : Prop where
  memι : ι ∈ V
  inj : IsInjection (powersetIn V ZFSet.omega) (aleph1In V) ι
  memr : r ∈ V
  func : ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) r
  stage : ∀ α ∈ aleph1In V, G α ∈ reals V ∧ U α ∈ reals V ∧ apply r α = natSet (U α) ∧
    IsStage (G α) (U α)
  past_all : ∀ α ∈ aleph1In V, ∀ β ∈ α, ∃ n, past (G α) n = U β
  past_only : ∀ α ∈ aleph1In V, ∀ n, past (G α) n = ∅ ∨ ∃ β ∈ α, past (G α) n = U β
  guessed : ∀ D ∈ V, ∀ C ∈ V, IsClubIn V C → ∃ α ∈ C, α ∈ aleph1In V ∧
    (∀ S ∈ reals V, natSet S ∈ D → ∀ ξ ∈ α, ZFSet.pair (natSet S) ξ ∈ ι →
      ∃ n, guess (G α) n = S) ∧
    ∀ n, guess (G α) n = ∅ ∨ natSet (guess (G α) n) ∈ D

/-- **Under `♢` there is a sequence of stages.** -/
theorem exists_isSystem (hD : DiamondIn V) : ∃ ι r G U, IsSystem V ι r G U := by
  obtain ⟨Φ, hΦ, hR⟩ := exists_definable_isStage (V := V)
  obtain ⟨ι, h₁, h₂, r, h₃, h₄, G, U, h₅, h₆, h₇, h₈⟩ :=
    exists_diamond_recursion hD hΦ hR fun G hG ↦ exists_isStage hG
  exact ⟨ι, r, G, U, h₁, h₂, h₃, h₄, h₅, h₆, h₇, h₈⟩

/-- The trees of the stage `α`. -/
def Trees (U : ZFSet.{u} → Set ℕ) (α : ZFSet.{u}) : Set (Set Str) := Set.range (treeOf (U α))

/-- The sequence `A` belongs to the stage `α`. -/
def SealedAt (U : ZFSet.{u} → Set ℕ) (α : ZFSet.{u}) (A : Family) : Prop := ∃ m, famOf (U α) m = A

/-- The family of all trees. -/
def AllTrees (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) : Set (Set Str) :=
  {T | ∃ α ∈ aleph1In V, T ∈ Trees U α}

/-! ### The trees of the earlier stages -/

theorem oldTree_cone (G : Set ℕ) (s : Str) :
    oldTree G (Nat.pair 0 (encode s)) = below Set.univ s := by
  ext t
  simp [oldTree, below]

theorem oldTree_past {G : Set ℕ} {n : ℕ} (h : Live (past G n)) (r : ℕ) :
    oldTree G (Nat.pair (n + 1) r) = treeOf (past G n) r := by
  ext t
  simp only [oldTree, Nat.unpair_pair, Set.mem_ofPred_eq, Nat.add_eq_zero_iff, one_ne_zero,
    and_false, false_imp_iff, true_and, Nat.add_right_cancel_iff]
  exact ⟨fun h' ↦ h' n rfl h, fun h' m hm _ ↦ hm ▸ h'⟩

theorem oldTree_cases (G : Set ℕ) (a : ℕ) : (∃ s, oldTree G a = below Set.univ s) ∨
    ∃ n r, Live (past G n) ∧ oldTree G a = treeOf (past G n) r := by
  have huniv {a : ℕ} (h : ∀ t, t ∈ oldTree G a) : ∃ s, oldTree G a = below Set.univ s :=
    ⟨[], below_nil.symm ▸ Set.eq_univ_of_forall h⟩
  rw [← Nat.pair_unpair a]
  rcases a.unpair.1 with _ | n
  · by_cases h : ∃ s : Str, encode s = a.unpair.2
    · obtain ⟨s, h⟩ := h
      exact .inl ⟨s, h ▸ oldTree_cone G s⟩
    · refine .inl (huniv fun t ↦ ⟨fun _ s hs ↦ (h ⟨s, by simpa using hs⟩).elim, fun n hn ↦ ?_⟩)
      simp at hn
  · by_cases h : Live (past G n)
    · exact .inr ⟨n, _, h, oldTree_past h _⟩
    · refine .inl (huniv fun t ↦ ⟨fun h₀ ↦ by simp at h₀, fun m hm hl ↦ ?_⟩)
      obtain rfl : n = m := by simpa using hm
      exact (h hl).elim

theorem oldFam_past {G : Set ℕ} {n : ℕ} (h : Live (past G n)) (m : ℕ) :
    oldFam G (Nat.pair n m) = famOf (past G n) m := by
  funext k i
  ext t
  simp [oldFam, h]

theorem oldFam_cases (G : Set ℕ) (m : ℕ) : (oldFam G m = fun _ _ ↦ Set.univ) ∨
    ∃ n m', Live (past G n) ∧ oldFam G m = famOf (past G n) m' := by
  by_cases h : Live (past G m.unpair.1)
  · exact .inr ⟨_, m.unpair.2, h, by rw [← oldFam_past h, Nat.pair_unpair]⟩
  · refine .inl (funext fun k ↦ funext fun i ↦ Set.eq_univ_of_forall fun t h' ↦ (h h').elim)

/-- The restrictions of the full tree to comparable nodes. -/
theorem below_cone {s t : Str} (h : t ∈ below Set.univ s) :
    ∃ s', below (below Set.univ s) t = below Set.univ s' := by
  rcases h.2 with h | h
  · exact ⟨s, below_below_of_prefix h⟩
  · exact ⟨t, below_below h⟩

theorem cone_mem {G U : ZFSet.{u} → Set ℕ} {α : ZFSet.{u}} (h : IsNext (G α) (U α)) (s : Str) :
    below Set.univ s ∈ Trees U α := by
  obtain ⟨r, hr⟩ := h.trees (Nat.pair 0 (encode s))
  exact ⟨r, (Set.ext hr).trans (oldTree_cone _ s)⟩

theorem live_of_isNext {G U : Set ℕ} (h : IsNext G U) : Live U := h.adm.1 0

/-- Finitely many countable ordinals below a nonzero ordinal have a common bound. -/
theorem exists_bound {α : ZFSet.{u}} (hα : α ∈ aleph1In V) {P : ℕ → ZFSet.{u} → Prop}
    (hP : ∀ j, ∀ β ∈ α, ∀ γ ∈ α, β ∈ γ → P j β → P j γ) {β₀ : ZFSet.{u}} (h₀ : β₀ ∈ α) (L : ℕ)
    (h : ∀ j < L, ∃ β ∈ α, P j β) : ∃ γ ∈ α, (γ = β₀ ∨ β₀ ∈ γ) ∧ ∀ j < L, P j γ := by
  induction L with
  | zero => exact ⟨β₀, h₀, .inl rfl, by simp⟩
  | succ L ih =>
    obtain ⟨γ, hγ, hγ₀, hγP⟩ := ih fun j hj ↦ h j (by omega)
    obtain ⟨β, hβ, hβP⟩ := h L (by omega)
    rcases lt_trichotomy_aleph1 (mem_aleph1_trans hγ hα) (mem_aleph1_trans hβ hα) with hc | hc | hc
    · refine ⟨β, hβ, ?_, fun j hj ↦ ?_⟩
      · rcases hγ₀ with rfl | hγ₀
        · exact .inr hc
        · exact .inr (mem_trans_aleph1 (mem_aleph1_trans hβ hα) hγ₀ hc)
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
        · exact hP j γ hγ β hβ hc (hγP j hj)
        · exact hβP
    · refine ⟨γ, hγ, hγ₀, fun j hj ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
      · exact hγP j hj
      · exact hc ▸ hβP
    · refine ⟨γ, hγ, hγ₀, fun j hj ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hj | rfl
      · exact hγP j hj
      · exact hP _ β hβ γ hγ hc hβP

namespace IsSystem

variable {ι r α β γ : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ} (H : IsSystem V ι r G U)

include H

private theorem trees_of_next (hα : α ∈ aleph1In V) (hβ : β ∈ α) (h : IsNext (G α) (U α))
    (hl : Live (U β)) : Trees U β ⊆ Trees U α ∧ ∀ A, SealedAt U β A → SealedAt U α A := by
  obtain ⟨n, hn⟩ := H.past_all α hα β hβ
  constructor
  · rintro _ ⟨a, rfl⟩
    obtain ⟨r, hr⟩ := h.trees (Nat.pair (n + 1) a)
    exact ⟨r, (Set.ext hr).trans ((oldTree_past (hn ▸ hl) a).trans (hn ▸ rfl))⟩
  · rintro _ ⟨m, rfl⟩
    obtain ⟨m', hm'⟩ := h.fams (Nat.pair n m)
    refine ⟨m', (funext fun k ↦ funext fun i ↦ Set.ext (hm' k i)).trans
      ((oldFam_past (hn ▸ hl) m).trans (hn ▸ rfl))⟩

private theorem isGoodPast_isNext (hα : α ∈ aleph1In V) :
    IsGoodPast (G α) ∧ IsNext (G α) (U α) := by
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  have ih (β) (hβ : β ∈ α) := (ih β hβ (mem_aleph1_trans hβ hα)).2
  have hl (β) (hβ : β ∈ α) : Live (U β) := live_of_isNext (ih β hβ)
  have hmono {β γ} (hβ : β ∈ α) (hγ : γ ∈ α) (hβγ : β ∈ γ) :=
    H.trees_of_next (mem_aleph1_trans hγ hα) hβγ (ih γ hγ) (hl β hβ)
  have hlive {n : ℕ} (h : Live (past (G α) n)) : ∃ β ∈ α, past (G α) n = U β :=
    (H.past_only α hα n).resolve_left fun h' ↦ by rw [h'] at h; exact h
  have hcases (a : ℕ) : (∃ s, oldTree (G α) a = below Set.univ s) ∨
      ∃ β ∈ α, oldTree (G α) a ∈ Trees U β := by
    refine (oldTree_cases (G α) a).imp id ?_
    rintro ⟨n, r, hn, h⟩
    obtain ⟨β, hβ, he⟩ := hlive hn
    exact ⟨β, hβ, r, by rw [h, he]⟩
  have hsub {β} (hβ : β ∈ α) : Trees U β ⊆ Set.range (oldTree (G α)) := by
    rintro _ ⟨a, rfl⟩
    obtain ⟨n, hn⟩ := H.past_all α hα β hβ
    exact ⟨_, (oldTree_past (hn ▸ hl β hβ) a).trans (hn ▸ rfl)⟩
  have hJ : IsAdmissible (Set.range (oldTree (G α))) := by
    refine ⟨?_, ⟨_, (oldTree_cone _ []).trans below_nil⟩, ?_⟩
    · rintro _ ⟨a, rfl⟩
      rcases hcases a with ⟨s, h⟩ | ⟨β, hβ, h⟩
      · exact h ▸ isPerfect_univ.below trivial
      · exact (admI_iff.mp (ih β hβ).adm).perfect _ h
    · rintro _ ⟨a, rfl⟩ s hs
      rcases hcases a with ⟨s', h⟩ | ⟨β, hβ, h⟩
      · rw [h] at hs ⊢
        obtain ⟨s'', h''⟩ := below_cone hs
        exact ⟨_, (oldTree_cone _ s'').trans h''.symm⟩
      · exact hsub hβ ((admI_iff.mp (ih β hβ).adm).below _ h s hs)
  suffices h : ∀ m, Predense (Set.range (oldTree (G α))) (oldFam (G α) m) from
    have h' : IsGoodPast (G α) := ⟨admI_iff.mpr hJ, fun m ↦ (preI_iff hJ).mpr (h m)⟩
    ⟨h', (H.stage α hα).2.2.2 h'⟩
  intro m
  rcases oldFam_cases (G α) m with h | ⟨n, m', hn, h⟩
  · rw [h]
    exact fun p hp _ ↦ ⟨0, fun i ↦ ⟨p i, hp i, subset_rfl, Set.subset_univ _⟩⟩
  · obtain ⟨β, hβ, he⟩ := hlive hn
    rw [h, he]
    rintro p hp ⟨L, hL⟩
    obtain ⟨γ, hγ, hβγ, hγp⟩ := exists_bound hα (P := fun j γ ↦ p j ∈ Trees U γ)
      (fun j β hβ γ hγ hβγ h ↦ (hmono hβ hγ hβγ).1 h) hβ L fun j _ ↦ by
        obtain ⟨a, ha⟩ := hp j
        rcases hcases a with ⟨s, h⟩ | ⟨δ, hδ, h⟩
        · exact ⟨β, hβ, ha ▸ h ▸ cone_mem (ih β hβ) s⟩
        · exact ⟨δ, hδ, ha ▸ h⟩
    have hs : SealedAt U γ (famOf (U β) m') := by
      rcases hβγ with rfl | hβγ
      · exact ⟨m', rfl⟩
      · exact (hmono hβ hγ hβγ).2 _ ⟨m', rfl⟩
    obtain ⟨m'', hm⟩ := hs
    have hγJ := admI_iff.mp (ih γ hγ).adm
    obtain ⟨k, hk⟩ := (preI_iff hγJ).mp ((ih γ hγ).pre m'') p (fun j ↦ by
      rcases Nat.lt_or_ge j L with hj | hj
      · exact hγp j hj
      · exact hL j hj ▸ hγJ.full) ⟨L, hL⟩
    exact ⟨k, fun j ↦ hm ▸ (hk j).mono (hsub hγ) subset_rfl subset_rfl⟩

/-- The conditions for each stage are satisfied. -/
theorem isNext (hα : α ∈ aleph1In V) : IsNext (G α) (U α) := (H.isGoodPast_isNext hα).2

/-- The earlier stages fit together. -/
theorem admI_old (hα : α ∈ aleph1In V) : AdmI (oldTree (G α)) := (H.isGoodPast_isNext hα).1.1

theorem live (hα : α ∈ aleph1In V) : Live (U α) := live_of_isNext (H.isNext hα)

theorem trees_mono (hα : α ∈ aleph1In V) (hβ : β ∈ α) : Trees U β ⊆ Trees U α :=
  (H.trees_of_next hα hβ (H.isNext hα) (H.live (mem_aleph1_trans hβ hα))).1

theorem sealedAt_mono (hα : α ∈ aleph1In V) (hβ : β ∈ α) {A : Family} (h : SealedAt U β A) :
    SealedAt U α A :=
  (H.trees_of_next hα hβ (H.isNext hα) (H.live (mem_aleph1_trans hβ hα))).2 A h

theorem admissible (hα : α ∈ aleph1In V) : IsAdmissible (Trees U α) :=
  admI_iff.mp (H.isNext hα).adm

/-- The trees of the earlier stages belong to the sequence of old trees. -/
theorem trees_subset_old (hα : α ∈ aleph1In V) (hβ : β ∈ α) :
    Trees U β ⊆ Set.range (oldTree (G α)) := by
  rintro _ ⟨a, rfl⟩
  obtain ⟨n, hn⟩ := H.past_all α hα β hβ
  exact ⟨_, (oldTree_past (hn ▸ H.live (mem_aleph1_trans hβ hα)) a).trans (hn ▸ rfl)⟩

/-- An old tree belongs to an earlier stage. -/
theorem exists_of_old (hα : α ∈ aleph1In V) (h0 : ∅ ∈ α) (a : ℕ) :
    ∃ β ∈ α, oldTree (G α) a ∈ Trees U β := by
  rcases oldTree_cases (G α) a with ⟨s, h⟩ | ⟨n, r, hn, h⟩
  · exact ⟨∅, h0, h ▸ cone_mem (H.isNext (mem_aleph1_trans h0 hα)) s⟩
  · rcases H.past_only α hα n with he | ⟨β, hβ, he⟩
    · rw [he] at hn
      exact hn.elim
    · exact ⟨β, hβ, r, by rw [h, he]⟩

theorem old_subset (hα : α ∈ aleph1In V) : Set.range (oldTree (G α)) ⊆ Trees U α := by
  rintro _ ⟨a, rfl⟩
  obtain ⟨r, hr⟩ := (H.isNext hα).trees a
  exact ⟨r, Set.ext hr⟩

/-- **The family of all trees is admissible.** -/
theorem admissible_all : IsAdmissible (AllTrees V U) :=
  ⟨fun T ⟨_, hα, hT⟩ ↦ (H.admissible hα).perfect T hT,
    ⟨∅, zero_mem_aleph1, (H.admissible zero_mem_aleph1).full⟩,
    fun T ⟨α, hα, hT⟩ s hs ↦ ⟨α, hα, (H.admissible hα).below T hT s hs⟩⟩

/-- Finitely many trees belong to one stage after a given one. -/
theorem exists_stage {p : ℕ → Set Str} (hp : ∀ i, p i ∈ AllTrees V U) (hpf : Finitary p)
    (hα : α ∈ aleph1In V) : ∃ γ ∈ aleph1In V, α ∈ γ ∧ ∀ i, p i ∈ Trees U γ := by
  obtain ⟨L, hL⟩ := hpf
  have h (L : ℕ) : ∃ γ ∈ aleph1In V, α ∈ γ ∧ ∀ i < L, p i ∈ Trees U γ := by
    induction L with
    | zero => exact ⟨_, succ_mem_aleph1 hα, ZFSet.mem_insert _ _, by simp⟩
    | succ L ih =>
      obtain ⟨γ, hγ, hαγ, h⟩ := ih
      obtain ⟨β, hβ, h'⟩ := hp L
      rcases lt_trichotomy_aleph1 hγ hβ with hc | hc | hc
      · refine ⟨β, hβ, mem_trans_aleph1 hβ hαγ hc, fun i hi ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
        · exact H.trees_mono hβ hc (h i hi)
        · exact h'
      · refine ⟨γ, hγ, hαγ, fun i hi ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
        · exact h i hi
        · exact hc ▸ h'
      · refine ⟨γ, hγ, hαγ, fun i hi ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
        · exact h i hi
        · exact H.trees_mono hγ hc h'
  obtain ⟨γ, hγ, hαγ, h⟩ := h L
  refine ⟨γ, hγ, hαγ, fun i ↦ ?_⟩
  rcases Nat.lt_or_ge i L with hi | hi
  · exact h i hi
  · exact hL i hi ▸ (H.admissible hγ).full

/-- **Sealed sequences remain predense.** -/
theorem predense {A : Family} (hα : α ∈ aleph1In V) (h : SealedAt U α A) :
    Predense (AllTrees V U) A := by
  intro p hp hpf
  obtain ⟨γ, hγ, hαγ, hpγ⟩ := H.exists_stage hp hpf hα
  obtain ⟨m, rfl⟩ := H.sealedAt_mono hγ hαγ h
  obtain ⟨k, hk⟩ := (preI_iff (H.admissible hγ)).mp ((H.isNext hγ).pre m) p hpγ hpf
  exact ⟨k, fun i ↦ (hk i).mono (fun T hT ↦ ⟨γ, hγ, hT⟩) subset_rfl subset_rfl⟩

/-! ### The points -/

/-- The set of a stage codes a point. -/
theorem exists_pointOf (hα : α ∈ aleph1In V) :
    ∃ x : ℕ → Bool, ∀ s, s ∈ pointOf (U α) ↔ ∃ n, s = seg x n := by
  obtain ⟨hc, hl⟩ := (H.isNext hα).point
  choose σ hσ hσl using hl
  have hp {m n : ℕ} (h : m ≤ n) : σ m <+: σ n :=
    (hc _ _ (hσ m) (hσ n)).prefix_of_length (by simpa [hσl] using h)
  obtain ⟨x, hx⟩ := exists_point (σ := fun n ↦ σ (n + 1)) (fun n ↦ hp (by omega))
    fun n ↦ by simp [hσl]
  have hx' (n : ℕ) : seg x n = σ n := by
    cases n with
    | zero => rw [List.eq_nil_of_length_eq_zero (hσl 0)]; rfl
    | succ n => simpa [hσl] using hx n
  refine ⟨x, fun s ↦ ⟨fun hs ↦ ⟨s.length, ?_⟩, ?_⟩⟩
  · rw [hx']
    exact ((hc _ _ hs (hσ _)).prefix_of_length (hσl _).ge).eq_of_length (hσl _).symm
  · rintro ⟨n, rfl⟩
    exact hx' n ▸ hσ n

end IsSystem

/-- The point of the stage `α`. -/
noncomputable def pt (U : ZFSet.{u} → Set ℕ) (α : ZFSet.{u}) : ℕ → Bool :=
  open Classical in if h : ∃ x : ℕ → Bool, ∀ s, s ∈ pointOf (U α) ↔ ∃ n, s = seg x n then h.choose
    else fun _ ↦ false

open Classical in
/-- The sections of `A` at all coordinates in a finite set. -/
noncomputable def sects (A : Family) (s : Finset ℕ) (x : ℕ → ℕ → Bool) : Family := fun k i ↦
  if i ∈ s then {_t | InBody (A k i) (x i)} else A k i

theorem sects_insert {A : Family} {s : Finset ℕ} {x : ℕ → ℕ → Bool} {i : ℕ} (hi : i ∉ s) :
    sects A (insert i s) x = sect (sects A s x) i (x i) := by
  funext k j
  by_cases hj : j = i
  · subst hj
    simp [sects, sect, hi]
  · simp [sects, sect, hj]

namespace IsSystem

variable {ι r α β γ : ZFSet.{u}} {G U : ZFSet.{u} → Set ℕ} (H : IsSystem V ι r G U)

include H

theorem mem_pointOf (hα : α ∈ aleph1In V) {s : Str} :
    s ∈ pointOf (U α) ↔ ∃ n, s = seg (pt U α) n := by
  have h := H.exists_pointOf hα
  rw [pt, dite_eq_left h]
  exact h.choose_spec s

/-- **The points are different.** -/
theorem pt_injective (hα : α ∈ aleph1In V) (hβ : β ∈ aleph1In V) (h : pt U α = pt U β) :
    α = β := by
  have key {α β : ZFSet.{u}} (hα : α ∈ aleph1In V) (hβ : β ∈ α) (h : pt U α = pt U β) : False := by
    have hβ1 := mem_aleph1_trans hβ hα
    obtain ⟨n, hn⟩ := H.past_all α hα β hβ
    refine (H.isNext hα).new n (hn ▸ H.live hβ1) fun s ↦ ?_
    rw [hn, H.mem_pointOf hβ1, H.mem_pointOf hα, h]
  rcases lt_trichotomy_aleph1 hα hβ with hc | hc | hc
  · exact (key hβ hc h.symm).elim
  · exact hc
  · exact (key hα hc h).elim

/-- A section of an earlier sequence belongs to the stage. -/
theorem sealedAt_sect {A : Family} (hα : α ∈ aleph1In V) (hβ : β ∈ α) (h : SealedAt U β A)
    (i : ℕ) : SealedAt U α (sect A i (pt U α)) := by
  obtain ⟨m, rfl⟩ := h
  obtain ⟨n, hn⟩ := H.past_all α hα β hβ
  obtain ⟨m', hm'⟩ := (H.isNext hα).sects (Nat.pair n m) i
  refine ⟨m', funext fun k ↦ funext fun j ↦ Set.ext fun t ↦ (hm' k j t).trans ?_⟩
  rw [oldFam_past (hn ▸ H.live (mem_aleph1_trans hβ hα)), hn, mem_sect]
  simp [H.mem_pointOf hα, InBody]

/-- **Joint genericity.** A tuple of different points of stages after `β` is contained in one of the
rows of each sequence which belongs to the stage `β`. -/
theorem exists_row {A : Family} (hβ : β ∈ aleph1In V) (h : SealedAt U β A) (s : Finset ℕ)
    {ν : ℕ → ZFSet.{u}} (hν : ∀ i ∈ s, ν i ∈ aleph1In V ∧ β ∈ ν i)
    (hinj : ∀ i ∈ s, ∀ j ∈ s, ν i = ν j → i = j) :
    ∃ k, (∀ i ∈ s, InBody (A k i) (pt U (ν i))) ∧ ∀ i ∉ s, [] ∈ A k i := by
  classical
  have key : ∀ (n : ℕ) (s : Finset ℕ), s.card = n → (∀ i ∈ s, ν i ∈ aleph1In V ∧ β ∈ ν i) →
      (∀ i ∈ s, ∀ j ∈ s, ν i = ν j → i = j) → ∀ γ ∈ aleph1In V, β ∈ γ → (∀ i ∈ s, ν i ∈ γ) →
        ∃ δ ∈ γ, SealedAt U δ (sects A s fun i ↦ pt U (ν i)) := by
    intro n
    induction n with
    | zero =>
      intro s hs _ _ γ _ hβγ _
      obtain rfl := Finset.card_eq_zero.mp hs
      refine ⟨β, hβγ, ?_⟩
      convert h using 1
      funext k i
      simp [sects]
    | succ n ih =>
      intro s hs hν hinj γ hγ hβγ hsγ
      obtain ⟨i, hi, hmax⟩ := s.exists_max_image (fun i ↦ (ν i).rank)
        (Finset.card_pos.mp (by omega))
      have hlt (j) (hj : j ∈ s.erase i) : ν j ∈ ν i := by
        obtain ⟨hji, hj⟩ := Finset.mem_erase.mp hj
        rcases lt_trichotomy_aleph1 (hν j hj).1 (hν i hi).1 with hc | hc | hc
        · exact hc
        · exact (hji (hinj j hj i hi hc)).elim
        · exact ((hmax j hj).not_gt (ZFSet.rank_lt_of_mem hc)).elim
      obtain ⟨δ, hδ, h'⟩ := ih (s.erase i) (by rw [Finset.card_erase_of_mem hi]; omega)
        (fun j hj ↦ hν j (Finset.mem_of_mem_erase hj)) (fun j hj j' hj' ↦
          hinj j (Finset.mem_of_mem_erase hj) j' (Finset.mem_of_mem_erase hj')) (ν i) (hν i hi).1
        (hν i hi).2 hlt
      refine ⟨ν i, hsγ i hi, ?_⟩
      rw [← Finset.insert_erase hi, sects_insert (Finset.notMem_erase i s)]
      exact H.sealedAt_sect (hν i hi).1 hδ h' i
  obtain ⟨γ, hγ, hβγ, hsγ⟩ : ∃ γ ∈ aleph1In V, β ∈ γ ∧ ∀ i ∈ s, ν i ∈ γ := by
    clear key hinj
    induction s using Finset.induction_on with
    | empty => exact ⟨_, succ_mem_aleph1 hβ, ZFSet.mem_insert _ _, by simp⟩
    | insert i s hi ih =>
      obtain ⟨γ, hγ, hβγ, h⟩ := ih fun j hj ↦ hν j (Finset.mem_insert_of_mem hj)
      refine ⟨γ ∪ insert (ν i) (ν i), union_mem_aleph1In hγ
        (succ_mem_aleph1 (hν i (Finset.mem_insert_self i s)).1), ZFSet.mem_union.mpr (.inl hβγ),
        fun j hj ↦ ZFSet.mem_union.mpr ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact .inr (ZFSet.mem_insert _ _)
      · exact .inl (h j hj)
  obtain ⟨δ, hδ, h'⟩ := key _ s rfl hν hinj γ hγ hβγ hsγ
  have hδ1 := mem_aleph1_trans hδ hγ
  obtain ⟨k, hk⟩ := H.predense hδ1 h' (fun _ ↦ Set.univ) (fun _ ↦ H.admissible_all.full)
    ⟨0, fun _ _ ↦ rfl⟩
  have hnil (i : ℕ) : [] ∈ sects A s (fun i ↦ pt U (ν i)) k i := by
    obtain ⟨R, hR, -, h⟩ := hk i
    exact h (H.admissible_all.perfect R hR).nil
  refine ⟨k, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · simpa [sects, hi] using hnil i
  · simpa [sects, hi] using hnil i

end IsSystem

end TopologyByExample.Forcing.EightModels
