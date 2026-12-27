/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalDispersion.Columns
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# Restoring a single point in each jump

Within a marked jump choose a height strictly between the two endpoints,
avoiding every other closed wall. Delete all the walls except for these
countably many retained points. At an unmarked column only countably
many heights have been lost, and no column contains an interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.RationalDispersion

/-! ## Closed sets spanning the jumps

Use the coded heights to define a vertical interval above each column.
A column without a jump has a single allowed branch. A jump column has
two, with different heights. Compactness makes the regions strictly below
and strictly above all possible heights open.
-/

section

namespace Pattern

variable (P : Pattern)

/-- A branch can use either bit at the jump. Elsewhere the bit is forced. -/
def Allows (i : ℕ) (x t : C) : Prop :=
  ∀ j, x = P.loc (i, j) ∨ x ∈ half (P.loc (i, j)) (t j)

theorem allows_closed (i : ℕ) : IsClosed {p : C × C | P.Allows i p.1 p.2} := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr ?_
  intro p hp
  change ¬∀ j, p.1 = P.loc (i, j) ∨ p.1 ∈ half (P.loc (i, j)) (p.2 j) at hp
  push Not at hp
  obtain ⟨j, hj, hj'⟩ := hp
  obtain ⟨b, hb⟩ := half_exists hj
  have ha : IsOpen {t : C | t j = p.2 j} :=
    (isOpen_discrete ({p.2 j} : Set Bool)).preimage
      (show Continuous (fun t : C ↦ t j) from continuous_apply _)
  refine mem_of_superset (((half_open _ b).prod ha).mem_nhds
    (show p ∈ _ from ⟨hb, rfl⟩)) ?_
  rintro q ⟨hq, hq'⟩ h
  have he := half_unique hq ((h j).resolve_left (half_ne hq))
  exact hj' ((he.trans hq') ▸ hb)

theorem allows_exists (i : ℕ) (x : C) : ∃ t, P.Allows i x t := by
  have h (j) : ∃ b, x = P.loc (i, j) ∨ x ∈ half (P.loc (i, j)) b := by
    by_cases he : x = P.loc (i, j)
    · exact ⟨false, Or.inl he⟩
    obtain ⟨b, hb⟩ := half_exists he
    exact ⟨b, Or.inr hb⟩
  choose t ht using h
  exact ⟨t, ht⟩

theorem allows_unique {i : ℕ} {x t u : C} (hx : ∀ j, x ≠ P.loc (i, j))
    (ht : P.Allows i x t) (hu : P.Allows i x u) : t = u :=
  funext fun j ↦ half_unique ((ht j).resolve_left (hx j)) ((hu j).resolve_left (hx j))

theorem jump_branch (i j : ℕ) (b : Bool) :
    ∃ t, P.Allows i (P.loc (i, j)) t ∧ t j = b := by
  obtain ⟨t, ht⟩ := P.allows_exists i (P.loc (i, j))
  refine ⟨update t j b, ?_, update_self _ _ _⟩
  intro k
  by_cases he : k = j
  · exact Or.inl (by rw [he])
  rw [update_of_ne he]
  exact ht k

theorem jump_unique {i j : ℕ} {t u : C} (ht : P.Allows i (P.loc (i, j)) t)
    (hu : P.Allows i (P.loc (i, j)) u) (he : t j = u j) : t = u := by
  funext k
  by_cases hk : k = j
  · exact hk.symm ▸ he
  have hx : P.loc (i, j) ≠ P.loc (i, k) :=
    fun h ↦ hk (congrArg Prod.snd (P.loc.injective h)).symm
  exact half_unique ((ht k).resolve_left hx) ((hu k).resolve_left hx)

/-- All the allowed heights are above this point. -/
def below (i : ℕ) : Set (C × ℝ) :=
  {p | ∀ t, P.Allows i p.1 t → p.2 < P.height i t}

/-- All the allowed heights are below this point. -/
def above (i : ℕ) : Set (C × ℝ) :=
  {p | ∀ t, P.Allows i p.1 t → P.height i t < p.2}

/-- The interval spanned by the graph in each column. -/
def wall (i : ℕ) : Set (C × ℝ) := (P.below i ∪ P.above i)ᶜ

theorem all_open {X : Type} [TopologicalSpace X] (i : ℕ) {f : X → C} (hf : Continuous f)
    {O : Set (X × C)} (ho : IsOpen O) :
    IsOpen {x | ∀ t, P.Allows i (f x) t → (x, t) ∈ O} := by
  have he : {x | ∀ t, P.Allows i (f x) t → (x, t) ∈ O} =
      (Prod.fst '' ((fun q : X × C ↦ (f q.1, q.2)) ⁻¹'
        {p : C × C | P.Allows i p.1 p.2} ∩ Oᶜ))ᶜ := by
    ext x
    simp
  rw [he]
  exact (isClosedMap_fst_of_compactSpace _
    (((P.allows_closed i).preimage ((hf.comp continuous_fst).prodMk continuous_snd)).inter
      ho.isClosed_compl)).isOpen_compl

theorem below_open (i : ℕ) : IsOpen (P.below i) :=
  P.all_open i continuous_fst (O := {q : (C × ℝ) × C | q.1.2 < P.height i q.2})
    (isOpen_lt continuous_fst.snd ((P.cont i).comp continuous_snd))

theorem above_open (i : ℕ) : IsOpen (P.above i) :=
  P.all_open i continuous_fst (O := {q : (C × ℝ) × C | P.height i q.2 < q.1.2})
    (isOpen_lt ((P.cont i).comp continuous_snd) continuous_fst.snd)

theorem apart (i : ℕ) : Disjoint (P.below i) (P.above i) := by
  refine disjoint_left.mpr fun p hp hq ↦ ?_
  obtain ⟨t, ht⟩ := P.allows_exists i p.1
  exact (hp _ ht).asymm (hq _ ht)

theorem wall_closed (i : ℕ) : IsClosed (P.wall i) :=
  ((P.below_open i).union (P.above_open i)).isClosed_compl

theorem on_wall {x t : C} {i : ℕ} (h : P.Allows i x t) :
    (x, P.height i t) ∈ P.wall i := by
  rintro (h' | h') <;> exact (lt_irrefl _ (h' _ h))

theorem wall_eq {x t : C} {r : ℝ} {i : ℕ} (h : P.Allows i x t)
    (hx : ∀ j, x ≠ P.loc (i, j)) (hr : (x, r) ∈ P.wall i) :
    r = P.height i t := by
  rcases lt_trichotomy r (P.height i t) with he | he | he
  · exact (hr (Or.inl fun u hu ↦ (P.allows_unique hx h hu) ▸ he)).elim
  · exact he
  exact (hr (Or.inr fun u hu ↦ (P.allows_unique hx h hu) ▸ he)).elim

end Pattern

end

namespace Pattern

variable (P : Pattern)

/-- Two allowed endpoint branches strictly bracket a height. -/
def Straddles (i j : ℕ) (m : ℝ) : Prop :=
  ∃ t u, P.Allows i (P.loc (i, j)) t ∧ P.Allows i (P.loc (i, j)) u ∧
    P.height i t < m ∧ m < P.height i u

theorem exists_mid (i j : ℕ) :
    ∃ m, P.Straddles i j m ∧ ∀ k, k ≠ i → (P.loc (i, j), m) ∉ P.wall k := by
  have : PerfectSpace ℝ := perfect_real
  choose f hf using fun k ↦ P.allows_exists k (P.loc (i, j))
  let S := range fun k ↦ P.height k (f k)
  have h (t u : C) (ht : P.Allows i (P.loc (i, j)) t) (hu : P.Allows i (P.loc (i, j)) u)
      (hlt : P.height i t < P.height i u) :
      ∃ m, P.Straddles i j m ∧ ∀ k, k ≠ i → (P.loc (i, j), m) ∉ P.wall k := by
    obtain ⟨m, hm, hm'⟩ := avoid_countable isOpen_Ioo (nonempty_Ioo.mpr hlt)
      (show S.Countable from countable_range _)
    refine ⟨m, ⟨t, u, ht, hu, hm⟩, fun k hk hwall ↦ hm' ⟨k, ?_⟩⟩
    have hne (l) : P.loc (i, j) ≠ P.loc (k, l) :=
      fun h ↦ hk (congrArg Prod.fst (P.loc.injective h)).symm
    exact (P.wall_eq (hf k) hne hwall).symm
  obtain ⟨t, ht, ht'⟩ := P.jump_branch i j false
  obtain ⟨u, hu, hu'⟩ := P.jump_branch i j true
  rcases lt_trichotomy (P.height i t) (P.height i u) with hlt | he | hgt
  · exact h t u ht hu hlt
  · exact (Bool.false_ne_true
      (ht'.symm.trans ((congrFun (P.inj i he) j).trans hu'))).elim
  exact h u t hu ht hgt

/-- The height retained at this jump. -/
def mid (i j : ℕ) : ℝ := (P.exists_mid i j).choose

theorem straddles (i j : ℕ) : P.Straddles i j (P.mid i j) :=
  (P.exists_mid i j).choose_spec.1

theorem mid_pos (i j : ℕ) : 0 < P.mid i j := by
  obtain ⟨t, _, _, _, h, _⟩ := P.straddles i j
  exact (P.positive i t).trans h

theorem mid_wall (i j : ℕ) : (P.loc (i, j), P.mid i j) ∈ P.wall i := by
  obtain ⟨t, u, ht, hu, h₁, h₂⟩ := P.straddles i j
  rintro (h | h)
  · exact h₁.asymm (h _ ht)
  exact h₂.asymm (h _ hu)

theorem jump_cases {i j : ℕ} {t u : C} (ht : P.Allows i (P.loc (i, j)) t)
    (hu : P.Allows i (P.loc (i, j)) u) (h : P.height i t < P.height i u) (b : Bool) :
    b = t j ∨ b = u j := by
  have hne : t j ≠ u j := fun he ↦ h.ne (congrArg _ (P.jump_unique ht hu he))
  revert hne
  cases t j <;> cases u j <;> cases b <;> decide

theorem mid_ne (i j : ℕ) {v : C} (hv : P.Allows i (P.loc (i, j)) v) :
    P.mid i j ≠ P.height i v := by
  obtain ⟨t, u, ht, hu, h₁, h₂⟩ := P.straddles i j
  rcases P.jump_cases ht hu (h₁.trans h₂) (v j) with he | he
  · rw [P.jump_unique hv ht he]
    exact h₁.ne'
  rw [P.jump_unique hv hu he]
  exact h₂.ne

/-- The fan before identifying all points of height zero. -/
def strand : Set (C × ℝ) :=
  {p | 0 ≤ p.2 ∧ ∀ i, p ∈ P.wall i → ∃ j, p = (P.loc (i, j), P.mid i j)}

theorem bottom (x : C) : (x, 0) ∈ P.strand :=
  ⟨le_rfl, fun i h ↦ (h (Or.inl fun t _ ↦ P.positive i t)).elim⟩

theorem retained (i j : ℕ) : (P.loc (i, j), P.mid i j) ∈ P.strand := by
  refine ⟨(P.mid_pos i j).le, fun k h ↦ ?_⟩
  have hk : k = i := Classical.byContradiction fun he ↦ (P.exists_mid i j).choose_spec.2 k he h
  subst k
  exact ⟨j, rfl⟩

theorem missing {x : C} {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) :
    ∃ r ∈ Ioo a b, (x, r) ∉ P.strand := by
  obtain ⟨i, hi⟩ := P.inside ha hab
  obtain ⟨t, ht⟩ := P.allows_exists i x
  refine ⟨_, hi t, fun h ↦ ?_⟩
  obtain ⟨j, he⟩ := h.2 i (P.on_wall ht)
  obtain ⟨hx, hm⟩ := Prod.mk.inj he
  subst x
  exact P.mid_ne i j ht hm.symm

theorem generic_eq {x : C} (hx : x ∈ P.good) {i : ℕ} {t : C} (ht : P.Allows i x t)
    {r : ℝ} (hr : (x, r) ∈ P.wall i) : r = P.height i t :=
  P.wall_eq ht (fun j he ↦ hx ⟨(i, j), he.symm⟩) hr

theorem dense_strand {x : C} (hx : x ∈ P.good) {O : Set ℝ} (ho : IsOpen O)
    {r : ℝ} (hr : r ∈ O) (hpos : 0 < r) : ∃ z ∈ O, (x, z) ∈ P.strand := by
  have : PerfectSpace ℝ := perfect_real
  choose f hf using fun i ↦ P.allows_exists i x
  obtain ⟨z, ⟨hz, hz'⟩, he⟩ := avoid_countable (ho.inter isOpen_Ioi)
    ⟨r, hr, hpos⟩ (countable_range fun i ↦ P.height i (f i))
  exact ⟨z, hz, le_of_lt hz', fun i h ↦ (he ⟨i, (P.generic_eq hx (hf i) h).symm⟩).elim⟩


private theorem jump_near {i j : ℕ} {t : C} (ht : P.Allows i (P.loc (i, j)) t)
    {O : Set ℝ} (ho : IsOpen O) (h : P.height i t ∈ O) :
    ∃ V : Set C, IsOpen V ∧ P.loc (i, j) ∈ V ∧
      ∀ x ∈ V, x ∈ half (P.loc (i, j)) (t j) → ∀ u, P.Allows i x u → P.height i u ∈ O := by
  let A := {q : C × C | q.2 j ≠ t j} ∪ {q | P.height i q.2 ∈ O}
  have ha : IsOpen A := ((isOpen_discrete {b : Bool | b ≠ t j}).preimage
    (show Continuous (fun q : C × C ↦ q.2 j) from
      (continuous_apply _).comp continuous_snd)).union
    (ho.preimage ((P.cont _).comp continuous_snd))
  refine ⟨_, P.all_open i continuous_id ha, ?_, ?_⟩
  · intro u hu
    by_cases he : u j = t j
    · exact Or.inr ((P.jump_unique hu ht he).symm ▸ h)
    exact Or.inl he
  intro x hx he u hu
  have he' : u j = t j := half_unique ((hu j).resolve_left (half_ne he)) he
  exact (hx _ hu).resolve_left (not_not.mpr he')

/-- A jump has a gap on all neighbouring columns. Both extreme placements
of the gap relative to the wall occur on nearby generic columns. -/
theorem oscillation (i j : ℕ) :
    ∃ a b : ℝ, a < P.mid i j ∧ P.mid i j < b ∧
      (∃ V : Set C, IsOpen V ∧ P.loc (i, j) ∈ V ∧
        ∀ x ∈ V, x ≠ P.loc (i, j) → (x, a) ∈ P.above i ∨ (x, b) ∈ P.below i) ∧
      (∀ V : Set C, IsOpen V → P.loc (i, j) ∈ V →
        ∃ x ∈ V, x ∈ P.good ∧ (x, P.mid i j) ∈ P.above i) ∧
      ∀ V : Set C, IsOpen V → P.loc (i, j) ∈ V →
        ∃ x ∈ V, x ∈ P.good ∧ (x, P.mid i j) ∈ P.below i := by
  obtain ⟨t, u, ht, hu, h₁, h₂⟩ := P.straddles i j
  obtain ⟨a, ha, ha'⟩ := exists_between h₁
  obtain ⟨b, hb, hb'⟩ := exists_between h₂
  obtain ⟨A, hA, ha₀, ha₁⟩ := P.jump_near ht isOpen_Iio ha
  obtain ⟨B, hB, hb₀, hb₁⟩ := P.jump_near hu isOpen_Ioi hb'
  refine ⟨a, b, ha', hb, ⟨A ∩ B, hA.inter hB, ⟨ha₀, hb₀⟩, ?_⟩, ?_, ?_⟩
  · intro x hx hx'
    obtain ⟨v, hv⟩ := half_exists hx'
    rcases P.jump_cases ht hu (h₁.trans h₂) v with rfl | rfl
    · exact Or.inl (ha₁ _ hx.1 hv)
    exact Or.inr (hb₁ _ hx.2 hv)
  · intro V ho hv
    obtain ⟨x, ⟨⟨hx, hy⟩, hz⟩, hg⟩ := P.good_near
      ((ho.inter hA).inter (half_open _ (t j))) (half_near (ho.inter hA) ⟨hv, ha₀⟩ _)
    exact ⟨x, hx, hg, fun w hw ↦ lt_trans (ha₁ _ hy hz w hw) ha'⟩
  intro V ho hv
  obtain ⟨x, ⟨⟨hx, hy⟩, hz⟩, hg⟩ := P.good_near
    ((ho.inter hB).inter (half_open _ (u j))) (half_near (ho.inter hB) ⟨hv, hb₀⟩ _)
  exact ⟨x, hx, hg, fun w hw ↦ lt_trans hb (hb₁ _ hy hz w hw)⟩

theorem above_up {i : ℕ} {x : C} {r s : ℝ}
    (h : (x, r) ∈ P.above i) (hrs : r ≤ s) : (x, s) ∈ P.above i :=
  fun t ht ↦ (h t ht).trans_le hrs

theorem below_down {i : ℕ} {x : C} {r s : ℝ}
    (h : (x, s) ∈ P.below i) (hrs : r ≤ s) : (x, r) ∈ P.below i :=
  fun t ht ↦ hrs.trans_lt (h t ht)

theorem isolated {p : C × ℝ} (i : ℕ) (hp : p ∈ P.strand) (hw : p ∈ P.wall i) :
    ∃ U : Set (C × ℝ), IsOpen U ∧ p ∈ U ∧
      ∀ q ∈ P.strand, q ∈ U → q ∈ P.wall i → q = p := by
  obtain ⟨j, rfl⟩ := hp.2 i hw
  obtain ⟨a, b, ha, hb, ⟨V, ho, hv, he⟩, _, _⟩ := P.oscillation i j
  refine ⟨V ×ˢ Ioo a b, ho.prod isOpen_Ioo, ⟨hv, ha, hb⟩, ?_⟩
  intro q hq hu hq'
  obtain ⟨k, rfl⟩ := hq.2 i hq'
  by_cases hk : k = j
  · rw [hk]
  have hn : P.loc (i, k) ≠ P.loc (i, j) :=
    fun h ↦ hk (congrArg Prod.snd (P.loc.injective h))
  apply False.elim
  apply hq'
  rcases he _ hu.1 hn with h | h
  · exact Or.inr (P.above_up h hu.2.1.le)
  exact Or.inl (P.below_down h hu.2.2.le)

end Pattern

end TopologyByExample.RationalDispersion
