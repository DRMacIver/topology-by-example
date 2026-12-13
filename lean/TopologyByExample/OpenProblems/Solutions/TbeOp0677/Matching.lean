/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0677.Group

/-!
# Matching the later point on countably many coordinates

Fix one additive functional and one column. We can replace the column by a
vector with the same value under the functional, agreeing on all root rows
and nonzero everywhere else. This uses three summands and only two possible
output values.

For a family of points and countable sets of tests, apply the pattern theorem
to the unions of the supports and the tests. Thin to make both the point values
and the replacement matrices constant in the common enumeration. The pattern
theorem now realizes the required nonzero entries between two different blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

private theorem replace_column (f : (Index → Pair) →+ ZMod 2) (R : Set Index)
    (x : Index → Pair) :
    ∃ y, EqOn y x R ∧ (∀ α ∉ R, y α ≠ 0) ∧ f y = f x := by
  let good (α : Index) (z : Pair) := (α ∈ R → z = x α) ∧ (α ∉ R → z ≠ 0)
  have h (α : Index) : ∃ a b d, good α a ∧ good α b ∧ good α d ∧ a + b + d = x α := by
    by_cases hg : good α (x α)
    · exact ⟨_, _, _, hg, hg, hg, (by decide : ∀ z : Pair, z + z + z = z) _⟩
    have hx : x α = 0 := by_contra fun hn ↦ hg ⟨fun _ ↦ rfl, fun _ ↦ hn⟩
    have hr : α ∉ R := fun hr ↦ hg ⟨fun _ ↦ rfl, fun hn ↦ (hn hr).elim⟩
    refine ⟨(0, 1), (1, 0), (1, 1), ?_, ?_, ?_, ?_⟩
    · exact ⟨fun h ↦ (hr h).elim, fun _ ↦ by decide⟩
    · exact ⟨fun h ↦ (hr h).elim, fun _ ↦ by decide⟩
    · exact ⟨fun h ↦ (hr h).elim, fun _ ↦ by decide⟩
    · rw [hx]
      decide
  choose a b d ha hb hd he using h
  have hv : f a + f b + f d = f x := by
    rw [← map_add, ← map_add, (show a + b + d = x from funext he)]
  have bit : ∀ s t u : ZMod 2, s = s + t + u ∨ t = s + t + u ∨ u = s + t + u := by decide
  rw [← hv]
  rcases bit (f a) (f b) (f d) with h | h | h
  · exact ⟨a, fun {i} ↦ (ha i).1, fun i ↦ (ha i).2, h⟩
  · exact ⟨b, fun {i} ↦ (hb i).1, fun i ↦ (hb i).2, h⟩
  · exact ⟨d, fun {i} ↦ (hd i).1, fun i ↦ (hd i).2, h⟩

private theorem encode_entries : ∃ e : Pair → unitInterval, ∀ z ≠ 0, (decode (e z)).val = z := by
  have h (z : Pair) : ∃ r : unitInterval, z ≠ 0 → (decode r).val = z := by
    by_cases hz : z = 0
    · exact ⟨0, fun h ↦ (h hz).elim⟩
    obtain ⟨r, hr⟩ := decode_surjective ⟨z, hz⟩
    exact ⟨r, fun _ ↦ congrArg Subtype.val hr⟩
  exact Classical.axiomOfChoice h

private theorem countable_table {A B : Type} [Countable A] [Countable B] :
    #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right (mk_le_aleph0.trans aleph0_lt_continuum.le)).trans
    ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans continuum_power_aleph0.le)

/-- An earlier point agrees with a later point on all the later point's tests. -/
public theorem match_points {c : Index → Index → unitInterval} (hc : Patterns c)
    (x : Index → G c) (F : Index → Set Index) (hF : ∀ i, (F i).Countable) :
    ∃ i j, i < j ∧ EqOn (x i).val (x j).val (F j) := by
  choose H hH hx using fun i ↦
    (show ∃ S : Set Index, S.Countable ∧ (x i).val ∈ piece c S from (x i).property)
  choose f hf hfx using hx
  let U (i : Index) := insert i (H i ∪ F i)
  obtain ⟨T, R, P, hp, a, ht, hr, hR, ha, hcross⟩ :=
    hc U (fun i ↦ ((hH i).union (hF i)).insert i) (fun _ ↦ mem_insert _ _)
  have := hr.to_subtype
  let J := ↥R ⊕ P
  let b (i : Index) : J → Index := Sum.elim Subtype.val (a i)
  choose y hy hn he using fun i β ↦ replace_column (f i) R (column c β)
  let values (i : Index) (s : J) := (x i).val (b i s)
  let matrix (i : Index) (p : J × J) := y i (b i p.1) (b i p.2)
  let test (i : Index) := (values i, matrix i)
  have hcard : #((J → ZMod 2) × (J × J → Pair)) < L := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_of_le aleph0_lt_continuum.le countable_table countable_table).trans_lt
      ((Order.lt_succ 𝔠).trans ((Order.lt_succ K).trans (Order.lt_succ M)))
  obtain ⟨⟨v, z⟩, hs⟩ := thin ht test hcard
  obtain ⟨e, henc⟩ := encode_entries
  let m (u p : P) := e (z (.inr p, .inr u))
  obtain ⟨i, hi, j, hj, hij, hm⟩ := hcross _ inter_subset_left hs m
  have hvi : values i = v := congrArg Prod.fst (show test i = (v, z) from hi.2)
  have hvj : values j = v := congrArg Prod.fst (show test j = (v, z) from hj.2)
  have hzi : matrix i = z := congrArg Prod.snd (show test i = (v, z) from hi.2)
  have hzj : matrix j = z := congrArg Prod.snd (show test j = (v, z) from hj.2)
  have hv := congrFun (hvi.trans hvj.symm)
  refine ⟨i, j, hij, ?_⟩
  intro β hβ
  have hb : β ∈ U j := mem_insert_of_mem _ (Or.inr hβ)
  rw [(ha j hj.1).1] at hb
  rcases hb with h | ⟨p, rfl⟩
  · exact hv (.inl ⟨β, h⟩)
  refine Eq.trans ?_ (hv (.inr p))
  change (x i).val (a j p) = (x i).val (a i p)
  rw [hfx, hfx, ← he i (a i p)]
  apply hf
  intro α hα
  have hu : α ∈ U i := mem_insert_of_mem _ (Or.inl hα)
  rw [(ha i hi.1).1] at hu
  rcases hu with hr' | ⟨u, rfl⟩
  · exact ((hy j (a j p) hr').symm).trans
      (congrFun (hzj.trans hzi.symm) (.inr p, .inl ⟨α, hr'⟩))
  have hne : a i u ∉ R := fun h ↦ ((ha i hi.1).2.2 u).not_gt (hR i hi.1 _ h)
  rw [column, ite_eq_left (hm u p).1, (hm u p).2]
  unfold m
  rw [← hzi]
  exact henc _ (hn i (a i p) (a i u) hne)

end TopologyByExample.OpenProblems.Solutions.TbeOp0677
