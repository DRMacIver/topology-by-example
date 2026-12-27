/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Data.Set.Countable
import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.Data.Set.Finite.List
import Mathlib.Order.Zorn

/-!
# Free binary trees

Let `F` be a monotone function that assigns a countable subset of a set `W` of cardinality at least
`ℵ₂` to every countable subset of `W`. Then there is a map `x` of the full binary tree into `W` such
that `x ρ` is not in the value of `F` at the image of the branch below `σ`, whenever `ρ` is a node
on a level not above that of `σ` and is not below `σ`.

For the proof we call a pair of sets `(u, Z)` bad if some strategy that forbids at most `ℵ₁` points
at each step forces every sequence `a` of permitted points to satisfy `Z ∩ F (u ∪ range a) ≠ ∅`.
The map `x` is constructed level by level so that no bad pairs occur.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FreeTree

variable {W : Type}

/-! ### Sets of size at most `ℵ₁` -/

private def Small (S : Set W) : Prop := #S ≤ ℵ₁

private theorem Small.of_countable {S : Set W} (h : S.Countable) : Small S :=
  h.le_aleph0.trans aleph0_lt_aleph_one.le

private theorem Small.union {S T : Set W} (hS : Small S) (hT : Small T) : Small (S ∪ T) :=
  (mk_union_le _ _).trans (add_le_of_le aleph0_lt_aleph_one.le hS hT)

private theorem small_iUnion {ι : Type} (hι : #ι ≤ ℵ₁) {S : ι → Set W} (h : ∀ i, Small (S i)) :
    Small (⋃ i, S i) :=
  (mk_iUnion_le _).trans ((mul_le_mul' hι (ciSup_le' h)).trans
    (mul_eq_self aleph0_lt_aleph_one.le).le)

private theorem Small.mono {S T : Set W} (hT : Small T) (h : S ⊆ T) : Small S :=
  (mk_le_mk_of_subset h).trans hT

/-! ### Bad pairs -/

/-- The sequence is permitted by the strategy `E`. -/
private def Permitted (E : List W → Set W) (a : ℕ → W) : Prop :=
  ∀ n, a n ∉ E ((List.range n).map a)

private theorem exists_permitted (hW : ¬ Small (univ : Set W)) {E : List W → Set W}
    (hE : ∀ h, Small (E h)) : ∃ a, Permitted E a := by
  have h1 (h : List W) : ∃ w, w ∉ E h := by
    by_contra! hcon
    exact hW ((hE h).mono fun w _ ↦ hcon w)
  choose p hp using h1
  let t : ℕ → List W := fun n ↦ Nat.rec [] (fun _ u ↦ u ++ [p u]) n
  have ht (n : ℕ) : t (n + 1) = t n ++ [p (t n)] := rfl
  refine ⟨fun n ↦ p (t n), fun n ↦ ?_⟩
  have h2 : (List.range n).map (fun n ↦ p (t n)) = t n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [List.range_succ, List.map_append, ih, ht]; rfl
  rw [h2]
  exact hp _

variable (F : Set W → Set W)

/-- A strategy that forbids at most `ℵ₁` points at each step forces `Z` to meet the value of `F`. -/
private def Bad (u Z : Set W) : Prop :=
  ∃ E : List W → Set W, (∀ h, Small (E h)) ∧
    ∀ a, Permitted E a → (Z ∩ F (u ∪ range a)).Nonempty

variable {F}

private theorem Bad.mono {u Z Z' : Set W} (h : Bad F u Z) (hZ : Z ⊆ Z') : Bad F u Z' :=
  let ⟨E, hE, h1⟩ := h
  ⟨E, hE, fun a ha ↦ (h1 a ha).mono (inter_subset_inter_left _ hZ)⟩

private theorem not_bad_empty (hW : ¬ Small (univ : Set W)) (u : Set W) : ¬ Bad F u ∅ := by
  rintro ⟨E, hE, h⟩
  obtain ⟨a, ha⟩ := exists_permitted hW hE
  obtain ⟨w, hw, -⟩ := h a ha
  exact hw

private theorem disjoint_of_not_bad (hF : Monotone F) {u Z : Set W} (h : ¬ Bad F u Z) :
    ∀ w ∈ Z, w ∉ F u := fun w hw hwF ↦
  h ⟨fun _ ↦ ∅, fun _ ↦ .of_countable countable_empty, fun _ _ ↦ ⟨w, hw, hF subset_union_left hwF⟩⟩

private theorem not_small_extensions {u Z : Set W} (h : ¬ Bad F u Z) :
    ¬ Small {w | ¬ Bad F (insert w u) Z} := by
  classical
  intro hS
  have h1 (w : W) : ∃ E : List W → Set W, (∀ h, Small (E h)) ∧ (Bad F (insert w u) Z →
      ∀ a, Permitted E a → (Z ∩ F (insert w u ∪ range a)).Nonempty) := by
    by_cases hw : Bad F (insert w u) Z
    · obtain ⟨E, hE, h2⟩ := hw
      exact ⟨E, hE, fun _ ↦ h2⟩
    · exact ⟨fun _ ↦ ∅, fun _ ↦ .of_countable countable_empty, fun h ↦ absurd h hw⟩
  choose E hE hEa using h1
  let E' : List W → Set W
    | [] => {w | ¬ Bad F (insert w u) Z}
    | w :: l => E w l
  refine h ⟨E', fun l ↦ ?_, fun a ha ↦ ?_⟩
  · cases l with
    | nil => exact hS
    | cons w l => exact hE w l
  · have h2 : Bad F (insert (a 0) u) Z := not_not.mp (ha 0)
    have h3 : Permitted (E (a 0)) fun n ↦ a (n + 1) := fun n ↦ by
      have h4 := ha (n + 1)
      rw [List.range_succ_eq_map, List.map_cons, List.map_map] at h4
      exact h4
    have h5 : insert (a 0) u ∪ range (fun n ↦ a (n + 1)) = u ∪ range a := by
      ext w
      constructor
      · rintro ((rfl | h) | ⟨n, rfl⟩)
        · exact .inr ⟨0, rfl⟩
        · exact .inl h
        · exact .inr ⟨n + 1, rfl⟩
      · rintro (h | ⟨_ | n, rfl⟩)
        · exact .inl (.inr h)
        · exact .inl (.inl rfl)
        · exact .inr ⟨n, rfl⟩
    rw [← h5]
    exact hEa (a 0) h2 _ h3

/-- Finite sets missing a suitable countable set can be added to the second member of a pair that is
not bad. -/
private theorem exists_countable (hFc : ∀ u, u.Countable → (F u).Countable) {u Z : Set W}
    (hu : u.Countable) (h : ¬ Bad F u Z) :
    ∃ H : Set W, H.Countable ∧ ∀ Z' : Set W, Z'.Finite → Disjoint Z' H → ¬ Bad F u (Z ∪ Z') := by
  classical
  let Φ : Set (Set (Set W)) := {D | D.PairwiseDisjoint id ∧
    ∀ Z' ∈ D, Z'.Finite ∧ Z'.Nonempty ∧ Bad F u (Z ∪ Z')}
  obtain ⟨D, hD⟩ : ∃ D, Maximal (· ∈ Φ) D := by
    refine zorn_subset Φ fun c hc hch ↦ ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · exact (pairwiseDisjoint_sUnion hch.directedOn).mpr fun d hd ↦ (hc hd).1
    · rintro Z' ⟨d, hd, hZ'⟩
      exact (hc hd).2 Z' hZ'
  have hDc : D.Countable := by
    by_contra hcon
    have h1 : ℵ₁ ≤ #D := by
      rw [← not_lt, lt_aleph_one_iff, le_aleph0_iff_set_countable]
      exact hcon
    obtain ⟨D', hD'D, hD'⟩ := le_mk_iff_exists_subset.mp h1
    have h2 (Z' : D') : Bad F u (Z ∪ Z'.val) := (hD.prop.2 _ (hD'D Z'.property)).2.2
    choose E hE hEa using h2
    -- the union of the strategies
    have h3 : ¬ ∀ a, Permitted (fun l ↦ ⋃ Z' : D', E Z' l) a → (Z ∩ F (u ∪ range a)).Nonempty :=
      fun h' ↦ h ⟨_, fun l ↦ small_iUnion hD'.le fun Z' ↦ hE Z' l, h'⟩
    push Not at h3
    obtain ⟨a, ha, haZ⟩ := h3
    have h4 (Z' : D') : ∃ w, w ∈ Z'.val ∧ w ∈ F (u ∪ range a) := by
      obtain ⟨w, hw | hw, hwF⟩ := hEa Z' a fun n hn ↦ ha n (mem_iUnion.mpr ⟨Z', hn⟩)
      · exact absurd (haZ ▸ ⟨hw, hwF⟩ : w ∈ (∅ : Set W)) (notMem_empty w)
      · exact ⟨w, hw, hwF⟩
    choose w hw hwF using h4
    have h5 : #D' ≤ #(F (u ∪ range a)) := by
      refine mk_le_of_injective (f := fun Z' ↦ (⟨w Z', hwF Z'⟩ : F (u ∪ range a))) fun Z' Z'' h ↦ ?_
      have h6 : w Z' = w Z'' := congrArg Subtype.val h
      refine Subtype.ext (hD.prop.1.elim_set (hD'D Z'.property) (hD'D Z''.property) (w Z')
        (hw Z') ?_)
      rw [h6]
      exact hw Z''
    refine (hD'.symm.le.trans h5).not_gt ?_
    exact (hFc _ (hu.union (countable_range a))).le_aleph0.trans_lt aleph0_lt_aleph_one
  refine ⟨⋃₀ D, hDc.sUnion fun Z' hZ' ↦ (hD.prop.2 Z' hZ').1.countable, fun Z' hZ' hd hbad ↦ ?_⟩
  rcases Z'.eq_empty_or_nonempty with rfl | hne
  · rw [union_empty] at hbad
    exact h hbad
  · have h1 : insert Z' D ∈ Φ := by
      refine ⟨hD.prop.1.insert fun d hd' _ ↦ hd.mono_right (subset_sUnion_of_mem hd'), ?_⟩
      rintro d (rfl | hd')
      · exact ⟨hZ', hne, hbad⟩
      · exact hD.prop.2 d hd'
    have h2 : Z' ∈ D := hD.le_of_ge h1 (subset_insert _ _) (mem_insert _ _)
    obtain ⟨w, hw⟩ := hne
    exact disjoint_left.mp hd hw ⟨Z', h2, hw⟩

/-! ### Free choices -/

private theorem exists_free {I : Type} [Nonempty W] (H : I → W → Set W)
    (hH : ∀ i w, (H i w).Countable) (s : Finset I) :
    ∀ S : I → Set W, (∀ i ∈ s, ¬ Small (S i)) →
      ∃ a : I → W, (∀ i ∈ s, a i ∈ S i) ∧ ∀ i ∈ s, ∀ j ∈ s, i ≠ j → a i ∉ H j (a j) := by
  classical
  induction s using Finset.induction with
  | empty => exact fun S _ ↦ ⟨fun _ ↦ Classical.arbitrary W, by simp, by simp⟩
  | insert k s hk ih =>
    intro S hS
    have h1 : ℵ₁ ≤ #(S k) := (not_le.mp (hS k (Finset.mem_insert_self k s))).le
    obtain ⟨T, hTS, hT⟩ := le_mk_iff_exists_subset.mp h1
    obtain ⟨a, haS, ha⟩ := ih (fun i ↦ S i \ ⋃ w : T, H k w) fun i hi hsm ↦
      hS i (Finset.mem_insert_of_mem hi) (((hsm.union (small_iUnion hT.le
        fun w ↦ .of_countable (hH k w))).mono fun w hw ↦ by
          by_cases h : w ∈ ⋃ w : T, H k w
          · exact .inr h
          · exact .inl ⟨hw, h⟩))
    obtain ⟨w, hwT, hw⟩ : ∃ w ∈ T, w ∉ ⋃ j ∈ s, H j (a j) := by
      by_contra! hcon
      have h2 : T.Countable := (s.countable_toSet.biUnion fun j _ ↦ hH j (a j)).mono hcon
      exact (hT.symm.le.trans h2.le_aleph0).not_gt aleph0_lt_aleph_one
    have hne {i : I} (hi : i ∈ s) : i ≠ k := fun h ↦ hk (h ▸ hi)
    refine ⟨Function.update a k w, fun i hi ↦ ?_, fun i hi j hj hij ↦ ?_⟩
    · rcases Finset.mem_insert.mp hi with rfl | hi
      · rw [Function.update_self]
        exact hTS hwT
      · rw [Function.update_of_ne (hne hi)]
        exact (haS i hi).1
    · rcases Finset.mem_insert.mp hi with rfl | hi
      · have hj := (Finset.mem_insert.mp hj).resolve_left hij.symm
        rw [Function.update_self, Function.update_of_ne (hne hj)]
        exact fun h ↦ hw (mem_iUnion₂.mpr ⟨j, hj, h⟩)
      · rw [Function.update_of_ne (hne hi)]
        rcases Finset.mem_insert.mp hj with rfl | hj
        · rw [Function.update_self]
          have hi := (Finset.mem_insert.mp hi).resolve_left hij
          exact fun h ↦ (haS i hi).2 (mem_iUnion.mpr ⟨⟨w, hwT⟩, h⟩)
        · rw [Function.update_of_ne (hne hj)]
          exact ha i hi j hj hij

/-! ### The tree -/

private def below (x : List Bool → W) (σ : List Bool) : Set W := x '' {τ | τ <+: σ}

private def aside (x : List Bool → W) (σ : List Bool) : Set W :=
  x '' {ρ | ρ.length ≤ σ.length ∧ ¬ ρ <+: σ}

private theorem countable_below (x : List Bool → W) (σ : List Bool) : (below x σ).Countable :=
  (Set.to_countable _).image x

private theorem exists_step (hFc : ∀ u, u.Countable → (F u).Countable)
    [Nonempty W] (n : ℕ) (x : List Bool → W)
    (hx : ∀ σ, σ.length = n → ¬ Bad F (below x σ) (aside x σ)) :
    ∃ x', (∀ σ, σ.length ≤ n → x' σ = x σ) ∧
      ∀ σ, σ.length = n + 1 → ¬ Bad F (below x' σ) (aside x' σ) := by
  classical
  have h1 (t : List Bool) (w : W) : ∃ H : Set W, H.Countable ∧
      (¬ Bad F (insert w (below x t.dropLast)) (aside x t.dropLast) →
        ∀ Z' : Set W, Z'.Finite → Disjoint Z' H →
          ¬ Bad F (insert w (below x t.dropLast)) (aside x t.dropLast ∪ Z')) := by
    by_cases h : Bad F (insert w (below x t.dropLast)) (aside x t.dropLast)
    · exact ⟨∅, countable_empty, fun h' ↦ absurd h h'⟩
    · obtain ⟨H, hH, h2⟩ := exists_countable hFc ((countable_below x _).insert w) h
      exact ⟨H, hH, fun _ ↦ h2⟩
  choose H hHc hH using h1
  let L := (List.finite_length_eq Bool (n + 1)).toFinset
  have hL (t : List Bool) : t ∈ L ↔ t.length = n + 1 := by simp [L]
  obtain ⟨a, haS, ha⟩ := exists_free H hHc L
    (fun t ↦ {w | ¬ Bad F (insert w (below x t.dropLast)) (aside x t.dropLast)}) fun t ht ↦
      not_small_extensions (hx _ (by rw [List.length_dropLast, (hL t).mp ht, Nat.add_sub_cancel]))
  let x' : List Bool → W := fun ρ ↦ if ρ.length = n + 1 then a ρ else x ρ
  have hold (ρ : List Bool) (h : ρ.length ≤ n) : x' ρ = x ρ := ite_eq_right (by omega)
  have hnew (ρ : List Bool) (h : ρ.length = n + 1) : x' ρ = a ρ := ite_eq_left h
  refine ⟨x', hold, fun t ht ↦ ?_⟩
  have htne : t ≠ [] := fun h ↦ by simp [h] at ht
  have hpre (ρ : List Bool) : ρ <+: t ↔ ρ = t ∨ ρ <+: t.dropLast := by
    conv_lhs => rw [← List.dropLast_append_getLast htne]
    rw [List.prefix_concat_iff, List.dropLast_append_getLast htne]
  have hlen : t.dropLast.length = n := by rw [List.length_dropLast, ht, Nat.add_sub_cancel]
  have hbelow : below x' t = insert (a t) (below x t.dropLast) := by
    ext w
    constructor
    · rintro ⟨ρ, hρ, rfl⟩
      rcases (hpre ρ).mp hρ with rfl | h
      · exact .inl (hnew _ ht)
      · refine .inr ⟨ρ, h, (hold ρ ?_).symm⟩
        exact h.length_le.trans hlen.le
    · rintro (rfl | ⟨ρ, h, rfl⟩)
      · exact ⟨t, List.prefix_rfl, hnew _ ht⟩
      · exact ⟨ρ, (hpre ρ).mpr (.inr h), hold ρ (h.length_le.trans hlen.le)⟩
  have haside : aside x' t ⊆ aside x t.dropLast ∪ a '' {j | j ∈ L ∧ j ≠ t} := by
    rintro _ ⟨ρ, ⟨hρ, hρt⟩, rfl⟩
    rw [ht] at hρ
    rcases hρ.lt_or_eq with h | h
    · refine .inl ⟨ρ, ⟨by omega, fun h' ↦ hρt ((hpre ρ).mpr (.inr h'))⟩, (hold ρ (by omega)).symm⟩
    · exact .inr ⟨ρ, ⟨(hL ρ).mpr h, fun h' ↦ hρt (h' ▸ List.prefix_rfl)⟩, (hnew ρ h).symm⟩
  rw [hbelow]
  have hfin : {j | j ∈ L ∧ j ≠ t}.Finite := L.finite_toSet.subset (by
    rintro j ⟨h, -⟩
    exact h)
  refine fun hbad ↦ hH t (a t) (haS t ((hL t).mpr ht)) _
    (hfin.image a) ?_ (hbad.mono haside)
  refine disjoint_left.mpr ?_
  rintro _ ⟨j, ⟨hj, hjt⟩, rfl⟩
  exact ha j hj t ((hL t).mpr ht) hjt

/-- Existence of a free binary tree. -/
public theorem exists_free_tree (hW : ℵ₁ < #W) {F : Set W → Set W} (hF : Monotone F)
    (hFc : ∀ u, u.Countable → (F u).Countable) :
    ∃ x : List Bool → W, ∀ ρ σ : List Bool, ρ.length ≤ σ.length → ¬ ρ <+: σ →
      x ρ ∉ F (x '' {τ | τ <+: σ}) := by
  have hW' : ¬ Small (univ : Set W) := by
    rw [Small, mk_univ, not_le]
    exact hW
  have : Nonempty W := mk_ne_zero_iff.mp ((aleph0_pos.trans aleph0_lt_aleph_one).trans hW).ne'
  let P (n : ℕ) (x : List Bool → W) : Prop :=
    ∀ σ, σ.length = n → ¬ Bad F (below x σ) (aside x σ)
  have h0 : P 0 fun _ ↦ Classical.arbitrary W := by
    intro σ hσ
    have h1 : aside (fun _ ↦ Classical.arbitrary W) σ = ∅ := by
      refine eq_empty_of_forall_notMem ?_
      rintro _ ⟨ρ, ⟨h, h'⟩, -⟩
      rw [hσ] at h
      rw [List.length_eq_zero_iff.mp (Nat.le_zero.mp h)] at h'
      exact h' List.nil_prefix
    rw [h1]
    exact not_bad_empty hW' _
  choose nx hnx hnxP using fun (n : ℕ) (x : {x // P n x}) ↦ exists_step hFc n x.val x.property
  let X : ∀ n, {x // P n x} := fun n ↦ Nat.rec ⟨_, h0⟩ (fun n x ↦ ⟨nx n x, hnxP n x⟩) n
  have hX (n : ℕ) (σ : List Bool) (h : σ.length ≤ n) : (X (n + 1)).val σ = (X n).val σ :=
    hnx n (X n) σ h
  have hX' (σ : List Bool) (n : ℕ) (h : σ.length ≤ n) : (X n).val σ = (X σ.length).val σ := by
    induction n, h using Nat.le_induction with
    | base => rfl
    | succ n hn ih => rw [hX n σ hn, ih]
  refine ⟨fun σ ↦ (X σ.length).val σ, fun ρ σ hρ hρσ ↦ ?_⟩
  have h1 := disjoint_of_not_bad hF ((X σ.length).property σ rfl) _ ⟨ρ, ⟨hρ, hρσ⟩, rfl⟩
  rw [hX' ρ _ hρ] at h1
  have h2 : (fun τ ↦ (X τ.length).val τ) '' {τ | τ <+: σ} = below (X σ.length).val σ := by
    refine image_congr ?_
    intro τ hτ
    exact (hX' τ _ (List.IsPrefix.length_le hτ)).symm
  rw [h2]
  exact h1

end TopologyByExample.OpenProblems.Resolved.FreeTree
