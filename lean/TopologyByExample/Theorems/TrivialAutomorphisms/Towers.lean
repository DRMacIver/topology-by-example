/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TrivialAutomorphisms.Cubes

/-!
# The poset of a coherent tower

A tower is a family of pairs `(B, A)` of sets of natural numbers, linearly ordered modulo finite
sets: if `(B, A)` is below `(B', A')`, then `B` is almost contained in `B'`, and `A` and `A'` agree
on almost all of `B`. The conditions of its poset are the finite changes of the members of the
tower, regarded as partial functions into two values and ordered by extension. A generic set codes
the tower: it agrees with `A` on almost all of `B` for each member.

We prove the sealing lemma. If `X` is generic for the poset of a tower over a family of dense sets
which is closed under finite changes, and if the tower is continued by a pair `(B, X ∩ B)`, then
the dense sets of the family stay predense in the poset of the longer tower.

The principle `AutomorphismsInduced` says that every automorphism of `P(ℕ)/Fin` is induced, modulo
finite sets, by a relation with finite rows. The posets of towers serve to prove it in forcing
extensions: the image of a set which codes a tower codes the image of the tower (`Codes.image`), so
no automorphism has a tower which is coded by a set and whose image is coded by none.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial

/-- A partial function into two values: its domain, and the set of points with value one. -/
abbrev Cond := Set ℕ × Set ℕ

/-- The set `X` extends the partial function `p`. -/
@[expose] def Fits (p : Cond) (X : Set ℕ) : Prop := ∀ n ∈ p.1, n ∈ X ↔ n ∈ p.2

/-- The partial function `q` extends `p`. -/
@[expose] def Extends (q p : Cond) : Prop := p.1 ⊆ q.1 ∧ Fits p q.2

/-- The restriction of the set `X` to the domain `d`. -/
@[expose] def res (X d : Set ℕ) : Cond := (d, X ∩ d)

/-- The pair `s` is below `t` in the order modulo finite sets. -/
@[expose] def Below (s t : Cond) : Prop :=
  ∀ᶠ n in atTop, n ∈ s.1 → n ∈ t.1 ∧ (n ∈ s.2 ↔ n ∈ t.2)

/-- A family of pairs which is linearly ordered modulo finite sets and contains the empty pair. -/
structure IsTower (T : Set Cond) : Prop where
  /-- The empty pair belongs to the tower. -/
  empty : (∅, ∅) ∈ T
  /-- Two members are comparable modulo finite sets. -/
  linear : ∀ s ∈ T, ∀ t ∈ T, Below s t ∨ Below t s

/-- The conditions of the poset of a tower are the finite changes of its members. -/
@[expose] def towerPoset (T : Set Cond) : Set Cond :=
  {p | p.2 ⊆ p.1 ∧ ∃ t ∈ T, p.1 =* t.1 ∧ ∀ᶠ n in atTop, n ∈ t.1 → (n ∈ p.2 ↔ n ∈ t.2)}

/-- The set `X` codes the tower: it agrees with each member on almost all of its domain. -/
@[expose] def Codes (X : Set ℕ) (T : Set Cond) : Prop :=
  ∀ t ∈ T, ∀ᶠ n in atTop, n ∈ t.1 → (n ∈ X ↔ n ∈ t.2)

/-- The set `D` is almost equal to the domain of a member of the tower. -/
@[expose] def IsDom (T : Set Cond) (D : Set ℕ) : Prop := ∃ t ∈ T, D =* t.1

theorem fits_res (X d : Set ℕ) : Fits (res X d) X := fun _ hn ↦
  ⟨fun h ↦ ⟨h, hn⟩, fun h ↦ h.1⟩

theorem extends_res {X d : Set ℕ} {p : Cond} (h : Fits p X) (hd : p.1 ⊆ d) :
    Extends (res X d) p :=
  ⟨hd, fun n hn ↦ ⟨fun h' ↦ (h n hn).mp h'.1, fun h' ↦ ⟨(h n hn).mpr h', hd hn⟩⟩⟩

theorem Extends.fits {p q : Cond} (h : Extends q p) {X : Set ℕ} (hX : Fits q X) : Fits p X :=
  fun n hn ↦ (hX n (h.1 hn)).trans (h.2 n hn)

theorem Extends.trans {p q r : Cond} (h : Extends r q) (h' : Extends q p) : Extends r p :=
  ⟨h'.1.trans h.1, fun n hn ↦ (h.2 n (h'.1 hn)).trans (h'.2 n hn)⟩

theorem Extends.refl (p : Cond) : Extends p p := ⟨Subset.rfl, fun _ _ ↦ Iff.rfl⟩

section Domains

variable {T : Set Cond}

theorem IsTower.isDom_of_finite (hT : IsTower T) {F : Set ℕ} (hF : F.Finite) : IsDom T F :=
  ⟨_, hT.empty, .of_finite hF finite_empty⟩

theorem IsTower.isDom_union (hT : IsTower T) {D D' : Set ℕ} (h : IsDom T D) (h' : IsDom T D') :
    IsDom T (D ∪ D') := by
  obtain ⟨s, hs, h⟩ := h
  obtain ⟨t, ht, h'⟩ := h'
  rw [almostEq_iff_eventually] at h h'
  rcases hT.linear s hs t ht with hst | hst
  · refine ⟨t, ht, almostEq_iff_eventually.mpr ?_⟩
    filter_upwards [h, h', hst] with n h1 h2 h3
    rw [mem_union, h1, h2]
    exact ⟨fun h ↦ h.elim (fun h ↦ (h3 h).1) id, .inr⟩
  · refine ⟨s, hs, almostEq_iff_eventually.mpr ?_⟩
    filter_upwards [h, h', hst] with n h1 h2 h3
    rw [mem_union, h1, h2]
    exact ⟨fun h ↦ h.elim id fun h ↦ (h3 h).1, .inl⟩

theorem isDom_of_mem {p : Cond} (hp : p ∈ towerPoset T) : IsDom T p.1 :=
  let ⟨_, t, ht, h, _⟩ := hp
  ⟨t, ht, h⟩

/-- The restrictions of a set which codes the tower are conditions. -/
theorem Codes.res_mem {X D : Set ℕ} (h : Codes X T) (hD : IsDom T D) :
    res X D ∈ towerPoset T := by
  obtain ⟨t, ht, hD⟩ := hD
  refine ⟨inter_subset_right, t, ht, hD, ?_⟩
  filter_upwards [h t ht, almostEq_iff_eventually.mp hD] with n h1 h2 h3
  simp only [res, mem_inter_iff, h2.mpr h3, and_true, h1 h3]

theorem Codes.congr {X X' : Set ℕ} (h : Codes X T) (hX : (symmDiff X X').Finite) :
    Codes X' T := fun t ht ↦ by
  filter_upwards [h t ht, almostEq_iff_eventually.mp hX] with n h1 h2 h3
  exact h2.symm.trans (h1 h3)

/-- A set which codes the tower has a finite change which extends a given condition. -/
theorem Codes.exists_change {X : Set ℕ} (h : Codes X T) {p q : Cond} (hq : q ∈ towerPoset T)
    (hp : Fits p X) (hqp : Extends q p) : ∃ X', IsChange p.1 X X' ∧ Fits q X' := by
  obtain ⟨-, t, ht, h1, h2⟩ := hq
  have hf : Fits q (X \ q.1 ∪ q.2 ∩ q.1) := fun n hn ↦ by
    simp only [mem_union, Set.mem_sdiff, hn, not_true, and_false, mem_inter_iff, and_true,
      false_or]
  refine ⟨X \ q.1 ∪ q.2 ∩ q.1, ⟨?_, disjoint_left.mpr fun n hn hn' ↦ ?_⟩, hf⟩
  · refine almostEq_iff_eventually.mpr ?_
    filter_upwards [h t ht, almostEq_iff_eventually.mp h1, h2] with n h3 h4 h5
    by_cases hn : n ∈ q.1
    · exact (h3 (h4.mp hn)).trans ((h5 (h4.mp hn)).symm.trans (hf n hn).symm)
    · simp only [mem_union, Set.mem_sdiff, hn, not_false_eq_true, and_true, mem_inter_iff,
        and_false, or_false]
  · have h3 := (hp n hn').trans ((hqp.2 n hn').symm.trans (hf n (hqp.1 hn')).symm)
    rcases mem_symmDiff.mp hn with h4 | h4
    exacts [h4.2 (h3.mp h4.1), h4.2 (h3.mpr h4.1)]

/-- A condition can be extended to finitely many further points with arbitrary values. -/
theorem extend_mem {p : Cond} (hp : p ∈ towerPoset T) {F : Set ℕ} (hF : F.Finite)
    (hd : Disjoint F p.1) (V : Set ℕ) :
    ((p.1 ∪ F, p.2 ∪ V ∩ F) : Cond) ∈ towerPoset T ∧ Extends (p.1 ∪ F, p.2 ∪ V ∩ F) p := by
  obtain ⟨h, t, ht, h1, h2⟩ := hp
  have h3 : ∀ᶠ n in atTop, n ∉ F := by
    rw [← Nat.cofinite_eq_atTop]
    exact hF.eventually_cofinite_notMem
  refine ⟨⟨union_subset_union h inter_subset_right, t, ht, almostEq_iff_eventually.mpr ?_, ?_⟩,
    subset_union_left, fun n hn ↦ ?_⟩
  · filter_upwards [almostEq_iff_eventually.mp h1, h3] with n h1 h3
    simp only [mem_union, h1, h3, or_false]
  · filter_upwards [h2, h3] with n h2 h3 h4
    simp only [mem_union, mem_inter_iff, h2 h4, h3, and_false, or_false]
  · simp only [mem_union, mem_inter_iff, disjoint_right.mp hd hn, and_false, or_false]

theorem fits_of_isChange {D X X' : Set ℕ} {p : Cond} (h : IsChange D X X') (hp : p.1 ⊆ D)
    (hX : Fits p X) : Fits p X' := fun n hn ↦ by
  have h1 := disjoint_right.mp h.2 (hp hn)
  have : n ∈ X' ↔ n ∈ X := by
    rw [mem_symmDiff] at h1
    by_cases n ∈ X <;> by_cases n ∈ X' <;> simp_all
  exact this.trans (hX n hn)

end Domains

/-! ### Sealing -/

/-- A set of conditions is dense in the poset. -/
@[expose] def IsDense (P D : Set Cond) : Prop := D ⊆ P ∧ ∀ p ∈ P, ∃ q ∈ D, Extends q p

/-- Each condition of `P` has a common extension in `P` with a member of `D`. -/
@[expose] def IsPredense (P D : Set Cond) : Prop :=
  ∀ p ∈ P, ∃ q ∈ D, ∃ r ∈ P, Extends r p ∧ Extends r q

/-- **Sealing.** Let every finite change of `X` meet the set `D` of conditions of the tower `T`.
If the tower is continued by a pair `(B, A)` such that `A` agrees with `X` on almost all of `B`,
then `D` is predense for the conditions given by the new pair. -/
theorem exists_common_extension_of_meets {T : Set Cond} {X : Set ℕ} {D : Set Cond} {b : Cond}
    (hX : Codes X T) (hDT : D ⊆ towerPoset T)
    (hD : ∀ X', (symmDiff X X').Finite → ∃ q ∈ D, Fits q X')
    (hT : IsTower (insert b T))
    (hbX : ∀ᶠ n in atTop, n ∈ b.1 → (n ∈ X ↔ n ∈ b.2)) :
    IsPredense (towerPoset (insert b T)) D := by
  have hc : Codes X (insert b T) := by
    rintro t (rfl | ht)
    exacts [hbX, hX t ht]
  intro p hp
  obtain ⟨X', h1, h2⟩ := hc.exists_change (p := (∅, ∅)) hp (fun _ h ↦ h.elim)
    ⟨empty_subset _, fun _ h ↦ h.elim⟩
  obtain ⟨q, hq, h3⟩ := hD X' h1.1
  have hq' : IsDom (insert b T) q.1 := by
    obtain ⟨t, ht, h⟩ := isDom_of_mem (hDT hq)
    exact ⟨t, .inr ht, h⟩
  exact ⟨q, hq, _, (hc.congr h1.1).res_mem (hT.isDom_union (isDom_of_mem hp) hq'),
    extends_res h2 subset_union_left, extends_res h3 subset_union_right⟩

/-- The image of a set which codes a tower codes the image of the tower. -/
theorem Codes.image {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {X : Set ℕ} {T : Set Cond}
    (h : Codes X T) (hT : ∀ t ∈ T, t.2 ⊆ t.1) :
    Codes (Φ X) ((fun t ↦ (Φ t.1, Φ t.2)) '' T) := by
  rintro _ ⟨t, ht, rfl⟩
  have h1 : X ∩ t.1 =* t.2 := by
    rw [almostEq_iff_eventually]
    filter_upwards [h t ht] with n h1
    rw [mem_inter_iff]
    exact ⟨fun h2 ↦ (h1 h2.2).mp h2.1, fun h2 ↦ ⟨(h1 (hT t ht h2)).mpr h2, hT t ht h2⟩⟩
  have h2 := (hΦ.inter X t.1).symm.trans (hΦ.congr h1)
  filter_upwards [almostEq_iff_eventually.mp h2] with n h2 h3
  rw [← h2, mem_inter_iff, and_iff_left h3]

/-- Every automorphism of `P(ℕ)/Fin` is induced by a relation with finite rows. -/
@[expose] def AutomorphismsInduced : Prop :=
  ∀ Φ : Set ℕ → Set ℕ, LiftedAut Φ →
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, addMap g X =* Φ X

end TopologyByExample.TrivialAutomorphisms
