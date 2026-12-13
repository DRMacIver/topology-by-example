/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Separation.Connected

/-!
# Dense label families on two coordinate projections

Each nonempty basis open set is assigned two labels over fresh carrier points.
The two assignments correspond to the two coordinate projections. Labels above
the marked set are included separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

private theorem dense_compl_countable {Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    [PreconnectedSpace Y] [Nontrivial Y] {S : Set Y} (hS : S.Countable) : Dense Sᶜ := by
  let : ConnectedSpace Y :=
    { isPreconnected_univ := isPreconnected_univ, toNonempty := inferInstance }
  let : Countable S := hS.to_subtype
  have h : Dense (⋂ s : S, ({s.val} : Set Y)ᶜ) :=
    dense_iInter_of_isOpen (fun _ ↦ isClosed_singleton.isOpen_compl)
      (fun s ↦ dense_compl_singleton s.val)
  refine h.mono fun y hy hys ↦ ?_
  have hm : y ∈ ({y} : Set Y)ᶜ := mem_iInter.mp hy (⟨y, hys⟩ : S)
  exact hm rfl

/-- Choose matched labels over distinct carrier points so that each coordinate
projection is used on a dense family of left labels. -/
theorem exists_labels {L R Y : Type} [TopologicalSpace L] [PolishSpace L]
    [TopologicalSpace Y] [PolishSpace Y] [PreconnectedSpace Y] [Nontrivial Y]
    {T : Set Y} (ht : T.Countable) {q : R → Y} {a b : L → R}
    (hopen : IsOpenMap (q ∘ a)) (he : q ∘ a = q ∘ b) (hs : Surjective (q ∘ a))
    (hu : ∀ y ∈ T, (q ⁻¹' {y}).Subsingleton ∧ ((q ∘ a) ⁻¹' {y}).Subsingleton) :
    ∃ (K : Type) (_ : Countable K) (l : K → L) (r : K → R),
      Injective (q ∘ a ∘ l) ∧ (∀ k, q (a (l k)) = q (r k)) ∧
      T ⊆ range (q ∘ a ∘ l) ∧ (∀ k, a (l k) = r k ∨ b (l k) = r k) ∧
      Dense (l '' {k | a (l k) = r k}) ∧ Dense (l '' {k | b (l k) = r k}) := by
  classical
  let p : L → Y := q ∘ a
  let : Nonempty L := hs.nonempty
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis L
  let V := {U : B // U.val.Nonempty}
  let : Countable B := hBc.to_subtype
  let : Countable V := inferInstanceAs (Countable {U : B // U.val.Nonempty})
  have hV (U : Set L) (hU : IsOpen U) (hUn : U.Nonempty) :
      ∃ v : V, v.val.val ⊆ U := by
    obtain ⟨v, hvB, hvn, hvU⟩ := hB.exists_nonempty_subset hUn hU
    exact ⟨⟨⟨v, hvB⟩, hvn⟩, hvU⟩
  let : Nonempty V := (hV univ isOpen_univ univ_nonempty).nonempty
  obtain ⟨enum, henum⟩ := exists_surjective_nat V
  let C (n : ℕ) : Set L := (enum (n / 2)).val.val
  have hCo (n : ℕ) : IsOpen (C n) := hB.isOpen (enum (n / 2)).val.property
  have hCn (n : ℕ) : (C n).Nonempty := (enum (n / 2)).property
  let Choice (n : ℕ) := {x : L // x ∈ C n ∧ p x ∉ T}
  have step (n : ℕ) (prev : ∀ m < n, Choice m) :
      ∃ x : Choice n, ∀ (m : ℕ) (hm : m < n), p x.val ≠ p (prev m hm).val := by
    let earlier : Set Y := range fun m : Fin n ↦ p (prev m m.isLt).val
    have hd : Dense (T ∪ earlier)ᶜ := dense_compl_countable (ht.union (countable_range _))
    obtain ⟨_, ⟨x, hx, rfl⟩, havoid⟩ :=
      hd.inter_open_nonempty _ (hopen _ (hCo n)) ((hCn n).image p)
    refine ⟨⟨x, hx, fun hxT ↦ havoid (Or.inl hxT)⟩, fun m hm hxm ↦ ?_⟩
    exact havoid (Or.inr ⟨⟨m, hm⟩, hxm.symm⟩)
  let s (n : ℕ) : Choice n := n.strongRecOn fun n prev ↦ (step n prev).choose
  have hs_eq (n : ℕ) : s n = (step n (fun m _ ↦ s m)).choose := Nat.strongRecOn_eq _ _
  have hs_ne {m n : ℕ} (h : m < n) : p (s n).val ≠ p (s m).val := by
    rw [hs_eq n]
    exact (step n (fun m _ ↦ s m)).choose_spec m h
  have hs_inj : Injective (fun n ↦ p (s n).val) := by
    intro m n heq
    by_contra hmn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hs_ne h heq.symm
    · exact hs_ne h heq
  let marked (t : T) : L := (hs t.val).choose
  have hmarked (t : T) : p (marked t) = t.val := (hs t.val).choose_spec
  let K := T ⊕ ℕ
  let : Countable T := ht.to_subtype
  let l : K → L
    | .inl t => marked t
    | .inr n => (s n).val
  let r : K → R
    | .inl t => a (marked t)
    | .inr n => if n % 2 = 0 then a (s n).val else b (s n).val
  have hqa (x : L) : q (a x) = q (b x) := congrFun he x
  refine ⟨K, inferInstanceAs (Countable (T ⊕ ℕ)), l, r, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i j hij
    cases i with
    | inl t =>
      cases j with
      | inl u =>
        exact congrArg Sum.inl (Subtype.ext ((hmarked t).symm.trans (hij.trans (hmarked u))))
      | inr n =>
        change p (marked t) = p (s n).val at hij
        exact ((s n).prop.2 (hij ▸ (hmarked t).symm ▸ t.property)).elim
    | inr m =>
      cases j with
      | inl t =>
        change p (s m).val = p (marked t) at hij
        exact ((s m).prop.2 (hij.symm ▸ (hmarked t).symm ▸ t.property)).elim
      | inr n => exact congrArg Sum.inr (hs_inj hij)
  · intro k
    cases k with
    | inl _ => rfl
    | inr n =>
      change q (a (s n).val) = q (if n % 2 = 0 then a (s n).val else b (s n).val)
      split
      · rfl
      · exact hqa _
  · exact fun t ht ↦ ⟨.inl ⟨t, ht⟩, hmarked ⟨t, ht⟩⟩
  · intro k
    cases k with
    | inl t =>
      right
      have hm : a (marked t) ∈ q ⁻¹' {t.val} := hmarked t
      have hm' : b (marked t) ∈ q ⁻¹' {t.val} := (hqa _).symm.trans (hmarked t)
      exact (hu t.val t.property).1 hm' hm
    | inr n =>
      by_cases hn : n % 2 = 0
      · exact Or.inl (ite_eq_left hn).symm
      · exact Or.inr (ite_eq_right hn).symm
  · refine dense_iff_inter_open.mpr fun U hU hUn ↦ ?_
    obtain ⟨v, hvU⟩ := hV U hU hUn
    obtain ⟨n, hn⟩ := henum v
    have hv : C (2 * n) = v.val.val := by
      have hdiv : 2 * n / 2 = n := by omega
      simp only [C, hdiv, hn]
    refine ⟨l (.inr (2 * n)), hvU (hv ▸ (s (2 * n)).prop.1), ?_⟩
    exact ⟨.inr (2 * n), (ite_eq_left (show (2 * n) % 2 = 0 by omega)).symm, rfl⟩
  · refine dense_iff_inter_open.mpr fun U hU hUn ↦ ?_
    obtain ⟨v, hvU⟩ := hV U hU hUn
    obtain ⟨n, hn⟩ := henum v
    have hv : C (2 * n + 1) = v.val.val := by
      have hdiv : (2 * n + 1) / 2 = n := by omega
      simp only [C, hdiv, hn]
    refine ⟨l (.inr (2 * n + 1)), hvU (hv ▸ (s (2 * n + 1)).prop.1), ?_⟩
    exact ⟨.inr (2 * n + 1), (ite_eq_right (show (2 * n + 1) % 2 ≠ 0 by omega)).symm, rfl⟩

end TopologyByExample.Conj5Bridge
