/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FoxTower
public import Mathlib.Topology.Algebra.FilterBasis
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Tactic.Group

/-!
# A coarse group topology on a product of quotients of a free group

On the product of the quotients of a free group by the subgroups `M j` we consider the subgroups
`W F n` of all families that agree up to the index `n` with the image of an element of `KF S F`.
They form a base at the identity for a Hausdorff group topology that is strictly coarser than the
product topology of the discrete topologies. The proof uses that related generators commute modulo
all members of the tower.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CrossedHom

variable {K : Type}

theorem generators_commute {E : K → K → Prop} {ξ η : K} (h1 : E ξ η) (h2 : E η ξ) (j : ℕ) :
    FreeGroup.of ξ * FreeGroup.of η * (FreeGroup.of η * FreeGroup.of ξ)⁻¹ ∈ Tw E j := by
  induction j with
  | zero => exact mem_Tw_zero _
  | succ j ih =>
    refine ⟨ih, ?_⟩
    have h3 {ξ η : K} (h : E ξ η) : act (FreeGroup.of ξ) (e E (Tw E j) η) = e E (Tw E j) η := by
      have h4 : (FreeGroup.of ξ) • (pt η 1 : Y E (Tw E j)) = pt η 1 := by
        rw [smul_pt, pt_eq, mul_one, mul_one]
        exact inv_mem (Subgroup.mem_sup_right (Subgroup.subset_closure ⟨ξ, h, rfl⟩))
      rw [e, act_single, h4]
    have hp := D_mul (E := E) (N := Tw E j) (FreeGroup.of ξ) (FreeGroup.of η)
    have hq := D_mul (E := E) (N := Tw E j) (FreeGroup.of η) (FreeGroup.of ξ)
    rw [D_of, D_of, h3 h1] at hp
    rw [D_of, D_of, h3 h2] at hq
    have h5 := D_mul (E := E) (N := Tw E j)
      (FreeGroup.of ξ * FreeGroup.of η * (FreeGroup.of η * FreeGroup.of ξ)⁻¹)
      (FreeGroup.of η * FreeGroup.of ξ)
    rw [act_eq_of_mem ih, inv_mul_cancel_right, hp, hq, add_comm (e E (Tw E j) ξ)] at h5
    exact right_eq_add.1 h5

theorem words_commute {E : K → K → Prop} {A B : Set K} (h : ∀ ξ ∈ A, ∀ η ∈ B, E ξ η ∧ E η ξ) (j : ℕ)
    (u w : FreeGroup K) : Commute (QuotientGroup.mk' (Tw E j) (ρ A u))
      (QuotientGroup.mk' (Tw E j) (ρ B w)) := by
  induction u using FreeGroup.induction_on with
  | one => simp
  | inv_of ξ h1 =>
    rw [map_inv, map_inv]
    exact h1.inv_left
  | mul x y hx hy =>
    rw [map_mul, map_mul]
    exact hx.mul_left hy
  | of ξ =>
    by_cases hξ : ξ ∈ A
    swap
    · rw [ρ_of_not_mem hξ, map_one]
      exact Commute.one_left _
    induction w using FreeGroup.induction_on with
    | one => simp
    | inv_of η h1 =>
      rw [map_inv, map_inv]
      exact h1.inv_right
    | mul x y hx hy =>
      rw [map_mul, map_mul]
      exact hx.mul_right hy
    | of η =>
      by_cases hη : η ∈ B
      · rw [ρ_of_mem hξ, ρ_of_mem hη]
        have h1 := generators_commute (h ξ hξ η hη).1 (h ξ hξ η hη).2 j
        change _ * _ = _ * _
        rw [← map_mul, ← map_mul, ← mul_inv_eq_one, ← map_inv, ← map_mul]
        exact (QuotientGroup.eq_one_iff _).2 h1
      · rw [ρ_of_not_mem hη, map_one]
        exact Commute.one_right _

section Product

variable (f : K → ℕ → ℕ) (c : K → K → Option ℕ)
  (code : ℕ × List ℕ × FreeGroup (List ℕ) × List ℕ → ℕ) (S : K → Finset K)

/-- The quotient by the subgroup of the colouring on level `j`. -/
abbrev Hq (j : ℕ) : Type := FreeGroup K ⧸ M f c code S j

variable {f c code S}

theorem commute_mk {A F : Finset K} {y u : FreeGroup K} (hy : ρ (A : Set K) y = y) (hA : A ⊆ F)
    (hu : u ∈ KF S F) (j : ℕ) : (y * u : Hq f c code S j) = u * y := by
  have h1 := words_commute (E := Rel S) (A := A) (B := {ξ | F ⊆ S ξ})
    (fun ξ hξ η hη ↦ ⟨Or.inl (hη (hA hξ)), Or.inr (hη (hA hξ))⟩) (j + 2) y u
  have h2 : ρ {ξ | F ⊆ S ξ} u = u := hu
  rw [hy, h2] at h1
  have h3 : ((y * u : FreeGroup K) : FreeGroup K ⧸ Tw (Rel S) (j + 2)) = (u * y : FreeGroup K) := h1
  exact QuotientGroup.eq.2 (Tw_le_M (QuotientGroup.eq.1 h3))

variable (f c code S) in
/-- The families that agree up to `n` with the image of an element of `KF S F`. -/
def W (F : Finset K) (n : ℕ) : Subgroup (∀ j, Hq f c code S j) where
  carrier := {h | ∃ u ∈ KF S F, ∀ k ≤ n, h k = u}
  one_mem' := ⟨1, one_mem _, fun _ _ ↦ rfl⟩
  mul_mem' := fun ⟨u, hu, h1⟩ ⟨w, hw, h2⟩ ↦ ⟨u * w, mul_mem hu hw, fun k hk ↦ by
    rw [Pi.mul_apply, h1 k hk, h2 k hk]
    rfl⟩
  inv_mem' := fun ⟨u, hu, h1⟩ ↦ ⟨u⁻¹, inv_mem hu, fun k hk ↦ by
    rw [Pi.inv_apply, h1 k hk]
    rfl⟩

theorem W_anti {F F' : Finset K} {n n' : ℕ} (hF : F ⊆ F') (hn : n ≤ n') :
    W f c code S F' n' ≤ W f c code S F n :=
  fun _ ⟨u, hu, h⟩ ↦ ⟨u, KF_anti hF hu, fun k hk ↦ h k (hk.trans hn)⟩

theorem exists_conj (h₀ : ∀ j, Hq f c code S j) (F : Finset K) (n : ℕ) : ∃ F',
    ∀ h ∈ W f c code S F' n,
    h₀ * h * h₀⁻¹ ∈ W f c code S F n := by
  classical
  choose y hy using fun k ↦ QuotientGroup.mk_surjective (h₀ k)
  choose A hA using fun k ↦ exists_finset (y k)
  refine ⟨F ∪ (Finset.range (n + 1)).biUnion A, ?_⟩
  rintro h ⟨u, hu, h1⟩
  refine ⟨u, KF_anti Finset.subset_union_left hu, fun k hk ↦ ?_⟩
  have h2 : A k ⊆ F ∪ (Finset.range (n + 1)).biUnion A :=
    (Finset.subset_biUnion_of_mem A (Finset.mem_range.2 (Nat.lt_succ_of_le hk))).trans
      Finset.subset_union_right
  rw [Pi.mul_apply, Pi.mul_apply, Pi.inv_apply, h1 k hk, ← hy k, commute_mk (hA k) h2 hu,
    mul_inv_cancel_right]

variable (f c code S) in
/-- The base at the identity of the coarse topology. -/
@[instance_reducible]
noncomputable def basis : GroupFilterBasis (∀ j, Hq f c code S j) where
  sets := {U | ∃ F n, U = W f c code S F n}
  nonempty := ⟨_, ∅, 0, rfl⟩
  inter_sets := by
    classical
    rintro _ _ ⟨F, n, rfl⟩ ⟨F', n', rfl⟩
    exact ⟨_, ⟨F ∪ F', max n n', rfl⟩, subset_inter
      (W_anti Finset.subset_union_left (le_max_left _ _))
      (W_anti Finset.subset_union_right (le_max_right _ _))⟩
  one' := by
    rintro _ ⟨F, n, rfl⟩
    exact one_mem _
  mul' := by
    rintro _ ⟨F, n, rfl⟩
    exact ⟨_, ⟨F, n, rfl⟩, mul_subset_iff.2 fun _ h1 _ h2 ↦ mul_mem h1 h2⟩
  inv' := by
    rintro _ ⟨F, n, rfl⟩
    exact ⟨_, ⟨F, n, rfl⟩, fun _ h ↦ inv_mem h⟩
  conj' := by
    rintro h₀ _ ⟨F, n, rfl⟩
    obtain ⟨F', h⟩ := exists_conj h₀ F n
    exact ⟨_, ⟨F', n, rfl⟩, h⟩

theorem mem_nhds_iff {U : Set (∀ j, Hq f c code S j)} :
    U ∈ @nhds _ (basis f c code S).topology 1 ↔ ∃ F n, (W f c code S F n : Set _) ⊆ U := by
  rw [(basis f c code S).nhds_one_hasBasis.mem_iff]
  constructor
  · rintro ⟨_, ⟨F, n, rfl⟩, h⟩
    exact ⟨F, n, h⟩
  · rintro ⟨F, n, h⟩
    exact ⟨_, ⟨F, n, rfl⟩, h⟩

theorem t2Space [Infinite K] : @T2Space _ (basis f c code S).topology := by
  classical
  let _ := (basis f c code S).topology
  have := (basis f c code S).isTopologicalGroup
  refine IsTopologicalGroup.t2Space_of_one_sep fun h hh ↦ ?_
  by_contra! h1
  refine hh (funext fun n ↦ ?_)
  obtain ⟨y, hy⟩ := QuotientGroup.mk_surjective (h (n + 1))
  obtain ⟨A, hA⟩ := exists_finset y
  obtain ⟨β, hβ⟩ := Infinite.exists_notMem_finset (A.biUnion S)
  obtain ⟨u, hu, h2⟩ : h ∈ W f c code S {β} (n + 1) :=
    h1 _ (mem_nhds_iff.2 ⟨{β}, n + 1, subset_rfl⟩)
  have h3 : u⁻¹ * y ∈ Tw (Rel S) (n + 2) :=
    M_le (f := f) (c := c) (code := code) (QuotientGroup.eq.1 ((h2 _ le_rfl).symm.trans hy.symm))
  have h4 : ρ (A : Set K) u = 1 := by
    have h5 : ρ {ξ | {β} ⊆ S ξ} u = u := hu
    have h6 : (A : Set K) ∩ {ξ | {β} ⊆ S ξ} = ∅ := by
      refine Set.eq_empty_of_forall_notMem fun ξ hξ ↦ hβ ?_
      exact Finset.mem_biUnion.2 ⟨ξ, hξ.1, Finset.singleton_subset_iff.1 hξ.2⟩
    rw [← h5, ρ_ρ, h6, ρ_empty]
  have h5 : y ∈ Tw (Rel S) (n + 2) := by
    have h6 := Stable.out (A : Set K) _ h3
    rwa [map_mul, map_inv, h4, hA, inv_one, one_mul] at h6
  have h6 : u ∈ Tw (Rel S) (n + 2) := by
    have h7 := mul_mem h5 (inv_mem h3)
    rwa [mul_inv_rev, inv_inv, mul_inv_cancel_left] at h7
  rw [h2 n (Nat.le_succ n)]
  exact (QuotientGroup.eq_one_iff u).2 (Tw_le_M h6)

theorem pi_le [∀ j, TopologicalSpace (Hq f c code S j)] [∀ j, DiscreteTopology (Hq f c code S j)] :
    Pi.topologicalSpace ≤ (basis f c code S).topology := by
  refine le_of_nhds_le_nhds fun x ↦ ?_
  refine ((basis f c code S).nhds_hasBasis x).ge_iff.2 ?_
  rintro _ ⟨F, n, rfl⟩
  have h1 : IsOpen {y : ∀ j, Hq f c code S j | ∀ k ∈ Finset.range (n + 1), y k = x k} := by
    have h2 : {y : ∀ j, Hq f c code S j | ∀ k ∈ Finset.range (n + 1), y k = x k} =
        ⋂ k ∈ Finset.range (n + 1), {y | y k = x k} := by
      ext
      simp
    rw [h2]
    exact isOpen_biInter_finset fun k _ ↦ (isOpen_discrete {x k}).preimage (continuous_apply k)
  refine mem_of_superset (h1.mem_nhds fun _ _ ↦ rfl) fun y hy ↦ ?_
  refine ⟨x⁻¹ * y, ⟨1, one_mem _, fun k hk ↦ ?_⟩, mul_inv_cancel_left _ _⟩
  rw [Pi.mul_apply, Pi.inv_apply, hy k (Finset.mem_range.2 (Nat.lt_succ_of_le hk)), inv_mul_cancel]
  rfl

theorem not_mem_nhds (hS : Surjective S) :
    {h : ∀ j, Hq f c code S j | h 0 = 1} ∉ @nhds _ (basis f c code S).topology 1 := by
  intro h
  obtain ⟨F, n, h1⟩ := mem_nhds_iff.1 h
  obtain ⟨ξ, rfl⟩ := hS F
  have h2 : FreeGroup.of ξ ∈ KF S (S ξ) := ρ_of_mem (Finset.Subset.refl _)
  have h3 : (FreeGroup.of ξ : Hq f c code S 0) = 1 :=
    @h1 (fun _ ↦ (FreeGroup.of ξ : FreeGroup K)) ⟨_, h2, fun _ _ ↦ rfl⟩
  have h4 := (M_le ((QuotientGroup.eq_one_iff _).1 h3)).2
  rw [D_of, e, Finsupp.single_eq_zero] at h4
  exact one_ne_zero h4

variable (f c code S) in
/-- The image of the product of `KF S F` and a member of the tower. -/
noncomputable def Kt (j : ℕ) (F : Finset K) : Subgroup (Hq f c code S j) :=
  (KF S F ⊔ Tw (Rel S) (j + 1)).map (QuotientGroup.mk' _)

variable (f c code S) in
/-- The disjoint union of the coset spaces of the subgroups `Kt`. -/
abbrev Xq (j : ℕ) : Type := Σ F, Hq f c code S j ⧸ Kt f c code S j F

theorem stabilizer_mem (j : ℕ) (x : Xq f c code S j) :
    {h : ∀ j, Hq f c code S j | h j • x = x} ∈ @nhds _ (basis f c code S).topology 1 := by
  classical
  obtain ⟨F, x⟩ := x
  obtain ⟨h, rfl⟩ := QuotientGroup.mk_surjective x
  obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective h
  obtain ⟨A, hA⟩ := exists_finset y
  refine mem_nhds_iff.2 ⟨F ∪ A, j, ?_⟩
  rintro h ⟨u, hu, h1⟩
  refine congrArg (Sigma.mk F) (QuotientGroup.eq.2 ?_)
  change (h j * _)⁻¹ * _ ∈ _
  rw [h1 j le_rfl, ← commute_mk hA Finset.subset_union_right hu, mul_inv_rev, inv_mul_cancel_right]
  exact ⟨u⁻¹, Subgroup.mem_sup_left (inv_mem (KF_anti Finset.subset_union_left hu)), rfl⟩

theorem exists_of_smul_eq {j : ℕ} {F : Finset K} {h : Hq f c code S j}
    (hh : h • (⟨F, ((1 : Hq f c code S j) : Hq f c code S j ⧸ Kt f c code S j F)⟩ : Xq f c code
      S j) =
      ⟨F, ((1 : Hq f c code S j) : Hq f c code S j ⧸ Kt f c code S j F)⟩) :
    ∃ u ∈ KF S F, ∃ z ∈ Tw (Rel S) (j + 1), h = u * z := by
  have h1 := QuotientGroup.eq.1 (eq_of_heq (Sigma.mk.inj hh).2)
  have h2 : h⁻¹ ∈ Kt f c code S j F := by simpa using h1
  obtain ⟨w, hw, h3⟩ := inv_mem h2
  obtain ⟨u, hu, z, hz, rfl⟩ := Subgroup.mem_sup_of_normal_right.1 hw
  exact ⟨u, hu, z, hz, by rw [← inv_inv h, ← h3]; rfl⟩

end Product

end TopologyByExample.OpenProblems.Resolved.CrossedHom
