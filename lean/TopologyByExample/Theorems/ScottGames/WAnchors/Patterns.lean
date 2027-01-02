/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Adjoin

/-!
# Two mutually exclusive finite requirements at each cell

Allow rows that are narrow at some strictly positive height. Every single
token can occur, but finitely many tokens have to be incompatible. Otherwise
one membership limit would contain every packet at that cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

open PacketScott

/-- The occupied entries of a cell. -/
abbrev EntrySet := Set (Entry Level)
/-- A finite set of required entries in one cell. -/
abbrev Pattern := Finset (Entry Level)

/-- The pattern fits a narrow bound at some positive height. -/
def Possible (c : Cell) (F : Pattern) :=
  ∃ t : ℚ, 0 < t ∧ ∃ D, grid.narrow t c D ∧ ∀ z ∈ F, z ∈ D

theorem possible_one (c : Cell) (z : Entry Level) : Possible c {z} := by
  refine ⟨1, zero_lt_one, packet z.1, grid.lower (by norm_num : (1 : ℚ) < 2)
    (grid.one _ _ _), ?_⟩
  rintro _ hz
  exact congrArg Prod.fst (Finset.mem_singleton.mp hz)

theorem impossible (c : Cell) : ∃ F, ¬Possible c F := by
  classical
  by_contra! hn
  choose t ht D hd he using hn
  let f := Ultrafilter.of (atTop : Filter Pattern)
  have hm : grid.narrow 0 c (limSet f D) :=
    grid.limit f D fun F ↦ grid.lower (ht F) (grid.widen (hd F))
  obtain ⟨a, ha⟩ := rank_bound (grid.widen hm)
  apply lt_irrefl a
  let i : Bit := (0, 0)
  apply ha (a, i)
  change ∀ᶠ F in (f : Filter Pattern), (a, i) ∈ D F
  apply Filter.Eventually.filter_mono (Ultrafilter.of_le _)
  exact (eventually_ge_atTop ({(a, i)} : Pattern)).mono fun F h ↦
    he F _ (h (Finset.mem_singleton_self _))

open scoped Classical in
/-- A finite positive condition is possible by itself. Adding one
more token makes it impossible. -/
structure Switch (c : Cell) where
  /-- A pattern we can force. -/
  first : Pattern
  /-- One more entry that would make the pattern impossible. -/
  last : Entry Level
  yes : Possible c first
  no : ¬Possible c (insert last first)

theorem switch_exists (c : Cell) : Nonempty (Switch c) := by
  classical
  have h : ∃ n : ℕ, ∃ F : Pattern, F.card = n ∧ ¬Possible c F := by
    obtain ⟨F, hf⟩ := impossible c
    exact ⟨_, F, rfl, hf⟩
  obtain ⟨F, he, hF⟩ := Nat.find_spec h
  have hn : F.Nonempty := by
    by_contra! hx
    apply hF
    subst F
    exact ⟨1, zero_lt_one, ∅, grid.zero _ _, by simp⟩
  obtain ⟨z, hz⟩ := hn
  refine ⟨F.erase z, z, ?_, ?_⟩
  · by_contra hf
    exact (Finset.card_erase_lt_of_mem hz).not_ge (he.trans_le
      (Nat.find_min' h ⟨F.erase z, rfl, hf⟩))
  simpa [Finset.insert_erase hz]

section
omit [Resources]

/-- A strictly decreasing sequence of positive rationals tending to zero. -/
def q : ℕ → ℚ := (exists_seq_strictAnti_tendsto (0 : ℚ)).choose

theorem q_anti : StrictAnti q := (exists_seq_strictAnti_tendsto (0 : ℚ)).choose_spec.1

theorem q_pos (n) : 0 < q n := (exists_seq_strictAnti_tendsto (0 : ℚ)).choose_spec.2.1 n

theorem small {t : ℚ} (ht : 0 < t) : ∀ᶠ n in atTop, q n < t :=
  (tendsto_order.mp (exists_seq_strictAnti_tendsto (0 : ℚ)).choose_spec.2.2).2 _ ht

/-- The cell for the nth test. -/
def cell (n : ℕ) : Cell := (q n, 0)

theorem cell_inj : Function.Injective cell :=
  fun _ _ h ↦ q_anti.injective (congrArg Prod.fst h)

end

/-- A finite witness to the obstruction in the nth test cell. -/
def sw (n : ℕ) : Switch (cell n) := Classical.choice (switch_exists _)

/-- The profile contains every specified entry in the nth test cell. -/
def has (E : Board Level) (n : ℕ) (F : Pattern) := ∀ z ∈ F, (cell n, z) ∈ E

/-- Every finite positive demand in the profile is possible at some positive height. -/
def clean (E : Board Level) :=
  ∀ c F, (∀ z ∈ F, (c, z) ∈ E) → Possible c F

theorem clean.omit {E : Board Level} (h : clean E) (n : ℕ)
    (he : has E n (sw n).first) : (cell n, (sw n).last) ∉ E := by
  classical
  intro ha
  apply (sw n).no
  apply h
  intro z hz
  rcases Finset.mem_insert.mp hz with rfl | hz
  · exact ha
  exact he _ hz

theorem clean_above (x : Space) (hx : 0 < x.ht) : clean x.E := by
  intro c F h
  obtain ⟨t, ht, ht'⟩ := exists_between hx
  exact ⟨t, ht, _, (x.strict ht').2 c, h⟩

/-- The finite conditions forbidding simultaneous membership persist
in membership limits. -/
theorem clean_limit {ι : Type} (f : Ultrafilter ι) (u : ι → Board Level)
    (h : ∀ i, clean (u i)) : clean (limSet f u) := by
  intro c F he
  have hx : ∀ᶠ i in (f : Filter ι), ∀ z ∈ F, (c, z) ∈ u i :=
    (eventually_all_finset F).mpr fun z hz ↦ he z hz
  obtain ⟨i, hi⟩ := hx.exists
  exact h i c F hi

/-- A predecessor of positive height can enforce finitely many
independent positive conditions at previously empty cells. -/
theorem force_at {ι : Type} (x : Space) (hx : 0 < x.ht) (c₀ : ι → Cell) (F : ι → Pattern)
    (h : ∀ n, Possible (c₀ n) (F n)) (J : Finset ι) (hinj : InjOn c₀ J)
    (hj : ∀ n ∈ J, 0 < (c₀ n).1 ∧ ∀ z, (c₀ n, z) ∉ x.E) :
    ∃ y : Space, 0 < y.ht ∧ y ≤ x ∧ ∀ n ∈ J, ∀ z ∈ F n, (c₀ n, z) ∈ y.E := by
  choose t ht D hd hm using h
  obtain ⟨k, hk, hk'⟩ := ((small hx).and ((eventually_all_finset J).mpr
    fun n hn ↦ (small (ht n)).and (small (hj n hn).1))).exists
  let E := x.E ∪ {z : Token Level | ∃ n ∈ J, z.1 = c₀ n ∧ z.2 ∈ D n}
  have he : Strict grid (q k) E := by
    constructor
    · rintro z (hz | ⟨n, hn, e, _⟩)
      · exact (x.strict hk).1 _ hz
      exact (hk' n hn).2.trans_eq (congrArg Prod.fst e.symm)
    intro c
    by_cases hc : ∃ n ∈ J, c = c₀ n
    · obtain ⟨n, hn, rfl⟩ := hc
      have eq : row E (c₀ n) = D n := by
        ext a
        refine ⟨?_, fun h' ↦ Or.inr ⟨n, hn, rfl, h'⟩⟩
        rintro (ha | ⟨m, hm, e, ha⟩)
        · exact ((hj _ hn).2 a ha).elim
        obtain rfl := hinj hn hm e
        exact ha
      rw [eq]
      exact grid.lower (hk' n hn).1 (grid.widen (hd n))
    have eq : row E c = row x.E c := by
      ext a
      refine ⟨?_, fun h' ↦ Or.inl h'⟩
      rintro (ha | ⟨n, hn, e, _⟩)
      · exact ha
      exact (hc ⟨n, hn, e⟩).elim
    rw [eq]
    exact (x.strict hk).2 _
  exact ⟨chosenLabel he, q_pos k, fun _ hz ↦ Or.inr (Or.inl hz),
    fun n hn z hz ↦ Or.inr (Or.inr ⟨n, hn, rfl, hm n z hz⟩)⟩

theorem force (x : Space) (hx : 0 < x.ht) (F : ℕ → Pattern)
    (h : ∀ n, Possible (cell n) (F n)) (J : Finset ℕ) (hj : ∀ n ∈ J, q n < x.ht) :
    ∃ y : Space, 0 < y.ht ∧ y ≤ x ∧ ∀ n ∈ J, has y.E n (F n) :=
  force_at x hx cell F h J cell_inj.injOn fun n hn ↦
    ⟨q_pos n, fun _ ha ↦ (hj _ hn).not_ge (x.bounds.2.2.1 _ ha)⟩

end TopologyByExample.WAnchors
