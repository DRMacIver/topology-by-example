/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.ProperTreeAxiom.Ground
import TopologyByExample.Forcing.ProperTreeAxiom.Transfer
import TopologyByExample.Forcing.Boolean.Elementary.Skolem
import TopologyByExample.Forcing.Boolean.Product.Extension
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.CohenSymmetry.Coding
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.Definability.ChoiceTables
import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
import TopologyByExample.Forcing.Ambient.Ordinals
import TopologyByExample.Forcing.Logic.Relativize

/-!
# Covering matrices and the countable-finite game

TBE-OP-0766, after Koszmider and Todorcevic. A matrix of small sets covering
all countable subsets, with a continuity condition, permits extension of
coherent families from any countable system of subspaces. For the background on
Jensen matrices see Todorcevic, Section 16 of https://www.math.toronto.edu/~stevo/cseq.pdf.

* `Families` proves this extension property by cardinal induction, then converts
  the resulting coherent family into a winning tactic using natural number ranks.
* `Internal` expresses the matrix hypothesis in set theory and proves the
  implication in the ambient universe.
* `Towers` through `Growth` construct the forcing. At uncountable cardinals of
  countable cofinality, conditions approximate the matrix by end extension.
  At other uncountable cardinals, initial segments suffice.
* The product has supports bounded below each infinite regular cardinal.
  Reflection supplies arbitrarily large cutoffs γ below the supercompact κ
  such that the initial product has size at most γ. Forcing first with the tail
  adds no sequences of length γ. The remaining small forcing preserves the
  bounds needed to keep κ regular and strong limit.
* `Cut` verifies ZFC and the matrix hypothesis in the rank segment at κ.
  Thus `consistent` certifies the positive consistency direction relative
  to a supercompact.

The rank induction adapts the argument in Forcing.LargeCardinals.Supercompact,
written by Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section
namespace TopologyByExample.OpenProblems.Resolved.TbeOp0766
open Set Cardinal Opit2Ch01To17

section Families
variable {S : Type}

private abbrev Entry (S : Type) := Set S × (S → ℕ)
private abbrev Family (S : Type) := Set (Entry S)
private abbrev Row (S : Type) := Set (Set S)

private def domainOf (R : Family S) : Row S := {A | ∃ f, (A, f) ∈ R}

private def pieces (T : Set S) : Row S := {A | A.Countable ∧ A ⊆ T}

private def span (W : Row S) : Row S := {A | ∃ T ∈ W, A ∈ pieces T}

private def Generated (D : Row S) : Prop := ∃ W : Row S, W.Countable ∧ D = span W

private structure Coherent (R : Family S) : Prop where
  finite : ∀ p ∈ R, ∀ k, {x ∈ p.1 | p.2 x ≤ k}.Finite
  agree : ∀ p ∈ R, ∀ q ∈ R, {x ∈ p.1 ∩ q.1 | p.2 x ≠ q.2 x}.Finite

private def Good (T : Set S) : Prop :=
  ∀ R : Family S, Coherent R → Generated (domainOf R) →
    ∃ P : Family S, R ⊆ P ∧ Coherent P ∧ domainOf P = domainOf R ∪ pieces T

private theorem gen_union {D E : Row S} (hd : Generated D) (he : Generated E) :
    Generated (D ∪ E) := by
  obtain ⟨W, hw, rfl⟩ := hd
  obtain ⟨V, hv, rfl⟩ := he
  refine ⟨W ∪ V, hw.union hv, ?_⟩
  ext A
  change (∃ T ∈ W, A ∈ pieces T) ∨ (∃ T ∈ V, A ∈ pieces T) ↔ ∃ T ∈ W ∪ V, A ∈ pieces T
  simp only [mem_union, or_and_right, exists_or]

private theorem gen_one (T : Set S) : Generated (pieces T) :=
  ⟨{T}, countable_singleton _, by ext; simp [span]⟩

private theorem dom_mono {R P : Family S} (h : R ⊆ P) : domainOf R ⊆ domainOf P :=
  fun _ ⟨f, hf⟩ ↦ ⟨f, h hf⟩


private theorem standardize {T : Set S} (ht : T.Countable) {R : Family S} (hr : Coherent R)
    (h : Generated (domainOf R)) :
    ∃ e : ℕ → Entry S, (∀ n, ∀ k, {x ∈ (e n).1 | (e n).2 x ≤ k}.Finite) ∧
      (∀ p ∈ R, ∀ n, {x ∈ p.1 ∩ (e n).1 | p.2 x ≠ (e n).2 x}.Finite) ∧
      ∀ p ∈ R, ∃ n, p.1 ∩ T ⊆ (e n).1 := by
  obtain ⟨W, hw, hd⟩ := h
  rcases W.eq_empty_or_nonempty with rfl | hn
  · have he (p : Entry S) (hp : p ∈ R) : False := by
      have hh : p.1 ∈ domainOf R := ⟨_, hp⟩
      rw [hd] at hh
      obtain ⟨_, h, -⟩ := hh
      exact h
    exact ⟨fun _ ↦ (∅, fun _ ↦ 0), fun _ _ ↦ finite_empty.subset fun _ hx ↦ hx.1,
      fun p hp ↦ (he p hp).elim, fun p hp ↦ (he p hp).elim⟩
  obtain ⟨g, rfl⟩ := hw.exists_eq_range hn
  have hh (n) : T ∩ g n ∈ domainOf R := by
    rw [hd]
    exact ⟨_, mem_range_self n, ht.mono inter_subset_left, inter_subset_right⟩
  choose f hf using (show ∀ n, ∃ u, (T ∩ g n, u) ∈ R from hh)
  refine ⟨fun n ↦ (T ∩ g n, f n), fun n ↦ hr.finite _ (hf n),
    fun p hp n ↦ hr.agree p hp _ (hf n), fun p hp ↦ ?_⟩
  have hh' : p.1 ∈ domainOf R := ⟨_, hp⟩
  rw [hd] at hh'
  obtain ⟨_, ⟨n, rfl⟩, -, hsub⟩ := hh'
  exact ⟨n, fun _ hx ↦ ⟨hx.2, hsub hx.1⟩⟩

private theorem diagonal {T : Set S} (ht : T.Countable) {R : Family S} (hr : Coherent R)
    (h : Generated (domainOf R)) :
    ∃ g : S → ℕ, (∀ k, {x ∈ T | g x ≤ k}.Finite) ∧
      ∀ p ∈ R, {x ∈ p.1 ∩ T | p.2 x ≠ g x}.Finite := by
  classical
  obtain ⟨e, he, ha, hc⟩ := standardize ht hr h
  have := ht.to_subtype
  obtain ⟨f, hf⟩ := exists_injective_nat T
  let g (x : S) := if h : ∃ n, x ∈ (e n).1 then
    max ((e (Nat.find h)).2 x) (Nat.find h) else if hx : x ∈ T then f ⟨x, hx⟩ else 0
  refine ⟨g, fun k ↦ ?_, fun p hp ↦ ?_⟩
  · have h₁ := (finite_Iic k).biUnion fun n _ ↦ he n k
    have h₂ := ((finite_Iic k).preimage hf.injOn).image (Subtype.val : T → S)
    refine (h₁.union h₂).subset fun x hx ↦ ?_
    obtain ⟨hxT, hxk⟩ := hx
    by_cases h : ∃ n, x ∈ (e n).1
    · simp only [g, dite_eq_left h, max_le_iff] at hxk
      exact .inl (mem_biUnion (x := Nat.find h) hxk.2 ⟨Nat.find_spec h, hxk.1⟩)
    simp only [g, dite_eq_right h, dite_eq_left hxT] at hxk
    exact .inr ⟨⟨x, hxT⟩, hxk, rfl⟩
  obtain ⟨m, hm⟩ := hc p hp
  refine ((finite_Iic m).biUnion fun n _ ↦ (ha p hp n).union (he n n)).subset fun x hx ↦ ?_
  obtain ⟨hx', hne⟩ := hx
  have h : ∃ n, x ∈ (e n).1 := ⟨m, hm hx'⟩
  refine mem_biUnion (x := Nat.find h) (Nat.find_min' h (hm hx')) ?_
  have hex := Nat.find_spec h
  by_cases heq : p.2 x = (e (Nat.find h)).2 x
  · refine .inr ⟨hex, le_of_not_gt fun hgt ↦ hne ?_⟩
    simp only [g, dite_eq_left h, max_eq_left hgt.le, heq]
  exact .inl ⟨⟨hx'.1, hex⟩, heq⟩

private theorem good_small {T : Set S} (ht : T.Countable) : Good T := by
  intro R hr h
  obtain ⟨g, hg, ha⟩ := diagonal ht hr h
  let P : Family S := R ∪ {p | p.1 ∈ pieces T ∧ p.2 = g}
  refine ⟨P, subset_union_left, ⟨?_, ?_⟩, ?_⟩
  · rintro p (hp | ⟨hp, he⟩) k
    · exact hr.finite p hp k
    exact (hg k).subset fun x hx ↦ ⟨hp.2 hx.1, he ▸ hx.2⟩
  · rintro p hp q hq
    rcases hp with hp | ⟨hp, he⟩ <;> rcases hq with hq | ⟨hq, he'⟩
    · exact hr.agree p hp q hq
    · exact (ha p hp).subset fun _ hx ↦
        ⟨⟨hx.1.1, hq.2 hx.1.2⟩, fun h ↦ hx.2 (h.trans (congrFun he'.symm _))⟩
    · exact (ha q hq).subset fun _ hx ↦
        ⟨⟨hx.1.2, hp.2 hx.1.1⟩, fun h ↦ hx.2 ((congrFun he _).trans h.symm)⟩
    exact finite_empty.subset fun _ hx ↦ (hx.2 (congrFun (he.trans he'.symm) _)).elim
  ext A
  exact ⟨fun ⟨f, hf⟩ ↦ hf.elim (fun h ↦ .inl ⟨f, h⟩) (fun h ↦ .inr h.1),
    fun h ↦ h.elim (fun ha ↦ dom_mono (show R ⊆ P from subset_union_left) ha)
      fun ha ↦ ⟨g, Or.inr ⟨ha, rfl⟩⟩⟩

private theorem coherent_union {C : Set (Family S)} (hc : ∀ R ∈ C, Coherent R)
    (hl : IsChain (· ⊆ ·) C) : Coherent (⋃₀ C) := by
  constructor
  · intro p hp
    obtain ⟨R, hr, hp⟩ := mem_sUnion.mp hp
    exact (hc R hr).finite p hp
  intro p hp q hq
  obtain ⟨R, hr, hp⟩ := mem_sUnion.mp hp
  obtain ⟨P, ht, hq⟩ := mem_sUnion.mp hq
  rcases hl.total hr ht with h | h
  · exact (hc P ht).agree p (h hp) q hq
  exact (hc R hr).agree p hp q (h hq)

private theorem extend_countable {W : Row S} (hw : W.Countable) (hg : ∀ T ∈ W, Good T)
    {R : Family S} (hr : Coherent R) (hd : Generated (domainOf R)) :
    ∃ P : Family S, R ⊆ P ∧ Coherent P ∧ domainOf P = domainOf R ∪ span W := by
  classical
  rcases W.eq_empty_or_nonempty with rfl | hn
  · exact ⟨R, subset_rfl, hr, by ext; simp [span]⟩
  obtain ⟨f, rfl⟩ := hw.exists_eq_range hn
  let D := {P : Family S // Coherent P ∧ Generated (domainOf P) ∧
    domainOf P ⊆ domainOf R ∪ span (range f)}
  have step (n) (P : D) : ∃ Q : D, P.val ⊆ Q.val ∧ pieces (f n) ⊆ domainOf Q.val := by
    obtain ⟨Q, hq, hc, he⟩ := hg _ (mem_range_self n) P.val P.property.1 P.property.2.1
    have hq' : Generated (domainOf Q) := he.symm ▸ gen_union P.property.2.1 (gen_one _)
    have hs : domainOf Q ⊆ domainOf R ∪ span (range f) := by
      rw [he]
      exact union_subset P.property.2.2 (fun _ hx ↦ .inr ⟨_, mem_range_self n, hx⟩)
    exact ⟨⟨Q, hc, hq', hs⟩, hq, he.symm ▸ subset_union_right⟩
  choose next hn hc using step
  let P : ℕ → D := Nat.rec ⟨R, hr, hd, subset_union_left⟩ next
  have hm : Monotone fun n ↦ (P n).val := monotone_nat_of_le_succ fun n ↦ hn n (P n)
  let C := range fun n ↦ (P n).val
  have hcoh : ∀ Q ∈ C, Coherent Q := by
    rintro _ ⟨n, rfl⟩
    exact (P n).property.1
  have hchain : IsChain (· ⊆ ·) C := by
    rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩ _
    exact (le_total n m).imp (fun h ↦ hm h) (fun h ↦ hm h)
  have hsub (n : ℕ) : (P n).val ⊆ ⋃₀ C := subset_sUnion_of_mem (mem_range_self _)
  refine ⟨_, hsub 0, coherent_union hcoh hchain, Set.Subset.antisymm ?_ ?_⟩
  · rintro A ⟨g, hAg⟩
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := mem_sUnion.mp hAg
    exact (P n).property.2.2 ⟨g, h⟩
  rintro A (ha | ⟨_, ⟨n, rfl⟩, ha⟩)
  · exact dom_mono (hsub 0) ha
  exact dom_mono (hsub (n+1)) (hc n (P n) ha)

private def before (L : Set (Row S)) (D : Row S) : Row S :=
  {A | ∃ E ∈ L, E ⊂ D ∧ A ∈ E}

/-- A covering matrix of small subsets. Each row covers all countable subsets of
countably many small sets. A row introducing a new countable subset can occur only
after a countably generated part of the matrix. -/
public def Matrix {S : Type} (T : Set S) : Prop :=
  ∃ L : Set (Set (Set S)), (∀ A ∈ pieces T, ∃ D ∈ L, A ∈ D) ∧
    (∀ C ⊆ L, C.Nonempty → ∃ D ∈ C, ∀ E ∈ C, D ⊆ E) ∧
    (∀ D ∈ L, ∃ W : Row S, W.Countable ∧ D = span W ∧ ∀ X ∈ W, #X < #T) ∧
    ∀ D ∈ L, (∃ A ∈ D, A ∉ before L D) → Generated (before L D)

private theorem good_matrix {T : Set S} (hm : Matrix T)
    (ih : ∀ X : Set S, #X < #T → Good X) : Good T := by
  classical
  obtain ⟨L, hcover, hmin, hgen, hlim⟩ := hm
  intro R hr hd
  let ok (P : Family S) := Coherent P ∧
    ∀ A ∈ domainOf P, A ∈ domainOf R ∨ ∃ D ∈ L, A ∈ D ∧ D ⊆ domainOf P
  have hx : R ∈ {P | ok P} := ⟨hr, fun _ h ↦ .inl h⟩
  obtain ⟨P, hp, ⟨hc, hb⟩, hmax⟩ := zorn_subset_nonempty {P | ok P} (by
    intro C hC hchain _
    refine ⟨⋃₀ C, ⟨coherent_union (fun p h ↦ (hC h).1) hchain, ?_⟩,
      fun _ h ↦ subset_sUnion_of_mem h⟩
    rintro A ⟨f, hf⟩
    obtain ⟨Q, hq, h⟩ := mem_sUnion.mp hf
    rcases (hC hq).2 A ⟨f, h⟩ with ha | ⟨D, he, ha, hsub⟩
    · exact .inl ha
    exact .inr ⟨D, he, ha, hsub.trans (dom_mono (subset_sUnion_of_mem hq))⟩) R hx
  have hall : ∀ D ∈ L, D ⊆ domainOf P := by
    by_contra! h
    obtain ⟨D, he, hn⟩ := h
    obtain ⟨E, ⟨he', he''⟩, hleast⟩ := hmin {D ∈ L | ¬D ⊆ domainOf P}
      (fun _ hx ↦ hx.1) ⟨D, he, hn⟩
    have hsmall : before L E ⊆ domainOf P := by
      rintro A ⟨F, hf, hfe, ha⟩
      by_contra hn
      exact hfe.2 (hleast F ⟨hf, fun h ↦ hn (h ha)⟩)
    have hdom : domainOf P = domainOf R ∪ before L E := by
      refine Set.Subset.antisymm ?_ (union_subset (dom_mono hp) hsmall)
      intro A ha
      rcases hb A ha with hh | ⟨F, hf, ha', hsub⟩
      · exact .inl hh
      obtain ⟨G, hg, hG⟩ := hmin {E,F} (by simp [insert_subset_iff, he', hf]) (by simp)
      have h1 := hG E (by simp)
      have h2 := hG F (by simp)
      rcases hg with rfl | hg
      · exact (he'' (h2.trans hsub)).elim
      obtain rfl := mem_singleton_iff.mp hg
      exact .inr ⟨_, hf, ⟨h1, fun h ↦ he'' (h.trans hsub)⟩, ha'⟩
    have hgen' : Generated (domainOf P) := by
      rw [hdom]
      apply gen_union hd (hlim _ he' ?_)
      obtain ⟨A, ha, hn⟩ := not_subset.mp he''
      exact ⟨_, ha, fun h ↦ hn (hsmall h)⟩
    obtain ⟨W, hw, heq, hwt⟩ := hgen _ he'
    obtain ⟨Q, hq, hc', hu⟩ := extend_countable hw (fun X h ↦ ih X (hwt X h)) hc hgen'
    rw [← heq] at hu
    have hsub : E ⊆ domainOf Q := hu.symm ▸ subset_union_right
    refine he'' (hsub.trans (dom_mono (hmax (y := Q) ?_ hq)))
    refine ⟨hc', fun A ha ↦ ?_⟩
    rw [hu] at ha
    rcases ha with ha | ha
    · exact (hb A ha).imp_right fun ⟨B, hb, ha, h⟩ ↦ ⟨B, hb, ha, h.trans (dom_mono hq)⟩
    exact .inr ⟨_, he', ha, hsub⟩
  let Q := {p ∈ P | p.1 ∈ domainOf R ∪ pieces T}
  refine ⟨Q, fun p hh ↦ ⟨hp hh, .inl ⟨_, hh⟩⟩,
    ⟨fun p h ↦ hc.finite p h.1, fun p h q h' ↦ hc.agree p h.1 q h'.1⟩, ?_⟩
  ext A
  refine ⟨fun ⟨f, h⟩ ↦ h.2, fun ha ↦ ?_⟩
  have hh : A ∈ domainOf P := by
    rcases ha with ha | ha
    · exact dom_mono hp ha
    obtain ⟨D, hd, ha⟩ := hcover _ ha
    exact hall _ hd ha
  obtain ⟨f, hf⟩ := hh
  exact ⟨f, hf, ha⟩

private theorem all_good (h : ∀ T : Set S, ℵ₀ < #T → Matrix T) (T : Set S) : Good T := by
  refine (wellFounded_lt (α := Cardinal.{0})).induction
    (C := fun κ ↦ ∀ T : Set S, #T = κ → Good T) (#T) ?_ T rfl
  intro κ ih X e
  rcases le_or_gt (#X) ℵ₀ with hh | hh
  · exact good_small (countable_coe_iff.mp (mk_le_aleph0_iff.mp hh))
  exact good_matrix (h X hh) fun Y hy ↦ ih _ (hy.trans_eq e) Y rfl

/-- Each strict extension lowers all but finitely many of the old points' ranks. -/
private def HasRanks (S : Type) (R : Type*) [LT R] : Prop :=
  ∃ r : Set S → S → R, ∀ A B : Set S, A ⊂ B → B.Countable →
    {x ∈ A | ¬ r B x < r A x}.Finite

private theorem moves {A : Set S} :
    A ∈ sigmaCompletion {U : Set S | U.Finite} ↔ A.Countable := by
  constructor
  · rintro ⟨f, hf, rfl⟩
    exact countable_iUnion fun n ↦ (hf n : (f n).Finite).countable
  intro hc
  rcases A.eq_empty_or_nonempty with h | h
  · exact ⟨fun _ ↦ ∅, fun _ ↦ finite_empty, by simp [h]⟩
  obtain ⟨f, rfl⟩ := hc.exists_eq_range h
  exact ⟨fun n ↦ {f n}, fun _ ↦ finite_singleton _, by simp⟩

private def history (B : Set S) (A : Option (Set S)) (i : Fin 2) :=
  if i = 0 then some B else A


private theorem hist_succ (O : ℕ → Set S) (n : ℕ) :
    (fun i : Fin 2 ↦ if i.val ≤ n + 1 then some (O (n + 1 - i.val)) else none) =
    history (O (n + 1)) (some (O n)) := by
  funext i
  fin_cases i <;> simp [history]

/-- Any well-founded rank system produces a two-tactic. -/
private theorem of_ranks {R : Type*} [LT R] [WellFoundedLT R] (h : HasRanks S R) :
    TwoWinsMGKTactic {A : Set S | A.Finite} 1 := by
  classical
  obtain ⟨r, hr⟩ := h
  let play (t : Fin 2 → Option (Set S)) := {x ∈ (t 1).getD ∅ |
    ¬ r ((t 0).getD ∅) x < r ((t 1).getD ∅) x}
  let τ (t) := if (play t).Finite then play t else ∅
  refine ⟨τ, fun t ↦ ?_, ?_⟩
  · dsimp [τ]
    split
    · assumption
    · exact finite_empty
  intro O hO hs x hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp hx
  have hmono : Monotone O := monotone_nat_of_le_succ fun n ↦ (hs n).subset
  by_contra hn
  apply (wellFounded_iff_isEmpty_descending_chain.mp (wellFounded_lt (α := R))).false
  refine ⟨fun n ↦ r (O (m + n)) x, fun n ↦ ?_⟩
  by_contra he
  apply hn
  refine mem_iUnion.mpr ⟨m + n + 1, ?_⟩
  rw [hist_succ]
  have hf : (play (history (O (m + n + 1)) (some (O (m + n))))).Finite :=
    hr _ _ (hs _) (moves.mp (hO _))
  dsimp only [τ]
  rw [ite_eq_left hf]
  exact ⟨hmono (Nat.le_add_right _ _) hm, he⟩

/-- A family of finite-to-one functions that is nonincreasing modulo finite sets. -/
private def WeakFamily (S : Type) : Prop :=
  ∃ f : Set S → S → ℕ, (∀ A : Set S, A.Countable → ∀ k, {x ∈ A | f A x ≤ k}.Finite) ∧
    ∀ A B : Set S, A ⊂ B → B.Countable → {x ∈ A | f A x < f B x}.Finite

private def low (f : Set S → S → ℕ) (A : Set S) (k : ℕ) := {x ∈ A | f A x ≤ k}

private def cut (f : Set S → S → ℕ) (A : Set S) (v : ℕ) :=
  Nat.findGreatest (fun k ↦ (low f A k).ncard ≤ v) v

private def code (v k m : ℕ) := v ^ 3 + k * (v + 1) + (v - m)

private theorem code_lt {v w k j m n : ℕ} (h : v < w) (hk : k ≤ v) :
    code v k m < code w j n := by
  have he : code v k m < (v + 1) ^ 3 := by
    unfold code
    nlinarith [Nat.sub_le v m, Nat.mul_le_mul_right (v + 1) hk]
  apply he.trans_le
  calc
    _ ≤ w ^ 3 := Nat.pow_le_pow_left h 3
    _ ≤ _ := by unfold code; omega

private def refineRank (f : Set S → S → ℕ) (A : Set S) (x : S) :=
  let v := f A x
  let k := cut f A v
  code v k (low f A k).ncard

private theorem refineRank_lt {f : Set S → S → ℕ} {A B : Set S} {d : ℕ}
    (h : ∀ k ≥ d, (low f A k).ncard < (low f B k).ncard)
    {x : S} (hx : f B x ≤ f A x) (hd : d ≤ f A x)
    (hl : (low f B d).ncard ≤ f A x) : refineRank f B x < refineRank f A x := by
  unfold refineRank
  dsimp only
  rcases hx.eq_or_lt with hx | hx
  · rw [hx]
    let v := f A x
    let j := cut f B v
    have hdj : d ≤ j := Nat.le_findGreatest hd hl
    have hjv : j ≤ v := Nat.findGreatest_le _
    have hj : (low f B j).ncard ≤ v :=
      Nat.findGreatest_spec (P := fun k ↦ (low f B k).ncard ≤ v) hd hl
    have hlt := h j hdj
    have hjk : j ≤ cut f A v := Nat.le_findGreatest hjv (hlt.le.trans hj)
    change code v j (low f B j).ncard < code v (cut f A v) (low f A (cut f A v)).ncard
    unfold code
    rcases hjk.eq_or_lt with he | he
    · rw [← he]
      omega
    · have hm := Nat.mul_le_mul_right (v + 1) he
      rw [Nat.succ_mul] at hm
      omega
  exact code_lt hx (Nat.findGreatest_le _)

/-- For large old values `v`, the largest `k ≤ v` whose sublevel has size at most
`v` can only decrease. If it stays fixed then the sublevel strictly grows, and
its remaining capacity decreases. Encoding both comparisons gives natural ranks. -/
private theorem natRanks_of_weak (h : WeakFamily S) : HasRanks S ℕ := by
  obtain ⟨f, hfin, hmono⟩ := h
  refine ⟨refineRank f, ?_⟩
  intro A B hs hc
  obtain ⟨y, hy, hny⟩ := exists_of_ssubset hs
  have hf := hmono A B hs hc
  obtain ⟨c, hbound⟩ := (hf.image (f B)).bddAbove
  let d := max c (f B y)
  have hinc (k : ℕ) (hk : d ≤ k) : (low f A k).ncard < (low f B k).ncard := by
    refine ncard_lt_ncard ⟨?_, ?_⟩ (hfin B hc k)
    · rintro x ⟨ha, hx⟩
      refine ⟨hs.subset ha, ?_⟩
      rcases lt_or_ge (f A x) (f B x) with he | he
      · exact (hbound ⟨x, ⟨ha, he⟩, rfl⟩).trans ((le_max_left _ _).trans hk)
      exact he.trans hx
    · intro he
      exact hny (he (show y ∈ low f B k from ⟨hy, (le_max_right _ _).trans hk⟩)).1
  apply (hf.union (hfin A (hc.mono hs.subset) (max d (low f B d).ncard))).subset
  rintro x ⟨ha, hn⟩
  by_cases hx : f A x < f B x
  · exact Or.inl ⟨ha, hx⟩
  right
  refine ⟨ha, le_of_not_gt fun h ↦ hn ?_⟩
  exact refineRank_lt hinc (le_of_not_gt hx) ((le_max_left _ _).trans h.le)
    ((le_max_right _ _).trans h.le)

/-- The matrix property on uncountable subsets yields a winning two-tactic. -/
public theorem two_tactic (h : ∀ T : Set S, ℵ₀ < #T → Matrix T) :
    TwoWinsMGKTactic {A : Set S | A.Finite} 1 := by
  classical
  have hg : Generated (domainOf (∅ : Family S)) :=
    ⟨∅, countable_empty, by ext; simp [domainOf, span]⟩
  obtain ⟨P, -, hc, hd⟩ := all_good h univ ∅
    ⟨by simp, by simp⟩ hg
  have htotal (A : Set S) (ha : A.Countable) : ∃ f, (A, f) ∈ P := by
    change A ∈ domainOf P
    rw [hd]
    exact .inr ⟨ha, subset_univ _⟩
  choose! f hf using htotal
  refine of_ranks (natRanks_of_weak ⟨f, fun A ha ↦ hc.finite _ (hf A ha), ?_⟩)
  intro A B h hc'
  exact (hc.agree _ (hf A (hc'.mono h.subset)) _ (hf B hc')).subset
    fun x hx ↦ ⟨⟨hx.1, h.subset hx.1⟩, hx.2.ne⟩

end Families

section Internal

open Forcing Forcing.TransitiveModel
private abbrev Z := ZFSet.{0}

private def Earlier (L D x : Z) : Prop := ∃ E ∈ L, E ⊆ D ∧ E ≠ D ∧ x ∈ E

private def Basis (V : Set Z) (K W : Z) (w : Z := ZFSet.omega) : Prop :=
  HasInjectionIn V W w ∧ ∀ X ∈ W, X ⊆ K ∧ ∃ μ ∈ K, HasInjectionIn V X μ

private def Fits (V : Set Z) (W x : Z) (w : Z := ZFSet.omega) : Prop :=
  HasInjectionIn V x w ∧ ∃ X ∈ W, x ⊆ X

private def Rows (V : Set Z) (K L : Z) (w : Z := ZFSet.omega) : Prop :=
  (∀ x ∈ V, x ⊆ K → HasInjectionIn V x w → ∃ D ∈ L, x ∈ D) ∧
  (∀ C ∈ V, C ⊆ L → (∃ D ∈ C, True) → ∃ D ∈ C, ∀ E ∈ C, D ⊆ E) ∧
  (∀ D ∈ L, ∃ W ∈ V, Basis V K W w ∧ ∀ x ∈ V, x ∈ D ↔ Fits V W x w) ∧
  (∀ D ∈ L, ∃ W ∈ V, Basis V K W w ∧ ∀ x ∈ V, Earlier L D x ↔ Fits V W x w)

private def Internal (V : Set Z) : Prop :=
  ∀ K ∈ V, IsCardinalIn V K → ZFSet.omega ∈ K → ∃ L ∈ V, Rows V K L

open PureDelta0 PureFormula in
private theorem rows_formula : TreePoset.Uniform fun V _ _ ↦ Internal V := by
  have hb : PureFormula fun V ρ ↦ Basis V (ρ 3) (ρ 0) (ρ 4) :=
    (hasInjectionIn 0 4).and (PureFormula.ball 0 ((subset 0 4).toPureFormula.and
      (PureFormula.bex 4 (hasInjectionIn 1 0))))
  have hf : PureFormula fun V ρ ↦ Fits V (ρ 1) (ρ 0) (ρ 5) :=
    (hasInjectionIn 0 5).and (PureFormula.bex 1 (subset 1 0).toPureFormula)
  have he : PureDelta0 fun ρ : ℕ → Z ↦ Earlier (ρ 3) (ρ 2) (ρ 0) := by
    unfold Earlier
    pure_delta0
  have ho : PureDelta0 fun ρ : ℕ → Z ↦
      ρ 0 ⊆ ρ 1 → (∃ D ∈ ρ 0, True) → ∃ D ∈ ρ 0, ∀ E ∈ ρ 0, D ⊆ E :=
    ((subset 0 1).imp ((PureDelta0.bex 0 (eq 0 0)).imp
      (PureDelta0.bex 0 (PureDelta0.ball 1 (subset 1 0))))).of_iff fun ρ ↦ by simp
  have hr : PureFormula fun V ρ ↦ Rows V (ρ 1) (ρ 0) (ρ 2) :=
    (PureFormula.all ((subset 0 2).toPureFormula.imp ((hasInjectionIn 0 3).imp
      (PureFormula.bex 1 (mem 1 0).toPureFormula)))).and ((PureFormula.all ho.toPureFormula).and
      ((PureFormula.ball 0 (PureFormula.ex (hb.and (PureFormula.all
        ((mem 0 2).toPureFormula.iff hf))))).and
        (PureFormula.ball 0 (PureFormula.ex (hb.and (PureFormula.all (he.toPureFormula.iff hf)))))))
  have hu : PureFormula fun V ρ ↦ ∀ K ∈ V, IsCardinalIn V K → ρ 0 ∈ K → ∃ L ∈ V, Rows V K L (ρ 0) :=
    PureFormula.all (((isOrdinal 0).toPureFormula.and
      (PureFormula.ball 0 (hasInjectionIn 1 0).not)).imp
      ((mem 1 0).toPureFormula.imp (PureFormula.ex hr)))
  exact CaptureFormula.app₁ (R := fun V _ w ↦
    ∀ K ∈ V, IsCardinalIn V K → w ∈ K → ∃ L ∈ V, Rows V K L w)
    (TreePoset.Uniform.of_pure hu) .omega

open CohenSymmetry

variable {S : Type} {T : Set S} {K : Z}

private theorem card_code {X : Type} {a : Z} (e : Coding X a) : #X = a.card := by
  let f (x : X) := (equivShrink a) ⟨e.enc x, e.mem x⟩
  refine mk_congr (Equiv.ofBijective f ⟨fun x y h ↦ e.inj ?_, fun y ↦ ?_⟩)
  · exact congrArg Subtype.val ((equivShrink a).injective h)
  obtain ⟨z, hz, rfl⟩ : ∃ z, ∃ hz : z ∈ a, equivShrink a ⟨z, hz⟩ = y :=
    ⟨_, ((equivShrink a).symm y).property, (equivShrink a).apply_symm_apply _⟩
  obtain ⟨x, rfl⟩ := e.onto z hz
  exact ⟨x, rfl⟩

private def read (e : Coding T K) (X : Z) : Set S := Subtype.val '' e.pre X

private theorem read_card (e : Coding T K) {X : Z} (hx : X ⊆ K) : #(read e X) = X.card := by
  rw [read, mk_image_eq Subtype.val_injective]
  exact card_code (e.fibre X hx)

private theorem read_count (e : Coding T K) {X : Z} (hx : X ⊆ K) :
    (read e X).Countable ↔ HasInjectionIn Set.univ X ZFSet.omega := by
  rw [← countable_coe_iff, ← mk_le_aleph0_iff, read_card e hx,
    hasInjectionIn_univ_iff, card_omega]

private theorem read_sub (e : Coding T K) {X Y : Z} (hx : X ⊆ K) :
    read e X ⊆ read e Y ↔ X ⊆ Y := by
  constructor
  · intro hs z hz
    obtain ⟨x, rfl⟩ := e.onto z (hx hz)
    obtain ⟨y, hy, he⟩ := hs (show x.val ∈ read e X from ⟨x, hz, rfl⟩)
    exact Subtype.val_injective he ▸ hy
  rintro h _ ⟨x, ha, rfl⟩
  exact ⟨x, h ha, rfl⟩

private theorem encodable (e : Coding T K) {A : Set S} (h : A ⊆ T) :
    ∃ x ⊆ K, read e x = A := by
  let B := (Subtype.val : T → S) ⁻¹' A
  refine ⟨e.image B, e.image_sub _, ?_⟩
  rw [read, e.pre_image]
  exact Set.ext fun x ↦ ⟨fun ⟨y, hy, he⟩ ↦ he ▸ hy, fun hx ↦ ⟨⟨x, h hx⟩, hx, rfl⟩⟩

private def collect {α : Type} (r : Z → α) (D : Z) : Set α :=
  {a | ∃ x ∈ D, r x = a}

private theorem collect_count {α : Type} (r : Z → α) {D : Z}
    (h : HasInjectionIn Set.univ D ZFSet.omega) : (collect r D).Countable := by
  have hd : Countable (Shrink.{0} D) := mk_le_aleph0_iff.mp
    ((hasInjectionIn_univ_iff.mp h).trans_eq card_omega)
  refine (countable_range (r ∘ (Coding.small D).enc)).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨y, rfl⟩ := (Coding.small D).onto _ hx
  exact mem_range_self _

private theorem basis_read (e : Coding T K) {W : Z} (h : Basis Set.univ K W)
    {D : Z} (hd : ∀ x, x ∈ D ↔ Fits Set.univ W x) :
    collect (read e) D = span (collect (read e) W) := by
  ext A
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨hc, X, hx, hs⟩ := (hd _).mp hx
    have hs' : x ⊆ K := fun _ h' ↦ (h.2 _ hx).1 (hs h')
    exact ⟨_, ⟨_, hx, rfl⟩, (read_count e hs').mpr hc, (read_sub e hs').mpr hs⟩
  rintro ⟨_, ⟨X, hx, rfl⟩, hc, hs⟩
  obtain ⟨x, hsub, rfl⟩ := encodable e (hs.trans (fun _ h ↦
    let ⟨a, _, he⟩ := h
    he ▸ a.property))
  exact ⟨_, (hd _).mpr ⟨(read_count e hsub).mp hc, X, hx, (read_sub e hsub).mp hs⟩, rfl⟩

private theorem matrix_code (h : Internal Set.univ) (ht : ℵ₀ < #T) : Matrix T := by
  let K := (#T).ord.toZFSet
  have he : #T = K.card := by rw [Ordinal.card_toZFSet, card_ord]
  obtain ⟨b⟩ := Cardinal.eq.mp (show #T = #(Shrink.{0} K) from he)
  let e : Coding T K :=
    ⟨(Coding.small K).enc ∘ b, (Coding.small K).inj.comp b.injective,
      fun _ ↦ (Coding.small K).mem _, fun z hz ↦ by
        obtain ⟨x, rfl⟩ := (Coding.small K).onto _ hz
        exact ⟨b.symm x, by simp⟩⟩
  have hlt (μ) (hμ : μ ∈ K) : μ.card < #T := by
    obtain ⟨α, ha, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hμ
    rw [Ordinal.card_toZFSet]
    exact Cardinal.lt_ord.mp ha
  have hk : IsCardinalIn Set.univ K :=
    ⟨ZFSet.isOrdinal_toZFSet _, fun μ hμ hi ↦ (hlt _ hμ).not_ge
      (he.trans_le (hasInjectionIn_univ_iff.mp hi))⟩
  have hw : ZFSet.omega ∈ K := by
    rw [← omega0_toZFSet_eq_omega, Ordinal.toZFSet_mem_toZFSet_iff, ← ord_aleph0]
    exact ord_lt_ord.mpr ht
  obtain ⟨L, -, hcover, hmin, hd, hp⟩ := h K (mem_univ _) hk hw
  let row := collect (read e)
  have hsub {D x : Z} (hD : D ∈ L) (hx : x ∈ D) : x ⊆ K := by
    obtain ⟨W, -, hW, hh⟩ := hd _ hD
    obtain ⟨-, X, hX, hs⟩ := (hh _ (mem_univ _)).mp hx
    exact fun _ hz ↦ (hW.2 _ hX).1 (hs hz)
  have mono {D E : Z} (hs : D ⊆ E) : row D ⊆ row E := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hs hx, rfl⟩
  have refl {D E : Z} (hd : D ∈ L) (he : E ∈ L) (hs : row D ⊆ row E) : D ⊆ E := by
    intro x hx
    obtain ⟨y, hy, heq⟩ := hs (show read e x ∈ row D from ⟨x, hx, rfl⟩)
    have hxy := (read_sub e (hsub hd hx)).mp (le_of_eq heq.symm)
    have hyx := (read_sub e (hsub he hy)).mp (le_of_eq heq)
    exact (ZFSet.ext fun _ ↦ ⟨fun h ↦ hyx h, fun h ↦ hxy h⟩ : y = x) ▸ hy
  refine ⟨collect row L, ?_, ?_, ?_, ?_⟩
  · rintro A ⟨hc, ha⟩
    obtain ⟨x, hx, rfl⟩ := encodable e ha
    obtain ⟨D, hD, hw⟩ := hcover x (mem_univ _) hx ((read_count e hx).mp hc)
    exact ⟨_, ⟨_, hD, rfl⟩, _, hw, rfl⟩
  · rintro C hC ⟨D, hD⟩
    let c := ZFSet.sep (fun E ↦ row E ∈ C) L
    obtain ⟨E, he, rfl⟩ := hC hD
    obtain ⟨F, hf, hl⟩ := hmin c (mem_univ _) ZFSet.sep_subset
      ⟨_, ZFSet.mem_sep.mpr ⟨he, hD⟩, trivial⟩
    refine ⟨_, (ZFSet.mem_sep.mp hf).2, fun G hg ↦ ?_⟩
    obtain ⟨g, hG, rfl⟩ := hC hg
    exact mono (hl _ (ZFSet.mem_sep.mpr ⟨hG, hg⟩))
  · rintro _ ⟨D, hD, rfl⟩
    obtain ⟨W, -, hb, hh⟩ := hd _ hD
    refine ⟨_, collect_count (read e) hb.1, basis_read e hb (fun x ↦ hh x (mem_univ _)), ?_⟩
    rintro _ ⟨X, hx, rfl⟩
    obtain ⟨hs, μ, hμ, hi⟩ := hb.2 _ hx
    exact (read_card e hs).trans_lt ((hasInjectionIn_univ_iff.mp hi).trans_lt (hlt _ hμ))
  rintro _ ⟨D, hD, rfl⟩ _
  obtain ⟨W, -, hb, hh⟩ := hp _ hD
  let B := ZFSet.sep (Earlier L D) D
  have heq (x) : x ∈ B ↔ Fits Set.univ W x := by
    rw [← hh x (mem_univ _), ZFSet.mem_sep]
    exact ⟨And.right, fun h ↦ ⟨by obtain ⟨_, _, h, _, hx⟩ := h; exact h hx, h⟩⟩
  refine ⟨_, collect_count (read e) hb.1, Eq.trans ?_ (basis_read e hb heq)⟩
  ext A
  constructor
  · rintro ⟨_, ⟨E, hE, rfl⟩, hs, x, hx, rfl⟩
    have hed := refl hE hD hs.1
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hed hx, E, hE, hed, fun h ↦ hs.2 (h ▸ subset_rfl), hx⟩, rfl⟩
  rintro ⟨x, hx, rfl⟩
  obtain ⟨-, E, hE, hs, hn, hx⟩ := ZFSet.mem_sep.mp hx
  exact ⟨_, ⟨E, hE, rfl⟩, ⟨mono hs, fun he ↦ hn (ZFSet.ext fun _ ↦
    ⟨fun hz ↦ hs hz, fun hz ↦ refl hD hE he hz⟩)⟩, x, hx, rfl⟩

/-- All uncountable cardinals carry continuous covering matrices. -/
public def Hypothesis := Internal Set.univ

/-- Covering matrices at all uncountable cardinals suffice for Scheepers' conjecture. -/
public theorem proved (h : Hypothesis) : ScheepersCountableFiniteGameTwoTacticConjecture :=
  fun _ _ ↦ two_tactic fun _ ↦ matrix_code h

end Internal
open Forcing Forcing.TransitiveModel

section Towers

variable {V : Set Z} [TransitiveModel V] {K W p q r D E : Z}

private def GeneratedIn (V : Set Z) (K D : Z) : Prop :=
  ∃ W ∈ V, Basis V K W ∧ ∀ x ∈ V, x ∈ D ↔ Fits V W x

private def Least (V : Set Z) (p : Z) : Prop :=
  ∀ C ∈ V, C ⊆ p → (∃ D ∈ C, True) → ∃ D ∈ C, ∀ E ∈ C, D ⊆ E

private def Segment (V : Set Z) (K p : Z) : Prop :=
  Least V p ∧ (∀ D ∈ p, GeneratedIn V K D ∧ GeneratedIn V K
    (ZFSet.sep (Earlier p D) D))

private def Tower (V : Set Z) (K p : Z) : Prop :=
  Segment V K p ∧ (p = ∅ ∨ ∃ D ∈ p, ∀ E ∈ p, E ⊆ D)

private def Extends (p q : Z) : Prop :=
  q ⊆ p ∧ ∀ D ∈ p, ∀ E ∈ q, D ⊆ E → D ∈ q

private theorem def_generated : Definable2 V (GeneratedIn V) := by
  unfold GeneratedIn Basis Fits
  have hw : ZFSet.omega ∈ V := omega_mem
  zfdef [definable_hasInjectionIn]

private theorem def_tower : Definable2 V (Tower V) := by
  unfold Tower Segment Least Earlier
  zfdef [def_generated]

private theorem def_reg : Definable1 V (IsRegularCardinalIn V) := by
  unfold IsRegularCardinalIn IsCardinalIn
  have hw : ZFSet.omega ∈ V := omega_mem
  zfdef [definable_hasInjectionIn]

private theorem ext_refl (p : Z) : Extends p p := ⟨fun _ h ↦ h, fun _ h _ _ _ ↦ h⟩

private theorem ext_trans (h : Extends p q) (g : Extends q r) : Extends p r :=
  ⟨fun _ hr ↦ h.1 (g.1 hr), fun _ hd _ he hs ↦
    g.2 _ (h.2 _ hd _ (g.1 he) hs) _ he hs⟩

private theorem ext_empty (p : Z) : Extends p ∅ :=
  ⟨ZFSet.empty_subset _, fun _ _ e he ↦ (ZFSet.notMem_empty e he).elim⟩

private theorem empty_tower (V : Set Z) (K : Z) : Tower V K ∅ :=
  ⟨⟨fun _ _ h ⟨x, hx, _⟩ ↦ (ZFSet.notMem_empty x (h hx)).elim,
    fun x hx ↦ (ZFSet.notMem_empty x hx).elim⟩, .inl rfl⟩

private theorem earlier_eq (h : Extends p q) (hd : D ∈ q) :
    ZFSet.sep (Earlier p D) D = ZFSet.sep (Earlier q D) D := by
  ext x
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right fun _ ↦
    ⟨fun ⟨E, he, hs, hn, hx⟩ ↦ ⟨E, h.2 _ he _ hd hs, hs, hn, hx⟩,
      fun ⟨E, he, ha⟩ ↦ ⟨E, h.1 he, ha⟩⟩

private theorem least_total (hp : p ∈ V) (hl : Least V p) (hd : D ∈ p) (he : E ∈ p) :
    D ⊆ E ∨ E ⊆ D := by
  obtain ⟨x, hx, h⟩ := hl _ (upair_mem (trans hp hd) (trans hp he))
    (fun _ h ↦ (ZFSet.mem_pair.mp h).elim (fun e ↦ e.symm ▸ hd) (fun e ↦ e.symm ▸ he))
    ⟨_, ZFSet.mem_pair.mpr (.inl rfl), trivial⟩
  rcases ZFSet.mem_pair.mp hx with rfl | rfl
  · exact .inl (h _ (ZFSet.mem_pair.mpr (.inr rfl)))
  exact .inr (h _ (ZFSet.mem_pair.mpr (.inl rfl)))

private theorem add_row (hpV : p ∈ V) (hp : Segment V K p) (hd : GeneratedIn V K D)
    (hu : ZFSet.sUnion p ⊆ D) (hb : GeneratedIn V K (ZFSet.sUnion p)) :
    Tower V K (insert D p) ∧ Extends (insert D p) p := by
  by_cases he : D ∈ p
  · have heq : insert D p = p := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_insert_iff]
      exact ⟨fun h ↦ h.elim (fun e ↦ e.symm ▸ he) id, .inr⟩
    rw [heq]
    exact ⟨⟨hp, .inr ⟨_, he, fun _ ha _ hx ↦ hu (ZFSet.mem_sUnion_of_mem hx ha)⟩⟩,
      ext_refl _⟩
  have sub {a} (ha : a ∈ p) : a ⊆ D := fun _ hx ↦ hu (ZFSet.mem_sUnion_of_mem hx ha)
  have ht : Extends (insert D p) p := by
    refine ⟨fun _ ↦ ZFSet.mem_insert_of_mem _, fun x hx y hy hs ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hx with rfl | h
    · exact (ZFSet.ext fun _ ↦ ⟨fun h ↦ sub hy h, fun h ↦ hs h⟩ : y = x) ▸ hy
    exact h
  have hs : ∀ x ∈ insert D p, x ⊆ D := fun _ hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (fun e ↦ e.symm ▸ (show D ⊆ D from fun _ h ↦ h)) sub
  refine ⟨⟨⟨?_, ?_⟩, .inr ⟨_, ZFSet.mem_insert _ _, hs⟩⟩, ht⟩
  · intro C hC hsub hn
    by_cases hh : ∃ x ∈ C, x ∈ p
    · obtain ⟨x, hx, hxp⟩ := hh
      obtain ⟨z, hz, hl⟩ := hp.1 _ (inter_mem hC hpV) (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
        ⟨_, ZFSet.mem_inter.mpr ⟨hx, hxp⟩, trivial⟩
      refine ⟨_, (ZFSet.mem_inter.mp hz).1, fun y hy ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp (hsub hy) with rfl | hy'
      · exact sub (ZFSet.mem_inter.mp hz).2
      exact hl _ (ZFSet.mem_inter.mpr ⟨hy, hy'⟩)
    have h (x) (hx : x ∈ C) : x = D :=
      (ZFSet.mem_insert_iff.mp (hsub hx)).resolve_right fun h ↦ hh ⟨x, hx, h⟩
    obtain ⟨x, hx, -⟩ := hn
    exact ⟨_, hx, fun y hy ↦ by rw [h _ hx, h _ hy]⟩
  intro x hx
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · refine ⟨hd, ?_⟩
    suffices ZFSet.sep (Earlier (insert x p) x) x = ZFSet.sUnion p by rw [this]; exact hb
    ext z
    constructor
    · intro hz
      obtain ⟨-, y, hy, -, hn, hz⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.mem_sUnion_of_mem hz ((ZFSet.mem_insert_iff.mp hy).resolve_left hn)
    intro hz
    refine ZFSet.mem_sep.mpr ⟨hu hz, ?_⟩
    obtain ⟨y, hy, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact ⟨_, ZFSet.mem_insert_of_mem _ hy, sub hy, fun h ↦ he (h ▸ hy), hz⟩
  rw [earlier_eq ht hx]
  exact hp.2 x hx

end Towers

section Fusion
variable {V : Set Z} [TransitiveModel V] {K W p q r D E : Z}

private theorem gen_empty (K : Z) : GeneratedIn V K ∅ := by
  refine ⟨∅, empty_mem _, ⟨isCountableIn_empty, fun x hx ↦ (ZFSet.notMem_empty _ hx).elim⟩,
    fun x _ ↦ ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, ?_⟩⟩
  rintro ⟨-, y, hy, -⟩
  exact (ZFSet.notMem_empty _ hy).elim

private theorem gen_sUnion (hp : Tower V K p) : GeneratedIn V K p.sUnion := by
  rcases hp.2 with rfl | ⟨D, hd, h⟩
  · rw [ZFSet.sUnion_empty]
    exact gen_empty _
  have he : p.sUnion = D := by
    ext x
    exact ⟨fun hx ↦ by
      obtain ⟨y, hy, hx⟩ := ZFSet.mem_sUnion.mp hx
      exact h _ hy hx, fun hx ↦ ZFSet.mem_sUnion_of_mem hx hd⟩
  rw [he]
  exact (hp.1.2 _ hd).1

private theorem make_row (hk : K ∈ V) (hw : W ∈ V) (hb : Basis V K W) :
    ∃ D ∈ V, ∀ x ∈ V, x ∈ D ↔ Fits V W x := by
  have hω : ZFSet.omega ∈ V := omega_mem
  refine ⟨ZFSet.sep (Fits V W ·) (cntSubsetsIn V K),
    sep_mem_of_definable (by unfold Fits; zfdef [definable_hasInjectionIn]) (cntSubsetsIn_mem hk),
    fun x hx ↦ ?_⟩
  rw [ZFSet.mem_sep, mem_cntSubsetsIn hk]
  exact ⟨And.right, fun h ↦ ⟨⟨hx, by
    obtain ⟨_, X, hX, hs⟩ := h
    exact fun _ hy ↦ (hb.2 X hX).1 (hs hy), h.1⟩, h⟩⟩

private theorem local_limit
    (h : ∀ D ∈ q, ∀ E ∈ q, ∃ p ∈ V, Tower V K p ∧ Extends q p ∧ D ∈ p ∧ E ∈ p) :
    Segment V K q := by
  refine ⟨?_, fun D hd ↦ ?_⟩
  · rintro C hc hsub ⟨D, hd, -⟩
    obtain ⟨p, hp, ht, he, hd', -⟩ := h D (hsub hd) D (hsub hd)
    obtain ⟨E, hh, hl⟩ := ht.1.1 _ (inter_mem hc hp)
      (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) ⟨D, ZFSet.mem_inter.mpr ⟨hd, hd'⟩, trivial⟩
    obtain ⟨hec, hep⟩ := ZFSet.mem_inter.mp hh
    refine ⟨_, hec, fun x hx ↦ ?_⟩
    obtain ⟨r, hr, ht', -, hx', her⟩ := h x (hsub hx) E (hsub hec)
    by_cases hxp : x ∈ p
    · exact hl _ (ZFSet.mem_inter.mpr ⟨hx, hxp⟩)
    · exact (least_total hr ht'.1.1 her hx').resolve_right fun hs ↦ hxp (he.2 _ (hsub hx) _ hep hs)
  obtain ⟨p, _, ht, he, hd, -⟩ := h _ hd _ hd
  rw [earlier_eq he hd]
  exact ht.1.2 _ hd

private theorem union_bound {A μ : Z} (ha : A ∈ V) (hm : μ ∈ V)
    (hw : ZFSet.omega ⊆ μ) (hin : HasInjectionIn V A μ)
    (h : ∀ X ∈ A, HasInjectionIn V X μ) : HasInjectionIn V A.sUnion μ :=
  hasInjectionIn_trans (sUnion_mem ha) (prod_mem ha hm) hm
    (hasInjectionIn_sUnion_prod ha hm h)
    (hasInjectionIn_prod_of_infinite hm (hasInjectionIn_of_subset omega_mem hw) ha hm hin
      (hasInjectionIn_of_subset hm (fun _ h ↦ h)))

private def Scale (V : Set Z) (K : Z) :=
  IsCardinalIn V K ∧ ZFSet.omega ∈ K ∧
    ∃ C ∈ V, IsCountableIn V C ∧
      (∀ μ ∈ C, μ ∈ K ∧ μ.IsOrdinal ∧ ZFSet.omega ⊆ μ) ∧
      ∀ δ ∈ K, ∃ μ ∈ C, δ ∈ μ

private def stage (f K i : Z) := apply (apply f i) K

private def chosen (B K p : Z) := apply B (ZFSet.pair K (ZFSet.sUnion p))

private def band (V : Set Z) (B f K I μ x : Z) : Prop :=
  ∀ z ∈ x, ∃ i ∈ I, ∃ X ∈ chosen B K (stage f K i), HasInjectionIn V X μ ∧ z ∈ X

private def Sealed (V : Set Z) (B f K I p : Z) : Prop :=
  ∀ μ ∈ K, ∀ x ∈ V, IsCountableIn V x → x ≠ ∅ → band V B f K I μ x → x ∈ ZFSet.sUnion p

private def Chooses (V : Set Z) (B K : Z) :=
  ∀ p ∈ V, Tower V K p →
    Basis V K (chosen B K p) ∧ ∀ x ∈ V, x ∈ ZFSet.sUnion p ↔ Fits V (chosen B K p) x

private structure Run (V : Set Z) (B f K I : Z) : Prop where
  memB : B ∈ V
  memF : f ∈ V
  memK : K ∈ V
  memI : I ∈ V
  ord : I.IsOrdinal
  small : I ∈ K
  scale : Scale V K
  pick : Chooses V B K
  tower : ∀ i ∈ I, Tower V K (stage f K i)
  step : ∀ i ∈ I, ∀ j ∈ i, Extends (stage f K i) (stage f K j)
  sealed : ∀ i ∈ I, Sealed V B f K i (stage f K i)

private theorem image_in {I : Z} (hi : I ∈ V) (g : Z → Z)
    (hd : Definable2 V (fun i y ↦ y = g i)) (hg : ∀ i ∈ I, g i ∈ V) :
    ∃ Y ∈ V, HasInjectionIn V Y I ∧ ∀ y, y ∈ Y ↔ ∃ i ∈ I, y = g i := by
  obtain ⟨Y, hy, hY⟩ := replacement_of_definable hd hi
    (fun i h ↦ ⟨_, ⟨hg i h, rfl⟩, fun _ h ↦ h.2⟩)
  have hmem (y) : y ∈ Y ↔ ∃ i ∈ I, y = g i :=
    (hY y).trans ⟨And.right, fun h ↦ ⟨by obtain ⟨i, hi, rfl⟩ := h; exact hg _ hi, h⟩⟩
  exact ⟨Y, hy, hasInjectionIn_of_selector (P := fun y i ↦ y = g i) hy hi
    (hd.reindex (fun | 0 => 1 | _ => 0)) (fun y h ↦ (hmem y).mp h)
    (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂.symm), hmem⟩

private theorem enlarge {A J I : Z} (ha : A ∈ V) (hi : I ∈ V) (hj : J ∈ V)
    (h : HasInjectionIn V A I) (hsub : I ⊆ J) : HasInjectionIn V A J :=
  hasInjectionIn_trans ha hi hj h (hasInjectionIn_of_subset hi hsub)

namespace Run
variable {B f I J : Z} (h : Run V B f K I)
include h

private theorem stage_mem {i : Z} (hi : i ∈ I) : stage f K i ∈ V :=
  apply_mem (apply_mem h.memF (trans h.memI hi)) h.memK

private theorem chosen_mem {i : Z} (hi : i ∈ I) :
    chosen B K (stage f K i) ∈ V :=
  apply_mem h.memB (pair_mem h.memK (sUnion_mem (h.stage_mem hi)))

private theorem basis {i : Z} (hi : i ∈ I) : Basis V K (chosen B K (stage f K i)) :=
  (h.pick _ (h.stage_mem hi) (h.tower _ hi)).1

private theorem gather (hj : J ∈ V) (hs : J ⊆ I) {μ : Z} (hm : μ ∈ V)
    (hw : ZFSet.omega ⊆ μ) (hin : HasInjectionIn V J μ) :
    ∃ W ∈ V, HasInjectionIn V W μ ∧
      ∀ X, X ∈ W ↔ ∃ i ∈ J, X ∈ chosen B K (stage f K i) := by
  have hB := h.memB
  have hf := h.memF
  have hK := h.memK
  obtain ⟨Y, hy, hY, he⟩ := image_in hj (fun i ↦ chosen B K (stage f K i))
    (by unfold chosen stage; zfdef) fun _ hi ↦ h.chosen_mem (hs hi)
  refine ⟨_, sUnion_mem hy, union_bound hy hm hw
    (hasInjectionIn_trans hy hj hm hY hin) ?_, fun X ↦ ?_⟩
  · intro y hyy
    obtain ⟨i, hi, rfl⟩ := (he y).mp hyy
    exact enlarge (h.chosen_mem (hs hi)) omega_mem hm (h.basis (hs hi)).1 hw
  rw [ZFSet.mem_sUnion]
  exact ⟨fun ⟨y, hy, hx⟩ ↦ by
    obtain ⟨i, hi, rfl⟩ := (he y).mp hy
    exact ⟨i, hi, hx⟩, fun ⟨i, hi, hx⟩ ↦ ⟨_, (he _).mpr ⟨_, hi, rfl⟩, hx⟩⟩

private theorem bands :
    ∃ W ∈ V, Basis V K W ∧
      ∀ x ∈ V, Fits V W x ↔ IsCountableIn V x ∧ ∃ μ ∈ K, band V B f K I μ x := by
  have hB := h.memB
  have hf := h.memF
  have hK := h.memK
  have hI := h.memI
  obtain ⟨C, hc, hcc, hsmall, hcof⟩ := h.scale.2.2
  let Y (μ : Z) := ZFSet.sep (fun z ↦ ∃ i ∈ I, ∃ X ∈ chosen B K (stage f K i),
    HasInjectionIn V X μ ∧ z ∈ X) K
  have hy (μ) (hm : μ ∈ C) : Y μ ∈ V := by
    have hv := trans hc hm
    exact sep_mem_of_definable (by unfold chosen stage; zfdef [definable_hasInjectionIn]) hK
  obtain ⟨W, hw, hin, he⟩ := image_in hc Y
    (by unfold Y chosen stage; zfdef [definable_hasInjectionIn]) hy
  refine ⟨W, hw, ⟨isCountableIn_of_hasInjectionIn hw hc hin hcc, ?_⟩, fun x hx ↦ ?_⟩
  · intro X hX
    obtain ⟨μ, hm, rfl⟩ := (he _).mp hX
    obtain ⟨γ, hg, hIg⟩ := hcof I h.small
    obtain ⟨ν, hv, hmv, hiv⟩ : ∃ ν ∈ C, μ ⊆ ν ∧ I ⊆ ν := by
      rcases (hsmall μ hm).2.1.mem_trichotomous (hsmall γ hg).2.1 with he | rfl | he
      · exact ⟨_, hg, (hsmall γ hg).2.1.subset_of_mem he,
          (hsmall γ hg).2.1.subset_of_mem hIg⟩
      · exact ⟨_, hm, fun _ h ↦ h, (hsmall _ hm).2.1.subset_of_mem hIg⟩
      exact ⟨_, hm, fun _ h ↦ h, fun _ hi ↦ (hsmall _ hm).2.1.subset_of_mem he
        ((hsmall _ hg).2.1.subset_of_mem hIg hi)⟩
    have hν := trans hc hv
    obtain ⟨hνk, -, hω⟩ := hsmall _ hv
    obtain ⟨A, ha, han, ha'⟩ := h.gather hI (fun _ h ↦ h) hν hω
      (hasInjectionIn_of_subset hI hiv)
    let T := ZFSet.sep (fun X ↦ HasInjectionIn V X μ) A
    have hmV := trans hc hm
    have ht : T ∈ V := sep_mem_of_definable (by zfdef [definable_hasInjectionIn]) ha
    have hu := union_bound ht hν hω
      (hasInjectionIn_trans ht ha hν (hasInjectionIn_of_subset ht ZFSet.sep_subset) han)
      (fun X hx ↦ enlarge (trans ht hx) hmV hν (ZFSet.mem_sep.mp hx).2 hmv)
    refine ⟨ZFSet.sep_subset, _, hνk, hasInjectionIn_trans (hy _ hm) (sUnion_mem ht) hν
      (hasInjectionIn_of_subset (hy _ hm) ?_) hu⟩
    intro z hz
    obtain ⟨-, i, hi, X, hx, hj, hz⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.mem_sUnion_of_mem hz (ZFSet.mem_sep.mpr ⟨(ha' _).mpr ⟨_, hi, hx⟩, hj⟩)
  refine and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨X, hx, hs⟩
    obtain ⟨μ, hm, rfl⟩ := (he _).mp hx
    exact ⟨μ, (hsmall _ hm).1, fun _ hz ↦ (ZFSet.mem_sep.mp (hs hz)).2⟩
  rintro ⟨μ, hm, hb⟩
  obtain ⟨γ, hg, hmg⟩ := hcof μ hm
  refine ⟨_, (he _).mpr ⟨_, hg, rfl⟩, fun z hz ↦ ?_⟩
  obtain ⟨i, hi, X, hX, hj, hz⟩ := hb _ hz
  exact ZFSet.mem_sep.mpr ⟨((h.basis hi).2 X hX).1 hz, _, hi, _, hX,
    enlarge (trans (h.chosen_mem hi) hX) (trans hK hm) (trans hc hg) hj
      ((hsmall _ hg).2.1.subset_of_mem hmg), hz⟩

private theorem upper :
    ∃ p ∈ V, Tower V K p ∧ (∀ i ∈ I, Extends p (stage f K i)) ∧ Sealed V B f K I p := by
  have hB := h.memB
  have hf := h.memF
  have hK := h.memK
  have hI := h.memI
  obtain ⟨Y, hy, -, he⟩ := image_in hI (stage f K)
    (by unfold stage; zfdef) (fun _ hi ↦ h.stage_mem hi)
  let p := Y.sUnion
  have hp := sUnion_mem hy
  have hmem (D) : D ∈ p ↔ ∃ i ∈ I, D ∈ stage f K i := by
    rw [show p = Y.sUnion from rfl, ZFSet.mem_sUnion]
    exact ⟨fun ⟨q, hq, hd⟩ ↦ by
      obtain ⟨i, hi, rfl⟩ := (he _).mp hq
      exact ⟨_, hi, hd⟩, fun ⟨i, hi, hd⟩ ↦ ⟨_, (he _).mpr ⟨_, hi, rfl⟩, hd⟩⟩
  have chain {i j} (hi : i ∈ I) (hj : j ∈ I) :
      Extends (stage f K i) (stage f K j) ∨ Extends (stage f K j) (stage f K i) := by
    rcases (h.ord.mem hi).mem_trichotomous (h.ord.mem hj) with hij | rfl | hij
    exacts [.inr (h.step _ hj _ hij), .inl (ext_refl _), .inl (h.step _ hi _ hij)]
  have hext {i} (hi : i ∈ I) : Extends p (stage f K i) := by
    refine ⟨fun _ hd ↦ (hmem _).mpr ⟨_, hi, hd⟩, fun D hd E he hs ↦ ?_⟩
    obtain ⟨j, hj, hd⟩ := (hmem _).mp hd
    rcases chain hi hj with h | h
    exacts [h.1 hd, h.2 _ hd _ he hs]
  have hseg : Segment V K p := by
    refine local_limit fun D hd E he ↦ ?_
    obtain ⟨i, hi, hd⟩ := (hmem _).mp hd
    obtain ⟨j, hj, he⟩ := (hmem _).mp he
    rcases chain hi hj with h' | h'
    · exact ⟨_, h.stage_mem hi, h.tower _ hi, hext hi, hd, h'.1 he⟩
    exact ⟨_, h.stage_mem hj, h.tower _ hj, hext hj, h'.1 hd, he⟩
  have hu (x) (hv : x ∈ V) : x ∈ p.sUnion ↔ ∃ i ∈ I, Fits V (chosen B K (stage f K i)) x := by
    constructor
    · intro hx
      obtain ⟨D, hd, hx⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨i, hi, hd⟩ := (hmem _).mp hd
      have hin := ZFSet.mem_sUnion_of_mem hx hd
      exact ⟨i, hi, ((h.pick _ (h.stage_mem hi) (h.tower _ hi)).2 x
        (trans (sUnion_mem (h.stage_mem hi)) hin)).mp hin⟩
    rintro ⟨i, hi, hc, X, hX, hs⟩
    have hh := ((h.pick _ (h.stage_mem hi) (h.tower _ hi)).2 x hv).mpr ⟨hc, X, hX, hs⟩
    obtain ⟨D, hd, hx⟩ := ZFSet.mem_sUnion.mp hh
    exact ZFSet.mem_sUnion_of_mem hx ((hext hi).1 hd)
  obtain ⟨W, hw, hb, hh⟩ := h.bands
  have sub (x) (hx : x ∈ p.sUnion) : Fits V W x := by
    obtain ⟨i, hi, hc, X, hX, hs⟩ := (hu _ (trans (sUnion_mem hp) hx)).mp hx
    obtain ⟨-, μ, hm, hj⟩ := (h.basis hi).2 _ hX
    exact (hh _ (trans (sUnion_mem hp) hx)).mpr ⟨hc, _, hm, fun z hz ↦ ⟨i, hi, X, hX, hj, hs hz⟩⟩
  have hg : GeneratedIn V K p.sUnion := by
    by_cases hemp : p.sUnion = ∅
    · rw [hemp]; exact gen_empty _
    by_cases hcof : ∃ J ∈ V, J ⊆ I ∧ IsCountableIn V J ∧ ∀ i ∈ I, ∃ j ∈ J, i ⊆ j
    · obtain ⟨J, hj, hji, hjc, hcof⟩ := hcof
      obtain ⟨A, ha, han, hmem⟩ := h.gather hj hji omega_mem
        (fun _ h ↦ h) hjc
      refine ⟨_, ha, ⟨han, ?_⟩, fun x hx ↦ ?_⟩
      · intro X hX
        obtain ⟨i, hi, hX⟩ := (hmem _).mp hX
        exact (h.basis (hji hi)).2 _ hX
      rw [hu x hx]
      constructor
      · rintro ⟨i, hi, hfit⟩
        obtain ⟨j, hj, hs⟩ := hcof _ hi
        have hi' : Extends (stage f K j) (stage f K i) := by
          rcases (h.ord.mem hi).mem_trichotomous (h.ord.mem (hji hj)) with hlt | rfl | hlt
          · exact h.step _ (hji hj) _ hlt
          · exact ext_refl _
          exact (ZFSet.mem_irrefl _ (hs hlt)).elim
        have hxi := ((h.pick _ (h.stage_mem hi) (h.tower _ hi)).2 x hx).mpr hfit
        obtain ⟨D, hd, hxD⟩ := ZFSet.mem_sUnion.mp hxi
        obtain ⟨hc, X, hX, hs⟩ := ((h.pick _ (h.stage_mem (hji hj))
          (h.tower _ (hji hj))).2 x hx).mp (ZFSet.mem_sUnion_of_mem hxD (hi'.1 hd))
        exact ⟨hc, _, (hmem _).mpr ⟨j, hj, hX⟩, hs⟩
      rintro ⟨hc, X, hX, hs⟩
      obtain ⟨i, hi, hX⟩ := (hmem _).mp hX
      exact ⟨_, hji hi, hc, _, hX, hs⟩
    refine ⟨_, hw, hb, fun x hx ↦ ⟨sub x, fun hx' ↦ ?_⟩⟩
    obtain ⟨hc, μ, hm, hx'⟩ := (hh x hx).mp hx'
    by_cases hne : x = ∅
    · obtain ⟨a, ha⟩ := (ZFSet.eq_empty_or_nonempty p.sUnion).resolve_left hemp
      obtain ⟨j, hj, -, b, hb, -⟩ := (hu _ (trans (sUnion_mem hp) ha)).mp ha
      rw [hne, hu _ (empty_mem _)]
      exact ⟨j, hj, isCountableIn_empty, _, hb, ZFSet.empty_subset _⟩
    let R (z i : Z) := ∃ X ∈ chosen B K (stage f K i), HasInjectionIn V X μ ∧ z ∈ X
    have hmV := trans hK hm
    obtain ⟨F, hv, hfunc, hF⟩ := exists_selector_of_definable (P := R) hx hI
      (by unfold R chosen stage; zfdef [definable_hasInjectionIn]) hx'
    have hfI := ran_subset_of_isFunc hfunc
    have hfc := isCountableIn_of_hasInjectionIn (ran_mem hv) hx
      (hasInjectionIn_ran_of_func hx hv hfunc) hc
    obtain ⟨i, hi, hno⟩ : ∃ i ∈ I, ∀ j ∈ ran F, ¬ i ⊆ j := by
      by_contra! hn
      exact hcof ⟨_, ran_mem hv, hfI, hfc, hn⟩
    have hsub : ran F ⊆ i := by
      intro j hj
      rcases (h.ord.mem hi).mem_trichotomous (h.ord.mem (hfI hj)) with h' | rfl | h'
      · exact (hno j hj ((h.ord.mem (hfI hj)).subset_of_mem h')).elim
      · exact (hno _ hj (fun _ h ↦ h)).elim
      exact h'
    have hh := h.sealed i hi μ hm x hx hc hne (fun z hz ↦
      ⟨_, hsub (apply_mem_ran_of_isFunc hfunc hz), hF z hz⟩)
    obtain ⟨D, hd, hxD⟩ := ZFSet.mem_sUnion.mp hh
    exact ZFSet.mem_sUnion_of_mem hxD ((hext hi).1 hd)
  obtain ⟨D, hd, hd'⟩ := make_row hK hw hb
  have hsup : p.sUnion ⊆ D := fun x hx ↦ (hd' _ (trans (sUnion_mem hp) hx)).mpr (sub x hx)
  obtain ⟨ht, he⟩ := add_row hp hseg ⟨_, hw, hb, hd'⟩ hsup hg
  refine ⟨_, insert_mem hd hp, ht, fun _ hi ↦ ext_trans he (hext hi), ?_⟩
  intro μ hm x hx hc _ hband
  exact ZFSet.mem_sUnion_of_mem ((hd' _ hx).mpr ((hh _ hx).mpr ⟨hc, μ, hm, hband⟩))
    (ZFSet.mem_insert _ _)

end Run
end Fusion

section Product

variable {V : Set Z} [TransitiveModel V] {A K p q r : Z}

private def Supports (V : Set Z) (p : Z) : Prop :=
  ∀ θ ∈ V, IsRegularCardinalIn V θ → ∃ β ∈ θ, ∀ K ∈ θ, K ∈ dom p → K ∈ β

private def Valid (V : Set Z) (A p : Z) :=
  IsFunction p ∧ dom p ⊆ A ∧ Supports V p ∧
    ∀ K ∈ dom p, apply p K ≠ ∅ ∧ Tower V K (apply p K)

private def carrier (V : Set Z) [TransitiveModel V] (A : Z) :=
  ZFSet.sep (Valid V A) (powersetIn V (ZFSet.prod A
    (powersetIn V (powersetIn V (powersetIn V (ZFSet.sUnion A))))))

private theorem valid_mem (ha : A ∈ V) : carrier V A ∈ V := by
  refine sep_mem_of_definable ?_
    (powersetIn_mem (prod_mem ha (powersetIn_mem (powersetIn_mem
      (powersetIn_mem (sUnion_mem ha))))))
  have h : Definable1 V IsFunction := (pureDelta0_isFunction 0).toPureFormula.toDefinablePred
  unfold Valid Supports
  zfdef [h, def_tower, def_reg]

private theorem tower_small (ha : A ∈ V) (hp : p ∈ V) (ht : Tower V K p)
    (hs : K ⊆ A) : p ∈ powersetIn V (powersetIn V (powersetIn V A)) := by
  refine (mem_powersetIn (powersetIn_mem (powersetIn_mem ha))).mpr ⟨hp, fun D hd ↦ ?_⟩
  obtain ⟨W, -, hb, hh⟩ := (ht.1.2 _ hd).1
  refine (mem_powersetIn (powersetIn_mem ha)).mpr ⟨trans hp hd, fun x hx ↦ ?_⟩
  have hv := trans (trans hp hd) hx
  obtain ⟨-, X, hX, hsub⟩ := (hh _ hv).mp hx
  exact (mem_powersetIn ha).mpr ⟨hv, fun _ hz ↦ hs ((hb.2 _ hX).1 (hsub hz))⟩

private theorem mem_carrier (ha : A ∈ V) :
    p ∈ carrier V A ↔ p ∈ V ∧ Valid V A p := by
  unfold carrier
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem ha (powersetIn_mem
    (powersetIn_mem (powersetIn_mem (sUnion_mem ha)))))]
  refine ⟨fun ⟨⟨hv, _⟩, h⟩ ↦ ⟨hv, h⟩, fun ⟨hv, h⟩ ↦ ⟨⟨hv, fun z hz ↦ ?_⟩, h⟩⟩
  obtain ⟨K, t, rfl⟩ := h.1.1 _ hz
  have hk := mem_dom.mpr ⟨_, hz⟩
  have hin := h.2.1 hk
  rw [← apply_eq_of_mem h.1 hz]
  exact ZFSet.pair_mem_prod.mpr ⟨hin, tower_small (sUnion_mem ha)
    (apply_mem hv (trans ha hin)) (h.2.2.2 _ hk).2 (fun _ hx ↦ ZFSet.mem_sUnion_of_mem hx hin)⟩

private def Below (A p q : Z) := ∀ K ∈ A, Extends (apply p K) (apply q K)

private def order (V : Set Z) [TransitiveModel V] (A : Z) :=
  ZFSet.pairSep (Below A) (carrier V A) (carrier V A)

private theorem le_order : ZFSet.pair p q ∈ order V A ↔
    p ∈ carrier V A ∧ q ∈ carrier V A ∧ Below A p q := by
  unfold order
  rw [ZFSet.mem_pairSep]
  exact ⟨fun ⟨x, hx, y, hy, he, h⟩ ↦ by
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, h⟩, fun ⟨hp, hq, h⟩ ↦ ⟨p, hp, q, hq, rfl, h⟩⟩

private theorem nil_dom : dom (∅ : Z) = ∅ := by
  ext
  simp [mem_dom]

private theorem nil_apply (K : Z) : apply ∅ K = ∅ :=
  apply_eq_empty_of_notMem_dom (by rw [nil_dom]; exact ZFSet.notMem_empty _)

private theorem nil_mem (ha : A ∈ V) : ∅ ∈ carrier V A := by
  refine (mem_carrier ha).mpr ⟨empty_mem _, isFunction_empty, ?_, ?_, ?_⟩
  · rw [nil_dom]; exact ZFSet.empty_subset _
  · intro θ _ hh
    exact ⟨_, hh.2.1 ZFSet.omega_zero,
      fun K _ h ↦ (ZFSet.notMem_empty K (nil_dom ▸ h)).elim⟩
  rw [nil_dom]
  exact fun K h ↦ (ZFSet.notMem_empty _ h).elim

private def productOrder (ha : A ∈ V) : ForcingPoset V where
  P := carrier V A
  le := order V A
  one := ∅
  P_mem := valid_mem ha
  le_mem := pairSep_mem (by unfold Below Extends; zfdef) (valid_mem ha) (valid_mem ha)
  one_mem := empty_mem _
  one_mem_P := nil_mem ha
  le_subset _ h := by
    obtain ⟨_, hp, _, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl _ hp := le_order.mpr ⟨hp, hp, fun _ _ ↦ ext_refl _⟩
  le_trans _ _ _ hp hq := by
    obtain ⟨hp, -, h⟩ := le_order.mp hp
    obtain ⟨-, hr, g⟩ := le_order.mp hq
    exact le_order.mpr ⟨hp, hr, fun K hk ↦ ext_trans (h _ hk) (g K hk)⟩
  le_one _ hp := le_order.mpr ⟨hp, nil_mem ha, fun K _ ↦ by rw [nil_apply]; exact ext_empty _⟩

private theorem mem_P (ha : A ∈ V) : p ∈ (productOrder ha).P ↔
    p ∈ V ∧ IsFunction p ∧ dom p ⊆ A ∧ Supports V p ∧
      ∀ K ∈ dom p, apply p K ≠ ∅ ∧ Tower V K (apply p K) := mem_carrier ha

private theorem le_P (ha : A ∈ V) : (productOrder ha).Le p q ↔
    p ∈ (productOrder ha).P ∧ q ∈ (productOrder ha).P ∧ Below A p q := le_order

private theorem coord {ha : A ∈ V} (hp : p ∈ (productOrder ha).P) (K : Z) :
    Tower V K (apply p K) := by
  by_cases hk : K ∈ dom p
  · exact (((mem_P ha).mp hp).2.2.2.2 _ hk).2
  rw [apply_eq_empty_of_notMem_dom hk]
  exact empty_tower _ _

end Product

section Build
variable {V : Set Z} [TransitiveModel V] {K A p q : Z}

private theorem pack (ha : A ∈ V) (R : Z → Z → Prop) (hd : Definable2 V R)
    (he : ∀ K ∈ A, ∃ t ∈ V, Tower V K t ∧ R K t)
    (hs : ∀ θ ∈ V, IsRegularCardinalIn V θ → ∃ β ∈ θ,
      ∀ K ∈ A, K ∈ θ → ∀ t ∈ V, R K t → t ≠ ∅ → K ∈ β) :
    ∃ p ∈ (productOrder ha).P, ∀ K ∈ A, R K (apply p K) := by
  obtain ⟨f, hf, _, -, hu, hh⟩ := exists_selector_in_model
    (R := fun K t ↦ Tower V K t ∧ R K t) ha
    (def_tower.and hd) he
  let D := ZFSet.sep (fun K ↦ apply f K ≠ ∅) A
  have hD : D ∈ V := sep_mem_of_definable (by zfdef) ha
  let p := Forcing.restrict f D
  have hp : p ∈ V := restrict_mem hf hD
  have hd : dom p = D := by
    unfold p
    rw [dom_restrict, dom_eq_of_isFunc hu]
    exact ZFSet.ext fun x ↦ ZFSet.mem_inter.trans
      ⟨And.right, fun h ↦ ⟨(ZFSet.mem_sep.mp h).1, h⟩⟩
  have heq (K) (hk : K ∈ A) : apply p K = apply f K := by
    by_cases h : K ∈ D
    · exact apply_restrict (isFunction_of_isFunc hu) (by rwa [dom_eq_of_isFunc hu]) h
    have h' : K ∉ dom p := by rwa [hd]
    rw [apply_eq_empty_of_notMem_dom h']
    exact (Classical.byContradiction fun hn ↦ h (ZFSet.mem_sep.mpr ⟨hk, hn⟩) :
      apply f K = ∅).symm
  refine ⟨_, (mem_P ha).mpr ⟨hp, isFunction_restrict (isFunction_of_isFunc hu),
    by rw [hd]; exact ZFSet.sep_subset, ?_, ?_⟩, fun K hk ↦ by rw [heq K hk]; exact (hh K hk).2⟩
  · intro θ hv hr
    obtain ⟨β, hb, hβ⟩ := hs θ hv hr
    refine ⟨_, hb, fun K hk h ↦ ?_⟩
    rw [hd] at h
    obtain ⟨ha', hn⟩ := ZFSet.mem_sep.mp h
    exact hβ _ ha' hk _ (apply_mem hf (trans ha ha')) (hh K ha').2 hn
  rw [hd]
  intro K hk
  obtain ⟨ha', hn⟩ := ZFSet.mem_sep.mp hk
  rw [heq K ha']
  exact ⟨hn, (hh _ ha').1⟩

private theorem choose_basis (ha : A ∈ V) : ∃ B ∈ V, ∀ K ∈ A, Chooses V B K := by
  let D := ZFSet.pairSep (GeneratedIn V) A
    (powersetIn V (powersetIn V (ZFSet.sUnion A)))
  have hD : D ∈ V := pairSep_mem def_generated ha
    (powersetIn_mem (powersetIn_mem (sUnion_mem ha)))
  let R (z W : Z) := ∀ K ∈ A, ∀ U ∈ powersetIn V (powersetIn V (ZFSet.sUnion A)),
    z = ZFSet.pair K U → Basis V K W ∧ ∀ x ∈ V, x ∈ U ↔ Fits V W x
  have hw : ZFSet.omega ∈ V := omega_mem
  have hpool := powersetIn_mem (powersetIn_mem (sUnion_mem ha))
  have hdef : Definable2 V R := by unfold R Basis Fits; zfdef [definable_hasInjectionIn]
  obtain ⟨B, hb, -, -, -, hh⟩ := exists_selector_in_model hD hdef (by
    intro z hz
    obtain ⟨K, -, U, -, rfl, W, hw, hfit⟩ := ZFSet.mem_pairSep.mp hz
    refine ⟨_, hw, fun K' _ U' _ he ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hfit)
  refine ⟨B, hb, fun K hk p hp ht ↦ ?_⟩
  have hu : p.sUnion ∈ powersetIn V (powersetIn V (ZFSet.sUnion A)) := by
    refine (mem_powersetIn (powersetIn_mem (sUnion_mem ha))).mpr
      ⟨sUnion_mem hp, fun x hx ↦ ?_⟩
    obtain ⟨q, hq, hx⟩ := ZFSet.mem_sUnion.mp hx
    have hqq := tower_small (sUnion_mem ha) hp ht (fun _ hy ↦ ZFSet.mem_sUnion_of_mem hy hk)
    exact ((mem_powersetIn (powersetIn_mem (sUnion_mem ha))).mp
      (((mem_powersetIn hpool).mp hqq).2 hq)).2 hx
  exact hh _ (ZFSet.mem_pairSep.mpr ⟨K, hk, _, hu, rfl, gen_sUnion ht⟩) K hk _ hu rfl

private theorem support_bound {ha : A ∈ V} {I f : Z} (hi : I ∈ V)
    (hs : ∀ K ∈ A, I ∈ K) (hf : f ∈ V) (hu : ZFSet.IsFunc I (productOrder ha).P f)
    {θ : Z} (hv : θ ∈ V) (hr : IsRegularCardinalIn V θ) :
    ∃ β ∈ θ, ∀ K ∈ A, K ∈ θ → (∃ i ∈ I, K ∈ dom (apply f i)) → K ∈ β := by
  by_cases he : I ∈ θ
  · let R (i β : Z) := ∀ K ∈ θ, K ∈ dom (apply f i) → K ∈ β
    have hd : Definable2 V R := by unfold R; zfdef
    obtain ⟨F, hF, hu', hh⟩ := exists_selector_of_definable hi hv hd (fun i hin ↦
      ((mem_P ha).mp (apply_mem_codomain hu hin)).2.2.2.1 _ hv hr)
    obtain ⟨γ, hg, hb⟩ := hr.2.2 _ he _ hF hu'
    exact ⟨_, hg, fun K _ hk ⟨i, hin, hki⟩ ↦
      (hr.1.1.mem hg).isTransitive.mem_trans (hh i hin K hk hki) (hb _ hin)⟩
  exact ⟨_, hr.2.1 ZFSet.omega_zero,
    fun K hk hk' ↦ (he (hr.1.1.isTransitive.mem_trans (hs _ hk) hk')).elim⟩

private def SealAll (V : Set Z) (A B f I p : Z) :=
  ∀ K ∈ A, Sealed V B f K I (apply p K)

private theorem def_seal {B : Z} (ha : A ∈ V) (hb : B ∈ V) :
    Definable3 V (fun i g r ↦ SealAll V A B g i r) := by
  unfold SealAll Sealed band chosen stage
  have hw : ZFSet.omega ∈ V := omega_mem
  unfold IsCountableIn
  zfdef [definable_hasInjectionIn]

private theorem strengthen {ha : A ∈ V} {B I f : Z}
    (hb : B ∈ V) (hc : ∀ K ∈ A, Chooses V B K) (hs : ∀ K ∈ A, Scale V K)
    (hi : I ∈ V) (ho : I.IsOrdinal) (hsmall : ∀ K ∈ A, I ∈ K)
    (hq : q ∈ (productOrder ha).P)
    (hf : f ∈ V) (hu : ZFSet.IsFunc I (productOrder ha).P f)
    (hbase : ∀ i ∈ I, (productOrder ha).Le (apply f i) q)
    (hstep : ∀ i ∈ I, ∀ j ∈ i, (productOrder ha).Le (apply f i) (apply f j))
    (hsealed : ∀ i ∈ I, SealAll V A B f i (apply f i)) :
    ∃ p ∈ (productOrder ha).P, (productOrder ha).Le p q ∧
      (∀ i ∈ I, (productOrder ha).Le p (apply f i)) ∧ SealAll V A B f I p := by
  rcases ZFSet.eq_empty_or_nonempty I with rfl | ⟨j, hj⟩
  · refine ⟨q, hq, .refl hq, fun _ h ↦ (ZFSet.notMem_empty _ h).elim, ?_⟩
    intro K _ μ _ x _ _ hn hy
    obtain ⟨z, hz⟩ := (ZFSet.eq_empty_or_nonempty x).resolve_left hn
    obtain ⟨i, hi, -⟩ := hy _ hz
    exact (ZFSet.notMem_empty _ hi).elim
  let R (K t : Z) := (∀ i ∈ I, Extends t (stage f K i)) ∧ Sealed V B f K I t ∧
    (t ≠ ∅ → ∃ i ∈ I, K ∈ dom (apply f i))
  have hd : Definable2 V R := by
    have hw : ZFSet.omega ∈ V := omega_mem
    unfold R Extends Sealed band stage chosen IsCountableIn
    zfdef [definable_hasInjectionIn]
  obtain ⟨p, hp, h⟩ := pack ha R hd (by
    intro K hk
    by_cases he : ∃ i ∈ I, K ∈ dom (apply f i)
    · have run : Run V B f K I := ⟨hb, hf, trans ha hk, hi, ho, hsmall _ hk, hs _ hk,
        hc _ hk, fun i hin ↦ coord (apply_mem_codomain hu hin) K,
        fun i hin j hj ↦ ((le_P ha).mp (hstep _ hin _ hj)).2.2 _ hk,
        fun i hin ↦ hsealed _ hin _ hk⟩
      obtain ⟨t, ht, hw, h1, h2⟩ := run.upper
      exact ⟨_, ht, hw, h1, h2, fun _ ↦ he⟩
    have h0 (i) (hin : i ∈ I) : stage f K i = ∅ :=
      apply_eq_empty_of_notMem_dom fun h ↦ he ⟨_, hin, h⟩
    refine ⟨_, empty_mem _, empty_tower _ _, fun i hin ↦ by rw [h0 i hin]; exact ext_refl _,
      ?_, fun h ↦ (h rfl).elim⟩
    intro μ _ x _ _ hn hy
    obtain ⟨z, hz⟩ := (ZFSet.eq_empty_or_nonempty x).resolve_left hn
    obtain ⟨i, hin, X, hx, -, hz⟩ := hy _ hz
    have hfit := hc _ hk ∅ (empty_mem V) (empty_tower _ _)
    rw [h0 _ hin] at hx
    have hno := (hfit.2 _ (empty_mem V)).mpr ⟨isCountableIn_empty, X, hx, ZFSet.empty_subset _⟩
    rw [ZFSet.sUnion_empty] at hno
    exact (ZFSet.notMem_empty _ hno).elim) (by
    intro θ hv hr
    obtain ⟨β, hβ, h⟩ := support_bound hi hsmall hf hu hv hr
    exact ⟨_, hβ, fun K hk hK t _ ht hn ↦ h _ hk hK (ht.2.2 hn)⟩)
  have hl (i) (hin : i ∈ I) : (productOrder ha).Le p (apply f i) :=
    (le_P ha).mpr ⟨hp, apply_mem_codomain hu hin, fun _ hk ↦ (h _ hk).1 i hin⟩
  exact ⟨p, hp, (hl _ hj).trans (hbase _ hj), hl, fun _ hk ↦ (h _ hk).2.1⟩

private theorem distrib (ha : A ∈ V) (hs : ∀ K ∈ A, Scale V K) {δ : Z}
    (hd : δ ∈ V) (ho : δ.IsOrdinal) (hsmall : ∀ K ∈ A, δ ∈ K) :
    Distributive (productOrder ha) δ := by
  intro R hr hm q hq
  obtain ⟨B, hb, hc⟩ := choose_basis ha
  let P := productOrder ha
  let Step (i f p : Z) := (P.Le p q ∧ (∀ j ∈ i, P.Le p (apply f j)) ∧ SealAll V A B f i p)
    ∧ P.DecidesAt R i p
  have hP := P.P_mem
  have hL := P.le_mem
  have hqv := trans hP hq
  have hs' : Definable3 V (fun i f p ↦ P.Le p q ∧ (∀ j ∈ i, P.Le p (apply f j)) ∧
      SealAll V A B f i p) := by
    unfold ForcingPoset.Le
    zfdef [def_seal ha hb]
  have hdef : Definable3 V Step := hs'.and ((P.definable_decidesAt hr).reindex
    (fun | 0 => 0 | _ => 2))
  have bound {I f : Z} (hi : I ∈ V) (hi' : I.IsOrdinal) (hiK : ∀ K ∈ A, I ∈ K)
      (hf : f ∈ V) (hu : ZFSet.IsFunc I P.P f)
      (he : ∀ i ∈ I, Step i (Forcing.restrict f i) (apply f i)) :
      ∃ p ∈ P.P, P.Le p q ∧ (∀ i ∈ I, P.Le p (apply f i)) ∧ SealAll V A B f I p := by
    have eq {i j} (hin : i ∈ I) (hj : j ∈ i) :
        apply (Forcing.restrict f i) j = apply f j :=
      apply_restrict (isFunction_of_isFunc hu)
        (by rw [dom_eq_of_isFunc hu]; exact hi'.isTransitive.mem_trans hj hin) hj
    refine strengthen hb hc hs hi hi' hiK hq hf hu (fun _ h ↦ (he _ h).1.1) ?_ ?_
    · intro i hin j hj
      rw [← eq hin hj]
      exact (he _ hin).1.2.1 _ hj
    intro i hin K hk μ hm x hv hcx hn hband
    refine (he _ hin).1.2.2 _ hk _ hm _ hv hcx hn fun z hz ↦ ?_
    obtain ⟨j, hj, X, hx, hrest⟩ := hband z hz
    refine ⟨j, hj, X, ?_, hrest⟩
    unfold stage
    rw [eq hin hj]
    exact hx
  obtain ⟨f, hf, he⟩ := exists_ord_seq_of_step hd ho hP hq hdef (by
    intro i hi f hf hu he
    have hiK (K) (hk : K ∈ A) := (hs _ hk).1.1.isTransitive.mem_trans hi (hsmall _ hk)
    obtain ⟨p, hp, hpq, hl, hseal⟩ := bound (trans hd hi) (ho.mem hi) hiK hf hu he
    obtain ⟨r, hr, hrp, hdec⟩ : ∃ r ∈ P.P, P.Le r p ∧ P.DecidesAt R i r := by
      by_cases hex : ∃ r ∈ P.P, P.Le r p ∧ R i r
      · obtain ⟨r, hr, hh, hr'⟩ := hex
        exact ⟨_, hr, hh, .inl hr'⟩
      exact ⟨_, hp, .refl hp, .inr fun s hs hh h ↦ hex ⟨_, hs, hh, h⟩⟩
    refine ⟨r, hr, ⟨hrp.trans hpq, fun _ hj ↦ hrp.trans (hl _ hj), ?_⟩, hdec⟩
    intro K hk μ hm x hv hcx hn hband
    obtain ⟨D, hD, hx⟩ := ZFSet.mem_sUnion.mp (hseal K hk μ hm x hv hcx hn hband)
    exact ZFSet.mem_sUnion_of_mem hx ((((le_P ha).mp hrp).2.2 _ hk).1 hD))
  obtain ⟨hf, hu⟩ := (mem_funsIn hd hP).mp hf
  obtain ⟨p, hp, hpq, hl, -⟩ := bound hd ho hsmall hf hu he
  refine ⟨p, hp, hpq, fun i hi ↦ ?_⟩
  exact (he i hi).2.imp (hm i hi _ (apply_mem_codomain hu hi) _ hp (hl i hi))
    fun h r hr hrp ↦ h r hr (hrp.trans (hl i hi))

end Build

section Growth
variable {V : Set Z} [TransitiveModel V] {K p A x : Z}

private theorem grow (hk : K ∈ V) (hs : Scale V K)
    (hp : p ∈ V) (ht : Tower V K p)
    (hx : x ∈ V) (hsub : x ⊆ K) (hc : IsCountableIn V x) :
    ∃ t ∈ V, Tower V K t ∧ Extends t p ∧ x ∈ t.sUnion := by
  obtain ⟨W, hw, hb, hh⟩ := gen_sUnion ht
  have hb' : Basis V K (insert x W) := by
    refine ⟨isCountableIn_insert hx hw hb.1, fun X hX ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hX with rfl | hh
    · exact ⟨hsub, _, hs.2.1, hc⟩
    exact hb.2 _ hh
  obtain ⟨D, hd, he⟩ := make_row hk (insert_mem hx hw) hb'
  have hun : p.sUnion ⊆ D := by
    intro y hy
    have hv := trans (sUnion_mem hp) hy
    obtain ⟨hc, X, hX, hh⟩ := (hh y hv).mp hy
    exact (he y hv).mpr ⟨hc, _, ZFSet.mem_insert_of_mem _ hX, hh⟩
  obtain ⟨ht', hl⟩ := add_row hp ht.1 ⟨_, insert_mem hx hw, hb', he⟩ hun (gen_sUnion ht)
  exact ⟨_, insert_mem hd hp, ht', hl, ZFSet.mem_sUnion_of_mem
    ((he x hx).mpr ⟨hc, _, ZFSet.mem_insert _ _, fun _ h ↦ h⟩) (ZFSet.mem_insert _ _)⟩

private theorem max_bound {θ α β : Z} (ho : θ.IsOrdinal) (ha : α ∈ θ) (hb : β ∈ θ) :
    ∃ γ ∈ θ, α ⊆ γ ∧ β ⊆ γ := by
  rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with he | rfl | he
  · exact ⟨_, hb, (ho.mem hb).subset_of_mem he, fun _ h ↦ h⟩
  · exact ⟨_, ha, fun _ h ↦ h, fun _ h ↦ h⟩
  exact ⟨_, ha, fun _ h ↦ h, (ho.mem ha).subset_of_mem he⟩

private theorem grow_at {ha : A ∈ V} (hk : K ∈ A) (hs : Scale V K)
    (hp : p ∈ (productOrder ha).P)
    (hx : x ∈ V) (hsub : x ⊆ K) (hc : IsCountableIn V x) :
    ∃ r ∈ (productOrder ha).P, (productOrder ha).Le r p ∧ x ∈ (apply r K).sUnion := by
  have hpv := ((mem_P ha).mp hp).1
  have hkv := trans ha hk
  obtain ⟨t, ht, htw, he, hxt⟩ := grow hkv hs (apply_mem hpv hkv) (coord hp K) hx hsub hc
  let R (i y : Z) := Extends y (apply p i) ∧ (i = K → y = t) ∧ (i ≠ K → y = apply p i)
  obtain ⟨q, hq, hh⟩ := pack ha R (by unfold R Extends; zfdef) (by
    intro i hi
    by_cases h : i = K
    · subst i
      exact ⟨_, ht, htw, he, fun _ ↦ rfl, fun hn ↦ (hn rfl).elim⟩
    exact ⟨_, apply_mem hpv (trans ha hi), coord hp i, ext_refl _,
      fun he ↦ (h he).elim, fun _ ↦ rfl⟩) (by
    intro θ hv hr
    obtain ⟨β, hb, hb'⟩ := ((mem_P ha).mp hp).2.2.2.1 θ hv hr
    obtain ⟨γ, hg, hs, hi⟩ : ∃ γ ∈ θ, β ⊆ γ ∧ (K ∈ θ → K ∈ γ) := by
      by_cases hk : K ∈ θ
      · obtain ⟨γ, hg, hbg, hsg⟩ := max_bound hr.1.1 hb
          ((isLimitOrdinal_of_isCardinalIn hv hr.1 hr.2.1).2.2 _ hk)
        exact ⟨_, hg, hbg, fun _ ↦ hsg (ZFSet.mem_insert _ _)⟩
      exact ⟨_, hb, fun _ h ↦ h, fun h ↦ (hk h).elim⟩
    refine ⟨_, hg, fun i _ hin y _ hy hn ↦ ?_⟩
    by_cases h : i = K
    · subst i; exact hi hin
    refine hs (hb' _ hin (Classical.byContradiction fun hno ↦ ?_))
    exact hn ((hy.2.2 h).trans (apply_eq_empty_of_notMem_dom hno)))
  exact ⟨q, hq, (le_P ha).mpr ⟨hq, hp, fun _ hi ↦ (hh _ hi).1⟩, by
    rw [(hh K hk).2.1 rfl]; exact hxt⟩

end Growth

section Nonsingular
variable {V : Set Z} [TransitiveModel V] {K I x : Z}

private def Cofinal (V : Set Z) (I : Z) : Prop :=
  ∃ C ∈ V, IsCountableIn V C ∧ C ⊆ I ∧ ∀ δ ∈ I, ∃ γ ∈ C, δ ⊆ γ

private theorem scale_of_cofinal (hk : K ∈ V) (hc : IsCardinalIn V K) (hw : ZFSet.omega ∈ K)
    (h : Cofinal V K) : Scale V K := by
  obtain ⟨C, hv, hn, hs, hh⟩ := h
  have hw' : ZFSet.omega ∈ V := omega_mem
  let D := ZFSet.sep (fun μ ↦ ZFSet.omega ⊆ μ) C
  have hd : D ∈ V := sep_mem_of_definable (by zfdef) hv
  refine ⟨hc, hw, D, hd, isCountableIn_of_subset hd hv ZFSet.sep_subset hn,
    fun μ hμ ↦ ?_, fun δ hδ ↦ ?_⟩
  · obtain ⟨hm, hh⟩ := ZFSet.mem_sep.mp hμ
    exact ⟨hs hm, hc.1.mem (hs hm), hh⟩
  obtain ⟨β, hb, hsβ, hwβ⟩ := max_bound hc.1
    ((isLimitOrdinal_of_isCardinalIn hk hc (hc.1.subset_of_mem hw)).2.2 _ hδ) hw
  obtain ⟨γ, hg, hbg⟩ := hh _ hb
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hg, fun _ hy ↦ hbg (hwβ hy)⟩, hbg (hsβ (ZFSet.mem_insert _ _))⟩

omit [TransitiveModel V] in
private theorem bounded {I x : Z} (ho : I.IsOrdinal)
    (hn : ¬Cofinal V I) (hx : x ∈ V) (hc : IsCountableIn V x)
    (hs : x ⊆ I) : ∃ γ ∈ I, x ⊆ γ := by
  by_contra! h
  refine hn ⟨x, hx, hc, hs, fun δ hδ ↦ ?_⟩
  have he : ∃ γ ∈ x, γ ∉ δ := by
    by_contra! hh
    exact h δ hδ hh
  obtain ⟨γ, hg, hn⟩ := he
  refine ⟨_, hg, ?_⟩
  rcases (ho.mem hδ).mem_trichotomous (ho.mem (hs hg)) with h | rfl | h
  · exact (ho.mem (hs hg)).subset_of_mem h
  · exact fun _ h ↦ h
  exact (hn h).elim

private theorem def_cnt : Definable2 V (fun a y ↦ y = cntSubsetsIn V a) := by
  have hw : ZFSet.omega ∈ V := omega_mem
  have hh : Definable2 V (fun a y ↦ ∀ x ∈ V,
      x ∈ y ↔ x ⊆ a ∧ HasInjectionIn V x ZFSet.omega) := by zfdef [definable_hasInjectionIn]
  refine hh.of_iff fun ρ hρ ↦ ?_
  change (∀ x ∈ V, x ∈ ρ 1 ↔ x ⊆ ρ 0 ∧ HasInjectionIn V x ZFSet.omega) ↔ _
  constructor
  · intro h
    ext x
    rw [mem_cntSubsetsIn (hρ 0)]
    exact ⟨fun hx ↦ ⟨trans (hρ 1) hx, (h _ (trans (hρ 1) hx)).mp hx⟩,
      fun hh ↦ (h _ hh.1).mpr hh.2⟩
  intro he x hx
  change ρ 1 = cntSubsetsIn V (ρ 0) at he
  rw [he, mem_cntSubsetsIn (hρ 0)]
  exact ⟨And.right, fun h ↦ ⟨hx, h⟩⟩

private theorem cnt_sub {α β : Z} (ha : α ∈ V) (hb : β ∈ V) :
    cntSubsetsIn V α ⊆ cntSubsetsIn V β ↔ α ⊆ β := by
  constructor
  · intro h x hx
    have hv := trans ha hx
    have hm := (mem_cntSubsetsIn ha).mpr ⟨singleton_mem hv,
      fun _ hh ↦ (ZFSet.mem_singleton.mp hh).symm ▸ hx, isCountableIn_singleton hv⟩
    exact ((mem_cntSubsetsIn hb).mp (h hm)).2.1 (ZFSet.mem_singleton.mpr rfl)
  intro h x hx
  obtain ⟨hv, hs, hc⟩ := (mem_cntSubsetsIn ha).mp hx
  exact (mem_cntSubsetsIn hb).mpr ⟨hv, fun _ h' ↦ h (hs h'), hc⟩

private theorem ordinary_matrix (hk : K ∈ V) (hc : IsCardinalIn V K)
    (hn : ¬ Cofinal V K) : ∃ L ∈ V, Rows V K L := by
  obtain ⟨L, hl, -, he⟩ := image_in hk (cntSubsetsIn V) def_cnt
    (fun _ hi ↦ cntSubsetsIn_mem (trans hk hi))
  have single (α) (ha : α ∈ K) : Basis V K {α} := by
    have hv := trans hk ha
    refine ⟨isCountableIn_singleton hv, fun X hx ↦ ?_⟩
    obtain rfl := ZFSet.mem_singleton.mp hx
    exact ⟨hc.1.subset_of_mem ha, _, ha, hasInjectionIn_of_subset hv (fun _ h ↦ h)⟩
  have row (α) (ha : α ∈ K) (x) (hx : x ∈ V) :
      x ∈ cntSubsetsIn V α ↔ Fits V {α} x := by
    rw [mem_cntSubsetsIn (trans hk ha)]
    exact ⟨fun h ↦ ⟨h.2.2, α, ZFSet.mem_singleton.mpr rfl, h.2.1⟩, fun ⟨hi, y, hy, hs⟩ ↦
      ⟨hx, ZFSet.mem_singleton.mp hy ▸ hs, hi⟩⟩
  refine ⟨L, hl, ?_, ?_, ?_, ?_⟩
  · intro x hx hs hi
    obtain ⟨α, ha, hs⟩ := bounded hc.1 hn hx hi hs
    exact ⟨_, (he _).mpr ⟨_, ha, rfl⟩, (mem_cntSubsetsIn (trans hk ha)).mpr ⟨hx, hs, hi⟩⟩
  · rintro C _ hs ⟨D, hd, -⟩
    obtain ⟨α, ha, rfl⟩ := (he _).mp (hs hd)
    obtain ⟨β, ⟨hb, hb'⟩, hmin⟩ := ZFSet.mem_wf.has_min
      {β | β ∈ K ∧ cntSubsetsIn V β ∈ C} ⟨_, ha, hd⟩
    refine ⟨_, hb', fun E he' ↦ ?_⟩
    obtain ⟨γ, hg, rfl⟩ := (he _).mp (hs he')
    apply (cnt_sub (trans hk hb) (trans hk hg)).mpr
    rcases (hc.1.mem hb).mem_trichotomous (hc.1.mem hg) with h | rfl | h
    · exact (hc.1.mem hg).subset_of_mem h
    · exact fun _ h ↦ h
    exact (hmin γ ⟨hg, he'⟩ h).elim
  · intro D hd
    obtain ⟨α, ha, rfl⟩ := (he _).mp hd
    exact ⟨_, singleton_mem (trans hk ha), single _ ha, row _ ha⟩
  intro D hd
  obtain ⟨α, ha, rfl⟩ := (he _).mp hd
  have hp (x) (hx : x ∈ V) : Earlier L (cntSubsetsIn V α) x ↔
      IsCountableIn V x ∧ ∃ β ∈ α, x ⊆ β := by
    constructor
    · rintro ⟨E, hh, hs, hn, hx'⟩
      obtain ⟨β, hb, rfl⟩ := (he _).mp hh
      obtain ⟨-, hs', hi⟩ := (mem_cntSubsetsIn (trans hk hb)).mp hx'
      have hba := (cnt_sub (trans hk hb) (trans hk ha)).mp hs
      rcases (hc.1.mem hb).mem_trichotomous (hc.1.mem ha) with h | rfl | h
      · exact ⟨hi, _, h, hs'⟩
      · exact (hn rfl).elim
      exact (ZFSet.mem_irrefl _ (hba h)).elim
    rintro ⟨hi, β, hb, hs⟩
    have hb' := hc.1.isTransitive.mem_trans hb ha
    have hv := trans hk hb'
    refine ⟨_, (he _).mpr ⟨_, hb', rfl⟩, (cnt_sub hv (trans hk ha)).mpr
      ((hc.1.mem ha).subset_of_mem hb), ?_, (mem_cntSubsetsIn hv).mpr ⟨hx, hs, hi⟩⟩
    intro e
    have haβ := (cnt_sub (trans hk ha) hv).mp (by rw [e])
    exact ZFSet.mem_irrefl _ (haβ hb)
  by_cases hco : Cofinal V α
  · obtain ⟨C, hv, hi, hs, hh⟩ := hco
    have hsub : C ⊆ K := fun _ h ↦ hc.1.isTransitive.mem_trans (hs h) ha
    refine ⟨_, hv, ⟨hi, fun X hX ↦ ⟨hc.1.subset_of_mem (hsub hX), _, hsub hX,
      hasInjectionIn_of_subset (trans hv hX) (fun _ h ↦ h)⟩⟩, fun x hx ↦ ?_⟩
    rw [hp x hx]
    refine and_congr_right fun _ ↦ ⟨?_, fun ⟨γ, hg, h⟩ ↦ ⟨γ, hs hg, h⟩⟩
    rintro ⟨β, hb, h⟩
    obtain ⟨γ, hg, he⟩ := hh β hb
    exact ⟨_, hg, fun _ hz ↦ he (h hz)⟩
  refine ⟨_, singleton_mem (trans hk ha), single _ ha, fun x hx ↦ ?_⟩
  rw [hp x hx, ← row _ ha x hx, mem_cntSubsetsIn (trans hk ha)]
  exact ⟨fun ⟨hi, β, hb, hs⟩ ↦ ⟨hx, fun _ hz ↦ (hc.1.mem ha).isTransitive.mem_trans (hs hz) hb,
    hi⟩, fun ⟨_, hs, hi⟩ ↦ ⟨hi, bounded (hc.1.mem ha) hco hx hi hs⟩⟩

end Nonsingular

section Preservation

variable {V U : Set Z} [TransitiveModel V] [TransitiveModel U] {K p q C A : Z}

private theorem least_up (h : ShortSequences V U (zfSucc ZFSet.omega))
    (hp : p ∈ V) (hl : Least V p) : Least U p := by
  rintro C hc hs ⟨D, hd, -⟩
  by_contra! hn
  let R (_ D E : Z) := ¬ D ⊆ E
  have hd' : Definable3 U R := by unfold R; zfdef
  obtain ⟨f, hf, -, ht⟩ := exists_omega_chain_of_step hc hd hd' (fun _ _ ↦ hn)
  obtain ⟨hf, hu⟩ := (mem_funsIn omega_mem hc).mp hf
  have hfm := h.mem (ZFSet.mem_insert _ _) hp hf (isFunc_mono_right hu hs)
  obtain ⟨x, hx, hh⟩ := hl _ (ran_mem hfm) (ran_subset_of_isFunc (isFunc_mono_right hu hs))
    ⟨_, apply_mem_ran_of_isFunc hu ZFSet.omega_zero, trivial⟩
  obtain ⟨i, hi, rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hu)).mp hx
  rw [dom_eq_of_isFunc hu] at hi
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  exact ht n (hh _ (apply_mem_ran_of_isFunc hu (zfNat_mem_omega (n+1))))

private theorem generated_up (h : ShortSequences V U (zfSucc ZFSet.omega))
    (hp : p ∈ V) (hg : GeneratedIn V K p) : GeneratedIn U K p := by
  obtain ⟨W, hw, hb, hh⟩ := hg
  refine ⟨_, h.subset hw, ⟨h.up hb.1, fun X hx ↦ ?_⟩, fun x hx ↦ ⟨fun hp' ↦ ?_, ?_⟩⟩
  · obtain ⟨hs, μ, hm, hi⟩ := hb.2 X hx
    exact ⟨hs, μ, hm, h.up hi⟩
  · obtain ⟨hc, hs⟩ := (hh _ (trans hp hp')).mp hp'
    exact ⟨h.up hc, hs⟩
  rintro ⟨hc, X, hX, hs⟩
  obtain ⟨hx, hc⟩ := h.small (ZFSet.mem_insert _ _) hx (trans hw hX) hs hc
  exact (hh _ hx).mpr ⟨hc, _, hX, hs⟩

private theorem tower_up (h : ShortSequences V U (zfSucc ZFSet.omega))
    (hp : p ∈ V) (ht : Tower V K p) : Tower U K p := by
  refine ⟨⟨least_up h hp ht.1.1, fun D hd ↦ ?_⟩, ht.2⟩
  obtain ⟨hg, he⟩ := ht.1.2 _ hd
  have hdv := trans hp hd
  exact ⟨generated_up h hdv hg, generated_up h
    (sep_mem_of_definable (by unfold Earlier; zfdef) hdv) he⟩

private theorem short {M : CTM.{0}} {ha : A ∈ M.carrier} (hs : ∀ K ∈ A, Scale M.carrier K)
    {G : Set Z} (hg : IsGeneric (productOrder ha) G) :
    ShortSequences M.carrier (M.extend _ hg).carrier (zfSucc ZFSet.omega) := by
  refine ⟨insert_mem omega_mem omega_mem, subset_genericExtension _ hg.one_mem,
    fun {δ X f} hd hx hf hu ↦ ?_⟩
  have hω : zfSucc ZFSet.omega ∈ M.carrier := insert_mem omega_mem omega_mem
  have hδ := trans hω hd
  have hdo : δ.IsOrdinal := by
    rcases ZFSet.mem_insert_iff.mp hd with rfl | h
    exacts [isOrdinal_omega, isOrdinal_omega.mem h]
  refine (distrib ha hs hδ hdo ?_).mem hδ hg hx hf hu
  intro K hk
  rcases ZFSet.mem_insert_iff.mp hd with rfl | h
  exacts [(hs _ hk).2.1, (hs _ hk).1.1.isTransitive.mem_trans h (hs _ hk).2.1]


private theorem generic_rows {M : CTM.{0}} {ha : A ∈ M.carrier}
    (hs : ∀ K ∈ A, Scale M.carrier K)
    {G : Set Z} (hg : IsGeneric (productOrder ha) G) (hk : K ∈ A) :
    ∃ L ∈ (M.extend _ hg).carrier, Rows (M.extend _ hg).carrier K L := by
  let N := M.extend _ hg
  have h := short hs hg
  have hK := trans ha hk
  have hKv := h.subset hK
  have hG : genericSet (productOrder ha) G ∈ N.carrier :=
    genericSet_mem_genericExtension _ hg.toIsFilter
  obtain ⟨Y, hy, -, he⟩ := image_in hG (fun p ↦ apply p K)
    (by zfdef) (fun _ hp ↦ apply_mem (trans hG hp) hKv)
  let L := Y.sUnion
  have hl : L ∈ N.carrier := sUnion_mem hy
  have hmem (D) : D ∈ L ↔ ∃ p ∈ G, D ∈ apply p K := by
    unfold L
    rw [ZFSet.mem_sUnion]
    exact ⟨fun ⟨q, hq, hd⟩ ↦ by
      obtain ⟨p, hp, rfl⟩ := (he _).mp hq
      exact ⟨p, (mem_genericSet hg.subset).mp hp, hd⟩,
      fun ⟨p, hp, hd⟩ ↦ ⟨_, (he _).mpr ⟨p, (mem_genericSet hg.subset).mpr hp, rfl⟩, hd⟩⟩
  have hext {p} (hp : p ∈ G) : Extends L (apply p K) := by
    refine ⟨fun _ hd ↦ (hmem _).mpr ⟨_, hp, hd⟩, fun D hd E he hs ↦ ?_⟩
    obtain ⟨q, hq, hd⟩ := (hmem _).mp hd
    obtain ⟨r, -, hrp, hrq⟩ := hg.directed hp hq
    have he₁ := ((le_P ha).mp hrp).2.2 _ hk
    have he₂ := ((le_P ha).mp hrq).2.2 _ hk
    exact he₁.2 _ (he₂.1 hd) _ he hs
  have hseg : Segment N.carrier K L := by
    refine local_limit fun D hd E he ↦ ?_
    obtain ⟨p, hp, hd⟩ := (hmem _).mp hd
    obtain ⟨q, hq, he⟩ := (hmem _).mp he
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp hq
    have hv := apply_mem (((mem_P ha).mp (hg.subset hr)).1) hK
    exact ⟨_, h.subset hv, tower_up h hv (coord (hg.subset hr) K), hext hr,
      (((le_P ha).mp hrp).2.2 _ hk).1 hd, (((le_P ha).mp hrq).2.2 _ hk).1 he⟩
  refine ⟨_, hl, fun x hx hs' hc ↦ ?_, hseg.1, fun D hd ↦ (hseg.2 _ hd).1,
    fun D hd ↦ ?_⟩
  · obtain ⟨hx, hc⟩ := h.small (ZFSet.mem_insert _ _) hx hK hs' hc
    obtain ⟨p, hp, hh, -⟩ := hg.meets_definable_denseBelow hg.one_mem
      (Q := fun p ↦ x ∈ (apply p K).sUnion)
      (by zfdef) (fun _ hp _ ↦ grow_at hk (hs _ hk) hp hx hs' hc)
    obtain ⟨D, hd, hxD⟩ := ZFSet.mem_sUnion.mp hh
    exact ⟨_, (hmem _).mpr ⟨_, hp, hd⟩, hxD⟩
  obtain ⟨W, hw, hb, hh⟩ := (hseg.2 _ hd).2
  refine ⟨W, hw, hb, fun x hx ↦ ?_⟩
  rw [← hh x hx, ZFSet.mem_sep]
  exact ⟨fun h ↦ ⟨by obtain ⟨_, _, hs, _, hx⟩ := h; exact hs hx, h⟩, And.right⟩

private theorem extension_rows {M : CTM.{0}} {κ : Z} (hv : κ ∈ M.carrier)
    (ho : κ.IsOrdinal) {ha : A ∈ M.carrier}
    (hs : ∀ K, K ∈ A ↔ K ∈ κ ∧ Scale M.carrier K)
    {G : Set Z} (hg : IsGeneric (productOrder ha) G) (hk : K ∈ κ)
    (hc : IsCardinalIn (M.extend _ hg).carrier K) (hw : ZFSet.omega ∈ K) :
    ∃ L ∈ (M.extend _ hg).carrier, Rows (M.extend _ hg).carrier K L := by
  have ha' : ∀ K ∈ A, Scale M.carrier K := fun _ h ↦ ((hs _).mp h).2
  have h := short ha' hg
  have hm := trans hv hk
  by_cases hco : Cofinal (M.extend _ hg).carrier K
  · obtain ⟨C, hv, hcc, hsC, hco⟩ := hco
    obtain ⟨hv, hcc⟩ := h.small (ZFSet.mem_insert _ _) hv hm hsC hcc
    have hc' : IsCardinalIn M.carrier K := ⟨ho.mem hk, fun _ ha hi ↦ hc.2 _ ha (h.up hi)⟩
    exact generic_rows ha' hg ((hs _).mpr ⟨hk, scale_of_cofinal hm hc' hw
      ⟨C, hv, hcc, hsC, hco⟩⟩)
  exact ordinary_matrix (h.subset hm) hc hco

end Preservation


section Reflection

private def Low (p γ : Z) : Prop :=
  IsFunction p ∧ ∃ α ∈ γ, ∀ K t, ZFSet.pair K t ∈ p → K ∈ α ∧
    ∀ D ∈ t, ∀ x ∈ D, x ⊆ α

private def Reg (V : Set Z) (γ : Z) := IsCardinalIn V γ ∧
  ∀ α ∈ γ, ∀ f ∈ V, ZFSet.IsFunc α γ f → ∃ β ∈ γ, ∀ ξ ∈ α, apply f ξ ∈ β

private def Cutoff (V : Set Z) (γ : Z) : Prop :=
  Reg V γ ∧
  ∃ f ∈ V, (∀ p ∈ V, Low p γ → ∃ i ∈ γ, ZFSet.pair p i ∈ f) ∧
    ∀ p ∈ V, ∀ q ∈ V, ∀ i ∈ γ, ZFSet.pair p i ∈ f → ZFSet.pair q i ∈ f → p = q

open PureDelta0 in
private theorem low_formula (p g : ℕ) :
    PureDelta0 fun ρ : ℕ → Z ↦ Low (ρ p) (ρ g) :=
  (pureDelta0_isFunction p).and (bex g (ball_pair_mem (p + 1)
    ((mem 1 2).and (ball 0 (ball 0 (subset 0 4))))))

open PureDelta0 in
private theorem cutoff_formula : PureFormula fun V ρ ↦
    ∃ γ ∈ ρ 0, ρ 1 ∈ γ ∧ Cutoff V γ := by
  have reg : PureFormula fun V ρ ↦ Reg V (ρ 0) := by
    have hc : PureFormula fun V ρ ↦ IsCardinalIn V (ρ 0) :=
      (isOrdinal 0).toPureFormula.and
        (PureFormula.ball 0 (PureFormula.hasInjectionIn 1 0).not)
    have hr : PureDelta0 fun ρ : ℕ → Z ↦ ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) →
        ∃ β ∈ ρ 2, ∀ ξ ∈ ρ 1, apply (ρ 0) ξ ∈ β := by
      have hh : PureDelta0 fun ρ : ℕ → Z ↦
          ∃ β ∈ ρ 2, ∀ ξ ∈ ρ 1, ∃ y ∈ β, ZFSet.pair ξ y ∈ ρ 0 := by pure_delta0
      refine ((isFunc 1 2 0).imp hh).of_iff fun ρ ↦ imp_congr_right fun hu ↦ ?_
      exact exists_congr fun β ↦ and_congr_right fun _ ↦ forall_congr' fun ξ ↦
        imp_congr_right fun hξ ↦ ⟨fun ⟨y, hy, he⟩ ↦ (pair_mem_iff_apply_eq hu hξ).mp he ▸ hy,
          fun hy ↦ ⟨_, hy, pair_apply_mem_of_isFunc hu hξ⟩⟩
    exact hc.and (PureFormula.ball 0 (PureFormula.all hr.toPureFormula))
  have inj : PureDelta0 fun ρ : ℕ → Z ↦ ∀ i ∈ ρ 3, ZFSet.pair (ρ 1) i ∈ ρ 2 →
      ZFSet.pair (ρ 0) i ∈ ρ 2 → ρ 1 = ρ 0 := by pure_delta0
  exact PureFormula.bex 0 ((mem 2 0).toPureFormula.and (reg.and (PureFormula.ex
    ((PureFormula.all ((low_formula 0 2).toPureFormula.imp
      (bex 2 (pair_mem 1 0 2)).toPureFormula)).and
      (PureFormula.all (PureFormula.all inj.toPureFormula))))))

variable {M : CTM.{0}} {κ μ : Z}

private theorem low_small (h : IsSupercompactIn M.carrier κ) {p : Z}
    (hp : p ∈ M.carrier) (hl : Low p κ) : p ∈ vStageIn M.carrier κ := by
  obtain ⟨hf, δ, hd, hs⟩ := hl
  have hv := trans h.1 hd
  have hvκ := mem_vStageIn_of_mem h hd
  have hc := h.2.2.1.1
  have pow {x} (hx : x ∈ vStageIn M.carrier κ) := powersetIn_mem_vStageIn h.1 h.2.1 hc hx
  refine subset_mem_vStageIn h.1 hc hp ?_
    (prod_mem_vStageIn h.1 h.2.1 hc hvκ (pow (pow (pow hvκ))))
  intro z hz
  obtain ⟨x, y, rfl⟩ := hf.1 _ hz
  obtain ⟨hx, hy⟩ := hs _ _ hz
  have hyv := apply_mem hp (trans hv hx)
  rw [apply_eq_of_mem hf hz] at hyv
  refine ZFSet.pair_mem_prod.mpr ⟨hx, (mem_powersetIn
    (powersetIn_mem (powersetIn_mem hv))).mpr ⟨hyv, fun D hd ↦ ?_⟩⟩
  exact (mem_powersetIn (powersetIn_mem hv)).mpr ⟨trans hyv hd,
    fun x hx ↦ (mem_powersetIn hv).mpr ⟨trans (trans hyv hd) hx, hy _ hd _ hx⟩⟩

private theorem cutoffs (h : IsSupercompactIn M.carrier κ) (hm : μ ∈ κ) :
    ∃ γ ∈ κ, μ ∈ γ ∧ Cutoff M.carrier γ := by
  have hc := h.2.2.1.1
  obtain ⟨U, -, u⟩ := h.2.2.2 κ h.1 hc.1 (fun _ h ↦ h)
  let N := ultrapowerCTM M h.1 h.2.1 h.1 u
  let j := ultrapowerEmb M.carrier h.1 h.2.1 h.1 u
  have hj {x} (hx : x ∈ M.carrier) : j x ∈ N.carrier :=
    ultrapowerEmb_mem_carrier h.1 h.2.1 h.1 u hx
  have fix {x} (hx : x ∈ vStageIn M.carrier κ) : j x = x := ultrapowerEmb_eq_self h h.1 u hx
  have hkj : κ ∈ j κ := j_U_kappa_gt_lambda h.1 h.2.1 hc h.1 hc.1 u
  have hsub : N.carrier ⊆ M.carrier := ultrapowerCarrier_subset h.1 h.2.1 h.1 u
  have elem {F : Set Z → (ℕ → Z) → Prop} (hh : PureFormula F) {ρ : ℕ → Z}
      (hρ : ∀ i, ρ i ∈ M.carrier) : F M.carrier ρ ↔ F N.carrier (j ∘ ρ) := by
    obtain ⟨φ, hφ⟩ := hh
    exact (hφ _ trans _ hρ).symm.trans ((ultrapowerEmb_elementary h.1 h.2.1 h.1 u φ ρ hρ).trans
      (hφ N.carrier trans _ (fun n ↦ hj (hρ n))))
  obtain ⟨f, hf, hu⟩ := (isStronglyInaccessibleIn_of_isSupercompactIn h).2.2.2.2.2.1
  have hju : IsInjection (j (vStageIn M.carrier κ)) (j κ) (j f) :=
    (elem (PureDelta0.isInjection 0 1 2).toPureFormula
      (envCons_mem (vStageIn_mem h.1) (envCons_mem h.1 (fun _ ↦ hf)))).mp hu
  apply (elem cutoff_formula (envCons_mem h.1 (fun _ ↦ trans h.1 hm))).mpr
  have reg : Reg N.carrier κ := ⟨⟨hc.1, fun _ ha hi ↦ hc.2 _ ha (hi.mono hsub)⟩,
    fun _ ha _ hf hu ↦ h.2.2.1.2.2 _ ha _ (hsub hf) hu⟩
  have hμ : j μ ∈ κ := by rw [fix (mem_vStageIn_of_mem h hm)]; exact hm
  refine ⟨κ, hkj, hμ, reg, _, hj hf, fun p hp hl ↦ ?_,
    fun _ _ _ _ _ _ hp hq ↦ hju.eq_of_pair_mem hp hq⟩
  have hps := low_small h (hsub hp) hl
  have hi := apply_mem_codomain hu.1 hps
  have hjp : ZFSet.pair (j p) (j (apply f p)) ∈ j f :=
    (elem (PureDelta0.pair_mem 0 1 2).toPureFormula (envCons_mem (hsub hp)
      (envCons_mem (trans h.1 hi) (fun _ ↦ hf)))).mp (pair_apply_mem_of_isFunc hu.1 hps)
  rw [fix hps, fix (mem_vStageIn_of_mem h hi)] at hjp
  exact ⟨_, hi, hjp⟩

private theorem no_scale {γ : Z} (hv : γ ∈ M.carrier)
    (hr : IsRegularCardinalIn M.carrier γ) (hw : ZFSet.omega ∈ γ)
    (hs : Scale M.carrier γ) : False := by
  obtain ⟨C, hc, hi, hsub, hco⟩ := hs.2.2
  obtain ⟨α, ha, -⟩ := hco _ hw
  obtain ⟨g, hg, hge⟩ := exists_funsIn_ran_eq_of_isCountableIn hc hv
    (fun _ h ↦ (hsub _ h).1) hi ha
  obtain ⟨hg, hu⟩ := (mem_funsIn omega_mem hv).mp hg
  obtain ⟨β, hb, hh⟩ := hr.2.2 _ hw _ hg hu
  obtain ⟨δ, hd, hbd⟩ := hco _ hb
  rw [← hge, mem_ran_iff (isFunction_of_isFunc hu), dom_eq_of_isFunc hu] at hd
  obtain ⟨i, hin, rfl⟩ := hd
  exact ZFSet.mem_irrefl _ ((hr.1.1.mem hb).isTransitive.mem_trans hbd (hh _ hin))

private theorem split_at {A : Z} (ha : A ∈ M.carrier) (h : IsSupercompactIn M.carrier κ)
    (hs : ∀ K ∈ A, Scale M.carrier K) (hm : μ ∈ κ) :
    ∃ γ ∈ κ, μ ∈ γ ∧ IsCardinalIn M.carrier γ ∧ ZFSet.omega ∈ γ ∧
      HasInjectionIn M.carrier (carrier M.carrier (A ∩ γ)) γ ∧ ∀ K ∈ A \ γ, γ ∈ K := by
  obtain ⟨δ, hd, hmδ, hwδ⟩ := max_bound h.2.2.1.1.1 hm h.2.1
  obtain ⟨γ, hg, hdg, ⟨hgc, hreg⟩, f, hf, hlow, hin⟩ := cutoffs h hd
  have hgv := trans h.1 hg
  have aux {α} (ha : α ∈ κ) (hs : α ⊆ δ) : α ∈ γ := by
    rcases (h.2.2.1.1.1.mem ha).mem_trichotomous (h.2.2.1.1.1.mem hd) with he | rfl | he
    · exact hgc.1.isTransitive.mem_trans he hdg
    · exact hdg
    exact (ZFSet.mem_irrefl _ (hs he)).elim
  have hw := aux h.2.1 hwδ
  have hr : IsRegularCardinalIn M.carrier γ := ⟨hgc, hgc.1.subset_of_mem hw, hreg⟩
  refine ⟨γ, hg, aux hm hmδ, hgc, hw, ?_, ?_⟩
  · have hav := inter_mem ha hgv
    refine hasInjectionIn_of_selector (P := fun p i ↦ ZFSet.pair p i ∈ f)
      (valid_mem hav) hgv (by zfdef) ?_ (fun p hp q hq i hi ↦
        hin p (trans (valid_mem hav) hp) q (trans (valid_mem hav) hq) i hi)
    intro p hp
    obtain ⟨hv, hpf, hsub, hsup, ht⟩ := (mem_carrier hav).mp hp
    obtain ⟨α, ha, hb⟩ := hsup γ hgv hr
    refine hlow p hv ⟨hpf, _, ha, fun K t hkt ↦ ?_⟩
    have hdom := mem_dom.mpr ⟨_, hkt⟩
    have hk := hb _ (ZFSet.mem_inter.mp (hsub hdom)).2 hdom
    have ht' := (ht _ hdom).2
    rw [apply_eq_of_mem hpf hkt] at ht'
    refine ⟨hk, fun D hd x hx ↦ ?_⟩
    obtain ⟨W, -, hW, hh⟩ := (ht'.1.2 D hd).1
    have htv := apply_mem hv (trans (dom_mem hv) hdom)
    rw [apply_eq_of_mem hpf hkt] at htv
    obtain ⟨-, X, hX, hs⟩ := (hh x (trans (trans htv hd) hx)).mp hx
    exact fun _ hz ↦ (hgc.1.mem ha).isTransitive.mem_trans ((hW.2 _ hX).1 (hs hz)) hk
  intro K hK
  obtain ⟨hk, hn⟩ := ZFSet.mem_sdiff.mp hK
  rcases hgc.1.mem_trichotomous (hs K hk).1.1 with he | rfl | he
  · exact he
  · exact (no_scale hgv hr hw (hs _ hk)).elim
  exact (hn he).elim

end Reflection

section Factor
variable {V : Set Z} [TransitiveModel V] {A B C p q s t : Z}

private theorem project {ha : A ∈ V} (hb : B ∈ V) (hp : p ∈ (productOrder ha).P) :
    Forcing.restrict p B ∈ (productOrder hb).P ∧
      ∀ K ∈ B, apply (Forcing.restrict p B) K = apply p K := by
  obtain ⟨hv, hf, -, hs, ht⟩ := (mem_P ha).mp hp
  have eq (K) (hk : K ∈ B) : apply (Forcing.restrict p B) K = apply p K := by
    by_cases h : K ∈ dom p
    · exact apply_restrict hf h hk
    rw [apply_eq_empty_of_notMem_dom h]
    exact apply_eq_empty_of_notMem_dom (by
      rw [dom_restrict]; exact fun hx ↦ h (ZFSet.mem_inter.mp hx).1)
  refine ⟨(mem_P hb).mpr ⟨restrict_mem hv hb, isFunction_restrict hf, ?_, ?_, ?_⟩, eq⟩
  · rw [dom_restrict]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
  · intro θ hθ hr
    obtain ⟨β, hβ, hh⟩ := hs θ hθ hr
    rw [dom_restrict]
    exact ⟨_, hβ, fun K hk h ↦ hh _ hk (ZFSet.mem_inter.mp h).1⟩
  rw [dom_restrict]
  intro K h
  obtain ⟨h, h'⟩ := ZFSet.mem_inter.mp h
  rw [eq K h']
  exact ht K h

private structure Split (A B C : Z) : Prop where
  left : B ⊆ A
  right : C ⊆ A
  total : ∀ K ∈ A, K ∈ B ∨ K ∈ C
  disjoint : ∀ K ∈ B, K ∉ C

private theorem split_eq {ha : A ∈ V} (h : Split A B C) (hp : p ∈ (productOrder ha).P) :
    p = Forcing.restrict p B ∪ Forcing.restrict p C := by
  have hh := (mem_P ha).mp hp
  ext z
  rw [ZFSet.mem_union]
  refine ⟨fun hz ↦ ?_, fun hz ↦ hz.elim (fun h ↦ (mem_restrict.mp h).1)
    (fun h ↦ (mem_restrict.mp h).1)⟩
  obtain ⟨K, t, rfl⟩ := hh.2.1.1 _ hz
  exact (h.total _ (hh.2.2.1 (mem_dom.mpr ⟨_, hz⟩))).imp
    (fun hk ↦ pair_mem_restrict.mpr ⟨hz, hk⟩) (fun hk ↦ pair_mem_restrict.mpr ⟨hz, hk⟩)

private theorem join {ha : A ∈ V} {hb : B ∈ V} {hc : C ∈ V} (h : Split A B C)
    (hp : p ∈ (productOrder hb).P) (hq : q ∈ (productOrder hc).P) :
    p ∪ q ∈ (productOrder ha).P ∧ (∀ K ∈ B, apply (p ∪ q) K = apply p K) ∧
      ∀ K ∈ C, apply (p ∪ q) K = apply q K := by
  obtain ⟨hpv, hpf, hpb, hps, hpt⟩ := (mem_P hb).mp hp
  obtain ⟨hqv, hqf, hqc, hqs, hqt⟩ := (mem_P hc).mp hq
  have hdom (K) : K ∈ dom (p ∪ q) ↔ K ∈ dom p ∨ K ∈ dom q := by
    simp only [mem_dom, ZFSet.mem_union, exists_or]
  have hf : IsFunction (p ∪ q) := by
    refine ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hpf.1 z) (hqf.1 z), fun K x y hx hy ↦ ?_⟩
    rcases ZFSet.mem_union.mp hx with hx | hx <;> rcases ZFSet.mem_union.mp hy with hy | hy
    · exact hpf.2 _ _ _ hx hy
    · exact (h.disjoint _ (hpb (mem_dom.mpr ⟨_, hx⟩)) (hqc (mem_dom.mpr ⟨_, hy⟩))).elim
    · exact (h.disjoint _ (hpb (mem_dom.mpr ⟨_, hy⟩)) (hqc (mem_dom.mpr ⟨_, hx⟩))).elim
    exact hqf.2 _ _ _ hx hy
  have left (K) (hk : K ∈ B) : apply (p ∪ q) K = apply p K := by
    by_cases hk' : K ∈ dom p
    · exact apply_eq_of_mem hf (ZFSet.mem_union.mpr (.inl (pair_apply_mem hpf hk')))
    rw [apply_eq_empty_of_notMem_dom hk']
    exact apply_eq_empty_of_notMem_dom fun e ↦ h.disjoint _ hk
      (hqc (((hdom _).mp e).resolve_left hk'))
  have right (K) (hk : K ∈ C) : apply (p ∪ q) K = apply q K := by
    by_cases hk' : K ∈ dom q
    · exact apply_eq_of_mem hf (ZFSet.mem_union.mpr (.inr (pair_apply_mem hqf hk')))
    rw [apply_eq_empty_of_notMem_dom hk']
    exact apply_eq_empty_of_notMem_dom fun e ↦ h.disjoint _
      (hpb (((hdom _).mp e).resolve_right hk')) hk
  refine ⟨(mem_P ha).mpr ⟨union_mem hpv hqv, hf, fun K hk ↦ ((hdom _).mp hk).elim
    (fun h' ↦ h.left (hpb h')) (fun h' ↦ h.right (hqc h')), ?_, ?_⟩, left, right⟩
  · intro θ hv hr
    obtain ⟨α, ha, hα⟩ := hps θ hv hr
    obtain ⟨β, hb, hβ⟩ := hqs θ hv hr
    obtain ⟨γ, hg, hag, hbg⟩ := max_bound hr.1.1 ha hb
    exact ⟨_, hg, fun K hk hh ↦ ((hdom _).mp hh).elim
      (fun h ↦ hag (hα _ hk h)) (fun h ↦ hbg (hβ _ hk h))⟩
  intro K hk
  rcases (hdom _).mp hk with hh | hh
  · rw [left _ (hpb hh)]; exact hpt _ hh
  rw [right _ (hqc hh)]; exact hqt _ hh

private theorem join_le {ha : A ∈ V} {hb : B ∈ V} {hc : C ∈ V} (h : Split A B C)
    (hp : p ∈ (productOrder hb).P) (hq : q ∈ (productOrder hc).P)
    (hs : s ∈ (productOrder hb).P) (ht : t ∈ (productOrder hc).P) :
    (productOrder ha).Le (p ∪ q) (s ∪ t) ↔
      (productOrder hb).Le p s ∧ (productOrder hc).Le q t := by
  obtain ⟨hpq, h1, h2⟩ := join (ha := ha) h hp hq
  obtain ⟨hst, h3, h4⟩ := join (ha := ha) h hs ht
  constructor
  · intro hl
    have he := ((le_P ha).mp hl).2.2
    exact ⟨(le_P hb).mpr ⟨hp, hs, fun K hk ↦ by
      rw [← h1 K hk, ← h3 K hk]; exact he _ (h.left hk)⟩,
      (le_P hc).mpr ⟨hq, ht, fun K hk ↦ by
        rw [← h2 K hk, ← h4 K hk]; exact he _ (h.right hk)⟩⟩
  rintro ⟨hl, hr⟩
  refine (le_P ha).mpr ⟨hpq, hst, fun K hk ↦ ?_⟩
  rcases h.total _ hk with h | h
  · rw [h1 K h, h3 K h]; exact ((le_P hb).mp hl).2.2 _ h
  rw [h2 K h, h4 K h]; exact ((le_P hc).mp hr).2.2 _ h

private theorem factor {M : CTM.{0}} {ha : A ∈ M.carrier} (hb : B ∈ M.carrier)
    (hc : C ∈ M.carrier) (h : Split A B C)
    {G : Set Z} (hg : IsGeneric (productOrder ha) G) :
    ∃ H, ∃ ht : IsGeneric (productOrder hb) H,
      ∃ J, ∃ hj : IsGeneric ((productOrder hc).after ht) J,
        (M.extend _ hg).carrier = ((M.extend _ ht).extend _ hj).carrier := by
  let P := productOrder hb
  let Q := productOrder hc
  let T := productOrder ha
  let R := prodPoset P Q
  let F : Set Z := {z | ∃ p ∈ P.P, ∃ q ∈ Q.P, z = ZFSet.pair p q ∧ p ∪ q ∈ G}
  have hf {p q} (hp : p ∈ P.P) (hq : q ∈ Q.P) (h : p ∪ q ∈ G) :
      ZFSet.pair p q ∈ F := ⟨_, hp, _, hq, rfl, h⟩
  have hs : F ⊆ R.P := by
    rintro _ ⟨p, hp, q, hq, rfl, -⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  have left {p} (hp : p ∈ T.P) : Forcing.restrict p B ∈ P.P := (project hb hp).1
  have right {p} (hp : p ∈ T.P) : Forcing.restrict p C ∈ Q.P := (project hc hp).1
  have hP := P.P_mem
  have hQ := Q.P_mem
  have hF : IsGeneric R F := by
    refine ⟨⟨hs, hf P.one_mem_P Q.one_mem_P ?_, ?_, ?_⟩, ?_⟩
    · change (∅ : Z) ∪ ∅ ∈ G
      rw [show (∅ : Z) ∪ ∅ = ∅ by ext; simp]
      exact hg.one_mem
    · rintro _ z ⟨p, hp, q, hq, rfl, hh⟩ hz hl
      obtain ⟨s, hss, t, htt, rfl⟩ := ZFSet.mem_prod.mp hz
      have he := (join_le (ha := ha) h hp hq hss htt).mpr (prodPoset_le_iff.mp hl)
      exact hf hss htt (hg.upward hh he.mem_right he)
    · rintro _ _ ⟨p, hp, q, hq, rfl, h₁⟩ ⟨s, hss, t, htt, rfl, h₂⟩
      obtain ⟨r, hr, h₁, h₂⟩ := hg.directed h₁ h₂
      have hL := left (hg.subset hr)
      have hR := right (hg.subset hr)
      have e := split_eq h (hg.subset hr)
      rw [e] at h₁ h₂
      exact ⟨_, hf hL hR (e ▸ hr),
        prodPoset_le_iff.mpr ((join_le h hL hR hp hq).mp h₁),
        prodPoset_le_iff.mpr ((join_le h hL hR hss htt).mp h₂)⟩
    intro D hv hd
    obtain ⟨_, hr, ⟨p, hp, q, hq, he, hh⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem
      (Q := fun r ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P, r = p ∪ q ∧ ZFSet.pair p q ∈ D)
      (by zfdef) (by
        intro r hr _
        have hL := left hr
        have hR := right hr
        obtain ⟨z, hz, hl⟩ := hd _ (ZFSet.pair_mem_prod.mpr ⟨hL, hR⟩)
        obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hl.mem_left
        have he := (join_le (ha := ha) h hp hq hL hR).mpr (prodPoset_le_iff.mp hl)
        rw [← split_eq h hr] at he
        exact ⟨_, he.mem_left, he, _, hp, _, hq, rfl, hz⟩)
    exact ⟨_, hf hp hq (he ▸ hr), hh⟩
  have he : (M.extend _ hg).carrier = (M.extend _ hF).carrier := by
    have hG : genericSet T G ∈ (M.extend _ hg).carrier :=
      genericSet_mem_genericExtension _ hg.toIsFilter
    have hF' : genericSet R F ∈ (M.extend _ hF).carrier :=
      genericSet_mem_genericExtension _ hF.toIsFilter
    have h₁ : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    have h₂ : M.carrier ⊆ (M.extend _ hF).carrier := subset_genericExtension _ hF.one_mem
    refine Set.Subset.antisymm (genericExtension_subset_of_mem _ hg.subset h₂ ?_)
      (genericExtension_subset_of_mem _ hF.subset h₁ ?_)
    · have hp := h₂ hP
      have hq := h₂ hQ
      suffices genericSet T G = ZFSet.sep (fun r ↦
          ∃ p ∈ P.P, ∃ q ∈ Q.P, r = p ∪ q ∧ ZFSet.pair p q ∈ genericSet R F) T.P by
        rw [this]
        exact sep_mem_of_definable (by zfdef) (h₂ T.P_mem)
      ext r
      rw [mem_genericSet hg.subset, ZFSet.mem_sep]
      constructor
      · intro hr
        have hr' := hg.subset hr
        have e := split_eq h hr'
        exact ⟨hr', _, left hr', _, right hr', e, (mem_genericSet hs).mpr
          (hf (left hr') (right hr') (e ▸ hr))⟩
      rintro ⟨-, p, -, q, -, rfl, hh⟩
      obtain ⟨s, -, t, -, e, hh⟩ := (mem_genericSet hs).mp hh
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
      exact hh
    have hp := h₁ hP
    have hq := h₁ hQ
    suffices genericSet R F = ZFSet.sep (fun z ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P,
        z = ZFSet.pair p q ∧ p ∪ q ∈ genericSet T G) R.P by
      rw [this]
      exact sep_mem_of_definable (by zfdef) (h₁ R.P_mem)
    ext z
    rw [mem_genericSet hs, ZFSet.mem_sep]
    have he (p q : Z) : p ∪ q ∈ genericSet T G ↔ p ∪ q ∈ G := mem_genericSet hg.subset
    simp only [he]
    exact ⟨fun hz ↦ ⟨hs hz, hz⟩, And.right⟩
  obtain ⟨ht, -, -⟩ := prod_generic_split hF
  have hsplit := Product.split hF
  have hh := (Product.joint_iff ht).mp (hsplit ▸ hF)
  exact ⟨_, ht, _, hh, he.trans ((congrArg (genericExtension M.carrier R.P) hsplit).trans
    (Product.joint_extension ht hh))⟩

end Factor

section Preservation

variable {M N : CTM.{0}} {κ γ μ A : Z}

private theorem head_bound (h : IsSupercompactIn M.carrier κ)
    (hg : γ ∈ κ) (hgc : IsCardinalIn M.carrier γ) (hw : ZFSet.omega ∈ γ) (hm : μ ∈ γ)
    (hs : ShortSequences M.carrier N.carrier (zfSucc γ))
    {Q : ForcingPoset N.carrier} (hi : HasInjectionIn M.carrier Q.P γ)
    {J : Set Z} (hj : IsGeneric Q J) {f : Z} (hf : f ∈ (N.extend _ hj).carrier)
    (hu : μ.IsFunc κ f) : ∃ β ∈ κ, ∀ i ∈ μ, apply f i ∈ β := by
  have hgM := trans h.1 hg
  have hgN := hs.subset hgM
  have hmN := trans hgN hm
  have hkN := hs.subset h.1
  have hgcN := hs.cardinal hgM (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hgc
  obtain ⟨D, hd, -, he⟩ := exists_decisions N Q hj hf (prod_mem hmN hkN)
  let R (x i p : Z) := ZFSet.pair p (ZFSet.pair i x) ∈ D ∧
    ∀ y ∈ κ, ZFSet.pair p (ZFSet.pair i y) ∈ D → y = x
  let Y := ZFSet.sep (fun x ↦ ∃ i ∈ μ, ∃ p ∈ Q.P, R x i p) κ
  have hpN := Q.P_mem
  have hy : Y ∈ N.carrier := sep_mem_of_definable (by unfold R; zfdef) hkN
  have hyi : HasInjectionIn N.carrier Y (ZFSet.prod μ Q.P) := by
    refine hasInjectionIn_of_selector (P := fun x z ↦
      ∃ i ∈ μ, ∃ p ∈ Q.P, z = ZFSet.pair i p ∧ R x i p)
      hy (prod_mem hmN hpN) (by unfold R; zfdef) (fun x hx ↦ ?_) ?_
    · obtain ⟨-, i, hI, p, hp, hr⟩ := ZFSet.mem_sep.mp hx
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hI, hp⟩, _, hI, _, hp, rfl, hr⟩
    rintro x hx y hy _ - ⟨i, -, p, -, rfl, hR⟩ ⟨j, -, q, -, he, hS⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hS.2 _ (ZFSet.mem_sep.mp hx).1 hR.1
  have hin := hasInjectionIn_prod_of_bounds hgN hgcN (hgc.1.subset_of_mem hw) hmN hpN
    (hasInjectionIn_of_subset hmN (hgc.1.subset_of_mem hm)) (hs.up hi)
  obtain ⟨hyM, hyγ⟩ := hs.small (ZFSet.mem_insert _ _) hy h.1 ZFSet.sep_subset
    (hasInjectionIn_trans hy (prod_mem hmN hpN) hgN hyi hin)
  have hyf (i) (hI : i ∈ μ) : apply f i ∈ Y := by
    have hx := apply_mem_codomain hu hI
    obtain ⟨p, hp, hr⟩ := (he _ (ZFSet.pair_mem_prod.mpr ⟨hI, hx⟩)).mp
      (pair_apply_mem_of_isFunc hu hI)
    refine ZFSet.mem_sep.mpr ⟨hx, i, hI, _, hj.subset hp, hr, fun y hy hr ↦ ?_⟩
    exact (apply_eq_of_mem (isFunction_of_isFunc hu)
      ((he _ (ZFSet.pair_mem_prod.mpr ⟨hI, hy⟩)).mpr ⟨_, hp, hr⟩)).symm
  rcases ZFSet.eq_empty_or_nonempty Y with hy | ⟨x, hx⟩
  · exact ⟨_, hg, fun i hi ↦ (ZFSet.notMem_empty _ (hy ▸ hyf _ hi)).elim⟩
  obtain ⟨g, hgv, hu', hsur⟩ := hasSurjectionIn_of_hasInjectionIn hyM hgM hx hyγ
  obtain ⟨β, hb, hh⟩ := h.2.2.1.2.2 γ hg g hgv (isFunc_mono_right hu' ZFSet.sep_subset)
  refine ⟨_, hb, fun i hi ↦ ?_⟩
  obtain ⟨j, hj, he⟩ := hsur _ (hyf _ hi)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hu') he]
  exact hh _ hj

private theorem head_power (h : IsSupercompactIn M.carrier κ)
    (hg : γ ∈ κ) (hgc : IsCardinalIn M.carrier γ) (hw : ZFSet.omega ∈ γ) (hm : μ ∈ γ)
    (hs : ShortSequences M.carrier N.carrier (zfSucc γ))
    {Q : ForcingPoset N.carrier} (hp : Q.P ∈ M.carrier) (hi : HasInjectionIn M.carrier Q.P γ)
    {J : Set Z} (hj : IsGeneric Q J) :
    ∃ δ ∈ κ, HasInjectionIn (N.extend _ hj).carrier (powersetIn (N.extend _ hj).carrier μ) δ := by
  let E := (N.extend _ hj).carrier
  have up : N.carrier ⊆ E := subset_genericExtension _ hj.one_mem
  have up' : M.carrier ⊆ E := hs.subset.trans up
  have hgM := trans h.1 hg
  have hmM := trans hgM hm
  have hmN := hs.subset hmM
  have ha : antichainsIn N.carrier Q ⊆ powersetIn M.carrier Q.P := by
    intro x hx
    obtain ⟨hxN, hsub, -⟩ := (mem_antichainsIn Q).mp hx
    have hxγ := hasInjectionIn_trans hxN Q.P_mem (hs.subset hgM)
      (hasInjectionIn_of_subset hxN hsub) (hs.up hi)
    exact (mem_powersetIn hp).mpr ⟨(hs.small (ZFSet.mem_insert _ _) hxN hp hsub hxγ).1, hsub⟩
  have hfun : funsIn N.carrier μ (antichainsIn N.carrier Q) ⊆
      funsIn M.carrier μ (powersetIn M.carrier Q.P) := by
    intro f hf
    obtain ⟨hfN, hu⟩ := (mem_funsIn hmN (antichainsIn_mem Q)).mp hf
    have hu' := isFunc_mono_right hu ha
    exact (mem_funsIn hmM (powersetIn_mem hp)).mpr ⟨hs.mem (ZFSet.mem_insert_of_mem _ hm)
      (powersetIn_mem hp) hfN hu', hu'⟩
  have hprod := hasInjectionIn_prod_of_bounds hgM hgc (hgc.1.subset_of_mem hw) hmM hp
    (hasInjectionIn_of_subset hmM (hgc.1.subset_of_mem hm)) hi
  obtain ⟨δ, hd, hpow⟩ := exists_lt_hasInjectionIn_powersetIn_of_isSupercompactIn h hg
  have hfM := funsIn_mem hmM (powersetIn_mem hp)
  have hfN := funsIn_mem hmN (antichainsIn_mem Q)
  obtain ⟨f, hf, hin⟩ := hasInjectionIn_trans hfM (powersetIn_mem (prod_mem hmM hp))
    (trans h.1 hd) (hasInjectionIn_funsIn_powersetIn hmM hp)
    (hasInjectionIn_trans (powersetIn_mem (prod_mem hmM hp)) (powersetIn_mem hgM)
      (trans h.1 hd) (hasInjectionIn_powersetIn_of_hasInjectionIn (prod_mem hmM hp) hgM hprod) hpow)
  exact ⟨_, hd, hasInjectionIn_trans (powersetIn_mem (up hmN)) (up hfN) (up' (trans h.1 hd))
    (ccc_powersetIn_injects_funsIn_antichains N Q hj hmN)
    (hasInjectionIn_trans (up hfN) (up' hfM) (up' (trans h.1 hd))
      (hasInjectionIn_of_subset (up hfN) hfun) ⟨f, up' hf, hin⟩)⟩

private def Strong (V : Set Z) [TransitiveModel V] (κ : Z) :=
  ∀ μ ∈ κ, ∃ δ ∈ κ, HasInjectionIn V (powersetIn V μ) δ

private theorem preserve (h : IsSupercompactIn M.carrier κ) {ha : A ∈ M.carrier}
    (hs : ∀ K ∈ A, Scale M.carrier K)
    {G : Set Z} (hg : IsGeneric (productOrder ha) G) :
    IsRegularCardinalIn (M.extend _ hg).carrier κ ∧ Strong (M.extend _ hg).carrier κ := by
  let E := (M.extend _ hg).carrier
  have aux (μ) (hm : μ ∈ κ) :
      (∀ f ∈ E, μ.IsFunc κ f → ∃ β ∈ κ, ∀ i ∈ μ, apply f i ∈ β) ∧
        ∃ δ ∈ κ, HasInjectionIn E (powersetIn E μ) δ := by
    obtain ⟨γ, hγκ, hmγ, hgc, hw, hi, hl⟩ := split_at ha h hs hm
    have hγ := trans h.1 hγκ
    have hb := sdiff_mem ha hγ
    have hc := inter_mem ha hγ
    have hsplit : Split A (A \ γ) (A ∩ γ) := by
      refine ⟨fun _ hk ↦ (ZFSet.mem_sdiff.mp hk).1, fun _ hk ↦ (ZFSet.mem_inter.mp hk).1,
        fun K hk ↦ ?_, fun _ hk h ↦ (ZFSet.mem_sdiff.mp hk).2 (ZFSet.mem_inter.mp h).2⟩
      by_cases h : K ∈ γ
      exacts [Or.inr (ZFSet.mem_inter.mpr ⟨hk, h⟩), Or.inl (ZFSet.mem_sdiff.mpr ⟨hk, h⟩)]
    obtain ⟨H, ht, J, hj, he⟩ := factor hb hc hsplit hg
    have hshort : ShortSequences M.carrier (M.extend _ ht).carrier (zfSucc γ) := by
      have hv := insert_mem hγ hγ
      refine ⟨hv, subset_genericExtension _ ht.one_mem, fun {δ X f} hd hx hf hu ↦ ?_⟩
      have hh := fun K hk ↦ hs K (hsplit.left hk)
      have hδ := trans hv hd
      refine (distrib hb hh hδ ((isOrdinal_zfSucc hgc.1).mem hd) ?_).mem hδ ht hx hf hu
      intro K hk
      rcases ZFSet.mem_insert_iff.mp hd with rfl | h
      exacts [hl _ hk, (hh _ hk).1.1.isTransitive.mem_trans h (hl _ hk)]
    have hpo := head_power h hγκ hgc hw hmγ hshort (productOrder hc).P_mem hi hj
    have hbnd := fun f hf hu ↦ head_bound h hγκ hgc hw hmγ hshort hi hj (f := f) hf hu
    unfold E
    -- The two extensions have the same sets.
    constructor
    · rw [he]
      exact hbnd
    obtain ⟨δ, hd, f, hf, hu⟩ := hpo
    refine ⟨_, hd, f, he.symm ▸ hf, ?_⟩
    have hp : powersetIn (M.extend _ hg).carrier μ =
        powersetIn ((M.extend _ ht).extend _ hj).carrier μ := by
      ext x
      rw [mem_powersetIn (M := (M.extend _ hg).carrier)
          (subset_genericExtension _ hg.one_mem (trans h.1 hm)),
        mem_powersetIn (M := ((M.extend _ ht).extend _ hj).carrier)
          (subset_genericExtension _ hj.one_mem (hshort.subset (trans h.1 hm))), he]
    rw [hp]
    exact hu
  refine ⟨⟨⟨h.2.2.1.1.1, fun μ hm hi ↦ ?_⟩, h.2.2.1.2.1, fun μ hm ↦ (aux _ hm).1⟩,
    fun μ hm ↦ (aux _ hm).2⟩
  have hk : κ ∈ E := subset_genericExtension _ hg.one_mem h.1
  obtain ⟨f, hf, hu, hs⟩ := hasSurjectionIn_of_hasInjectionIn hk (trans hk hm) h.2.1 hi
  obtain ⟨β, hb, hh⟩ := (aux _ hm).1 f hf hu
  obtain ⟨i, hi, he⟩ := hs _ hb
  exact ZFSet.mem_irrefl _ ((apply_eq_of_mem (isFunction_of_isFunc hu) he) ▸ hh _ hi)

end Preservation

section Cut

variable {V : Set Z} [TransitiveModel V] {κ : Z}

private theorem rank_in {x : Z} (ho : κ.IsOrdinal) (hx : x.rank < κ.rank) :
    x.rank.toZFSet ∈ κ := by
  rw [← ho.toZFSet_rank_eq, Ordinal.mem_toZFSet_iff]
  exact ⟨x.rank, hx, rfl⟩

private theorem below_stage {x : Z} (hx : x ∈ V) (hy : x.rank.toZFSet ∈ V) :
    x ⊆ vStageIn V x.rank.toZFSet := by
  intro z hz
  refine (mem_vStageIn_iff hy (ZFSet.isOrdinal_toZFSet _)).mpr ⟨trans hx hz, ?_⟩
  rw [Ordinal.rank_toZFSet]
  exact ZFSet.rank_lt_of_mem hz

private theorem stage_small (hk : κ ∈ V) (hw : ZFSet.omega ∈ κ)
    (hr : IsRegularCardinalIn V κ) (hs : Strong V κ) {α : Z} (ha : α ∈ κ) :
    ∃ γ ∈ κ, HasInjectionIn V (vStageIn V α) γ := by
  have hv : Definable2 V (fun β Y ↦ Y = vStageIn V β) :=
    wfRec_definable (fun _ _ _ hr ↦ vStageStep_mem hr) definable3_vStageStep
  have hp := definable2_powersetIn (M := V)
  have hd : Definable2 V (fun β P ↦ P = powersetIn V (vStageIn V β)) := by
    have hd' : Definable2 V (fun β P ↦ ∃ Y ∈ V, Y = vStageIn V β ∧ P = powersetIn V Y) := by
      zfdef [hv, hp]
    exact hd'.of_iff fun ρ h ↦ ⟨fun ⟨_, _, e, hh⟩ ↦ hh.trans (congrArg (powersetIn V) e),
      fun hh ↦ ⟨_, vStageIn_mem (h 0), rfl, hh⟩⟩
  induction α using ZFSet.inductionOn with
  | h α ih =>
    have hav := trans hk ha
    have hao := hr.1.1.mem ha
    obtain ⟨f, hf, hu, he, hh⟩ := mkFuncIn_mem hav
      (fun β hb ↦ powersetIn_mem (vStageIn_mem (trans hav hb))) hd
    have hsub : vStageIn V α ⊆ (ran f).sUnion := by
      intro x hx
      obtain ⟨hxv, hl⟩ := (mem_vStageIn_iff hav hao).mp hx
      have hb := rank_in hao hl
      have hbv := trans hav hb
      refine ZFSet.mem_sUnion.mpr ⟨apply f x.rank.toZFSet, (mem_ran_iff hu).mpr
        ⟨_, he.symm ▸ hb, rfl⟩, ?_⟩
      rw [hh _ hb]
      exact (mem_powersetIn (vStageIn_mem hbv)).mpr ⟨hxv, below_stage hxv hbv⟩
    have hri := hasInjectionIn_ran_dom hf hu
    rw [he] at hri
    have hsmall : ∀ P ∈ ran f, ∃ γ ∈ κ, HasInjectionIn V P γ := by
      intro P hP
      obtain ⟨β, hb, rfl⟩ := (mem_ran_iff hu).mp hP
      rw [he] at hb
      rw [hh _ hb]
      obtain ⟨μ, hm, hi⟩ := ih β hb (hr.1.1.isTransitive.mem_trans hb ha)
      obtain ⟨γ, hg, hin⟩ := hs _ hm
      have hv := vStageIn_mem (trans hav hb)
      exact ⟨_, hg, hasInjectionIn_trans (powersetIn_mem hv) (powersetIn_mem (trans hk hm))
        (trans hk hg) (hasInjectionIn_powersetIn_of_hasInjectionIn hv (trans hk hm) hi) hin⟩
    obtain ⟨γ, hg, hin⟩ := hasInjectionIn_sUnion_lt_of_regular hk hr hw (ran_mem hf)
      ⟨_, ha, hri⟩ hsmall
    exact ⟨_, hg, hasInjectionIn_trans (vStageIn_mem hav) (sUnion_mem (ran_mem hf))
      (trans hk hg) (hasInjectionIn_of_subset (vStageIn_mem hav) hsub) hin⟩

private theorem def_realize {A : Z} (ha : A ∈ V)
    (φ : ZFFormula) {ρ : ℕ → Z} (hr : ∀ i, ρ i ∈ V) :
    Definable2 V fun x y ↦ Realize {z | z ∈ A} φ (envCons x (envCons y ρ)) := by
  let σ := envCons A ρ
  let f : ℕ → ℕ := fun | 0 => 0 | 1 => 2 | i+2 => 2 * (i+1) + 1
  refine ⟨relativize 1 (φ.reindex f), σ, envCons_mem ha hr, fun τ _ ↦ ?_⟩
  have he : interleave τ σ ∘ f = envCons (τ 0) (envCons (τ 1) ρ) := by
    funext n
    cases n with
    | zero => exact interleave_even τ σ 0
    | succ n =>
      cases n with
      | zero => simp [f, interleave, envCons]
      | succ i =>
        change interleave τ σ (2 * (i+1) + 1) = _
        rw [interleave_odd]
        rfl
  have ha' : interleave τ σ 1 = A := interleave_odd τ σ 0
  have he' : interleave τ σ 1 ∈ V := ha'.symm ▸ ha
  rw [realize_relativize _ _ _ (fun _ hx ↦ TransitiveModel.trans he' hx), ha', realize_reindex, he]

private theorem cut_model (hk : κ ∈ V) (hw : ZFSet.omega ∈ κ)
    (hr : IsRegularCardinalIn V κ) (hs : Strong V κ) :
    TransitiveModel {x | x ∈ vStageIn V κ} := by
  let A := vStageIn V κ
  let U : Set Z := {x | x ∈ A}
  have ha := vStageIn_mem hk
  have up : U ⊆ V := fun _ hx ↦ trans ha hx
  have small {x} (hx : x ∈ U) : ∃ γ ∈ κ, HasInjectionIn V x γ := by
    have hm := rank_in hr.1.1 ((mem_vStageIn_iff hk hr.1.1).mp hx).2
    obtain ⟨γ, hg, hi⟩ := stage_small hk hw hr hs hm
    exact ⟨_, hg, hasInjectionIn_trans (up hx) (vStageIn_mem (trans hk hm)) (trans hk hg)
      (hasInjectionIn_of_subset (up hx) (below_stage (up hx) (trans hk hm))) hi⟩
  have hsub {x y} (hx : x ∈ V) (hs : x ⊆ y) (hy : y ∈ U) : x ∈ U :=
    subset_mem_vStageIn hk hr.1 hx hs hy
  have below {x} (hx : x ∈ κ) : x ∈ U :=
    (mem_vStageIn_iff hk hr.1.1).mpr ⟨trans hk hx, ZFSet.rank_lt_of_mem hx⟩
  have he : (∅ : Z) ∈ U := empty_mem_vStageIn hk hw hr.1.1
  refine @ModelOf.mk ChoiceIn U
    ⟨fun _ _ hx hy ↦ vStageIn_trans hk hr.1.1 hx hy, ⟨_, he⟩,
      fun _ _ hx hy ↦ insert_mem_vStageIn hk hw hr.1 hx (singleton_mem_vStageIn hk hw hr.1 hy),
      fun x hx ↦ ?_, below hw, fun x hx ↦ ?_, fun φ ρ hρ a ha' ↦ ?_,
      fun φ ρ hρ a ha' ht ↦ ?_⟩ (fun a ha' ↦ ?_)
  · exact (mem_vStageIn_iff hk hr.1.1).mpr ⟨sUnion_mem (up hx),
      lt_of_le_of_lt (ZFSet.rank_sUnion_le x) ((mem_vStageIn_iff hk hr.1.1).mp hx).2⟩
  · refine ⟨_, powersetIn_mem_vStageIn hk hw hr.1 hx, fun y ↦ ?_⟩
    rw [mem_powersetIn (up hx)]
    exact ⟨fun h ↦ ⟨hsub h.1 h.2 hx, h.2⟩, fun h ↦ ⟨up h.1, h.2⟩⟩
  · let f : ℕ → ℕ := fun | 0 => 0 | i+1 => i+2
    obtain ⟨b, hb, hh⟩ := TransitiveModel.separation (relativize 1 (φ.reindex f))
      (envCons A ρ) (envCons_mem ha (fun i ↦ up (hρ i))) a (up ha')
    refine ⟨_, hsub hb (fun x hx ↦ ((hh x).mp hx).1) ha', fun x ↦ ?_⟩
    have he : envCons x (envCons A ρ) ∘ f = envCons x ρ := by
      funext i
      cases i <;> rfl
    rw [hh, realize_relativize _ _ _ (fun _ hx ↦ TransitiveModel.trans ha hx), realize_reindex, he]
    rfl
  · obtain ⟨f, hf, hu, hh⟩ := exists_selector_of_definable (up ha') ha
      (def_realize ha φ (fun i ↦ up (hρ i))) ht
    obtain ⟨γ, hg, hi⟩ := small ha'
    exact ⟨_, mem_vStageIn_of_subset_and_small hk hw hr (ran_mem hf)
      (ran_subset_of_isFunc hu) ⟨_, hg, hasInjectionIn_trans (ran_mem hf) (up ha') (trans hk hg)
        (hasInjectionIn_ran_of_func (up ha') hf hu) hi⟩,
      fun x hx ↦ ⟨_, apply_mem_ran_of_isFunc hu hx, hh x hx⟩⟩
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨x, hx⟩
  · exact ⟨_, he, ZFSet.isOrdinal_empty, _, he, ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨γ, hg, hi⟩ := small ha'
  obtain ⟨f, hf, hu, hh⟩ := hasSurjectionIn_of_hasInjectionIn (up ha') (trans hk hg) hx hi
  exact ⟨_, below hg, hr.1.1.mem hg, _, hsub hf hu.1
    (prod_mem_vStageIn hk hw hr.1 (below hg) ha'), hu, hh⟩

private theorem cut_internal (hk : κ ∈ V) (hw : ZFSet.omega ∈ κ)
    (hr : IsRegularCardinalIn V κ)
    (hrows : ∀ K ∈ κ, IsCardinalIn V K → ZFSet.omega ∈ K → ∃ L ∈ V, Rows V K L)
    [TransitiveModel {x | x ∈ vStageIn V κ}] :
    Internal {x | x ∈ vStageIn V κ} := by
  let U := {x | x ∈ vStageIn V κ}
  have up : U ⊆ V := fun _ hx ↦ trans (vStageIn_mem hk) hx
  have down {x y} (hx : x ∈ V) (hs : x ⊆ y) (hy : y ∈ U) : x ∈ U :=
    subset_mem_vStageIn hk hr.1 hx hs hy
  have inj {X Y} (hx : X ∈ U) (hy : Y ∈ U) (hi : HasInjectionIn V X Y) :
      HasInjectionIn U X Y := by
    obtain ⟨f, hf, hu⟩ := hi
    exact ⟨_, down hf hu.1.1 (prod_mem hx hy), hu⟩
  intro K hK hc hwK
  have hK' : K ∈ κ := by
    have hh := rank_in hr.1.1 ((mem_vStageIn_iff hk hr.1.1).mp hK).2
    rwa [hc.1.toZFSet_rank_eq] at hh
  have hc' : IsCardinalIn V K :=
    ⟨hc.1, fun _ hμ hi ↦ hc.2 _ hμ (inj hK (trans hK hμ) hi)⟩
  obtain ⟨L, hl, hcov, hleast, hgen, hfirst⟩ := hrows K hK' hc' hwK
  have hp : powersetIn V K ∈ U := powersetIn_mem_vStageIn hk hw hr.1 hK
  have hl' : L ∈ U := by
    refine down hl (y := powersetIn V (powersetIn V K)) (fun D hd ↦ ?_)
      (powersetIn_mem_vStageIn hk hw hr.1 hp)
    obtain ⟨W, -, hb, hh⟩ := hgen _ hd
    have hdv := trans hl hd
    refine (mem_powersetIn (up hp)).mpr ⟨hdv, fun x hx ↦ ?_⟩
    have hxv := trans hdv hx
    obtain ⟨-, X, hX, hsub⟩ := (hh _ hxv).mp hx
    exact (mem_powersetIn (up hK)).mpr ⟨hxv, fun _ hz ↦ (hb.2 X hX).1 (hsub hz)⟩
  have step (P : Z → Prop) (h : ∃ W ∈ V, Basis V K W ∧ ∀ x ∈ V, P x ↔ Fits V W x) :
      ∃ W ∈ U, Basis U K W ∧ ∀ x ∈ U, P x ↔ Fits U W x := by
    obtain ⟨W, hW, hb, hh⟩ := h
    have hW' := down hW (fun X hx ↦
      (mem_powersetIn (up hK)).mpr ⟨trans hW hx, (hb.2 _ hx).1⟩) hp
    refine ⟨_, hW', ⟨inj hW' omega_mem hb.1, fun X hx ↦ ?_⟩, fun x hx ↦ ?_⟩
    · obtain ⟨hs, μ, hm, hi⟩ := hb.2 X hx
      exact ⟨hs, _, hm, inj (trans hW' hx) (trans hK hm) hi⟩
    rw [hh _ (up hx)]
    exact ⟨fun h ↦ ⟨inj hx omega_mem h.1, h.2⟩, fun h ↦ ⟨h.1.in_larger_model up, h.2⟩⟩
  exact ⟨_, hl', fun x hx hs hi ↦ hcov x (up hx) hs (hi.in_larger_model up),
    fun C hC ↦ hleast C (up hC), fun D hd ↦ step (· ∈ D) (hgen D hd),
    fun D hd ↦ step (Earlier L D) (hfirst D hd)⟩

end Cut

private theorem relative : Nonempty (ConsistentRelativeToSupercompact Hypothesis) := by
  obtain ⟨φ, hs, hφ⟩ := FormulaMeta.uniform_toSentence (P := fun V _ ↦ Internal V) rows_formula
  have eq (V : Set Z) [TransitiveModel V] : Satisfies V φ ↔ Internal V :=
    hφ V _ (fun _ ↦ empty_mem V)
  refine ⟨⟨φ, hs, eq Set.univ, fun M κ h ↦ ?_⟩⟩
  let A := ZFSet.sep (Scale M.carrier) κ
  have ha : A ∈ M.carrier := by
    have hw : ZFSet.omega ∈ M.carrier := omega_mem
    refine sep_mem_of_definable ?_ h.1
    unfold Scale IsCountableIn IsCardinalIn
    zfdef [definable_hasInjectionIn]
  obtain ⟨G, hg, -⟩ := exists_generic M (productOrder ha) (productOrder ha).one_mem_P
  let E := M.extend _ hg
  have hk : κ ∈ E.carrier := subset_genericExtension _ hg.one_mem h.1
  have he (K) : K ∈ A ↔ K ∈ κ ∧ Scale M.carrier K := ZFSet.mem_sep
  obtain ⟨hr, hp⟩ := preserve h (fun _ hk ↦ ((he _).mp hk).2) hg
  let U := {x | x ∈ vStageIn E.carrier κ}
  let : TransitiveModel U := cut_model hk h.2.1 hr hp
  have hsub : U ⊆ E.carrier := fun _ hx ↦ trans (vStageIn_mem hk) hx
  refine ⟨⟨U, E.countable.mono hsub⟩, (eq U).mpr ?_⟩
  exact cut_internal hk h.2.1 hr fun _ hK ↦ extension_rows h.1 hr.1.1 he hg hK

/-- Relative to a supercompact, all the required matrices exist together. -/
public def consistent : ConsistentRelativeToSupercompact Hypothesis :=
  Classical.choice relative

end TopologyByExample.OpenProblems.Resolved.TbeOp0766
