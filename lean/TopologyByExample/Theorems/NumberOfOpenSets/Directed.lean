/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.NumberOfOpenSets.Splitting
public import TopologyByExample.Theorems.NumberOfOpenSets.Reduction
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# A discrete set dominating countably many discrete cardinalities

The compact Hausdorff case of Juhász’s Theorem 4.3(b) in
*Cardinal functions in topology: ten years later*.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Function
namespace TopologyByExample.ShelahDirected
variable {X : Type} [TopologicalSpace X]

/-- A discrete subspace, recorded as a subset together with its discreteness proof. -/
abbrev DSet (X : Type) [TopologicalSpace X] := {s : Set X // IsDiscrete s}

/-- A single discrete size majorizes every size in any countable family of discrete subspaces. -/
def CountablyDirected (X : Type) [TopologicalSpace X] : Prop :=
  ∀ D : ℕ → DSet X, ∃ E : DSet X, ∀ n, #(D n).val ≤ #E.val

/-- Only the singular case with an explicit countable sequence of regular cardinals is needed. -/
def FreeSetSequence : Prop := ∀ (Z : Type) (F : Z → Set Z) (κ : Cardinal.{0}), ℵ₀ ≤ κ →
  (∀ z, #(F z) ≤ κ) → Order.succ κ < #Z →
  ∀ r : ℕ → Cardinal.{0}, StrictMono r → (∀ n, Cardinal.IsRegular (r n)) →
  (∀ n, κ < r n ∧ r n < #Z) → (⨆ n, r n) = #Z →
  ∃ E : Set Z, #E = #Z ∧ ∀ x ∈ E, ∀ y ∈ E, x ≠ y → y ∉ F x

theorem open_disjoint_union {I : Type} (U : I → ShelahOpenCount.O X)
    (hd : Pairwise (fun i j => Disjoint (U i).val (U j).val)) (D : I → DSet X)
    (hsub : ∀ i, (D i).val ⊆ (U i).val) : IsDiscrete (⋃ i, (D i).val) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨i,hi⟩ := mem_iUnion.mp hx
  obtain ⟨V,hV,hint⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (D i).property _ hi
  refine ⟨V ∩ (U i).val,hV.inter (U i).property,?_⟩
  ext y
  constructor
  · rintro ⟨⟨hy,hu⟩,hh⟩
    obtain ⟨j,hj⟩ := mem_iUnion.mp hh
    by_cases he : i = j
    · subst j
      exact (show y ∈ V ∩ (D i).val from ⟨hy,hj⟩) |> (fun h => hint ▸ h)
    · exact (Set.disjoint_left.mp (hd he) hu (hsub j hj)).elim
  · intro hy
    obtain rfl : y = x := hy
    have hv : y ∈ V ∩ (D i).val := hint ▸ mem_singleton y
    exact ⟨⟨hv.1,hsub i hi⟩,hx⟩

theorem countable_discrete [Infinite X] [T2Space X] : ∃ D : DSet X, ℵ₀ ≤ #D.val := by
  obtain ⟨U,hi,ho,hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint X
  choose x hx using fun n => (hi n).nonempty
  let D (n : ℕ) : DSet X := ⟨{x n},isDiscrete_iff_discreteTopology.mpr inferInstance⟩
  have hh := open_disjoint_union (fun n => ⟨U n,ho n⟩) hd D fun n => singleton_subset_iff.mpr (hx n)
  have hinj : Injective x := by
    intro i j e
    by_contra hn
    exact Set.disjoint_left.mp (hd hn) (hx i) (e ▸ hx j)
  refine ⟨⟨_,hh⟩,?_⟩
  change ℵ₀ ≤ #(⋃ n, ({x n} : Set X))
  simp [iUnion_singleton_eq_range,mk_range_eq x hinj]

theorem discrete_subset {s t : Set X} (hs : IsDiscrete s) (ht : t ⊆ s) : IsDiscrete t := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  obtain ⟨v,hv,hh⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hs _ (ht hx)
  refine ⟨v,hv,?_⟩
  ext y
  constructor
  · rintro ⟨hy,hy'⟩
    exact (show y ∈ v ∩ s from ⟨hy,ht hy'⟩) |> (fun h => hh ▸ h)
  · intro hy
    obtain rfl : y = x := hy
    exact ⟨(show y ∈ v ∩ s from hh ▸ mem_singleton _).1,hx⟩

/-- Given the countable-cofinality case of the free-set theorem, in an infinite compact
Hausdorff space every countable family of discrete subspaces is dominated in size by a
single discrete subspace. -/
theorem directed_of_free_set_sequence [Infinite X] [T2Space X] [CompactSpace X]
    (hfree : FreeSetSequence) : CountablyDirected X := by
  classical
  intro D
  by_contra hnobound
  have hbad (E : DSet X) : ∃ n, #E.val < #(D n).val := by
    by_contra! h
    exact hnobound ⟨E,h⟩
  obtain ⟨D₀,h₀⟩ := countable_discrete (X := X)
  let best (v w : DSet X) := if #v.val ≤ #w.val then w else v
  have first (v w : DSet X) : #v.val ≤ #(best v w).val := by
    dsimp [best]; split <;> first | assumption | exact le_rfl
  have second (v w : DSet X) : #w.val ≤ #(best v w).val := by
    dsimp [best]; split <;> first | exact le_rfl | exact le_of_not_ge ‹_›
  let G : ℕ → DSet X := Nat.rec D₀ (fun n s => best s (D n))
  let k (n : ℕ) := #(G n).val
  have km : Monotone k := monotone_nat_of_le_succ fun n => first (G n) (D n)
  have kiy (n : ℕ) : ℵ₀ ≤ k n := h₀.trans (km (Nat.zero_le n))
  have hD (n : ℕ) : #(D n).val ≤ k (n+1) := second _ _
  let Y := ⋃ n, (D n).val
  let P (n : ℕ) := {x : X | x ∈ Y ∧
      ∀ u : ShelahOpenCount.O X, x ∈ u.val → k n < #(u.val ∩ Y : Set X)}
  have hdec : Antitone P := fun i j hij _ hx => ⟨hx.1,fun u hu => (km hij).trans_lt (hx.2 u hu)⟩
  by_cases h : ∀ n, (P n).Infinite
  · obtain ⟨U,hU,hd⟩ := ShelahOpenCount.disjoint_meeting_nested P hdec h
    have rich (n : ℕ) : ∃ j, k n < #((U n).val ∩ (D j).val : Set X) := by
      obtain ⟨x,hxp,hxu⟩ := hU n
      by_contra! hno
      apply (hxp.2 _ hxu).not_ge
      rw [show (U n).val ∩ Y = ⋃ j, (U n).val ∩ (D j).val from inter_iUnion ..]
      calc _ ≤ _ := mk_iUnion_le_sum_mk
           _ ≤ _ := sum_le_sum _ (fun _ : ℕ => k n) hno
           _ = _ := by simp [aleph0_mul_eq (kiy n)]
    choose j hj using rich
    let V (n : ℕ) : DSet X := ⟨(U n).val ∩ (D (j n)).val,
        discrete_subset (D (j n)).property inter_subset_right⟩
    let E : DSet X := ⟨_,open_disjoint_union U hd V (fun _ => inter_subset_left)⟩
    obtain ⟨l,hl⟩ := hbad E
    exact hl.not_ge ((hD l).trans ((hj (l+1)).le.trans
        (mk_le_mk_of_subset (subset_iUnion (fun n => (V n).val) (l+1)))))
  · push Not at h
    obtain ⟨n,hn⟩ := h
    let Z := Y \ P n
    have hYZ : #Y ≤ #Z := by
      obtain ⟨i,hi⟩ := hbad (G n)
      have hY : ℵ₀ < #Y := (kiy n).trans_lt (hi.trans_le
          (mk_le_mk_of_subset (subset_iUnion (fun j => (D j).val) i)))
      have : Finite (P n) := hn.to_subtype
      by_contra! hz
      exact (add_lt_of_lt hY.le hz (lt_aleph0_of_finite _ |>.trans hY)).not_ge
          (le_mk_sdiff_add_mk Y (P n))
    have hmin : Order.succ (k n) < #Z := by
      obtain ⟨i,hi⟩ := hbad (G n)
      obtain ⟨j,hj⟩ := hbad (D i)
      exact (Order.succ_le_of_lt hi).trans_lt
          (hj.trans_le ((mk_le_mk_of_subset (subset_iUnion (fun j => (D j).val) j)).trans hYZ))
    have hsmall (z : Z) : ∃ u : ShelahOpenCount.O X, z.val ∈ u.val ∧
        #(u.val ∩ Y : Set X) ≤ k n := by
      have hh : ¬ ∀ u : ShelahOpenCount.O X, z.val ∈ u.val → k n < #(u.val ∩ Y : Set X) :=
        fun h => z.property.2 ⟨z.property.1,h⟩
      push Not at hh; exact hh
    choose u hu hc using hsmall
    let F (z : Z) : Set Z := Subtype.val ⁻¹' (u z).val
    have hF (z : Z) : #(F z) ≤ k n := by
      let emb (i : F z) : (↑((u z).val ∩ Y : Set X)) := ⟨i.val.val,i.property,i.val.property.1⟩
      exact (mk_le_of_injective (f := emb) fun _ _ he =>
        Subtype.ext (Subtype.ext (congrArg
            (fun t : (↑((u z).val ∩ Y : Set X)) => t.val) he))).trans (hc z)
    have sizeD (i : ℕ) : #(D i).val < #Z := by
      obtain ⟨j,hj⟩ := hbad (D i)
      exact hj.trans_le ((mk_le_mk_of_subset (subset_iUnion (fun j => (D j).val) j)).trans hYZ)
    have cofinal {b : Cardinal.{0}} (h : b < #Z) (hb : ℵ₀ ≤ b) : ∃ i, b < #(D i).val := by
      by_contra! hh
      apply h.not_ge
      calc
        #Z ≤ #Y := mk_le_mk_of_subset sdiff_subset
        _ ≤ _ := mk_iUnion_le_sum_mk
        _ ≤ _ := sum_le_sum _ (fun _ : ℕ => b) hh
        _ = b := by simp [aleph0_mul_eq hb]
    have close {b : Cardinal.{0}} (h : b < #Z) (hb : ℵ₀ ≤ b) : Order.succ b < #Z := by
      obtain ⟨j,hj⟩ := cofinal h hb
      exact (Order.succ_le_of_lt hj).trans_lt (sizeD j)
    let r : ℕ → Cardinal.{0} := Nat.rec (Order.succ (k n))
        (fun i c => Order.succ (max c #(D i).val))
    have hr : StrictMono r := strictMono_nat_of_lt_succ fun i =>
        (le_max_left ..).trans_lt (Order.lt_succ _)
    have hrk (i : ℕ) : k n < r i :=
        (show k n < r 0 from Order.lt_succ _).trans_le (hr.monotone (Nat.zero_le i))
    have hreg : ∀ i, Cardinal.IsRegular (r i)
      | 0 => isRegular_succ (kiy n)
      | i+1 => isRegular_succ (((kiy n).trans (hrk i).le).trans (le_max_left ..))
    have hrz (i : ℕ) : r i < #Z := by
      induction i with
      | zero => exact hmin
      | succ i h =>
        exact close (max_lt h (sizeD _))
          (((kiy n).trans (hrk i).le).trans (le_max_left ..))
    have hbd : BddAbove (range r) := ⟨#Z,fun _ ⟨i,hi⟩ => hi ▸ (hrz i).le⟩
    have hsup : (⨆ i, r i) = #Z := by
      apply le_antisymm (ciSup_le fun i => (hrz i).le)
      by_contra! hh
      obtain ⟨i,hi⟩ := cofinal hh (((kiy n).trans (hrk 0).le).trans (le_ciSup (f := r) hbd 0))
      exact hi.not_ge ((le_max_right (r i) _).trans ((Order.le_succ _).trans
        (show r (i+1) ≤ _ from le_ciSup (f := r) hbd (i+1))))
    obtain ⟨E,hE,hef⟩ := hfree Z F _ (kiy n) hF hmin r hr hreg (fun i => ⟨hrk i,hrz i⟩) hsup
    let M : Set X := Subtype.val '' E
    have hdd : IsDiscrete M := by
      apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro x ⟨a,ha,rfl⟩
      refine ⟨(u a).val,(u a).property,?_⟩
      ext y
      constructor
      · rintro ⟨hu',b,hb,rfl⟩
        by_contra hne
        apply hef a ha b hb _ hu'
        exact fun he => hne (congrArg Subtype.val he.symm)
      · rintro rfl
        exact ⟨hu a,⟨a,ha,rfl⟩⟩
    obtain ⟨i,hi⟩ := hbad ⟨M,hdd⟩
    have hm : #M = #Z := (mk_image_eq Subtype.val_injective).trans hE
    exact hi.not_ge ((mk_le_mk_of_subset (subset_iUnion (fun j => (D j).val) i)).trans
        (hYZ.trans_eq hm.symm))

end TopologyByExample.ShelahDirected
