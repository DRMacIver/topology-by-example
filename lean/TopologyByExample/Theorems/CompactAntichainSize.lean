/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Order.Antichain
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Separation.GDelta
import all TopologyByExample.Theorems.CompactBlockers
import TopologyByExample.Theorems.OpenProblemTheorems
import Mathlib.Topology.Clopen

/-!
# The size of a compact antichain under first countability

Every uncountable compact space in which points are Gδ has a closed
subspace mapping continuously onto Cantor space. In the finite transversal
argument, each ranked closed set is countable. The disjoint subtrees of an
unranked closed set give the clopen sets that read off the bits of a branch.

A specialisation antichain is T₁ in its subspace topology. When it is
compact and first countable, Gryzlov's theorem supplies the matching
upper bound of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CompactBlockers

/-- Remove a finite set meeting all the remaining closed subsets
of the same or higher rank. What remains is a countable union of
closed sets of smaller rank. -/
private theorem countable_of_ranked (hg : ∀ x : X, IsGδ ({x} : Set X))
    {s : Set X} (hs : IsClosed s) (hr : Ranked s) : s.Countable := by
  induction h : rank s using WellFoundedLT.induction generalizing s with
  | ind α ih =>
    obtain ⟨b, hb, drop⟩ := exists_blocker hr
    have hgb : IsGδ b := by
      simpa only [biUnion_of_singleton] using
        IsGδ.biUnion (f := fun x ↦ ({x} : Set X)) hb (fun x _ ↦ hg x)
    obtain ⟨U, ho, he⟩ := isGδ_iff_eq_iInter_nat.mp hgb
    have parts (i : ℕ) : (s \ U i).Countable := by
      rcases (s \ U i).eq_empty_or_nonempty with h0 | hne
      · exact h0.symm ▸ countable_empty
      have hd : Disjoint (s \ U i) b :=
        disjoint_left.mpr fun _ hx hy ↦ hx.2 (mem_iInter.mp (he ▸ hy) i)
      have hc := hs.sdiff (ho i)
      obtain ⟨ht, hlt⟩ := drop _ hc hne sdiff_subset hd
      exact ih _ (hlt.trans_eq h) hc ht rfl
    refine (hb.countable.union (countable_iUnion parts)).mono fun x hx ↦ ?_
    by_cases hx' : x ∈ b
    · exact .inl hx'
    rw [he, mem_iInter] at hx'
    obtain ⟨i, hi⟩ := not_forall.mp hx'
    exact .inr (mem_iUnion.mpr ⟨i, hx, hi⟩)

variable [CompactSpace X]

/-- The left and right children at each level separate the branches
by relatively clopen sets on a common closed subspace. -/
private theorem cantor_of_unranked (s : Large X) :
    ∃ F : Set X, IsClosed F ∧ ∃ f : F → ℕ → Bool, Continuous f ∧ Function.Surjective f := by
  choose child sub apart using split (X := X)
  let level : ℕ → Set (Large X) :=
    Nat.rec {s} fun _ L ↦ ⋃ t ∈ L, range (child t)
  have fin (n : ℕ) : (level n).Finite := by
    induction n with
    | zero => exact finite_singleton _
    | succ n ih => exact ih.biUnion fun _ _ ↦ finite_range _
  have agree (t : Large X) (i j : Bool) {x : X}
      (hi : x ∈ (child t i).val) (hj : x ∈ (child t j).val) : i = j := by
    cases i <;> cases j
    · rfl
    · exact (disjoint_left.mp (apart t) hi hj).elim
    · exact (disjoint_left.mp (apart t) hj hi).elim
    · rfl
  have unique (n : ℕ) {x : X} {t u : Large X} (ht : t ∈ level n) (hu : u ∈ level n)
      (hx : x ∈ t.val) (hy : x ∈ u.val) : t = u := by
    induction n generalizing t u with
    | zero => exact (mem_singleton_iff.mp ht).trans (mem_singleton_iff.mp hu).symm
    | succ n ih =>
      obtain ⟨a, ha, i, rfl⟩ := mem_iUnion₂.mp ht
      obtain ⟨b, hb, j, rfl⟩ := mem_iUnion₂.mp hu
      obtain rfl := ih ha hb (sub a i hx) (sub b j hy)
      rw [agree a i j hx hy]
  let side (n : ℕ) (b : Bool) := ⋃ t ∈ level n, (child t b).val
  have closed (n b) : IsClosed (side n b) :=
    (fin n).isClosed_biUnion fun t _ ↦ (child t b).property.1
  have dis (n : ℕ) : Disjoint (side n false) (side n true) := by
    refine disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp hx
    obtain ⟨u, hu, hyu⟩ := mem_iUnion₂.mp hy
    obtain rfl := unique n ht hu (sub t false hxt) (sub u true hyu)
    exact disjoint_left.mp (apart t) hxt hyu
  let F := ⋂ n, side n false ∪ side n true
  let U (n : ℕ) := (Subtype.val : F → X) ⁻¹' side n true
  have clopen (n) : IsClopen (U n) := by
    have eq : U n = ((Subtype.val : F → X) ⁻¹' side n false)ᶜ := by
      ext x
      exact ⟨fun hx hy ↦ disjoint_left.mp (dis n) hy hx,
        fun hx ↦ (mem_iInter.mp x.property n).resolve_left hx⟩
    exact ⟨(closed n true).preimage continuous_subtypeVal,
      eq.symm ▸ ((closed n false).preimage continuous_subtypeVal).isOpen_compl⟩
  let f (x : F) (i : ℕ) := (U i).boolIndicator x
  refine ⟨F, isClosed_iInter fun n ↦ (closed n false).union (closed n true), f,
    continuous_pi fun n ↦ (continuous_boolIndicator_iff_isClopen _).mpr (clopen n), ?_⟩
  intro a
  let path : ℕ → Large X := Nat.rec s fun n t ↦ child t (a n)
  have mem (n : ℕ) : path n ∈ level n := by
    induction n with
    | zero => exact mem_singleton _
    | succ n ih => exact mem_iUnion₂.mpr ⟨path n, ih, a n, rfl⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (path n).val) (fun n ↦ sub (path n) (a n))
    (fun n ↦ unranked_nonempty (path n).property.2) s.property.1.isCompact
    (fun n ↦ (path n).property.1)
  have hit (n : ℕ) : x ∈ side n (a n) :=
    mem_iUnion₂.mpr ⟨path n, mem n, mem_iInter.mp hx (n + 1)⟩
  have hxF : x ∈ F := mem_iInter.mpr fun n ↦ by
    cases h : a n with
    | false => exact .inl (h ▸ hit n)
    | true => exact .inr (h ▸ hit n)
  refine ⟨⟨x, hxF⟩, funext fun n ↦ ?_⟩
  rw [Bool.eq_iff_iff]
  refine ((U n).mem_iff_boolIndicator ⟨x, hxF⟩).symm.trans ?_
  change x ∈ side n true ↔ a n = true
  refine ⟨fun ht ↦ ?_, fun h ↦ h ▸ hit n⟩
  exact (Bool.eq_false_or_eq_true (a n)).resolve_right
    fun h ↦ disjoint_left.mp (dis n) (h ▸ hit n) ht

/-- An uncountable compact space with Gδ points has a closed subspace
that maps continuously onto Cantor space. -/
theorem cantor_of_uncountable (hg : ∀ x : X, IsGδ ({x} : Set X)) (h : ¬ Countable X) :
    ∃ F : Set X, IsClosed F ∧ ∃ f : F → ℕ → Bool, Continuous f ∧ Function.Surjective f :=
  cantor_of_unranked ⟨univ, isClosed_univ, fun hr ↦
    h (countable_univ_iff.mp (countable_of_ranked hg isClosed_univ hr))⟩

end CompactBlockers

/-- A compact specialisation antichain in a first-countable space is
countable or has exactly continuum many points. In the latter case
a relatively closed subset maps continuously onto Cantor space. -/
theorem compact_antichain_dichotomy [FirstCountableTopology X] {A : Set X}
    (hk : IsCompact A) (ha : IsAntichain SpecLE A) :
    A.Countable ∨ (#A = 𝔠 ∧ ∃ F : Set A, IsClosed F ∧
      ∃ f : F → ℕ → Bool, Continuous f ∧ Function.Surjective f) := by
  by_cases h : A.Countable
  · exact .inl h
  have : T1Space A := t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦
    Subtype.ext (by_contra fun hne ↦ ha y.property x.property (Ne.symm hne)
      (specLE_iff_specializes.mpr (hxy.map continuous_subtypeVal)))
  have : CompactSpace A := isCompact_iff_compactSpace.mp hk
  obtain ⟨F, hF, f, hf, hsurj⟩ := CompactBlockers.cantor_of_uncountable
    (X := A) IsGδ.singleton (fun hc ↦ h (countable_coe_iff.mp hc))
  have low : 𝔠 ≤ #F := by
    simpa only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0,
      lift_continuum, lift_uzero] using lift_mk_le_lift_mk_of_surjective hsurj
  exact .inr ⟨le_antisymm OpenProblemTheorems.gryzlov_compact_firstCountable_t1_card_le_continuum
    (low.trans (mk_set_le _)), F, hF, f, hf, hsurj⟩

end TopologyByExample
