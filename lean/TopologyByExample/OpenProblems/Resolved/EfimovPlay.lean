/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Finite.Lattice

/-!
# Coherent sequences of simple extensions

Dow and Shelah (*An Efimov space from Martin's Axiom*) build compact spaces from sequences of
simple extensions, each of which splits the point at infinity of a locally compact scattered space.
Such a sequence is recorded here on a well-ordered set `Ω`. At stage `α` a set `cut` of earlier
points is chosen, and `side` says which of the two parts of the earlier points, together with the
new point `α`, forms the set `e α`. The finite unions of the sets `e α` bound the compact open sets
of the scattered space.

At some stages the earlier points form a σ-compact space, and they are then partitioned into
countably many compact open sets by a function `num`. The sets `cut` are required to respect enough
of these partitions, and `level` records a bound that keeps the number of relevant partitions
countable. This file proves the facts about such sequences which are used to continue them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.CoherentEfimov

/-- The data chosen at one stage of the construction. -/
structure Stage (Ω : Type*) where
  /-- The part of the earlier points which is put below the new point: the complement of `cut`
  if this is `true`, and `cut` otherwise. -/
  side : Bool
  /-- One of the two parts of the set of earlier points. -/
  cut : Set Ω
  /-- A bound for the part of `cut` in the relevant earlier stages. -/
  level : Ω
  /-- A partition of the earlier points, used when they form a σ-compact space. -/
  num : Ω → ℕ

variable {Ω : Type*} [LinearOrder Ω]

/-- The new compact open set of stage `β`, whose largest element is `β`. -/
@[expose] def e (p : Ω → Stage Ω) (β : Ω) : Set Ω :=
  {x | x = β ∨ if (p β).side then x < β ∧ x ∉ (p β).cut else x ∈ (p β).cut}

/-- `A` is open or has open complement near `β`: apart from finitely many earlier sets, `e p β` lies
on one side of `A`. -/
@[expose] def Respects (p : Ω → Stage Ω) (A : Set Ω) (β : Ω) : Prop :=
  ∃ F : Finset Ω, (∀ γ ∈ F, γ < β) ∧ ∀ x ∈ e p β, (∀ γ ∈ F, x ∉ e p γ) → (x ∈ A ↔ β ∈ A)

/-- `A` is covered by finitely many of the sets `e p γ` with `γ < α`. -/
@[expose] def Bdd (p : Ω → Stage Ω) (α : Ω) (A : Set Ω) : Prop :=
  ∃ F : Finset Ω, (∀ γ ∈ F, γ < α) ∧ ∀ x ∈ A, ∃ γ ∈ F, x ∈ e p γ

/-- The points below `σ` form a σ-compact space. -/
@[expose] def Sig (p : Ω → Stage Ω) (σ : Ω) : Prop :=
  ∃ C : Set Ω, C.Countable ∧ (∀ β ∈ C, β < σ) ∧ ∀ x < σ, ∃ β ∈ C, x ∈ e p β

/-- The stages `σ` whose partition is relevant at stage `α`. -/
@[expose] def InC (p : Ω → Stage Ω) (α σ : Ω) : Prop :=
  Sig p σ ∧ σ ≤ α ∧ ∀ δ, σ ≤ δ → δ < α → (p δ).side = true → σ ≤ (p δ).level

/-- The points `x` and `y` lie in the same piece of the partition of stage `σ`. -/
@[expose] def Same (p : Ω → Stage Ω) (σ x y : Ω) : Prop :=
  x < σ ∧ y < σ ∧ (∀ σ', InC p σ σ' → σ' < σ → σ' ≤ x ∧ σ' ≤ y) ∧ (p σ).num x = (p σ).num y

/-- `A` is a union of pieces at every stage in `D`, apart from points that are in no piece. -/
@[expose] def Sat (p : Ω → Stage Ω) (D A : Set Ω) : Prop :=
  ∀ σ ∈ D, ∀ x y, Same p σ x y → x ∈ A → y ∈ A

/-- `S` is a countable infinite set of points below `α` which converges to the point at infinity. -/
structure Conv (p : Ω → Stage Ω) (α : Ω) (S : Set Ω) : Prop where
  /-- The set is countable. -/
  countable : S.Countable
  /-- The set is infinite. -/
  infinite : S.Infinite
  /-- The set consists of earlier points. -/
  lt : ∀ x ∈ S, x < α
  /-- Every basic compact set contains only finitely many points of the set. -/
  finite : ∀ β < α, (S ∩ e p β).Finite

/-- One of the sets into which the points below `σ` are partitioned at stage `σ`. -/
@[expose] def part (p : Ω → Stage Ω) (σ : Ω) (m : ℕ) : Set Ω := {x | x < σ ∧ (p σ).num x = m}

/-- The set `A` is compact, open, and saturated for the partitions in `D`. -/
structure Nice (p : Ω → Stage Ω) (α : Ω) (D A : Set Ω) : Prop where
  /-- The set is covered by finitely many basic compact sets. -/
  bdd : Bdd p α A
  /-- The set is clopen. -/
  resp : ∀ β, Respects p A β
  /-- The set is saturated. -/
  sat : Sat p D A

/-- The partition of stage `σ` consists of compact open sets saturated for the earlier ones. -/
@[expose] def Num (p : Ω → Stage Ω) (σ : Ω) : Prop :=
  ∀ m, Nice p σ {ρ | InC p σ ρ ∧ ρ < σ} (part p σ m)

/-- The requirements on the choices made at stage `α`. -/
structure Good (p : Ω → Stage Ω) (α : Ω) : Prop where
  /-- The partition is as required if there is to be one. -/
  num : Sig p α → Num p α
  /-- The cut consists of earlier points. -/
  sub : ∀ x ∈ (p α).cut, x < α
  /-- The cut is clopen in the space of earlier points. -/
  resp : ∀ β < α, Respects p (p α).cut β
  /-- The cut is σ-compact. -/
  cover : ∃ C : Set Ω, C.Countable ∧ (∀ β ∈ C, β < α) ∧ ∀ x ∈ (p α).cut, ∃ β ∈ C, x ∈ e p β
  /-- The bound is one of the relevant stages. -/
  level_mem : InC p α (p α).level
  /-- The bound bounds the part of the cut in relevant stages. -/
  level : ∀ σ, InC p α σ → ∀ x ∈ (p α).cut, x < σ → x < (p α).level
  /-- The cut is saturated. -/
  sat : Sat p {σ | InC p α σ} (p α).cut

variable {p : Ω → Stage Ω} {α β γ σ : Ω} {A B D : Set Ω}

theorem self_mem_e (p : Ω → Stage Ω) (β : Ω) : β ∈ e p β := Or.inl rfl

theorem Good.le_of_mem (h : Good p β) {x : Ω} (hx : x ∈ e p β) : x ≤ β := by
  rcases hx with rfl | hx
  · exact le_rfl
  · split_ifs at hx
    · exact hx.1.le
    · exact (h.sub x hx).le

theorem mem_e_of_side (h : (p β).side = true) {x : Ω} (hx : x < β) :
    x ∈ e p β ↔ x ∉ (p β).cut := by
  simp [e, h, hx, hx.ne]

theorem mem_e_of_not_side (h : (p β).side = false) {x : Ω} (hx : x < β) :
    x ∈ e p β ↔ x ∈ (p β).cut := by
  simp [e, h, hx.ne]

theorem Respects.compl (h : Respects p A β) : Respects p Aᶜ β := by
  obtain ⟨F, hF, h⟩ := h
  exact ⟨F, hF, fun x hx hxF ↦ not_congr (h x hx hxF)⟩

theorem Respects.inter (h : Respects p A β) (h' : Respects p B β) : Respects p (A ∩ B) β := by
  classical
  obtain ⟨F, hF, h⟩ := h
  obtain ⟨F', hF', h'⟩ := h'
  refine ⟨F ∪ F', fun γ hγ ↦ (Finset.mem_union.mp hγ).elim (hF γ) (hF' γ), fun x hx hxF ↦ ?_⟩
  exact and_congr (h x hx fun γ hγ ↦ hxF γ (Finset.mem_union_left _ hγ))
    (h' x hx fun γ hγ ↦ hxF γ (Finset.mem_union_right _ hγ))

theorem Respects.union (h : Respects p A β) (h' : Respects p B β) : Respects p (A ∪ B) β := by
  have := (h.compl.inter h'.compl).compl
  rwa [← compl_union, compl_compl] at this

/-- Two sets with the same trace on `e p β` behave alike at `β`. -/
theorem Respects.congr (h : Respects p A β) (hAB : ∀ x ∈ e p β, x ∈ A ↔ x ∈ B) :
    Respects p B β := by
  obtain ⟨F, hF, h⟩ := h
  exact ⟨F, hF, fun x hx hxF ↦ (hAB x hx).symm.trans
    ((h x hx hxF).trans (hAB β (self_mem_e p β)))⟩

theorem Bdd.mono (h : Bdd p α B) (hAB : A ⊆ B) : Bdd p α A :=
  h.imp fun _ hF ↦ ⟨hF.1, fun x hx ↦ hF.2 x (hAB hx)⟩

theorem Bdd.of_le (h : Bdd p α A) (hle : α ≤ β) : Bdd p β A :=
  h.imp fun _ hF ↦ ⟨fun γ hγ ↦ (hF.1 γ hγ).trans_le hle, hF.2⟩

theorem Bdd.union (h : Bdd p α A) (h' : Bdd p α B) : Bdd p α (A ∪ B) := by
  classical
  obtain ⟨F, hF, h⟩ := h
  obtain ⟨F', hF', h'⟩ := h'
  refine ⟨F ∪ F', fun γ hγ ↦ (Finset.mem_union.mp hγ).elim (hF γ) (hF' γ), ?_⟩
  rintro x (hx | hx)
  · exact (h x hx).imp fun γ hγ ↦ ⟨Finset.mem_union_left _ hγ.1, hγ.2⟩
  · exact (h' x hx).imp fun γ hγ ↦ ⟨Finset.mem_union_right _ hγ.1, hγ.2⟩

theorem Bdd.lt (hg : ∀ γ < α, Good p γ) (h : Bdd p α A) {x : Ω} (hx : x ∈ A) : x < α := by
  obtain ⟨F, hF, h⟩ := h
  obtain ⟨γ, hγ, hxγ⟩ := h x hx
  exact ((hg γ (hF γ hγ)).le_of_mem hxγ).trans_lt (hF γ hγ)

/-- A compact set of points below `σ` is closed at `σ` and later. -/
theorem Bdd.respects (hg : ∀ γ < σ, Good p γ) (h : Bdd p σ A) (hle : σ ≤ β) :
    Respects p A β := by
  have hlt : ∀ x ∈ A, x < σ := fun x hx ↦ h.lt hg hx
  obtain ⟨F, hF, h⟩ := h
  refine ⟨F, fun γ hγ ↦ (hF γ hγ).trans_le hle, fun x _ hxF ↦ iff_of_false (fun hxA ↦ ?_)
    fun hβ ↦ (hle.trans_lt (hlt β hβ)).false⟩
  obtain ⟨γ, hγ, hxγ⟩ := h x hxA
  exact hxF γ hγ hxγ

theorem Same.symm {x y : Ω} (h : Same p σ x y) : Same p σ y x :=
  ⟨h.2.1, h.1, fun σ' h' hlt ↦ (h.2.2.1 σ' h' hlt).symm, h.2.2.2.symm⟩

theorem Sat.mem_iff (h : Sat p D A) (hσ : σ ∈ D) {x y : Ω} (hxy : Same p σ x y) :
    x ∈ A ↔ y ∈ A := ⟨h σ hσ x y hxy, h σ hσ y x hxy.symm⟩

theorem Nice.empty : Nice p α D ∅ where
  bdd := ⟨∅, by simp, by simp⟩
  resp β := ⟨∅, by simp, by simp⟩
  sat _ _ _ _ _ h := h.elim

theorem Nice.union (h : Nice p α D A) (h' : Nice p α D B) : Nice p α D (A ∪ B) where
  bdd := h.bdd.union h'.bdd
  resp β := (h.resp β).union (h'.resp β)
  sat σ hσ x y hxy hx := hx.imp (h.sat σ hσ x y hxy) (h'.sat σ hσ x y hxy)

theorem Nice.diff (h : Nice p α D A) (h' : Nice p α D B) : Nice p α D (A \ B) where
  bdd := h.bdd.mono sdiff_subset
  resp β := (h.resp β).inter (h'.resp β).compl
  sat σ hσ x y hxy hx := ⟨h.sat σ hσ x y hxy hx.1, fun hy ↦ hx.2 (h'.sat σ hσ y x hxy.symm hy)⟩

theorem InC.trans {ρ : Ω} (h : InC p α σ) (h' : InC p σ ρ) : InC p α ρ := by
  refine ⟨h'.1, h'.2.1.trans h.2.1, fun δ h1 h2 h3 ↦ ?_⟩
  rcases lt_or_ge δ σ with h4 | h4
  · exact h'.2.2 δ h1 h4 h3
  · exact h'.2.1.trans (h.2.2 δ h4 h2 h3)

theorem InC.of_le {ρ : Ω} (h : InC p α ρ) (h1 : ρ ≤ σ) (h2 : σ ≤ α) : InC p σ ρ :=
  ⟨h.1, h1, fun δ h3 h4 h5 ↦ h.2.2 δ h3 (h4.trans_le h2) h5⟩

/-- Finite unions of saturated compact open sets. -/
theorem Nice.exists_lt {V : ℕ → Set Ω} (h : ∀ i, Nice p α D (V i)) (k : ℕ) :
    Nice p α D {x | ∃ i < k, x ∈ V i} := by
  induction k with
  | zero => simpa using Nice.empty
  | succ k ih =>
    refine (congrArg (Nice p α D) ?_).mp (ih.union (h k))
    ext x
    simp only [mem_union, mem_ofPred_eq, Nat.lt_succ_iff_lt_or_eq, or_and_right, exists_or,
      exists_eq_left]

section WellFounded

variable [WellFoundedLT Ω]

/-- Compactness: a family of open sets which is closed under finite unions and covers a clopen set
`A` has a member that covers the part of `A` in `e p β`. -/
theorem exists_superset {Q : Set Ω → Prop} (h0 : Q ∅) (hu : ∀ V W, Q V → Q W → Q (V ∪ W))
    (hA : ∀ β < α, Respects p A β)
    (hc : ∀ β < α, β ∈ A → ∃ W, Q W ∧ β ∈ W ∧ Respects p W β) :
    ∀ β < α, ∃ W, Q W ∧ ∀ x ∈ e p β, x ∈ A → x ∈ W := by
  classical
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
  intro hβ
  have key : ∀ F : Finset Ω, (∀ γ ∈ F, γ < β) →
      ∃ W, Q W ∧ ∀ γ ∈ F, ∀ x ∈ e p γ, x ∈ A → x ∈ W := by
    intro F
    induction F using Finset.induction_on with
    | empty => exact fun _ ↦ ⟨∅, h0, by simp⟩
    | insert γ F _ ihF =>
      intro hF
      obtain ⟨W, hW, hWF⟩ := ihF fun δ hδ ↦ hF δ (Finset.mem_insert_of_mem hδ)
      have hγ := hF γ (Finset.mem_insert_self _ _)
      obtain ⟨V, hV, hVγ⟩ := ih γ hγ (hγ.trans hβ)
      refine ⟨V ∪ W, hu _ _ hV hW, fun δ hδ x hx hxA ↦ ?_⟩
      rcases Finset.mem_insert.mp hδ with rfl | hδ
      · exact Or.inl (hVγ x hx hxA)
      · exact Or.inr (hWF δ hδ x hx hxA)
  by_cases hβA : β ∈ A
  · obtain ⟨V, hV, hβV, F, hF, hFV⟩ := hc β hβ hβA
    obtain ⟨W, hW, hWF⟩ := key F hF
    refine ⟨V ∪ W, hu _ _ hV hW, fun x hx hxA ↦ ?_⟩
    by_cases h : ∀ γ ∈ F, x ∉ e p γ
    · exact Or.inl ((hFV x hx h).mpr hβV)
    · push Not at h
      obtain ⟨γ, hγ, hxγ⟩ := h
      exact Or.inr (hWF γ hγ x hxγ hxA)
  · obtain ⟨F, hF, hFA⟩ := hA β hβ
    obtain ⟨W, hW, hWF⟩ := key F hF
    refine ⟨W, hW, fun x hx hxA ↦ ?_⟩
    by_cases h : ∀ γ ∈ F, x ∉ e p γ
    · exact absurd ((hFA x hx h).mp hxA) hβA
    · push Not at h
      obtain ⟨γ, hγ, hxγ⟩ := h
      exact hWF γ hγ x hxγ hxA

/-- Compactness for bounded clopen sets. -/
theorem Bdd.exists_superset (hb : Bdd p α A) {Q : Set Ω → Prop} (h0 : Q ∅)
    (hu : ∀ V W, Q V → Q W → Q (V ∪ W)) (hA : ∀ β < α, Respects p A β)
    (hc : ∀ β < α, β ∈ A → ∃ W, Q W ∧ β ∈ W ∧ Respects p W β) : ∃ W, Q W ∧ A ⊆ W := by
  classical
  obtain ⟨F, hF, hFA⟩ := hb
  have key : ∀ G ⊆ F, ∃ W, Q W ∧ ∀ γ ∈ G, ∀ x ∈ e p γ, x ∈ A → x ∈ W := by
    intro G
    induction G using Finset.induction_on with
    | empty => exact fun _ ↦ ⟨∅, h0, by simp⟩
    | insert γ G _ ihG =>
      intro hG
      obtain ⟨W, hW, hWG⟩ := ihG ((Finset.subset_insert _ _).trans hG)
      obtain ⟨V, hV, hVγ⟩ := CoherentEfimov.exists_superset h0 hu hA hc γ
        (hF γ (hG (Finset.mem_insert_self _ _)))
      refine ⟨V ∪ W, hu _ _ hV hW, fun δ hδ x hx hxA ↦ ?_⟩
      rcases Finset.mem_insert.mp hδ with rfl | hδ
      · exact Or.inl (hVγ x hx hxA)
      · exact Or.inr (hWG δ hδ x hx hxA)
  obtain ⟨W, hW, h⟩ := key F Subset.rfl
  refine ⟨W, hW, fun x hx ↦ ?_⟩
  obtain ⟨γ, hγ, hxγ⟩ := hFA x hx
  exact h γ hγ x hxγ hx

/-- Compactness for bounded clopen sets and a sequence of open sets. -/
theorem Bdd.exists_nat_cover (hb : Bdd p α A) (hA : ∀ β < α, Respects p A β) (P : ℕ → Set Ω)
    (hP : ∀ β < α, β ∈ A → ∃ j, β ∈ P j ∧ Respects p (P j) β) :
    ∃ k, ∀ x ∈ A, ∃ j < k, x ∈ P j := by
  obtain ⟨W, ⟨k, hk⟩, hW⟩ := hb.exists_superset (Q := fun W ↦ ∃ k, ∀ x ∈ W, ∃ j < k, x ∈ P j)
    ⟨0, by simp⟩ (by
      rintro V W ⟨k, hk⟩ ⟨l, hl⟩
      refine ⟨max k l, ?_⟩
      rintro x (hx | hx)
      · exact (hk x hx).imp fun j hj ↦ ⟨lt_max_of_lt_left hj.1, hj.2⟩
      · exact (hl x hx).imp fun j hj ↦ ⟨lt_max_of_lt_right hj.1, hj.2⟩) hA
    fun β hβ hβA ↦ by
      obtain ⟨j, hj, hr⟩ := hP β hβ hβA
      exact ⟨P j, ⟨j + 1, fun x hx ↦ ⟨j, Nat.lt_succ_self j, hx⟩⟩, hj, hr⟩
  exact ⟨k, fun x hx ↦ hk x (hW hx)⟩

end WellFounded

/-- The set `e p β` is clopen. -/
theorem Good.respects_e (hg : ∀ δ ≤ γ, Good p δ) (β : Ω) : Respects p (e p γ) β := by
  rcases lt_trichotomy β γ with h | rfl | h
  · by_cases hs : (p γ).side = true
    · refine ((hg γ le_rfl).resp β h).compl.congr fun x hx ↦ ?_
      exact (mem_e_of_side hs (((hg β h.le).le_of_mem hx).trans_lt h)).symm
    · refine ((hg γ le_rfl).resp β h).congr fun x hx ↦ ?_
      exact (mem_e_of_not_side (by simpa using hs)
        (((hg β h.le).le_of_mem hx).trans_lt h)).symm
  · exact ⟨∅, by simp, fun x hx _ ↦ iff_of_true hx (self_mem_e p β)⟩
  · exact ⟨{γ}, by simpa using h, fun x _ hx ↦ iff_of_false (hx γ (by simp))
      fun hβ ↦ ((hg γ le_rfl).le_of_mem hβ).not_gt h⟩

theorem Good.bdd_e (hβ : β < α) : Bdd p α (e p β) :=
  ⟨{β}, by simpa using hβ, fun x hx ↦ ⟨β, by simp, hx⟩⟩

/-- The sets of a relevant partition are compact, open, and saturated for all relevant
partitions. -/
theorem Num.nice (hD : ∀ σ ∈ D, InC p α σ) (hσ : σ ∈ D) (h : Num p σ) (m : ℕ) :
    Nice p α D (part p σ m) := by
  have hσα := (hD σ hσ).2.1
  refine ⟨(h m).bdd.of_le hσα, (h m).resp, fun ρ hρ y z hyz hy ↦ ?_⟩
  have hyσ : y < σ := hy.1
  rcases lt_trichotomy ρ σ with h1 | rfl | h1
  · exact (h m).sat ρ ⟨(hD ρ hρ).of_le h1.le hσα, h1⟩ y z hyz hy
  · exact ⟨hyz.2.1, hyz.2.2.2.symm.trans hy.2⟩
  · exact absurd hyσ (hyz.2.2.1 σ ((hD σ hσ).of_le h1.le (hD ρ hρ).2.1) h1).1.not_gt

/-- A basic compact set is saturated for the relevant partitions of stages before its top
point. -/
theorem nice_e (hg : ∀ γ < α, Good p γ) (hD : ∀ σ ∈ D, InC p α σ) {x : Ω} (hx : x < α)
    (h : ∀ σ ∈ D, σ ≤ x) : Nice p α D (e p x) := by
  refine ⟨Good.bdd_e hx, Good.respects_e fun δ hδ ↦ hg δ (hδ.trans_lt hx), ?_⟩
  intro ρ hρ y z hyz hy
  have h1 := h ρ hρ
  have h2 := ((hg x hx).sat).mem_iff ((hD ρ hρ).of_le h1 hx.le) hyz
  by_cases hs : (p x).side = true
  · rw [mem_e_of_side hs (hyz.1.trans_le h1)] at hy
    rw [mem_e_of_side hs (hyz.2.1.trans_le h1)]
    exact fun hz ↦ hy (h2.mpr hz)
  · have hs : (p x).side = false := by simpa using hs
    rw [mem_e_of_not_side hs (hyz.1.trans_le h1)] at hy
    rw [mem_e_of_not_side hs (hyz.2.1.trans_le h1)]
    exact h2.mp hy

/-- Every point has a compact open neighbourhood saturated for relevant partitions. -/
theorem exists_nice (hg : ∀ γ < α, Good p γ) (hD : ∀ σ ∈ D, InC p α σ) (hn : ∀ σ ∈ D, Num p σ)
    {x : Ω} (hx : x < α) : ∃ W, x ∈ W ∧ Nice p α D W := by
  by_cases h : ∃ σ ∈ D, x < σ
  · obtain ⟨σ, hσ, hxσ⟩ := h
    exact ⟨part p σ ((p σ).num x), ⟨hxσ, rfl⟩, (hn σ hσ).nice hD hσ _⟩
  · push Not at h
    exact ⟨e p x, self_mem_e p x, nice_e hg hD hx h⟩

/-- Every basic compact set is contained in a compact open set saturated for relevant
partitions. -/
theorem exists_nice_superset [WellFoundedLT Ω] (hg : ∀ γ < α, Good p γ)
    (hD : ∀ σ ∈ D, InC p α σ) (hn : ∀ σ ∈ D, Num p σ) (hβ : β < α) :
    ∃ W, e p β ⊆ W ∧ Nice p α D W := by
  obtain ⟨W, hW, h⟩ := exists_superset (p := p) (A := univ) (Q := Nice p α D) Nice.empty
    (fun _ _ ↦ Nice.union) (fun β _ ↦ ⟨∅, by simp, by simp⟩) (fun β hβ _ ↦ by
      obtain ⟨W, h1, h2⟩ := exists_nice hg hD hn hβ
      exact ⟨W, h2, h1, h2.resp β⟩) β hβ
  exact ⟨W, fun x hx ↦ h x hx (mem_univ x), hW⟩

end TopologyByExample.OpenProblems.Resolved.CoherentEfimov
