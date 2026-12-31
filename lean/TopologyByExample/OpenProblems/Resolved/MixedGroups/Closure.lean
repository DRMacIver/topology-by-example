/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Chain

/-!
# The countable system relevant to one point

Each element can force the inclusion of at most one limit equation, at
the unique stage where it first uses a fresh generator. Repeatedly add the
corresponding terms and take algebraic closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.MixedGroups

variable {G I : Type} [AddCommGroup G]

theorem mk_closure (S : Set G) : #(AddSubgroup.closure S) ≤ max #S ℵ₀ := by
  classical
  let v (x : Option S) := (x.map Subtype.val).getD 0
  let f := (Finsupp.linearCombination ℤ v).toAddMonoidHom
  have h : AddSubgroup.closure S ≤ f.range := by
    apply (AddSubgroup.closure_le _).mpr
    intro x hx
    exact ⟨Finsupp.single (some ⟨x, hx⟩) 1, by simp [f, v]⟩
  calc
    #(AddSubgroup.closure S) ≤ #f.range := mk_le_mk_of_subset h
    _ ≤ #(Option S →₀ ℤ) := mk_range_le
    _ = max #S ℵ₀ := by
      rw [mk_finsupp_of_infinite', mk_int, mk_option]
      rcases le_total #S ℵ₀ with hS | hS
      · rw [max_eq_right hS, max_eq_right]
        exact (add_le_add hS one_le_aleph0).trans_eq (add_eq_self le_rfl)
      · rw [add_eq_left hS (one_le_aleph0.trans hS)]

theorem countable_closure {S : Set G} (h : S.Countable) :
    (AddSubgroup.closure S : Set G).Countable :=
  le_aleph0_iff_set_countable.mp ((mk_closure S).trans
    (max_le (le_aleph0_iff_set_countable.mpr h) le_rfl))

/-- Close one point under countable dependencies and the group operations. -/
theorem countable_closed (x : G) (D : G → Set G) (hD : ∀ x, (D x).Countable) :
    ∃ B : AddSubgroup G, (B : Set G).Countable ∧ x ∈ B ∧ ∀ b ∈ B, D b ⊆ B := by
  let F (H : AddSubgroup G) := AddSubgroup.closure ((H : Set G) ∪ ⋃ b ∈ H, D b)
  let C : ℕ → AddSubgroup G := Nat.rec (AddSubgroup.closure {x}) (fun _ ↦ F)
  have hm : Monotone C := monotone_nat_of_le_succ fun _ _ hy ↦
    AddSubgroup.subset_closure (Or.inl hy)
  have hc (n : ℕ) : (C n).carrier.Countable := by
    induction n with
    | zero => exact countable_closure (countable_singleton _)
    | succ n ih => exact countable_closure (ih.union (ih.biUnion fun b _ ↦ hD b))
  let B := ⨆ n, C n
  have he (y : G) : y ∈ B ↔ ∃ n, y ∈ C n := AddSubgroup.mem_iSup_of_directed hm.directed_le
  refine ⟨B, ?_, (he x).mpr ⟨0, AddSubgroup.subset_closure (mem_singleton _)⟩, ?_⟩
  · exact (countable_iUnion hc).mono fun y hy ↦ mem_iUnion.mpr ((he y).mp hy)
  intro b hb y hy
  obtain ⟨n, hn⟩ := (he _).mp hb
  exact (he _).mpr ⟨n + 1, AddSubgroup.subset_closure
    (Or.inr (mem_iUnion₂.mpr ⟨b, hn, hy⟩))⟩


namespace System

variable [LinearOrder I] (A : System I G)

theorem countable_subsystem (x : G) :
    ∃ B : AddSubgroup G, (B : Set G).Countable ∧ x ∈ B ∧ A.Closed B := by
  let S (y : G) := {i | y ∈ A.reach i ∧ y ∉ A.H i}
  have hs (y : G) : (S y).Subsingleton := by
    intro i hi j hj
    rcases lt_trichotomy i j with h | h | h
    · exact (hj.2 (A.monotone h hi.1)).elim
    · exact h
    · exact (hi.2 (A.monotone h hj.1)).elim
  let D (y : G) := ⋃ i ∈ S y, insert (A.e i) (range (A.s i))
  obtain ⟨B, hB, hx, h⟩ := countable_closed x D fun y ↦ (hs y).countable.biUnion
    fun i _ ↦ (countable_range (A.s i)).insert _
  refine ⟨B, hB, hx, ?_⟩
  rintro i ⟨b, hb, hi⟩
  have hs : insert (A.e i) (range (A.s i)) ⊆ (B : Set G) :=
    fun _ hy ↦ h b hb (mem_iUnion₂.mpr ⟨i, hi, hy⟩)
  exact ⟨hs (mem_insert _ _), fun n ↦ hs (mem_insert_of_mem _ (mem_range_self n))⟩

theorem inj : Injective A.e := by
  have hlt {i j : I} (h : i < j) : A.e i ≠ A.e j := by
    intro he
    exact A.fresh j (he ▸ A.monotone h (A.mem_reach i))
  intro i j he
  exact le_antisymm (le_of_not_gt (fun h ↦ hlt h he.symm)) (le_of_not_gt (fun h ↦ hlt h he))

open HighRank (blocks Limits)

variable [DecidableEq G]

theorem local_solution (L : Limits I blocks)
    (hp : ∀ i, Prepared (A.m i) (fun n ↦ A.s i n - A.e i))
    {x : G} (hx : x ≠ 0) {B : AddSubgroup G} (hc : (B : Set G).Countable)
    (hB : A.Closed B) (hxB : x ∈ B) :
    ∃ φ : G →+ UnitAddCircle, φ x ≠ 0 ∧
      ∀ i, A.e i ∈ B → Tendsto (φ ∘ A.s i) (L.p i) (𝓝 (φ (A.e i))) := by
  let S := {i | A.e i ∈ B}
  let s (i : S) (n : ℕ) : B := ⟨A.s i.val n - A.e i.val, B.sub_mem
    (A.covered hB _ i.property n) i.property⟩
  obtain ⟨W, hd, hw⟩ := L.thin S (hc.preimage A.inj)
  have : Countable B := hc.to_subtype
  have hx' : (⟨x, hxB⟩ : B) ≠ 0 := fun he ↦ hx (congrArg Subtype.val he)
  obtain ⟨ψ, hψ, ht⟩ := local_character hx' (fun i : S ↦ A.m i.val) s
    (fun i ↦ prepared_of_subgroup B (s i) (hp i.val)) W hw
    (fun i ↦ L.p i.val) (fun i ↦ L.free i.val) hd
  obtain ⟨φ, he⟩ := (Module.Baer.of_divisible UnitAddCircle).extension_property_addMonoidHom
    B.subtype B.subtype_injective ψ
  have heq (y : B) : φ y.val = ψ y := DFunLike.congr_fun he y
  refine ⟨φ, (heq ⟨x, hxB⟩).trans_ne hψ, fun i hi ↦ ?_⟩
  have ht' : Tendsto (fun n ↦ φ (A.s i n - A.e i)) (L.p i) (𝓝 0) :=
    (ht ⟨i, hi⟩).congr fun n ↦ (heq (s ⟨i, hi⟩ n)).symm
  simpa [Function.comp_def] using ht'.add_const (φ (A.e i))

theorem separate [WellFoundedLT I] (L : Limits I blocks)
    (hp : ∀ i, Prepared (A.m i) (fun n ↦ A.s i n - A.e i))
    {x : G} (hx : x ≠ 0) :
    ∃ χ : G →+ UnitAddCircle, χ x ≠ 0 ∧
      ∀ i, Tendsto (χ ∘ A.s i) (L.p i) (𝓝 (χ (A.e i))) := by
  obtain ⟨B, hc, hxB, hB⟩ := A.countable_subsystem x
  obtain ⟨φ, hφ, ht⟩ := A.local_solution L hp hx hc hB hxB
  obtain ⟨χ, hχ, ht'⟩ := A.extend hB φ L.p ht
  exact ⟨χ, (hχ _ hxB).trans_ne hφ, ht'⟩

end System

end TopologyByExample.OpenProblems.Resolved.MixedGroups
