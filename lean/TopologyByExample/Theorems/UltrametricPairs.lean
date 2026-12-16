/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.PolishSpacesOrderDim
import all TopologyByExample.Theorems.PolishSpacesOrderDim
public import Mathlib.Order.PiLex

/-!
# Ultrametric spaces, orders and discrete kernels

Nested ball partitions give disjoint open refinements and a compatible
generalized order. A different selection from network levels yields a
closed discrete kernel for neighbourhood assignments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Metric Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace UltrametrizableSpace

private theorem ballBasis [h : UltrametrizableSpace X] :
    ∃ B : X → ℕ → Set X,
      (∀ x, (𝓝 x).HasBasis (fun _ ↦ True) (B x)) ∧
      (∀ x, Antitone (B x)) ∧
      (∀ x y n, y ∈ B x n → B x n = B y n) ∧
      (∀ x n, IsOpen (B x n)) := by
  obtain ⟨m, ht, hu⟩ := h.out
  cases ht
  let := m
  have : IsUltrametricDist X := ⟨hu⟩
  refine ⟨fun x n ↦ ball x (1 / (n + 1 : ℝ)), fun x ↦ nhds_basis_ball_inv_nat_succ,
    fun x i j h ↦ ball_subset_ball ?_, fun x y n ↦ IsUltrametricDist.ball_eq_of_mem,
    fun _ _ ↦ isOpen_ball⟩
  gcongr

/-- Use the first ball at each point lying in a member of the given cover. -/
theorem ultraparacompact [UltrametrizableSpace X] : UltraparacompactSpace X := by
  classical
  obtain ⟨B, hb, ha, he, ho⟩ := ballBasis (X := X)
  constructor
  intro U hu hc
  have aux (x : X) : ∃ n, ∃ u ∈ U, B x n ⊆ u := by
    obtain ⟨u, h, hx⟩ := Refinements.member hc x
    obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp ((hu u h).mem_nhds hx)
    exact ⟨n, u, h, hn⟩
  let k (x : X) := Nat.find (aux x)
  let V (x : X) := B x (k x)
  have eq (x y z : X) (hx : z ∈ V x) (hy : z ∈ V y) (h : k x ≤ k y) : V x = V y := by
    have hxy : B x (k x) = B y (k x) :=
      (he _ _ _ hx).trans (he _ _ _ (ha y h hy)).symm
    have hk : k y ≤ k x := Nat.find_min' (aux y) (by rw [← hxy]; exact Nat.find_spec (aux x))
    exact hxy.trans (congrArg (B y) (le_antisymm h hk))
  refine ⟨fun _ ↦ range V, fun _ ↦ ⟨forall_mem_range.mpr (fun x ↦ ho x _), ?_, ?_⟩, ?_⟩
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨V x, mem_range_self x, mem_of_mem_nhds ((hb x).mem_of_mem trivial)⟩
  · exact forall_mem_range.mpr fun x ↦ Nat.find_spec (aux x)
  · rintro z _ ⟨⟨x, rfl⟩, hx⟩ _ ⟨⟨y, rfl⟩, hy⟩
    exact (le_total (k x) (k y)).elim (eq x y z hx hy) fun h ↦ (eq y x z hy hx h).symm

private theorem convexCodes {A : Type*} (f : X → ℕ → A) (hf : Function.Injective f)
    (hb : ∀ x : X, ∀ U ∈ 𝓝 x, ∃ n : ℕ, {y | ∀ j ≤ n, f y j = f x j} ∈ 𝓝 x ∧
      {y | ∀ j ≤ n, f y j = f x j} ⊆ U) [T1Space X] : GeneralizedOrderedSpace X := by
  classical
  let : LinearOrder A := linearOrderOfSTO WellOrderingRel
  let ord := LinearOrder.lift' (fun x ↦ toLex (f x)) (toLex.injective.comp hf)
  refine { out := ⟨ord, ?_⟩ }
  intro x U hu
  obtain ⟨n, hn, hs⟩ := hb x U hu
  refine ⟨_, hn, ⟨?_⟩, hs⟩
  intro y hy z hz w hw
  have le {a b : X} (h : a ≤ b) (i : ℕ) (he : ∀ j < i, f a j = f b j) : f a i ≤ f b i := by
    by_contra! hlt
    have hba : toLex (f b) < toLex (f a) := ⟨i, fun j hj ↦ (he j hj).symm, hlt⟩
    exact (not_lt.mpr h) hba
  intro i hi
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    have hl := le hw.1 i (fun j hj ↦ (hy j (by omega)).trans (ih j hj (by omega)).symm)
    have hr := le hw.2 i (fun j hj ↦ (ih j hj (by omega)).trans (hz j (by omega)).symm)
    exact le_antisymm (hr.trans_eq (hz i hi)) ((hy i hi).symm.trans_le hl)

/-- Lexicographic order on sequences of balls makes every basic ball convex. -/
theorem generalizedOrdered [UltrametrizableSpace X] : GeneralizedOrderedSpace X := by
  obtain ⟨B, hb, ha, he, -⟩ := ballBasis (X := X)
  have : MetrizableSpace X := metrizable_of_ultrametrizable
  have hx (x : X) (n : ℕ) : x ∈ B x n := mem_of_mem_nhds ((hb x).mem_of_mem trivial)
  have hinj : Function.Injective B := by
    intro x y h
    by_contra hne
    obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp (isOpen_compl_singleton.mem_nhds hne)
    exact hn (h.symm ▸ hx y n) rfl
  refine convexCodes B hinj ?_
  intro x U hu
  obtain ⟨n, -, hn⟩ := (hb x).mem_iff.mp hu
  refine ⟨n, mem_of_superset ((hb x).mem_of_mem (i := n) trivial) ?_, ?_⟩
  · exact fun y hy j hj ↦ (he x y j (ha x hj hy)).symm
  · intro y hy
    exact hn ((hy n le_rfl) ▸ hx y n)

/-- Membership in a countable clopen basis gives an embedding into Cantor space. -/
theorem of_secondCountable_zeroDimensional [SecondCountableTopology X] [ZeroDimensionalSpace X]
    [T1Space X] : UltrametrizableSpace X := by
  classical
  obtain ⟨U, hU, hb⟩ := PolishSpaces.exists_nat_clopen_basis (X := X)
  let f : X → ℕ → Bool := fun x n ↦ if x ∈ U n then true else false
  have hc : Continuous f := by
    refine continuous_pi fun n ↦ ?_
    exact Continuous.if (by simp [(hU n).frontier_eq]) continuous_const continuous_const
  have : UltrametrizableSpace (ℕ → Bool) := ultrametrizable_nat_power
  apply of_embedding (f := f)
  refine ⟨⟨?_⟩, fun x y h ↦ ?_⟩
  · ext W
    rw [isOpen_induced_iff]
    constructor
    · intro hw
      let T (n : ℕ) := {g : ℕ → Bool | g n = true}
      have ht (n : ℕ) : IsOpen (T n) :=
        (isOpen_discrete ({true} : Set Bool)).preimage
          (show Continuous (fun g : ℕ → Bool ↦ g n) from continuous_apply n)
      refine ⟨⋃ n, ⋃ (_ : U n ⊆ W), T n, isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ht n, ?_⟩
      ext x
      simp only [T, mem_preimage, mem_iUnion, mem_ofPred_eq, f, ite_eq_left_iff,
        Bool.false_eq_true, imp_false, not_not]
      exact ⟨fun ⟨n, hs, hx⟩ ↦ hs hx, fun hx ↦ by
        obtain ⟨n, hn, hs⟩ := hb W hw x hx
        exact ⟨n, hs, hn⟩⟩
    · rintro ⟨V, hv, rfl⟩
      exact hv.preimage hc
  · by_contra hne
    obtain ⟨n, hx, hs⟩ := hb _ isOpen_compl_singleton x hne
    have hy : y ∉ U n := fun h ↦ hs h rfl
    simpa [f, hx, hy] using congrFun h n

end UltrametrizableSpace

/-- Select one uncovered representative per eligible network member. Local
finiteness at each step and eventual coverage give a closed discrete kernel. -/
theorem vanDouwen_of_t1_sigmaLocallyFiniteNetwork [T1Space X]
    [h : SigmaLocallyFiniteNetwork X] : VanDouwenDSpace X := by
  classical
  intro N hn
  obtain ⟨B, hb, hf⟩ := h.out
  let U (K : Set X) := ⋃ x ∈ K, N x
  have hu : Monotone U := by
    intro A B h x hx
    obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨y, h hy, hm⟩
  let P (K : Set X) (b : Set X) (x : X) := x ∈ b ∧ x ∉ U K ∧ b ⊆ N x
  let S (K : Set X) (b : Set X) :=
    if h : ∃ x, P K b x then ({h.choose} : Set X) else ∅
  have hS {K b x} (hx : x ∈ S K b) : P K b x := by
    unfold S at hx
    split at hx
    · obtain rfl := mem_singleton_iff.mp hx
      exact Exists.choose_spec ‹∃ x, P K b x›
    · exact False.elim hx
  have hfin (K b) : (S K b).Finite := by unfold S; split <;> simp
  let K : ℕ → Set X := Nat.rec ∅ fun n D ↦ D ∪ ⋃ b : B n, S D b.val
  have hK : Monotone K := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have cover (x : X) : ∃ n, x ∈ U (K n) := by
    obtain ⟨b, hm, hx, hs⟩ := hb x (N x) (hn x).2 (hn x).1
    obtain ⟨n, hnb⟩ := mem_iUnion.mp hm
    by_cases hd : x ∈ U (K n)
    · exact ⟨n, hd⟩
    have he : ∃ y, P (K n) b y := ⟨x, hx, hd, hs⟩
    have hy : he.choose ∈ S (K n) b := by simp [S, he]
    exact ⟨n + 1, mem_iUnion₂.mpr ⟨he.choose, Or.inr (mem_iUnion.mpr ⟨⟨b, hnb⟩, hy⟩),
      he.choose_spec.2.2 hx⟩⟩
  have step (n : ℕ) (x : X) : ∃ V ∈ 𝓝 x, (K n ∩ V).Finite := by
    induction n with
    | zero => exact ⟨univ, univ_mem, by simp [K]⟩
    | succ n ih =>
      obtain ⟨V, hv, hs⟩ := ih
      obtain ⟨W, hw, ht⟩ := hf n x
      refine ⟨V ∩ W, inter_mem hv hw,
        (hs.union (ht.biUnion (fun b _ ↦ hfin (K n) b.val))).subset ?_⟩
      rintro y ⟨(hy | hy), hyv, hyw⟩
      · exact .inl ⟨hy, hyv⟩
      obtain ⟨b, hb⟩ := mem_iUnion.mp hy
      exact .inr (mem_iUnion₂.mpr ⟨b, ⟨y, (hS hb).1, hyw⟩, hb⟩)
  let D := ⋃ n, K n
  have hD (n : ℕ) : D ∩ U (K n) ⊆ K n := by
    rintro y ⟨hy, hu'⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hy
    induction m with
    | zero => exact hK (Nat.zero_le _) hm
    | succ m ih =>
      by_cases hmn : m < n
      · exact hK hmn hm
      rcases hm with hy | hy
      · exact ih hy
      obtain ⟨b, hb⟩ := mem_iUnion.mp hy
      exact False.elim ((hS hb).2.1 (hu (hK (le_of_not_gt hmn)) hu'))
  have closed (A : Set X) (ha : A ⊆ D) : IsClosed A := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨n, hu'⟩ := cover x
    obtain ⟨V, hv, hs⟩ := step n x
    have ho : IsOpen (U (K n)) := isOpen_biUnion fun y _ ↦ (hn y).2
    have ht : (A ∩ (K n ∩ V)).Finite := hs.subset inter_subset_right
    refine mem_of_superset (inter_mem (inter_mem (ho.mem_nhds hu') hv)
      (ht.isClosed.isOpen_compl.mem_nhds (fun h ↦ hx h.1))) ?_
    exact fun y hy hya ↦ hy.2 ⟨hya, hD n ⟨ha hya, hy.1.1⟩, hy.1.2⟩
  refine ⟨D, closed D subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun A ha ↦ ⟨A, closed A ha, inter_eq_self_of_subset_left ha⟩), eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hx⟩ := cover x
  exact hu (subset_iUnion K n) hx

end TopologyByExample
