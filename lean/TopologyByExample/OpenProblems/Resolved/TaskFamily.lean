/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
import TopologyByExample.Spaces.MADPsiSpace

/-!
# A family of sets of natural numbers which spoils the partial shifts

We construct a family `E a` of sets of natural numbers, together with all singletons, in continuum
many steps. A task consists of a sequence `n i` of natural numbers and a sequence `W i` of disjoint
sets which miss all `n i`, where every set `W i` is determined by finitely many members of the
family. For every task there is a set `B` of indices such that the union of the sets `W i`, `i ∈ B`,
belongs to the family, but finitely many members of the family never separate the points `n i`,
`i ∈ B`, from the other points `n i`. In each step the set `B` is chosen from an almost disjoint
family of cardinality continuum.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.FewOperators

/-- Choices by transfinite recursion. -/
private theorem exists_of_step {I α : Type} [LinearOrder I] [WellFoundedLT I] [Inhabited α]
    (P : (I → α) → I → Prop)
    (hloc : ∀ D D' a, (∀ b ≤ a, D b = D' b) → P D a → P D' a)
    (hstep : ∀ D a, (∀ b < a, P D b) → ∃ d, P (update D a d) a) : ∃ D, ∀ a, P D a := by
  classical
  let D0 (a : I) (r : ∀ b, b < a → α) (b : I) : α := if h : b < a then r b h else default
  let F (a : I) (r : ∀ b, b < a → α) : α :=
    if h : ∃ d, P (update (D0 a r) a d) a then h.choose else default
  let D : I → α := (wellFounded_lt (α := I)).fix F
  have hD (a : I) : D a = F a fun b _ ↦ D b := (wellFounded_lt (α := I)).fix_eq F a
  refine ⟨D, fun a ↦ ?_⟩
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    obtain ⟨d, hd⟩ := hstep D a ih
    have h0 (d : α) : ∀ b ≤ a, update D a d b = update (D0 a fun b _ ↦ D b) a d b := by
      intro b hb
      rcases hb.eq_or_lt with rfl | hb
      · simp
      · rw [update_of_ne hb.ne, update_of_ne hb.ne]
        simp [D0, hb]
    have h1 : ∃ d, P (update (D0 a fun b _ ↦ D b) a d) a := ⟨d, hloc _ _ a (h0 d) hd⟩
    have h2 : D a = h1.choose := by
      rw [hD]
      exact dite_eq_left h1
    refine hloc _ _ a (fun b hb ↦ ?_) h1.choose_spec
    rw [← h0 _ b hb, ← h2, update_eq_self]

/-- The steps of the construction. -/
abbrev Step : Type := (𝔠 : Cardinal.{0}).ord.ToType

private theorem mk_step : #Step = 𝔠 := mk_ord_toType _

private abbrev Task : Type := (ℕ → ℕ) × (ℕ → Set ℕ)

private theorem mk_task : #Task = 𝔠 := by
  have h1 : #(ℕ → Set ℕ) = 𝔠 := by
    rw [mk_arrow, lift_uzero, lift_uzero, mk_set, mk_nat, two_power_aleph0,
      continuum_power_aleph0]
  have h2 : #(ℕ → ℕ) = 𝔠 := by
    rw [mk_arrow, lift_uzero, mk_nat, aleph0_power_aleph0]
  rw [mk_prod, lift_uzero, lift_uzero, h1, h2, continuum_mul_self]

private theorem mk_Iic_step (a : Step) : #(Iic a) < 𝔠 := by
  have h := mk_Iic_lt a (by simp) (by rw [mk_step]; exact aleph0_le_continuum)
  rwa [mk_step] at h

/-- Every task is considered after every step. -/
private theorem exists_tasks : ∃ τ : Step → Task, ∀ t a, ∃ b, a < b ∧ τ b = t := by
  obtain ⟨e⟩ : Nonempty (Step ≃ Step × Task) := Cardinal.eq.1 (by
    rw [mk_prod, lift_uzero, lift_uzero, mk_step, mk_task, continuum_mul_self])
  refine ⟨fun a ↦ (e a).2, fun t a ↦ ?_⟩
  by_contra! h
  have h1 (b : Step) : e.symm (b, t) ∈ Iic a := by
    by_contra h2
    exact h _ (not_le.1 h2) (by rw [e.apply_symm_apply])
  have h2 : #Step ≤ #(Iic a) := mk_le_of_injective (f := fun b ↦ ⟨e.symm (b, t), h1 b⟩) fun b b' h ↦
    (Prod.ext_iff.1 (e.symm.injective (congrArg Subtype.val h))).1
  rw [mk_step] at h2
  exact (mk_Iic_step a).not_ge h2

private theorem exists_bound (g : ℕ → Step) : ∃ a, ∀ i, g i < a := by
  by_contra! h
  have h1 : IsCofinal (range g) := fun a ↦ by
    obtain ⟨i, hi⟩ := h a
    exact ⟨_, ⟨i, rfl⟩, hi⟩
  have h2 : Order.cof Step ≤ ℵ₀ := (Order.cof_le h1).trans (countable_range g).le_aleph0
  rw [Ordinal.cof_toType] at h2
  have h3 : ℵ₀ < (2 ^ ℵ₀ : Cardinal.{0}).ord.cof := lt_cof_ord_power le_rfl (by simp)
  rw [two_power_aleph0] at h3
  exact h3.not_ge h2

/-- The members of the family: singletons and the sets which are added in the steps. -/
@[expose] def col (E : Step → Set ℕ) : ℕ ⊕ Step → Set ℕ := Sum.elim (fun k ↦ {k}) E

/-- Finitely many members of the family do not separate two numbers. -/
@[expose] def Agree (E : Step → Set ℕ) (S : Finset (ℕ ⊕ Step)) (p q : ℕ) : Prop :=
  ∀ s ∈ S, p ∈ col E s ↔ q ∈ col E s

private def Below (S : Finset (ℕ ⊕ Step)) (a : Step) : Prop := ∀ b, .inr b ∈ S → b < a

private theorem Agree.congr {E E' : Step → Set ℕ} {a : Step} (h : ∀ b < a, E b = E' b)
    {S : Finset (ℕ ⊕ Step)} (hS : Below S a) {p q : ℕ} (hp : Agree E S p q) : Agree E' S p q := by
  rintro (k | b) hs
  · exact hp _ hs
  · have h1 := hp _ hs
    change p ∈ E b ↔ q ∈ E b at h1
    change p ∈ E' b ↔ q ∈ E' b
    rwa [← h b (hS b hs)]

private def Act (τ : Step → Task) (E : Step → Set ℕ) (a : Step) : Prop :=
  (∀ i j, (τ a).1 i ∉ (τ a).2 j) ∧ Pairwise (Disjoint on (τ a).2) ∧
    ∀ i, ∃ S, Below S a ∧ ∀ p q, Agree E S p q → p ∈ (τ a).2 i → q ∈ (τ a).2 i

private theorem Act.congr {τ : Step → Task} {E E' : Step → Set ℕ} {a : Step}
    (h : ∀ b < a, E b = E' b) (hA : Act τ E a) : Act τ E' a := by
  refine ⟨hA.1, hA.2.1, fun i ↦ ?_⟩
  obtain ⟨S, hS, h1⟩ := hA.2.2 i
  exact ⟨S, hS, fun p q hpq ↦ h1 p q (hpq.congr (fun b hb ↦ (h b hb).symm) hS)⟩

/-- The requirements for the step `a`. A choice consists of a set of indices and the new set. -/
private def Ok (τ : Step → Task) (D : Step → Set ℕ × Set ℕ) (a : Step) : Prop :=
  (Act τ (fun b ↦ (D b).2) a → (D a).2 = ⋃ i ∈ (D a).1, (τ a).2 i) ∧
    ∀ b ≤ a, Act τ (fun b ↦ (D b).2) b → ∀ S : Finset (ℕ ⊕ Step), (∀ c, .inr c ∈ S → c ≤ a) →
      ∃ i ∈ (D b).1, ∃ j ∉ (D b).1, Agree (fun b ↦ (D b).2) S ((τ b).1 i) ((τ b).1 j)

private theorem Ok.congr {τ : Step → Task} {D D' : Step → Set ℕ × Set ℕ} {a : Step}
    (h : ∀ b ≤ a, D b = D' b) (hD : Ok τ D a) : Ok τ D' a := by
  have h' (b : Step) (hb : b ≤ a) : (D b).2 = (D' b).2 := by rw [h b hb]
  constructor
  · intro h1
    have h2 := hD.1 (h1.congr fun b hb ↦ (h' b hb.le).symm)
    rwa [h a le_rfl] at h2
  · intro b hb h1 S hS
    obtain ⟨i, hi, j, hj, h2⟩ := hD.2 b hb
      (h1.congr fun c hc ↦ (h' c (hc.le.trans hb)).symm) S hS
    rw [h b hb] at hi hj
    refine ⟨i, hi, j, hj, ?_⟩
    rintro (k | c) hs
    · exact h2 _ hs
    · have h3 := h2 _ hs
      change _ ∈ (D c).2 ↔ _ ∈ (D c).2 at h3
      change _ ∈ (D' c).2 ↔ _ ∈ (D' c).2
      rwa [← h' c (hS c hs)]

/-- The old promises at a new step. -/
private theorem old_promise {τ : Step → Task} {D : Step → Set ℕ × Set ℕ} {a : Step}
    (hD : ∀ b < a, Ok τ D b) {b : Step} (hb : b < a) (hA : Act τ (fun b ↦ (D b).2) b)
    {S : Finset (ℕ ⊕ Step)} (hS : Below S a) :
    ∃ i ∈ (D b).1, ∃ j ∉ (D b).1, Agree (fun b ↦ (D b).2) S ((τ b).1 i) ((τ b).1 j) := by
  classical
  let T : Finset Step := insert b S.toRight
  have hT : T.Nonempty := ⟨b, Finset.mem_insert_self _ _⟩
  have h1 : T.max' hT < a := by
    rcases Finset.mem_insert.1 (T.max'_mem hT) with h | h
    · rwa [h]
    · exact hS _ (Finset.mem_toRight.1 h)
  exact (hD _ h1).2 b (T.le_max' _ (Finset.mem_insert_self _ _)) hA S fun c hc ↦
    T.le_max' _ (Finset.mem_insert_of_mem (Finset.mem_toRight.2 hc))

/-- The combinatorial core: two candidates with the same defect. -/
private theorem no_defect {τ : Step → Task} {D : Step → Set ℕ × Set ℕ} {a : Step}
    (hD : ∀ b < a, Ok τ D b) (hA : Act τ (fun b ↦ (D b).2) a) {X Y : Set ℕ} (hXY : (X ∩ Y).Finite)
    (hne : ∃ i ∈ X, i ∉ Y) {b : Step} (hb : b ≤ a) (hAb : Act τ (fun b ↦ (D b).2) b)
    {S : Finset (ℕ ⊕ Step)} (hS : ∀ c, .inr c ∈ S → c ≤ a) {T : Set (Set (ℕ ⊕ Step))}
    (h : ∀ Z ∈ ({X, Y} : Set (Set ℕ)),
      let D' := update D a (Z, ⋃ i ∈ Z, (τ a).2 i)
      ∀ i, {s | s ∈ S ∧ (τ b).1 i ∈ col (fun b ↦ (D' b).2) s} ∈ T ↔ i ∈ (D' b).1) : False := by
  classical
  have hX := h X (.inl rfl)
  have hY := h Y (.inr rfl)
  have hcol (Z : Set ℕ) (p : ℕ) : {s | s ∈ S ∧ p ∈ col (fun b ↦ (update D a
      (Z, ⋃ i ∈ Z, (τ a).2 i) b).2) s} = {s | s ∈ S ∧ s ≠ .inr a ∧ p ∈ col (fun b ↦ (D b).2) s} ∪
        {s | s ∈ S ∧ s = .inr a ∧ ∃ i ∈ Z, p ∈ (τ a).2 i} := by
    ext s
    by_cases hs : s = .inr a
    · subst hs
      simp [col]
    · rcases s with k | c
      · simp [col]
      · have hc : c ≠ a := fun h ↦ hs (by rw [h])
        simp [col, hc]
  rcases hb.eq_or_lt with rfl | hb
  · obtain ⟨i, hi, hi'⟩ := hne
    have h1 (Z : Set ℕ) : ¬ ∃ j ∈ Z, (τ b).1 i ∈ (τ b).2 j := fun ⟨j, _, hj⟩ ↦ hA.1 i j hj
    have h2 := (hX i).2 (by simpa using hi)
    have h3 := mt (hY i).1 (by simpa using hi')
    rw [hcol] at h2 h3
    simp only [h1, and_false] at h2 h3
    exact h3 h2
  · simp only [update_of_ne hb.ne] at hX hY
    choose R hR hR' using hA.2.2
    let S' : Finset (ℕ ⊕ Step) := S.erase (.inr a) ∪ hXY.toFinset.biUnion R
    have hS' : Below S' a := by
      intro c hc
      rcases Finset.mem_union.1 hc with hc | hc
      · have h1 := Finset.mem_erase.1 hc
        exact (hS c h1.2).lt_of_ne fun h ↦ h1.1 (by rw [h])
      · obtain ⟨i, -, hi⟩ := Finset.mem_biUnion.1 hc
        exact hR i c hi
    obtain ⟨i, hi, j, hj, hij⟩ := old_promise hD hb hAb hS'
    let F (Z : Set ℕ) (u : ℕ) : Set (ℕ ⊕ Step) :=
      {s | s ∈ S ∧ s ≠ .inr a ∧ u ∈ col (fun b ↦ (D b).2) s} ∪
        {s | s ∈ S ∧ s = .inr a ∧ ∃ i ∈ Z, u ∈ (τ a).2 i}
    have hXp : F X ((τ b).1 i) ∈ T :=
      (congrArg (· ∈ T) (hcol X _)).mp ((hX i).2 hi)
    have hXq : F X ((τ b).1 j) ∉ T :=
      (congrArg (· ∉ T) (hcol X _)).mp (mt (hX j).1 hj)
    have hYp : F Y ((τ b).1 i) ∈ T :=
      (congrArg (· ∈ T) (hcol Y _)).mp ((hY i).2 hi)
    have hYq : F Y ((τ b).1 j) ∉ T :=
      (congrArg (· ∉ T) (hcol Y _)).mp (mt (hY j).1 hj)
    generalize (τ b).1 i = p at hij hXp hYp
    generalize (τ b).1 j = q at hij hXq hYq
    have h0 : {s | s ∈ S ∧ s ≠ .inr a ∧ p ∈ col (fun b ↦ (D b).2) s} =
        {s | s ∈ S ∧ s ≠ .inr a ∧ q ∈ col (fun b ↦ (D b).2) s} := by
      ext s
      refine and_congr_right fun h1 ↦ and_congr_right fun h2 ↦ ?_
      exact hij s (Finset.mem_union_left _ (Finset.mem_erase.2 ⟨h2, h1⟩))
    have hW {u v : ℕ} (huv : ∀ k ∈ X ∩ Y, u ∈ (τ a).2 k → v ∈ (τ a).2 k)
        (hu : ∃ k ∈ X, u ∈ (τ a).2 k) (hu' : ∃ k ∈ Y, u ∈ (τ a).2 k) :
        ∃ k ∈ X, v ∈ (τ a).2 k := by
      obtain ⟨k, hk, hk'⟩ := hu
      obtain ⟨l, hl, hl'⟩ := hu'
      have h1 : k = l := by
        by_contra h
        exact disjoint_left.1 (hA.2.1 h) hk' hl'
      exact ⟨k, hk, huv k ⟨hk, h1 ▸ hl⟩ hk'⟩
    have hpq : ∀ k ∈ X ∩ Y, p ∈ (τ a).2 k → q ∈ (τ a).2 k := fun k hk ↦ hR' k p q fun s hs ↦
      hij s (Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨k, hXY.mem_toFinset.2 hk, hs⟩))
    have hqp : ∀ k ∈ X ∩ Y, q ∈ (τ a).2 k → p ∈ (τ a).2 k := fun k hk ↦ hR' k q p fun s hs ↦
      (hij s (Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨k, hXY.mem_toFinset.2 hk, hs⟩))).symm
    by_cases h1 : ∃ k ∈ X, p ∈ (τ a).2 k <;> by_cases h2 : ∃ k ∈ X, q ∈ (τ a).2 k <;>
      by_cases h3 : ∃ k ∈ Y, p ∈ (τ a).2 k <;> by_cases h4 : ∃ k ∈ Y, q ∈ (τ a).2 k <;>
      first
      | exact h2 (hW hpq h1 h3)
      | exact h1 (hW hqp h2 h4)
      | (simp only [F, h0, h1, h2, h3, h4, and_true, and_false] at hXp hXq hYp hYq
         first
         | exact hXq hXp
         | exact hYq hYp
         | exact hXq hYp)

private theorem exists_step {τ : Step → Task} {D : Step → Set ℕ × Set ℕ} {a : Step}
    (hD : ∀ b < a, Ok τ D b) : ∃ d, Ok τ (update D a d) a := by
  classical
  have hE (d : Set ℕ × Set ℕ) (b : Step) (hb : b < a) : (update D a d b).2 = (D b).2 := by
    rw [update_of_ne hb.ne]
  have hAct (d : Set ℕ × Set ℕ) {b : Step} (hb : b ≤ a)
      (h : Act τ (fun b ↦ (update D a d b).2) b) : Act τ (fun b ↦ (D b).2) b :=
    h.congr fun c hc ↦ hE d c (hc.trans_le hb)
  by_cases hA : Act τ (fun b ↦ (D b).2) a
  swap
  · refine ⟨(∅, ∅), fun h ↦ absurd (hAct _ le_rfl h) hA, fun b hb h S hS ↦ ?_⟩
    have h1 := hAct _ hb h
    have hb' : b < a := hb.lt_of_ne fun h2 ↦ hA (h2 ▸ h1)
    obtain ⟨i, hi, j, hj, hij⟩ := old_promise hD hb' h1 (S := S.erase (.inr a)) fun c hc ↦ by
      have h1 := Finset.mem_erase.1 hc
      exact (hS c h1.2).lt_of_ne fun h ↦ h1.1 (by rw [h])
    rw [update_of_ne hb'.ne]
    refine ⟨i, hi, j, hj, fun s hs ↦ ?_⟩
    by_cases h2 : s = .inr a
    · subst h2
      simp [col]
    · have h3 := hij s (Finset.mem_erase.2 ⟨h2, hs⟩)
      rcases s with k | c
      · exact h3
      · have hc : c ≠ a := fun h ↦ h2 (by rw [h])
        change _ ∈ (update D a _ c).2 ↔ _ ∈ (update D a _ c).2
        rwa [update_of_ne hc]
  by_contra! hbad
  let Z : Type := {s : ℕ ⊕ Step // ∀ c, s = .inr c → c ≤ a}
  have hZ : #Z < 𝔠 := by
    have h1 : #Z ≤ #(ℕ ⊕ Iic a) := by
      refine mk_le_of_injective (f := fun s ↦ match h : s.val with
        | .inl k => .inl k
        | .inr c => .inr ⟨c, s.property c h⟩) ?_
      rintro ⟨k | c, h⟩ ⟨k' | c', h'⟩ he <;> simp_all
    refine h1.trans_lt ?_
    rw [mk_sum, lift_uzero, lift_uzero, mk_nat]
    exact add_lt_of_lt aleph0_le_continuum aleph0_lt_continuum (mk_Iic_step a)
  have : Infinite Z := Infinite.of_injective (fun k : ℕ ↦ (⟨.inl k, by simp⟩ : Z)) fun k l h ↦
    Sum.inl_injective (congrArg Subtype.val h)
  let Rs : Type := Iic a × Finset Z × Finset (Finset Z)
  have hRs : #Rs < 𝔠 := by
    simp only [Rs, mk_prod, lift_uzero, mk_finset_of_infinite]
    exact mul_lt_of_lt aleph0_le_continuum (mk_Iic_step a)
      (mul_lt_of_lt aleph0_le_continuum hZ hZ)
  have hreason (x : ℕ → Bool) : ∃ r : Rs, Act τ (fun b ↦ (D b).2) r.1 ∧
      let X := (Ellentuck.branch x).val
      let D' := update D a (X, ⋃ i ∈ X, (τ a).2 i)
      ∀ i, {s | s ∈ r.2.1.map (Embedding.subtype _) ∧
        (τ r.1).1 i ∈ col (fun b ↦ (D' b).2) s} ∈
          (fun T : Finset Z ↦ (Subtype.val '' (T : Set Z) : Set (ℕ ⊕ Step))) ''
            (r.2.2 : Set (Finset Z)) ↔ i ∈ (D' r.1).1 := by
    set X := (Ellentuck.branch x).val with hX
    set D' := update D a (X, ⋃ i ∈ X, (τ a).2 i) with hD'
    have h1 := hbad (X, ⋃ i ∈ X, (τ a).2 i)
    rw [← hD', Ok, not_and] at h1
    have h2 := h1 fun _ ↦ by simp [hD']
    push Not at h2
    obtain ⟨b, hb, hAb, S, hS, h3⟩ := h2
    let S' : Finset Z := S.subtype _
    have hS' : S'.map (Embedding.subtype _) = S := Finset.subtype_map_of_mem fun s hs c hc ↦
      hS c (hc ▸ hs)
    let pat (i : ℕ) : Finset Z := S'.filter fun s ↦ (τ b).1 i ∈ col (fun b ↦ (D' b).2) s
    have hpat (i : ℕ) : (Subtype.val '' (pat i : Set Z) : Set (ℕ ⊕ Step)) =
        {s | s ∈ S ∧ (τ b).1 i ∈ col (fun b ↦ (D' b).2) s} := by
      ext s
      constructor
      · rintro ⟨z, hz, rfl⟩
        have h4 := Finset.mem_filter.1 hz
        exact ⟨Finset.mem_subtype.1 h4.1, h4.2⟩
      · rintro ⟨hs, hs'⟩
        exact ⟨⟨s, fun c hc ↦ hS c (hc ▸ hs)⟩, Finset.mem_filter.2 ⟨Finset.mem_subtype.2 hs, hs'⟩,
          rfl⟩
    refine ⟨⟨⟨b, hb⟩, S', S'.powerset.filter fun T ↦ ∃ i ∈ (D' b).1, pat i = T⟩,
      hAct _ hb hAb, fun i ↦ ?_⟩
    simp only [hS']
    rw [← hpat]
    constructor
    · rintro ⟨T, hT, hT'⟩
      obtain ⟨j, hj, rfl⟩ := (Finset.mem_filter.1 hT).2
      by_contra hi
      refine h3 j hj i hi fun s hs ↦ ?_
      have h4 : s ∈ (Subtype.val '' (pat j : Set Z) : Set (ℕ ⊕ Step)) ↔
        s ∈ (Subtype.val '' (pat i : Set Z) : Set (ℕ ⊕ Step)) := by rw [← hT']
      rw [hpat, hpat] at h4
      simpa [hs] using h4
    · exact fun hi ↦ ⟨pat i, Finset.mem_filter.2 ⟨Finset.mem_powerset.2 (Finset.filter_subset _ _),
        i, hi, rfl⟩, rfl⟩
  choose r hr hr' using hreason
  have hninj : ¬ Injective r := fun h ↦ by
    have h1 := (mk_le_of_injective h).trans_lt hRs
    rw [mk_arrow, lift_uzero, lift_uzero, mk_bool, mk_nat, two_power_aleph0] at h1
    exact lt_irrefl _ h1
  obtain ⟨x, y, hxy, hne⟩ := not_injective_iff.1 hninj
  have hfin := Ellentuck.finite_inter_branch hne
  have hi : ∃ i ∈ (Ellentuck.branch x).val, i ∉ (Ellentuck.branch y).val := by
    by_contra! h
    exact (Ellentuck.branch x).property (hfin.subset fun i hi ↦ ⟨hi, h i hi⟩)
  refine no_defect hD hA hfin hi (r x).1.property (hr x) (S := (r x).2.1.map (Embedding.subtype _))
    (fun c hc ↦ ?_) (T := (fun T : Finset Z ↦ (Subtype.val '' (T : Set Z) : Set (ℕ ⊕ Step))) ''
      ((r x).2.2 : Set (Finset Z))) ?_
  · obtain ⟨z, -, hz⟩ := Finset.mem_map.1 hc
    exact z.property c hz
  · rintro _ (rfl | rfl)
    · exact hr' x
    · rw [hxy]
      exact hr' y

/-- The family of sets. -/
theorem exists_family : ∃ E : Step → Set ℕ, ∀ (n : ℕ → ℕ) (W : ℕ → Set ℕ), (∀ i j, n i ∉ W j) →
    Pairwise (Disjoint on W) → (∀ i, ∃ S, ∀ p q, Agree E S p q → p ∈ W i → q ∈ W i) →
    ∃ (B : Set ℕ) (a : Step), E a = ⋃ i ∈ B, W i ∧
      ∀ S, ∃ i ∈ B, ∃ j ∉ B, Agree E S (n i) (n j) := by
  classical
  obtain ⟨τ, hτ⟩ := exists_tasks
  obtain ⟨D, hD⟩ := exists_of_step (Ok τ) (fun D D' a ↦ Ok.congr) fun D a ↦ exists_step
  refine ⟨fun a ↦ (D a).2, fun n W h1 h2 h3 ↦ ?_⟩
  choose S hS using h3
  have : Nonempty Step := mk_ne_zero_iff.1 (by rw [mk_step]; exact continuum_ne_zero)
  have hb (S : Finset (ℕ ⊕ Step)) : ∃ a, ∀ c, .inr c ∈ S → c ≤ a := by
    obtain ⟨a, ha⟩ := S.toRight.finite_toSet.bddAbove
    exact ⟨a, fun c hc ↦ ha (Finset.mem_coe.2 (Finset.mem_toRight.2 hc))⟩
  choose g hg using hb
  obtain ⟨a₀, ha₀⟩ := exists_bound fun i ↦ g (S i)
  obtain ⟨a, ha, hτa⟩ := hτ (n, W) a₀
  have hA : Act τ (fun b ↦ (D b).2) a := by
    rw [Act, hτa]
    exact ⟨h1, h2, fun i ↦ ⟨S i, fun c hc ↦ ((hg _ c hc).trans_lt (ha₀ i)).trans ha, hS i⟩⟩
  refine ⟨(D a).1, a, ?_, fun R ↦ ?_⟩
  · have h4 := (hD a).1 hA
    rwa [hτa] at h4
  · have h4 := (hD (max a (g R))).2 a (le_max_left _ _) hA R fun c hc ↦
      (hg R c hc).trans (le_max_right _ _)
    rwa [hτa] at h4

end TopologyByExample.OpenProblems.Resolved.FewOperators

end
