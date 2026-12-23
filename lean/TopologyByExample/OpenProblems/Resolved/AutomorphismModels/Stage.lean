/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Calculus
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsTuples

/-!
# The ground model of the killing step

Let `N` be a transitive model of ZFC, and let a tower be given by a sequence of pairs of sets of
natural numbers in `N`. The conditions of its poset are numbered by triples consisting of a natural
number and two finite sets (`cond`). All sets which occur in the killing step are given by
arithmetical formulas in this numbering, so they are in `N`: the hypotheses `Ground` and
`GroundQuads` hold for the subsets of `ℕ` in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.FilterMiller

/-- The numbers of conditions: the number of a member of the tower and two finite sets. -/
abbrev Idx : Type := ℕ × Finset ℕ × Finset ℕ

/-- The condition with a given number: the domain is changed on the first finite set, and the values
on the second one. -/
@[expose] def cond (t : ℕ → Cond) (i : Idx) : Cond :=
  ({n | ¬ (n ∈ (t i.1).1 ↔ n ∈ i.2.1)},
    {n | ¬ (n ∈ (t i.1).1 ↔ n ∈ i.2.1) ∧ ¬ (n ∈ (t i.1).2 ↔ n ∈ i.2.2)})

/-- A tower given by a sequence in the model `N`. -/
structure TowerIn (N : Set ZFSet.{u}) (t : ℕ → Cond) : Prop where
  /-- The domains are in the model. -/
  dom : Real N {p : ℕ × ℕ | p.2 ∈ (t p.1).1}
  /-- The values are in the model. -/
  val : Real N {p : ℕ × ℕ | p.2 ∈ (t p.1).2}
  /-- The values are part of the domains. -/
  sub : ∀ k, (t k).2 ⊆ (t k).1
  /-- The sequence enumerates a tower. -/
  tower : IsTower (range t)

/-- A name given by relations in the model `N`. -/
structure NameIn (N : Set ZFSet.{u}) (t : ℕ → Cond) (Y : Name) : Prop where
  /-- The positive decisions are in the model. -/
  yes : Real N {p : Idx × ℕ | Y.yes (cond t p.1) p.2}
  /-- The negative decisions are in the model. -/
  no : Real N {p : Idx × ℕ | Y.no (cond t p.1) p.2}

section Numbers

variable {t : ℕ → Cond}

private theorem eventually_notMem (F : Finset ℕ) : ∀ᶠ n in atTop, n ∉ F := by
  rw [← Nat.cofinite_eq_atTop]
  exact F.finite_toSet.eventually_cofinite_notMem

theorem cond_mem (i : Idx) : cond t i ∈ towerPoset (range t) := by
  refine ⟨fun n hn ↦ hn.1, _, ⟨i.1, rfl⟩, almostEq_iff_eventually.mpr ?_, ?_⟩
  · filter_upwards [eventually_notMem i.2.1] with n hn
    simp only [cond, mem_ofPred_eq, hn, iff_false, not_not]
  · filter_upwards [eventually_notMem i.2.1, eventually_notMem i.2.2] with n h1 h2 h3
    simp only [cond, mem_ofPred_eq, h1, h2, h3, iff_false, not_not, not_true, not_false_eq_true,
      true_and]

/-- Every condition of the poset of the tower has a number. -/
theorem exists_cond (ht : ∀ k, (t k).2 ⊆ (t k).1) {p : Cond} (hp : p ∈ towerPoset (range t)) :
    ∃ i, cond t i = p := by
  obtain ⟨h, _, ⟨k, rfl⟩, h1, h2⟩ := hp
  have h3 : p.2 =* (t k).2 := by
    rw [almostEq_iff_eventually] at h1 ⊢
    filter_upwards [h1, h2] with n h1 h2
    by_cases hn : n ∈ (t k).1
    · exact h2 hn
    · exact iff_of_false (fun h' ↦ hn (h1.mp (h h'))) fun h' ↦ hn (ht k h')
  have h4 : (symmDiff p.1 (t k).1).Finite := h1
  have h5 : (symmDiff p.2 (t k).2).Finite := h3
  refine ⟨(k, h4.toFinset, h5.toFinset), Prod.ext ?_ ?_⟩
  · ext n
    change ¬ (n ∈ (t k).1 ↔ n ∈ h4.toFinset) ↔ _
    rw [Set.Finite.mem_toFinset, mem_symmDiff]
    tauto
  · ext n
    have := @h n
    change ¬ (n ∈ (t k).1 ↔ n ∈ h4.toFinset) ∧
      ¬ (n ∈ (t k).2 ↔ n ∈ h5.toFinset) ↔ _
    rw [Set.Finite.mem_toFinset, Set.Finite.mem_toFinset, mem_symmDiff, mem_symmDiff]
    tauto

theorem forall_cond (ht : ∀ k, (t k).2 ⊆ (t k).1) {P : Cond → Prop} :
    (∀ p ∈ towerPoset (range t), P p) ↔ ∀ i, P (cond t i) :=
  ⟨fun h i ↦ h _ (cond_mem i), fun h _ hp ↦ let ⟨i, hi⟩ := exists_cond ht hp; hi ▸ h i⟩

theorem exists_cond_iff (ht : ∀ k, (t k).2 ⊆ (t k).1) {P : Cond → Prop} :
    (∃ p ∈ towerPoset (range t), P p) ↔ ∃ i, P (cond t i) :=
  ⟨fun ⟨_, hp, h⟩ ↦ let ⟨i, hi⟩ := exists_cond ht hp; ⟨i, hi ▸ h⟩, fun ⟨i, h⟩ ↦ ⟨_, cond_mem i, h⟩⟩

/-- The change of the values on a finite set in terms of the numbers. -/
theorem flip_cond (i : Idx) (F : Finset ℕ) :
    flip (cond t i) F = cond t (i.1, i.2.1, i.2.2 \ F ∪ F \ i.2.2) := by
  refine Prod.ext rfl ?_
  ext n
  simp only [flip, cond, mem_symmDiff, mem_ofPred_eq, mem_inter_iff, Finset.mem_coe,
    Finset.mem_union, Finset.mem_sdiff]
  tauto

/-- The quadruple of conditions with given numbers. -/
@[expose] def quad (t : ℕ → Cond) (q : Idx × Idx × Idx × Idx) : Fin 4 → Cond :=
  ![cond t q.1, cond t q.2.1, cond t q.2.2.1, cond t q.2.2.2]

theorem exists_quad (ht : ∀ k, (t k).2 ⊆ (t k).1) {Q : Fin 4 → Cond}
    (hQ : ∀ k, Q k ∈ towerPoset (range t)) : ∃ q, quad t q = Q := by
  choose i hi using fun k ↦ exists_cond ht (hQ k)
  refine ⟨(i 0, i 1, i 2, i 3), funext fun k ↦ ?_⟩
  fin_cases k
  exacts [hi 0, hi 1, hi 2, hi 3]

theorem forall_fin_four {P : Fin 4 → Prop} : (∀ k, P k) ↔ P 0 ∧ P 1 ∧ P 2 ∧ P 3 :=
  ⟨fun h ↦ ⟨h 0, h 1, h 2, h 3⟩, fun ⟨h0, h1, h2, h3⟩ k ↦ by fin_cases k <;> assumption⟩

/-- Conditions with the same trace on `E` are extended by linked sets if and only if they are
pointwise compatible with such sets. -/
theorem exists_linked_iff {E : Set ℕ} {Q : Fin 4 → Cond} :
    (∃ X, Linked E X ∧ ∀ k, Fits (Q k) (X k)) ↔ ∀ n, ∃ a b c d : ℕ,
      (n ∈ E → ((c = 0 ↔ a = 0 ∧ b = 0) ∧ (d = 0 ↔ a = 0 ∨ b = 0))) ∧
      (n ∈ (Q 0).1 → (a = 0 ↔ n ∈ (Q 0).2)) ∧ (n ∈ (Q 1).1 → (b = 0 ↔ n ∈ (Q 1).2)) ∧
      (n ∈ (Q 2).1 → (c = 0 ↔ n ∈ (Q 2).2)) ∧ (n ∈ (Q 3).1 → (d = 0 ↔ n ∈ (Q 3).2)) := by
  classical
  constructor
  · rintro ⟨X, ⟨h1, h2⟩, h⟩ n
    have h1 := Set.ext_iff.mp h1 n
    have h2 := Set.ext_iff.mp h2 n
    have hz (A : Set ℕ) : (if n ∈ A then 0 else 1) = 0 ↔ n ∈ A := by split_ifs with h' <;> simp [h']
    refine ⟨if n ∈ X 0 then 0 else 1, if n ∈ X 1 then 0 else 1, if n ∈ X 2 then 0 else 1,
      if n ∈ X 3 then 0 else 1, ?_⟩
    simp only [hz]
    simp only [mem_inter_iff, mem_union] at h1 h2
    exact ⟨fun hn ↦ ⟨by simpa [hn] using h1, by simpa [hn] using h2⟩, h 0 n, h 1 n, h 2 n, h 3 n⟩
  · intro h
    choose a b c d h1 h2 h3 h4 h5 using h
    refine ⟨![{n | a n = 0}, {n | b n = 0}, {n | c n = 0}, {n | d n = 0}], ⟨?_, ?_⟩, ?_⟩
    · ext n
      change (c n = 0 ∧ n ∈ E) ↔ (a n = 0 ∧ b n = 0) ∧ n ∈ E
      exact and_congr_left fun hn ↦ (h1 n hn).1
    · ext n
      change (d n = 0 ∧ n ∈ E) ↔ (a n = 0 ∨ b n = 0) ∧ n ∈ E
      exact and_congr_left fun hn ↦ (h1 n hn).2
    · rw [forall_fin_four]
      exact ⟨h2, h3, h4, h5⟩

end Numbers

/-! ### Definability -/

/-- Derive definability over a transitive model from the shape of a predicate. The first list gives
rules for the relations, the second one definable terms. -/
syntax "adef" "[" term,* "]" ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| adef [$hs,*]) => `(tactic| adef [$hs,*] [])
| `(tactic| adef [$hs,*] [$ts,*]) => do
  let rules ← hs.getElems.mapM fun h ↦
    `(tactic| with_reducible first | refine $h ?_ ?_ ?_ | refine $h ?_ ?_ | refine $h ?_)
  let terms ← ts.getElems.mapM fun h ↦ `(tactic| shifted $h)
  let user ← (terms ++ rules).foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| (
    repeat' ((try beta_reduce); first
      | with_reducible exact Term.ofDef (.var _)
      | with_reducible exact Term.const _
      | with_reducible exact STerm.const (by assumption)
      | with_reducible exact DefinablePred.prop' _
      | ($user:tactic)
      | with_reducible refine Term.prodMk ?_ ?_
      | with_reducible refine Term.fst ?_
      | with_reducible refine Term.snd ?_
      | with_reducible refine Term.union ?_ ?_
      | with_reducible refine Term.sdiff ?_ ?_
      | with_reducible refine STerm.setOf ?_
      | with_reducible refine Term.finMem ?_ ?_
      | with_reducible refine Term.mem ?_ ?_
      | with_reducible refine Term.le ?_ ?_
      | with_reducible refine Term.eq ?_ ?_
      | with_reducible refine DefinablePred.not ?_
      | with_reducible refine DefinablePred.and ?_ ?_
      | with_reducible refine DefinablePred.or ?_ ?_
      | with_reducible refine DefinablePred.iff ?_ ?_
      | with_reducible refine ex_coded ?_
      | with_reducible refine all_coded ?_
      | with_reducible refine DefinablePred.imp ?_ ?_)))

section Definable

variable {N : Set ZFSet.{u}} [TransitiveModel N] {t : ℕ → Cond}
  {i i' : (ℕ → ZFSet.{u}) → Idx} {n j m : (ℕ → ZFSet.{u}) → ℕ}

private theorem rel_real {α β : Type} [Coded α] [Coded β] {P : α → β → Prop}
    (h : Real N {p : α × β | P p.1 p.2}) {a : (ℕ → ZFSet.{u}) → α} {b : (ℕ → ZFSet.{u}) → β}
    (ha : Term N a) (hb : Term N b) : DefinablePred N (fun ρ ↦ P (a ρ) (b ρ)) :=
  (Term.mem (.prodMk ha hb) (.const h)).of_iff fun _ _ ↦ Iff.rfl

theorem TowerIn.mem_dom (ht : TowerIn N t) (hi : Term N i) (hn : Term N n) :
    DefinablePred N (fun ρ ↦ n ρ ∈ (cond t (i ρ)).1) := by
  have h1 := rel_real (P := fun k n ↦ n ∈ (t k).1) ht.dom hi.fst hn
  have h : DefinablePred N (fun ρ ↦ ¬ (n ρ ∈ (t (i ρ).1).1 ↔ n ρ ∈ (i ρ).2.1)) :=
    .not (.iff h1 (Term.finMem hn hi.snd.fst))
  exact h

theorem TowerIn.mem_val (ht : TowerIn N t) (hi : Term N i) (hn : Term N n) :
    DefinablePred N (fun ρ ↦ n ρ ∈ (cond t (i ρ)).2) := by
  have h1 := rel_real (P := fun k n ↦ n ∈ (t k).1) ht.dom hi.fst hn
  have h2 := rel_real (P := fun k n ↦ n ∈ (t k).2) ht.val hi.fst hn
  have h : DefinablePred N (fun ρ ↦ ¬ (n ρ ∈ (t (i ρ).1).1 ↔ n ρ ∈ (i ρ).2.1) ∧
      ¬ (n ρ ∈ (t (i ρ).1).2 ↔ n ρ ∈ (i ρ).2.2)) :=
    .and (.not (.iff h1 (Term.finMem hn hi.snd.fst))) (.not (.iff h2 (Term.finMem hn hi.snd.snd)))
  exact h

theorem TowerIn.extends (ht : TowerIn N t) (hi : Term N i) (hi' : Term N i') :
    DefinablePred N (fun ρ ↦ Extends (cond t (i ρ)) (cond t (i' ρ))) := by
  have h : DefinablePred N (fun ρ ↦ (∀ n, n ∈ (cond t (i' ρ)).1 → n ∈ (cond t (i ρ)).1) ∧
      ∀ n, n ∈ (cond t (i' ρ)).1 → (n ∈ (cond t (i ρ)).2 ↔ n ∈ (cond t (i' ρ)).2)) := by
    adef [ht.mem_dom, ht.mem_val] [hi, hi']
  exact h

theorem NameIn.yes_def {Y : Name} (hY : NameIn N t Y) (hi : Term N i) (hj : Term N j) :
    DefinablePred N (fun ρ ↦ Y.yes (cond t (i ρ)) (j ρ)) :=
  rel_real (P := fun i j ↦ Y.yes (cond t i) j) hY.yes hi hj

theorem NameIn.no_def {Y : Name} (hY : NameIn N t Y) (hi : Term N i) (hj : Term N j) :
    DefinablePred N (fun ρ ↦ Y.no (cond t (i ρ)) (j ρ)) :=
  rel_real (P := fun i j ↦ Y.no (cond t i) j) hY.no hi hj

theorem NameIn.shift {Y : Name} (hY : NameIn N t Y) {ρ : Set ℕ} (hρ : ρ.Finite) :
    NameIn N t (Y.shift ρ) := by
  obtain ⟨F, rfl⟩ := hρ.exists_finset_coe
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Idx × ℕ) (ρ 0)) := .ofDef (.var 0)
  have hi := hv.fst.fst.prodMk (hv.fst.snd.fst.prodMk
    ((hv.fst.snd.snd.sdiff (.const F)).union ((Term.const F).sdiff hv.fst.snd.snd)))
  have h1 : Real N {p : Idx × ℕ |
      Y.yes (cond t (p.1.1, p.1.2.1, p.1.2.2 \ F ∪ F \ p.1.2.2)) p.2} :=
    STerm.real (.setOf (hY.yes_def hi hv.snd))
  have h2 : Real N {p : Idx × ℕ |
      Y.no (cond t (p.1.1, p.1.2.1, p.1.2.2 \ F ∪ F \ p.1.2.2)) p.2} :=
    STerm.real (.setOf (hY.no_def hi hv.snd))
  simp only [← flip_cond] at h1 h2
  exact ⟨h1, h2⟩

theorem TowerIn.real_dom (ht : TowerIn N t) (k : ℕ) : Real N (t k).1 := by
  have h1 {a b : (ℕ → ZFSet.{u}) → ℕ} :=
    rel_real (P := fun k n ↦ n ∈ (t k).1) ht.dom (a := a) (b := b)
  have : Real N {n | n ∈ (t k).1} := STerm.real (by adef [h1])
  exact this

theorem TowerIn.real_val (ht : TowerIn N t) (k : ℕ) : Real N (t k).2 := by
  have h1 {a b : (ℕ → ZFSet.{u}) → ℕ} :=
    rel_real (P := fun k n ↦ n ∈ (t k).2) ht.val (a := a) (b := b)
  have : Real N {n | n ∈ (t k).2} := STerm.real (by adef [h1])
  exact this

theorem real_inter {A B : Set ℕ} (hA : Real N A) (hB : Real N B) : Real N (A ∩ B) :=
  STerm.real (.inter (.const hA) (.const hB))

theorem real_symmDiff {A B : Set ℕ} (hA : Real N A) (hB : Real N B) : Real N (symmDiff A B) := by
  have : Real N {n | ¬ (n ∈ A ↔ n ∈ B)} := STerm.real (by adef [])
  convert this using 1
  ext n
  simp only [mem_symmDiff, mem_ofPred_eq]
  tauto

variable {E e : Set ℕ} {Y : Name}

theorem TowerIn.follow_def (ht : TowerIn N t) (hE : Real N E) (he : Real N e) (hY : NameIn N t Y)
    {k : (ℕ → ZFSet.{u}) → ℕ} (hi : Term N i) (hm : Term N m) (hk : Term N k) (hj : Term N j) :
    DefinablePred N (fun ρ ↦ j ρ ∈ follow (range t) E e Y (cond t (i ρ)) (m ρ) (k ρ)) := by
  have h : DefinablePred N (fun ρ ↦ k ρ ∈ E ∧ k ρ ∉ (cond t (i ρ)).1 ∧ j ρ ∈ e ∧ m ρ ≤ j ρ ∧
      ∀ q : Idx, Extends (cond t q) (cond t (i ρ)) → k ρ ∈ (cond t q).1 →
        (Y.yes (cond t q) (j ρ) → k ρ ∈ (cond t q).2) ∧
        (Y.no (cond t q) (j ρ) → k ρ ∉ (cond t q).2)) := by
    adef [ht.mem_dom, ht.mem_val, ht.extends, hY.yes_def, hY.no_def] [hi, hm, hk, hj]
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [follow, Follows, forall_cond ht.sub, mem_ofPred_eq]

private theorem TowerIn.trace_def (ht : TowerIn N t) (hE : Real N E) (hi : Term N i)
    (hi' : Term N i') : DefinablePred N (fun ρ ↦ ∀ n, n ∈ E →
      (n ∈ (cond t (i ρ)).1 ↔ n ∈ (cond t (i' ρ)).1)) := by
  adef [ht.mem_dom] [hi, hi']

private theorem TowerIn.fit_def (ht : TowerIn N t) (hi : Term N i) (hn : Term N n)
    (hj : Term N j) : DefinablePred N (fun ρ ↦ n ρ ∈ (cond t (i ρ)).1 →
      (j ρ = 0 ↔ n ρ ∈ (cond t (i ρ)).2)) :=
  .imp (ht.mem_dom hi hn) (.iff (hj.eq (.const 0)) (ht.mem_val hi hn))

private theorem TowerIn.link_def (ht : TowerIn N t) (hE : Real N E)
    {i₀ i₁ i₂ i₃ : (ℕ → ZFSet.{u}) → Idx} (h₀ : Term N i₀) (h₁ : Term N i₁) (h₂ : Term N i₂)
    (h₃ : Term N i₃) : DefinablePred N (fun ρ ↦ ∀ n, ∃ a b c d : ℕ,
      (n ∈ E → ((c = 0 ↔ a = 0 ∧ b = 0) ∧ (d = 0 ↔ a = 0 ∨ b = 0))) ∧
      (n ∈ (cond t (i₀ ρ)).1 → (a = 0 ↔ n ∈ (cond t (i₀ ρ)).2)) ∧
      (n ∈ (cond t (i₁ ρ)).1 → (b = 0 ↔ n ∈ (cond t (i₁ ρ)).2)) ∧
      (n ∈ (cond t (i₂ ρ)).1 → (c = 0 ↔ n ∈ (cond t (i₂ ρ)).2)) ∧
      (n ∈ (cond t (i₃ ρ)).1 → (d = 0 ↔ n ∈ (cond t (i₃ ρ)).2))) := by
  have v (k : ℕ) : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
  have z (k : ℕ) : DefinablePred N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k) = 0) := (v k).eq (.const 0)
  refine all_coded (ex_coded (ex_coded (ex_coded (ex_coded ?_))))
  exact .and (.imp (Term.mem (v 4) (.const hE)) (.and (.iff (z 1) (.and (z 3) (z 2)))
      (.iff (z 0) (.or (z 3) (z 2)))))
    (.and (ht.fit_def h₀.shift.shift.shift.shift.shift (v 4) (v 3))
      (.and (ht.fit_def h₁.shift.shift.shift.shift.shift (v 4) (v 2))
        (.and (ht.fit_def h₂.shift.shift.shift.shift.shift (v 4) (v 1))
          (ht.fit_def h₃.shift.shift.shift.shift.shift (v 4) (v 0)))))

/-- The numbers of the quadruples of linked conditions. -/
theorem TowerIn.linked_def (ht : TowerIn N t) (hE : Real N E)
    {q : (ℕ → ZFSet.{u}) → Idx × Idx × Idx × Idx} (hq : Term N q) :
    DefinablePred N (fun ρ ↦ quad t (q ρ) ∈ linkedPoset (range t) E) := by
  have h : DefinablePred N (fun ρ ↦
      ((∀ n, n ∈ E → (n ∈ (cond t (q ρ).2.1).1 ↔ n ∈ (cond t (q ρ).1).1)) ∧
      (∀ n, n ∈ E → (n ∈ (cond t (q ρ).2.2.1).1 ↔ n ∈ (cond t (q ρ).1).1)) ∧
      ∀ n, n ∈ E → (n ∈ (cond t (q ρ).2.2.2).1 ↔ n ∈ (cond t (q ρ).1).1)) ∧
      ∀ n, ∃ a b c d : ℕ,
      (n ∈ E → ((c = 0 ↔ a = 0 ∧ b = 0) ∧ (d = 0 ↔ a = 0 ∨ b = 0))) ∧
      (n ∈ (cond t (q ρ).1).1 → (a = 0 ↔ n ∈ (cond t (q ρ).1).2)) ∧
      (n ∈ (cond t (q ρ).2.1).1 → (b = 0 ↔ n ∈ (cond t (q ρ).2.1).2)) ∧
      (n ∈ (cond t (q ρ).2.2.1).1 → (c = 0 ↔ n ∈ (cond t (q ρ).2.2.1).2)) ∧
      (n ∈ (cond t (q ρ).2.2.2).1 → (d = 0 ↔ n ∈ (cond t (q ρ).2.2.2).2))) :=
    .and (.and (ht.trace_def hE hq.snd.fst hq.fst) (.and (ht.trace_def hE hq.snd.snd.fst hq.fst)
      (ht.trace_def hE hq.snd.snd.snd hq.fst)))
      (ht.link_def hE hq.fst hq.snd.fst hq.snd.snd.fst hq.snd.snd.snd)
  refine h.of_iff fun ρ _ ↦ ?_
  have he (A B : Set ℕ) : A ∩ E = B ∩ E ↔ ∀ n, n ∈ E → (n ∈ A ↔ n ∈ B) := by
    simp only [Set.ext_iff, mem_inter_iff, and_congr_left_iff]
  have hm : ∀ k, quad t (q ρ) k ∈ towerPoset (range t) := by
    rw [forall_fin_four]
    exact ⟨cond_mem _, cond_mem _, cond_mem _, cond_mem _⟩
  change _ ↔ (∀ k, _) ∧ (∀ k, _) ∧ _
  rw [exists_linked_iff, and_iff_right hm, forall_fin_four]
  simp only [he]
  exact and_congr_left fun _ ↦ Iff.trans Iff.rfl (iff_of_eq (true_and _)).symm

theorem TowerIn.extendsQuad_def (ht : TowerIn N t) {q q' : (ℕ → ZFSet.{u}) → Idx × Idx × Idx × Idx}
    (hq : Term N q) (hq' : Term N q') :
    DefinablePred N (fun ρ ↦ ∀ k, Extends (quad t (q ρ) k) (quad t (q' ρ) k)) := by
  have h : DefinablePred N (fun ρ ↦ Extends (cond t (q ρ).1) (cond t (q' ρ).1) ∧
      Extends (cond t (q ρ).2.1) (cond t (q' ρ).2.1) ∧
      Extends (cond t (q ρ).2.2.1) (cond t (q' ρ).2.2.1) ∧
      Extends (cond t (q ρ).2.2.2) (cond t (q' ρ).2.2.2)) :=
    .and (ht.extends hq.fst hq'.fst) (.and (ht.extends hq.snd.fst hq'.snd.fst)
      (.and (ht.extends hq.snd.snd.fst hq'.snd.snd.fst)
        (ht.extends hq.snd.snd.snd hq'.snd.snd.snd)))
  exact h.of_iff fun _ _ ↦ by rw [forall_fin_four]; rfl

private theorem TowerIn.flip_def (ht : TowerIn N t) {S : (ℕ → ZFSet.{u}) → Set ℕ}
    (hS : STerm N S) (hi : Term N i) (hi' : Term N i') :
    DefinablePred N (fun ρ ↦ cond t (i' ρ) = flip (cond t (i ρ)) (S ρ)) := by
  have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have h : DefinablePred N (fun ρ ↦ ∀ n,
      (n ∈ (cond t (i' ρ)).1 ↔ n ∈ (cond t (i ρ)).1) ∧ (n ∈ (cond t (i' ρ)).2 ↔
        ¬ (n ∈ (cond t (i ρ)).2 ↔ n ∈ S ρ ∧ n ∈ (cond t (i ρ)).1))) :=
    all_coded (.and (.iff (ht.mem_dom hi'.shift hv) (ht.mem_dom hi.shift hv))
      (.iff (ht.mem_val hi'.shift hv) (.not (.iff (ht.mem_val hi.shift hv)
        (.and (Term.mem hv hS.shift) (ht.mem_dom hi.shift hv))))))
  refine h.of_iff fun ρ _ ↦ ?_
  have hsd (A B : Set ℕ) (n : ℕ) : n ∈ symmDiff A B ↔ ¬ (n ∈ A ↔ n ∈ B) := by
    rw [mem_symmDiff]
    tauto
  rw [Prod.ext_iff, Set.ext_iff, Set.ext_iff, forall_and]
  simp only [flip, hsd, mem_inter_iff]

private theorem TowerIn.eq_def (ht : TowerIn N t) (hi : Term N i) (hi' : Term N i') :
    DefinablePred N (fun ρ ↦ cond t (i' ρ) = cond t (i ρ)) := by
  have h : DefinablePred N (fun ρ ↦ (∀ n, n ∈ (cond t (i' ρ)).1 ↔ n ∈ (cond t (i ρ)).1) ∧
      ∀ n, n ∈ (cond t (i' ρ)).2 ↔ n ∈ (cond t (i ρ)).2) := by
    adef [ht.mem_dom, ht.mem_val] [hi, hi']
  exact h.of_iff fun ρ _ ↦ by rw [Prod.ext_iff, Set.ext_iff, Set.ext_iff]

private theorem TowerIn.shiftQuad_def (ht : TowerIn N t) {Δ : Set ℕ} (hΔ : Real N Δ)
    {q q' : (ℕ → ZFSet.{u}) → Idx × Idx × Idx × Idx} (hq : Term N q) (hq' : Term N q') :
    DefinablePred N (fun ρ ↦ quad t (q' ρ) = shiftQuad Δ (quad t (q ρ))) := by
  have hS : STerm N (fun ρ ↦ (cond t (q ρ).2.1).2) :=
    .setOf (ht.mem_val hq.snd.fst.shift (.ofDef (.var 0)))
  have h : DefinablePred N (fun ρ ↦ cond t (q' ρ).1 = flip (cond t (q ρ).1) Δ ∧
      cond t (q' ρ).2.1 = cond t (q ρ).2.1 ∧
      cond t (q' ρ).2.2.1 = flip (cond t (q ρ).2.2.1) (Δ ∩ (cond t (q ρ).2.1).2) ∧
      cond t (q' ρ).2.2.2 = flip (cond t (q ρ).2.2.2) (Δ ∩ (cond t (q ρ).2.1).2ᶜ)) :=
    .and (ht.flip_def (.const hΔ) hq.fst hq'.fst) (.and (ht.eq_def hq.snd.fst hq'.snd.fst)
      (.and (ht.flip_def (.inter (.const hΔ) hS) hq.snd.snd.fst hq'.snd.snd.fst)
        (ht.flip_def (.inter (.const hΔ) hS.compl) hq.snd.snd.snd hq'.snd.snd.snd)))
  exact h.of_iff fun ρ _ ↦ by rw [funext_iff, forall_fin_four]; rfl

end Definable

/-! ### The hypotheses of the killing step -/

section Stage

variable {N : Set ZFSet.{u}} [TransitiveModel N] {t : ℕ → Cond} {E e : Set ℕ} {Y : Name}

/-- The families of conditions which are in the model. -/
@[expose] def condFamilies (N : Set ZFSet.{u}) (t : ℕ → Cond) : Set (Set Cond) :=
  {D | D ⊆ towerPoset (range t) ∧ Real N {i | cond t i ∈ D}}

/-- The families of quadruples of conditions which are in the model. -/
@[expose] def quadFamilies (N : Set ZFSet.{u}) (t : ℕ → Cond) : Set (Set (Fin 4 → Cond)) :=
  {D | Real N {q | quad t q ∈ D}}

theorem TowerIn.real_follow (ht : TowerIn N t) (hE : Real N E) (he : Real N e)
    (hY : NameIn N t Y) (i : Idx) (m : ℕ) :
    Real N {p : ℕ × ℕ | p.2 ∈ follow (range t) E e Y (cond t i) m p.1} :=
  STerm.real (by adef [ht.follow_def hE he hY (.const i) (.const m)])

theorem TowerIn.real_idle (ht : TowerIn N t) (hE : Real N E) (he : Real N e) (hY : NameIn N t Y)
    (i : Idx) (m : ℕ) : Real N (idle (range t) E e Y (cond t i) m) :=
  STerm.real (by unfold idle; adef [ht.follow_def hE he hY (.const i) (.const m)])

theorem TowerIn.real_idleYes (ht : TowerIn N t) (hE : Real N E) (he : Real N e)
    (hY : NameIn N t Y) (i : Idx) (m : ℕ) :
    Real N (idleYes (range t) E e Y (cond t i) m) := by
  have h := ht.real_idle hE he hY i m
  have : Real N {j | j ∈ idle (range t) E e Y (cond t i) m ∧
      ∃ q : Idx, Extends (cond t q) (cond t i) ∧ Y.yes (cond t q) j} :=
    STerm.real (by adef [ht.extends, hY.yes_def])
  simpa only [idleYes, exists_cond_iff ht.sub] using this

theorem TowerIn.hit_mem (ht : TowerIn N t) {A B : Set ℕ} (hA : Real N A) (hB : Real N B) (k : ℕ) :
    hit (range t) B A k ∈ condFamilies N t := by
  have : Real N {i : Idx | ∃ n, n ∈ B ∧ k ≤ n ∧ n ∈ (cond t i).1 ∧
      ¬ (n ∈ (cond t i).2 ↔ n ∈ A)} := STerm.real (by adef [ht.mem_dom, ht.mem_val])
  refine ⟨fun _ h ↦ h.1, ?_⟩
  simpa only [hit, mem_ofPred_eq, cond_mem, true_and] using this

theorem TowerIn.clash_mem (ht : TowerIn N t) {G G' : ℕ → Set ℕ}
    (hG : Real N {p : ℕ × ℕ | p.2 ∈ G p.1}) (hG' : Real N {p : ℕ × ℕ | p.2 ∈ G' p.1})
    {A Δ : Set ℕ} (hA : Real N A) (hΔ : Real N Δ) (k : ℕ) :
    clash (range t) G G' Δ A k ∈ condFamilies N t := by
  have h1 {a b : (ℕ → ZFSet.{u}) → ℕ} :=
    rel_real (P := fun k n ↦ n ∈ G k) hG (a := a) (b := b)
  have h2 {a b : (ℕ → ZFSet.{u}) → ℕ} :=
    rel_real (P := fun k n ↦ n ∈ G' k) hG' (a := a) (b := b)
  have : Real N {q : Idx | ∃ j, k ≤ j ∧ ∃ i i', j ∈ G i ∧ j ∈ G' i' ∧ i ∈ (cond t q).1 ∧
      i' ∈ (cond t q).1 ∧
        ¬ (j ∈ A ↔ (i ∈ (cond t q).2 ↔ (i' ∈ (cond t q).2 ↔ i' ∈ Δ)))} :=
    STerm.real (by adef [h1, h2, ht.mem_dom, ht.mem_val])
  refine ⟨fun _ h ↦ h.1, ?_⟩
  simpa only [clash, mem_ofPred_eq, cond_mem, true_and] using this

theorem TowerIn.settle_mem (ht : TowerIn N t) (hE : Real N E) (he : Real N e) {Z : Fin 4 → Name}
    (hZ : ∀ k, NameIn N t (Z k)) (m : ℕ) :
    settle (range t) E e Z m ∈ quadFamilies N t := by
  have hv : ∀ {q : (ℕ → ZFSet.{u}) → Idx × Idx × Idx × Idx} {j : (ℕ → ZFSet.{u}) → ℕ}, Term N q →
      Term N j → DefinablePred N (fun ρ ↦ Violates Z (j ρ) (quad t (q ρ))) := by
    intro q j hq hj
    have h : DefinablePred N (fun ρ ↦
        ((Z 0).yes (cond t (q ρ).1) (j ρ) ∧ (Z 1).yes (cond t (q ρ).2.1) (j ρ) ∧
          (Z 2).no (cond t (q ρ).2.2.1) (j ρ)) ∨
        ((Z 0).no (cond t (q ρ).1) (j ρ) ∧ (Z 2).yes (cond t (q ρ).2.2.1) (j ρ)) ∨
        ((Z 1).no (cond t (q ρ).2.1) (j ρ) ∧ (Z 2).yes (cond t (q ρ).2.2.1) (j ρ)) ∨
        ((Z 0).no (cond t (q ρ).1) (j ρ) ∧ (Z 1).no (cond t (q ρ).2.1) (j ρ) ∧
          (Z 3).yes (cond t (q ρ).2.2.2) (j ρ)) ∨
        ((Z 0).yes (cond t (q ρ).1) (j ρ) ∧ (Z 3).no (cond t (q ρ).2.2.2) (j ρ)) ∨
        ((Z 1).yes (cond t (q ρ).2.1) (j ρ) ∧ (Z 3).no (cond t (q ρ).2.2.2) (j ρ))) := by
      have h0 := hq.fst
      have h1 := hq.snd.fst
      have h2 := hq.snd.snd.fst
      have h3 := hq.snd.snd.snd
      exact .or (.and ((hZ 0).yes_def h0 hj) (.and ((hZ 1).yes_def h1 hj) ((hZ 2).no_def h2 hj)))
        (.or (.and ((hZ 0).no_def h0 hj) ((hZ 2).yes_def h2 hj))
        (.or (.and ((hZ 1).no_def h1 hj) ((hZ 2).yes_def h2 hj))
        (.or (.and ((hZ 0).no_def h0 hj) (.and ((hZ 1).no_def h1 hj) ((hZ 3).yes_def h3 hj)))
        (.or (.and ((hZ 0).yes_def h0 hj) ((hZ 3).no_def h3 hj))
          (.and ((hZ 1).yes_def h1 hj) ((hZ 3).no_def h3 hj))))))
    exact h
  have : Real N {q : Idx × Idx × Idx × Idx | quad t q ∈ linkedPoset (range t) E ∧
      ((∃ j, j ∈ e ∧ m ≤ j ∧ Violates Z j (quad t q)) ∨
        ∀ q' : Idx × Idx × Idx × Idx, quad t q' ∈ linkedPoset (range t) E →
          (∀ k, Extends (quad t q' k) (quad t q k)) →
            ∀ j, j ∈ e → m ≤ j → ¬ Violates Z j (quad t q'))} :=
    STerm.real (by adef [ht.linked_def hE, ht.extendsQuad_def, hv])
  have hr (q : Idx × Idx × Idx × Idx) : Respects (range t) E e Z m (quad t q) ↔
      ∀ q' : Idx × Idx × Idx × Idx, quad t q' ∈ linkedPoset (range t) E →
        (∀ k, Extends (quad t q' k) (quad t q k)) →
          ∀ j, j ∈ e → m ≤ j → ¬ Violates Z j (quad t q') := by
    refine ⟨fun h q' h1 h2 ↦ h _ h1 h2, fun h Q' h1 h2 ↦ ?_⟩
    obtain ⟨q', rfl⟩ := exists_quad ht.sub h1.1
    exact h q' h1 h2
  simpa only [quadFamilies, settle, mem_ofPred_eq, hr] using this

/-- **The ground model of the killing step.** -/
theorem TowerIn.ground (ht : TowerIn N t) (hE : Real N E)
    (hf : ∀ k, ((t k).1 ∩ E).Finite) (hY : NameIn N t Y)
    (hc : Y.Coherent (towerPoset (range t))) {Φ : Set ℕ → Set ℕ}
    (hΦ : ∀ A, Real N A → Real N (Φ A)) (hs : ∀ A, Real N A → ∃ B, Real N B ∧ Φ B =* A) :
    Ground (range t) E Y Φ {A | Real N A} (condFamilies N t) (quadFamilies N t) where
  tower := ht.tower
  trace_finite := by rintro _ ⟨k, rfl⟩; exact hf k
  coherent := hc
  mem := hE
  inter_mem _ hA _ hB := real_inter hA hB
  symmDiff_mem _ hA _ hB := real_symmDiff hA hB
  map_mem := hΦ
  surj := hs
  idle_mem ρ hρ p hp m := by
    obtain ⟨i, rfl⟩ := exists_cond ht.sub hp
    exact ht.real_idle hE (hΦ E hE) (hY.shift hρ) i m
  idleYes_mem ρ hρ p hp m := by
    obtain ⟨i, rfl⟩ := exists_cond ht.sub hp
    exact ht.real_idleYes hE (hΦ E hE) (hY.shift hρ) i m
  follow_mem ρ hρ p hp m k := by
    obtain ⟨i, rfl⟩ := exists_cond ht.sub hp
    have : Real N {j | j ∈ follow (range t) E (Φ E) (Y.shift ρ) (cond t i) m k} :=
      STerm.real (.setOf (ht.follow_def hE (hΦ E hE) (hY.shift hρ) (.const i) (.const m)
        (.const k) (.ofDef (.var 0))))
    exact this
  hit_mem _ hB _ hA k := ht.hit_mem hA hB k
  clash_mem ρ hρ p hp m ρ' hρ' p' hp' m' Δ hΔ A hA k := by
    obtain ⟨i, rfl⟩ := exists_cond ht.sub hp
    obtain ⟨i', rfl⟩ := exists_cond ht.sub hp'
    exact ht.clash_mem (ht.real_follow hE (hΦ E hE) (hY.shift hρ) i m)
      (ht.real_follow hE (hΦ E hE) (hY.shift hρ') i' m') hA hΔ k
  settle_mem ρ hρ m := ht.settle_mem hE (hΦ E hE) (fun k ↦ hY.shift (hρ k)) m

/-- The dense sets which make the quadruple generic are in the ground model. -/
theorem TowerIn.groundQuads (ht : TowerIn N t) (hE : Real N E)
    (hf : ∀ k, ((t k).1 ∩ E).Finite) (hY : NameIn N t Y)
    (hd : ∀ j, ∀ p ∈ towerPoset (range t), ∃ q ∈ towerPoset (range t), Extends q p ∧
      (Y.yes q j ∨ Y.no q j)) :
    GroundQuads (range t) E Y {A | Real N A} (condFamilies N t) (quadFamilies N t) where
  above_mem k := by
    rintro _ ⟨l, rfl⟩
    have h1 := ht.real_dom l
    have hs (i : Idx) : (∀ᶠ n in atTop, n ∈ (t l).1 → n ∈ (cond t i).1) ↔
        ∃ m, ∀ n, m ≤ n → n ∈ (t l).1 → n ∈ (cond t i).1 := eventually_atTop
    have key {f : Idx × Idx × Idx × Idx → Idx}
        (hf : ∀ {q : (ℕ → ZFSet.{u}) → Idx × Idx × Idx × Idx}, Term N q →
          Term N (fun ρ ↦ f (q ρ))) :
        Real N {q | quad t q ∈ linkedPoset (range t) E ∧
          ∃ m, ∀ n, m ≤ n → n ∈ (t l).1 → n ∈ (cond t (f q)).1} :=
      STerm.real (by adef [ht.linked_def hE, ht.mem_dom, hf])
    simp only [← hs] at key
    fin_cases k
    · exact key (f := fun q ↦ q.1) fun h ↦ h.fst
    · exact key (f := fun q ↦ q.2.1) fun h ↦ h.snd.fst
    · exact key (f := fun q ↦ q.2.2.1) fun h ↦ h.snd.snd.fst
    · exact key (f := fun q ↦ q.2.2.2) fun h ↦ h.snd.snd.snd
  decides_mem ρ hρ k j := by
    have hY' := hY.shift hρ
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Idx × Idx × Idx × Idx) (ρ 0)) := .ofDef (.var 0)
    have key {f : Idx × Idx × Idx × Idx → Idx}
        (hf : ∀ {q : (ℕ → ZFSet.{u}) → Idx × Idx × Idx × Idx}, Term N q →
          Term N (fun ρ ↦ f (q ρ))) :
        Real N {q | quad t q ∈ linkedPoset (range t) E ∧
          ((Y.shift ρ).yes (cond t (f q)) j ∨ (Y.shift ρ).no (cond t (f q)) j)} :=
      STerm.real (.setOf (.and (ht.linked_def hE hv)
        (.or (hY'.yes_def (hf hv) (.const j)) (hY'.no_def (hf hv) (.const j)))))
    fin_cases k
    · exact key (f := fun q ↦ q.1) fun h ↦ h.fst
    · exact key (f := fun q ↦ q.2.1) fun h ↦ h.snd.fst
    · exact key (f := fun q ↦ q.2.2.1) fun h ↦ h.snd.snd.fst
    · exact key (f := fun q ↦ q.2.2.2) fun h ↦ h.snd.snd.snd
  firstIn_mem D hD := by
    obtain ⟨hDs, hD⟩ := hD
    have : Real N {q : Idx × Idx × Idx × Idx | quad t q ∈ linkedPoset (range t) E ∧
        ∃ i, i ∈ {i | cond t i ∈ D} ∧ Extends (cond t q.1) (cond t i)} :=
      have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Idx × Idx × Idx × Idx) (ρ 0)) :=
        .ofDef (.var 0)
      have hi : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de Idx (ρ 0)) := .ofDef (.var 0)
      STerm.real (.setOf (.and (ht.linked_def hE hv)
        (ex_coded (.and (Term.mem hi (.const hD)) (ht.extends hv.shift.fst hi)))))
    change Real N _
    convert this using 1
    ext q
    refine and_congr_right fun _ ↦ ⟨fun ⟨p, hp, h⟩ ↦ ?_, fun ⟨i, hi, h⟩ ↦ ⟨_, hi, h⟩⟩
    obtain ⟨i, rfl⟩ := exists_cond ht.sub (hDs hp)
    exact ⟨i, hp, h⟩
  shift_mem Δ hΔ hΔE D hD := by
    have hfin : ∀ s ∈ range t, (s.1 ∩ E).Finite := by rintro _ ⟨k, rfl⟩; exact hf k
    have hv : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (Idx × Idx × Idx × Idx) (ρ 0)) := .ofDef (.var 0)
    have : Real N {q : Idx × Idx × Idx × Idx | quad t q ∈ linkedPoset (range t) E ∧
        ∃ q' : Idx × Idx × Idx × Idx, q' ∈ {q | quad t q ∈ D} ∧
          quad t q' = shiftQuad Δ (quad t q)} :=
      STerm.real (.setOf (.and (ht.linked_def hE hv) (ex_coded (.and (Term.mem hv (.const hD))
        (ht.shiftQuad_def hΔ hv.shift hv)))))
    change Real N _
    convert this using 1
    ext q
    refine and_congr_right fun hq ↦ ⟨fun h ↦ ?_, fun ⟨q', h1, h2⟩ ↦ h2 ▸ h1⟩
    obtain ⟨q', hq'⟩ := exists_quad ht.sub (shiftQuad_mem hΔE hfin hq).1
    exact ⟨q', show quad t q' ∈ D from hq' ▸ h, hq'⟩
  dense := hd

end Stage

end TopologyByExample.TrivialAutomorphisms
