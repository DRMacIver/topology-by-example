/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallCancellation.Pieces
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# The small cancellation theorem

Between corners of valence greater than two, the partners of the
successive sides of a face trace out the same word in the reverse
direction. Each such arc is a piece. The piece and circuit bounds
now give local curvature inequalities and exclude spherical reduced
diagrams.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology.Identities

/-! ## Pieces in a reduced diagram

A stretch between corners of valence other than two is read in
reverse order along its partner. It forms a single piece, so one
full turn has at least as many such corners as required by C(p).
-/

section

open Function

variable {I J G S : Type} {W : J → List (I × Bool)}
variable {F : Faces W G S} {E : F.Dart → F.Dart} {p : ℕ}

namespace Cancellation

open TopologyByExample.PresentationHomology.Identities.Flag

/-- A corner through which consecutive paired letters need not continue
to match. The other corners have vertex period one or two. -/
def Wide (F : Faces W G S) (E : F.Dart → F.Dart) (d : F.Dart) : Prop :=
  F.swivel E (F.swivel E d) ≠ d

private theorem iterate_next (d : F.Dart) (n : ℕ) :
    F.next^[n] d = ⟨d.1, (turn (F.pos d.1))^[n] d.2⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply', ih, iterate_succ_apply']
    rfl

private theorem flag_iterate (d : F.Dart) (n : ℕ) :
    next^[n] (F.flag d) = F.flag (F.next^[n] d) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, iterate_succ_apply', F.flag_next]

open scoped Fin.NatCast

private theorem turn_iterate {n : ℕ} (b : Bool) (k : Fin n) (m : ℕ) :
    have := k.neZero
    (turn b)^[m] k = cond b (k + (m : Fin n)) (k - (m : Fin n)) := by
  have := k.neZero
  induction m with
  | zero => cases b <;> simp
  | succ m ih =>
    rw [iterate_succ_apply', ih]
    cases b <;> simp [turn, finRotate_apply, finRotate_symm_apply, add_assoc, sub_add_eq_sub_sub]

private theorem next_full (d : F.Dart) :
    F.next^[size (F.flag d)] d = d := by
  have := d.2.neZero
  rw [iterate_next, turn_iterate]
  change Sigma.mk d.1 (cond (F.pos d.1) (_ + ((W (F.index d.1)).length : F.Pos d.1))
    (_ - ((W (F.index d.1)).length : F.Pos d.1))) = d
  simp [Faces.Pos]

private theorem turn_bijective {n : ℕ} (b : Bool) (k : Fin n) :
    Bijective (fun i : Fin n ↦ (turn b)^[i.val + 1] k) := by
  have := k.neZero
  refine (Fintype.bijective_iff_injective_and_card _).2 ⟨?_, rfl⟩
  intro i j h
  dsimp only at h
  rw [iterate_succ_apply', iterate_succ_apply', Equiv.apply_eq_iff_eq,
    turn_iterate, turn_iterate] at h
  cases b <;> simpa using h

open scoped Classical in
/-- Indicator for corners of vertex period at least three. -/
def markWide (F : Faces W G S) (E : F.Dart → F.Dart) (d : F.Dart) : ℕ :=
  if Wide F E d then 1 else 0

private def count (E : F.Dart → F.Dart) (d : F.Dart) (m : ℕ) : ℕ :=
  ∑ i ∈ Finset.range m, markWide F E (F.next^[i + 1] d)

private theorem count_full (d : F.Dart) :
    count E d (size (F.flag d)) = ∑ k : F.Pos d.1, markWide F E ⟨d.1, k⟩ := by
  rw [count, ← Fin.sum_univ_eq_sum_range]
  let e := Equiv.ofBijective _ (turn_bijective (F.pos d.1) d.2)
  rw [← Equiv.sum_comp e (fun k ↦ markWide F E ⟨d.1, k⟩)]
  apply Finset.sum_congr rfl
  intro i _
  rw [iterate_next]
  rfl

section

variable [Group G] {a : I → G} (D : ClosedDiagram a F E)
include D

private theorem narrow (d : F.Dart) (h : ¬ Wide F E (F.next d)) :
    E (F.next d) = F.prev (E d) := by
  have h' := not_not.mp h
  rw [Faces.swivel, Faces.swivel, F.prev_next] at h'
  rw [← h', D.twice _]

private theorem paired (d : F.Dart) (n : ℕ)
    (h : ∀ i, 0 < i → i ≤ n → ¬ Wide F E (F.next^[i] d)) :
    next^[n] (reverse (F.flag (E d))) = reverse (F.flag (E (F.next^[n] d))) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have e := h (n + 1) (by omega) le_rfl
    rw [iterate_succ_apply'] at e
    rw [iterate_succ_apply', ih (fun i hi he ↦ h i hi (by omega)), next_reverse,
      iterate_succ_apply', narrow D _ e, F.flag_prev]

theorem arc_piece (hr : F.Reduced E) (hc : C W p) (hp : 2 ≤ p)
    (d : F.Dart) (m : ℕ) (hm : 0 < m) (hb : m ≤ size (F.flag d))
    (h : ∀ i, 0 < i → i < m → ¬ Wide F E (F.next^[i] d)) :
    Piece (F.flag d) m := by
  refine hc.piece hp (y := reverse (F.flag (E d))) (fun e ↦ hr d (congrArg Prod.fst e)) hm hb ?_
  intro i hi
  rw [flag_iterate, paired D _ _ (fun j hj he ↦ h j hj (he.trans_lt hi)),
    symbol_reverse, F.symbol_flag, F.symbol_flag, D.opposite, flip_twice _]

theorem exists_wide (hr : F.Reduced E) (hc : C W p) (hp : 2 ≤ p)
    (hy : Cyclic W) (s : S) : ∃ k : F.Pos s, Wide F E ⟨s, k⟩ := by
  by_contra! h
  let d : F.Dart := ⟨s, ⟨0, hy.1 _⟩⟩
  apply hc.not_whole hp (F.flag d)
  refine arc_piece D hr hc hp d _ (size_pos _) le_rfl ?_
  intro i _ _
  rw [iterate_next]
  exact h _

private theorem scan (hr : F.Reduced E) (hc : C W p) (hp : 2 ≤ p)
    (d : F.Dart) (m : ℕ) (hm : m ≤ size (F.flag d)) :
    ∃ u ≤ m, Parts (F.flag d) u (count E d m) ∧
      ∀ i, u < i → i ≤ m → ¬ Wide F E (F.next^[i] d) := by
  induction m with
  | zero =>
    simp only [count, Finset.range_zero, Finset.sum_empty]
    exact ⟨0, le_rfl, Parts.empty _, fun _ h he ↦ (h.not_ge he).elim⟩
  | succ m ih =>
    obtain ⟨u, hu, t, he⟩ := ih (by omega)
    rw [show count E d (m + 1) = count E d m + markWide F E (F.next^[m + 1] d)
      from Finset.sum_range_succ _ _]
    by_cases h : Wide F E (F.next^[m + 1] d)
    · rw [markWide, ite_eq_left h]
      refine ⟨_, le_rfl, ?_, fun _ h he ↦ (h.not_ge he).elim⟩
      have b : Piece (next^[u] (F.flag d)) (m + 1 - u) := by
        rw [flag_iterate]
        refine arc_piece D hr hc hp _ _ (by omega) ?_ ?_
        · rw [← flag_iterate, size_iterate]
          omega
        intro i hi hj
        rw [← iterate_add_apply]
        exact he _ (by omega) (by omega)
      have ht := t.snoc b
      rwa [Nat.add_sub_of_le (by omega : u ≤ m + 1)] at ht
    · rw [markWide, ite_eq_right h, add_zero]
      refine ⟨u, by omega, t, fun i hi hj ↦ ?_⟩
      rcases lt_or_eq_of_le hj with he' | rfl
      · exact he _ hi (by omega)
      exact h

/-- The number of wide corners on any face is at least p. -/
theorem face_count (hr : F.Reduced E) (hc : C W p) (hp : 2 ≤ p)
    (hy : Cyclic W) (s : S) : p ≤ ∑ k : F.Pos s, markWide F E ⟨s, k⟩ := by
  obtain ⟨k, hk⟩ := exists_wide D hr hc hp hy s
  let d : F.Dart := ⟨s, k⟩
  rw [← count_full (E := E) d]
  apply hc (F.flag d)
  obtain ⟨u, hu, t, he⟩ := scan D hr hc hp d _ le_rfl
  rcases lt_or_eq_of_le hu with h | rfl
  · exact (he _ h le_rfl (by rw [next_full]; exact hk)).elim
  exact t

end

end Cancellation

end

/-! ## The small cancellation criterion for asphericity

Give a corner weight one if it belongs to a vertex of degree two
and 2/q otherwise. The C(p) condition gives the face bound and
the T(q) condition the vertex bound. Comparing their totals excludes
a nonempty reduced diagram when 2p + 2q ≤ pq.
-/

section

open Function

variable {I J G S : Type} {W : J → List (I × Bool)}
variable {F : Faces W G S} {E : F.Dart → F.Dart} {p q : ℕ}

namespace Cancellation

open TopologyByExample.PresentationHomology.Identities.Flag

/-- Small cancellation with the given lower bounds on piece count
and length of a link circuit with more than two corners. -/
structure Test (W : J → List (I × Bool)) (p q : ℕ) : Prop where
  cyclic : Cyclic W
  pieces : C W p
  turns : T W q
  hp : 2 ≤ p
  hq : 3 ≤ q
  bound : 2 * p + 2 * q ≤ p * q

namespace Test

variable (h : Test W p q)

private def weight (E : F.Dart → F.Dart) (q : ℕ) (d : F.Dart) : ℚ :=
  1 - markWide F E d * (1 - 2 / (q : ℚ))

private theorem degree_two {d : F.Dart} (e : F.swivel E (F.swivel E d) = d) :
    weight E q d = 1 := by
  simp [weight, markWide, Wide, e]

include h

private theorem q_bound : (2 : ℚ) ≤ q := by
  exact_mod_cast (show 2 ≤ q from le_trans (by decide) h.hq)

private theorem q_pos : (0 : ℚ) < q := lt_of_lt_of_le (by norm_num) h.q_bound

private theorem ratio_le_one : 2 / (q : ℚ) ≤ 1 := by
  rw [div_le_iff₀ h.q_pos, one_mul]
  exact h.q_bound

private theorem lower (d : F.Dart) : 2 / (q : ℚ) ≤ weight E q d := by
  unfold weight markWide
  split
  · simp
  · simpa using h.ratio_le_one

private theorem upper : 2 ≤ (p : ℚ) * (1 - 2 / (q : ℚ)) := by
  have he : (2 : ℚ) * p + 2 * q ≤ (p : ℚ) * q := by exact_mod_cast h.bound
  rw [mul_sub, mul_one, ← mul_div_assoc, le_sub_comm, div_le_iff₀ h.q_pos]
  linarith

variable [Group G] {a : I → G} (D : ClosedDiagram a F E) (hr : F.Reduced E)

include D hr

private theorem vertex (n : ℕ) (hn : 0 < n) (l : Fin n → F.Dart)
    (hl : ∀ i, l (finRotate _ i) = F.swivel E (l i)) :
    2 ≤ ∑ i, weight E q (l i) := by
  have ht : Circuit (F.flag ∘ l) := by
    intro i
    rw [comp_apply, comp_apply, hl]
    exact D.hop hr _
  match n with
  | 0 => omega
  | 1 => exact (h.cyclic.2 (F.flag (l 0)) (ht 0).1).elim
  | 2 =>
    have h0 : l 1 = F.swivel E (l 0) := hl 0
    have h1 : l 0 = F.swivel E (l 1) := hl 1
    rw [Fin.sum_univ_two,
      degree_two (d := l 0) (by rw [← h0, ← h1]),
      degree_two (d := l 1) (by rw [← h1, ← h0])]
    norm_num
  | n + 3 =>
    have he : q ≤ n + 3 := le_of_not_gt fun hq ↦ h.turns _ (by omega) hq _ ht
    refine le_trans ?_ (Finset.sum_le_sum (s := Finset.univ) fun i _ ↦ h.lower (E := E) (l i))
    rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← mul_div_assoc,
      le_div_iff₀ h.q_pos, mul_comm]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast he) (by norm_num)

private theorem face (s : S) :
    (∑ k : F.Pos s, weight E q ⟨s, k⟩) ≤ ((W (F.index s)).length : ℚ) - 2 := by
  unfold weight
  rw [Finset.sum_sub_distrib, ← Finset.sum_mul, ← Nat.cast_sum, Finset.sum_const,
    Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
  apply sub_le_sub_left
  exact h.upper.trans (mul_le_mul_of_nonneg_right
    (by exact_mod_cast face_count D hr h.pieces h.hp h.cyclic s)
    (sub_nonneg.mpr h.ratio_le_one))

theorem excludes [Finite S] [Nonempty S] : False := by
  obtain ⟨s⟩ := ‹Nonempty S›
  have : Nonempty F.Dart := ⟨⟨s, ⟨0, h.cyclic.1 _⟩⟩⟩
  exact D.impossible (weight E q) (fun _ hn l _ hl ↦ h.vertex D hr _ hn l hl) (h.face D hr)

omit D hr in
/-- The small cancellation criterion gives independence over the
integral group ring. -/
theorem injective {r : J → FreeGroup I} (e : Presents a r)
    (hw : ∀ j, r j = FreeGroup.mk (W j)) : Injective (boundary ℤ a r) :=
  injective_of_reduced e hw fun _ _ D hr ↦ h.excludes D hr

end Test

theorem c_six (hy : Cyclic W) (hc : C W 6) : Test W 6 3 :=
  ⟨hy, hc, t_three _, by decide, by decide, by decide⟩

theorem c_four (hy : Cyclic W) (hc : C W 4) (ht : T W 4) : Test W 4 4 :=
  ⟨hy, hc, ht, by decide, by decide, by decide⟩

theorem c_three (hy : Cyclic W) (hc : C W 3) (ht : T W 6) : Test W 3 6 :=
  ⟨hy, hc, ht, by decide, by decide, by decide⟩

theorem sixth (hy : Cyclic W) (hc : Ratio W 6) : Test W 6 3 :=
  c_six hy (hc.count.mono (by decide))

end Cancellation

end

end TopologyByExample.PresentationHomology.Identities
