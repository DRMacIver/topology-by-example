/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Fibres.Capacity
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Extend
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Alphabet

/-!
# Independent rows inside a countable alphabet

Choose independent elements of infinite order first. Extend them to an
essential sum of cyclic groups and use a divisible alphabet to embed the
original group while retaining the chosen coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Fibres

open MixedGroups FinalRows

variable {G A J K : Type} [AddCommGroup G] [AddCommGroup A] {κ : Cardinal.{0}}

theorem family [LinearOrder J] [LinearOrder K] [WellFoundedLT J] [WellFoundedLT K]
    (hs : Supply G κ 0) (hw : ℵ₀ < κ)
    (hj : ∀ j : J, #(Iio j) < κ) (g : K → G) (hg : Surjective g) :
    ∃ f : J ⊕ₗ K → G, Independent f ∧ Essential f ∧
      ∀ j, addOrderOf (f (toLex (.inl j))) = 0 := by
  classical
  let D (i : J ⊕ₗ K) (H : AddSubgroup G) (x : G) : Prop :=
    match ofLex i with
    | .inl _ => addOrderOf x = 0
    | .inr k => g k ≠ 0 → ∃ q : ℤ, q • g k ≠ 0 ∧ q • g k ∈ H ⊔ AddSubgroup.zmultiples x
  let P (i : J ⊕ₗ K) (u : ∀ j, j < i → G) (x : G) :=
    (∀ q : ℤ, q • x ∈ before i u → q • x = 0) ∧ D i (before i u) x
  have hstep (i : J ⊕ₗ K) (u : ∀ j, j < i → G) : ∃ x, P i u x := by
    rcases i with j | k
    · have hh : #(before (toLex (.inl j) : J ⊕ₗ K) u) < κ :=
        (mk_closure _).trans_lt (max_lt (mk_range_le.trans_lt
          ((first_segment j).trans_lt (hj j))) hw)
      obtain ⟨x, -, -, hx⟩ := hs _ hh
      refine ⟨x, fun q hq ↦ ?_, ?_⟩
      · rw [show q = 0 from by simpa using hx q hq, zero_smul]
      have h0 := hx (addOrderOf x) (by
        rw [natCast_zsmul, addOrderOf_nsmul_eq_zero]
        exact zero_mem _)
      change addOrderOf x = 0
      simpa using h0
    · let H := before (toLex (.inr k) : J ⊕ₗ K) u
      by_cases he : ∀ q : ℤ, q • g k ∈ H → q • g k = 0
      · refine ⟨g k, he, fun hk ↦ ⟨1, by simpa using hk, ?_⟩⟩
        rw [one_smul]
        exact (le_sup_right : AddSubgroup.zmultiples (g k) ≤ H ⊔ AddSubgroup.zmultiples (g k))
          (AddSubgroup.mem_zmultiples _)
      push Not at he
      obtain ⟨q, hq, hne⟩ := he
      exact ⟨0, fun _ _ ↦ smul_zero _, fun _ ↦ ⟨q, hne,
        (le_sup_left : H ≤ H ⊔ AddSubgroup.zmultiples 0) hq⟩⟩
  obtain ⟨f, hf⟩ := recursive_choice P (fun i u _ ↦ hstep i u)
  refine ⟨f, fun i ↦ (hf i).1, ?_, fun j ↦ (hf (toLex (.inl j))).2⟩
  intro x hx
  obtain ⟨k, rfl⟩ := hg x
  let i : J ⊕ₗ K := toLex (.inr k)
  obtain ⟨q, hq, hmem⟩ := (hf i).2 hx
  have hle : before i (fun j _ ↦ f j) ⊔ AddSubgroup.zmultiples (f i) ≤
      AddSubgroup.closure (range f) := by
    apply sup_le
    · apply AddSubgroup.closure_mono
      rintro _ ⟨j, rfl⟩
      exact mem_range_self _
    · exact AddSubgroup.zmultiples_le.mpr (AddSubgroup.subset_closure (mem_range_self _))
  exact ⟨q, hq, hle hmem⟩

theorem rows [DivisibleBy A ℤ] (hs : Supply G κ 0) (hw : ℵ₀ < κ)
    (hg : #G ≤ capacity κ) (a : ℕ → A) (ha : ∀ n, n ≠ 1 → addOrderOf (a n) = n)
    (hj : #J ≤ κ) :
    ∃ (I : Type) (_ : #I ≤ capacity κ) (u : J ↪ I) (e : G →+ (I →₀ A)),
      Injective e ∧ ∀ j, ∃ x, e x = Finsupp.single (u j) (a 0) := by
  classical
  let L := κ.ord.ToType
  let K := (#G).ord.ToType
  have hl : #L = κ := mk_ord_toType _
  have hk : #K = #G := mk_ord_toType _
  obtain ⟨b⟩ := (Cardinal.le_def _ _).mp (hj.trans_eq hl.symm)
  obtain ⟨g⟩ := Cardinal.eq.mp hk
  have hi (i : L) : #(Iio i) < κ := (mk_Iio_lt i (by simp [L])).trans_eq hl
  obtain ⟨f, hf, he, hm⟩ := family hs hw hi g g.surjective
  let v (j : L ⊕ₗ K) := if addOrderOf (f j) = 1 then 0 else a (addOrderOf (f j))
  have hv (j) : addOrderOf (f j) = addOrderOf (v j) := by
    unfold v
    split
    · rename_i h1
      rw [h1, addOrderOf_zero]
    · rename_i hn
      exact (ha _ hn).symm
  obtain ⟨e, hin, h⟩ := FinalRows.embed hf he (Embedding.refl _) v hv
  let u : J ↪ L ⊕ₗ K :=
    ⟨fun j ↦ toLex (.inl (b j)), fun _ _ h ↦ b.injective (Sum.inl.inj (toLex.injective h))⟩
  refine ⟨_, ?_, u, e, hin, fun j ↦ ⟨f (u j), ?_⟩⟩
  · change #(L ⊕ K) ≤ capacity κ
    have hκ : κ ≤ capacity κ := (cantor _).le.trans (cantor _).le
    rw [mk_sum, lift_id, lift_id, hl, hk]
    exact add_le_of_le (hw.le.trans hκ) hκ hg
  rw [h]
  have hz : addOrderOf (f (u j)) = 0 := hm (b j)
  simp only [v, hz, Embedding.refl_apply, ite_eq_right (show (0 : ℕ) ≠ 1 by decide)]

end TopologyByExample.OpenProblems.Resolved.Fibres
