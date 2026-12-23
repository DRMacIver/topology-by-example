/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsTowers

/-!
# Names of reals which respect intersections and unions

We consider names of sets of natural numbers for the poset of a tower, and four sets `X₀`, `X₁`,
`X₂`, `X₃` which code the tower, such that `X₂` is the intersection and `X₃` the union of `X₀` and
`X₁` on a set `E` whose traces on the members of the tower are finite. If the values of four names
at these sets satisfy the same relations modulo finite sets, and this is decided by a condition,
then almost every number `j` is of one of two kinds. Either the membership of `j` in the value of
the first name does not change under finite changes of `X₀` outside the domain of some condition,
or it is equivalent to the membership of a point of `E` in `X₀`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial

/-- A name of a set of natural numbers for a poset of partial functions: the relations "`p` forces
`j` into the set" and "`p` forces `j` out of the set". -/
structure Name where
  /-- The condition forces the number into the set. -/
  yes : Cond → ℕ → Prop
  /-- The condition forces the number out of the set. -/
  no : Cond → ℕ → Prop

namespace Name

/-- The decisions of the name `Y` are monotone and consistent on the set `P` of conditions. -/
structure Coherent (Y : Name) (P : Set Cond) : Prop where
  /-- Extensions keep positive decisions. -/
  yes_mono : ∀ p ∈ P, ∀ q ∈ P, Extends q p → ∀ j, Y.yes p j → Y.yes q j
  /-- Extensions keep negative decisions. -/
  no_mono : ∀ p ∈ P, ∀ q ∈ P, Extends q p → ∀ j, Y.no p j → Y.no q j
  /-- No condition decides in both ways. -/
  consistent : ∀ p ∈ P, ∀ j, Y.yes p j → ¬ Y.no p j

/-- The value of the name at the set `X`. -/
@[expose] def val (Y : Name) (P : Set Cond) (X : Set ℕ) : Set ℕ :=
  {j | ∃ p ∈ P, Fits p X ∧ Y.yes p j}

/-- Every number is decided by a condition which is part of `X`. -/
@[expose] def Decided (Y : Name) (P : Set Cond) (X : Set ℕ) : Prop :=
  ∀ j, ∃ p ∈ P, Fits p X ∧ (Y.yes p j ∨ Y.no p j)

/-- The name whose value at `X` is the value of `Y` at the symmetric difference of `X` and `ρ`. -/
@[expose] def shift (Y : Name) (ρ : Set ℕ) : Name where
  yes p := Y.yes (p.1, symmDiff p.2 (ρ ∩ p.1))
  no p := Y.no (p.1, symmDiff p.2 (ρ ∩ p.1))

end Name

variable {T : Set Cond} {E : Set ℕ}

private theorem symmDiff_cond_cancel (p : Cond) (ρ : Set ℕ) :
    ((p.1, symmDiff (symmDiff p.2 (ρ ∩ p.1)) (ρ ∩ p.1)) : Cond) = p := by
  rw [symmDiff_symmDiff_cancel_right]

theorem symmDiff_mem_towerPoset {p : Cond} (hp : p ∈ towerPoset T) {ρ : Set ℕ}
    (hρ : ρ.Finite) : ((p.1, symmDiff p.2 (ρ ∩ p.1)) : Cond) ∈ towerPoset T := by
  obtain ⟨h, t, ht, h1, h2⟩ := hp
  refine ⟨fun n hn ↦ ?_, t, ht, h1, ?_⟩
  · rcases mem_symmDiff.mp hn with hn | hn
    exacts [h hn.1, hn.1.2]
  · have h3 : ∀ᶠ n in atTop, n ∉ ρ := by
      rw [← Nat.cofinite_eq_atTop]
      exact hρ.eventually_cofinite_notMem
    filter_upwards [h2, h3] with n h2 h3 h4
    rw [← h2 h4, mem_symmDiff]
    simp only [mem_inter_iff, h3, false_and, not_false_eq_true, and_true, or_false]

theorem fits_symmDiff {p : Cond} {X ρ : Set ℕ} (h : Fits p X) :
    Fits (p.1, symmDiff p.2 (ρ ∩ p.1)) (symmDiff X ρ) := fun n hn ↦ by
  have hn' : n ∈ p.1 := hn
  simp only [mem_symmDiff, mem_inter_iff, h n hn', hn', and_true]

theorem extends_symmDiff {p q : Cond} (ρ : Set ℕ) (h : Extends q p) :
    Extends (q.1, symmDiff q.2 (ρ ∩ q.1)) (p.1, symmDiff p.2 (ρ ∩ p.1)) :=
  ⟨h.1, fun n hn ↦ by
    have hn' : n ∈ p.1 := hn
    simp only [mem_symmDiff, mem_inter_iff, h.2 n hn', hn', h.1 hn', and_true]⟩

namespace Name

variable {Y : Name} {ρ : Set ℕ}

theorem Coherent.shift (h : Y.Coherent (towerPoset T)) (hρ : ρ.Finite) :
    (Y.shift ρ).Coherent (towerPoset T) where
  yes_mono _ hp _ hq hqp := h.yes_mono _ (symmDiff_mem_towerPoset hp hρ) _
    (symmDiff_mem_towerPoset hq hρ) (extends_symmDiff ρ hqp)
  no_mono _ hp _ hq hqp := h.no_mono _ (symmDiff_mem_towerPoset hp hρ) _
    (symmDiff_mem_towerPoset hq hρ) (extends_symmDiff ρ hqp)
  consistent _ hp := h.consistent _ (symmDiff_mem_towerPoset hp hρ)

theorem val_shift (hρ : ρ.Finite) (X : Set ℕ) :
    (Y.shift ρ).val (towerPoset T) X = Y.val (towerPoset T) (symmDiff X ρ) := by
  ext j
  constructor
  · rintro ⟨p, hp, h1, h2⟩
    exact ⟨_, symmDiff_mem_towerPoset hp hρ, fits_symmDiff h1, h2⟩
  · rintro ⟨p, hp, h1, h2⟩
    refine ⟨_, symmDiff_mem_towerPoset hp hρ, ?_, ?_⟩
    · simpa only [symmDiff_symmDiff_cancel_right] using fits_symmDiff (ρ := ρ) h1
    · rw [← symmDiff_cond_cancel p ρ] at h2
      exact h2

theorem Decided.shift (hρ : ρ.Finite) {X : Set ℕ}
    (h : Y.Decided (towerPoset T) (symmDiff X ρ)) : (Y.shift ρ).Decided (towerPoset T) X :=
  fun j ↦ by
  obtain ⟨p, hp, h1, h2⟩ := h j
  refine ⟨_, symmDiff_mem_towerPoset hp hρ, ?_, ?_⟩
  · simpa only [symmDiff_symmDiff_cancel_right] using fits_symmDiff (ρ := ρ) h1
  · rw [← symmDiff_cond_cancel p ρ] at h2
    exact h2

end Name

/-! ### Four linked sets -/

/-- On the set `E`, the third set is the intersection and the fourth the union of the first two. -/
@[expose] def Linked (E : Set ℕ) (X : Fin 4 → Set ℕ) : Prop :=
  X 2 ∩ E = X 0 ∩ X 1 ∩ E ∧ X 3 ∩ E = (X 0 ∪ X 1) ∩ E

/-- The poset which adds four linked sets coding the tower `T`: quadruples of conditions whose
domains have the same finite trace on `E` and which are extended by some linked sets. -/
@[expose] def linkedPoset (T : Set Cond) (E : Set ℕ) : Set (Fin 4 → Cond) :=
  {Q | (∀ k, Q k ∈ towerPoset T) ∧ (∀ k, (Q k).1 ∩ E = (Q 0).1 ∩ E) ∧
    ∃ X, Linked E X ∧ ∀ k, Fits (Q k) (X k)}

/-- The quadruple `Q` of conditions forces that the values of the four names at `j` violate the
relations between an intersection and a union. -/
@[expose] def Violates (Y : Fin 4 → Name) (j : ℕ) (Q : Fin 4 → Cond) : Prop :=
  ((Y 0).yes (Q 0) j ∧ (Y 1).yes (Q 1) j ∧ (Y 2).no (Q 2) j) ∨
  ((Y 0).no (Q 0) j ∧ (Y 2).yes (Q 2) j) ∨ ((Y 1).no (Q 1) j ∧ (Y 2).yes (Q 2) j) ∨
  ((Y 0).no (Q 0) j ∧ (Y 1).no (Q 1) j ∧ (Y 3).yes (Q 3) j) ∨
  ((Y 0).yes (Q 0) j ∧ (Y 3).no (Q 3) j) ∨ ((Y 1).yes (Q 1) j ∧ (Y 3).no (Q 3) j)

/-- No extension of `Q` forces a violation at a member of `e` from `m` on. -/
@[expose] def Respects (T : Set Cond) (E e : Set ℕ) (Y : Fin 4 → Name) (m : ℕ)
    (Q : Fin 4 → Cond) : Prop :=
  ∀ Q' ∈ linkedPoset T E, (∀ k, Extends (Q' k) (Q k)) → ∀ j ∈ e, m ≤ j → ¬ Violates Y j Q'

/-- The dense set of the quadruples which force a violation from `m` on, or exclude one. -/
@[expose] def settle (T : Set Cond) (E e : Set ℕ) (Y : Fin 4 → Name) (m : ℕ) :
    Set (Fin 4 → Cond) :=
  {Q | Q ∈ linkedPoset T E ∧ ((∃ j ∈ e, m ≤ j ∧ Violates Y j Q) ∨ Respects T E e Y m Q)}

/-- The set `settle T E e Y m` is dense in the poset of linked sets. -/
theorem exists_mem_settle (e : Set ℕ) (Y : Fin 4 → Name) (m : ℕ) {Q : Fin 4 → Cond}
    (hQ : Q ∈ linkedPoset T E) :
    ∃ Q' ∈ settle T E e Y m, ∀ k, Extends (Q' k) (Q k) := by
  by_cases h : Respects T E e Y m Q
  · exact ⟨Q, ⟨hQ, .inr h⟩, fun k ↦ .refl _⟩
  · unfold Respects at h
    push Not at h
    obtain ⟨Q', h1, h2, j, h3, h4, h5⟩ := h
    exact ⟨Q', ⟨h1, .inl ⟨j, h3, h4, h5⟩⟩, h2⟩

/-- The four sets code the tower, and all their finite changes decide the four names. -/
structure Deciding (T : Set Cond) (Y : Fin 4 → Name) (X : Fin 4 → Set ℕ) : Prop where
  /-- The sets code the tower. -/
  codes : ∀ k, Codes (X k) T
  /-- The names are coherent. -/
  coherent : ∀ k, (Y k).Coherent (towerPoset T)
  /-- The finite changes decide the names. -/
  decided : ∀ k X', (symmDiff (X k) X').Finite → (Y k).Decided (towerPoset T) X'

/-- A condition which is part of `X` and decides `j` decides it as the value of the name at `X`
does. -/
theorem mem_val_iff {Y : Name} {X : Set ℕ} {p : Cond} {j : ℕ} (hT : IsTower T)
    (hX : Codes X T) (hY : Y.Coherent (towerPoset T)) (hp : p ∈ towerPoset T) (hpX : Fits p X)
    (h : Y.yes p j ∨ Y.no p j) :
    (j ∈ Y.val (towerPoset T) X ∧ Y.yes p j) ∨ (j ∉ Y.val (towerPoset T) X ∧ Y.no p j) := by
  refine h.imp (fun h ↦ ⟨⟨p, hp, hpX, h⟩, h⟩) fun h ↦ ⟨fun ⟨q, hq, hqX, hq'⟩ ↦ ?_, h⟩
  have hr := hX.res_mem (hT.isDom_union (isDom_of_mem hp) (isDom_of_mem hq))
  exact hY.consistent _ hr j
    (hY.yes_mono _ hq _ hr (extends_res hqX subset_union_right) j hq')
    (hY.no_mono _ hp _ hr (extends_res hpX subset_union_left) j h)

/-- If a quadruple respects the relations, then so do the values of the names at all linked finite
changes which extend the quadruple. -/
theorem Respects.val {e : Set ℕ} {Y : Fin 4 → Name} {X X' : Fin 4 → Set ℕ} {m j : ℕ}
    {Q : Fin 4 → Cond} (h : Respects T E e Y m Q) (hT : IsTower T) (hX : Deciding T Y X)
    (hQ : Q ∈ linkedPoset T E) (hc : ∀ k, (symmDiff (X k) (X' k)).Finite) (hl : Linked E X')
    (hf : ∀ k, Fits (Q k) (X' k)) (hj : j ∈ e) (hm : m ≤ j) :
    (j ∈ (Y 2).val (towerPoset T) (X' 2) ↔
      j ∈ (Y 0).val (towerPoset T) (X' 0) ∧ j ∈ (Y 1).val (towerPoset T) (X' 1)) ∧
    (j ∈ (Y 3).val (towerPoset T) (X' 3) ↔
      j ∈ (Y 0).val (towerPoset T) (X' 0) ∨ j ∈ (Y 1).val (towerPoset T) (X' 1)) := by
  choose q hq hqX hqj using fun k ↦ hX.decided k _ (hc k) j
  let D := ⋃ k, ((Q k).1 ∪ (q k).1)
  have hD : IsDom T D := by
    have h1 (k : Fin 4) : IsDom T ((Q k).1 ∪ (q k).1) :=
      hT.isDom_union (isDom_of_mem (hQ.1 k)) (isDom_of_mem (hq k))
    have : D = ((Q 0).1 ∪ (q 0).1) ∪ ((Q 1).1 ∪ (q 1).1) ∪ ((Q 2).1 ∪ (q 2).1) ∪
        ((Q 3).1 ∪ (q 3).1) := by
      ext n
      simp only [D, mem_iUnion, Fin.exists_fin_succ, IsEmpty.exists_iff, or_false, mem_union,
        or_assoc]
      rfl
    rw [this]
    exact hT.isDom_union (hT.isDom_union (hT.isDom_union (h1 0) (h1 1)) (h1 2)) (h1 3)
  have hs (k : Fin 4) : (Q k).1 ∪ (q k).1 ⊆ D := subset_iUnion (fun k ↦ (Q k).1 ∪ (q k).1) k
  have hco (k : Fin 4) := (hX.codes k).congr (hc k)
  have hr (k : Fin 4) := (hco k).res_mem hD
  have hv := h (fun k ↦ res (X' k) D) ⟨hr, fun _ ↦ rfl, X', hl, fun k ↦ fits_res _ _⟩
    (fun k ↦ extends_res (hf k) (subset_union_left.trans (hs k))) j hj hm
  have hd (k : Fin 4) := mem_val_iff hT (hco k) (hX.coherent k) (hr k) (fits_res _ _) (j := j) <|
    have he := extends_res (hqX k) (subset_union_right.trans (hs k))
    (hqj k).imp ((hX.coherent k).yes_mono _ (hq k) _ (hr k) he j)
      ((hX.coherent k).no_mono _ (hq k) _ (hr k) he j)
  unfold Violates at hv
  rcases hd 0 with h0 | h0 <;> rcases hd 1 with h1 | h1 <;> rcases hd 2 with h2 | h2 <;>
    rcases hd 3 with h3 | h3 <;> simp_all

/-- **The trace of a name.** Let `X` be four linked sets which code the tower, decide four names,
and extend a quadruple of conditions respecting the relations from `m` on. Then there is a
condition `p`, part of `X 0`, such that for every `j ≥ m` in `e` the membership of `j` in the value
of the first name is constant on the finite changes of `X 0` outside the domain of `p`, or it is the
membership of a point of `E` in the change. -/
theorem exists_trace {e : Set ℕ} {Y : Fin 4 → Name} {X : Fin 4 → Set ℕ} {m : ℕ}
    {Q : Fin 4 → Cond} (h : Respects T E e Y m Q) (hT : IsTower T) (hX : Deciding T Y X)
    (hQ : Q ∈ linkedPoset T E) (hl : Linked E X) (hf : ∀ k, Fits (Q k) (X k)) :
    ∃ p ∈ towerPoset T, Fits p (X 0) ∧ ∀ j ∈ e, m ≤ j →
      (∀ X', IsChange p.1 (X 0) X' → (j ∈ (Y 0).val (towerPoset T) X' ↔
        j ∈ (Y 0).val (towerPoset T) (X 0))) ∨
      ∃ i ∈ E, i ∉ p.1 ∧ ∀ X', IsChange p.1 (X 0) X' →
        (j ∈ (Y 0).val (towerPoset T) X' ↔ i ∈ X') := by
  let D := (Q 0).1 ∪ (Q 1).1 ∪ (Q 2).1 ∪ (Q 3).1
  have hD : IsDom T D := hT.isDom_union (hT.isDom_union (hT.isDom_union (isDom_of_mem (hQ.1 0))
    (isDom_of_mem (hQ.1 1))) (isDom_of_mem (hQ.1 2))) (isDom_of_mem (hQ.1 3))
  have hs (k : Fin 4) : (Q k).1 ⊆ D := by
    intro n hn
    fin_cases k
    exacts [.inl (.inl (.inl hn)), .inl (.inl (.inr hn)), .inl (.inr hn), .inr hn]
  refine ⟨res (X 0) D, (hX.codes 0).res_mem hD, fits_res _ _, fun j hj hm ↦ ?_⟩
  change (∀ X', IsChange D (X 0) X' → _) ∨ ∃ i ∈ E, i ∉ D ∧ ∀ X', IsChange D (X 0) X' → _
  have key {x w z : Set ℕ} (hx : IsChange D (X 0) x) (hw : IsChange D (X 1) w) :
      (z = x ∩ w ∩ E → (j ∈ (Y 2).val (towerPoset T) (X 2 \ E ∪ z) ↔
        j ∈ (Y 0).val (towerPoset T) x ∧ j ∈ (Y 1).val (towerPoset T) w)) ∧
      (z = (x ∪ w) ∩ E → (j ∈ (Y 3).val (towerPoset T) (X 3 \ E ∪ z) ↔
        j ∈ (Y 0).val (towerPoset T) x ∨ j ∈ (Y 1).val (towerPoset T) w)) := by
    have hxw {n : ℕ} (hn : n ∉ symmDiff (X 0) x ∪ symmDiff (X 1) w) :
        (n ∈ x ↔ n ∈ X 0) ∧ (n ∈ w ↔ n ∈ X 1) := by
      simp only [mem_union, mem_symmDiff] at hn
      by_cases n ∈ x <;> by_cases n ∈ w <;> by_cases n ∈ X 0 <;> by_cases n ∈ X 1 <;> simp_all
    have h2 : symmDiff (X 2) (X 2 \ E ∪ x ∩ w ∩ E) ⊆
        symmDiff (X 0) x ∪ symmDiff (X 1) w := fun n hn ↦ by
      by_contra hn'
      have h3 := hxw hn'
      have h4 := Set.ext_iff.mp hl.1 n
      simp only [mem_symmDiff, mem_union, Set.mem_sdiff, mem_inter_iff] at hn h4
      by_cases n ∈ E <;> simp_all; tauto
    have h3 : symmDiff (X 3) (X 3 \ E ∪ (x ∪ w) ∩ E) ⊆
        symmDiff (X 0) x ∪ symmDiff (X 1) w := fun n hn ↦ by
      by_contra hn'
      have h3 := hxw hn'
      have h4 := Set.ext_iff.mp hl.2 n
      simp only [mem_symmDiff, mem_union, Set.mem_sdiff, mem_inter_iff] at hn h4
      by_cases n ∈ E <;> simp_all; tauto
    have hfin := hx.1.union hw.1
    have hdis := disjoint_union_left.mpr ⟨hx.2, hw.2⟩
    have hch (k : Fin 4) : IsChange D (X k)
        (![x, w, X 2 \ E ∪ x ∩ w ∩ E, X 3 \ E ∪ (x ∪ w) ∩ E] k) := by
      fin_cases k
      exacts [hx, hw, ⟨hfin.subset h2, hdis.mono_left h2⟩, ⟨hfin.subset h3, hdis.mono_left h3⟩]
    have hp (A B : Set ℕ) : (A \ E ∪ B ∩ E) ∩ E = B ∩ E := by
      ext n
      by_cases n ∈ E <;> simp_all
    have hr := h.val hT hX hQ (fun k ↦ (hch k).1) ⟨hp _ _, hp _ _⟩
      (fun k ↦ fits_of_isChange (hch k) (hs k) (hf k)) hj hm
    exact ⟨fun hz ↦ hz ▸ hr.1, fun hz ↦ hz ▸ hr.2⟩
  exact const_or_eval (E := E) (D := D) (X := X 0) (W := X 1)
    (a := fun x ↦ j ∈ (Y 0).val (towerPoset T) x) (b := fun w ↦ j ∈ (Y 1).val (towerPoset T) w)
    (fun _ _ _ _ h1 h2 h3 h4 he ↦ ((key h1 h3).1 rfl).symm.trans ((key h2 h4).1 he))
    (fun _ _ _ _ h1 h2 h3 h4 he ↦ ((key h1 h3).2 rfl).symm.trans ((key h2 h4).2 he))

end TopologyByExample.TrivialAutomorphisms
