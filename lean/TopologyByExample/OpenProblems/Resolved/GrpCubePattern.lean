/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.UnitInterval
import Mathlib.SetTheory.Cardinal.Arithmetic
import TopologyByExample.Theorems.CubeRecursion

/-!
# Finite patterns that a compact subset of a Tychonoff cube omits

Let `X` be a compact subset of the cube `I^τ` that contains no face given by fewer than `|τ|`
coordinates. We show that for every set `S` of fewer than `|τ|` coordinates there are a finite set
`F` of coordinates outside `S` and a point `q` such that no point of `X` agrees with `q` on `F`.

For a set `A` of coordinates and a point `p` consider the open set `V` of all `y ∈ I^S` such that no
point of `X` agrees with `y` on `S` and with `p` on `A \ S`. The cube `I^S` has a base with at most
`|S| + ℵ₀` members. We go through this base and enlarge `A` whenever this has the effect that the
next member of the base is contained in `V`. In the end every `y ∈ I^S` belongs to `V`, because the
face given by `y` and `p` contains a point outside `X`, and a finite number of coordinates of this
point could be used to enlarge `A`. So no point of `X` agrees with `p` on `A \ S`, and the claim
follows by compactness.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CubeFaces

open TopologyByExample.CubeFaces

variable {τ : Type}

/-- The set contains no face that is given by fewer coordinates than the cube has. -/
@[expose] public def Faceless (X : Set (τ → I)) : Prop :=
  ∀ (A : Set τ) (p : τ → I), #A < #τ → ∃ z ∉ X, EqOn z p A

/-- No point of `X` agrees with `y` on `S` and with `p` on the remaining part of `A`. -/
def Miss (X : Set (τ → I)) (S A : Set τ) (y p : τ → I) : Prop :=
  ∀ x ∈ X, EqOn x y S → ¬EqOn x p (A \ S)

/-- The members of a base of the cube with coordinates in `S`. -/
def box {S : Set τ} (G : Finset (S × countableBasis I)) : Set (τ → I) :=
  {y | ∀ s ∈ G, y s.1 ∈ s.2.val}

theorem exists_box {S : Set τ} {y : τ → I} {E : Finset τ} {u : τ → Set I}
    (hu : ∀ a ∈ E, IsOpen (u a) ∧ y a ∈ u a) :
    ∃ G : Finset (S × countableBasis I), y ∈ box G ∧ ∀ z ∈ box G, ∀ a ∈ E, a ∈ S → z a ∈ u a := by
  classical
  have h (a : τ) : ∃ v : countableBasis I, a ∈ E → y a ∈ v.val ∧ v.val ⊆ u a := by
    by_cases ha : a ∈ E
    · obtain ⟨v, hv, h⟩ := (isBasis_countableBasis I).exists_subset_of_mem_open (hu a ha).2
        (hu a ha).1
      exact ⟨⟨v, hv⟩, fun _ ↦ h⟩
    · obtain ⟨v, hv, -⟩ := (isBasis_countableBasis I).exists_subset_of_mem_open (mem_univ (y a))
        isOpen_univ
      exact ⟨⟨v, hv⟩, fun h ↦ absurd h ha⟩
  choose v hv using h
  refine ⟨(E.subtype (· ∈ S)).image fun s ↦ (s, v s), fun s hs ↦ ?_, fun z hz a ha haS ↦ ?_⟩
  · obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hs
    exact (hv a (Finset.mem_subtype.1 ha)).1
  · exact (hv a ha).2 (hz (⟨a, haS⟩, v a) (Finset.mem_image_of_mem _
      (Finset.mem_subtype.2 (show (⟨a, haS⟩ : S).val ∈ E from ha))))

theorem mk_index {S : Set τ} : #(Finset (S × countableBasis I)) ≤ max #S ℵ₀ := by
  have hb : #(countableBasis I) ≤ ℵ₀ := (countable_countableBasis I).le_aleph0
  have h1 : #(S × countableBasis I) ≤ max #S ℵ₀ := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' (le_max_left _ _) (hb.trans (le_max_right _ _))).trans
      (mul_eq_self (le_max_right _ _)).le
  rcases finite_or_infinite (S × countableBasis I) with h | h
  · have := Fintype.ofFinite (S × countableBasis I)
    exact mk_lt_aleph0.le.trans (le_max_right _ _)
  · rwa [mk_finset_of_infinite]

/-- A compact set without large faces omits a finite pattern outside every small set of
coordinates. -/
public theorem Faceless.exists_pattern {X : Set (τ → I)} (hX : Faceless X) (hc : IsCompact X)
    (hτ : ℵ₀ < #τ) {S : Set τ} (hS : #S < #τ) :
    ∃ (F : Finset τ) (q : τ → I), Disjoint (F : Set τ) S ∧ ∀ x ∈ X, ¬EqOn x q F := by
  classical
  let κ := max #S ℵ₀
  have hκ : ℵ₀ ≤ κ := le_max_right _ _
  have hκτ : κ < #τ := max_lt hS hτ
  let ι := (#(Finset (S × countableBasis I))).ord.ToType
  have hι : #ι = #(Finset (S × countableBasis I)) := mk_ord_toType _
  obtain ⟨G⟩ := Cardinal.eq.1 hι
  have hικ (ξ : ι) : max κ #(Iio ξ) = κ :=
    max_eq_left ((mk_set_le _).trans (hι.trans_le mk_index))
  obtain ⟨x, A, -, hA, hx⟩ := exists_point (τ := τ) hκ
    (fun ξ A p ↦ (∃ (B : Set τ) (q : τ → I), A ⊆ B ∧ #B ≤ κ ∧ EqOn q p A ∧
      ∀ y ∈ box (G ξ), Miss X S B y q) → ∀ y ∈ box (G ξ), Miss X S A y p)
    (fun ξ A p q hqp h ⟨B, r, h1, h2, h3, h4⟩ y hy z hz hzy hzq ↦
      h ⟨B, r, h1, h2, h3.trans hqp, h4⟩ y hy z hz hzy (hzq.trans (hqp.mono sdiff_subset)))
    (fun ξ A₀ p₀ hA₀ ↦ by
      rw [hικ] at hA₀ ⊢
      by_cases h : ∃ (B : Set τ) (q : τ → I), A₀ ⊆ B ∧ #B ≤ κ ∧ EqOn q p₀ A₀ ∧
        ∀ y ∈ box (G ξ), Miss X S B y q
      · obtain ⟨B, q, h1, h2, h3, h4⟩ := h
        exact ⟨B, q, h1, h2, h3, fun _ ↦ h4⟩
      · exact ⟨A₀, p₀, subset_rfl, hA₀, fun _ _ ↦ rfl, fun h1 ↦ absurd h1 h⟩)
    (A₀ := ∅) (by simp) 0
  let B : Set τ := ⋃ ξ, A ξ
  have hB : #B ≤ κ := by
    refine (mk_iUnion_le A).trans ((mul_le_mul' (hι.trans_le mk_index) (ciSup_le' fun ξ ↦ ?_)).trans
      (mul_eq_self hκ).le)
    exact (hA ξ).trans_eq (hικ ξ)
  have hmiss (y : τ → I) : Miss X S B y x := by
    let w : τ → I := S.piecewise y x
    have hwS : EqOn w y S := fun a ha ↦ piecewise_eq_of_mem _ _ _ ha
    have hwB : EqOn w x (B \ S) := fun a ha ↦ piecewise_eq_of_notMem _ _ _ ha.2
    obtain ⟨z, hzX, hz⟩ := hX (S ∪ B) w ((mk_union_le _ _).trans_lt
      (((add_le_add (le_max_left _ _) hB).trans (add_eq_self hκ).le).trans_lt hκτ))
    obtain ⟨E, u, hu, hE⟩ := isOpen_pi_iff.1 hc.isClosed.isOpen_compl z hzX
    have hzy {a : τ} (ha : a ∈ S) : z a = y a := (hz (.inl ha)).trans (hwS ha)
    obtain ⟨H, hyH, hHu⟩ := exists_box (S := S) (y := z) hu
    obtain ⟨ξ, hξ⟩ := G.surjective H
    have hyH' : y ∈ box (G ξ) := by
      rw [hξ]
      exact fun s hs ↦ hzy s.1.property ▸ hyH s hs
    have h1 := hx ξ ⟨A ξ ∪ E, B.piecewise x z, subset_union_left, ?_, ?_,
      fun y' hy' v hv h2 h3 ↦ ?_⟩ y hyH'
    · exact fun v hv h2 h3 ↦ h1 v hv h2 (h3.mono (sdiff_subset_sdiff_left (subset_iUnion A ξ)))
    · refine (mk_union_le _ _).trans ((add_le_add ((hA ξ).trans_eq (hικ ξ)) ?_).trans
        (add_eq_self hκ).le)
      exact E.countable_toSet.le_aleph0.trans hκ
    · exact fun a ha ↦ piecewise_eq_of_mem _ _ _ (subset_iUnion A ξ ha)
    · refine hE (fun a ha ↦ ?_ : v ∈ _) hv
      by_cases haS : a ∈ S
      · rw [h2 haS]
        exact hHu y' (hξ ▸ hy') a ha haS
      · rw [h3 ⟨.inr ha, haS⟩]
        by_cases haB : a ∈ B
        · rw [piecewise_eq_of_mem _ _ _ haB, ← hwB ⟨haB, haS⟩, ← hz (.inr haB)]
          exact (hu a ha).2
        · rw [piecewise_eq_of_notMem _ _ _ haB]
          exact (hu a ha).2
  obtain ⟨F, hF⟩ := hc.elim_finite_subfamily_closed
    (fun a : (B \ S : Set τ) ↦ {z : τ → I | z a = x a})
    (fun a ↦ isClosed_eq (continuous_apply _) continuous_const) (by
      refine disjoint_left.2 fun z hzX hz ↦ ?_
      exact hmiss z z hzX (fun _ _ ↦ rfl) fun a ha ↦ mem_iInter.1 hz ⟨a, ha⟩)
  refine ⟨F.image Subtype.val, x, ?_, fun z hz h ↦ ?_⟩
  · refine disjoint_left.2 fun a ha ↦ ?_
    obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 ha)
    exact b.property.2
  · refine disjoint_left.1 hF hz (mem_iInter₂.2 fun a ha ↦ ?_)
    exact h (Finset.mem_coe.2 (Finset.mem_image_of_mem _ ha))

end TopologyByExample.OpenProblems.Resolved.CubeFaces
