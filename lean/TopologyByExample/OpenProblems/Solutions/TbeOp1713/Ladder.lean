/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1713.Classes
public import TopologyByExample.OpenProblems.Solutions.TbeOp1713.Walk

/-!
# A C-sequence on `ω₁` adapted to the classes `Z n` and `D`

The C-sequence `C` on `OmegaOne`:
* `C ⊥ = ∅` and `C β = {α}` when `α ⋖ β`;
* for `δ ∈ D`, `C δ` is the range of a strictly increasing cofinal sequence whose `n`-th term
  lies in `Z n` (`lad_mem_Z`);
* for `β ∈ Z i`, `C β` is the range of a strictly increasing cofinal sequence starting with the
  natural numbers `0, 1, …, i + 2` (`lad_eq_nat`);
* for the other limits, any strictly increasing cofinal sequence.

This is the case `µ = ω` of the C-sequence of Inamdar–Rinot (arXiv:2410.08757, Lemma 6.5), in an
explicit form of the agents' own. Its key property: for `β ∈ Z i` and `ω ≤ α < β`, `C β` has at
least `i + 3` points below `α` (`le_ncard_inter_Iio`), while the `k`-th point of a ladder at a
point of `D` lies in `Z k` and has exactly `k` points of that ladder below it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Ordinal Order

namespace TopologyByExample.SpecialWalk

open OmegaOne Walks

/-- The natural number `n` as an element of `OmegaOne`. -/
noncomputable def nat (n : ℕ) : OmegaOne :=
  ofOrd n ((natCast_lt_omega0 n).trans omega0_lt_omega_one)

@[simp] theorem toOrd_nat (n : ℕ) : toOrd (nat n) = n := toOrd_ofOrd _ _

theorem nat_strictMono : StrictMono nat := fun a b h ↦ by
  rw [← toOrd_lt_toOrd, toOrd_nat, toOrd_nat]; exact_mod_cast h

theorem nat_lt_of_omega_le {β : OmegaOne} (h : ω ≤ toOrd β) (n : ℕ) : nat n < β := by
  rw [← toOrd_lt_toOrd, toOrd_nat]; exact (natCast_lt_omega0 n).trans_le h

/-- A ladder for `β` starting with the natural numbers `0, …, m - 1`, then cofinal. -/
noncomputable def ladP (β : OmegaOne) (m : ℕ) : ℕ → OmegaOne
  | 0 => if 0 < m then nat 0 else succ (enumIio β 0)
  | n + 1 => if n + 1 < m then nat (n + 1) else succ (max (ladP β m n) (enumIio β (n + 1 - m)))

open Classical in
/-- A point of `Z n` strictly between `α` and `δ` (when there is one). -/
noncomputable def pickZ (δ : OmegaOne) (n : ℕ) (α : OmegaOne) : OmegaOne :=
  if h : ∃ z ∈ Z n, α < z ∧ z < δ then Classical.choose h else α

theorem pickZ_spec {δ : OmegaOne} (hδ : δ ∈ D) (n : ℕ) {α : OmegaOne} (hα : α < δ) :
    pickZ δ n α ∈ Z n ∧ α < pickZ δ n α ∧ pickZ δ n α < δ := by
  have h := exists_mem_Z_between hδ n hα
  rw [pickZ, dite_eq_left h]
  exact Classical.choose_spec h

/-- The ladder for `δ ∈ D`: its `n`-th term lies in `Z n`. -/
noncomputable def ladD (δ : OmegaOne) : ℕ → OmegaOne
  | 0 => pickZ δ 0 (enumIio δ 0)
  | n + 1 => pickZ δ (n + 1) (max (ladD δ n) (enumIio δ (n + 1)))

open Classical in
/-- The length of the natural-number prefix of the ladder at `β`: `i + 3` for `β ∈ Z i`. -/
noncomputable def pre (β : OmegaOne) : ℕ :=
  if h : ∃ i, β ∈ Z i then Classical.choose h + 3 else 0

open Classical in
/-- The ladder at a limit `β`. -/
noncomputable def lad (β : OmegaOne) : ℕ → OmegaOne :=
  if β ∈ D then ladD β else ladP β (pre β)

open Classical in
/-- The C-sequence. -/
noncomputable def C (β : OmegaOne) : Set OmegaOne :=
  if IsLim β then range (lad β) else if h : ∃ α, α ⋖ β then {Classical.choose h} else ∅

/-! ### The D-ladders -/

theorem ladD_spec {δ : OmegaOne} (hδ : δ ∈ D) (n : ℕ) :
    ladD δ n ∈ Z n ∧ enumIio δ n < ladD δ n ∧ ladD δ n < δ := by
  have hne : (Iio δ).Nonempty := (isLim_of_mem_D hδ).1
  induction n with
  | zero => exact pickZ_spec hδ 0 (enumIio_lt hne 0)
  | succ n IH =>
    have hlt : max (ladD δ n) (enumIio δ (n + 1)) < δ := max_lt IH.2.2 (enumIio_lt hne _)
    obtain ⟨h1, h2, h3⟩ := pickZ_spec hδ (n + 1) hlt
    exact ⟨h1, (le_max_right _ _).trans_lt h2, h3⟩

theorem ladD_lt_succ {δ : OmegaOne} (hδ : δ ∈ D) (n : ℕ) : ladD δ n < ladD δ (n + 1) := by
  have hne : (Iio δ).Nonempty := (isLim_of_mem_D hδ).1
  have hlt : max (ladD δ n) (enumIio δ (n + 1)) < δ :=
    max_lt (ladD_spec hδ n).2.2 (enumIio_lt hne _)
  exact (le_max_left _ _).trans_lt (pickZ_spec hδ (n + 1) hlt).2.1

/-! ### The prefixed ladders -/

theorem ladP_lt {β : OmegaOne} (hβ : IsLim β) {m : ℕ} (hm : m = 0 ∨ ω ≤ toOrd β) (n : ℕ) :
    ladP β m n < β := by
  have hl := isSuccLimit_of_isLim hβ
  have hsucc : ∀ x, x < β → succ x < β := fun x hx ↦ by
    obtain ⟨γ, h1, h2⟩ := hβ.2 x hx
    exact (succ_le_of_lt h1).trans_lt h2
  induction n with
  | zero =>
    simp only [ladP]
    split_ifs with h
    · rcases hm with rfl | hm
      · omega
      · exact nat_lt_of_omega_le hm 0
    · exact hsucc _ (enumIio_lt hβ.1 0)
  | succ n IH =>
    simp only [ladP]
    split_ifs with h
    · rcases hm with rfl | hm
      · omega
      · exact nat_lt_of_omega_le hm _
    · exact hsucc _ (max_lt IH (enumIio_lt hβ.1 _))

theorem ladP_lt_succ (β : OmegaOne) (m n : ℕ) : ladP β m n < ladP β m (n + 1) := by
  rcases lt_or_ge (n + 1) m with h | h
  · have h' : n < m := by omega
    have e1 : ladP β m (n + 1) = nat (n + 1) := by simp [ladP, h]
    have e0 : ladP β m n = nat n := by
      cases n with
      | zero => simp [ladP, h']
      | succ k => simp [ladP, h']
    rw [e1, e0]; exact nat_strictMono (Nat.lt_succ_self n)
  · have e1 : ladP β m (n + 1) = succ (max (ladP β m n) (enumIio β (n + 1 - m))) := by
      simp [ladP, not_lt.2 h]
    rw [e1]; exact (le_max_left _ _).trans_lt (lt_succ _)

theorem lt_ladP {β : OmegaOne} (m j : ℕ) : enumIio β j < ladP β m (j + m) := by
  rcases Nat.eq_zero_or_pos (j + m) with h0 | hpos
  · have hj : j = 0 := by omega
    have hm : m = 0 := by omega
    subst hj hm
    simp [ladP]
  · obtain ⟨k, hk⟩ : ∃ k, j + m = k + 1 := ⟨j + m - 1, by omega⟩
    rw [hk]
    have hnot : ¬ k + 1 < m := by omega
    have hidx : k + 1 - m = j := by omega
    simp only [ladP, hnot, ite_false, hidx]
    exact (le_max_right _ _).trans_lt (lt_succ _)

theorem ladP_eq_nat (β : OmegaOne) {m n : ℕ} (h : n < m) : ladP β m n = nat n := by
  cases n with
  | zero => simp [ladP, h]
  | succ k => simp [ladP, h]

/-! ### The ladder at a limit -/

theorem pre_spec {β : OmegaOne} {i : ℕ} (hβ : β ∈ Z i) : pre β = i + 3 := by
  have h : ∃ i, β ∈ Z i := ⟨i, hβ⟩
  rw [pre, dite_eq_left h, eq_of_mem_Z (Classical.choose_spec h) hβ]

theorem pre_cond (β : OmegaOne) : pre β = 0 ∨ ω ≤ toOrd β := by
  by_cases h : ∃ i, β ∈ Z i
  · exact Or.inr (omega_le_of_mem_Z (Classical.choose_spec h))
  · left; rw [pre, dite_eq_right h]

theorem lad_strictMono (β : OmegaOne) : StrictMono (lad β) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  by_cases hD : β ∈ D
  · simp only [lad, hD, ite_true]; exact ladD_lt_succ hD n
  · simp only [lad, hD, ite_false]; exact ladP_lt_succ β _ n

theorem lad_lt {β : OmegaOne} (hβ : IsLim β) (n : ℕ) : lad β n < β := by
  by_cases hD : β ∈ D
  · simp only [lad, hD, ite_true]; exact (ladD_spec hD n).2.2
  · simp only [lad, hD, ite_false]; exact ladP_lt hβ (pre_cond β) n

theorem exists_lt_lad {β : OmegaOne} {α : OmegaOne} (hα : α < β) :
    ∃ n, α < lad β n := by
  obtain ⟨j, rfl⟩ := exists_enumIio_eq hα
  by_cases hD : β ∈ D
  · exact ⟨j, by simp only [lad, hD, ite_true]; exact (ladD_spec hD j).2.1⟩
  · exact ⟨j + pre β, by simp only [lad, hD, ite_false]; exact lt_ladP _ j⟩

theorem lad_mem_Z {δ : OmegaOne} (hδ : δ ∈ D) (n : ℕ) : lad δ n ∈ Z n := by
  simp only [lad, hδ, ite_true]; exact (ladD_spec hδ n).1

theorem lad_eq_nat {β : OmegaOne} {i : ℕ} (hβ : β ∈ Z i) {n : ℕ} (hn : n < i + 3) :
    lad β n = nat n := by
  have hD : β ∉ D := fun h ↦ not_mem_Z_of_mem_D h hβ
  simp only [lad, hD, ite_false]
  exact ladP_eq_nat β (by rw [pre_spec hβ]; exact hn)

/-! ### The C-sequence -/

theorem C_of_isLim {β : OmegaOne} (hβ : IsLim β) : C β = range (lad β) := by
  rw [C, ite_eq_left hβ]

theorem C_of_covBy {α β : OmegaOne} (h : α ⋖ β) : C β = {α} := by
  have hn : ¬ IsLim β := not_isLim_of_covBy h
  have he : ∃ α, α ⋖ β := ⟨α, h⟩
  rw [C, ite_eq_right hn, dite_eq_left he]
  congr 1
  have hc := Classical.choose_spec he
  exact le_antisymm (h.le_of_lt hc.lt) (hc.le_of_lt h.lt)

theorem C_bot : C ⊥ = ∅ := by
  have hn : ¬ IsLim (⊥ : OmegaOne) := not_isLim_bot
  have he : ¬ ∃ α : OmegaOne, α ⋖ ⊥ := fun ⟨α, h⟩ ↦ not_lt_bot h.lt
  rw [C, ite_eq_right hn, dite_eq_right he]

theorem C_subset (β : OmegaOne) : C β ⊆ Iio β := by
  rcases bot_or_covBy_or_isLim β with rfl | ⟨α, h⟩ | hl
  · rw [C_bot]; exact empty_subset _
  · rw [C_of_covBy h]; simpa using h.lt
  · rw [C_of_isLim hl]; rintro _ ⟨n, rfl⟩; exact lad_lt hl n

theorem isLadder_C : IsLadder C where
  subset := C_subset
  exists_ge α β h := by
    rcases bot_or_covBy_or_isLim β with rfl | ⟨γ, hγ⟩ | hl
    · exact absurd h not_lt_bot
    · exact ⟨γ, by rw [C_of_covBy hγ]; rfl, hγ.le_of_lt h⟩
    · obtain ⟨n, hn⟩ := exists_lt_lad h
      exact ⟨lad β n, by rw [C_of_isLim hl]; exact mem_range_self n, hn.le⟩
  finite_lt α β h := by
    rcases bot_or_covBy_or_isLim β with rfl | ⟨γ, hγ⟩ | hl
    · rw [C_bot]; simp
    · rw [C_of_covBy hγ]; exact (finite_singleton γ).subset inter_subset_left
    · obtain ⟨N, hN⟩ := exists_lt_lad h
      rw [C_of_isLim hl]
      refine ((finite_Iio N).image (lad β)).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      refine ⟨n, ?_, rfl⟩
      exact (lad_strictMono β).lt_iff_lt.1 (lt_trans (show lad β n < α from hn) hN)

/-- The points of `C γ` below the `k`-th point are the first `k` points. -/
theorem ncard_inter_Iio_lad {γ : OmegaOne} (hγ : IsLim γ) (k : ℕ) :
    (C γ ∩ Iio (lad γ k)).ncard = k := by
  have hmono := lad_strictMono γ
  have h : C γ ∩ Iio (lad γ k) = lad γ '' Iio k := by
    rw [C_of_isLim hγ]
    ext x; constructor
    · rintro ⟨⟨n, rfl⟩, hn⟩; exact ⟨n, hmono.lt_iff_lt.1 hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩; exact ⟨mem_range_self n, hmono hn⟩
  rw [h, ncard_image_of_injective _ hmono.injective, ncard_eq_toFinset_card']
  simp

/-- The points of `C γ` up to and including the `k`-th point are the first `k + 1` points. -/
theorem ncard_inter_Iic_lad {γ : OmegaOne} (hγ : IsLim γ) (k : ℕ) :
    (C γ ∩ Iic (lad γ k)).ncard = k + 1 := by
  have hmono := lad_strictMono γ
  have h : C γ ∩ Iic (lad γ k) = lad γ '' Iic k := by
    rw [C_of_isLim hγ]
    ext x; constructor
    · rintro ⟨⟨n, rfl⟩, hn⟩; exact ⟨n, hmono.le_iff_le.1 hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩; exact ⟨mem_range_self n, hmono.monotone hn⟩
  rw [h, ncard_image_of_injective _ hmono.injective, ncard_eq_toFinset_card']
  simp

/-- For `β ∈ Z i` and `α ≥ ω`, `C β` has at least `i + 3` points below `α`. -/
theorem le_ncard_inter_Iio {β : OmegaOne} {i : ℕ} (hβ : β ∈ Z i) {α : OmegaOne}
    (hα : ω ≤ toOrd α) (hαβ : α < β) : i + 3 ≤ (C β ∩ Iio α).ncard := by
  have hl : IsLim β := isLim_of_mem_Z hβ
  have hsub : lad β '' Iio (i + 3) ⊆ C β ∩ Iio α := by
    rintro _ ⟨n, hn, rfl⟩
    refine ⟨by rw [C_of_isLim hl]; exact mem_range_self n, ?_⟩
    rw [lad_eq_nat hβ hn]; exact nat_lt_of_omega_le hα n
  have hfin : (C β ∩ Iio α).Finite := isLadder_C.finite_lt α β hαβ
  have := ncard_le_ncard hsub hfin
  rwa [ncard_image_of_injective _ (lad_strictMono β).injective, ncard_eq_toFinset_card',
    Set.toFinset_Iio, Nat.card_Iio] at this

end TopologyByExample.SpecialWalk
