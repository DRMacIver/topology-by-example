/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
public import TopologyByExample.Spaces.CorkscrewDispersionTreeTwoLimitRudin
public import TopologyByExample.Spaces.DoubledBridgePoint
public import TopologyByExample.Spaces.InjectiveMADCompact
public import TopologyByExample.Spaces.SparseTwin050
public import TopologyByExample.Spaces.OrdinalFan
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.DispersionSetOnlyMainClosures
import all TopologyByExample.Spaces.CompactHausdorffBatch6Efimov

/-!
# Main-property closures for medium-cluster-3 base spaces

This file closes unknown main properties for the 14 base spaces in:
- `CoherentFan`
- `MultiFan`
- `BranchingChains`
- `RankExtension`
- `OrdinalFan`
- `InjectiveMADCompact`
- `DoubledBridgePoint`
- `CorkscrewDispersionTreeTwoLimitRudin`
- `IrregularLatticeBernsteinSpace`
- `CompactHausdorffBatch8QuickWins` (5 spaces)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval OnePoint

namespace TopologyByExample.MediumCluster3MainClosures

/-! ## Shared helpers -/

private theorem secondCategory_of_isolated {X : Type*} [TopologicalSpace X] {x : X}
    (hx : IsOpen ({x} : Set X)) : ¬ IsMeagre (univ : Set X) :=
  have : HasIsolatedPoint X := ⟨⟨x, hx⟩⟩
  not_isMeagre_univ_of_hasIsolatedPoint

private theorem interior_closure_interior_closure {X : Type*} [TopologicalSpace X] (s : Set X) :
    interior (closure (interior (closure s))) = interior (closure s) :=
  Subset.antisymm
    (interior_mono (closure_minimal interior_subset isClosed_closure))
    (interior_maximal subset_closure isOpen_interior)

private theorem discreteTopology_of_locallyConnectedSpace_of_totallyDisconnectedSpace
    {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] [TotallyDisconnectedSpace X] :
    DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have hcc : connectedComponent x = {x} :=
    Subset.antisymm
      (fun y hy ↦ TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        isPreconnected_connectedComponent hy mem_connectedComponent)
      (singleton_subset_iff.mpr mem_connectedComponent)
  rw [← hcc]
  exact isOpen_connectedComponent

private theorem cardinality_le_two_pow_c_of_weightAtMostContinuum {X : Type*} [TopologicalSpace X]
    [T2Space X] (hw : WeightAtMostContinuum X) : #X ≤ 2 ^ 𝔠 := by
  obtain ⟨B, hBbasis, hBcard⟩ := hw.out
  let φ : X → Set B := fun x ↦ {U : B | x ∈ U.val}
  have hφinj : Function.Injective φ := fun x y hxy ↦ by
    by_contra hne
    obtain ⟨U, V, hUo, _, hxU, hyV, hUV⟩ := t2_separation hne
    obtain ⟨W, hWB, hxW, hWU⟩ := hBbasis.exists_subset_of_mem_open hxU hUo
    have hyW : y ∈ W := by
      have hmem : (⟨W, hWB⟩ : B) ∈ φ x := hxW
      rw [hxy] at hmem
      exact hmem
    exact disjoint_left.mp hUV (hWU hyW) hyV
  calc #X ≤ #(Set B) := Cardinal.mk_le_of_injective hφinj
    _ = 2 ^ #B := Cardinal.mk_set
    _ ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left (by norm_num : (2 : Cardinal) ≠ 0) hBcard

private theorem isOpen_Ioc_omegaOne (a b : OmegaOne) : IsOpen (Ioc a b) := by
  have heq : Ioc a b = Ioi a ∩ Iic b := by ext x; rfl
  rw [heq]
  exact isOpen_Ioi.inter (OmegaOne.isOpen_Iic b)

private def natSeq : ℕ → OmegaOne
  | 0 => ⊥
  | n + 1 => Order.succ (natSeq n)

private theorem natSeq_strictMono : StrictMono natSeq :=
  strictMono_nat_of_lt_succ fun n ↦ Order.lt_succ (natSeq n)

private theorem isOpen_singleton_natSeq_succ (n : ℕ) :
    IsOpen ({natSeq (n + 1)} : Set OmegaOne) := by
  have heq : ({natSeq (n + 1)} : Set OmegaOne) = Ioc (natSeq n) (natSeq (n + 1)) := by
    ext β
    simp only [mem_singleton_iff, mem_Ioc, natSeq]
    constructor
    · rintro rfl; exact ⟨Order.lt_succ _, le_rfl⟩
    · rintro ⟨h1, h2⟩; exact le_antisymm h2 (Order.succ_le_of_lt h1)
  rw [heq]
  exact isOpen_Ioc_omegaOne _ _

private theorem omegaOne_not_lt_min {s : Set OmegaOne} (h : s.Nonempty) {a : OmegaOne}
    (ha : a ∈ s) : ¬ a < WellFounded.min wellFounded_lt s h :=
  WellFounded.not_lt_min wellFounded_lt s ha

private theorem exists_natSeq_limit :
    ∃ μ : OmegaOne, (∀ n, natSeq n < μ) ∧ Tendsto natSeq atTop (𝓝 μ) := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range natSeq)
  let U : Set OmegaOne := {α | ∀ n, natSeq n < α}
  have hUne : U.Nonempty :=
    ⟨Order.succ b, fun n ↦ lt_of_le_of_lt (hb (mem_range_self n)) (Order.lt_succ b)⟩
  let μ := WellFounded.min wellFounded_lt U hUne
  have hμ : ∀ n, natSeq n < μ := WellFounded.min_mem wellFounded_lt U hUne
  refine ⟨μ, hμ, ?_⟩
  rw [tendsto_order]
  refine ⟨fun a ha ↦ ?_, fun a ha ↦ Eventually.of_forall fun n ↦ (hμ n).trans ha⟩
  have hnotU : a ∉ U := fun haU ↦ omegaOne_not_lt_min hUne haU ha
  simp only [U, mem_ofPred_eq, not_forall, not_lt] at hnotU
  obtain ⟨N, hN⟩ := hnotU
  exact eventually_atTop.mpr
    ⟨N + 1, fun n hn ↦ lt_of_le_of_lt hN (natSeq_strictMono (Nat.lt_of_succ_le hn))⟩

/-! ## 1. `CoherentFan` -/

section CoherentFan

theorem coherentFan_countable : Countable CoherentFan := by
  let f : CoherentFan → Option (ℕ × ℕ)
    | .q => none
    | .pt i j => some (i, j)
  have hf : Function.Injective f := by
    intro a b h
    cases a <;> cases b
    · rfl
    · cases h
    · cases h
    · injection h with h'
      injection h' with h1 h2
      rw [h1, h2]
  exact hf.countable

theorem coherentFan_preirreducibleSpace : PreirreducibleSpace CoherentFan where
  isPreirreducible_univ U V hU hV hUne hVne := by
    obtain ⟨x, -, hxU⟩ := hUne
    obtain ⟨y, -, hyV⟩ := hVne
    obtain ⟨m, hm⟩ := hU x hxU
    obtain ⟨n, hn⟩ := hV y hyV
    refine ⟨.pt (max m n) 0, trivial, ?_, ?_⟩
    · exact hm (Or.inr ⟨max m n, 0, rfl, Or.inl (le_max_left m n)⟩)
    · exact hn (Or.inr ⟨max m n, 0, rfl, Or.inl (le_max_right m n)⟩)

theorem coherentFan_not_biconnectedSpace : ¬ BiconnectedSpace CoherentFan := by
  intro h
  let A : Set CoherentFan := {x | ∃ i, x = .pt i 0}
  let B : Set CoherentFan := Aᶜ
  have hA : IsPreconnected A := by
    intro U V hU hV _ ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
    obtain ⟨m, hm⟩ := hU x hxU
    obtain ⟨n, hn⟩ := hV y hyV
    exact ⟨.pt (max m n) 0, ⟨max m n, rfl⟩,
      hm (Or.inr ⟨max m n, 0, rfl, Or.inl (le_max_left m n)⟩),
      hn (Or.inr ⟨max m n, 0, rfl, Or.inl (le_max_right m n)⟩)⟩
  have hB : IsPreconnected B := by
    intro U V hU hV _ ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
    obtain ⟨m, hm⟩ := hU x hxU
    obtain ⟨n, hn⟩ := hV y hyV
    refine ⟨.pt (max m n) 1, ?_,
      hm (Or.inr ⟨max m n, 1, rfl, Or.inl (le_max_left m n)⟩),
      hn (Or.inr ⟨max m n, 1, rfl, Or.inl (le_max_right m n)⟩)⟩
    rintro ⟨i, hi⟩
    cases hi
  have hAnt : A.Nontrivial := ⟨.pt 0 0, ⟨0, rfl⟩, .pt 1 0, ⟨1, rfl⟩, by simp⟩
  have hBnt : B.Nontrivial :=
    ⟨.q, by simp [B, A], .pt 0 1, by simp [B, A], by simp⟩
  rcases h.partition_subsingleton A B hA hB disjoint_compl_right (union_compl_self A) with hs | hs
  · exact hAnt.not_subsingleton hs
  · exact hBnt.not_subsingleton hs

end CoherentFan

/-! ## 2. `MultiFan` -/

section MultiFan

theorem multiFan_countable : Countable MultiFan := by
  let f : MultiFan → Bool ⊕ (ℕ × ℕ)
    | .p => .inl true
    | .q => .inl false
    | .pt i j => .inr (i, j)
  have hf : Function.Injective f := by
    intro a b h
    cases a <;> cases b
    · rfl
    · cases h
    · cases h
    · cases h
    · rfl
    · cases h
    · cases h
    · cases h
    · injection h with h'
      injection h' with h1 h2
      rw [h1, h2]
  exact hf.countable

private theorem multiFan_isOpen_pt (i j : ℕ) : IsOpen ({MultiFan.pt i j} : Set MultiFan) := by
  intro x hx
  obtain rfl : x = .pt i j := hx
  exact ⟨0, by simp [MultiFan.basic]⟩

theorem multiFan_scatteredSpace : ScatteredSpace MultiFan := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  obtain ⟨x0, hx0⟩ := Set.ne_empty_iff_nonempty.mp hne
  by_cases hpt : ∃ i j, MultiFan.pt i j ∈ s
  · obtain ⟨i, j, hij⟩ := hpt
    have hacc := hs (.pt i j) hij
    obtain ⟨y, ⟨hy1, _⟩, hyne⟩ :=
      accPt_iff_nhds.mp hacc {.pt i j} ((multiFan_isOpen_pt i j).mem_nhds rfl)
    exact hyne hy1
  · push Not at hpt
    have hsub : s ⊆ {.p, .q} := by
      intro y hy
      cases y with
      | p => exact Or.inl rfl
      | q => exact Or.inr rfl
      | pt i j => exact (hpt i j hy).elim
    have hfin : (s \ {x0}).Finite := (((finite_singleton .q).insert .p).subset hsub).sdiff
    have hacc := hs x0 hx0
    obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ :=
      accPt_iff_nhds.mp hacc (s \ {x0})ᶜ (hfin.isClosed.isOpen_compl.mem_nhds (by simp))
    exact hy1 ⟨hy2, hyne⟩

theorem multiFan_not_extremallyDisconnected : ¬ ExtremallyDisconnected MultiFan := by
  intro h
  let U : Set MultiFan := {x | ∃ i, x = .pt i 0}
  have hUo : IsOpen U := by
    intro x hx
    obtain ⟨i, rfl⟩ := hx
    refine ⟨0, ?_⟩
    rintro _ (rfl | ⟨a, b, rfl, h'⟩)
    · exact ⟨i, rfl⟩
    · simp only [reduceCtorEq, zero_le, and_true, or_self] at h'
  have hpcl : MultiFan.p ∈ closure U := by
    rw [mem_closure_iff]
    intro V hV hpV
    obtain ⟨n, hn⟩ := hV .p hpV
    exact ⟨.pt n 0, hn (Or.inr ⟨n, 0, rfl, Or.inl ⟨rfl, le_rfl⟩⟩), ⟨n, rfl⟩⟩
  have hclOpen : IsOpen (closure U) := h.open_closure U hUo
  obtain ⟨n, hn⟩ := hclOpen .p hpcl
  have hpt1 : MultiFan.pt n 1 ∈ closure U :=
    hn (Or.inr ⟨n, 1, rfl, Or.inl ⟨rfl, le_rfl⟩⟩)
  obtain ⟨y, hy1, hyU⟩ := mem_closure_iff.mp hpt1 {.pt n 1} (multiFan_isOpen_pt n 1) rfl
  obtain rfl : y = .pt n 1 := hy1
  obtain ⟨i, hi⟩ := hyU
  cases hi

theorem multiFan_not_semiregularSpace : ¬ SemiregularSpace MultiFan := by
  intro h
  have hqopen : IsOpen ({MultiFan.p}ᶜ : Set MultiFan) := isClosed_singleton.isOpen_compl
  obtain ⟨V, hVreg, hqV, hVsub⟩ := h.isTopologicalBasis.isOpen_iff.mp hqopen .q (by simp)
  have hVo : IsOpen V := h.isTopologicalBasis.isOpen hVreg
  obtain ⟨n, hn⟩ := hVo .q hqV
  have hcl : MultiFan.basic .p n ⊆ closure V := by
    rintro _ (rfl | ⟨i, j, rfl, h'⟩)
    · rw [mem_closure_iff]
      intro W hW hpW
      obtain ⟨m, hm⟩ := hW .p hpW
      exact ⟨.pt (max m n) 0,
        hm (Or.inr ⟨max m n, 0, rfl, Or.inl ⟨rfl, le_max_left _ _⟩⟩),
        hn (Or.inr ⟨max m n, 0, rfl, Or.inr ⟨rfl, by omega⟩⟩)⟩
    · rcases h' with ⟨_, hi⟩ | ⟨hc, _⟩
      · exact subset_closure (hn (Or.inr ⟨i, j, rfl, Or.inr ⟨rfl, by omega⟩⟩))
      · cases hc
  have hbasic_open : IsOpen (MultiFan.basic .p n) := by
    rintro y (rfl | ⟨i, j, rfl, h'⟩)
    · exact ⟨n, subset_rfl⟩
    · refine ⟨0, ?_⟩
      rintro z (rfl | ⟨a, b, rfl, h''⟩)
      · exact Or.inr ⟨i, j, rfl, h'⟩
      · simp only [reduceCtorEq, zero_le, and_true, or_self] at h''
  have hpint : MultiFan.p ∈ interior (closure V) :=
    interior_maximal hcl hbasic_open (mem_insert _ _)
  have hreg : interior (closure V) = V := hVreg
  rw [hreg] at hpint
  exact hVsub hpint rfl

end MultiFan

/-! ## 3. `BranchingChains.Point` -/

section BranchingChains

private theorem bcp_joinedIn_of_rel {U : Set BranchingChains.Point} {x y : BranchingChains.Point}
    (hx : x ∈ U) (hy : y ∈ U) (h : BranchingChains.rel x y) :
    JoinedIn U x y := by
  let γ : I → BranchingChains.Point := fun t ↦ if t.val = 0 then x else y
  have hγ : Continuous γ := by
    rw [continuous_def]
    intro V hV
    by_cases hxV : x ∈ V
    · have hyV : y ∈ V := hV.1 x hxV y h
      have heq : γ ⁻¹' V = univ := by
        ext t; simp only [mem_preimage, mem_univ, iff_true, γ]
        split_ifs <;> assumption
      rw [heq]; exact isOpen_univ
    · by_cases hyV : y ∈ V
      · have heq : γ ⁻¹' V = {t : I | t.val ≠ 0} := by
          ext t; simp only [mem_preimage, mem_ofPred_eq, γ]
          split_ifs with ht
          · simp only [hxV, ht, ne_eq, not_true_eq_false]
          · simp only [hyV, ne_eq, ht, not_false_eq_true]
        rw [heq]
        exact isOpen_ne_fun continuous_subtypeVal continuous_const
      · have heq : γ ⁻¹' V = ∅ := by
          ext t; simp only [mem_preimage, mem_empty_iff_false, iff_false, γ]
          split_ifs <;> assumption
        rw [heq]; exact isOpen_empty
  refine ⟨⟨⟨γ, hγ⟩, by simp [γ], by simp [γ]⟩, fun t ↦ ?_⟩
  simp only [Path.coe_mk_mk, γ]
  split_ifs <;> assumption

private theorem bcp_joined_of_rel {x y : BranchingChains.Point}
    (h : BranchingChains.rel x y) : Joined x y :=
  joinedIn_univ.mp (bcp_joinedIn_of_rel (mem_univ x) (mem_univ y) h)

theorem branchingChains_pathPreconnectedSpace : PathPreconnectedSpace BranchingChains.Point := by
  refine ⟨fun x y ↦ ?_⟩
  suffices htip : ∀ s : Finset ℕ, Joined (BranchingChains.Point.tip ∅) (.tip s) by
    have hx : Joined x (.tip (BranchingChains.index x)) :=
      bcp_joined_of_rel (by cases x <;> simp [BranchingChains.rel, BranchingChains.index])
    have hy : Joined y (.tip (BranchingChains.index y)) :=
      bcp_joined_of_rel (by cases y <;> simp [BranchingChains.rel, BranchingChains.index])
    exact (hx.trans (htip _).symm).trans ((htip _).trans hy.symm)
  intro s
  induction s using Finset.induction with
  | empty => exact Joined.refl _
  | @insert a s _ ih =>
    have h1 : Joined (BranchingChains.Point.pt s 0) (.tip s) := bcp_joined_of_rel (Or.inl rfl)
    have h2 : Joined (BranchingChains.Point.pt s 0) (.tip (insert a s)) :=
      bcp_joined_of_rel (Or.inr ⟨a, Nat.zero_le a, rfl⟩)
    exact ih.trans (h1.symm.trans h2)

private theorem bcp_rel_trans {x y z : BranchingChains.Point}
    (h : BranchingChains.rel x y) (g : BranchingChains.rel y z) :
    BranchingChains.rel x z := by
  cases x <;> cases y <;> cases z <;> simp only [BranchingChains.rel] at h g ⊢
  · exact h.trans g
  · rw [← g]; exact h
  · obtain ⟨rfl, hle⟩ := h
    exact g.imp_right fun ⟨k, hk, he⟩ ↦ ⟨k, hle.trans hk, he⟩
  · exact ⟨h.1.trans g.1, h.2.trans g.2⟩

theorem branchingChains_locallyPathConnectedSpace :
    LocallyPathConnectedSpace BranchingChains.Point := by
  refine ⟨fun x ↦ ?_⟩
  refine (nhds_basis_opens x).to_hasBasis ?_ ?_
  · intro U ⟨hxU, hUo⟩
    let W : Set BranchingChains.Point := pathComponentIn U x
    have hWo : IsOpen W := by
      refine ⟨fun a ha b hab ↦ ?_, fun s hs ↦ ?_⟩
      · have haU : a ∈ U := pathComponentIn_subset ha
        have hbU : b ∈ U := hUo.1 a haU b hab
        exact ha.trans (bcp_joinedIn_of_rel haU hbU hab)
      · have hsU : BranchingChains.Point.tip s ∈ U := pathComponentIn_subset hs
        obtain ⟨n, hnU⟩ := hUo.2 s hsU
        exact ⟨n, hs.trans (bcp_joinedIn_of_rel hnU hsU (Or.inl rfl)).symm⟩
    have hxW : x ∈ W := JoinedIn.refl hxU
    have hWpc : IsPathConnected W := ⟨x, hxW, fun y hy ↦ by
      obtain ⟨γ, hγ⟩ := hy
      refine ⟨γ, fun t ↦ ?_⟩
      let τ : I → I := fun s ↦
        ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
          (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
      have hτ : Continuous τ :=
        (continuous_subtypeVal.mul continuous_const).subtype_mk _
      refine ⟨⟨⟨γ ∘ τ, γ.continuous.comp hτ⟩, ?_, ?_⟩, fun s ↦ hγ (τ s)⟩
      · simp only [Function.comp_apply, Icc.coe_zero, zero_mul, Icc.mk_zero, Path.source, τ]
      · simp only [Function.comp_apply, Icc.coe_one, one_mul, Subtype.coe_eta, τ]⟩
    exact ⟨W, ⟨hWo.mem_nhds hxW, hWpc⟩, pathComponentIn_subset⟩
  · intro V ⟨hV, _⟩
    obtain ⟨U, hUV, hUo, hxU⟩ := mem_nhds_iff.mp hV
    exact ⟨U, ⟨hxU, hUo⟩, hUV⟩

theorem branchingChains_not_semiregularSpace : ¬ SemiregularSpace BranchingChains.Point := by
  intro h
  have hcl : IsClosed ({BranchingChains.Point.pt {0} 0} : Set BranchingChains.Point) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun a ha b hab hb ↦ ?_, fun s _ ↦ ⟨1, fun h1 ↦ by cases h1⟩⟩
    obtain rfl : b = .pt {0} 0 := hb
    cases a with
    | tip _ => exact hab.elim
    | pt s n =>
      obtain ⟨rfl, hn⟩ := hab
      obtain rfl : n = 0 := Nat.eq_zero_of_le_zero hn
      exact ha rfl
  obtain ⟨V, hVreg, h1V, hVsub⟩ :=
    h.isTopologicalBasis.isOpen_iff.mp hcl.isOpen_compl (.pt {0} 1) (by simp)
  have hVo : IsOpen V := h.isTopologicalBasis.isOpen hVreg
  have h0cl : BranchingChains.Point.pt {0} 0 ∈ closure V := by
    rw [mem_closure_iff]
    intro W hW h0W
    exact ⟨.pt {0} 1, hW.1 _ h0W _ ⟨rfl, Nat.zero_le 1⟩, h1V⟩
  have hWopen : IsOpen (insert (BranchingChains.Point.pt {0} 0) V) := by
    refine ⟨fun a ha b hab ↦ ?_, fun s hs ↦ ?_⟩
    · rcases ha with rfl | haV
      · cases b with
        | pt t m =>
          obtain ⟨rfl, _⟩ := hab
          cases m with
          | zero => exact Or.inl rfl
          | succ m => exact Or.inr (hVo.1 _ h1V _ ⟨rfl, Nat.succ_le_succ (Nat.zero_le m)⟩)
        | tip t =>
          rcases hab with rfl | ⟨k, -, rfl⟩
          · exact Or.inr (hVo.1 _ h1V _ (Or.inl rfl))
          · cases k with
            | zero =>
              have hins : insert 0 ({0} : Finset ℕ) = {0} := by simp only [Finset.mem_singleton,
                  Finset.insert_eq_of_mem]
              rw [hins]
              exact Or.inr (hVo.1 _ h1V _ (Or.inl rfl))
            | succ k =>
              exact Or.inr (hVo.1 _ h1V _
                (Or.inr ⟨k + 1, Nat.succ_le_succ (Nat.zero_le k), rfl⟩))
      · exact Or.inr (hVo.1 a haV b hab)
    · rcases hs with h' | hsV
      · cases h'
      · obtain ⟨n, hn⟩ := hVo.2 s hsV
        exact ⟨n, Or.inr hn⟩
  have hsub : insert (BranchingChains.Point.pt {0} 0) V ⊆ closure V :=
    insert_subset_iff.mpr ⟨h0cl, subset_closure⟩
  have h0int : BranchingChains.Point.pt {0} 0 ∈ interior (closure V) :=
    interior_maximal hsub hWopen (mem_insert _ _)
  have hreg : interior (closure V) = V := hVreg
  rw [hreg] at h0int
  exact hVsub h0int rfl

theorem branchingChains_not_limitPointCompact :
    ¬ ∀ s : Set BranchingChains.Point, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  let S : Set BranchingChains.Point := range (fun s : Finset ℕ ↦ BranchingChains.Point.pt s 0)
  have hSinf : S.Infinite := infinite_range_of_injective (fun _ _ he ↦ by cases he; rfl)
  obtain ⟨x, hx⟩ := h S hSinf
  have hsub_closed : ∀ T ⊆ S, IsClosed T := fun T hT ↦ by
    rw [← isOpen_compl_iff]
    refine ⟨fun a ha b hab hb ↦ ha ?_, fun s _ ↦ ⟨1, fun h1 ↦ ?_⟩⟩
    · obtain ⟨t, rfl⟩ := hT hb
      cases a with
      | tip _ => exact hab.elim
      | pt u m =>
        obtain ⟨rfl, hm⟩ := hab
        obtain rfl : m = 0 := Nat.eq_zero_of_le_zero hm
        exact hb
    · obtain ⟨t, ht⟩ := hT h1
      cases ht
  have hcl : IsClosed (S \ {x}) := hsub_closed (S \ {x}) sdiff_subset
  have hxcl : x ∈ closure (S \ {x}) :=
    mem_closure_iff_clusterPt.mpr (accPt_principal_iff_clusterPt.mp hx)
  rw [hcl.closure_eq] at hxcl
  exact hxcl.2 rfl

theorem branchingChains_not_frechetUrysohnSpace : ¬ FrechetUrysohnSpace BranchingChains.Point := by
  intro h
  let A : Set BranchingChains.Point :=
    {x | ∃ s : Finset ℕ, x = BranchingChains.Point.tip s ∧ s.card = 2}
  have hcl : BranchingChains.Point.tip ∅ ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU h0U
    obtain ⟨n, hn⟩ := hU.2 ∅ h0U
    have h1 : BranchingChains.Point.tip {n} ∈ U := hU.1 _ hn _ (Or.inr ⟨n, le_rfl, rfl⟩)
    obtain ⟨m, hm⟩ := hU.2 {n} h1
    let k := max m (n + 1)
    have h2 : BranchingChains.Point.tip (insert k {n}) ∈ U :=
      hU.1 _ hm _ (Or.inr ⟨k, le_max_left _ _, rfl⟩)
    have hkn : k ∉ ({n} : Finset ℕ) := by
      simp only [Finset.mem_singleton]
      omega
    refine ⟨.tip (insert k {n}), h2, insert k {n}, rfl, ?_⟩
    rw [Finset.card_insert_of_notMem hkn, Finset.card_singleton]
  obtain ⟨u, huA, hutend⟩ := h.closure_subset_seqClosure A hcl
  choose s hs hscard using huA
  have hfin (a : ℕ) : {j : ℕ | a ∈ s j}.Finite := by
    let Ua : Set BranchingChains.Point := {x | ∀ t, BranchingChains.rel x (.tip t) → a ∉ t}
    have hUa : IsOpen Ua := by
      refine ⟨fun x hx y hxy t ht ↦ hx t (bcp_rel_trans hxy ht), fun t ht ↦ ?_⟩
      refine ⟨a + 1, fun u hu ↦ ?_⟩
      rcases hu with heq | ⟨k, hk, heq⟩
      · subst heq; exact ht u rfl
      · subst heq
        intro hmem
        rcases Finset.mem_insert.mp hmem with rfl | hmem'
        · omega
        · exact ht t rfl hmem'
    have h0Ua : BranchingChains.Point.tip ∅ ∈ Ua := fun t ht ↦ by
      have : t = ∅ := ht.symm
      subst this; simp only [Finset.notMem_empty, not_false_eq_true]
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hutend (hUa.mem_nhds h0Ua))
    refine (finite_lt_nat N).subset fun j hj ↦ ?_
    change j < N
    refine lt_of_not_ge fun hge ↦ ?_
    have hmem : u j ∈ Ua := hN j hge
    rw [hs j] at hmem
    exact hmem (s j) rfl hj
  let W : Set BranchingChains.Point := {x | ∀ t, BranchingChains.rel x (.tip t) → t ∉ range s}
  have hWo : IsOpen W := by
    refine ⟨fun x hx y hxy t ht ↦ hx t (bcp_rel_trans hxy ht), fun t ht ↦ ?_⟩
    by_cases h1 : t.card = 1
    · obtain ⟨a, rfl⟩ := Finset.card_eq_one.mp h1
      have hfin_set : (⋃ j ∈ {j | a ∈ s j}, (s j : Set ℕ)).Finite :=
        (hfin a).biUnion fun j _ ↦ (s j).finite_toSet
      obtain ⟨M, hM⟩ := hfin_set.bddAbove
      refine ⟨M + 1, fun u hu ↦ ?_⟩
      rcases hu with heq | ⟨k, hk, heq⟩
      · subst heq; exact ht {a} rfl
      · subst heq
        rintro ⟨j, hj⟩
        have ha : a ∈ s j := hj ▸ Finset.mem_insert_of_mem (Finset.mem_singleton_self a)
        have hkmem : k ∈ s j := hj ▸ Finset.mem_insert_self k {a}
        have hkle : k ≤ M := hM (mem_biUnion ha hkmem)
        omega
    · refine ⟨t.sup id + 1, fun u hu ↦ ?_⟩
      rcases hu with heq | ⟨k, hk, heq⟩
      · subst heq; exact ht u rfl
      · subst heq
        rintro ⟨j, hj⟩
        have hkt : k ∉ t := fun hmem ↦ by
          have := Finset.le_sup (f := id) hmem
          dsimp only [id] at this
          omega
        have hc : (insert k t).card = 2 := hj ▸ hscard j
        rw [Finset.card_insert_of_notMem hkt] at hc
        exact h1 (by omega)
  have h0W : BranchingChains.Point.tip ∅ ∈ W := fun t ht ⟨j, hj⟩ ↦ by
    have : t = ∅ := ht.symm
    subst this
    have := hscard j
    rw [hj] at this
    simp only [Finset.card_empty, OfNat.zero_ne_ofNat] at this
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hutend (hWo.mem_nhds h0W))
  have hmem := hN N le_rfl
  rw [hs N] at hmem
  exact hmem (s N) rfl ⟨N, rfl⟩

theorem branchingChains_not_locallyRelativelyCompactSpace :
    ¬ LocallyRelativelyCompactSpace BranchingChains.Point := by
  intro h
  obtain ⟨U, hUo, h0U, hKc⟩ := h.exists_isOpen_isCompact_closure (BranchingChains.Point.tip ∅)
  have hSfin : {s | ∃ n, BranchingChains.Point.pt s n ∈ closure U}.Finite :=
    BranchingChains.finite_chains hKc
  obtain ⟨n, hn⟩ := hUo.2 ∅ h0U
  obtain ⟨k, hk⟩ := (hSfin.biUnion fun s _ ↦ s.finite_toSet).bddAbove
  let t : Finset ℕ := {max n (k + 1)}
  have htU : BranchingChains.Point.tip t ∈ U :=
    hUo.1 _ hn _ (Or.inr ⟨max n (k + 1), le_max_left _ _, by simp only [insert_empty_eq, t]⟩)
  obtain ⟨m, hmU⟩ := hUo.2 t htU
  have htm : t ∈ {s | ∃ i, BranchingChains.Point.pt s i ∈ closure U} :=
    ⟨m, subset_closure hmU⟩
  have hle : max n (k + 1) ≤ k := hk (mem_biUnion htm (Finset.mem_singleton_self _))
  omega

theorem branchingChains_not_weaklyLocallyCompactSpace :
    ¬ WeaklyLocallyCompactSpace BranchingChains.Point := by
  intro h
  obtain ⟨K, hKc, hKmem⟩ := exists_compact_mem_nhds (BranchingChains.Point.tip ∅)
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.mp hKmem
  have hSfin : {s | ∃ n, BranchingChains.Point.pt s n ∈ K}.Finite :=
    BranchingChains.finite_chains hKc
  obtain ⟨n, hn⟩ := hUo.2 ∅ h0U
  obtain ⟨k, hk⟩ := (hSfin.biUnion fun s _ ↦ s.finite_toSet).bddAbove
  let t : Finset ℕ := {max n (k + 1)}
  have htU : BranchingChains.Point.tip t ∈ U :=
    hUo.1 _ hn _ (Or.inr ⟨max n (k + 1), le_max_left _ _, by simp only [insert_empty_eq, t]⟩)
  obtain ⟨m, hmU⟩ := hUo.2 t htU
  have htm : t ∈ {s | ∃ i, BranchingChains.Point.pt s i ∈ K} := ⟨m, hUK hmU⟩
  have hle : max n (k + 1) ≤ k := hk (mem_biUnion htm (Finset.mem_singleton_self _))
  omega

theorem branchingChains_not_secondCategory :
    ¬ ¬ IsMeagre (univ : Set BranchingChains.Point) := by
  intro h
  exact h (by
    rw [← iUnion_of_singleton BranchingChains.Point]
    refine isMeagre_iUnion fun x ↦ IsNowhereDense.isMeagre ?_
    change interior (closure {x}) = ∅
    by_contra hn
    obtain ⟨a, ha⟩ := Set.ne_empty_iff_nonempty.mp hn
    have hu : IsOpen (interior (closure {x})) := isOpen_interior
    have hbelow : BranchingChains.rel a (.tip (BranchingChains.index a)) := by
      cases a <;> simp [BranchingChains.rel, BranchingChains.index]
    have hh := hu.1 a ha _ hbelow
    obtain ⟨n, hn'⟩ := hu.2 _ hh
    let k := max n ((BranchingChains.index x).sup id + 1)
    let t := insert k (BranchingChains.index a)
    have ht : BranchingChains.Point.tip t ∈ interior (closure {x}) :=
      hu.1 _ hn' _ (Or.inr ⟨k, le_max_left _ _, rfl⟩)
    have hle : BranchingChains.rel (.tip t) x :=
      BranchingChains.spec_iff.mp (interior_subset ht)
    cases x with
    | pt _ _ => exact hle.elim
    | tip s =>
      have hts : t = s := hle
      have hkmem : k ∈ s := hts ▸ Finset.mem_insert_self k _
      have hkle : k ≤ s.sup id := Finset.le_sup (f := id) hkmem
      have hge : s.sup id + 1 ≤ k := le_max_right n (s.sup id + 1)
      omega)

theorem branchingChains_countablyMetacompactSpace :
    CountablyMetacompactSpace BranchingChains.Point := by
  refine ⟨fun 𝒰 h𝒰c h𝒰o h𝒰cov ↦ ?_⟩
  rcases 𝒰.eq_empty_or_nonempty with rfl | h𝒰ne
  · refine ⟨∅, fun _ h ↦ h.elim, h𝒰cov, fun _ ↦ toFinite _, fun _ h ↦ h.elim⟩
  obtain ⟨U', hU'eq⟩ := h𝒰c.exists_eq_range h𝒰ne
  have hU'mem (n : ℕ) : U' n ∈ 𝒰 := hU'eq ▸ mem_range_self n
  have hU'o (n : ℕ) : IsOpen (U' n) := h𝒰o (U' n) (hU'mem n)
  have hU'cov : ⋃ n, U' n = univ := by
    rw [← sUnion_range, ← hU'eq, h𝒰cov]
  obtain ⟨e, he⟩ := exists_surjective_nat BranchingChains.Point
  let F : ℕ → Set BranchingChains.Point := fun n ↦ (⋃ i < n, U' i)ᶜ
  have hFclosed (n : ℕ) : IsClosed (F n) :=
    (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hU'o i).isClosed_compl
  have hFempty : ⋂ n, F n = ∅ := by
    ext x
    simp only [mem_iInter, mem_compl_iff, mem_iUnion, mem_empty_iff_false, iff_false, not_forall,
      not_not, F]
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hU'cov x
    exact ⟨i + 1, i, Nat.lt_succ_self i, hi⟩
  have hdown (x : BranchingChains.Point) :
      ∃ N, ∀ n ≥ N, ∀ y, BranchingChains.rel y x → y ∉ F n := by
    have hfin_below (n : ℕ) (hx : x ∉ F n) :
        {y | BranchingChains.rel y x ∧ y ∈ F n}.Finite := by
      cases x with
      | pt s m =>
        refine ((finite_le_nat m).image (BranchingChains.Point.pt s)).subset fun y hy ↦ ?_
        cases y with
        | tip _ => exact hy.1.elim
        | pt t j =>
          obtain ⟨rfl, hjm⟩ := hy.1
          exact ⟨j, hjm, rfl⟩
      | tip s =>
        obtain ⟨m, hm⟩ := (hFclosed n).isOpen_compl.2 s hx
        have h1 : {y | ∃ j, y = BranchingChains.Point.pt s j ∧ y ∈ F n}.Finite := by
          refine ((finite_lt_nat m).image (BranchingChains.Point.pt s)).subset ?_
          rintro y ⟨j, rfl, hyF⟩
          refine ⟨j, ?_, rfl⟩
          change j < m
          exact lt_of_not_ge fun hge ↦
            (hFclosed n).isOpen_compl.1 (BranchingChains.Point.pt s m) hm
              (BranchingChains.Point.pt s j) ⟨rfl, hge⟩ hyF
        have h2 : {y | ∃ k ∈ s, ∃ j ≤ k, y = BranchingChains.Point.pt (s.erase k) j}.Finite := by
          refine (s.finite_toSet.biUnion fun k _ ↦
            (finite_le_nat k).image (BranchingChains.Point.pt (s.erase k))).subset ?_
          rintro y ⟨k, hks, j, hjk, rfl⟩
          exact mem_biUnion hks ⟨j, hjk, rfl⟩
        refine (h1.union h2).subset fun y ⟨hrel, hyF⟩ ↦ ?_
        cases y with
        | tip t =>
          have : t = s := hrel
          subst this; exact (hx hyF).elim
        | pt t j =>
          rcases hrel with rfl | ⟨k, hkj, hst⟩
          · exact Or.inl ⟨j, rfl, hyF⟩
          · by_cases hkt : k ∈ t
            · rw [Finset.insert_eq_of_mem hkt] at hst
              subst hst
              exact Or.inl ⟨j, rfl, hyF⟩
            · right
              have hks : k ∈ s := hst ▸ Finset.mem_insert_self k t
              have ht_eq : t = s.erase k := by rw [hst, Finset.erase_insert hkt]
              exact ⟨k, hks, j, hkj, by rw [ht_eq]⟩
    have hx_ev : ∃ n₀, x ∉ F n₀ := by
      have : x ∉ ⋂ n, F n := by rw [hFempty]; exact notMem_empty x
      simpa only [mem_iInter, not_forall] using this
    obtain ⟨n₀, hn₀⟩ := hx_ev
    have hfin := hfin_below n₀ hn₀
    have hex (y : BranchingChains.Point) : ∃ m, y ∉ F m := by
      have : y ∉ ⋂ n, F n := by rw [hFempty]; exact notMem_empty y
      simpa only [mem_iInter, not_forall] using this
    choose m hm using hex
    let N := max n₀ (hfin.toFinset.sup m)
    refine ⟨N, fun n hn y hyx hyF ↦ ?_⟩
    have hmono : ∀ a b, a ≤ b → F b ⊆ F a := fun a b hab z hz hmem ↦ by
      obtain ⟨i, hi, hzU⟩ := mem_iUnion₂.mp hmem
      exact hz (mem_iUnion₂.mpr ⟨i, hi.trans_le hab, hzU⟩)
    have hyFn₀ : y ∈ F n₀ := hmono n₀ n (le_trans (le_max_left _ _) hn) hyF
    have hym : y ∈ hfin.toFinset := hfin.mem_toFinset.mpr ⟨hyx, hyFn₀⟩
    have hle : m y ≤ N := le_trans (Finset.le_sup hym) (le_max_right _ _)
    exact hm y (hmono (m y) n (hle.trans hn) hyF)
  choose N hN using hdown
  let V : ℕ → Set BranchingChains.Point := fun k ↦ {y | ∀ j < k, ¬ BranchingChains.rel y (e j)}
  have hVo (k : ℕ) : IsOpen (V k) := by
    refine ⟨fun a ha b hab j hj hrel ↦ ha j hj (bcp_rel_trans hab hrel), fun s hs ↦ ?_⟩
    let M := (Finset.range k).sup fun j ↦
      match e j with
      | .tip t => t.sup id + 1
      | .pt _ m => m + 1
    refine ⟨M, fun j hj hrel ↦ ?_⟩
    have hle : (match e j with | .tip t => t.sup id + 1 | .pt _ m => m + 1) ≤ M :=
      Finset.le_sup (f := fun j ↦ match e j with | .tip t => t.sup id + 1 | .pt _ m => m + 1)
        (Finset.mem_range.mpr hj)
    cases hej : e j with
    | pt t m =>
      rw [hej] at hrel hle
      exact Nat.not_succ_le_self m (hle.trans hrel.2)
    | tip t =>
      rw [hej] at hrel hle
      rcases hrel with heq | ⟨a, ha, heq⟩
      · subst heq; exact hs j hj (by rw [hej]; rfl)
      · subst heq
        have hale : a ≤ (insert a s).sup id :=
          Finset.le_sup (f := id) (Finset.mem_insert_self a s)
        have hM : (insert a s).sup id + 1 ≤ M := hle
        omega
  let W : ℕ → Set BranchingChains.Point :=
    fun n ↦ ⋂ k ∈ {k | k ≤ n ∧ ∀ j < k, N (e j) ≤ n}, V k
  have hWo (n : ℕ) : IsOpen (W n) :=
    ((finite_le_nat n).subset fun (k : ℕ) (hk : k ∈ {k | k ≤ n ∧ ∀ j < k, N (e j) ≤ n}) ↦
      hk.1).isOpen_biInter fun k _ ↦ hVo k
  have hFW (n : ℕ) : F n ⊆ W n := fun y hyF ↦
    mem_iInter₂.mpr fun k hk j hj hrel ↦ hN (e j) n (hk.2 j hj) y hrel hyF
  let G : ℕ → Set BranchingChains.Point := fun n ↦ U' n ∩ W n
  refine ⟨range G, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩; exact (hU'o n).inter (hWo n)
  · rw [sUnion_range]
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    have hex : ∃ n, x ∈ U' n := iUnion_eq_univ_iff.mp hU'cov x
    classical
    let n₀ := Nat.find hex
    have hn : x ∈ U' n₀ := Nat.find_spec hex
    have hxF : x ∈ F n₀ := by
      intro hmem
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hmem
      exact Nat.find_min hex hi hxi
    exact ⟨n₀, hn, hFW n₀ hxF⟩
  · intro x
    obtain ⟨j, hj⟩ := he x
    let M := max (j + 1) ((Finset.range (j + 1)).sup fun i ↦ N (e i))
    have hfinN : {n : ℕ | x ∈ G n}.Finite := by
      refine (finite_lt_nat M).subset fun n hn ↦ ?_
      change n < M
      refine lt_of_not_ge fun hge ↦ ?_
      have hkmem : j + 1 ∈ {k | k ≤ n ∧ ∀ i < k, N (e i) ≤ n} := by
        refine ⟨(le_max_left _ _).trans hge, fun i hi ↦ ?_⟩
        exact le_trans (Finset.le_sup (f := fun i ↦ N (e i)) (Finset.mem_range.mpr hi))
          ((le_max_right _ _).trans hge)
      have hxV := mem_iInter₂.mp hn.2 (j + 1) hkmem j (Nat.lt_succ_self j)
      rw [hj] at hxV
      exact hxV (by cases x <;> simp [BranchingChains.rel])
    refine (hfinN.image fun n ↦ (⟨G n, ⟨n, rfl⟩⟩ : range G)).subset ?_
    rintro ⟨_, ⟨n, rfl⟩⟩ hxG
    exact ⟨n, hxG, rfl⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨U' n, hU'mem n, inter_subset_left⟩

theorem branchingChains_not_countablyParacompactSpace :
    ¬ CountablyParacompactSpace BranchingChains.Point := by
  intro h
  let U (F : Finset (Finset ℕ)) : Set BranchingChains.Point :=
    {x | ∀ s n, x = .pt s n → s ∈ F ∨ 0 < n}
  have hUo (F : Finset (Finset ℕ)) : IsOpen (U F) := by
    refine ⟨fun a ha b hab s n he ↦ ?_,
      fun s _ ↦ ⟨1, fun t k he ↦ by cases he; exact Or.inr Nat.zero_lt_one⟩⟩
    subst he
    cases a with
    | tip _ => exact hab.elim
    | pt t m =>
      obtain ⟨rfl, hle⟩ := hab
      exact (ha t m rfl).imp_right fun hm ↦ hm.trans_le hle
  let 𝒰 : Set (Set BranchingChains.Point) := range U
  have h𝒰c : 𝒰.Countable := countable_range U
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by rintro _ ⟨F, rfl⟩; exact hUo F
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    rw [sUnion_range]
    refine iUnion_eq_univ_iff.mpr fun x ↦ ?_
    refine ⟨{BranchingChains.index x}, fun s n hx ↦ ?_⟩
    subst hx
    exact Or.inl (Finset.mem_singleton_self _)
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := h.locallyFinite_refinement 𝒰 h𝒰c h𝒰o h𝒰cov
  obtain ⟨W, hWmem, hWfin⟩ := h𝒱lf (.tip ∅)
  obtain ⟨W₀, hW₀W, hW₀o, h0W₀⟩ := mem_nhds_iff.mp hWmem
  obtain ⟨n, hn⟩ := hW₀o.2 ∅ h0W₀
  have hpick (k : ℕ) : ∃ v ∈ 𝒱, BranchingChains.Point.pt {k} 0 ∈ v :=
    mem_sUnion.mp (h𝒱cov.symm ▸ mem_univ (BranchingChains.Point.pt {k} 0))
  choose V hVmem hVpt using hpick
  have hhit (k : ℕ) (hk : n ≤ k) : (⟨V k, hVmem k⟩ : 𝒱) ∈ {v : 𝒱 | (v.val ∩ W).Nonempty} := by
    refine ⟨.tip {k}, (h𝒱o (V k) (hVmem k)).1 _ (hVpt k) _ (Or.inl rfl), ?_⟩
    exact hW₀W (hW₀o.1 _ hn _ (Or.inr ⟨k, hk, by simp only [insert_empty_eq]⟩))
  have hrefF (v : 𝒱) : ∃ F : Finset (Finset ℕ), v.val ⊆ U F := by
    obtain ⟨u, ⟨F, rfl⟩, hsub⟩ := h𝒱ref v.val v.property
    exact ⟨F, hsub⟩
  choose refF hrefF using hrefF
  have hfin_k : ({k : ℕ | n ≤ k}).Finite := by
    have hfin_F :
        (⋃ v ∈ {v : 𝒱 | (v.val ∩ W).Nonempty}, (refF v : Set (Finset ℕ))).Finite :=
      hWfin.biUnion fun v _ ↦ (refF v).finite_toSet
    refine (hfin_F.preimage (f := fun k : ℕ ↦ ({k} : Finset ℕ))
      Finset.singleton_injective.injOn).subset fun k hk ↦ ?_
    have hmem : BranchingChains.Point.pt {k} 0 ∈ U (refF ⟨V k, hVmem k⟩) :=
      hrefF ⟨V k, hVmem k⟩ (hVpt k)
    have hks : ({k} : Finset ℕ) ∈ refF ⟨V k, hVmem k⟩ :=
      (hmem {k} 0 rfl).resolve_right (lt_irrefl 0)
    exact mem_biUnion (hhit k hk) hks
  exact (Ici_infinite n) hfin_k

end BranchingChains

/-! ## 4. `RankExtension` -/

section RankExtension

theorem rankExtension_cardinality_le_two_pow_c : #RankExtension ≤ 2 ^ 𝔠 := by
  let f : RankExtension → OmegaOne ⊕ Bool
    | .pt α => .inl α
    | .apex i => .inr i
  have hf : Function.Injective f := by
    intro a b h
    cases a <;> cases b
    · injection h with h1; rw [h1]
    · cases h
    · cases h
    · injection h with h1; rw [h1]
  have hle : #RankExtension ≤ #(OmegaOne ⊕ Bool) := Cardinal.mk_le_of_injective hf
  have h1 : #OmegaOne = Cardinal.aleph 1 := by
    simp only [OmegaOne, Cardinal.mk_toType, Ordinal.card_omega]
  have h2 : #(OmegaOne ⊕ Bool) ≤ 𝔠 := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, h1, Cardinal.mk_fintype,
      Fintype.card_bool]
    have ha1 : Cardinal.aleph 1 ≤ 𝔠 := Cardinal.aleph_one_le_continuum
    have hfin : (2 : Cardinal) ≤ 𝔠 := le_trans (by norm_num) Cardinal.aleph0_lt_continuum.le
    exact Cardinal.add_le_of_le Cardinal.aleph0_le_continuum ha1 hfin
  exact hle.trans (h2.trans (Cardinal.cantor 𝔠).le)

theorem rankExtension_not_countable : ¬ Countable RankExtension := by
  intro _
  have hc : Countable OmegaOne :=
    Function.Injective.countable (f := RankExtension.pt) (fun _ _ h ↦ RankExtension.pt.inj h)
  exact not_countable_iff.mpr inferInstance hc

theorem rankExtension_not_ccc :
    ¬ ∀ S : Set (Set RankExtension),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : OmegaOne → Set RankExtension := fun α ↦ {RankExtension.pt (Order.succ α)}
  let S : Set (Set RankExtension) := range f
  have hSc : S.Countable := by
    refine h S ?_ ?_
    · rintro _ ⟨α, rfl⟩
      refine ⟨?_, singleton_nonempty _⟩
      have ho : IsOpen ({Order.succ α} : Set OmegaOne) := by
        have heq : ({Order.succ α} : Set OmegaOne) = Ioc α (Order.succ α) := by
          ext β
          simp only [mem_singleton_iff, mem_Ioc]
          constructor
          · rintro rfl; exact ⟨Order.lt_succ _, le_rfl⟩
          · rintro ⟨h1, h2⟩; exact le_antisymm h2 (Order.succ_le_of_lt h1)
        rw [heq]; exact isOpen_Ioc_omegaOne _ _
      simpa only [image_singleton] using RankExtension.openEmbedding_pt.isOpenMap _ ho
    · rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
      exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)
  have hinj : Function.Injective f := by
    intro α β he
    exact Order.succ_injective (RankExtension.pt.inj (singleton_injective he))
  have hcnt : (univ : Set OmegaOne).Countable :=
    (hSc.preimage hinj).mono fun α _ ↦ (⟨α, rfl⟩ : f α ∈ S)
  exact not_countable_iff.mpr inferInstance (countable_univ_iff.mp hcnt)

theorem rankExtension_scatteredSpace : ScatteredSpace RankExtension := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  obtain ⟨x0, hx0⟩ := Set.ne_empty_iff_nonempty.mp hne
  by_cases hpt : (RankExtension.pt ⁻¹' s).Nonempty
  · let α := WellFounded.min wellFounded_lt (RankExtension.pt ⁻¹' s) hpt
    have hα : RankExtension.pt α ∈ s := WellFounded.min_mem wellFounded_lt _ hpt
    have hacc := hs (RankExtension.pt α) hα
    have hU : IsOpen (RankExtension.pt '' Iic α) :=
      RankExtension.openEmbedding_pt.isOpenMap _ (OmegaOne.isOpen_Iic α)
    obtain ⟨y, ⟨⟨β, hβα, rfl⟩, hβs⟩, hyne⟩ :=
      accPt_iff_nhds.mp hacc _ (hU.mem_nhds ⟨α, mem_Iic.mpr le_rfl, rfl⟩)
    have hnotlt : ¬ β < α := omegaOne_not_lt_min hpt hβs
    exact hyne (congrArg RankExtension.pt (le_antisymm hβα (not_lt.mp hnotlt)))
  · have hsub : s ⊆ {.apex true, .apex false} := by
      intro y hy
      cases y with
      | pt α => exact (hpt ⟨α, hy⟩).elim
      | apex b => cases b <;> simp
    have hfin : (s \ {x0}).Finite := (((finite_singleton _).insert _).subset hsub).sdiff
    have hacc := hs x0 hx0
    obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ :=
      accPt_iff_nhds.mp hacc (s \ {x0})ᶜ (hfin.isClosed.isOpen_compl.mem_nhds (by simp))
    exact hy1 ⟨hy2, hyne⟩

theorem rankExtension_totallyDisconnectedSpace : TotallyDisconnectedSpace RankExtension := by
  refine ⟨fun s _ hs ↦ ?_⟩
  by_cases hpt : (RankExtension.pt ⁻¹' s).Nonempty
  · let α := WellFounded.min wellFounded_lt (RankExtension.pt ⁻¹' s) hpt
    have hα : RankExtension.pt α ∈ s := WellFounded.min_mem wellFounded_lt _ hpt
    have hU : IsOpen (RankExtension.pt '' Iic α) :=
      RankExtension.openEmbedding_pt.isOpenMap _ (OmegaOne.isOpen_Iic α)
    have hV : IsOpen ({RankExtension.pt α}ᶜ : Set RankExtension) := isClosed_singleton.isOpen_compl
    have hinter : s ∩ (RankExtension.pt '' Iic α) ⊆ {RankExtension.pt α} := by
      rintro _ ⟨hx, β, hβα, rfl⟩
      have hnotlt : ¬ β < α := omegaOne_not_lt_min hpt hx
      exact congrArg RankExtension.pt (le_antisymm hβα (not_lt.mp hnotlt))
    intro x hx y hy
    have hsub : s ⊆ {RankExtension.pt α} := by
      intro z hz
      by_contra hzne
      obtain ⟨w, hws, hwU, hwV⟩ := hs _ _ hU hV (fun a _ ↦ by
        by_cases ha : a = RankExtension.pt α
        · exact Or.inl ⟨α, mem_Iic.mpr le_rfl, ha.symm⟩
        · exact Or.inr ha) ⟨.pt α, hα, α, mem_Iic.mpr le_rfl, rfl⟩ ⟨z, hz, hzne⟩
      exact hwV (hinter ⟨hws, hwU⟩)
    exact (hsub hx).trans (hsub hy).symm
  · have hsub : s ⊆ {.apex true, .apex false} := by
      intro y hy
      cases y with
      | pt α => exact (hpt ⟨α, hy⟩).elim
      | apex b => cases b <;> simp
    have hfin : s.Finite := ((finite_singleton _).insert _).subset hsub
    intro x hx y hy
    by_contra hxy
    have hU : IsOpen ((s \ {x})ᶜ : Set RankExtension) := (hfin.sdiff).isClosed.isOpen_compl
    have hV : IsOpen ({x}ᶜ : Set RankExtension) := isClosed_singleton.isOpen_compl
    obtain ⟨w, hws, hwU, hwV⟩ := hs _ _ hU hV (fun a _ ↦ by
      by_cases ha : a = x
      · exact Or.inl (by simp [ha])
      · exact Or.inr ha) ⟨x, hx, by simp⟩ ⟨y, hy, Ne.symm hxy⟩
    exact hwU ⟨hws, hwV⟩

theorem rankExtension_secondCategory : ¬ IsMeagre (univ : Set RankExtension) := by
  exact secondCategory_of_isolated (x := RankExtension.pt (natSeq 1))
    (by simpa [image_singleton] using
      RankExtension.openEmbedding_pt.isOpenMap _ (isOpen_singleton_natSeq_succ 0))

theorem rankExtension_not_semiregularSpace : ¬ SemiregularSpace RankExtension := by
  intro h
  have ho : IsOpen ({RankExtension.apex false}ᶜ : Set RankExtension) :=
    isClosed_singleton.isOpen_compl
  obtain ⟨V, hVreg, htrueV, hVsub⟩ := h.isTopologicalBasis.isOpen_iff.mp ho (.apex true) (by simp)
  have hVo : IsOpen V := h.isTopologicalBasis.isOpen hVreg
  have hcl : RankExtension.apex false ∈ closure V := by
    rw [mem_closure_iff]
    intro W hW hfalseW
    have hfin1 : (derivedSet (RankExtension.pt ⁻¹' V)ᶜ).Finite := hVo.2 true htrueV
    have hfin2 : (derivedSet (RankExtension.pt ⁻¹' W)ᶜ).Finite := hW.2 false hfalseW
    have hfin : (derivedSet (RankExtension.pt ⁻¹' (V ∩ W))ᶜ).Finite := by
      rw [preimage_inter, compl_inter, derivedSet_union]
      exact hfin1.union hfin2
    have hne : (RankExtension.pt ⁻¹' (V ∩ W)).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty] at hempty
      rw [hempty, compl_empty] at hfin
      exact OmegaOne.not_compactSpace (isCompact_univ_iff.mp
        (RankExtension.compact_of_finite_derived isClosed_univ hfin))
    obtain ⟨α, hαV, hαW⟩ := hne
    exact ⟨RankExtension.pt α, hαW, hαV⟩
  have hWopen : IsOpen (insert (RankExtension.apex false) V) := by
    refine ⟨?_, ?_⟩
    · have heq : RankExtension.pt ⁻¹' insert (RankExtension.apex false) V =
          RankExtension.pt ⁻¹' V := by ext α; simp only [mem_preimage, mem_insert_iff,
              reduceCtorEq, false_or]
      rw [heq]; exact hVo.1
    · intro i _
      have heq : RankExtension.pt ⁻¹' insert (RankExtension.apex false) V =
          RankExtension.pt ⁻¹' V := by ext α; simp only [mem_preimage, mem_insert_iff,
              reduceCtorEq, false_or]
      rw [heq]; exact hVo.2 true htrueV
  have hfalseint : RankExtension.apex false ∈ interior (closure V) :=
    interior_maximal (insert_subset_iff.mpr ⟨hcl, subset_closure⟩) hWopen (mem_insert _ _)
  have hreg : interior (closure V) = V := hVreg
  rw [hreg] at hfalseint
  exact hVsub hfalseint rfl

theorem rankExtension_not_extremallyDisconnected : ¬ ExtremallyDisconnected RankExtension := by
  intro h
  obtain ⟨μ, _, htend⟩ := exists_natSeq_limit
  let U : Set RankExtension := RankExtension.pt '' {α | ∃ n : ℕ, α = natSeq (2 * n + 1)}
  have hUo : IsOpen U := by
    refine RankExtension.openEmbedding_pt.isOpenMap _ ?_
    refine isOpen_iff_forall_mem_open.mpr fun α ⟨n, hn⟩ ↦ ?_
    refine ⟨{natSeq (2 * n + 1)}, ?_, isOpen_singleton_natSeq_succ (2 * n), hn⟩
    rintro _ rfl; exact ⟨n, rfl⟩
  have hμcl : RankExtension.pt μ ∈ closure U := by
    have ht : Tendsto (fun n ↦ RankExtension.pt (natSeq (2 * n + 1))) atTop
        (𝓝 (RankExtension.pt μ)) :=
      (RankExtension.openEmbedding_pt.continuous.tendsto μ).comp
        (htend.comp (StrictMono.tendsto_atTop fun a b hab ↦ by omega))
    exact mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ ⟨_, ⟨n, rfl⟩, rfl⟩)
  have hclOpen : IsOpen (closure U) := h.open_closure U hUo
  have hμnhds : closure U ∈ 𝓝 (RankExtension.pt μ) := hclOpen.mem_nhds hμcl
  have ht2 : Tendsto (fun n ↦ RankExtension.pt (natSeq (2 * n + 2))) atTop
      (𝓝 (RankExtension.pt μ)) :=
    (RankExtension.openEmbedding_pt.continuous.tendsto μ).comp
      (htend.comp (StrictMono.tendsto_atTop fun a b hab ↦ by omega))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht2 hμnhds)
  have hmem : RankExtension.pt (natSeq (2 * N + 2)) ∈ closure U := hN N le_rfl
  have ho2 : IsOpen ({RankExtension.pt (natSeq (2 * N + 2))} : Set RankExtension) := by
    simpa [image_singleton] using
      RankExtension.openEmbedding_pt.isOpenMap _ (isOpen_singleton_natSeq_succ (2 * N + 1))
  obtain ⟨y, hy1, α, ⟨k, rfl⟩, hy2⟩ := mem_closure_iff.mp hmem _ ho2 rfl
  have heq : natSeq (2 * k + 1) = natSeq (2 * N + 2) := RankExtension.pt.inj (hy2.trans hy1)
  have : 2 * k + 1 = 2 * N + 2 := natSeq_strictMono.injective heq
  omega

theorem rankExtension_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace RankExtension := by
  intro h
  obtain ⟨μ, hμ, htend⟩ := exists_natSeq_limit
  have ht : Tendsto (fun n ↦ RankExtension.pt (natSeq n)) atTop (𝓝 (RankExtension.pt μ)) :=
    (RankExtension.openEmbedding_pt.continuous.tendsto μ).comp htend
  obtain ⟨N, hN⟩ := eventually_atTop.mp (h.eventually_eq_of_tendsto _ _ ht)
  exact (hμ N).ne (RankExtension.pt.inj (hN N le_rfl))

theorem rankExtension_not_locallyConnectedSpace : ¬ LocallyConnectedSpace RankExtension := by
  intro h
  obtain ⟨μ, hμ, htend⟩ := exists_natSeq_limit
  have : TotallyDisconnectedSpace RankExtension := rankExtension_totallyDisconnectedSpace
  obtain ⟨V, hVnhds, hVc, _⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp h (RankExtension.pt μ) univ univ_mem
  have hsub : V ⊆ {RankExtension.pt μ} := fun y hy ↦
    TotallyDisconnectedSpace.isTotallyDisconnected_univ V (subset_univ _) hVc
      hy (mem_of_mem_nhds hVnhds)
  have ht : Tendsto (fun n ↦ RankExtension.pt (natSeq n)) atTop (𝓝 (RankExtension.pt μ)) :=
    (RankExtension.openEmbedding_pt.continuous.tendsto μ).comp htend
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht hVnhds)
  exact (hμ N).ne (RankExtension.pt.inj (hsub (hN N le_rfl)))

end RankExtension

/-! ## 5. `OrdinalFan` -/

section OrdinalFan

private theorem ordinalFan_isOpen_grid_le (α : OmegaOne) (i : ℕ) :
    IsOpen ({z : OrdinalFan | ∃ δ ≤ α, z = .grid δ i}) := by
  apply isOpen_coinduced.mpr
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨δ, hδα, he⟩ := hy
  have hyeq : y = VaughanSpace.pt δ i := by
    cases y with
    | pt γ j => cases he; rfl
    | tip _ _ => cases he
    | top _ _ _ => cases he
  subst hyeq
  refine (VaughanSpace.hasBasis_nhds _).mem_of_superset (VaughanSpace.isIndex_bot _ 0) fun z hz ↦ ?_
  obtain ⟨γ, rfl, hlim, hnlim⟩ := hz
  have hγδ : γ ≤ δ := by
    by_cases h : Order.IsSuccLimit δ
    · exact (hlim h).2
    · exact (hnlim h).le
  exact ⟨γ, hγδ.trans hδα, rfl⟩

private theorem ordinalFan_isOpen_grid_succ (α : OmegaOne) (i : ℕ) :
    IsOpen ({OrdinalFan.grid (Order.succ α) i} : Set OrdinalFan) := by
  apply isOpen_coinduced.mpr
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  have hyeq : y = VaughanSpace.pt (Order.succ α) i := by
    cases y with
    | pt γ j => cases hy; rfl
    | tip _ _ => cases hy
    | top _ _ _ => cases hy
  subst hyeq
  refine (VaughanSpace.hasBasis_nhds _).mem_of_superset (VaughanSpace.isIndex_bot _ 0) fun z hz ↦ ?_
  obtain ⟨γ, rfl, _, hnlim⟩ := hz
  have heq : γ = Order.succ α := hnlim (Order.not_isSuccLimit_succ α)
  subst heq; rfl

theorem ordinalFan_cardinality_le_two_pow_c : #OrdinalFan ≤ 2 ^ 𝔠 := by
  let f : OrdinalFan → (OmegaOne × ℕ) ⊕ Bool
    | .grid α i => .inl (α, i)
    | .apex c => .inr c
  have hf : Function.Injective f := by
    intro a b h
    cases a <;> cases b
    · injection h with h1; injection h1 with h2 h3; rw [h2, h3]
    · cases h
    · cases h
    · injection h with h1; rw [h1]
  have hle : #OrdinalFan ≤ #((OmegaOne × ℕ) ⊕ Bool) := Cardinal.mk_le_of_injective hf
  have h1 : #OmegaOne = Cardinal.aleph 1 := by simp only [OmegaOne, Cardinal.mk_toType,
      Ordinal.card_omega]
  have h2 : #((OmegaOne × ℕ) ⊕ Bool) ≤ 𝔠 := by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_prod, Cardinal.lift_id,
      Cardinal.lift_id, h1, Cardinal.mk_denumerable, Cardinal.mk_fintype, Fintype.card_bool]
    have ha1 : Cardinal.aleph 1 ≤ 𝔠 := Cardinal.aleph_one_le_continuum
    have hm : Cardinal.aleph 1 * ℵ₀ ≤ 𝔠 :=
      Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum ha1 Cardinal.aleph0_le_continuum
    have hfin : (2 : Cardinal) ≤ 𝔠 := le_trans (by norm_num) Cardinal.aleph0_lt_continuum.le
    exact Cardinal.add_le_of_le Cardinal.aleph0_le_continuum hm hfin
  exact hle.trans (h2.trans (Cardinal.cantor 𝔠).le)

theorem ordinalFan_not_ccc :
    ¬ ∀ S : Set (Set OrdinalFan),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : OmegaOne → Set OrdinalFan := fun α ↦ {OrdinalFan.grid (Order.succ α) 0}
  let S : Set (Set OrdinalFan) := range f
  have hSc : S.Countable := by
    refine h S ?_ ?_
    · rintro _ ⟨α, rfl⟩
      exact ⟨ordinalFan_isOpen_grid_succ α 0, singleton_nonempty _⟩
    · rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩ hne
      exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)
  have hinj : Function.Injective f := by
    intro α β he
    exact Order.succ_injective (OrdinalFan.grid.inj (singleton_injective he)).1
  have hcnt : (univ : Set OmegaOne).Countable :=
    (hSc.preimage hinj).mono fun α _ ↦ (⟨α, rfl⟩ : f α ∈ S)
  exact not_countable_iff.mpr inferInstance (countable_univ_iff.mp hcnt)

theorem ordinalFan_scatteredSpace : ScatteredSpace OrdinalFan := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  obtain ⟨x0, hx0⟩ := Set.ne_empty_iff_nonempty.mp hne
  by_cases hgrid : ∃ α i, OrdinalFan.grid α i ∈ s
  · obtain ⟨α₀, i, hi⟩ := hgrid
    let A : Set OmegaOne := {α | OrdinalFan.grid α i ∈ s}
    have hAne : A.Nonempty := ⟨α₀, hi⟩
    let α := WellFounded.min wellFounded_lt A hAne
    have hα : OrdinalFan.grid α i ∈ s := WellFounded.min_mem wellFounded_lt A hAne
    have hacc := hs (.grid α i) hα
    obtain ⟨y, ⟨⟨δ, hδα, rfl⟩, hδs⟩, hyne⟩ :=
      accPt_iff_nhds.mp hacc _ ((ordinalFan_isOpen_grid_le α i).mem_nhds ⟨α, le_rfl, rfl⟩)
    have hnotlt : ¬ δ < α := omegaOne_not_lt_min hAne hδs
    exact hyne (congrArg (fun γ ↦ OrdinalFan.grid γ i) (le_antisymm hδα (not_lt.mp hnotlt)))
  · push Not at hgrid
    have hsub : s ⊆ {.apex true, .apex false} := by
      intro y hy
      cases y with
      | grid α i => exact (hgrid α i hy).elim
      | apex b => cases b <;> simp
    have hfin : (s \ {x0}).Finite := (((finite_singleton _).insert _).subset hsub).sdiff
    have hacc := hs x0 hx0
    obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ :=
      accPt_iff_nhds.mp hacc (s \ {x0})ᶜ (hfin.isClosed.isOpen_compl.mem_nhds (by simp))
    exact hy1 ⟨hy2, hyne⟩

theorem ordinalFan_totallyDisconnectedSpace : TotallyDisconnectedSpace OrdinalFan := by
  refine ⟨fun s _ hs ↦ ?_⟩
  by_cases hgrid : ∃ α i, OrdinalFan.grid α i ∈ s
  · obtain ⟨α₀, i, hi⟩ := hgrid
    let A : Set OmegaOne := {α | OrdinalFan.grid α i ∈ s}
    have hAne : A.Nonempty := ⟨α₀, hi⟩
    let α := WellFounded.min wellFounded_lt A hAne
    have hα : OrdinalFan.grid α i ∈ s := WellFounded.min_mem wellFounded_lt A hAne
    have hU : IsOpen {z : OrdinalFan | ∃ δ ≤ α, z = .grid δ i} :=
      ordinalFan_isOpen_grid_le α i
    have hV : IsOpen ({OrdinalFan.grid α i}ᶜ : Set OrdinalFan) := isClosed_singleton.isOpen_compl
    have hinter : s ∩ {z : OrdinalFan | ∃ δ ≤ α, z = .grid δ i} ⊆ {.grid α i} := by
      rintro _ ⟨hx, δ, hδα, rfl⟩
      have hnotlt : ¬ δ < α := omegaOne_not_lt_min hAne hx
      exact congrArg (fun γ ↦ OrdinalFan.grid γ i) (le_antisymm hδα (not_lt.mp hnotlt))
    intro x hx y hy
    have hsub : s ⊆ {.grid α i} := by
      intro z hz
      by_contra hzne
      obtain ⟨w, hws, hwU, hwV⟩ := hs _ _ hU hV (fun a _ ↦ by
        by_cases ha : a = .grid α i
        · exact Or.inl ⟨α, le_rfl, ha⟩
        · exact Or.inr ha) ⟨.grid α i, hα, α, le_rfl, rfl⟩ ⟨z, hz, hzne⟩
      exact hwV (hinter ⟨hws, hwU⟩)
    exact (hsub hx).trans (hsub hy).symm
  · push Not at hgrid
    have hsub : s ⊆ {.apex true, .apex false} := by
      intro y hy
      cases y with
      | grid α i => exact (hgrid α i hy).elim
      | apex b => cases b <;> simp
    have hfin : s.Finite := ((finite_singleton _).insert _).subset hsub
    intro x hx y hy
    by_contra hxy
    have hU : IsOpen ((s \ {x})ᶜ : Set OrdinalFan) := (hfin.sdiff).isClosed.isOpen_compl
    have hV : IsOpen ({x}ᶜ : Set OrdinalFan) := isClosed_singleton.isOpen_compl
    obtain ⟨w, hws, hwU, hwV⟩ := hs _ _ hU hV (fun a _ ↦ by
      by_cases ha : a = x
      · exact Or.inl (by simp [ha])
      · exact Or.inr ha) ⟨x, hx, by simp⟩ ⟨y, hy, Ne.symm hxy⟩
    exact hwU ⟨hws, hwV⟩

theorem ordinalFan_secondCategory : ¬ IsMeagre (univ : Set OrdinalFan) :=
  secondCategory_of_isolated (ordinalFan_isOpen_grid_succ ⊥ 0)

theorem ordinalFan_not_locallyRelativelyCompactSpace :
    ¬ LocallyRelativelyCompactSpace OrdinalFan := by
  intro h
  obtain ⟨U, hUo, htrueU, hKc⟩ := h.exists_isOpen_isCompact_closure (OrdinalFan.apex true)
  obtain ⟨β, hβ⟩ := OrdinalFan.bounded_of_isCompact hKc
  have hpre : IsOpen (OrdinalFan.collapse ⁻¹' U) := hUo.preimage OrdinalFan.continuous_collapse
  have hsub : {x : VaughanSpace | VaughanSpace.IsExtra true x} ⊆ OrdinalFan.collapse ⁻¹' U := by
    intro x hx
    have hcx : OrdinalFan.collapse x = .apex true := by
      cases x with
      | pt _ _ => exact hx.elim
      | tip α hα => exact congrArg OrdinalFan.apex hx
      | top μ hμ c => exact congrArg OrdinalFan.apex hx
    change OrdinalFan.collapse x ∈ U
    rw [hcx]; exact htrueU
  obtain ⟨a, ha⟩ := VaughanSpace.exists_not_bddAbove_of_isOpen true hpre hsub
  apply ha
  refine ⟨β, fun α hα ↦ ?_⟩
  have hmem : OrdinalFan.grid α a ∈ closure U := subset_closure (hα a le_rfl)
  obtain ⟨w, hw, hweq⟩ := hβ hmem
  cases w with
  | pt γ j =>
    have hαγ : γ = α := (OrdinalFan.grid.inj hweq).1
    exact hαγ ▸ hw
  | tip _ _ => cases hweq
  | top _ _ _ => cases hweq

theorem ordinalFan_not_weaklyLocallyCompactSpace :
    ¬ WeaklyLocallyCompactSpace OrdinalFan := by
  intro h
  obtain ⟨K, hKc, hKmem⟩ := exists_compact_mem_nhds (OrdinalFan.apex true)
  obtain ⟨U, hUK, hUo, htrueU⟩ := mem_nhds_iff.mp hKmem
  obtain ⟨β, hβ⟩ := OrdinalFan.bounded_of_isCompact hKc
  have hpre : IsOpen (OrdinalFan.collapse ⁻¹' U) := hUo.preimage OrdinalFan.continuous_collapse
  have hsub : {x : VaughanSpace | VaughanSpace.IsExtra true x} ⊆ OrdinalFan.collapse ⁻¹' U := by
    intro x hx
    have hcx : OrdinalFan.collapse x = .apex true := by
      cases x with
      | pt _ _ => exact hx.elim
      | tip α hα => exact congrArg OrdinalFan.apex hx
      | top μ hμ c => exact congrArg OrdinalFan.apex hx
    change OrdinalFan.collapse x ∈ U
    rw [hcx]; exact htrueU
  obtain ⟨a, ha⟩ := VaughanSpace.exists_not_bddAbove_of_isOpen true hpre hsub
  apply ha
  refine ⟨β, fun α hα ↦ ?_⟩
  have hmem : OrdinalFan.grid α a ∈ K := hUK (hα a le_rfl)
  obtain ⟨w, hw, hweq⟩ := hβ hmem
  cases w with
  | pt γ j =>
    have hαγ : γ = α := (OrdinalFan.grid.inj hweq).1
    exact hαγ ▸ hw
  | tip _ _ => cases hweq
  | top _ _ _ => cases hweq

theorem ordinalFan_not_locallyConnectedSpace : ¬ LocallyConnectedSpace OrdinalFan := by
  intro h
  have : TotallyDisconnectedSpace OrdinalFan := ordinalFan_totallyDisconnectedSpace
  obtain ⟨V, hVnhds, hVc, _⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp h (OrdinalFan.apex true) univ univ_mem
  have hsub : V ⊆ {.apex true} := fun y hy ↦
    TotallyDisconnectedSpace.isTotallyDisconnected_univ V (subset_univ _) hVc
      hy (mem_of_mem_nhds hVnhds)
  have hopen : IsOpen ({OrdinalFan.apex true} : Set OrdinalFan) := by
    have heq : V = {.apex true} :=
      Subset.antisymm hsub (singleton_subset_iff.mpr (mem_of_mem_nhds hVnhds))
    rw [heq] at hVnhds
    obtain ⟨U, hUsub, hUo, htrueU⟩ := mem_nhds_iff.mp hVnhds
    have hUeq : U = {.apex true} :=
      Subset.antisymm hUsub (singleton_subset_iff.mpr htrueU)
    rwa [← hUeq]
  have hpre : IsOpen (OrdinalFan.collapse ⁻¹' {OrdinalFan.apex true}) :=
    hopen.preimage OrdinalFan.continuous_collapse
  have hsub' : {x : VaughanSpace | VaughanSpace.IsExtra true x} ⊆
      OrdinalFan.collapse ⁻¹' {OrdinalFan.apex true} := by
    intro x hx
    cases x with
    | pt _ _ => exact hx.elim
    | tip α hα => exact congrArg OrdinalFan.apex hx
    | top μ hμ c => exact congrArg OrdinalFan.apex hx
  obtain ⟨a, ha⟩ := VaughanSpace.exists_not_bddAbove_of_isOpen true hpre hsub'
  apply ha
  refine ⟨⊥, fun α hα ↦ ?_⟩
  have hmem : OrdinalFan.grid α a = .apex true := hα a le_rfl
  cases hmem

theorem ordinalFan_not_extremallyDisconnected : ¬ ExtremallyDisconnected OrdinalFan := by
  intro h
  obtain ⟨μ, hμ, htend⟩ := exists_natSeq_limit
  let U : Set OrdinalFan := {z | ∃ n : ℕ, z = .grid (natSeq (2 * n + 1)) 0}
  have hUo : IsOpen U := by
    have heq : U = ⋃ n : ℕ, {OrdinalFan.grid (natSeq (2 * n + 1)) 0} := by
      ext z; simp only [mem_ofPred_eq, iUnion_singleton_eq_range, mem_range, eq_comm, U]
    rw [heq]
    exact isOpen_iUnion fun n ↦ ordinalFan_isOpen_grid_succ (natSeq (2 * n)) 0
  have hμlim : Order.IsSuccLimit μ := by
    refine ⟨fun hbot ↦ ?_, fun a ha ↦ ?_⟩
    · exact not_lt_of_ge (hbot (hμ 0).le) (hμ 0)
    · obtain ⟨N, hN⟩ := eventually_atTop.mp (htend (isOpen_Ioi.mem_nhds ha.lt))
      have h1 : a < natSeq N := hN N le_rfl
      have h2 : natSeq N < natSeq (N + 1) := Order.lt_succ _
      exact ha.2 (h1.trans h2) (hμ (N + 1))
  have hpt_tend (f : ℕ → OmegaOne) (hf : Tendsto f atTop (𝓝 μ)) :
      Tendsto (fun n ↦ OrdinalFan.grid (f n) 0) atTop (𝓝 (OrdinalFan.grid μ 0)) := by
    have hV : Tendsto (fun n ↦ VaughanSpace.pt (f n) 0) atTop (𝓝 (VaughanSpace.pt μ 0)) := by
      refine (VaughanSpace.hasBasis_nhds _).tendsto_right_iff.mpr fun k hk ↦ ?_
      have hk1 : k.1 < μ := hk.lt hμlim
      have hIoc : Ioc k.1 μ ∈ 𝓝 μ := (isOpen_Ioc_omegaOne k.1 μ).mem_nhds ⟨hk1, le_rfl⟩
      exact (hf.eventually hIoc).mono fun n hn ↦ ⟨f n, rfl, fun _ ↦ hn, fun h' ↦ (h' hμlim).elim⟩
    exact (OrdinalFan.continuous_collapse.tendsto _).comp hV
  have hμcl : OrdinalFan.grid μ 0 ∈ closure U := by
    have ht := hpt_tend (fun n ↦ natSeq (2 * n + 1))
      (htend.comp (StrictMono.tendsto_atTop fun a b hab ↦ by omega))
    exact mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ ⟨n, rfl⟩)
  have hclOpen : IsOpen (closure U) := h.open_closure U hUo
  have ht2 := hpt_tend (fun n ↦ natSeq (2 * n + 2))
    (htend.comp (StrictMono.tendsto_atTop fun a b hab ↦ by omega))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ht2 (hclOpen.mem_nhds hμcl))
  have hmem : OrdinalFan.grid (natSeq (2 * N + 2)) 0 ∈ closure U := hN N le_rfl
  obtain ⟨y, hy1, ⟨k, rfl⟩⟩ :=
    mem_closure_iff.mp hmem _ (ordinalFan_isOpen_grid_succ (natSeq (2 * N + 1)) 0) rfl
  have heq : natSeq (2 * k + 1) = natSeq (2 * N + 2) := (OrdinalFan.grid.inj hy1).1
  have : 2 * k + 1 = 2 * N + 2 := natSeq_strictMono.injective heq
  omega

end OrdinalFan

/-! ## 6. `InjectiveMAD.Compactification` -/

section InjectiveMAD

private def madIso (s : Set ℕ) : InjectiveMAD.Space :=
  ⟨{n | n.unpair.2 ∈ s}⟩

private theorem madIso_injective : Function.Injective madIso := by
  intro s t h
  ext j
  have hm := Set.ext_iff.mp (congrArg InjectiveMAD.Space.bits h) (Nat.pair 0 j)
  simpa only [madIso, mem_ofPred_eq, Nat.unpair_pair] using hm

private theorem madIso_not_label (s : Set ℕ) (A : InjectiveMAD.Block) :
    InjectiveMAD.label A ≠ madIso s := by
  intro h
  have hconst : ∀ i : ℕ, InjectiveMAD.enumerate A i = ⟨s⟩ := by
    intro i
    ext j
    have hm := Set.ext_iff.mp (congrArg InjectiveMAD.Space.bits h) (Nat.pair i j)
    simpa only [InjectiveMAD.label, mem_ofPred_eq, Nat.unpair_pair, madIso] using hm
  have hsub : A.val ⊆ {⟨s⟩} := by
    intro x hx
    have hrange : range (InjectiveMAD.enumerate A) = A.val :=
      ((InjectiveMAD.countable_block A).exists_eq_range
        (InjectiveMAD.infinite_block A).nonempty).choose_spec.symm
    rw [← hrange] at hx
    obtain ⟨i, rfl⟩ := hx
    exact hconst i
  exact InjectiveMAD.infinite_block A ((finite_singleton _).subset hsub)

private theorem madIso_isOpen_singleton (s : Set ℕ) :
    IsOpen ({(madIso s : InjectiveMAD.Compactification)} : Set InjectiveMAD.Compactification) := by
  have ho : IsOpen ({madIso s} : Set InjectiveMAD.Space) := fun A hA ↦
    (madIso_not_label s A hA).elim
  simpa only [image_singleton] using OnePoint.isOpenEmbedding_coe.isOpenMap _ ho

theorem injectiveMAD_cardinality_c : #InjectiveMAD.Compactification = 𝔠 := by
  apply le_antisymm
  · let f : InjectiveMAD.Compactification → Option (Set ℕ)
      | none => none
      | some x => some x.bits
    have hf : Function.Injective f := by
      intro a b h
      cases a <;> cases b
      · rfl
      · cases h
      · cases h
      · injection h with h1
        exact congrArg some (InjectiveMAD.Space.ext h1)
    have hle : #InjectiveMAD.Compactification ≤ #(Option (Set ℕ)) :=
      Cardinal.mk_le_of_injective hf
    have hopt : #(Option (Set ℕ)) = 𝔠 := by
      rw [Cardinal.mk_option, Cardinal.mk_set, Cardinal.mk_denumerable, Cardinal.two_power_aleph0,
        Cardinal.add_one_eq Cardinal.aleph0_le_continuum]
    exact hle.trans hopt.le
  · have hinj : Function.Injective
        (fun s : Set ℕ ↦ (InjectiveMAD.Space.mk s : InjectiveMAD.Compactification)) := by
      intro s t h
      exact congrArg InjectiveMAD.Space.bits (OnePoint.coe_injective h)
    have hle := Cardinal.mk_le_of_injective hinj
    simpa only [ge_iff_le, Cardinal.mk_set, Cardinal.mk_eq_aleph0,
        Cardinal.two_power_aleph0] using hle

theorem injectiveMAD_not_ccc :
    ¬ ∀ S : Set (Set InjectiveMAD.Compactification),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : Set ℕ → Set InjectiveMAD.Compactification :=
    fun s ↦ {(OnePoint.some (madIso s) : InjectiveMAD.Compactification)}
  let S : Set (Set InjectiveMAD.Compactification) := range f
  have hSc : S.Countable := by
    refine h S ?_ ?_
    · rintro _ ⟨s, rfl⟩
      exact ⟨madIso_isOpen_singleton s, singleton_nonempty _⟩
    · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne
      exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)
  have hinj : Function.Injective f := fun s t he ↦
    madIso_injective (OnePoint.coe_injective (singleton_injective he))
  have hcnt : (univ : Set (Set ℕ)).Countable :=
    (hSc.preimage hinj).mono fun s _ ↦ (⟨s, rfl⟩ : f s ∈ S)
  have hle : #(Set ℕ) ≤ ℵ₀ := by
    have : Countable (Set ℕ) := countable_univ_iff.mp hcnt
    exact Cardinal.mk_le_aleph0
  rw [Cardinal.mk_set, Cardinal.mk_denumerable, Cardinal.two_power_aleph0] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

theorem injectiveMAD_secondCategory : ¬ IsMeagre (univ : Set InjectiveMAD.Compactification) :=
  secondCategory_of_isolated (madIso_isOpen_singleton ∅)

theorem injectiveMAD_seqCompactSpace : SeqCompactSpace InjectiveMAD.Compactification := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hinf : ∃ᶠ n in atTop, u n = ∞
  · obtain ⟨φ, hφ, hφeq⟩ := Filter.extraction_of_frequently_atTop hinf
    refine ⟨∞, trivial, φ, hφ, ?_⟩
    have heq : u ∘ φ = fun _ ↦ ∞ := funext hφeq
    rw [heq]; exact tendsto_const_nhds
  · rw [Filter.not_frequently] at hinf
    obtain ⟨N, hN⟩ := eventually_atTop.mp hinf
    let v : ℕ → InjectiveMAD.Space := fun n ↦
      match h : u (n + N) with
      | some x => x
      | none => (hN (n + N) (Nat.le_add_left N n) h).elim
    have hv (n : ℕ) : (v n : InjectiveMAD.Compactification) = u (n + N) := by
      dsimp only [v]
      split
      · rename_i x hx; exact hx.symm
      · rename_i hx; exact (hN (n + N) (Nat.le_add_left N n) hx).elim
    by_cases hfin : (range v).Finite
    · have hex : ∃ x ∈ range v, (v ⁻¹' {x}).Infinite := by
        by_contra hall
        push Not at hall
        have hfinN : (univ : Set ℕ).Finite := by
          have heq : (univ : Set ℕ) = ⋃ x ∈ range v, v ⁻¹' {x} := by
            ext n; simp only [mem_univ, mem_range, iUnion_exists, iUnion_iUnion_eq', mem_iUnion,
                mem_preimage, mem_singleton_iff, exists_apply_eq_apply']
          rw [heq]
          exact hfin.biUnion fun x hx ↦ hall x hx
        exact infinite_univ hfinN
      obtain ⟨x, -, hxinf⟩ := hex
      obtain ⟨φ, hφ, hφeq⟩ := Filter.extraction_of_frequently_atTop
        (frequently_atTop.mpr fun m ↦ by
          obtain ⟨k, hk, hkm⟩ := hxinf.exists_notMem_finite (finite_lt_nat m)
          exact ⟨k, not_lt.mp hkm, hk⟩)
      refine ⟨(x : InjectiveMAD.Compactification), trivial, fun n ↦ φ n + N,
        fun a b hab ↦ Nat.add_lt_add_right (hφ hab) N, ?_⟩
      have hcomp : (u ∘ fun n ↦ φ n + N) = fun _ ↦ (x : InjectiveMAD.Compactification) := by
        funext n
        change u (φ n + N) = (x : InjectiveMAD.Compactification)
        rw [← hv (φ n), hφeq n]
      rw [hcomp]; exact tendsto_const_nhds
    · obtain ⟨A, hA⟩ := InjectiveMAD.meets_infinite hfin
      have hstep (m : ℕ) : ∃ k ≥ m, v k ∈ A.val ∧ ∀ j < m, v k ≠ v j := by
        have hbad : (v '' Iio m).Finite := (finite_lt_nat m).image v
        obtain ⟨y, ⟨hyA, k, rfl⟩, hynot⟩ := hA.exists_notMem_finite hbad
        refine ⟨k, le_of_not_gt fun hlt ↦ hynot ⟨k, hlt, rfl⟩, hyA, fun j hjm heq ↦
          hynot ⟨j, hjm, heq.symm⟩⟩
      let φ : ℕ → ℕ := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (prev + 1)).choose
      have hφ_spec (n : ℕ) :
          v (φ n) ∈ A.val ∧ (∀ m < n, φ m < φ n) ∧ (∀ m < n, v (φ n) ≠ v (φ m)) := by
        induction n with
        | zero => exact ⟨(hstep 0).choose_spec.2.1, fun _ h ↦ (Nat.not_lt_zero _ h).elim,
            fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
        | succ k ih =>
          have hs := (hstep (φ k + 1)).choose_spec
          have hgt : φ k < φ (k + 1) := hs.1
          refine ⟨hs.2.1, fun m hm ↦ ?_, fun m hm ↦ ?_⟩
          · rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hlt | rfl
            · exact (ih.2.1 m hlt).trans hgt
            · exact hgt
          · rcases Nat.lt_succ_iff_lt_or_eq.mp hm with hlt | heq
            · exact hs.2.2 (φ m) ((ih.2.1 m hlt).trans (Nat.lt_succ_self _))
            · rw [heq]; exact hs.2.2 (φ k) (Nat.lt_succ_self _)
      have hφmono : StrictMono φ := fun a b hab ↦ (hφ_spec b).2.1 a hab
      have hvinj : Function.Injective (fun n ↦ (⟨v (φ n), (hφ_spec n).1⟩ : A.val)) := by
        intro a b hab
        have hvab : v (φ a) = v (φ b) := congrArg Subtype.val hab
        rcases lt_trichotomy a b with hlt | rfl | hgt
        · exact ((hφ_spec b).2.2 a hlt hvab.symm).elim
        · rfl
        · exact ((hφ_spec a).2.2 b hgt hvab).elim
      have hvtend : Tendsto (fun n ↦ v (φ n)) atTop (𝓝 (InjectiveMAD.label A)) :=
        (InjectiveMAD.tendsto_block A).comp
          (hvinj.tendsto_cofinite.mono_left atTop_le_cofinite)
      refine ⟨(InjectiveMAD.label A : InjectiveMAD.Compactification), trivial,
        fun n ↦ φ n + N, fun a b hab ↦ Nat.add_lt_add_right (hφmono hab) N, ?_⟩
      have hcomp : (u ∘ fun n ↦ φ n + N) = fun n ↦ (v (φ n) : InjectiveMAD.Compactification) :=
        funext fun n ↦ (hv (φ n)).symm
      rw [hcomp]
      exact (OnePoint.continuous_coe.tendsto _).comp hvtend

theorem injectiveMAD_not_preconnectedSpace :
    ¬ PreconnectedSpace InjectiveMAD.Compactification := by
  intro h
  have hclopen : IsClopen ({(OnePoint.some (madIso ∅) : InjectiveMAD.Compactification)} :
      Set InjectiveMAD.Compactification) :=
    ⟨isClosed_singleton, madIso_isOpen_singleton ∅⟩
  have huniv := hclopen.eq_univ (singleton_nonempty _)
  have hmem : (∞ : InjectiveMAD.Compactification) ∈
      ({(OnePoint.some (madIso ∅) : InjectiveMAD.Compactification)} : Set _) := by
    rw [huniv]; trivial
  exact OnePoint.infty_ne_coe _ hmem

theorem injectiveMAD_not_locallyConnectedSpace :
    ¬ LocallyConnectedSpace InjectiveMAD.Compactification := by
  intro h
  obtain ⟨V, hVnhds, hVc, _⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp h (∞ : InjectiveMAD.Compactification)
      univ univ_mem
  obtain ⟨U, hUV, hUo, hinfU⟩ := mem_nhds_iff.mp hVnhds
  rw [OnePoint.isOpen_iff_of_mem hinfU] at hUo
  have hKcnt :
      ((OnePoint.some : InjectiveMAD.Space → InjectiveMAD.Compactification) ⁻¹' U)ᶜ.Countable :=
    InjectiveMAD.countable_of_compact hUo.2
  have hex : ∃ s : Set ℕ, (OnePoint.some (madIso s) : InjectiveMAD.Compactification) ∈ U := by
    by_contra hall
    push Not at hall
    have hcnt : (univ : Set (Set ℕ)).Countable :=
      (hKcnt.preimage madIso_injective).mono fun s _ ↦ hall s
    have hle : #(Set ℕ) ≤ ℵ₀ := by
      have : Countable (Set ℕ) := countable_univ_iff.mp hcnt
      exact Cardinal.mk_le_aleph0
    rw [Cardinal.mk_set, Cardinal.mk_denumerable, Cardinal.two_power_aleph0] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  obtain ⟨s, hsU⟩ := hex
  have hclopen : IsClopen ({(OnePoint.some (madIso s) : InjectiveMAD.Compactification)} :
      Set InjectiveMAD.Compactification) :=
    ⟨isClosed_singleton, madIso_isOpen_singleton s⟩
  obtain ⟨w, -, hw1, hw2⟩ := hVc _ _ hclopen.isOpen hclopen.isClosed.isOpen_compl
    (fun a _ ↦ by
      by_cases ha : a = (OnePoint.some (madIso s) : _)
      · exact Or.inl ha
      · exact Or.inr ha)
    ⟨(OnePoint.some (madIso s) : _), hUV hsU, rfl⟩
    ⟨∞, hUV hinfU, OnePoint.infty_ne_coe _⟩
  exact hw2 hw1

theorem injectiveMAD_not_extremallyDisconnected :
    ¬ ExtremallyDisconnected InjectiveMAD.Compactification := by
  intro h
  let U0 : Set InjectiveMAD.Compactification :=
    ⋃ s ∈ {s : Set ℕ | 0 ∈ s}, {(OnePoint.some (madIso s) : InjectiveMAD.Compactification)}
  let U1 : Set InjectiveMAD.Compactification :=
    ⋃ s ∈ {s : Set ℕ | 0 ∉ s}, {(OnePoint.some (madIso s) : InjectiveMAD.Compactification)}
  have hU0o : IsOpen U0 := isOpen_biUnion fun s _ ↦ madIso_isOpen_singleton s
  have hU1o : IsOpen U1 := isOpen_biUnion fun s _ ↦ madIso_isOpen_singleton s
  have hdisj : Disjoint U0 U1 := by
    refine disjoint_left.mpr fun x hx0 hx1 ↦ ?_
    obtain ⟨s, hs0, rfl⟩ := mem_iUnion₂.mp hx0
    obtain ⟨t, ht0, heq⟩ := mem_iUnion₂.mp hx1
    have hst : s = t := madIso_injective (OnePoint.coe_injective heq)
    exact ht0 (hst ▸ hs0)
  have hinf_cl (P : Set (Set ℕ)) (hP : ¬ P.Countable) :
      (∞ : InjectiveMAD.Compactification) ∈
        closure (⋃ s ∈ P, {(OnePoint.some (madIso s) : InjectiveMAD.Compactification)}) := by
    rw [mem_closure_iff]
    intro W hWo hinfW
    rw [OnePoint.isOpen_iff_of_mem hinfW] at hWo
    have hKcnt :
        ((OnePoint.some : InjectiveMAD.Space → InjectiveMAD.Compactification) ⁻¹' W)ᶜ.Countable :=
      InjectiveMAD.countable_of_compact hWo.2
    by_contra hno
    apply hP
    refine (hKcnt.preimage madIso_injective).mono fun s hsP ↦ ?_
    intro hsW
    exact hno ⟨(OnePoint.some (madIso s) : _), hsW, mem_iUnion₂.mpr ⟨s, hsP, rfl⟩⟩
  have hunc0 : ¬ ({s : Set ℕ | 0 ∈ s}).Countable := by
    intro hc
    let g : Set ℕ → Set ℕ := fun s ↦ insert 0 (Nat.succ '' s)
    have hginj : Function.Injective g := by
      intro s t hst
      ext n
      have hm := Set.ext_iff.mp hst (n + 1)
      simp only [g, mem_insert_iff, Nat.succ_ne_zero, false_or, mem_image, Nat.succ_inj,
        exists_eq_right] at hm
      exact hm
    have hcnt : (univ : Set (Set ℕ)).Countable :=
      (hc.preimage hginj).mono fun s _ ↦ mem_insert 0 _
    have hle : #(Set ℕ) ≤ ℵ₀ := by
      have : Countable (Set ℕ) := countable_univ_iff.mp hcnt
      exact Cardinal.mk_le_aleph0
    rw [Cardinal.mk_set, Cardinal.mk_denumerable, Cardinal.two_power_aleph0] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hunc1 : ¬ ({s : Set ℕ | 0 ∉ s}).Countable := by
    intro hc
    let g : Set ℕ → Set ℕ := fun s ↦ Nat.succ '' s
    have hginj : Function.Injective g := fun s t hst ↦ by
      ext n
      have hm := Set.ext_iff.mp hst (n + 1)
      simpa only [Nat.succ_eq_add_one, mem_image, Nat.add_right_cancel_iff, exists_eq_right,
          g] using hm
    have hcnt : (univ : Set (Set ℕ)).Countable :=
      (hc.preimage hginj).mono fun s _ ↦ (by rintro ⟨n, _, hn⟩; exact Nat.succ_ne_zero n hn)
    have hle : #(Set ℕ) ≤ ℵ₀ := by
      have : Countable (Set ℕ) := countable_univ_iff.mp hcnt
      exact Cardinal.mk_le_aleph0
    rw [Cardinal.mk_set, Cardinal.mk_denumerable, Cardinal.two_power_aleph0] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have h0cl : (∞ : InjectiveMAD.Compactification) ∈ closure U0 := hinf_cl _ hunc0
  have h1cl : (∞ : InjectiveMAD.Compactification) ∈ closure U1 := hinf_cl _ hunc1
  have hclOpen : IsOpen (closure U0) := h.open_closure U0 hU0o
  obtain ⟨x, hxcl, hx1⟩ := mem_closure_iff.mp h1cl (closure U0) hclOpen h0cl
  obtain ⟨y, hy1, hy0⟩ := mem_closure_iff.mp hxcl U1 hU1o hx1
  exact disjoint_left.mp hdisj hy0 hy1

theorem injectiveMAD_totallyPathDisconnectedSpace :
    TotallyPathDisconnectedSpace InjectiveMAD.Compactification := by
  refine ⟨fun x₀ y₀ ⟨γ⟩ ↦ ?_⟩
  have htd_compact : ∀ K : Set InjectiveMAD.Space, IsCompact K → IsTotallyDisconnected K := by
    intro K hKc s hsK hspc
    by_contra hnt
    rw [Set.not_subsingleton_iff] at hnt
    have hfin_sup : (InjectiveMAD.support K).Finite := InjectiveMAD.finite_support_of_compact hKc
    by_cases hex : ∃ x ∈ s, x ∉ InjectiveMAD.label '' InjectiveMAD.support K
    · obtain ⟨x, hxs, hxnot⟩ := hex
      have hKdiff : IsClosed (K \ {x}) := by
        rw [← isSeqClosed_iff_isClosed]
        intro u y hu hy
        rcases eq_or_ne y x with rfl | hyx
        · have hinf : (range u).Infinite := by
            intro hfin
            have hcl : IsClosed (range u) := hfin.isClosed
            have hxmem : y ∈ range u := hcl.mem_of_tendsto hy (Eventually.of_forall mem_range_self)
            obtain ⟨n, hn⟩ := hxmem
            exact (hu n).2 hn
          obtain ⟨A, hA⟩ := InjectiveMAD.meets_infinite hinf
          have hAsup : A ∈ InjectiveMAD.support K :=
            hA.mono (inter_subset_inter_right _ (range_subset_iff.mpr fun n ↦ (hu n).1))
          have hxeq : y = InjectiveMAD.label A := by
            by_contra hne
            have hc := InjectiveMAD.closed_insert_label (A := A)
              (show A.val \ {y} ⊆ A.val from sdiff_subset)
            have hxni : y ∉ insert (InjectiveMAD.label A) (A.val \ {y}) :=
              fun h ↦ h.elim hne fun h ↦ h.2 rfl
            obtain ⟨N, hN⟩ := eventually_atTop.mp (hy (hc.isOpen_compl.mem_nhds hxni))
            apply hA
            refine (((finite_Iio N).image u).insert y).subset ?_
            rintro _ ⟨ha, i, rfl⟩
            by_cases hi : i < N
            · exact Or.inr (mem_image_of_mem u hi)
            · exact Or.inl (by_contra fun he ↦ hN i (not_lt.mp hi) (Or.inr ⟨ha, he⟩))
          exact (hxnot ⟨A, hAsup, hxeq.symm⟩).elim
        · exact ⟨(KCSpace.isClosed_of_isCompact K hKc).mem_of_tendsto hy
            (Eventually.of_forall fun n ↦ (hu n).1), hyx⟩
      obtain ⟨z, hzs, hzx⟩ := hnt.exists_ne x
      obtain ⟨w, hws, hw1, hw2⟩ := hspc _ _ hKdiff.isOpen_compl isClosed_singleton.isOpen_compl
        (fun a _ ↦ by
          by_cases hax : a = x
          · exact Or.inl (fun h' ↦ h'.2 hax)
          · exact Or.inr hax)
        ⟨x, hxs, fun h' ↦ h'.2 rfl⟩ ⟨z, hzs, hzx⟩
      exact hw1 ⟨hsK hws, hw2⟩
    · push Not at hex
      have hsfin : s.Finite := (hfin_sup.image InjectiveMAD.label).subset hex
      obtain ⟨x, hxs, y, hys, hxy⟩ := hnt
      obtain ⟨w, hws, hw1, hw2⟩ := hspc _ _ (hsfin.sdiff (t := {x})).isClosed.isOpen_compl
        isClosed_singleton.isOpen_compl
        (fun a _ ↦ by
          by_cases hax : a = x
          · exact Or.inl (by simp [hax])
          · exact Or.inr hax)
        ⟨x, hxs, by simp⟩ ⟨y, hys, Ne.symm hxy⟩
      exact hw1 ⟨hws, hw2⟩
  suffices hconst : ∀ s t : I, γ s = γ t by
    have h01 := hconst 0 1
    simpa only [Path.source, Path.target] using h01
  by_contra hnc
  have hne : ∃ t : I, γ t ≠ ∞ := by
    by_contra hall
    push Not at hall
    apply hnc
    intro s t
    rw [hall s, hall t]
  obtain ⟨t₀, ht₀⟩ := hne
  let U : Set I := γ ⁻¹' {∞}ᶜ
  have hUo : IsOpen U := isClosed_singleton.isOpen_compl.preimage γ.continuous
  have hloc : ∀ a b : I, a ≤ b → Icc a b ⊆ U → ∀ t ∈ Icc a b, γ t = γ a := by
    intro a b hab hsub t ht
    have hKc : IsCompact (γ '' Icc a b) := isCompact_Icc.image γ.continuous
    have hsub_range : γ '' Icc a b ⊆ range (OnePoint.some : InjectiveMAD.Space → _) := by
      rintro _ ⟨s, hs, rfl⟩
      have hns : γ s ≠ ∞ := hsub hs
      cases hgs : γ s with
      | none => exact (hns hgs).elim
      | some x => exact ⟨x, rfl⟩
    let K : Set InjectiveMAD.Space := (OnePoint.some : InjectiveMAD.Space → _) ⁻¹' (γ '' Icc a b)
    have hKcomp : IsCompact K :=
      OnePoint.isOpenEmbedding_coe.isInducing.isCompact_preimage' hKc hsub_range
    have hKpc : IsPreconnected K := by
      have hpc : IsPreconnected (γ '' Icc a b) :=
        isPreconnected_Icc.image γ γ.continuous.continuousOn
      rw [← OnePoint.isOpenEmbedding_coe.isInducing.isPreconnected_image,
        image_preimage_eq_of_subset hsub_range]
      exact hpc
    have hKsub : K.Subsingleton := htd_compact K hKcomp K Subset.rfl hKpc
    have hga : ∃ x : InjectiveMAD.Space, OnePoint.some x = γ a :=
      hsub_range ⟨a, ⟨le_rfl, hab⟩, rfl⟩
    have hgt : ∃ y : InjectiveMAD.Space, OnePoint.some y = γ t :=
      hsub_range ⟨t, ht, rfl⟩
    obtain ⟨x, hx⟩ := hga
    obtain ⟨y, hy⟩ := hgt
    have hxy : x = y := hKsub (by rw [mem_preimage, hx]; exact ⟨a, ⟨le_rfl, hab⟩, rfl⟩)
      (by rw [mem_preimage, hy]; exact ⟨t, ht, rfl⟩)
    rw [← hy, ← hx, hxy]
  have hCclopen : IsClopen {t : I | γ t = γ t₀} := by
    refine ⟨isClosed_singleton.preimage γ.continuous, ?_⟩
    rw [isOpen_iff_mem_nhds]
    intro t ht
    have htU : t ∈ U := by
      change γ t ≠ ∞
      rw [ht]; exact ht₀
    obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hUo t htU
    refine Metric.mem_nhds_iff.mpr ⟨ε / 2, half_pos hεpos, fun s hs ↦ ?_⟩
    have hIcc : Icc (min t s) (max t s) ⊆ U := by
      intro r hr
      apply hεsub
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] at hs
      have hr1 : min t.val s.val ≤ r.val := hr.1
      have hr2 : r.val ≤ max t.val s.val := hr.2
      have hdist : |r.val - t.val| ≤ |s.val - t.val| := by
        rcases le_total t.val s.val with hts | hst
        · rw [min_eq_left hts] at hr1; rw [max_eq_right hts] at hr2
          rw [abs_of_nonneg (sub_nonneg.mpr hr1), abs_of_nonneg (sub_nonneg.mpr hts)]
          linarith
        · rw [min_eq_right hst] at hr1; rw [max_eq_left hst] at hr2
          rw [abs_of_nonpos (sub_nonpos.mpr hr2), abs_of_nonpos (sub_nonpos.mpr hst)]
          linarith
      linarith
    have heq1 := hloc (min t s) (max t s) (min_le_max) hIcc t ⟨min_le_left _ _, le_max_left _ _⟩
    have heq2 := hloc (min t s) (max t s) (min_le_max) hIcc s ⟨min_le_right _ _, le_max_right _ _⟩
    change γ s = γ t₀
    rw [heq2, ← heq1, ht]
  have huniv : {t : I | γ t = γ t₀} = univ := hCclopen.eq_univ ⟨t₀, rfl⟩
  apply hnc
  intro s t
  have hs : γ s = γ t₀ := by
    have : s ∈ {r : I | γ r = γ t₀} := by rw [huniv]; trivial
    exact this
  have ht : γ t = γ t₀ := by
    have : t ∈ {r : I | γ r = γ t₀} := by rw [huniv]; trivial
    exact this
  rw [hs, ht]

end InjectiveMAD

/-! ## 7. `DoubledBridgePoint` -/

section DoubledBridgePoint

open TopologyByExample.UltrafilterCorkscrew

private abbrev BPoint := BridgeProfiles.Point

private theorem doubledBridgePoint_isOpenEmbedding_original :
    IsOpenEmbedding DoubledBridgePoint.original := by
  have hcont : Continuous DoubledBridgePoint.original := ⟨fun _ h ↦ h.1⟩
  have hinj : Function.Injective DoubledBridgePoint.original :=
    fun _ _ h ↦ DoubledBridgePoint.original.inj h
  refine .of_continuous_injective_isOpenMap hcont hinj fun U hU ↦ ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ hinj]
  · have heq : DoubledBridgePoint.other ⁻¹' (DoubledBridgePoint.original '' U) =
        U \ {BiconnectedBridgeTree.base ()} := by
      ext x
      by_cases hx : x = BiconnectedBridgeTree.base ()
      · subst hx
        simp only [mem_preimage, mem_image, Set.mem_sdiff, mem_singleton_iff, not_true_eq_false,
          and_false, iff_false, not_exists, not_and]
        intro y _ h
        simp only [DoubledBridgePoint.other, ↓reduceIte, reduceCtorEq] at h
      · simp only [mem_preimage, DoubledBridgePoint.other, hx, ↓reduceIte, mem_image,
          DoubledBridgePoint.original.injEq, exists_eq_right, Set.mem_sdiff, mem_singleton_iff,
          not_false_eq_true, and_true]
    rw [heq]
    have : T1Space BPoint := BiconnectedBridgeTree.t1Space
    exact hU.sdiff isClosed_singleton

private theorem doubledBridgePoint_isOpenEmbedding_other :
    IsOpenEmbedding DoubledBridgePoint.other := by
  have hcont : Continuous DoubledBridgePoint.other := ⟨fun _ h ↦ h.2⟩
  have hfold_other : ∀ x : BPoint, DoubledBridgePoint.fold (DoubledBridgePoint.other x) = x := by
    intro x
    by_cases hx : x = .base () <;> simp [DoubledBridgePoint.other, DoubledBridgePoint.fold, hx]
  have hinj : Function.Injective DoubledBridgePoint.other :=
    (show Function.LeftInverse DoubledBridgePoint.fold DoubledBridgePoint.other from
      hfold_other).injective
  refine .of_continuous_injective_isOpenMap hcont hinj fun U hU ↦ ⟨?_, ?_⟩
  · have heq : DoubledBridgePoint.original ⁻¹' (DoubledBridgePoint.other '' U) =
        U \ {BiconnectedBridgeTree.base ()} := by
      ext x
      by_cases hx : x = BiconnectedBridgeTree.base ()
      · subst hx
        simp only [mem_preimage, mem_image, Set.mem_sdiff, mem_singleton_iff, not_true_eq_false,
          and_false, iff_false, not_exists, not_and]
        intro y _ h
        by_cases hy : y = .base ()
        · subst hy; simp only [DoubledBridgePoint.other, ↓reduceIte, reduceCtorEq] at h
        · simp only [DoubledBridgePoint.other, hy, ↓reduceIte,
            DoubledBridgePoint.original.injEq] at h
      · simp only [mem_preimage, mem_image, Set.mem_sdiff, mem_singleton_iff, hx,
          not_false_eq_true, and_true]
        constructor
        · rintro ⟨y, hy, h⟩
          by_cases hy' : y = .base ()
          · subst hy'; simp only [DoubledBridgePoint.other, ↓reduceIte, reduceCtorEq] at h
          · simp only [DoubledBridgePoint.other, hy', ↓reduceIte] at h
            cases h; exact hy
        · intro hxU
          exact ⟨x, hxU, by simp only [DoubledBridgePoint.other, hx, ↓reduceIte]⟩
    rw [heq]
    have : T1Space BPoint := BiconnectedBridgeTree.t1Space
    exact hU.sdiff isClosed_singleton
  · rwa [preimage_image_eq _ hinj]

theorem doubledBridgePoint_cardinality_c : #DoubledBridgePoint = 𝔠 := by
  have hB : #BPoint = 𝔠 :=
    BiconnectedBridgeTree.cardinality_eq_continuum (B := Unit)
      (by
        rw [Cardinal.mk_fintype, Fintype.card_unit, Nat.cast_one]
        exact le_trans (by norm_num) Cardinal.aleph0_lt_continuum.le)
  apply le_antisymm
  · let f : DoubledBridgePoint → Option BPoint
      | .original x => some x
      | .extra => none
    have hf : Function.Injective f := by
      intro a b h
      cases a <;> cases b
      · injection h with h1; rw [h1]
      · cases h
      · cases h
      · rfl
    have hle := Cardinal.mk_le_of_injective hf
    rw [Cardinal.mk_option, hB, Cardinal.add_one_eq Cardinal.aleph0_le_continuum] at hle
    exact hle
  · rw [← hB]
    exact Cardinal.mk_le_of_injective (fun _ _ h ↦ DoubledBridgePoint.original.inj h)

theorem doubledBridgePoint_hasCountableDispersionSet :
    HasCountableDispersionSet DoubledBridgePoint := by
  obtain ⟨D₀, hD₀c, hD₀td⟩ := BiconnectedBridgeTree.hasCountableDispersionSet (B := Unit)
  let D : Set DoubledBridgePoint :=
    insert DoubledBridgePoint.extra (DoubledBridgePoint.original '' D₀)
  refine ⟨D, (hD₀c.image _).insert _, fun s hs hpc ↦ ?_⟩
  have hsub : s ⊆ range DoubledBridgePoint.original := by
    intro x hx
    cases x with
    | original y => exact ⟨y, rfl⟩
    | extra => exact (hs hx (mem_insert _ _)).elim
  have hpre : IsPreconnected (DoubledBridgePoint.original ⁻¹' s) := by
    rw [← doubledBridgePoint_isOpenEmbedding_original.isInducing.isPreconnected_image,
      image_preimage_eq_of_subset hsub]
    exact hpc
  have havoid : DoubledBridgePoint.original ⁻¹' s ⊆ D₀ᶜ := fun y hy hyD₀ ↦
    hs hy (Or.inr ⟨y, hyD₀, rfl⟩)
  have hss : (DoubledBridgePoint.original ⁻¹' s).Subsingleton := hD₀td _ havoid hpre
  intro x hx y hy
  obtain ⟨a, rfl⟩ := hsub hx
  obtain ⟨b, rfl⟩ := hsub hy
  exact congrArg DoubledBridgePoint.original (hss hx hy)

theorem doubledBridgePoint_not_ccc :
    ¬ ∀ S : Set (Set DoubledBridgePoint),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  apply BiconnectedBridgeTree.not_countableChainCondition (B := Unit)
  intro S hS hpd
  let f : Set BPoint → Set DoubledBridgePoint := fun s ↦ DoubledBridgePoint.original '' s
  have hSc : (f '' S).Countable := by
    refine h (f '' S) ?_ ?_
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨doubledBridgePoint_isOpenEmbedding_original.isOpenMap s (hS s hs).1,
        (hS s hs).2.image _⟩
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
      have hst : s ≠ t := fun heq ↦ hne (congrArg f heq)
      exact disjoint_image_of_injective (fun _ _ h ↦ DoubledBridgePoint.original.inj h)
        (hpd hs ht hst)
  have hinj : Function.Injective f :=
    image_injective.mpr (fun _ _ h ↦ DoubledBridgePoint.original.inj h)
  exact (hSc.preimage hinj).mono (subset_preimage_image f S)

theorem doubledBridgePoint_not_lindelofSpace : ¬ LindelofSpace DoubledBridgePoint := by
  intro _
  have hsurj : Function.Surjective DoubledBridgePoint.fold := fun x ↦ ⟨.original x, rfl⟩
  have : LindelofSpace BPoint :=
    isLindelof_univ_iff.mp (by
      simpa [hsurj.range_eq] using
        isLindelof_univ.image DoubledBridgePoint.continuous_fold)
  exact BiconnectedBridgeTree.not_lindelofSpace (B := Unit) this

theorem doubledBridgePoint_not_pseudocompactSpace : ¬ PseudocompactSpace DoubledBridgePoint := by
  intro h
  apply BiconnectedBridgeTree.not_pseudocompactSpace (B := Unit)
  refine ⟨fun f ↦ ?_⟩
  have hbd := h.bddAbove_and_bddBelow_range
    ⟨f ∘ DoubledBridgePoint.fold, f.continuous.comp DoubledBridgePoint.continuous_fold⟩
  have hsurj : Function.Surjective DoubledBridgePoint.fold := fun x ↦ ⟨.original x, rfl⟩
  have hrange : range (f ∘ DoubledBridgePoint.fold) = range f := by
    rw [range_comp, hsurj.range_eq, image_univ]
  simpa only [ContinuousMap.coe_mk, hrange] using hbd

theorem doubledBridgePoint_not_secondCategory :
    ¬ ¬ IsMeagre (univ : Set DoubledBridgePoint) := by
  intro h
  apply h
  have hBmeagre : IsMeagre (univ : Set BPoint) := BiconnectedBridgeTree.isMeagre_univ
  have h1 : IsMeagre (range DoubledBridgePoint.original) := by
    rw [← image_univ]
    exact doubledBridgePoint_isOpenEmbedding_original.isMeagre_image hBmeagre
  have h2 : IsMeagre ({DoubledBridgePoint.extra} : Set DoubledBridgePoint) := by
    refine IsNowhereDense.isMeagre ?_
    change interior (closure {DoubledBridgePoint.extra}) = ∅
    rw [isClosed_singleton.closure_eq]
    by_contra hne
    obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hne
    have hxeq : x = .extra := interior_subset hx
    subst hxeq
    have hopen : IsOpen ({DoubledBridgePoint.extra} : Set DoubledBridgePoint) := by
      have heq : interior ({DoubledBridgePoint.extra} : Set DoubledBridgePoint) = {.extra} :=
        Subset.antisymm interior_subset (singleton_subset_iff.mpr hx)
      rw [← heq]; exact isOpen_interior
    have hBopen : IsOpen ({BiconnectedBridgeTree.base ()} : Set BPoint) := by
      have heq : DoubledBridgePoint.other ⁻¹' {DoubledBridgePoint.extra} =
          {BiconnectedBridgeTree.base ()} := by
        ext y; by_cases hy : y = .base () <;> simp [DoubledBridgePoint.other, hy]
      rw [← heq]; exact hopen.2
    have : BiconnectedSpace BPoint := BridgeProfiles.Point.biconnectedSpace
    have : T2Space BPoint := BridgeProfiles.Point.t2Space
    have hclopen : IsClopen ({BiconnectedBridgeTree.base ()} : Set BPoint) :=
      ⟨isClosed_singleton, hBopen⟩
    have hall := hclopen.eq_univ (singleton_nonempty _)
    have hmem : (BiconnectedBridgeTree.apex 0 : BPoint) ∈
        ({BiconnectedBridgeTree.base ()} : Set BPoint) := by
      rw [hall]; trivial
    exact (show (BiconnectedBridgeTree.apex 0 : BPoint) ≠ .base () from nofun) hmem
  have huniv : (univ : Set DoubledBridgePoint) =
      range DoubledBridgePoint.original ∪ {DoubledBridgePoint.extra} := by
    ext x; cases x <;> simp
  rw [huniv]
  exact h1.union h2

theorem doubledBridgePoint_countablyTightSpace : CountablyTightSpace DoubledBridgePoint := by
  have : CountablyTightSpace Unit := ⟨fun A x hx ↦ ⟨A, Subset.rfl, to_countable A, hx⟩⟩
  have hB : CountablyTightSpace BPoint := BiconnectedBridgeTree.countablyTightSpace
  refine ⟨fun A x hx ↦ ?_⟩
  cases x with
  | original y =>
    have hy : y ∈ closure (DoubledBridgePoint.original ⁻¹' A) := by
      rw [← IsOpenMap.preimage_closure_eq_closure_preimage
        doubledBridgePoint_isOpenEmbedding_original.isOpenMap
        doubledBridgePoint_isOpenEmbedding_original.continuous]
      exact hx
    obtain ⟨C, hCsub, hCcnt, hyC⟩ := hB.out (DoubledBridgePoint.original ⁻¹' A) y hy
    refine ⟨DoubledBridgePoint.original '' C, image_subset_iff.mpr hCsub, hCcnt.image _, ?_⟩
    exact image_closure_subset_closure_image
      doubledBridgePoint_isOpenEmbedding_original.continuous ⟨y, hyC, rfl⟩
  | extra =>
    have hy : BiconnectedBridgeTree.base () ∈ closure (DoubledBridgePoint.other ⁻¹' A) := by
      rw [← doubledBridgePoint_isOpenEmbedding_other.isOpenMap.preimage_closure_eq_closure_preimage
        doubledBridgePoint_isOpenEmbedding_other.continuous]
      simpa only [mem_preimage, DoubledBridgePoint.other, ↓reduceIte] using hx
    obtain ⟨C, hCsub, hCcnt, hyC⟩ := hB.out (DoubledBridgePoint.other ⁻¹' A) (.base ()) hy
    refine ⟨DoubledBridgePoint.other '' C, image_subset_iff.mpr hCsub, hCcnt.image _, ?_⟩
    have hmem := image_closure_subset_closure_image
      doubledBridgePoint_isOpenEmbedding_other.continuous ⟨.base (), hyC, rfl⟩
    simpa only [DoubledBridgePoint.other, ↓reduceIte] using hmem

theorem doubledBridgePoint_not_sequentialSpace : ¬ SequentialSpace DoubledBridgePoint := by
  intro _
  apply BiconnectedBridgeTree.not_sequentialSpace (B := Unit)
  refine ⟨fun s hs ↦ ?_⟩
  have hseq : IsSeqClosed (DoubledBridgePoint.fold ⁻¹' s) := fun u x hu hx ↦
    hs hu ((DoubledBridgePoint.continuous_fold.tendsto x).comp hx)
  have hcl : IsClosed (DoubledBridgePoint.fold ⁻¹' s) := hseq.isClosed
  have heq : DoubledBridgePoint.original ⁻¹' (DoubledBridgePoint.fold ⁻¹' s) = s := rfl
  rw [← heq]
  exact hcl.preimage doubledBridgePoint_isOpenEmbedding_original.continuous

theorem doubledBridgePoint_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace DoubledBridgePoint := by
  intro h
  apply BiconnectedBridgeTree.not_sequentiallyDiscreteSpace (B := Unit)
  refine ⟨fun u x hu ↦ ?_⟩
  have ht := (doubledBridgePoint_isOpenEmbedding_original.continuous.tendsto x).comp hu
  exact (h.eventually_eq_of_tendsto _ _ ht).mono fun n hn ↦ DoubledBridgePoint.original.inj hn

theorem doubledBridgePoint_not_semiregularSpace : ¬ SemiregularSpace DoubledBridgePoint := by
  intro h
  have ho : IsOpen ({DoubledBridgePoint.original (.base ())}ᶜ : Set DoubledBridgePoint) :=
    isClosed_singleton.isOpen_compl
  obtain ⟨V, hVreg, hextraV, hVsub⟩ :=
    h.isTopologicalBasis.isOpen_iff.mp ho .extra (by simp)
  have hVo : IsOpen V := h.isTopologicalBasis.isOpen hVreg
  have hcl : DoubledBridgePoint.original (.base ()) ∈ closure V := by
    rw [mem_closure_iff]
    intro W hW hrootW
    have hU : IsOpen (DoubledBridgePoint.original ⁻¹' W ∩ DoubledBridgePoint.other ⁻¹' V) :=
      hW.1.inter hVo.2
    have hrootU : BiconnectedBridgeTree.base () ∈
        DoubledBridgePoint.original ⁻¹' W ∩ DoubledBridgePoint.other ⁻¹' V :=
      ⟨hrootW, by simpa only [mem_preimage, DoubledBridgePoint.other, ↓reduceIte] using hextraV⟩
    have hne : ∃ y ∈ DoubledBridgePoint.original ⁻¹' W ∩ DoubledBridgePoint.other ⁻¹' V,
        y ≠ BiconnectedBridgeTree.base () := by
      by_contra hall
      push Not at hall
      have heq : DoubledBridgePoint.original ⁻¹' W ∩ DoubledBridgePoint.other ⁻¹' V =
          {BiconnectedBridgeTree.base ()} :=
        Subset.antisymm hall (singleton_subset_iff.mpr hrootU)
      have : BiconnectedSpace BPoint := BridgeProfiles.Point.biconnectedSpace
      have : T2Space BPoint := BridgeProfiles.Point.t2Space
      have hclopen : IsClopen ({BiconnectedBridgeTree.base ()} : Set BPoint) :=
        ⟨isClosed_singleton, heq ▸ hU⟩
      have hall' := hclopen.eq_univ (singleton_nonempty _)
      have hmem : (BiconnectedBridgeTree.apex 0 : BPoint) ∈
          ({BiconnectedBridgeTree.base ()} : Set BPoint) := by
        rw [hall']; trivial
      exact (show (BiconnectedBridgeTree.apex 0 : BPoint) ≠ .base () from nofun) hmem
    obtain ⟨y, ⟨hyW, hyV⟩, hyne⟩ := hne
    refine ⟨DoubledBridgePoint.original y, hyW, ?_⟩
    simpa only [mem_preimage, DoubledBridgePoint.other, hyne, ↓reduceIte] using hyV
  have hWopen : IsOpen (insert (DoubledBridgePoint.original (.base ())) V) := by
    refine ⟨?_, ?_⟩
    · have heq : DoubledBridgePoint.original ⁻¹' insert (DoubledBridgePoint.original (.base ())) V =
          DoubledBridgePoint.original ⁻¹' V ∪ DoubledBridgePoint.other ⁻¹' V := by
        ext y
        by_cases hy : y = .base ()
        · subst hy
          simp only [mem_preimage, mem_insert_iff, true_or, mem_union, DoubledBridgePoint.other,
              ↓reduceIte, hextraV, or_true]
        · simp only [mem_preimage, mem_insert_iff, DoubledBridgePoint.original.injEq, hy, false_or,
            mem_union, DoubledBridgePoint.other, ↓reduceIte, or_self]
      rw [heq]; exact hVo.1.union hVo.2
    · have heq : DoubledBridgePoint.other ⁻¹' insert (DoubledBridgePoint.original (.base ())) V =
          DoubledBridgePoint.other ⁻¹' V := by
        ext y
        by_cases hy : y = .base ()
        · subst hy; simp only [mem_preimage, DoubledBridgePoint.other, ↓reduceIte, mem_insert_iff,
            reduceCtorEq, false_or]
        · simp only [mem_preimage, DoubledBridgePoint.other, hy, ↓reduceIte, mem_insert_iff,
            DoubledBridgePoint.original.injEq, false_or]
      rw [heq]; exact hVo.2
  have hint : DoubledBridgePoint.original (.base ()) ∈ interior (closure V) :=
    interior_maximal (insert_subset_iff.mpr ⟨hcl, subset_closure⟩) hWopen (mem_insert _ _)
  have hreg : interior (closure V) = V := hVreg
  rw [hreg] at hint
  exact hVsub hint rfl

theorem doubledBridgePoint_kcSquare : KCSquare DoubledBridgePoint := by
  rw [kcSquare_iff_compact_subspaces_t2]
  intro K hKc
  have : T2Space BPoint := BridgeProfiles.Point.t2Space
  -- Every compact subset of `BPoint` has `base ()` isolated in it, because its preimage in
  -- `BiconnectedBridge.Space` projects to a compact (hence finite) subset of `UltrafilterNat`.
  have hiso_root : IsOpen (({BiconnectedBridgeTree.base ()} : Set BPoint) ∪
      (DoubledBridgePoint.fold '' K)ᶜ) := by
    have hKcB : IsCompact (DoubledBridgePoint.fold '' K) :=
      hKc.image DoubledBridgePoint.continuous_fold
    have hclB : IsClosed (DoubledBridgePoint.fold '' K) := hKcB.isClosed
    have hce : IsClosedEmbedding (BiconnectedBridgeTree.copy (BiconnectedBridgeTree.base ())) :=
      BiconnectedBridgeTree.isClosedEmbedding_copy_base ()
    have hK0 : IsCompact
        (BiconnectedBridgeTree.copy (.base ()) ⁻¹' (DoubledBridgePoint.fold '' K)) :=
      hce.isCompact_preimage hKcB
    -- Project `K0` to `UltrafilterNat`.
    let proj : BiconnectedBridge.Space → UltrafilterNat := fun x ↦ x.val.2
    have hproj_cont : Continuous proj := continuous_snd.comp continuous_subtypeVal
    have hUcomp : IsCompact (proj '' (BiconnectedBridgeTree.copy (.base ()) ⁻¹'
        (DoubledBridgePoint.fold '' K))) := hK0.image hproj_cont
    -- Any compact subset of `UltrafilterNat` is finite.
    have hUfin : (proj '' (BiconnectedBridgeTree.copy (.base ()) ⁻¹'
        (DoubledBridgePoint.fold '' K))).Finite := by
      by_contra hinf
      let T : Set ℕ := {n | UltrafilterNat.ofNat n ∈ proj ''
          (BiconnectedBridgeTree.copy (.base ()) ⁻¹'
        (DoubledBridgePoint.fold '' K))}
      have hTinf : T.Infinite := by
        intro hTfin
        apply hinf
        refine ((hTfin.image UltrafilterNat.ofNat).insert UltrafilterNat.infty).subset ?_
        rintro (_ | n) hx
        · exact Or.inl rfl
        · exact Or.inr ⟨n, hx, rfl⟩
      -- Split infinite `T` into two disjoint infinite subsets `A` and `T \ A` (using `Nat.nth`).
      let A : Set ℕ := range fun k ↦ Nat.nth (· ∈ T) (2 * k)
      have hAsub : A ⊆ T := by
        rintro _ ⟨k, rfl⟩
        exact Nat.nth_mem_of_infinite hTinf _
      have hAinf : A.Infinite :=
        infinite_range_of_injective fun a b h ↦ by
          have := (Nat.nth_strictMono hTinf).injective h; omega
      have hBinf : (T \ A).Infinite := by
        refine (infinite_range_of_injective (f := fun k ↦ Nat.nth (· ∈ T) (2 * k + 1))
          fun a b h ↦ by have := (Nat.nth_strictMono hTinf).injective h; omega).mono ?_
        rintro _ ⟨k, rfl⟩
        refine ⟨Nat.nth_mem_of_infinite hTinf _, ?_⟩
        rintro ⟨j, hj⟩
        have := (Nat.nth_strictMono hTinf).injective hj
        omega
      -- One of `A` or `T \ A` is not in `freeU`.
      have hex : ∃ E ⊆ T, E.Infinite ∧ Eᶜ ∈ freeU := by
        rcases freeU.mem_or_compl_mem A with hA | hAc
        · refine ⟨T \ A, sdiff_subset, hBinf, Filter.mem_of_superset hA fun n hnA hnd ↦ hnd.2 hnA⟩
        · exact ⟨A, hAsub, hAinf, hAc⟩
      obtain ⟨E, hET, hEinf, hEc⟩ := hex
      let Uinf : Set UltrafilterNat := (UltrafilterNat.ofNat '' E)ᶜ
      have hUinfo : IsOpen Uinf := by
        rw [UltrafilterNat.isOpen_iff]
        intro _
        have heq : UltrafilterNat.ofNat ⁻¹' Uinf = Eᶜ := by
          ext n; simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_image,
              UltrafilterNat.ofNat.injEq, exists_eq_right, Uinf]
        change UltrafilterNat.ofNat ⁻¹' Uinf ∈ freeU
        rw [heq]; exact hEc
      let cov : Option E → Set UltrafilterNat
        | none => Uinf
        | some e => {UltrafilterNat.ofNat e.val}
      have hcovo (i : Option E) : IsOpen (cov i) := by
        cases i with
        | none => exact hUinfo
        | some e =>
          rw [UltrafilterNat.isOpen_iff]
          intro h; exact (UltrafilterNat.ofNat_ne_infty e.val h.symm).elim
      have hcov : proj '' (BiconnectedBridgeTree.copy (.base ()) ⁻¹'
          (DoubledBridgePoint.fold '' K)) ⊆ ⋃ i, cov i := by
        intro x _
        by_cases hx : x ∈ Uinf
        · exact mem_iUnion.mpr ⟨none, hx⟩
        · rw [mem_compl_iff, not_not] at hx
          obtain ⟨n, hnE, rfl⟩ := hx
          exact mem_iUnion.mpr ⟨some ⟨n, hnE⟩, rfl⟩
      obtain ⟨F, hF⟩ := hUcomp.elim_finite_subcover cov hcovo hcov
      apply hEinf
      let g : Option E → Set ℕ
        | none => ∅
        | some e => {e.val}
      have hgfin : ∀ i ∈ (F : Set (Option E)), (g i).Finite := fun i _ ↦ by
        cases i
        · exact finite_empty
        · exact finite_singleton _
      refine (F.finite_toSet.biUnion hgfin).subset fun n hnE ↦ ?_
      have hmem := hF (hET hnE)
      obtain ⟨i, hiF, hni⟩ := mem_iUnion₂.mp hmem
      cases i with
      | none => exact (hni ⟨n, hnE, rfl⟩).elim
      | some e =>
        have heq : n = e.val := UltrafilterNat.ofNat_injective hni
        exact mem_biUnion hiF heq
    rw [BiconnectedBridgeTree.isOpen_iff]
    refine ⟨isOpen_discrete _, fun w ↦ ?_⟩
    by_cases hw : w = BiconnectedBridgeTree.base ()
    · subst hw
      let V : Set BiconnectedBridge.Space :=
        proj ⁻¹' (proj '' (BiconnectedBridgeTree.copy (.base ()) ⁻¹'
          (DoubledBridgePoint.fold '' K)) \ {UltrafilterNat.infty})ᶜ
      have hVo : IsOpen V := by
        have hfinS : (proj '' (BiconnectedBridgeTree.copy (.base ()) ⁻¹'
            (DoubledBridgePoint.fold '' K)) \ {UltrafilterNat.infty}).Finite := hUfin.sdiff
        have hclS : IsClosed (proj '' (BiconnectedBridgeTree.copy (.base ()) ⁻¹'
            (DoubledBridgePoint.fold '' K)) \ {UltrafilterNat.infty}) := hfinS.isClosed
        exact hclS.isOpen_compl.preimage hproj_cont
      have hVsub : V ⊆ BiconnectedBridgeTree.copy (.base ()) ⁻¹'
          ({BiconnectedBridgeTree.base ()} ∪ (DoubledBridgePoint.fold '' K)ᶜ) := by
        intro x hx
        by_cases hneg : x = BiconnectedBridge.neg
        · subst hneg; exact Or.inl (BiconnectedBridgeTree.copy_neg _)
        · right
          intro hKmem
          have hne : proj x ≠ UltrafilterNat.infty := by
            intro hinf
            exact hneg (Subtype.ext (Prod.ext (x.property hinf) hinf))
          exact hx ⟨⟨x, hKmem, rfl⟩, hne⟩
      have heq : BiconnectedBridgeTree.copy (.base ()) ⁻¹'
          ({BiconnectedBridgeTree.base ()} ∪ (DoubledBridgePoint.fold '' K)ᶜ) =
          V ∪ (BiconnectedBridgeTree.copy (.base ()) ⁻¹' (DoubledBridgePoint.fold '' K))ᶜ := by
        refine Subset.antisymm (fun x hx ↦ ?_) (union_subset hVsub fun x hx ↦ Or.inr hx)
        rcases hx with hbase | hcompl
        · have hneg : x = BiconnectedBridge.neg :=
            BiconnectedBridgeTree.injective_copy_base ()
              (hbase.trans (BiconnectedBridgeTree.copy_neg _).symm)
          left
          subst hneg
          intro hbad; exact hbad.2 rfl
        · exact Or.inr hcompl
      rw [heq]
      exact hVo.union (hclB.preimage (BiconnectedBridgeTree.continuous_copy _)).isOpen_compl
    · have hdisj : BiconnectedBridgeTree.copy w ⁻¹' ({BiconnectedBridgeTree.base ()} ∪
          (DoubledBridgePoint.fold '' K)ᶜ) =
          (BiconnectedBridgeTree.copy w ⁻¹' (DoubledBridgePoint.fold '' K))ᶜ := by
        ext x
        simp only [mem_preimage, mem_union, mem_singleton_iff, mem_compl_iff, or_iff_right_iff_imp]
        intro hx
        rcases BiconnectedBridgeTree.bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨u, rfl⟩
        · rw [BiconnectedBridgeTree.copy_neg] at hx; exact (hw hx).elim
        · rw [BiconnectedBridgeTree.copy_topPt] at hx; cases hx
        · rw [BiconnectedBridgeTree.copy_ord] at hx; cases hx
      rw [hdisj]
      exact (hclB.preimage (BiconnectedBridgeTree.continuous_copy w)).isOpen_compl
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hfold : DoubledBridgePoint.fold x.val ≠ DoubledBridgePoint.fold y.val
  · obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hfold
    exact ⟨_, _, (hUo.preimage DoubledBridgePoint.continuous_fold).preimage continuous_subtypeVal,
      (hVo.preimage DoubledBridgePoint.continuous_fold).preimage continuous_subtypeVal,
      hxU, hyV, hUV.preimage _⟩
  · push Not at hfold
    -- `x.val` and `y.val` are `{original (base ()), extra}` in some order!
    let U0 : Set DoubledBridgePoint :=
      DoubledBridgePoint.original ''
        ({BiconnectedBridgeTree.base ()} ∪ (DoubledBridgePoint.fold '' K)ᶜ)
    let V0 : Set DoubledBridgePoint :=
      DoubledBridgePoint.other ''
        ({BiconnectedBridgeTree.base ()} ∪ (DoubledBridgePoint.fold '' K)ᶜ)
    have hU0o : IsOpen U0 := doubledBridgePoint_isOpenEmbedding_original.isOpenMap _ hiso_root
    have hV0o : IsOpen V0 := doubledBridgePoint_isOpenEmbedding_other.isOpenMap _ hiso_root
    have hdisjK : Disjoint ((Subtype.val : K → DoubledBridgePoint) ⁻¹' U0)
        ((Subtype.val : K → DoubledBridgePoint) ⁻¹' V0) := by
      refine disjoint_left.mpr fun z hzU hzV ↦ ?_
      obtain ⟨a, ha, hza⟩ := hzU
      obtain ⟨b, hb, hzb⟩ := hzV
      rcases ha with rfl | hac
      · rcases hb with rfl | hbc
        · rw [← hza] at hzb; simp only [DoubledBridgePoint.other, ↓reduceIte, reduceCtorEq] at hzb
        · exact hbc ⟨z.val, z.property, hzb ▸ (by
            by_cases h : b = .base () <;>
              simp [DoubledBridgePoint.other, DoubledBridgePoint.fold, h])⟩
      · exact hac ⟨z.val, z.property, hza ▸ rfl⟩
    cases hx : x.val with
    | original a =>
      cases hy : y.val with
      | original b =>
        rw [hx, hy] at hfold
        exact (hxy (Subtype.ext (by
          rw [hx, hy]; exact congrArg DoubledBridgePoint.original hfold))).elim
      | extra =>
        rw [hx, hy] at hfold
        have ha : a = BiconnectedBridgeTree.base () := hfold
        refine ⟨_, _, hU0o.preimage continuous_subtypeVal, hV0o.preimage continuous_subtypeVal,
          ?_, ?_, hdisjK⟩
        · exact ⟨.base (), Or.inl rfl, by rw [hx, ha]⟩
        · exact ⟨.base (), Or.inl rfl, by simp only [DoubledBridgePoint.other, ↓reduceIte, hy]⟩
    | extra =>
      cases hy : y.val with
      | original b =>
        rw [hx, hy] at hfold
        have hb : b = BiconnectedBridgeTree.base () := hfold.symm
        refine ⟨_, _, hV0o.preimage continuous_subtypeVal, hU0o.preimage continuous_subtypeVal,
          ?_, ?_, hdisjK.symm⟩
        · exact ⟨.base (), Or.inl rfl, by simp only [DoubledBridgePoint.other, ↓reduceIte, hx]⟩
        · exact ⟨.base (), Or.inl rfl, by rw [hy, hb]⟩
      | extra =>
        exact (hxy (Subtype.ext (by rw [hx, hy]))).elim

theorem doubledBridgePoint_not_weaklyLocallyCompactSpace :
    ¬ WeaklyLocallyCompactSpace DoubledBridgePoint := by
  intro _
  have : WeaklyLocallyCompactSpace BPoint := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨K, hKc, hKmem⟩ := exists_compact_mem_nhds (DoubledBridgePoint.original x)
    obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.mp hKmem
    refine ⟨DoubledBridgePoint.fold '' K, hKc.image DoubledBridgePoint.continuous_fold, ?_⟩
    refine mem_nhds_iff.mpr ⟨DoubledBridgePoint.original ⁻¹' U, ?_, hUo.1, hxU⟩
    intro y hy
    exact ⟨DoubledBridgePoint.original y, hUK hy, rfl⟩
  have : T2Space BPoint := BridgeProfiles.Point.t2Space
  have : RegularSpace BPoint := BiconnectedBridgeTree.regularSpace
  have : BaireSpace BPoint := BaireSpace.of_t2Space_locallyCompactSpace
  exact not_isMeagre_univ_of_baireSpace (X := BPoint) BiconnectedBridgeTree.isMeagre_univ

theorem doubledBridgePoint_not_locallyRelativelyCompactSpace :
    ¬ LocallyRelativelyCompactSpace DoubledBridgePoint := by
  intro h
  apply doubledBridgePoint_not_weaklyLocallyCompactSpace
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hUo, hxU, hKc⟩ := h.exists_isOpen_isCompact_closure x
  exact ⟨closure U, hKc, mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩

end DoubledBridgePoint

/-! ## 8. `CorkscrewDispersionTreeTwoLimitRudin` (`S1ClusterCT1NonT2NonCM`) -/

section CorkscrewDispersionTreeTwoLimitRudin

private theorem cdt_isClosedEmbedding_twoLimit :
    IsClosedEmbedding (CorkscrewDispersionTree.base ∘
      (Sum.inl : TwoLimitSequence → TwoLimitSequence ⊕ RudinDowker.Space)) :=
  CorkscrewDispersionTree.isClosedEmbedding_base.comp IsClosedEmbedding.inl

private theorem cdt_isClosedEmbedding_rudin :
    IsClosedEmbedding (CorkscrewDispersionTree.base ∘
      (Sum.inr : RudinDowker.Space → TwoLimitSequence ⊕ RudinDowker.Space)) :=
  CorkscrewDispersionTree.isClosedEmbedding_base.comp IsClosedEmbedding.inr

theorem cdtTwoLimitRudin_not_cardinality_lt_continuum :
    ¬ (#S1ClusterCT1NonT2NonCM < 𝔠) := by
  have hinj : Function.Injective (CorkscrewDispersionTree.base ∘
      (Sum.inr : RudinDowker.Space → TwoLimitSequence ⊕ RudinDowker.Space)) :=
    cdt_isClosedEmbedding_rudin.injective
  have hle : #RudinDowker.Space ≤ #S1ClusterCT1NonT2NonCM := Cardinal.mk_le_of_injective hinj
  exact not_lt_of_ge (RudinDowker.continuum_le_cardinal.trans hle)

theorem cdtTwoLimitRudin_not_uniqueSequentialLimitsSpace :
    ¬ UniqueSequentialLimitsSpace S1ClusterCT1NonT2NonCM := by
  intro h
  have ht (b : Bool) : Tendsto (fun n ↦ (CorkscrewDispersionTree.base (.inl (.nat n)) :
      S1ClusterCT1NonT2NonCM)) atTop (𝓝 (CorkscrewDispersionTree.base (.inl (.lim b)))) :=
    (cdt_isClosedEmbedding_twoLimit.continuous.tendsto (.lim b)).comp
      (TwoLimitSequence.tendsto_nat b)
  have heq := h.eq_of_tendsto (ht true) (ht false)
  have htf := cdt_isClosedEmbedding_twoLimit.injective heq
  cases htf

theorem cdtTwoLimitRudin_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace S1ClusterCT1NonT2NonCM := by
  intro h
  have ht : Tendsto (fun n ↦ (CorkscrewDispersionTree.base (.inl (.nat n)) :
      S1ClusterCT1NonT2NonCM)) atTop (𝓝 (CorkscrewDispersionTree.base (.inl (.lim true)))) :=
    (cdt_isClosedEmbedding_twoLimit.continuous.tendsto (.lim true)).comp
      (TwoLimitSequence.tendsto_nat true)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (h.eventually_eq_of_tendsto _ _ ht)
  have h1 := cdt_isClosedEmbedding_twoLimit.injective (hN N le_rfl)
  cases h1

theorem cdtTwoLimitRudin_not_coherentSpace :
    ¬ CoherentSpace S1ClusterCT1NonT2NonCM := by
  intro h
  have : T1Space S1ClusterCT1NonT2NonCM := S1ClusterCT1NonT2NonCM.t1Space
  have hsat (s : Set S1ClusterCT1NonT2NonCM) : IsSaturated s :=
    isSaturated_iff_forall_specLE.mpr fun _ ha _ hab ↦
      (specializes_iff_eq.mp (specLE_iff_specializes.mp hab)) ▸ ha
  let f : ℕ → S1ClusterCT1NonT2NonCM := fun n ↦ CorkscrewDispersionTree.base (.inl (.nat n))
  have ht (b : Bool) : Tendsto f atTop (𝓝 (CorkscrewDispersionTree.base (.inl (.lim b)))) :=
    (cdt_isClosedEmbedding_twoLimit.continuous.tendsto (.lim b)).comp
      (TwoLimitSequence.tendsto_nat b)
  have hc := h.isCompact_inter _ _ (ht true).isCompact_insert_range (hsat _)
    (ht false).isCompact_insert_range (hsat _)
  have hinter : insert (CorkscrewDispersionTree.base (.inl (.lim true))) (range f) ∩
      insert (CorkscrewDispersionTree.base (.inl (.lim false))) (range f) = range f := by
    ext x
    simp only [mem_inter_iff, mem_insert_iff, mem_range, f]
    constructor
    · rintro ⟨rfl | ⟨n, rfl⟩, h2⟩
      · rcases h2 with h2 | ⟨m, hm⟩
        · cases cdt_isClosedEmbedding_twoLimit.injective h2
        · cases cdt_isClosedEmbedding_twoLimit.injective hm
      · exact ⟨n, rfl⟩
    · rintro ⟨n, rfl⟩
      exact ⟨Or.inr ⟨n, rfl⟩, Or.inr ⟨n, rfl⟩⟩
  rw [hinter] at hc
  have hcomp : IsCompact (range TwoLimitSequence.nat) := by
    have heq :
        (CorkscrewDispersionTree.base ∘ Sum.inl) '' range TwoLimitSequence.nat = range f := by
      ext z; simp only [Function.comp_apply, mem_image, mem_range, exists_exists_eq_and, f]
    rw [← heq] at hc
    exact cdt_isClosedEmbedding_twoLimit.isEmbedding.isCompact_iff.mpr hc
  have hdisc : IsDiscrete (range TwoLimitSequence.nat) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨n, rfl⟩
    refine ⟨{TwoLimitSequence.nat n}, TwoLimitSequence.isOpen_singleton_nat n, ?_⟩
    ext x; simp only [singleton_subset_iff, mem_range, TwoLimitSequence.nat.injEq, exists_eq,
        inf_of_le_left, mem_singleton_iff]
  exact (infinite_range_of_injective fun _ _ h' ↦ by cases h'; rfl) (hcomp.finite hdisc)

theorem cdtTwoLimitRudin_not_lindelofSpace :
    ¬ LindelofSpace S1ClusterCT1NonT2NonCM := by
  intro _
  have : LindelofSpace RudinDowker.Space := by
    rw [← isLindelof_univ_iff]
    have hcl : IsClosed (range (CorkscrewDispersionTree.base ∘
        (Sum.inr : RudinDowker.Space → TwoLimitSequence ⊕ RudinDowker.Space))) :=
      cdt_isClosedEmbedding_rudin.isClosed_range
    have hl : IsLindelof (range (CorkscrewDispersionTree.base ∘
        (Sum.inr : RudinDowker.Space → TwoLimitSequence ⊕ RudinDowker.Space))) :=
      hcl.isLindelof
    rw [← image_univ] at hl
    exact cdt_isClosedEmbedding_rudin.isInducing.isLindelof_iff.mpr hl
  have : ParacompactSpace RudinDowker.Space := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact RudinDowker.not_countablyParacompactSpace inferInstance

theorem cdtTwoLimitRudin_not_countablyTightSpace :
    ¬ CountablyTightSpace S1ClusterCT1NonT2NonCM := by
  intro h
  have hR : CountablyTightSpace RudinDowker.Space := ⟨fun A x hx ↦ by
    have hx' : (CorkscrewDispersionTree.base (.inr x) : S1ClusterCT1NonT2NonCM) ∈
        closure ((CorkscrewDispersionTree.base ∘ Sum.inr) '' A) :=
      image_closure_subset_closure_image cdt_isClosedEmbedding_rudin.continuous ⟨x, hx, rfl⟩
    obtain ⟨C, hCsub, hCcnt, hxC⟩ := h.out _ _ hx'
    refine ⟨(CorkscrewDispersionTree.base ∘ Sum.inr) ⁻¹' C, ?_,
      hCcnt.preimage cdt_isClosedEmbedding_rudin.injective, ?_⟩
    · intro a ha
      obtain ⟨b, hb, hab⟩ := hCsub ha
      exact cdt_isClosedEmbedding_rudin.injective hab ▸ hb
    · have hcl : IsClosed ((CorkscrewDispersionTree.base ∘ Sum.inr) ''
          closure ((CorkscrewDispersionTree.base ∘ Sum.inr) ⁻¹' C)) :=
        cdt_isClosedEmbedding_rudin.isClosedMap _ isClosed_closure
      have hsubC : C ⊆ (CorkscrewDispersionTree.base ∘ Sum.inr) ''
          closure ((CorkscrewDispersionTree.base ∘ Sum.inr) ⁻¹' C) := fun y hy ↦ by
        obtain ⟨a, -, rfl⟩ := hCsub hy
        exact ⟨a, subset_closure hy, rfl⟩
      obtain ⟨a, ha, hax⟩ := closure_minimal hsubC hcl hxC
      exact cdt_isClosedEmbedding_rudin.injective hax ▸ ha⟩
  have hnd : ¬ DiscreteTopology RudinDowker.Space := fun _ ↦
    RudinDowker.not_scatteredSpace inferInstance
  have hex : ∃ x : RudinDowker.Space, ¬ IsOpen ({x} : Set RudinDowker.Space) := by
    by_contra hall
    push Not at hall
    exact hnd (discreteTopology_iff_isOpen_singleton.mpr hall)
  obtain ⟨x, hxno⟩ := hex
  have hxcl : x ∈ closure ({x}ᶜ : Set RudinDowker.Space) := by
    rw [mem_closure_iff]
    intro U hUo hxU
    by_contra hdisj
    apply hxno
    have heq : U = {x} := Subset.antisymm (fun y hy ↦ by_contra fun hne ↦ hdisj ⟨y, hy, hne⟩)
      (singleton_subset_iff.mpr hxU)
    rwa [← heq]
  obtain ⟨C, hCsub, hCcnt, hxC⟩ := hR.out ({x}ᶜ) x hxcl
  have hCclosed : IsClosed C := PSpace.isClosed_of_countable hCcnt
  rw [hCclosed.closure_eq] at hxC
  exact hCsub hxC rfl

theorem cdtTwoLimitRudin_not_weaklyLocallyCompactSpace :
    ¬ WeaklyLocallyCompactSpace S1ClusterCT1NonT2NonCM := by
  intro _
  have hR : WeaklyLocallyCompactSpace RudinDowker.Space :=
    cdt_isClosedEmbedding_rudin.weaklyLocallyCompactSpace
  have hnd : ¬ DiscreteTopology RudinDowker.Space := fun _ ↦
    RudinDowker.not_scatteredSpace inferInstance
  apply hnd
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨K, hKc, hKmem⟩ := exists_compact_mem_nhds x
  have hKfin : K.Finite := by
    by_contra hKinf
    obtain ⟨C, hCK, hCcnt, hCinf⟩ := (Set.not_finite.mp hKinf).exists_subset_countable_infinite
    have hCcl : IsClosed C := PSpace.isClosed_of_countable hCcnt
    have hCcomp : IsCompact C := hKc.of_isClosed_subset hCcl hCK
    have hCdisc : IsDiscrete C := by
      rw [isDiscrete_iff_forall_mem_exists_isOpen]
      intro y hyC
      have hdiff : IsClosed (C \ {y}) := PSpace.isClosed_of_countable (hCcnt.mono sdiff_subset)
      refine ⟨(C \ {y})ᶜ, hdiff.isOpen_compl, ?_⟩
      ext z
      simp only [mem_inter_iff, mem_compl_iff, Set.mem_sdiff, mem_singleton_iff]
      constructor
      · rintro ⟨h, hzC⟩; by_contra hne; exact h ⟨hzC, hne⟩
      · rintro rfl; exact ⟨fun h ↦ h.2 rfl, hyC⟩
    exact hCinf (hCcomp.finite hCdisc)
  obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.mp hKmem
  have hUfin : (U \ {x}).Finite := (hKfin.subset hUK).sdiff
  have heq : ({x} : Set RudinDowker.Space) = U \ (U \ {x}) := by
    ext y; by_cases hy : y = x <;> simp [hy, hxU]
  rw [heq]
  exact hUo.sdiff hUfin.isClosed

theorem cdtTwoLimitRudin_not_locallyRelativelyCompactSpace :
    ¬ LocallyRelativelyCompactSpace S1ClusterCT1NonT2NonCM := by
  intro h
  apply cdtTwoLimitRudin_not_weaklyLocallyCompactSpace
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hUo, hxU, hKc⟩ := h.exists_isOpen_isCompact_closure x
  exact ⟨closure U, hKc, mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩

private def cdtNodeRoot {B : Type} : CorkscrewDispersionTree.Node B → B
  | .base b => b
  | .child w _ _ => cdtNodeRoot w

theorem cdtTwoLimitRudin_not_ccc :
    ¬ ∀ S : Set (Set S1ClusterCT1NonT2NonCM),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let B0 := TwoLimitSequence ⊕ RudinDowker.Space
  let U (r : RudinDowker.Space) : Set S1ClusterCT1NonT2NonCM :=
    {z | ∃ w : CorkscrewDispersionTree.Node B0,
      z = .node w ∧ w ≠ .base (Sum.inr r : B0) ∧ cdtNodeRoot w = (Sum.inr r : B0)}
  have hUo (r : RudinDowker.Space) : IsOpen (U r) := by
    rw [CorkscrewDispersionTree.isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have heq : CorkscrewDispersionTree.base ⁻¹' U r = ∅ := by
        ext b
        simp only [mem_preimage, mem_empty_iff_false, iff_false, U, CorkscrewDispersionTree.base]
        rintro ⟨w, h1, hne, hroot⟩
        cases h1
        change b = Sum.inr r at hroot
        subst hroot
        exact hne rfl
      rw [heq]; exact isOpen_empty
    · by_cases hw : w = .base (Sum.inr r : B0)
      · subst hw
        have heq : CorkscrewDispersionTree.copy (.base (Sum.inr r : B0)) ⁻¹' U r =
            ({DoubleJones.Space.neg, DoubleJones.Space.pos} :
              Set CorkscrewDispersionTree.Cork)ᶜ := by
          ext x
          cases x with
          | neg =>
            simp only [mem_preimage, mem_compl_iff, mem_insert_iff, mem_singleton_iff, true_or,
              not_true_eq_false, iff_false, U, CorkscrewDispersionTree.copy]
            rintro ⟨w', h1, hne, _⟩
            cases h1; exact hne rfl
          | pos =>
            simp only [mem_preimage, mem_compl_iff, mem_insert_iff, mem_singleton_iff, or_true,
              not_true_eq_false, iff_false, U, CorkscrewDispersionTree.copy]
            rintro ⟨_, h1, _, _⟩; cases h1
          | point k y =>
            simp only [mem_preimage, mem_compl_iff, mem_insert_iff, mem_singleton_iff,
              U, CorkscrewDispersionTree.copy]
            constructor
            · rintro _ (h' | h') <;> cases h'
            · intro _; exact ⟨.child (.base (Sum.inr r : B0)) k y, rfl, (fun h' ↦ by cases h'), rfl⟩
        rw [heq]
        exact ((finite_singleton _).insert _).isClosed.isOpen_compl
      · by_cases hr : cdtNodeRoot w = Sum.inr r
        · have heq : CorkscrewDispersionTree.copy w ⁻¹' U r =
              ({DoubleJones.Space.pos} : Set CorkscrewDispersionTree.Cork)ᶜ := by
            ext x
            cases x with
            | neg =>
              simp only [mem_preimage, mem_compl_iff, mem_singleton_iff,
                U, CorkscrewDispersionTree.copy]
              exact ⟨(fun _ h' ↦ by cases h'), fun _ ↦ ⟨w, rfl, hw, hr⟩⟩
            | pos =>
              simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, not_true_eq_false,
                iff_false, U, CorkscrewDispersionTree.copy]
              rintro ⟨_, h1, _, _⟩; cases h1
            | point k y =>
              simp only [mem_preimage, mem_compl_iff, mem_singleton_iff,
                U, CorkscrewDispersionTree.copy]
              exact ⟨(fun _ h' ↦ by cases h'),
                fun _ ↦ ⟨.child w k y, rfl, (fun h' ↦ by cases h'), hr⟩⟩
          rw [heq]
          exact isClosed_singleton.isOpen_compl
        · have heq : CorkscrewDispersionTree.copy w ⁻¹' U r = ∅ := by
            ext x
            cases x with
            | neg =>
              simp only [mem_preimage, mem_empty_iff_false, iff_false, U,
                CorkscrewDispersionTree.copy]
              rintro ⟨w', h1, _, hroot⟩; cases h1; exact hr hroot
            | pos =>
              simp only [mem_preimage, mem_empty_iff_false, iff_false, U,
                CorkscrewDispersionTree.copy]
              rintro ⟨_, h1, _, _⟩; cases h1
            | point k y =>
              simp only [mem_preimage, mem_empty_iff_false, iff_false, U,
                CorkscrewDispersionTree.copy]
              rintro ⟨w', h1, _, hroot⟩; cases h1; exact hr hroot
          rw [heq]; exact isOpen_empty
  let y0 : DeletedTychonoffPlank := Classical.arbitrary DeletedTychonoffPlank
  have hUne (r : RudinDowker.Space) : (U r).Nonempty :=
    ⟨.node (.child (.base (Sum.inr r : B0)) 0 y0),
      .child (.base (Sum.inr r : B0)) 0 y0, rfl, (fun h' ↦ by cases h'), rfl⟩
  let S : Set (Set S1ClusterCT1NonT2NonCM) := range U
  have hSc : S.Countable := by
    refine h S ?_ ?_
    · rintro _ ⟨r, rfl⟩; exact ⟨hUo r, hUne r⟩
    · rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
      refine disjoint_left.mpr fun z hzr hzs ↦ ?_
      obtain ⟨w1, rfl, _, hr1⟩ := hzr
      obtain ⟨w2, h2, _, hr2⟩ := hzs
      cases h2
      have : (Sum.inr r : B0) = Sum.inr s := hr1.symm.trans hr2
      exact hne (congrArg U (Sum.inr_injective this))
  have hinj : Function.Injective U := fun r s hrs ↦ by
    obtain ⟨z, w1, rfl, hne1, hr1⟩ := hUne r
    have hmem : CorkscrewDispersionTree.node w1 ∈ U s := hrs ▸ ⟨w1, rfl, hne1, hr1⟩
    obtain ⟨w2, h2, _, hr2⟩ := hmem
    cases h2
    exact Sum.inr_injective (hr1.symm.trans hr2)
  have hcnt : (univ : Set RudinDowker.Space).Countable :=
    (hSc.preimage hinj).mono fun r _ ↦ (⟨r, rfl⟩ : U r ∈ S)
  have hle : #RudinDowker.Space ≤ ℵ₀ := by
    have : Countable RudinDowker.Space := countable_univ_iff.mp hcnt
    exact Cardinal.mk_le_aleph0
  exact Cardinal.aleph0_lt_continuum.not_ge (RudinDowker.continuum_le_cardinal.trans hle)

end CorkscrewDispersionTreeTwoLimitRudin

/-! ## 9. `IrregularLatticeBernsteinSpace` -/

section IrregularLatticeBernsteinSpace

theorem irregularLatticeBernstein_cardinality_c : #IrregularLatticeBernsteinSpace = 𝔠 := by
  have hB : #CompleteBernsteinSpace.OpenB = 𝔠 := by
    apply le_antisymm
    · have hle : #CompleteBernsteinSpace.OpenB ≤ #(ℝ × ℝ) :=
        Cardinal.mk_le_of_injective (Subtype.val_injective.comp Subtype.val_injective)
      simpa [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
        using hle
    · let f : {x : ℝ // 2 ≤ x} → CompleteBernsteinSpace.OpenB := fun x ↦
        ⟨⟨(BernsteinPlane.meets (BernsteinPlane.vertical x.val)).choose,
          (BernsteinPlane.meets (BernsteinPlane.vertical x.val)).choose_spec.2⟩,
          fun h ↦ by
            have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
            rw [(BernsteinPlane.meets (BernsteinPlane.vertical x.val)).choose_spec.1,
              CompleteBernsteinSpace.p₀_fst] at h1
            linarith [x.property],
          fun h ↦ by
            have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
            rw [(BernsteinPlane.meets (BernsteinPlane.vertical x.val)).choose_spec.1,
              CompleteBernsteinSpace.p₁_fst] at h1
            linarith [x.property]⟩
      have hf : Function.Injective f := fun a b hab ↦ by
        have h1 := congrArg (fun z : CompleteBernsteinSpace.OpenB ↦ z.val.val.1) hab
        rw [(BernsteinPlane.meets (BernsteinPlane.vertical a.val)).choose_spec.1,
          (BernsteinPlane.meets (BernsteinPlane.vertical b.val)).choose_spec.1] at h1
        exact Subtype.ext h1
      have hcard : #{x : ℝ // 2 ≤ x} = 𝔠 := by
        apply le_antisymm
        · exact (Cardinal.mk_le_of_injective Subtype.val_injective).trans
            (le_of_eq Cardinal.mk_real)
        · let g : ℝ → {x : ℝ // 2 ≤ x} := fun t ↦ ⟨2 + Real.exp t, by linarith [Real.exp_pos t]⟩
          have hg : Function.Injective g := fun a b hab ↦ by
            have h1 : 2 + Real.exp a = 2 + Real.exp b := congrArg Subtype.val hab
            exact Real.exp_injective (by linarith)
          simpa only [ge_iff_le, Cardinal.mk_real] using Cardinal.mk_le_of_injective hg
      rw [← hcard]
      exact Cardinal.mk_le_of_injective hf
  apply le_antisymm
  · let f : IrregularLatticeBernsteinSpace →
        IrregularLattice ⊕ (CompleteBernsteinSpace.Edge IrregularLattice ×
          CompleteBernsteinSpace.OpenB)
      | .vertex x => .inl x
      | .edgePt e s => .inr (e, s)
    have hf : Function.Injective f := by
      intro a b h
      cases a <;> cases b
      · injection h with h1; rw [h1]
      · cases h
      · cases h
      · injection h with h1; exact congrArg Sum.inr h1
    have hle := Cardinal.mk_le_of_injective hf
    have h1 : #IrregularLattice ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have h2 : #(CompleteBernsteinSpace.Edge IrregularLattice) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_prod, Cardinal.lift_id,
      Cardinal.lift_id, hB] at hle
    have hprod : #(CompleteBernsteinSpace.Edge IrregularLattice) * 𝔠 ≤ 𝔠 :=
      Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum
        (h2.trans Cardinal.aleph0_le_continuum) le_rfl
    exact hle.trans (Cardinal.add_le_of_le Cardinal.aleph0_le_continuum
      (h1.trans Cardinal.aleph0_le_continuum) hprod)
  · let e0 : CompleteBernsteinSpace.Edge IrregularLattice :=
      ⟨(IrregularLattice.corner, IrregularLattice.base 0), fun h ↦ by cases h⟩
    rw [← hB]
    exact Cardinal.mk_le_of_injective (CompleteBernsteinSpace.isOpenEmbedding_edgePt e0).injective

theorem irregularLatticeBernstein_separableSpace :
    SeparableSpace IrregularLatticeBernsteinSpace := by
  have : SecondCountableTopology CompleteBernsteinSpace.OpenB := inferInstance
  have : SeparableSpace CompleteBernsteinSpace.OpenB := inferInstance
  choose D hDcnt hDdense using fun _ : CompleteBernsteinSpace.Edge IrregularLattice ↦
    exists_countable_dense CompleteBernsteinSpace.OpenB
  let S : Set IrregularLatticeBernsteinSpace := range CompleteBernsteinSpace.vertex ∪
    ⋃ e : CompleteBernsteinSpace.Edge IrregularLattice, CompleteBernsteinSpace.edgePt e '' D e
  refine ⟨⟨S, (countable_range _).union (countable_iUnion fun e ↦ (hDcnt e).image _), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro W hWo ⟨z, hzW⟩
  cases z with
  | inl x =>
    exact ⟨.vertex x, hzW, Or.inl (mem_range_self x)⟩
  | inr es =>
    rcases es with ⟨e, s⟩
    have hpre : IsOpen (CompleteBernsteinSpace.edgePt e ⁻¹' W) := hWo.2.1 e
    obtain ⟨t, htW, htD⟩ := (hDdense e).inter_open_nonempty _ hpre ⟨s, hzW⟩
    exact ⟨.edgePt e t, htW, Or.inr (mem_iUnion.mpr ⟨e, t, htD, rfl⟩)⟩

theorem irregularLatticeBernstein_lindelofSpace :
    LindelofSpace IrregularLatticeBernsteinSpace := by
  rw [← isLindelof_univ_iff]
  have huniv : (univ : Set IrregularLatticeBernsteinSpace) = range CompleteBernsteinSpace.vertex ∪
      ⋃ e : CompleteBernsteinSpace.Edge IrregularLattice,
        range (CompleteBernsteinSpace.edgePt e) := by
    ext z
    cases z with
    | inl x => exact ⟨fun _ ↦ Or.inl (mem_range_self x), fun _ ↦ trivial⟩
    | inr es => exact ⟨fun _ ↦ Or.inr (mem_iUnion.mpr ⟨es.1, es.2, rfl⟩), fun _ ↦ trivial⟩
  rw [huniv]
  refine (countable_range _).isLindelof.union (isLindelof_iUnion fun e ↦ ?_)
  have : SecondCountableTopology CompleteBernsteinSpace.OpenB := inferInstance
  have : LindelofSpace CompleteBernsteinSpace.OpenB := inferInstance
  rw [← image_univ]
  exact isLindelof_univ.image (CompleteBernsteinSpace.continuous_edgePt e)

theorem irregularLatticeBernstein_sequentialSpace :
    SequentialSpace IrregularLatticeBernsteinSpace := by
  refine ⟨fun F hFseq ↦ ?_⟩
  rw [← isOpen_compl_iff, CompleteBernsteinSpace.isOpen_iff]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [preimage_compl, isOpen_compl_iff, ← isSeqClosed_iff_isClosed]
    intro u x hu hx
    exact hFseq hu ((CompleteBernsteinSpace.continuous_vertex.tendsto x).comp hx)
  · intro e
    rw [preimage_compl, isOpen_compl_iff, ← isSeqClosed_iff_isClosed]
    intro u s hu hs
    exact hFseq hu (((CompleteBernsteinSpace.continuous_edgePt e).tendsto s).comp hs)
  · intro x hx y hxy
    constructor
    · by_contra hno
      push Not at hno
      have hstep (n : ℕ) : ∃ s : CompleteBernsteinSpace.OpenB,
          dist s.val CompleteBernsteinSpace.p₀ < 1 / (n + 1 : ℝ) ∧
          CompleteBernsteinSpace.edgePt ⟨(x, y), hxy⟩ s ∈ F := by
        obtain ⟨s, hs1, hs2⟩ := hno (1 / (n + 1 : ℝ)) (by positivity)
        exact ⟨s, hs1, not_not.mp hs2⟩
      choose s hs1 hs2 using hstep
      have htend : Tendsto (fun n ↦ CompleteBernsteinSpace.edgePt ⟨(x, y), hxy⟩ (s n))
          atTop (𝓝 (.vertex x)) := by
        rw [tendsto_nhds]
        intro W hWo hxW
        obtain ⟨⟨ε, hεpos, hout⟩, _⟩ := hWo.2.2.1 x hxW y hxy
        obtain ⟨N, hN⟩ := exists_nat_one_div_lt hεpos
        exact eventually_atTop.mpr ⟨N, fun n hn ↦ hout (s n) ((hs1 n).trans_le
          ((one_div_le_one_div (by positivity) (by positivity)).mpr
            (by exact_mod_cast Nat.add_le_add_right hn 1) |>.trans hN.le))⟩
      exact hx (hFseq hs2 htend)
    · by_contra hno
      push Not at hno
      have hstep (n : ℕ) : ∃ s : CompleteBernsteinSpace.OpenB,
          dist s.val CompleteBernsteinSpace.p₁ < 1 / (n + 1 : ℝ) ∧
          CompleteBernsteinSpace.edgePt ⟨(y, x), hxy.symm⟩ s ∈ F := by
        obtain ⟨s, hs1, hs2⟩ := hno (1 / (n + 1 : ℝ)) (by positivity)
        exact ⟨s, hs1, not_not.mp hs2⟩
      choose s hs1 hs2 using hstep
      have htend : Tendsto (fun n ↦ CompleteBernsteinSpace.edgePt ⟨(y, x), hxy.symm⟩ (s n))
          atTop (𝓝 (.vertex x)) := by
        rw [tendsto_nhds]
        intro W hWo hxW
        obtain ⟨_, ⟨ε, hεpos, hin⟩⟩ := hWo.2.2.1 x hxW y hxy
        obtain ⟨N, hN⟩ := exists_nat_one_div_lt hεpos
        exact eventually_atTop.mpr ⟨N, fun n hn ↦ hin (s n) ((hs1 n).trans_le
          ((one_div_le_one_div (by positivity) (by positivity)).mpr
            (by exact_mod_cast Nat.add_le_add_right hn 1) |>.trans hN.le))⟩
      exact hx (hFseq hs2 htend)
  · intro x hx
    have hVopen : IsOpen (CompleteBernsteinSpace.vertex ⁻¹' Fᶜ) := by
      rw [preimage_compl, isOpen_compl_iff, ← isSeqClosed_iff_isClosed]
      intro u y hu hy
      exact hFseq hu ((CompleteBernsteinSpace.continuous_vertex.tendsto y).comp hy)
    obtain ⟨B, hB⟩ := exists_antitone_basis (𝓝 x)
    by_contra hno
    push Not at hno
    have hstep (n : ℕ) : ∃ (u v : IrregularLattice) (huv : u ≠ v)
        (s : CompleteBernsteinSpace.OpenB),
        u ∈ B n ∧ v ∈ B n ∧ CompleteBernsteinSpace.edgePt ⟨(u, v), huv⟩ s ∈ F := by
      obtain ⟨U, hUB, hUo, hxU⟩ := mem_nhds_iff.mp (hB.mem n)
      let U' := U ∩ (CompleteBernsteinSpace.vertex ⁻¹' Fᶜ)
      obtain ⟨u, huU', v, hvU', huv, s, hsF⟩ :=
        hno U' (hUo.inter hVopen) ⟨hxU, hx⟩ inter_subset_right
      exact ⟨u, v, huv, s, hUB huU'.1, hUB hvU'.1, not_not.mp hsF⟩
    choose u v huv s huB hvB hsF using hstep
    have htend : Tendsto (fun n ↦ CompleteBernsteinSpace.edgePt ⟨(u n, v n), huv n⟩ (s n))
        atTop (𝓝 (.vertex x)) := by
      rw [tendsto_nhds]
      intro W hWo hxW
      obtain ⟨U, hUo, hxU, -, hedge⟩ := hWo.2.2.2 x hxW
      obtain ⟨N, -, hNB⟩ := hB.toHasBasis.mem_iff.mp (hUo.mem_nhds hxU)
      exact eventually_atTop.mpr ⟨N, fun n hn ↦
        hedge (u n) (hNB (hB.antitone hn (huB n))) (v n) (hNB (hB.antitone hn (hvB n)))
          (huv n) (s n)⟩
    exact hx (hFseq hsF htend)

private theorem openB_exists_near_p0 (ε : ℝ) (hε : 0 < ε) :
    ∃ s : CompleteBernsteinSpace.OpenB, dist s.val CompleteBernsteinSpace.p₀ < ε := by
  let r := min ε (CompleteBernsteinSpace.d₀ / 2)
  have hrpos : 0 < r := lt_min hε (half_pos CompleteBernsteinSpace.d₀_pos)
  have hO : IsOpen (Metric.ball CompleteBernsteinSpace.p₀.val r \
      {CompleteBernsteinSpace.p₀.val} : Set (ℝ × ℝ)) :=
    Metric.isOpen_ball.sdiff isClosed_singleton
  have hOne : (Metric.ball CompleteBernsteinSpace.p₀.val r \
      {CompleteBernsteinSpace.p₀.val} : Set (ℝ × ℝ)).Nonempty := by
    refine ⟨(CompleteBernsteinSpace.p₀.val.1 + r / 2, CompleteBernsteinSpace.p₀.val.2), ?_, ?_⟩
    · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [add_sub_cancel_left, sub_self, abs_zero, abs_of_pos (half_pos hrpos)]
      exact max_lt (half_lt_self hrpos) hrpos
    · intro h
      have := congrArg Prod.fst h
      linarith
  obtain ⟨q, hqB, hq1, hq2⟩ := BernsteinPlane.dense_carrier.exists_mem_open hO hOne
  have hne0 : (⟨q, hqB⟩ : CompleteBernsteinSpace.Bernstein) ≠ CompleteBernsteinSpace.p₀ :=
    fun h ↦ hq2 (congrArg Subtype.val h)
  have hne1 : (⟨q, hqB⟩ : CompleteBernsteinSpace.Bernstein) ≠ CompleteBernsteinSpace.p₁ := by
    intro h
    have hd : dist q CompleteBernsteinSpace.p₀.val < r := hq1
    have hqeq : q = CompleteBernsteinSpace.p₁.val := congrArg Subtype.val h
    rw [hqeq, dist_comm] at hd
    have hd0 : dist CompleteBernsteinSpace.p₀.val CompleteBernsteinSpace.p₁.val =
        CompleteBernsteinSpace.d₀ := rfl
    have hrle : r ≤ CompleteBernsteinSpace.d₀ / 2 := min_le_right _ _
    linarith [CompleteBernsteinSpace.d₀_pos]
  exact ⟨⟨⟨q, hqB⟩, hne0, hne1⟩, hq1.trans_le (min_le_left _ _)⟩

theorem irregularLatticeBernstein_not_frechetUrysohnSpace :
    ¬ FrechetUrysohnSpace IrregularLatticeBernsteinSpace := by
  intro h
  choose s hs using fun m : ℕ ↦ openB_exists_near_p0 (1 / (m + 1 : ℝ)) (by positivity)
  have hne_iso_base (i k : ℕ) : IrregularLattice.iso i k ≠ IrregularLattice.base 0 :=
    fun h ↦ by cases h
  let A : Set IrregularLatticeBernsteinSpace := {z | ∃ (i k m : ℕ), 1 ≤ i ∧
    z = CompleteBernsteinSpace.edgePt ⟨(IrregularLattice.iso i k, IrregularLattice.base 0),
      hne_iso_base i k⟩ (s m)}
  have hcl : CompleteBernsteinSpace.vertex IrregularLattice.corner ∈ closure A := by
    rw [mem_closure_iff]
    intro W hWo hcW
    obtain ⟨U, hUo, hcU, hUW, _⟩ := hWo.2.2.2 IrregularLattice.corner hcW
    obtain ⟨N, -, hNU⟩ := IrregularLattice.hasBasis_nhds_corner.mem_iff.mp (hUo.mem_nhds hcU)
    let i := max 1 N
    have hiU : IrregularLattice.iso i i ∈ U := hNU ⟨le_max_right 1 N, le_max_right 1 N⟩
    obtain ⟨⟨ε, hεpos, hout⟩, _⟩ := hWo.2.2.1 _ (hUW hiU) (IrregularLattice.base 0)
      (hne_iso_base i i)
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt hεpos
    exact ⟨_, hout (s m) ((hs m).trans hm), i, i, m, le_max_left 1 N, rfl⟩
  obtain ⟨u, huA, hutend⟩ := h.closure_subset_seqClosure A hcl
  choose i k m hi hu using huA
  have hfin (a b : ℕ) : {n : ℕ | i n = a ∧ k n = b}.Finite := by
    let U0 := IrregularLattice.cornerNhd (a + 1)
    let W0 : Set IrregularLatticeBernsteinSpace := {z | match z with
      | .vertex x => x ∈ U0
      | .edgePt e _ => e.val.1 ∈ U0 ∨ e.val.2 ∈ U0}
    have hW0o : IsOpen W0 := by
      refine ⟨IrregularLattice.isOpen_cornerNhd (a + 1), fun _ ↦ isOpen_const,
        fun x hx y _ ↦ ⟨⟨1, one_pos, fun _ _ ↦ Or.inl hx⟩, ⟨1, one_pos, fun _ _ ↦ Or.inr hx⟩⟩,
        fun x hx ↦ ⟨U0, IrregularLattice.isOpen_cornerNhd (a + 1), hx, Subset.rfl,
          fun a' ha' _ _ _ _ ↦ Or.inl ha'⟩⟩
    have hcW0 : CompleteBernsteinSpace.vertex IrregularLattice.corner ∈ W0 := trivial
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hutend (hW0o.mem_nhds hcW0))
    refine (finite_lt_nat N).subset fun n hn ↦ ?_
    change n < N
    refine lt_of_not_ge fun hge ↦ ?_
    have hmem : u n ∈ W0 := hN n hge
    rw [hu n] at hmem
    rcases hmem with h1 | h2
    · have hi1 : a + 1 ≤ i n := h1.1
      have hia : i n = a := hn.1
      omega
    · exact h2
  -- Now construct an open nhd `W` of `vertex corner` avoiding ALL `u n`!
  have hrad (a b : ℕ) : ∃ ε > 0, ∀ n, i n = a → k n = b →
      ε ≤ dist (s (m n)).val CompleteBernsteinSpace.p₀ := by
    let S : Set ℝ := (fun n ↦ dist (s (m n)).val CompleteBernsteinSpace.p₀) ''
      {n | i n = a ∧ k n = b}
    have hSfin : S.Finite := (hfin a b).image _
    rcases S.eq_empty_or_nonempty with hSe | hSne
    · refine ⟨1, one_pos, fun n hia hkb ↦ ?_⟩
      have hmem : dist (s (m n)).val CompleteBernsteinSpace.p₀ ∈ S := ⟨n, ⟨hia, hkb⟩, rfl⟩
      rw [hSe] at hmem; exact hmem.elim
    · have hSne' : hSfin.toFinset.Nonempty := hSfin.toFinset_nonempty.mpr hSne
      let r := hSfin.toFinset.min' hSne'
      have hrS : r ∈ S := hSfin.mem_toFinset.mp (Finset.min'_mem _ hSne')
      obtain ⟨n₀, -, hr0⟩ := hrS
      have hrpos : 0 < r := hr0 ▸ dist_pos.mpr (s (m n₀)).property.1
      refine ⟨r, hrpos, fun n hia hkb ↦ ?_⟩
      exact Finset.min'_le _ _ (hSfin.mem_toFinset.mpr ⟨n, ⟨hia, hkb⟩, rfl⟩)
  choose ε hεpos hεle using hrad
  let U1 := IrregularLattice.cornerNhd 1
  let W : Set IrregularLatticeBernsteinSpace := {z | match z with
    | .vertex x => x ∈ U1
    | .edgePt e t =>
      (e.val.1 ∈ U1 ∧ e.val.2 ∈ U1) ∨
      (∃ a b, e.val.1 = IrregularLattice.iso a b ∧ e.val.2 = IrregularLattice.base 0 ∧
        dist t.val CompleteBernsteinSpace.p₀ < ε a b) ∨
      (e.val.1 ∈ U1 ∧ ¬ (∃ a b, e.val.1 = IrregularLattice.iso a b ∧
        e.val.2 = IrregularLattice.base 0)) ∨
      (e.val.2 ∈ U1 ∧ e.val.1 ∉ U1)}
  have hWo : IsOpen W := by
    refine ⟨IrregularLattice.isOpen_cornerNhd 1, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
    · have ho1 : IsOpen {t : CompleteBernsteinSpace.OpenB | e.val.1 ∈ U1 ∧ e.val.2 ∈ U1} :=
        isOpen_const
      have ho2 : IsOpen {t : CompleteBernsteinSpace.OpenB |
          ∃ a b, e.val.1 = IrregularLattice.iso a b ∧ e.val.2 = IrregularLattice.base 0 ∧
            dist t.val CompleteBernsteinSpace.p₀ < ε a b} := by
        by_cases hmatch : ∃ a b, e.val.1 = IrregularLattice.iso a b ∧
            e.val.2 = IrregularLattice.base 0
        · obtain ⟨a, b, ha, hb⟩ := hmatch
          have heq : {t : CompleteBernsteinSpace.OpenB |
              ∃ a' b', e.val.1 = IrregularLattice.iso a' b' ∧ e.val.2 = IrregularLattice.base 0 ∧
                dist t.val CompleteBernsteinSpace.p₀ < ε a' b'} =
              {t : CompleteBernsteinSpace.OpenB |
                dist t.val CompleteBernsteinSpace.p₀ < ε a b} := by
            ext t; simp only [mem_ofPred_eq]
            constructor
            · rintro ⟨a', b', ha', _, hlt⟩
              rw [ha] at ha'; cases ha'; exact hlt
            · intro hlt; exact ⟨a, b, ha, hb, hlt⟩
          rw [heq]
          exact isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const
        · have heq : {t : CompleteBernsteinSpace.OpenB |
              ∃ a' b', e.val.1 = IrregularLattice.iso a' b' ∧ e.val.2 = IrregularLattice.base 0 ∧
                dist t.val CompleteBernsteinSpace.p₀ < ε a' b'} = ∅ := by
            ext t; simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
            rintro ⟨a', b', ha', hb', _⟩; exact hmatch ⟨a', b', ha', hb'⟩
          rw [heq]; exact isOpen_empty
      exact ho1.union (ho2.union (isOpen_const.union isOpen_const))
    · constructor
      · by_cases hmatch : ∃ a b, x = IrregularLattice.iso a b ∧ y = IrregularLattice.base 0
        · obtain ⟨a, b, rfl, rfl⟩ := hmatch
          exact ⟨ε a b, hεpos a b, fun t ht ↦ Or.inr (Or.inl ⟨a, b, rfl, rfl, ht⟩)⟩
        · exact ⟨1, one_pos, fun _ _ ↦ Or.inr (Or.inr (Or.inl ⟨hx, hmatch⟩))⟩
      · by_cases hy : y ∈ U1
        · exact ⟨1, one_pos, fun _ _ ↦ Or.inl ⟨hy, hx⟩⟩
        · exact ⟨1, one_pos, fun _ _ ↦ Or.inr (Or.inr (Or.inr ⟨hx, hy⟩))⟩
    · exact ⟨U1, IrregularLattice.isOpen_cornerNhd 1, hx, Subset.rfl,
        fun u' hu' v' hv' _ _ ↦ Or.inl ⟨hu', hv'⟩⟩
  have hcW : CompleteBernsteinSpace.vertex IrregularLattice.corner ∈ W := trivial
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hutend (hWo.mem_nhds hcW))
  have hmem : u N ∈ W := hN N le_rfl
  rw [hu N] at hmem
  rcases hmem with ⟨_, hbU1⟩ | ⟨a, b, ha, _, hlt⟩ | ⟨_, hno⟩ | ⟨hbU1, _⟩
  · exact hbU1
  · cases ha
    exact (hεle (i N) (k N) N rfl rfl).not_gt hlt
  · exact hno ⟨i N, k N, rfl, rfl⟩
  · exact hbU1

private theorem irregularLatticeBernstein_semiregular_edgePt
    {W : Set IrregularLatticeBernsteinSpace} (hWo : IsOpen W)
    (e : CompleteBernsteinSpace.Edge IrregularLattice) (s : CompleteBernsteinSpace.OpenB)
    (hzW : CompleteBernsteinSpace.edgePt e s ∈ W) :
    ∃ U, interior (closure U) = U ∧ CompleteBernsteinSpace.edgePt e s ∈ U ∧ U ⊆ W := by
  have hpre : IsOpen (CompleteBernsteinSpace.edgePt e ⁻¹' W) := hWo.2.1 e
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.mp hpre s hzW
  let r := min (ε / 2) (min (dist s.val CompleteBernsteinSpace.p₀ / 2)
    (dist s.val CompleteBernsteinSpace.p₁ / 2))
  have hrpos : 0 < r := lt_min (half_pos hεpos)
    (lt_min (half_pos (dist_pos.mpr s.property.1)) (half_pos (dist_pos.mpr s.property.2)))
  let B : Set CompleteBernsteinSpace.OpenB := Metric.ball s r
  let V : Set IrregularLatticeBernsteinSpace := CompleteBernsteinSpace.edgePt e '' B
  have hVo : IsOpen V :=
    (CompleteBernsteinSpace.isOpenEmbedding_edgePt e).isOpenMap B Metric.isOpen_ball
  have hclV : closure V ⊆ CompleteBernsteinSpace.edgePt e '' Metric.closedBall s r := by
    refine closure_minimal (image_mono Metric.ball_subset_closedBall) ?_
    rw [← isOpen_compl_iff, CompleteBernsteinSpace.isOpen_iff]
    have hprev : CompleteBernsteinSpace.vertex ⁻¹'
        (CompleteBernsteinSpace.edgePt e '' Metric.closedBall s r)ᶜ = univ := by
      ext x
      simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
      rintro ⟨_, _, h⟩; cases h
    refine ⟨hprev ▸ isOpen_univ, fun e' ↦ ?_, fun x _ y hxy ↦ ?_, fun x _ ↦ ?_⟩
    · by_cases he' : e' = e
      · rw [he', preimage_compl, preimage_image_eq _
          (CompleteBernsteinSpace.isOpenEmbedding_edgePt e).injective]
        exact Metric.isClosed_closedBall.isOpen_compl
      · have hdisj : CompleteBernsteinSpace.edgePt e' ⁻¹'
            (CompleteBernsteinSpace.edgePt e '' Metric.closedBall s r)ᶜ = univ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
          rintro ⟨_, _, heq⟩
          exact he' (CompleteBernsteinSpace.edgePt_eq_iff.mp heq).1.symm
        rw [hdisj]; exact isOpen_univ
    · have hne_out : CompleteBernsteinSpace.edgePt ⟨(x, y), hxy⟩ ⁻¹'
          (CompleteBernsteinSpace.edgePt e '' Metric.closedBall s r)ᶜ ⊇
          {t : CompleteBernsteinSpace.OpenB | dist t.val CompleteBernsteinSpace.p₀ < r} := by
        intro t ht ⟨u, hu, heq⟩
        obtain ⟨_, htu⟩ := CompleteBernsteinSpace.edgePt_eq_iff.mp heq
        subst htu
        have h1 : dist u.val s.val ≤ r := hu
        have h2 : r ≤ dist s.val CompleteBernsteinSpace.p₀ / 2 :=
          (min_le_right _ _).trans (min_le_left _ _)
        have htri := dist_triangle s.val u.val CompleteBernsteinSpace.p₀
        rw [dist_comm s.val u.val] at htri
        linarith [show dist u.val CompleteBernsteinSpace.p₀ < r from ht]
      have hne_in : CompleteBernsteinSpace.edgePt ⟨(y, x), hxy.symm⟩ ⁻¹'
          (CompleteBernsteinSpace.edgePt e '' Metric.closedBall s r)ᶜ ⊇
          {t : CompleteBernsteinSpace.OpenB | dist t.val CompleteBernsteinSpace.p₁ < r} := by
        intro t ht ⟨u, hu, heq⟩
        obtain ⟨_, htu⟩ := CompleteBernsteinSpace.edgePt_eq_iff.mp heq
        subst htu
        have h1 : dist u.val s.val ≤ r := hu
        have h2 : r ≤ dist s.val CompleteBernsteinSpace.p₁ / 2 :=
          (min_le_right _ _).trans (min_le_right _ _)
        have htri := dist_triangle s.val u.val CompleteBernsteinSpace.p₁
        rw [dist_comm s.val u.val] at htri
        linarith [show dist u.val CompleteBernsteinSpace.p₁ < r from ht]
      exact ⟨⟨r, hrpos, hne_out⟩, ⟨r, hrpos, hne_in⟩⟩
    · have hex : ∃ U : Set IrregularLattice, IsOpen U ∧ x ∈ U ∧ (e.val.1 ∉ U ∨ e.val.2 ∉ U) := by
        by_cases hx1 : x = e.val.1
        · exact ⟨{e.val.2}ᶜ, isClosed_singleton.isOpen_compl, hx1 ▸ e.property, Or.inr (by simp)⟩
        · exact ⟨{e.val.1}ᶜ, isClosed_singleton.isOpen_compl, hx1, Or.inl (by simp)⟩
      obtain ⟨U, hUo, hxU, havoid⟩ := hex
      refine ⟨U, hUo, hxU, (fun u _ ⟨_, _, h⟩ ↦ by cases h),
        fun u hu v hv huv t ⟨_, _, heq⟩ ↦ ?_⟩
      have he1 := (CompleteBernsteinSpace.edgePt_eq_iff.mp heq).1
      have h1 : e.val.1 = u :=
        congrArg (fun e' : CompleteBernsteinSpace.Edge IrregularLattice ↦ e'.val.1) he1
      have h2 : e.val.2 = v :=
        congrArg (fun e' : CompleteBernsteinSpace.Edge IrregularLattice ↦ e'.val.2) he1
      rcases havoid with hno | hno
      · exact hno (h1 ▸ hu)
      · exact hno (h2 ▸ hv)
  refine ⟨interior (closure V), interior_closure_interior_closure V,
    interior_maximal subset_closure hVo ⟨s, Metric.mem_ball_self hrpos, rfl⟩,
    interior_subset.trans (hclV.trans ?_)⟩
  rintro _ ⟨t, ht, rfl⟩
  exact hεsub (lt_of_le_of_lt ht ((min_le_left _ _).trans_lt (half_lt_self hεpos)))

theorem irregularLatticeBernstein_semiregularSpace :
    SemiregularSpace IrregularLatticeBernsteinSpace := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ by
      have : interior (closure U) = U := hU
      rw [← this]; exact isOpen_interior) fun z W hzW hWo ↦ ?_⟩
  cases z with
  | inr es =>
    rcases es with ⟨e, s⟩
    exact irregularLatticeBernstein_semiregular_edgePt hWo e s hzW
  | inl x =>
    obtain ⟨U, hUo, hxU, hUW, hedge⟩ := hWo.2.2.2 x hzW
    -- Pick shrunk collar radii on edges crossing the boundary of `U`.
    have hout (u : IrregularLattice) (hu : u ∈ U) (v : IrregularLattice) (huv : u ≠ v) :
        ∃ ε > 0, ε < CompleteBernsteinSpace.d₀ / 2 ∧
          ∀ s : CompleteBernsteinSpace.OpenB, dist s.val CompleteBernsteinSpace.p₀ ≤ ε →
            CompleteBernsteinSpace.edgePt ⟨(u, v), huv⟩ s ∈ W := by
      obtain ⟨⟨δ, hδpos, hδ⟩, _⟩ := hWo.2.2.1 u (hUW hu) v huv
      let ε := min (δ / 2) (CompleteBernsteinSpace.d₀ / 4)
      have hεpos : 0 < ε := lt_min (half_pos hδpos) (by linarith [CompleteBernsteinSpace.d₀_pos])
      refine ⟨ε, hεpos, (min_le_right _ _).trans_lt (by linarith [CompleteBernsteinSpace.d₀_pos]),
        fun s hs ↦ hδ s (hs.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hδpos)))⟩
    have hin (u : IrregularLattice) (hu : u ∈ U) (v : IrregularLattice) (huv : u ≠ v) :
        ∃ ε > 0, ε < CompleteBernsteinSpace.d₀ / 2 ∧
          ∀ s : CompleteBernsteinSpace.OpenB, dist s.val CompleteBernsteinSpace.p₁ ≤ ε →
            CompleteBernsteinSpace.edgePt ⟨(v, u), huv.symm⟩ s ∈ W := by
      obtain ⟨_, ⟨δ, hδpos, hδ⟩⟩ := hWo.2.2.1 u (hUW hu) v huv
      let ε := min (δ / 2) (CompleteBernsteinSpace.d₀ / 4)
      have hεpos : 0 < ε := lt_min (half_pos hδpos) (by linarith [CompleteBernsteinSpace.d₀_pos])
      refine ⟨ε, hεpos, (min_le_right _ _).trans_lt (by linarith [CompleteBernsteinSpace.d₀_pos]),
        fun s hs ↦ hδ s (hs.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hδpos)))⟩
    let V : Set IrregularLatticeBernsteinSpace := {z | match z with
      | .vertex u => u ∈ U
      | .edgePt e s =>
        (e.val.1 ∈ U ∧ e.val.2 ∈ U) ∨
        (∃ hu : e.val.1 ∈ U, e.val.2 ∉ U ∧
          dist s.val CompleteBernsteinSpace.p₀ < (hout e.val.1 hu e.val.2 e.property).choose) ∨
        (∃ hv : e.val.2 ∈ U, e.val.1 ∉ U ∧
          dist s.val CompleteBernsteinSpace.p₁ < (hin e.val.2 hv e.val.1 e.property.symm).choose)}
    have hVo : IsOpen V := by
      refine ⟨hUo, fun e ↦ ?_, fun u hu v huv ↦ ?_, fun u hu ↦ ?_⟩
      · by_cases h1 : e.val.1 ∈ U <;> by_cases h2 : e.val.2 ∈ U
        · have heq : CompleteBernsteinSpace.edgePt e ⁻¹' V = univ := by
            ext s; simp only [ne_eq, gt_iff_lt, CompleteBernsteinSpace.edgePt, Prod.mk.eta,
                Subtype.coe_eta, Subtype.forall, forall_and_index, Prod.forall, exists_and_left,
                preimage_ofPred_eq, h1, h2, and_self, not_true_eq_false, exists_true_left,
                false_and, or_self, or_false, ofPred_true, mem_univ, V]
          rw [heq]; exact isOpen_univ
        · have heq : CompleteBernsteinSpace.edgePt e ⁻¹' V =
              {s : CompleteBernsteinSpace.OpenB |
                dist s.val CompleteBernsteinSpace.p₀ <
                  (hout e.val.1 h1 e.val.2 e.property).choose} := by
            ext s; simp only [ne_eq, gt_iff_lt, CompleteBernsteinSpace.edgePt, Prod.mk.eta,
                Subtype.coe_eta, Subtype.forall, forall_and_index, Prod.forall, exists_and_left,
                preimage_ofPred_eq, h1, h2, and_false, not_false_eq_true, exists_true_left,
                true_and, not_true_eq_false, IsEmpty.exists_iff, and_self, or_false, false_or,
                mem_ofPred_eq, V]
          rw [heq]
          exact isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const
        · have heq : CompleteBernsteinSpace.edgePt e ⁻¹' V =
              {s : CompleteBernsteinSpace.OpenB |
                dist s.val CompleteBernsteinSpace.p₁ <
                  (hin e.val.2 h2 e.val.1 e.property.symm).choose} := by
            ext s; simp only [ne_eq, gt_iff_lt, CompleteBernsteinSpace.edgePt, Prod.mk.eta,
                Subtype.coe_eta, Subtype.forall, forall_and_index, Prod.forall, exists_and_left,
                preimage_ofPred_eq, h1, h2, and_true, not_true_eq_false, IsEmpty.exists_iff,
                and_self, not_false_eq_true, exists_true_left, true_and, false_or, mem_ofPred_eq, V]
          rw [heq]
          exact isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const
        · have heq : CompleteBernsteinSpace.edgePt e ⁻¹' V = ∅ := by
            ext s; simp only [ne_eq, gt_iff_lt, CompleteBernsteinSpace.edgePt, Prod.mk.eta,
                Subtype.coe_eta, Subtype.forall, forall_and_index, Prod.forall, exists_and_left,
                preimage_ofPred_eq, h1, h2, and_self, not_false_eq_true, IsEmpty.exists_iff,
                and_false, or_self, ofPred_false, mem_empty_iff_false, V]
          rw [heq]; exact isOpen_empty
      · by_cases hv : v ∈ U
        · exact ⟨⟨1, one_pos, fun _ _ ↦ Or.inl ⟨hu, hv⟩⟩, ⟨1, one_pos, fun _ _ ↦ Or.inl ⟨hv, hu⟩⟩⟩
        · exact ⟨⟨(hout u hu v huv).choose, (hout u hu v huv).choose_spec.1,
              fun s hs ↦ Or.inr (Or.inl ⟨hu, hv, hs⟩)⟩,
            ⟨(hin u hu v huv).choose, (hin u hu v huv).choose_spec.1,
              fun s hs ↦ Or.inr (Or.inr ⟨hu, hv, hs⟩)⟩⟩
      · exact ⟨U, hUo, hu, Subset.rfl, fun a ha b hb _ _ ↦ Or.inl ⟨ha, hb⟩⟩
    refine ⟨interior (closure V), interior_closure_interior_closure V,
      interior_maximal subset_closure hVo hxU, fun z hz ↦ ?_⟩
    cases z with
    | inl y =>
      by_cases hyU : y ∈ U
      · exact hUW hyU
      · exfalso
        have hyx : y ≠ x := fun h ↦ hyU (h ▸ hxU)
        obtain ⟨⟨δ, hδpos, hδ⟩, _⟩ :=
          (CompleteBernsteinSpace.isOpen_iff.mp isOpen_interior).2.2.1 y hz x hyx
        let r := min δ (CompleteBernsteinSpace.d₀ / 2)
        have hrpos : 0 < r := lt_min hδpos (half_pos CompleteBernsteinSpace.d₀_pos)
        obtain ⟨s, hs⟩ := openB_exists_near_p0 r hrpos
        have hscl : CompleteBernsteinSpace.edgePt ⟨(y, x), hyx⟩ s ∈ closure V :=
          interior_subset (hδ s (hs.trans_le (min_le_left _ _)))
        let O : Set IrregularLatticeBernsteinSpace := CompleteBernsteinSpace.edgePt ⟨(y, x), hyx⟩ ''
          {t : CompleteBernsteinSpace.OpenB |
            dist t.val CompleteBernsteinSpace.p₀ < CompleteBernsteinSpace.d₀ / 2}
        have hOo : IsOpen O :=
          (CompleteBernsteinSpace.isOpenEmbedding_edgePt _).isOpenMap _
            (isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const)
        obtain ⟨w, ⟨t, ht, rfl⟩, hwV⟩ :=
          mem_closure_iff.mp hscl O hOo ⟨s, hs.trans_le (min_le_right _ _), rfl⟩
        rcases hwV with ⟨hyU', _⟩ | ⟨hyU', _, _⟩ | ⟨hxU', _, hlt⟩
        · exact hyU hyU'
        · exact hyU hyU'
        · have hbound := (hin x hxU' y hyx.symm).choose_spec.2.1
          have htri := dist_triangle CompleteBernsteinSpace.p₀ t.val CompleteBernsteinSpace.p₁
          rw [dist_comm CompleteBernsteinSpace.p₀ t.val] at htri
          change CompleteBernsteinSpace.d₀ ≤ _ at htri
          have ht' : dist t.val CompleteBernsteinSpace.p₀ < CompleteBernsteinSpace.d₀ / 2 := ht
          linarith [ht', hlt, hbound, htri]
    | inr es =>
      rcases es with ⟨e, s⟩
      have hscl : s ∈ closure (CompleteBernsteinSpace.edgePt e ⁻¹' V) := by
        rw [← IsOpenMap.preimage_closure_eq_closure_preimage
          (CompleteBernsteinSpace.isOpenEmbedding_edgePt e).isOpenMap
          (CompleteBernsteinSpace.continuous_edgePt e)]
        have hmem : CompleteBernsteinSpace.edgePt e s ∈ closure V := interior_subset hz
        exact hmem
      by_cases h1 : e.val.1 ∈ U <;> by_cases h2 : e.val.2 ∈ U
      · exact hedge e.val.1 h1 e.val.2 h2 e.property s
      · have heq : CompleteBernsteinSpace.edgePt e ⁻¹' V =
            {t : CompleteBernsteinSpace.OpenB |
              dist t.val CompleteBernsteinSpace.p₀ <
                (hout e.val.1 h1 e.val.2 e.property).choose} := by
          ext t; simp only [ne_eq, gt_iff_lt, CompleteBernsteinSpace.edgePt, Prod.mk.eta,
              Subtype.coe_eta, Subtype.forall, forall_and_index, Prod.forall, exists_and_left,
              preimage_ofPred_eq, h1, h2, and_false, not_false_eq_true, exists_true_left, true_and,
              not_true_eq_false, IsEmpty.exists_iff, and_self, or_false, false_or, mem_ofPred_eq, V]
        rw [heq] at hscl
        have hsub : {t : CompleteBernsteinSpace.OpenB |
            dist t.val CompleteBernsteinSpace.p₀ <
              (hout e.val.1 h1 e.val.2 e.property).choose} ⊆
            {t : CompleteBernsteinSpace.OpenB |
              dist t.val CompleteBernsteinSpace.p₀ ≤
                (hout e.val.1 h1 e.val.2 e.property).choose} :=
          fun _ ht ↦ le_of_lt (show dist _ _ < _ from ht)
        have hcl : IsClosed {t : CompleteBernsteinSpace.OpenB |
            dist t.val CompleteBernsteinSpace.p₀ ≤
              (hout e.val.1 h1 e.val.2 e.property).choose} :=
          isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const
        exact (hout e.val.1 h1 e.val.2 e.property).choose_spec.2.2 s (closure_minimal hsub hcl hscl)
      · have heq : CompleteBernsteinSpace.edgePt e ⁻¹' V =
            {t : CompleteBernsteinSpace.OpenB |
              dist t.val CompleteBernsteinSpace.p₁ <
                (hin e.val.2 h2 e.val.1 e.property.symm).choose} := by
          ext t; simp only [ne_eq, gt_iff_lt, CompleteBernsteinSpace.edgePt, Prod.mk.eta,
              Subtype.coe_eta, Subtype.forall, forall_and_index, Prod.forall, exists_and_left,
              preimage_ofPred_eq, h1, h2, and_true, not_true_eq_false, IsEmpty.exists_iff,
              and_self, not_false_eq_true, exists_true_left, true_and, false_or, mem_ofPred_eq, V]
        rw [heq] at hscl
        have hsub : {t : CompleteBernsteinSpace.OpenB |
            dist t.val CompleteBernsteinSpace.p₁ <
              (hin e.val.2 h2 e.val.1 e.property.symm).choose} ⊆
            {t : CompleteBernsteinSpace.OpenB |
              dist t.val CompleteBernsteinSpace.p₁ ≤
                (hin e.val.2 h2 e.val.1 e.property.symm).choose} :=
          fun _ ht ↦ le_of_lt (show dist _ _ < _ from ht)
        have hcl : IsClosed {t : CompleteBernsteinSpace.OpenB |
            dist t.val CompleteBernsteinSpace.p₁ ≤
              (hin e.val.2 h2 e.val.1 e.property.symm).choose} :=
          isClosed_le (continuous_subtypeVal.dist continuous_const) continuous_const
        exact (hin e.val.2 h2 e.val.1 e.property.symm).choose_spec.2.2 s
          (closure_minimal hsub hcl hscl)
      · have heq : CompleteBernsteinSpace.edgePt e ⁻¹' V = ∅ := by
          ext t; simp only [ne_eq, gt_iff_lt, CompleteBernsteinSpace.edgePt, Prod.mk.eta,
              Subtype.coe_eta, Subtype.forall, forall_and_index, Prod.forall, exists_and_left,
              preimage_ofPred_eq, h1, h2, and_self, not_false_eq_true, IsEmpty.exists_iff,
              and_false, or_self, ofPred_false, mem_empty_iff_false, V]
        rw [heq, closure_empty] at hscl
        exact hscl.elim

theorem irregularLatticeBernstein_not_limitPointCompact :
    ¬ ∀ s : Set IrregularLatticeBernsteinSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  let S : Set IrregularLatticeBernsteinSpace :=
    range fun i : ℕ ↦ CompleteBernsteinSpace.vertex (IrregularLattice.iso i 0)
  have hSinf : S.Infinite := infinite_range_of_injective fun a b hab ↦ by
    have := CompleteBernsteinSpace.vertex_injective hab
    cases this; rfl
  obtain ⟨x, hx⟩ := h S hSinf
  have hcl_sub : ∀ T ⊆ range (fun i : ℕ ↦ IrregularLattice.iso i 0), IsClosed T := fun T hT ↦ by
    rw [← isOpen_compl_iff]
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    by_cases hyT : y ∈ range (fun i : ℕ ↦ IrregularLattice.iso i 0)
    · obtain ⟨i, rfl⟩ := hyT
      exact (IrregularLattice.isOpen_singleton_iso i 0).mem_nhds rfl |> fun h' ↦
        Filter.mem_of_superset h' (singleton_subset_iff.mpr hy)
    · exact Filter.mem_of_superset
        (IrregularLattice.isClosed_range_iso_zero.isOpen_compl.mem_nhds hyT)
        (compl_subset_compl.mpr hT)
  have hcl : IsClosed (S \ {x}) := by
    let T : Set IrregularLattice := CompleteBernsteinSpace.vertex ⁻¹' (S \ {x})
    have hTsub : T ⊆ range (fun i : ℕ ↦ IrregularLattice.iso i 0) := by
      rintro y ⟨⟨i, hi⟩, _⟩
      exact ⟨i, CompleteBernsteinSpace.vertex_injective hi⟩
    have heq : S \ {x} = CompleteBernsteinSpace.vertex '' T := by
      ext z
      constructor
      · intro hz
        obtain ⟨i, rfl⟩ := hz.1
        exact ⟨IrregularLattice.iso i 0, hz, rfl⟩
      · rintro ⟨y, hy, rfl⟩; exact hy
    rw [heq]
    exact CompleteBernsteinSpace.isClosedEmbedding_vertex.isClosedMap T (hcl_sub T hTsub)
  have hxcl : x ∈ closure (S \ {x}) :=
    mem_closure_iff_clusterPt.mpr (accPt_principal_iff_clusterPt.mp hx)
  rw [hcl.closure_eq] at hxcl
  exact hxcl.2 rfl

theorem irregularLatticeBernstein_not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace IrregularLatticeBernsteinSpace := by
  intro h
  choose s hs using fun m : ℕ ↦ openB_exists_near_p0 (1 / (m + 1 : ℝ)) (by positivity)
  have hne : IrregularLattice.corner ≠ IrregularLattice.base 0 := fun h ↦ by cases h
  let u : ℕ → IrregularLatticeBernsteinSpace := fun m ↦
    CompleteBernsteinSpace.edgePt ⟨(IrregularLattice.corner, IrregularLattice.base 0), hne⟩ (s m)
  have htend : Tendsto u atTop (𝓝 (.vertex IrregularLattice.corner)) := by
    rw [tendsto_nhds]
    intro W hWo hcW
    obtain ⟨⟨ε, hεpos, hout⟩, _⟩ := hWo.2.2.1 _ hcW (IrregularLattice.base 0) hne
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hεpos
    exact eventually_atTop.mpr ⟨N, fun n hn ↦ hout (s n) ((hs n).trans_le
      ((one_div_le_one_div (by positivity) (by positivity)).mpr
        (by exact_mod_cast Nat.add_le_add_right hn 1) |>.trans hN.le))⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (h.eventually_eq_of_tendsto u _ htend)
  have heq : u N = .vertex IrregularLattice.corner := hN N le_rfl
  cases heq

theorem irregularLatticeBernstein_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet IrregularLatticeBernsteinSpace := by
  intro ⟨D, hDcnt, hDtd⟩
  let e0 : CompleteBernsteinSpace.Edge IrregularLattice :=
    ⟨(IrregularLattice.corner, IrregularLattice.base 0), fun h ↦ by cases h⟩
  apply Theorems.DispersionSetOnlyMainClosures.bernsteinConnectedSet_not_hasCountableDispersionSet
  let D' : Set BernsteinPlane.carrier :=
    insert CompleteBernsteinSpace.p₀ (insert CompleteBernsteinSpace.p₁
      ((Subtype.val : CompleteBernsteinSpace.OpenB → BernsteinPlane.carrier) ''
        (CompleteBernsteinSpace.edgePt e0 ⁻¹' D)))
  refine ⟨D', (((hDcnt.preimage (CompleteBernsteinSpace.isOpenEmbedding_edgePt e0).injective).image
    _).insert _).insert _, fun s hs hspc ↦ ?_⟩
  have havoid : ∀ w ∈ s, w ≠ CompleteBernsteinSpace.p₀ ∧ w ≠ CompleteBernsteinSpace.p₁ := fun w hw ↦
    ⟨fun h ↦ hs hw (by rw [h]; exact mem_insert _ _),
     fun h ↦ hs hw (by rw [h]; exact Or.inr (mem_insert _ _))⟩
  let s' : Set CompleteBernsteinSpace.OpenB := Subtype.val ⁻¹' s
  have hs'img : Subtype.val '' s' = s := by
    ext w
    simp only [s', mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
    exact ⟨fun ⟨_, hw⟩ ↦ hw, fun hw ↦ ⟨havoid w hw, hw⟩⟩
  have hs'pc : IsPreconnected s' := by
    have hind : IsInducing (Subtype.val : CompleteBernsteinSpace.OpenB → BernsteinPlane.carrier) :=
      ⟨rfl⟩
    rw [← hind.isPreconnected_image, hs'img]
    exact hspc
  have himg_sub : CompleteBernsteinSpace.edgePt e0 '' s' ⊆ Dᶜ := by
    rintro _ ⟨t, ht, rfl⟩ htD
    exact hs ht (Or.inr (Or.inr ⟨t, htD, rfl⟩))
  have himg_pc : IsPreconnected (CompleteBernsteinSpace.edgePt e0 '' s') :=
    hs'pc.image _ (CompleteBernsteinSpace.continuous_edgePt e0).continuousOn
  have hss := hDtd _ himg_sub himg_pc
  intro a ha b hb
  have heq := hss ⟨⟨a, havoid a ha⟩, ha, rfl⟩ ⟨⟨b, havoid b hb⟩, hb, rfl⟩
  exact congrArg Subtype.val ((CompleteBernsteinSpace.isOpenEmbedding_edgePt e0).injective heq)

theorem irregularLatticeBernstein_not_secondCategory :
    ¬ ¬ IsMeagre (univ : Set IrregularLatticeBernsteinSpace) := by
  intro h
  apply h
  have hBmeagre : IsMeagre (univ : Set BernsteinPlane.carrier) := by
    by_contra hnot
    exact BernsteinPlane.not_secondCategory hnot
  have hOpenBmeagre : IsMeagre (univ : Set CompleteBernsteinSpace.OpenB) := by
    have hopen : IsOpen ({w : BernsteinPlane.carrier |
        w ≠ CompleteBernsteinSpace.p₀ ∧ w ≠ CompleteBernsteinSpace.p₁}) := by
      have heq : {w : BernsteinPlane.carrier |
          w ≠ CompleteBernsteinSpace.p₀ ∧ w ≠ CompleteBernsteinSpace.p₁} =
          ({CompleteBernsteinSpace.p₀, CompleteBernsteinSpace.p₁} :
            Set BernsteinPlane.carrier)ᶜ := by
        ext w; simp only [ne_eq, mem_ofPred_eq, mem_compl_iff, mem_insert_iff, mem_singleton_iff,
            not_or]
      rw [heq]
      exact ((finite_singleton _).insert _).isClosed.isOpen_compl
    have hoe :
        IsOpenEmbedding (Subtype.val : CompleteBernsteinSpace.OpenB → BernsteinPlane.carrier) :=
      hopen.isOpenEmbedding_subtypeVal
    rw [isMeagre_iff_countable_union_isNowhereDense] at hBmeagre ⊢
    obtain ⟨S, hSnd, hScnt, hSunion⟩ := hBmeagre
    refine ⟨(fun A ↦ (Subtype.val : CompleteBernsteinSpace.OpenB → BernsteinPlane.carrier) ⁻¹' A) ''
      S, ?_, hScnt.image _, ?_⟩
    · rintro _ ⟨A, hAS, rfl⟩
      change interior (closure (Subtype.val ⁻¹' A)) = ∅
      rw [← IsOpenMap.preimage_closure_eq_closure_preimage hoe.isOpenMap hoe.continuous,
        ← hoe.isOpenMap.preimage_interior_eq_interior_preimage hoe.continuous, hSnd A hAS,
        preimage_empty]
    · intro x _
      obtain ⟨A, hAS, hxA⟩ := mem_sUnion.mp (hSunion (mem_univ x.val))
      exact mem_sUnion.mpr ⟨Subtype.val ⁻¹' A, ⟨A, hAS, rfl⟩, hxA⟩
  have huniv : (univ : Set IrregularLatticeBernsteinSpace) =
      (⋃ x : IrregularLattice, {CompleteBernsteinSpace.vertex x}) ∪
      (⋃ e : CompleteBernsteinSpace.Edge IrregularLattice,
        range (CompleteBernsteinSpace.edgePt e)) := by
    ext z
    cases z with
    | inl x => exact ⟨fun _ ↦ Or.inl (mem_iUnion.mpr ⟨x, rfl⟩), fun _ ↦ trivial⟩
    | inr es => exact ⟨fun _ ↦ Or.inr (mem_iUnion.mpr ⟨es.1, es.2, rfl⟩), fun _ ↦ trivial⟩
  rw [huniv]
  refine (isMeagre_iUnion fun x ↦ IsNowhereDense.isMeagre ?_).union (isMeagre_iUnion fun e ↦ ?_)
  · change interior (closure {CompleteBernsteinSpace.vertex x}) = ∅
    rw [isClosed_singleton.closure_eq]
    by_contra hne
    obtain ⟨z, hz⟩ := Set.ne_empty_iff_nonempty.mp hne
    have hzeq : z = CompleteBernsteinSpace.vertex x := interior_subset hz
    subst hzeq
    have hclopen : IsClopen ({CompleteBernsteinSpace.vertex x} :
        Set IrregularLatticeBernsteinSpace) := by
      have heq : interior ({CompleteBernsteinSpace.vertex x} :
          Set IrregularLatticeBernsteinSpace) = {.vertex x} :=
        Subset.antisymm interior_subset (singleton_subset_iff.mpr hz)
      exact ⟨isClosed_singleton, heq ▸ isOpen_interior⟩
    have hall := hclopen.eq_univ (singleton_nonempty _)
    have hne' : IrregularLattice.corner ≠ IrregularLattice.base 0 := fun h ↦ by cases h
    have hmem : CompleteBernsteinSpace.vertex (if x = IrregularLattice.corner then
        IrregularLattice.base 0 else IrregularLattice.corner) ∈
        ({CompleteBernsteinSpace.vertex x} : Set IrregularLatticeBernsteinSpace) := by
      rw [hall]; trivial
    split_ifs at hmem with hx
    · exact hne' (hx.symm.trans (Sum.inl_injective (mem_singleton_iff.mp hmem).symm))
    · exact hx (Sum.inl_injective (mem_singleton_iff.mp hmem).symm)
  · rw [← image_univ]
    rw [isMeagre_iff_countable_union_isNowhereDense] at hOpenBmeagre ⊢
    obtain ⟨S, hSnd, hScnt, hSunion⟩ := hOpenBmeagre
    have hoe := CompleteBernsteinSpace.isOpenEmbedding_edgePt e
    refine ⟨(fun A ↦ CompleteBernsteinSpace.edgePt e '' A) '' S, ?_, hScnt.image _, ?_⟩
    · rintro _ ⟨A, hAS, rfl⟩
      change interior (closure (CompleteBernsteinSpace.edgePt e '' A)) = ∅
      by_contra hne
      obtain ⟨z, hz⟩ := Set.ne_empty_iff_nonempty.mp hne
      have hzcl : z ∈ closure (CompleteBernsteinSpace.edgePt e '' A) := interior_subset hz
      have hopen_int : IsOpen (interior (closure (CompleteBernsteinSpace.edgePt e '' A))) :=
        isOpen_interior
      obtain ⟨w, hwint, hwim⟩ := mem_closure_iff.mp hzcl _ hopen_int hz
      obtain ⟨t, _, rfl⟩ := hwim
      have htint : t ∈ interior (closure A) := by
        have hpre : t ∈ CompleteBernsteinSpace.edgePt e ⁻¹'
            interior (closure (CompleteBernsteinSpace.edgePt e '' A)) := hwint
        rw [hoe.isOpenMap.preimage_interior_eq_interior_preimage hoe.continuous,
          IsOpenMap.preimage_closure_eq_closure_preimage hoe.isOpenMap hoe.continuous,
          preimage_image_eq _ hoe.injective] at hpre
        exact hpre
      rw [hSnd A hAS] at htint
      exact htint
    · rintro _ ⟨t, _, rfl⟩
      obtain ⟨A, hAS, htA⟩ := mem_sUnion.mp (hSunion (mem_univ t))
      exact mem_sUnion.mpr ⟨CompleteBernsteinSpace.edgePt e '' A, ⟨A, hAS, rfl⟩, ⟨t, htA, rfl⟩⟩

theorem irregularLatticeBernstein_not_sigmaCompactSpace :
    ¬ SigmaCompactSpace IrregularLatticeBernsteinSpace := by
  intro _
  apply BernsteinPlane.not_sigmaCompactSpace
  let e0 : CompleteBernsteinSpace.Edge IrregularLattice :=
    ⟨(IrregularLattice.corner, IrregularLattice.base 0), fun h ↦ by cases h⟩
  let A (k : ℕ) : Set CompleteBernsteinSpace.OpenB :=
    {w | 1 / (k + 1 : ℝ) ≤ dist w.val CompleteBernsteinSpace.p₀ ∧
         1 / (k + 1 : ℝ) ≤ dist w.val CompleteBernsteinSpace.p₁}
  have hAclosed (k : ℕ) : IsClosed (CompleteBernsteinSpace.edgePt e0 '' A k) := by
    rw [← isOpen_compl_iff, CompleteBernsteinSpace.isOpen_iff]
    have hprev : CompleteBernsteinSpace.vertex ⁻¹'
        (CompleteBernsteinSpace.edgePt e0 '' A k)ᶜ = univ := by
      ext x
      simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
      rintro ⟨_, _, h⟩; cases h
    refine ⟨hprev ▸ isOpen_univ, fun e ↦ ?_, fun x _ y hxy ↦ ?_, fun x _ ↦ ?_⟩
    · by_cases he : e = e0
      · subst he
        rw [preimage_compl, preimage_image_eq _
          (CompleteBernsteinSpace.isOpenEmbedding_edgePt e0).injective]
        exact ((isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const)).inter
          (isClosed_le continuous_const (continuous_subtypeVal.dist continuous_const))).isOpen_compl
      · have hdisj : CompleteBernsteinSpace.edgePt e ⁻¹'
            (CompleteBernsteinSpace.edgePt e0 '' A k)ᶜ = univ := by
          ext t; simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
          rintro ⟨_, _, heq⟩
          exact he (CompleteBernsteinSpace.edgePt_eq_iff.mp heq).1.symm
        rw [hdisj]; exact isOpen_univ
    · refine ⟨⟨1 / (k + 1 : ℝ), by positivity, fun s hs ⟨u, hu, heq⟩ ↦ ?_⟩,
        ⟨1 / (k + 1 : ℝ), by positivity, fun s hs ⟨u, hu, heq⟩ ↦ ?_⟩⟩
      · have hsu : s = u := (CompleteBernsteinSpace.edgePt_eq_iff.mp heq).2.symm
        subst hsu; linarith [hu.1]
      · have hsu : s = u := (CompleteBernsteinSpace.edgePt_eq_iff.mp heq).2.symm
        subst hsu; linarith [hu.2]
    · have hex : ∃ U : Set IrregularLattice, IsOpen U ∧ x ∈ U ∧
          (e0.val.1 ∉ U ∨ e0.val.2 ∉ U) := by
        by_cases hx1 : x = e0.val.1
        · exact ⟨{e0.val.2}ᶜ, isClosed_singleton.isOpen_compl, hx1 ▸ e0.property, Or.inr (by simp)⟩
        · exact ⟨{e0.val.1}ᶜ, isClosed_singleton.isOpen_compl, hx1, Or.inl (by simp)⟩
      obtain ⟨U, hUo, hxU, havoid⟩ := hex
      refine ⟨U, hUo, hxU, fun u _ ⟨_, _, h⟩ ↦ ?_, fun u hu v hv huv t ⟨_, _, heq⟩ ↦ ?_⟩
      · cases h
      · have he1 := (CompleteBernsteinSpace.edgePt_eq_iff.mp heq).1
        have h1 : e0.val.1 = u :=
          congrArg (fun e' : CompleteBernsteinSpace.Edge IrregularLattice ↦ e'.val.1) he1
        have h2 : e0.val.2 = v :=
          congrArg (fun e' : CompleteBernsteinSpace.Edge IrregularLattice ↦ e'.val.2) he1
        rcases havoid with hno | hno
        · exact hno (h1 ▸ hu)
        · exact hno (h2 ▸ hv)
  let C : ℕ × ℕ → Set BernsteinPlane.carrier := fun p ↦
    Subtype.val '' (CompleteBernsteinSpace.edgePt e0 ⁻¹'
      (compactCovering IrregularLatticeBernsteinSpace p.1 ∩
        (CompleteBernsteinSpace.edgePt e0 '' A p.2)))
  have hCcomp (p : ℕ × ℕ) : IsCompact (C p) := by
    have hKc : IsCompact (compactCovering IrregularLatticeBernsteinSpace p.1 ∩
        (CompleteBernsteinSpace.edgePt e0 '' A p.2)) :=
      (isCompact_compactCovering IrregularLatticeBernsteinSpace p.1).inter_right (hAclosed p.2)
    have hpre : IsCompact (CompleteBernsteinSpace.edgePt e0 ⁻¹'
        (compactCovering IrregularLatticeBernsteinSpace p.1 ∩
          (CompleteBernsteinSpace.edgePt e0 '' A p.2))) :=
      (CompleteBernsteinSpace.isOpenEmbedding_edgePt e0).isInducing.isCompact_preimage' hKc
        (inter_subset_right.trans (image_subset_range _ _))
    exact hpre.image continuous_subtypeVal
  have hcov : (univ : Set BernsteinPlane.carrier) =
      {CompleteBernsteinSpace.p₀, CompleteBernsteinSpace.p₁} ∪ ⋃ p : ℕ × ℕ, C p := by
    ext w
    simp only [mem_univ, mem_union, mem_insert_iff, mem_singleton_iff, mem_iUnion, true_iff]
    by_cases h0 : w = CompleteBernsteinSpace.p₀
    · exact Or.inl (Or.inl h0)
    by_cases h1 : w = CompleteBernsteinSpace.p₁
    · exact Or.inl (Or.inr h1)
    right
    obtain ⟨n, hn⟩ := mem_iUnion.mp (iUnion_compactCovering IrregularLatticeBernsteinSpace ▸
      mem_univ (CompleteBernsteinSpace.edgePt e0 ⟨w, h0, h1⟩))
    obtain ⟨k0, hk0⟩ := exists_nat_one_div_lt (dist_pos.mpr h0)
    obtain ⟨k1, hk1⟩ := exists_nat_one_div_lt (dist_pos.mpr h1)
    let k := max k0 k1
    refine ⟨(n, k), ⟨w, h0, h1⟩, ⟨hn, ⟨⟨w, h0, h1⟩, ⟨?_, ?_⟩, rfl⟩⟩, rfl⟩
    · exact ((one_div_le_one_div (by positivity) (by positivity)).mpr
        (by exact_mod_cast Nat.add_le_add_right (le_max_left k0 k1) 1)).trans hk0.le
    · exact ((one_div_le_one_div (by positivity) (by positivity)).mpr
        (by exact_mod_cast Nat.add_le_add_right (le_max_right k0 k1) 1)).trans hk1.le
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨fun n ↦ {CompleteBernsteinSpace.p₀, CompleteBernsteinSpace.p₁} ∪ C (e n),
    fun n ↦ (isCompact_singleton.union isCompact_singleton).union (hCcomp (e n)), ?_⟩
  ext w
  simp only [mem_iUnion, mem_union, mem_univ, iff_true]
  have hw := (Set.ext_iff.mp hcov w).mp trivial
  rcases hw with h01 | hw
  · exact ⟨0, Or.inl h01⟩
  · obtain ⟨p, hp⟩ := mem_iUnion.mp hw
    obtain ⟨n, rfl⟩ := he p
    exact ⟨n, Or.inr hp⟩

theorem irregularLatticeBernstein_not_pseudocompactSpace :
    ¬ PseudocompactSpace IrregularLatticeBernsteinSpace := by
  intro h
  let e0 : CompleteBernsteinSpace.Edge IrregularLattice :=
    ⟨(IrregularLattice.corner, IrregularLattice.base 0), fun h ↦ by cases h⟩
  have hO : IsOpen (Metric.ball ((3 : ℝ), (0 : ℝ)) (1 / 4) : Set (ℝ × ℝ)) := Metric.isOpen_ball
  obtain ⟨q, hqcompl, hqball⟩ :=
    BernsteinPlane.dense_compl_carrier.exists_mem_open hO
      ⟨(3, 0), Metric.mem_ball_self (by norm_num)⟩
  let g : CompleteBernsteinSpace.OpenB → ℝ := fun s ↦
    max (1 / 4 - dist s.val.val q) 0 / dist s.val.val q
  have hqne (s : CompleteBernsteinSpace.OpenB) : dist s.val.val q ≠ 0 :=
    dist_ne_zero.mpr fun h' ↦ hqcompl (h' ▸ s.val.property)
  have hgcont : Continuous g :=
    ((continuous_const.sub
      (continuous_subtypeVal.comp continuous_subtypeVal |>.dist continuous_const)).max
      continuous_const).div
      (continuous_subtypeVal.comp continuous_subtypeVal |>.dist continuous_const) hqne
  let f : IrregularLatticeBernsteinSpace → ℝ := fun z ↦ match z with
    | .inl _ => 0
    | .inr (e, s) => if e = e0 then g s else 0
  have hfcont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    rw [CompleteBernsteinSpace.isOpen_iff]
    refine ⟨?_, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
    · change IsOpen ((fun _ : IrregularLattice ↦ (0 : ℝ)) ⁻¹' U)
      exact isOpen_const
    · by_cases he : e = e0
      · subst he
        have heq : CompleteBernsteinSpace.edgePt e0 ⁻¹' (f ⁻¹' U) = g ⁻¹' U := by
          ext s; change (if e0 = e0 then g s else 0) ∈ U ↔ g s ∈ U; simp only [↓reduceIte]
        rw [heq]; exact hUo.preimage hgcont
      · have heq : CompleteBernsteinSpace.edgePt e ⁻¹' (f ⁻¹' U) = (fun _ ↦ (0 : ℝ)) ⁻¹' U := by
          ext s; change (if e = e0 then g s else 0) ∈ U ↔ (0 : ℝ) ∈ U; simp only [he, ↓reduceIte]
        rw [heq]; exact isOpen_const
    · have h0U : (0 : ℝ) ∈ U := hx
      have hq1 : |q.1 - 3| < 1 / 4 := by
        have h' : dist q.1 (3 : ℝ) ≤ dist q ((3 : ℝ), (0 : ℝ)) := le_max_left _ _
        rw [Real.dist_eq] at h'
        exact h'.trans_lt hqball
      have hfar (s : CompleteBernsteinSpace.OpenB)
          (hs : dist s.val CompleteBernsteinSpace.p₀ < 1 / 2) : g s = 0 := by
        have hs1 : |s.val.val.1 - 0| < 1 / 2 := by
          have h' : dist s.val.val.1 CompleteBernsteinSpace.p₀.val.1 ≤
              dist s.val.val CompleteBernsteinSpace.p₀.val := le_max_left _ _
          rw [CompleteBernsteinSpace.p₀_fst, Real.dist_eq] at h'
          exact h'.trans_lt hs
        have hdist1 : |s.val.val.1 - q.1| ≤ dist s.val.val q := by
          rw [← Real.dist_eq]; exact le_max_left _ _
        rw [abs_lt] at hq1 hs1
        have h1 : 1 / 4 ≤ dist s.val.val q := by
          have h2 : q.1 - s.val.val.1 ≤ |s.val.val.1 - q.1| := by
            rw [abs_sub_comm]; exact le_abs_self _
          linarith
        dsimp only [g]
        rw [max_eq_right (by linarith), zero_div]
      have hfar1 (s : CompleteBernsteinSpace.OpenB)
          (hs : dist s.val CompleteBernsteinSpace.p₁ < 1 / 2) : g s = 0 := by
        have hs1 : |s.val.val.1 - 1| < 1 / 2 := by
          have h' : dist s.val.val.1 CompleteBernsteinSpace.p₁.val.1 ≤
              dist s.val.val CompleteBernsteinSpace.p₁.val := le_max_left _ _
          rw [CompleteBernsteinSpace.p₁_fst, Real.dist_eq] at h'
          exact h'.trans_lt hs
        have hdist1 : |s.val.val.1 - q.1| ≤ dist s.val.val q := by
          rw [← Real.dist_eq]; exact le_max_left _ _
        rw [abs_lt] at hq1 hs1
        have h1 : 1 / 4 ≤ dist s.val.val q := by
          have h2 : q.1 - s.val.val.1 ≤ |s.val.val.1 - q.1| := by
            rw [abs_sub_comm]; exact le_abs_self _
          linarith
        dsimp only [g]
        rw [max_eq_right (by linarith), zero_div]
      refine ⟨⟨1 / 2, by norm_num, fun s hs ↦ ?_⟩, ⟨1 / 2, by norm_num, fun s hs ↦ ?_⟩⟩
      · change f (.inr (⟨(x, y), hxy⟩, s)) ∈ U
        dsimp only [f]; split_ifs
        · rw [hfar s hs]; exact h0U
        · exact h0U
      · change f (.inr (⟨(y, x), hxy.symm⟩, s)) ∈ U
        dsimp only [f]; split_ifs
        · rw [hfar1 s hs]; exact h0U
        · exact h0U
    · have hex : ∃ U' : Set IrregularLattice, IsOpen U' ∧ x ∈ U' ∧
          (e0.val.1 ∉ U' ∨ e0.val.2 ∉ U') := by
        by_cases hx1 : x = e0.val.1
        · exact ⟨{e0.val.2}ᶜ, isClosed_singleton.isOpen_compl, hx1 ▸ e0.property, Or.inr (by simp)⟩
        · exact ⟨{e0.val.1}ᶜ, isClosed_singleton.isOpen_compl, hx1, Or.inl (by simp)⟩
      obtain ⟨U', hU'o, hxU', havoid⟩ := hex
      refine ⟨U', hU'o, hxU', fun _ _ ↦ hx, fun u hu v hv huv s ↦ ?_⟩
      have hne : (⟨(u, v), huv⟩ : CompleteBernsteinSpace.Edge IrregularLattice) ≠ e0 := fun heq ↦ by
        have h1 : u = e0.val.1 :=
          congrArg (fun e' : CompleteBernsteinSpace.Edge IrregularLattice ↦ e'.val.1) heq
        have h2 : v = e0.val.2 :=
          congrArg (fun e' : CompleteBernsteinSpace.Edge IrregularLattice ↦ e'.val.2) heq
        rcases havoid with hno | hno
        · exact hno (h1 ▸ hu)
        · exact hno (h2 ▸ hv)
      change f (.inr (⟨(u, v), huv⟩, s)) ∈ U
      simp only [f, hne, ↓reduceIte]
      exact hx
  obtain ⟨⟨M, hM⟩, _⟩ := h.bddAbove_and_bddBelow_range ⟨f, hfcont⟩
  let δ := min (1 / 8) (1 / (8 * (max M 0 + 2)))
  have hδpos : 0 < δ := lt_min (by norm_num) (by positivity)
  obtain ⟨p, hpB, hpball⟩ := BernsteinPlane.dense_carrier.exists_mem_open Metric.isOpen_ball
    ⟨q, Metric.mem_ball_self hδpos⟩
  have hq1 : |q.1 - 3| < 1 / 4 := by
    have h' : dist q.1 (3 : ℝ) ≤ dist q ((3 : ℝ), (0 : ℝ)) := le_max_left _ _
    rw [Real.dist_eq] at h'
    exact h'.trans_lt hqball
  have hp1 : |p.1 - q.1| < δ := by
    have h' : dist p.1 q.1 ≤ dist p q := le_max_left _ _
    rw [Real.dist_eq] at h'
    exact h'.trans_lt hpball
  have hδ1 : δ ≤ 1 / 8 := min_le_left _ _
  have hpne0 : (⟨p, hpB⟩ : CompleteBernsteinSpace.Bernstein) ≠ CompleteBernsteinSpace.p₀ := by
    intro h'
    have hpeq : p.1 = 0 :=
      (congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h').trans
        CompleteBernsteinSpace.p₀_fst
    rw [hpeq] at hp1
    rw [abs_lt] at hq1 hp1; linarith
  have hpne1 : (⟨p, hpB⟩ : CompleteBernsteinSpace.Bernstein) ≠ CompleteBernsteinSpace.p₁ := by
    intro h'
    have hpeq : p.1 = 1 :=
      (congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h').trans
        CompleteBernsteinSpace.p₁_fst
    rw [hpeq] at hp1
    rw [abs_lt] at hq1 hp1; linarith
  let s : CompleteBernsteinSpace.OpenB := ⟨⟨p, hpB⟩, hpne0, hpne1⟩
  have hleM : f (.edgePt e0 s) ≤ M := hM ⟨.edgePt e0 s, rfl⟩
  simp only [f, CompleteBernsteinSpace.edgePt, ↓reduceIte, g] at hleM
  have hdist_pos : 0 < dist p q := dist_pos.mpr fun h' ↦ hqcompl (h' ▸ hpB)
  have hdist_lt : dist p q < δ := hpball
  have hδ2 : δ ≤ 1 / (8 * (max M 0 + 2)) := min_le_right _ _
  have hnum : (1 / 8 : ℝ) ≤ max (1 / 4 - dist p q) 0 :=
    le_max_of_le_left (by linarith)
  have hgt : max M 0 + 2 < max (1 / 4 - dist p q) 0 / dist p q := by
    rw [lt_div_iff₀ hdist_pos]
    have hprod : (max M 0 + 2) * dist p q < (max M 0 + 2) * (1 / (8 * (max M 0 + 2))) :=
      mul_lt_mul_of_pos_left (hdist_lt.trans_le hδ2) (by positivity)
    have hsimp : (max M 0 + 2) * (1 / (8 * (max M 0 + 2))) = 1 / 8 := by
      field_simp
    linarith
  have : M ≤ max M 0 := le_max_left M 0
  linarith

end IrregularLatticeBernsteinSpace

/-! ## 10. `CompactHausdorffBatch8QuickWins` (5 spaces) -/

section CompactHausdorffBatch8QuickWins

/-! ### 10.1 `HellyModDoubleArrow.Space` -/

theorem hellyModDoubleArrow_pathPreconnectedSpace :
    PathPreconnectedSpace HellyModDoubleArrow.Space := by
  unfold HellyModDoubleArrow.Space
  have hHelly : PathPreconnectedSpace Helly.Space := by
    refine ⟨fun f g ↦ ?_⟩
    let γ : I → Helly.Space := fun t ↦
      ⟨fun x ↦ ⟨(1 - t.val) * (f.val x).val + t.val * (g.val x).val,
        add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) (f.val x).property.1)
          (mul_nonneg t.property.1 (g.val x).property.1),
        by nlinarith [t.property.1, t.property.2, (f.val x).property.2, (g.val x).property.2]⟩,
      fun x y hxy ↦ by
        change (1 - t.val) * (f.val x).val + t.val * (g.val x).val ≤
          (1 - t.val) * (f.val y).val + t.val * (g.val y).val
        have hf : (f.val x).val ≤ (f.val y).val := f.property hxy
        have hg : (g.val x).val ≤ (g.val y).val := g.property hxy
        nlinarith [t.property.1, t.property.2]⟩
    have hγ : Continuous γ := by
      refine Continuous.subtype_mk (continuous_pi fun x ↦ Continuous.subtype_mk ?_ _) _
      exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
        (continuous_subtypeVal.mul continuous_const)
    refine ⟨⟨⟨γ, hγ⟩, ?_, ?_⟩⟩
    · ext x; simp only [Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero, γ]
    · ext x; simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add, γ]
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨a, rfl⟩ := CompactHausdorff.ClosedQuotient.quot_surjective
    HellyModDoubleArrow.nonempty_doubleArrow x
  obtain ⟨b, rfl⟩ := CompactHausdorff.ClosedQuotient.quot_surjective
    HellyModDoubleArrow.nonempty_doubleArrow y
  obtain ⟨γ⟩ := hHelly.joined a b
  exact ⟨γ.map CompactHausdorff.ClosedQuotient.continuous_quot⟩

theorem hellyModDoubleArrow_locallyPathConnectedSpace :
    LocallyPathConnectedSpace HellyModDoubleArrow.Space := by
  unfold HellyModDoubleArrow.Space
  have hHellyLPC : LocallyPathConnectedSpace Helly.Space := by
    refine ⟨fun f ↦ ?_⟩
    refine (nhds_basis_opens f).to_hasBasis ?_ ?_
    · intro U ⟨hfU, hUo⟩
      rw [isOpen_induced_iff] at hUo
      obtain ⟨O, hOo, rfl⟩ := hUo
      rw [isOpen_pi_iff] at hOo
      obtain ⟨F, V, hV, hFsub⟩ := hOo f.val hfU
      have hball (x : I) : ∃ ε > 0, x ∈ F → Metric.ball (f.val x) ε ⊆ V x := by
        by_cases hx : x ∈ F
        · obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp (hV x hx).1 (f.val x) (hV x hx).2
          exact ⟨ε, hε, fun _ ↦ hsub⟩
        · exact ⟨1, one_pos, fun h ↦ (hx h).elim⟩
      choose ε hεpos hεsub using hball
      let W : Set Helly.Space := {g | ∀ x ∈ F, dist (g.val x) (f.val x) < ε x}
      have hWo : IsOpen W := by
        have heq : W = ⋂ x ∈ F, {g : Helly.Space | dist (g.val x) (f.val x) < ε x} := by
          ext g; simp only [Subtype.forall, mem_Icc, forall_and_index, mem_ofPred_eq,
              iInter_coe_set, mem_iInter, W]
        rw [heq]
        refine F.finite_toSet.isOpen_biInter fun x _ ↦ ?_
        exact isOpen_lt (((continuous_apply x).comp continuous_subtypeVal).dist continuous_const)
          continuous_const
      have hfW : f ∈ W := fun x _ ↦ by simp only [dist_self, hεpos x]
      have hWsub : W ⊆ Subtype.val ⁻¹' O := fun g hg ↦ hFsub fun x hxF ↦ hεsub x hxF (hg x hxF)
      have hWpc : IsPathConnected W := by
        refine ⟨f, hfW, fun g hg ↦ ?_⟩
        let γ : I → Helly.Space := fun t ↦
          ⟨fun x ↦ ⟨(1 - t.val) * (f.val x).val + t.val * (g.val x).val,
            add_nonneg (mul_nonneg (sub_nonneg.mpr t.property.2) (f.val x).property.1)
              (mul_nonneg t.property.1 (g.val x).property.1),
            by nlinarith [t.property.1, t.property.2, (f.val x).property.2, (g.val x).property.2]⟩,
          fun x y hxy ↦ by
            change (1 - t.val) * (f.val x).val + t.val * (g.val x).val ≤
              (1 - t.val) * (f.val y).val + t.val * (g.val y).val
            have hf' : (f.val x).val ≤ (f.val y).val := f.property hxy
            have hg' : (g.val x).val ≤ (g.val y).val := g.property hxy
            nlinarith [t.property.1, t.property.2]⟩
        have hγ : Continuous γ := by
          refine Continuous.subtype_mk (continuous_pi fun x ↦ Continuous.subtype_mk ?_ _) _
          exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)
        refine ⟨⟨⟨γ, hγ⟩, by ext x; simp [γ], by ext x; simp [γ]⟩, fun t x hxF ↦ ?_⟩
        have hgx : |(g.val x).val - (f.val x).val| < ε x := by
          simpa only [Subtype.dist_eq, Real.dist_eq] using hg x hxF
        change |((1 - t.val) * (f.val x).val + t.val * (g.val x).val) - (f.val x).val| < ε x
        have heq : ((1 - t.val) * (f.val x).val + t.val * (g.val x).val) - (f.val x).val =
            t.val * ((g.val x).val - (f.val x).val) := by ring
        rw [heq, abs_mul, abs_of_nonneg t.property.1]
        nlinarith [t.property.1, t.property.2, abs_nonneg ((g.val x).val - (f.val x).val)]
      exact ⟨W, ⟨hWo.mem_nhds hfW, hWpc⟩, hWsub⟩
    · intro V ⟨hV, _⟩
      obtain ⟨U, hUV, hUo, hfU⟩ := mem_nhds_iff.mp hV
      exact ⟨U, ⟨hfU, hUo⟩, hUV⟩
  have hq : Topology.IsQuotientMap (CompactHausdorff.ClosedQuotient.quot :
      Helly.Space →
        CompactHausdorff.ClosedQuotient Helly.Space HellyModDoubleArrow.doubleArrow) :=
    (CompactHausdorff.ClosedQuotient.isClosedMap_quot
      HellyModDoubleArrow.isClosed_doubleArrow).isQuotientMap
      CompactHausdorff.ClosedQuotient.continuous_quot
      (CompactHausdorff.ClosedQuotient.quot_surjective HellyModDoubleArrow.nonempty_doubleArrow)
  refine ⟨fun y ↦ ?_⟩
  refine (nhds_basis_opens y).to_hasBasis ?_ ?_
  · intro U ⟨hyU, hUo⟩
    let W := pathComponentIn U y
    have hWo : IsOpen W := by
      rw [← hq.isOpen_preimage, isOpen_iff_mem_nhds]
      intro x hx
      have hxU : x ∈ CompactHausdorff.ClosedQuotient.quot ⁻¹' U := hx.target_mem
      obtain ⟨V, ⟨hVnhds, hVpc⟩, hVU⟩ :=
        (hHellyLPC.path_connected_basis x).mem_iff.mp
          ((hUo.preimage hq.continuous).mem_nhds hxU)
      refine Filter.mem_of_superset hVnhds fun z hzV ↦ ?_
      obtain ⟨γ, hγ⟩ := hVpc.joinedIn x (mem_of_mem_nhds hVnhds) z hzV
      exact hx.trans ⟨γ.map hq.continuous, fun t ↦ hVU (hγ t)⟩
    have hyW : y ∈ W := JoinedIn.refl hyU
    have hWpc : IsPathConnected W := ⟨y, hyW, fun z hz ↦ by
      obtain ⟨γ, hγ⟩ := hz
      refine ⟨γ, fun t ↦ ?_⟩
      let τ : I → I := fun s ↦
        ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
          (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
      have hτ : Continuous τ := (continuous_subtypeVal.mul continuous_const).subtype_mk _
      refine ⟨⟨⟨γ ∘ τ, γ.continuous.comp hτ⟩, by simp [τ], by simp [τ]⟩, fun s ↦ hγ (τ s)⟩⟩
    exact ⟨W, ⟨hWo.mem_nhds hyW, hWpc⟩, pathComponentIn_subset⟩
  · intro V ⟨hV, _⟩
    obtain ⟨U, hUV, hUo, hyU⟩ := mem_nhds_iff.mp hV
    exact ⟨U, ⟨hyU, hUo⟩, hUV⟩

theorem hellyModDoubleArrow_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet HellyModDoubleArrow.Space := by
  unfold HellyModDoubleArrow.Space
  intro ⟨D, hDcnt, hDtd⟩
  -- For each `c ∈ I`, take the arc `t ↦ (if x < 1/2 then (c+1)/4 else (t+2)/4)`.
  let arc (c t : I) : Helly.Space :=
    ⟨fun x ↦ if x.val < 1 / 2 then
        ⟨(c.val + 1) / 4, by linarith [c.property.1], by linarith [c.property.2]⟩
      else
        ⟨(t.val + 2) / 4, by linarith [t.property.1], by linarith [t.property.2]⟩,
    fun x y hxy ↦ by
      by_cases hx : x.val < 1 / 2 <;> by_cases hy : y.val < 1 / 2
      · simp only [hx, hy, ↓reduceIte, le_rfl]
      · simp only [hx, hy, ↓reduceIte]
        change (c.val + 1) / 4 ≤ (t.val + 2) / 4
        linarith [c.property.2, t.property.1]
      · exact (hx (lt_of_le_of_lt hxy hy)).elim
      · simp only [hx, hy, ↓reduceIte, le_rfl]⟩
  have harc_not_da (c t : I) : arc c t ∉ HellyModDoubleArrow.doubleArrow := by
    intro h
    rcases h 0 with h0 | h1
    · have hv : (c.val + 1) / 4 = 0 := by
        simpa [arc, show (0 : ℝ) < 1 / 2 by norm_num] using congrArg Subtype.val h0
      linarith [c.property.1]
    · have hv : (c.val + 1) / 4 = 1 := by
        simpa [arc, show (0 : ℝ) < 1 / 2 by norm_num] using congrArg Subtype.val h1
      linarith [c.property.2]
  have harc_cont (c : I) : Continuous (arc c) := by
    refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
    by_cases hx : x.val < 1 / 2
    · simp only [hx, ↓reduceIte]; exact continuous_const
    · simp only [hx, ↓reduceIte]
      exact Continuous.subtype_mk ((continuous_subtypeVal.add continuous_const).div_const 4) _
  let Q := CompactHausdorff.ClosedQuotient Helly.Space HellyModDoubleArrow.doubleArrow
  have hmk_inj (c1 c2 t1 t2 : I)
      (h : (CompactHausdorff.ClosedQuotient.quot (arc c1 t1) : Q) =
        CompactHausdorff.ClosedQuotient.quot (arc c2 t2)) : c1 = c2 ∧ t1 = t2 := by
    rw [CompactHausdorff.ClosedQuotient.quot_of_notMem (harc_not_da c1 t1),
      CompactHausdorff.ClosedQuotient.quot_of_notMem (harc_not_da c2 t2)] at h
    have heq : arc c1 t1 = arc c2 t2 :=
      congrArg Subtype.val (CompactHausdorff.ClosedQuotient.of_injective h)
    have h0 := congrArg (fun f : Helly.Space ↦ (f.val 0).val) heq
    have h1 := congrArg (fun f : Helly.Space ↦ (f.val 1).val) heq
    simp only [arc, show (0 : I).val < 1 / 2 by norm_num, ↓reduceIte,
      show ¬ ((1 : I).val < 1 / 2) by norm_num] at h0 h1
    exact ⟨Subtype.ext (by linarith), Subtype.ext (by linarith)⟩
  have hex : ∃ c : I, ∀ t : I,
      (CompactHausdorff.ClosedQuotient.quot (arc c t) : Q) ∉ D := by
    by_contra hall
    push Not at hall
    choose t ht using hall
    have hinj : Function.Injective
        (fun c : I ↦ (CompactHausdorff.ClosedQuotient.quot (arc c (t c)) : Q)) :=
      fun a b hab ↦ (hmk_inj a b (t a) (t b) hab).1
    have hIcnt : (univ : Set I).Countable := (hDcnt.preimage hinj).mono fun c _ ↦ ht c
    have hle : #I ≤ ℵ₀ := by
      have : Countable I := countable_univ_iff.mp hIcnt
      exact Cardinal.mk_le_aleph0
    rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1)] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  obtain ⟨c, hc⟩ := hex
  let S : Set Q := range fun t : I ↦ CompactHausdorff.ClosedQuotient.quot (arc c t)
  have hSpc : IsPreconnected S :=
    isPreconnected_range (CompactHausdorff.ClosedQuotient.continuous_quot.comp (harc_cont c))
  have hSsub : S ⊆ Dᶜ := by rintro _ ⟨t, rfl⟩; exact hc t
  have hss := hDtd S hSsub hSpc
  have heq := hss ⟨0, rfl⟩ ⟨1, rfl⟩
  have h01 := (hmk_inj c c 0 1 heq).2
  have : (0 : ℝ) = 1 := congrArg Subtype.val h01
  norm_num at this

/-! ### 10.2 `TodorcevicStrongSCone.Space` -/

theorem todorcevicStrongSCone_pathPreconnectedSpace :
    PathPreconnectedSpace TodorcevicStrongSCone.Space := by
  unfold TodorcevicStrongSCone.Space
  have hray (x : OnePointTodorcevicStrongS) (h : ConeHeight) :
      Joined (UniformCone.of (x, h)) UniformCone.apex := by
    let γ : I → UniformCone OnePointTodorcevicStrongS := fun t ↦
      if ht : t.val < 1 then
        UniformCone.of (x, ⟨(1 - t.val) * h.val, mul_pos (sub_pos.mpr ht) h.property.1,
          (mul_le_of_le_one_left h.property.1.le
            (by linarith [t.property.1])).trans h.property.2⟩)
      else UniformCone.apex
    have hγ : Continuous γ := by
      rw [continuous_iff_continuousAt]
      intro t
      by_cases ht : t.val < 1
      · let g : I → OnePointTodorcevicStrongS × ConeHeight := fun s ↦
          (x, ⟨max ((1 - s.val) * h.val) ((1 - t.val) * h.val / 2),
            lt_of_lt_of_le (half_pos (mul_pos (sub_pos.mpr ht) h.property.1)) (le_max_right _ _),
            max_le
              ((mul_le_of_le_one_left h.property.1.le
                (by linarith [s.property.1])).trans h.property.2)
              (by nlinarith [t.property.1, h.property.1, h.property.2])⟩)
        have hgcont : Continuous g :=
          continuous_const.prodMk (Continuous.subtype_mk
            (((continuous_const.sub continuous_subtypeVal).mul continuous_const).max
              continuous_const) _)
        refine (UniformCone.continuous_of.comp hgcont).continuousAt.congr_of_eventuallyEq ?_
        have hU : IsOpen {s : I | (1 - t.val) / 2 < 1 - s.val} :=
          isOpen_lt continuous_const (continuous_const.sub continuous_subtypeVal)
        filter_upwards [hU.mem_nhds (by linarith : (1 - t.val) / 2 < 1 - t.val)] with s hs
        have hs1 : s.val < 1 := by linarith
        simp only [γ, g, Function.comp_def, hs1, ↓reduceDIte]
        congr 2; ext
        exact (max_eq_left (by nlinarith [h.property.1])).symm
      · have ht1 : t.val = 1 := le_antisymm t.property.2 (not_lt.mp ht)
        have hγt : γ t = UniformCone.apex := by
          simp only [γ, ht, ↓reduceDIte]
        rw [ContinuousAt, hγt, tendsto_nhds]
        intro U hUo hapexU
        obtain ⟨ε, hεpos, hεsub⟩ := UniformCone.exists_strip_subset (hUo.mem_nhds hapexU)
        have hU' : IsOpen {s : I | 1 - ε / h.val < s.val} :=
          isOpen_lt continuous_const continuous_subtypeVal
        filter_upwards [hU'.mem_nhds (by
          rw [mem_ofPred_eq, ht1]
          have : 0 < ε / h.val := div_pos hεpos h.property.1
          linarith)] with s hs
        change γ s ∈ U
        by_cases hs1 : s.val < 1
        · simp only [γ, hs1, ↓reduceDIte]
          apply hεsub
          change (1 - s.val) * h.val < ε
          have hlt : 1 - s.val < ε / h.val := by linarith
          exact (lt_div_iff₀ h.property.1).mp hlt
        · simp only [γ, hs1, ↓reduceDIte]; exact hapexU
    refine ⟨⟨⟨γ, hγ⟩, ?_, ?_⟩⟩
    · simp only [γ, show (0 : I).val < 1 by norm_num, ↓reduceDIte]
      congr 2; ext; simp only [Icc.coe_zero, sub_zero, one_mul]
    · simp only [γ, show ¬ ((1 : I).val < 1) by norm_num, ↓reduceDIte]
  refine ⟨fun a b ↦ ?_⟩
  have ha : Joined a UniformCone.apex := by
    cases a with
    | none => exact Joined.refl _
    | some p => exact hray p.1 p.2
  have hb : Joined b UniformCone.apex := by
    cases b with
    | none => exact Joined.refl _
    | some p => exact hray p.1 p.2
  exact ha.trans hb.symm

theorem todorcevicStrongSCone_not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet TodorcevicStrongSCone.Space := by
  unfold TodorcevicStrongSCone.Space
  intro ⟨D, hDcnt, hDtd⟩
  have hunc : ¬ (univ : Set OnePointTodorcevicStrongS).Countable := by
    intro hc
    have : Countable OnePointTodorcevicStrongS := countable_univ_iff.mp hc
    have hle : #TodorcevicStrongSSpace ≤ ℵ₀ := by
      have : Countable TodorcevicStrongSSpace := OnePoint.coe_injective.countable
      exact Cardinal.mk_le_aleph0
    rw [TodorcevicStrongSSpace.cardinality] at hle
    exact (Cardinal.aleph0_lt_aleph_one).not_ge hle
  have hex : ∃ x : OnePointTodorcevicStrongS,
      ∀ h : ConeHeight, UniformCone.of (x, h) ∉ D := by
    by_contra hall
    push Not at hall
    choose h hh using hall
    have hinj : Function.Injective
        (fun x : OnePointTodorcevicStrongS ↦ UniformCone.of (x, h x)) :=
      fun a b hab ↦ congrArg Prod.fst (UniformCone.of_injective hab)
    exact hunc ((hDcnt.preimage hinj).mono fun x _ ↦ hh x)
  obtain ⟨x, hx⟩ := hex
  let S : Set (UniformCone OnePointTodorcevicStrongS) :=
    range fun h : ConeHeight ↦ UniformCone.of (x, h)
  have hSpc : IsPreconnected S := by
    have hIoc : IsPreconnected (Ioc (0 : ℝ) 1) := isPreconnected_Ioc
    have hch : PreconnectedSpace ConeHeight := ⟨by
      have hind : IsInducing (Subtype.val : ConeHeight → ℝ) := ⟨rfl⟩
      rw [← hind.isPreconnected_image, image_univ, Subtype.range_val]
      exact hIoc⟩
    exact isPreconnected_range
      (UniformCone.continuous_of.comp (continuous_const.prodMk continuous_id))
  have hSsub : S ⊆ Dᶜ := by rintro _ ⟨h, rfl⟩; exact hx h
  have hss := hDtd S hSsub hSpc
  have heq := hss ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩ ⟨⟨1, by norm_num, le_rfl⟩, rfl⟩
  have h1 := congrArg (fun p : OnePointTodorcevicStrongS × ConeHeight ↦ p.2.val)
    (UniformCone.of_injective heq)
  norm_num at h1

theorem todorcevicStrongSCone_not_locallyConnectedSpace
    (hb : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    ¬ LocallyConnectedSpace TodorcevicStrongSCone.Space := by
  unfold TodorcevicStrongSCone.Space
  intro h
  have : LocallyConnectedSpace (UniformCone OnePointTodorcevicStrongS) := h
  have : LocallyConnectedSpace (OnePointTodorcevicStrongS × ConeHeight) :=
    UniformCone.isOpenEmbedding_of.locallyConnectedSpace
  have : LocallyConnectedSpace OnePointTodorcevicStrongS := by
    have hq : Topology.IsQuotientMap
        (Prod.fst : OnePointTodorcevicStrongS × ConeHeight → OnePointTodorcevicStrongS) :=
      isOpenMap_fst.isQuotientMap continuous_fst (Prod.fst_surjective (β := ConeHeight))
    exact hq.locallyConnectedSpace
  have : T2Space TodorcevicStrongSSpace := TodorcevicStrongSSpace.t2Space hb
  have : LocallyCompactSpace TodorcevicStrongSSpace := TodorcevicStrongSSpace.locallyCompactSpace hb
  have : ZeroDimensionalSpace TodorcevicStrongSSpace :=
    TodorcevicStrongSSpace.zeroDimensionalSpace hb
  have : TotallyDisconnectedSpace OnePointTodorcevicStrongS := by
    refine ⟨fun s _ hs a ha b hb' ↦ ?_⟩
    by_contra hne
    have hsep (x : TodorcevicStrongSSpace) (c : OnePointTodorcevicStrongS)
        (hxc : (x : OnePointTodorcevicStrongS) ≠ c) :
        ∃ C : Set OnePointTodorcevicStrongS,
          IsClopen C ∧ (x : OnePointTodorcevicStrongS) ∈ C ∧ c ∉ C := by
      obtain ⟨K, hKc, hKnhds⟩ := exists_compact_mem_nhds x
      obtain ⟨U, hUK, hUo, hxU⟩ := mem_nhds_iff.mp hKnhds
      let U' : Set TodorcevicStrongSSpace := match c with
        | none => U
        | some y => U \ {y}
      have hU'o : IsOpen U' := by
        cases c with
        | none => exact hUo
        | some y => exact hUo.sdiff isClosed_singleton
      have hxU' : x ∈ U' := by
        cases c with
        | none => exact hxU
        | some y => exact ⟨hxU, fun hxy ↦ hxc (congrArg OnePoint.some hxy)⟩
      have hclopen := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1
        ‹ZeroDimensionalSpace TodorcevicStrongSSpace›
      obtain ⟨W, hWclop, hxW, hWU'⟩ := hclopen.exists_subset_of_mem_open hxU' hU'o
      have hWU : W ⊆ U := by
        cases c with
        | none => exact hWU'
        | some y => exact hWU'.trans sdiff_subset
      have hWcomp : IsCompact W := hKc.of_isClosed_subset hWclop.isClosed (hWU.trans hUK)
      have hCo : IsOpen (OnePoint.some '' W : Set OnePointTodorcevicStrongS) :=
        OnePoint.isOpenEmbedding_coe.isOpenMap W hWclop.isOpen
      have hCc : IsClosed (OnePoint.some '' W : Set OnePointTodorcevicStrongS) := by
        rw [← isOpen_compl_iff, OnePoint.isOpen_iff_of_mem (by rintro ⟨y, _, hy⟩; cases hy)]
        refine ⟨?_, ?_⟩
        · rw [preimage_compl, compl_compl, preimage_image_eq _ OnePoint.coe_injective]
          exact hWclop.isClosed
        · rw [preimage_compl, compl_compl, preimage_image_eq _ OnePoint.coe_injective]
          exact hWcomp
      refine ⟨OnePoint.some '' W, ⟨hCc, hCo⟩, ⟨x, hxW, rfl⟩, ?_⟩
      cases c with
      | none => rintro ⟨_, _, h⟩; cases h
      | some y => rintro ⟨z, hzW, hzy⟩; exact (hWU' hzW).2 (OnePoint.coe_injective hzy)
    cases a with
    | some x =>
      obtain ⟨C, hCclop, haC, hbC⟩ := hsep x b hne
      exact hbC (hs.subset_isClopen hCclop ⟨_, ha, haC⟩ hb')
    | none =>
      cases b with
      | none => exact hne rfl
      | some y =>
        obtain ⟨C, hCclop, hbC, haC⟩ := hsep y none (Ne.symm hne)
        exact haC (hs.subset_isClopen hCclop ⟨_, hb', hbC⟩ ha)
  have : DiscreteTopology OnePointTodorcevicStrongS :=
    discreteTopology_of_locallyConnectedSpace_of_totallyDisconnectedSpace
  have : Finite OnePointTodorcevicStrongS := finite_of_compact_of_discrete
  have : Countable TodorcevicStrongSSpace := OnePoint.coe_injective.countable
  have hle : #TodorcevicStrongSSpace ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [TodorcevicStrongSSpace.cardinality] at hle
  exact Cardinal.aleph0_lt_aleph_one.not_ge hle

/-! ### 10.3 `NyikosBellaChRadialConnected.Space` -/

theorem nyikosBellaChRadialConnected_pathPreconnectedSpace
    (hCH : 𝔠 = Cardinal.aleph 1) :
    PathPreconnectedSpace (NyikosBellaChRadialConnected.Space hCH) := by
  unfold NyikosBellaChRadialConnected.Space
  let L := NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH)
  have hray (x : L) (h : ConeHeight) :
      Joined (OnePoint.some (x, h) : ReducedCone L) ∞ := by
    have hcont : Continuous (ReducedCone.ray x) := ReducedCone.continuous_ray x
    let γ : I → ReducedCone L := fun t ↦
      ReducedCone.ray x ⟨(1 - t.val) * h.val,
        mul_nonneg (sub_nonneg.mpr t.property.2) h.property.1.le,
        (mul_le_of_le_one_left h.property.1.le
          (by linarith [t.property.1])).trans h.property.2⟩
    have hγ : Continuous γ :=
      hcont.comp (Continuous.subtype_mk
        ((continuous_const.sub continuous_subtypeVal).mul continuous_const) _)
    refine ⟨⟨⟨γ, hγ⟩, ?_, ?_⟩⟩
    · simp only [γ, ReducedCone.ray,
        show (0 : ℝ) < (1 - (0 : I).val) * h.val by simpa using h.property.1, ↓reduceDIte]
      congr 2; ext; simp only [Icc.coe_zero, sub_zero, one_mul]
    · simp only [γ, ReducedCone.ray, show ¬ ((0 : ℝ) < (1 - (1 : I).val) * h.val) by simp,
        ↓reduceDIte]
  refine ⟨fun a b ↦ ?_⟩
  have ha : Joined a (∞ : ReducedCone L) := by
    cases a with
    | none => exact Joined.refl _
    | some p => exact hray p.1 p.2
  have hb : Joined b (∞ : ReducedCone L) := by
    cases b with
    | none => exact Joined.refl _
    | some p => exact hray p.1 p.2
  exact ha.trans hb.symm

theorem nyikosBellaChRadialConnected_not_hasCountableDispersionSet
    (hCH : 𝔠 = Cardinal.aleph 1) :
    ¬ HasCountableDispersionSet (NyikosBellaChRadialConnected.Space hCH) := by
  unfold NyikosBellaChRadialConnected.Space
  intro ⟨D, hDcnt, hDtd⟩
  let L := NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH)
  have hunc : ¬ (univ : Set L).Countable := by
    intro hc
    have : Countable (ℕ ⊕ OmegaOne) := countable_univ_iff.mp hc
    have : Countable OmegaOne :=
      (Sum.inr_injective (α := ℕ) (β := OmegaOne)).countable
    have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
    have hΩ : #OmegaOne = Cardinal.aleph 1 := TodorcevicStrongSSpace.cardinality
    rw [hΩ] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have hex : ∃ x : L, ∀ h : ConeHeight, (OnePoint.some (x, h) : ReducedCone L) ∉ D := by
    by_contra hall
    push Not at hall
    choose h hh using hall
    have hinj : Function.Injective (fun x : L ↦ (OnePoint.some (x, h x) : ReducedCone L)) :=
      fun a b hab ↦ congrArg Prod.fst (OnePoint.coe_injective hab)
    exact hunc ((hDcnt.preimage hinj).mono fun x _ ↦ hh x)
  obtain ⟨x, hx⟩ := hex
  let S : Set (ReducedCone L) := range fun h : ConeHeight ↦ (OnePoint.some (x, h) : ReducedCone L)
  have hSpc : IsPreconnected S := by
    have hch : PreconnectedSpace ConeHeight := ⟨by
      have hind : IsInducing (Subtype.val : ConeHeight → ℝ) := ⟨rfl⟩
      rw [← hind.isPreconnected_image, image_univ, Subtype.range_val]
      exact isPreconnected_Ioc⟩
    exact isPreconnected_range
      (OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id))
  have hSsub : S ⊆ Dᶜ := by rintro _ ⟨h, rfl⟩; exact hx h
  have hss := hDtd S hSsub hSpc
  have heq := hss ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩ ⟨⟨1, by norm_num, le_rfl⟩, rfl⟩
  have h1 := congrArg (fun p : L × ConeHeight ↦ p.2.val) (OnePoint.coe_injective heq)
  norm_num at h1

theorem nyikosBellaChRadialConnected_not_locallyConnectedSpace
    (hCH : 𝔠 = Cardinal.aleph 1) :
    ¬ LocallyConnectedSpace (NyikosBellaChRadialConnected.Space hCH) := by
  unfold NyikosBellaChRadialConnected.Space
  intro h
  let L := NyikosBellaChRadial.LocalSpace (NyikosBellaChRadial.data hCH)
  have : LocallyConnectedSpace (OnePoint (L × ConeHeight)) := h
  have : LocallyConnectedSpace (L × ConeHeight) :=
    OnePoint.isOpenEmbedding_coe.locallyConnectedSpace
  have : LocallyConnectedSpace L := by
    have hq : Topology.IsQuotientMap (Prod.fst : L × ConeHeight → L) :=
      isOpenMap_fst.isQuotientMap continuous_fst (Prod.fst_surjective (β := ConeHeight))
    exact hq.locallyConnectedSpace
  -- Every singleton `nat n` is isolated, and `range nat` is dense in `L`.
  -- If `L` is locally connected, every connected component is open; any `ω : OmegaOne` is a
  -- limit of `nat`s, so its open connected neighbourhood contains some `nat n` (clopen!),
  -- contradicting connectedness unless `L` is discrete.
  have hdisc : DiscreteTopology L := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    have hco : IsOpen (connectedComponent x) := isOpen_connectedComponent
    have hcc : connectedComponent x = {x} := by
      ext y
      constructor
      · intro hy
        by_contra hne
        have hopen_nat (n : ℕ) : IsClopen ({NyikosBellaChRadial.LocalSpace.nat n} : Set L) := by
          refine ⟨isClosed_singleton, ?_⟩
          exact NyikosBellaChRadial.LocalSpace.isOpen_singleton_nat n
        rcases x with n | α
        · have hsub : connectedComponent (NyikosBellaChRadial.LocalSpace.nat n) ⊆
              {NyikosBellaChRadial.LocalSpace.nat n} :=
            (hopen_nat n).connectedComponent_subset rfl
          exact hne (hsub hy)
        · -- `connectedComponent (Sum.inr α)` is open and contains `Sum.inr α`.
          -- Since `range nat` is dense in `L`, it meets `range nat` at some `nat n`.
          have hdense := NyikosBellaChRadial.LocalSpace.dense_range_nat
            (NyikosBellaChRadial.data hCH)
          obtain ⟨_, hnmem, ⟨n, rfl⟩⟩ := hdense.inter_open_nonempty _ hco
            ⟨Sum.inr α, mem_connectedComponent⟩
          have heq := connectedComponent_eq hnmem
          have hsub : connectedComponent (NyikosBellaChRadial.LocalSpace.nat n) ⊆
              {NyikosBellaChRadial.LocalSpace.nat n} :=
            (hopen_nat n).connectedComponent_subset rfl
          have hαeq : (Sum.inr α : L) = NyikosBellaChRadial.LocalSpace.nat n :=
            hsub (heq ▸ mem_connectedComponent)
          exact Sum.inr_ne_inl hαeq
      · rintro rfl; exact mem_connectedComponent
    rwa [← hcc]
  -- If `L` is discrete, then `OnePoint L = NyikosBellaChRadial.Space hCH` is countably tight
  -- (every open neighbourhood of `∞` is cofinite), contradicting `not_countablyTightSpace`!
  have hct : CountablyTightSpace (OnePoint L) := by
    refine ⟨fun A x hx ↦ ?_⟩
    cases x with
    | coe y =>
      have hyA : (OnePoint.some y : OnePoint L) ∈ A := by
        have ho : IsOpen ({(OnePoint.some y : OnePoint L)} : Set (OnePoint L)) := by
          simpa [image_singleton] using OnePoint.isOpenEmbedding_coe.isOpenMap ({y} : Set L)
            (isOpen_discrete _)
        obtain ⟨z, hz1, hz2⟩ := mem_closure_iff.mp hx _ ho rfl
        exact (mem_singleton_iff.mp hz1) ▸ hz2
      exact ⟨_, singleton_subset_iff.mpr hyA, countable_singleton _, subset_closure rfl⟩
    | infty =>
      by_cases hinfA : (∞ : OnePoint L) ∈ A
      · exact ⟨_, singleton_subset_iff.mpr hinfA, countable_singleton _, subset_closure rfl⟩
      · have hAinf : A.Infinite := by
          intro hAfin
          have : T2Space (OnePoint L) := NyikosBellaChRadial.t2Space hCH
          have hcl : IsClosed A := hAfin.isClosed
          rw [hcl.closure_eq] at hx
          exact hinfA hx
        obtain ⟨C, hCA, hCcnt, hCinf⟩ := hAinf.exists_subset_countable_infinite
        refine ⟨C, hCA, hCcnt, ?_⟩
        rw [mem_closure_iff]
        intro W hWo hinfW
        rw [OnePoint.isOpen_iff_of_mem hinfW] at hWo
        have hKfin : ((OnePoint.some : L → OnePoint L) ⁻¹' W)ᶜ.Finite :=
          hWo.2.finite_of_discrete
        obtain ⟨z, hzC, hznot⟩ := hCinf.exists_notMem_finite (hKfin.image OnePoint.some)
        refine ⟨z, ?_, hzC⟩
        cases z with
        | infty => exact hinfW
        | coe y =>
          by_contra hyW
          exact hznot ⟨y, hyW, rfl⟩
  exact NyikosBellaChRadial.not_countablyTightSpace hCH hct

/-! ### 10.4 & 10.5 `FedorchukConeDuplicate` & `FedorchukConePartialDuplicate` -/

private theorem pointedCone_not_locallyConnectedSpace {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {y₀ : Y}
    (y₁ : Y) (hy₁ : y₁ ≠ y₀) (hX : ¬ LocallyConnectedSpace X) :
    ¬ LocallyConnectedSpace (PointedCone X Y y₀) := by
  intro _
  have : Nonempty {y : Y // y ≠ y₀} := ⟨⟨y₁, hy₁⟩⟩
  have : LocallyConnectedSpace (X × {y : Y // y ≠ y₀}) :=
    PointedCone.isOpenEmbedding_of.locallyConnectedSpace
  have hq : Topology.IsQuotientMap (Prod.fst : X × {y : Y // y ≠ y₀} → X) :=
    isOpenMap_fst.isQuotientMap continuous_fst Prod.fst_surjective
  exact hX hq.locallyConnectedSpace

private theorem pointedCone_not_hasCountableDispersionSet {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {y₀ : Y}
    [CompactSpace Y] [T2Space Y] [PreconnectedSpace Y] [Nontrivial Y]
    (hXunc : ¬ (univ : Set X).Countable) :
    ¬ HasCountableDispersionSet (PointedCone X Y y₀) := by
  intro ⟨D, hDcnt, hDtd⟩
  obtain ⟨y₁, hy₁⟩ := exists_ne y₀
  obtain ⟨U, V, hUo, hVo, hy₁U, hy₀V, hUV⟩ := t2_separation hy₁
  have hKsub : closure U ⊆ {y₀}ᶜ := fun z hz hzy0 ↦ by
    subst hzy0
    obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.mp hz V hVo hy₀V
    exact disjoint_left.mp hUV hwU hwV
  let C : Set Y := connectedComponentIn (closure U) y₁
  have hCsub : C ⊆ {y₀}ᶜ := (connectedComponentIn_subset (closure U) y₁).trans hKsub
  have hCpc : IsPreconnected C := isPreconnected_connectedComponentIn
  have hCnt : C.Nontrivial := by
    by_contra hss
    rw [Set.not_nontrivial_iff] at hss
    have hCeq : C = {y₁} :=
      Subset.antisymm (fun z hz ↦ hss hz (mem_connectedComponentIn (subset_closure hy₁U)))
        (singleton_subset_iff.mpr (mem_connectedComponentIn (subset_closure hy₁U)))
    have : CompactSpace (closure U) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
    let y₁' : closure U := ⟨y₁, subset_closure hy₁U⟩
    let U' : Set (closure U) := Subtype.val ⁻¹' U
    have hU'o : IsOpen U' := hUo.preimage continuous_subtypeVal
    have hcc : connectedComponent y₁' = {y₁'} := by
      ext z
      simp only [mem_singleton_iff, Subtype.ext_iff]
      constructor
      · intro hz
        have hmem : z.val ∈ C := by
          rw [show C = Subtype.val '' connectedComponent y₁' from
            connectedComponentIn_eq_image (subset_closure hy₁U)]
          exact ⟨z, hz, rfl⟩
        rw [hCeq] at hmem; exact hmem
      · rintro h; exact Subtype.ext h ▸ mem_connectedComponent
    have hsubU' : connectedComponent y₁' ⊆ U' := by
      rw [hcc, singleton_subset_iff]; exact hy₁U
    have hW'ex : ∃ W' : Set (closure U), IsClopen W' ∧ y₁' ∈ W' ∧ W' ⊆ U' := by
      let ι := {W : Set (closure U) // IsClopen W ∧ y₁' ∈ W}
      have hdisj : Disjoint U'ᶜ (⋂ i : ι, i.val) := by
        rw [disjoint_left]
        intro z hzU' hzI
        have hzcc : z ∈ connectedComponent y₁' := by
          rw [connectedComponent_eq_iInter_isClopen y₁', mem_iInter]
          rintro ⟨W, hWclop, hy₁W⟩
          exact mem_iInter.mp hzI ⟨W, hWclop, hy₁W⟩
        exact hzU' (hsubU' hzcc)
      obtain ⟨F, hFdisj⟩ := hU'o.isClosed_compl.isCompact.elim_finite_subfamily_closed
        (fun i : ι ↦ i.val) (fun i ↦ i.property.1.isClosed) hdisj
      refine ⟨⋂ i ∈ F, i.val, ?_, ?_, ?_⟩
      · exact F.finite_toSet.isClopen_biInter fun i _ ↦ i.property.1
      · exact mem_biInter fun i _ ↦ i.property.2
      · intro z hz
        by_contra hzU'
        exact disjoint_left.mp hFdisj hzU' hz
    obtain ⟨W', hW'clop, hy₁W', hW'sub⟩ := hW'ex
    have hWcl : IsClosed ((Subtype.val : closure U → Y) '' W') :=
      isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap W' hW'clop.isClosed
    have hWo : IsOpen ((Subtype.val : closure U → Y) '' W') := by
      rw [isOpen_iff_mem_nhds]
      rintro _ ⟨z, hzW', rfl⟩
      have hW'o : IsOpen W' := hW'clop.isOpen
      rw [isOpen_induced_iff] at hW'o
      obtain ⟨O, hOo, hOeq⟩ := hW'o
      refine Filter.mem_of_superset ((hOo.inter hUo).mem_nhds ⟨?_, hW'sub hzW'⟩) ?_
      · have : z ∈ Subtype.val ⁻¹' O := hOeq ▸ hzW'
        exact this
      · intro w ⟨hwO, hwU⟩
        refine ⟨⟨w, subset_closure hwU⟩, ?_, rfl⟩
        rw [← hOeq]; exact hwO
    have huniv := (show IsClopen (Subtype.val '' W') from ⟨hWcl, hWo⟩).eq_univ ⟨y₁, y₁', hy₁W', rfl⟩
    have hy₀mem : y₀ ∈ Subtype.val '' W' := by rw [huniv]; trivial
    obtain ⟨z, hzW', rfl⟩ := hy₀mem
    exact hKsub z.property rfl
  -- Since `X` is uncountable and `D` is countable, some `x : X` has `{x} × C` avoiding `D`.
  have hex : ∃ x : X, ∀ (y : Y) (hy : y ∈ C),
      PointedCone.of (x, (⟨y, hCsub hy⟩ : {y : Y // y ≠ y₀})) ∉ D := by
    by_contra hall
    push Not at hall
    choose y hyC hyD using hall
    have hinj : Function.Injective (fun x : X ↦
        PointedCone.of (x, (⟨y x, hCsub (hyC x)⟩ : {y : Y // y ≠ y₀}))) :=
      fun a b hab ↦ congrArg Prod.fst (PointedCone.of_injective hab)
    exact hXunc ((hDcnt.preimage hinj).mono fun x _ ↦ hyD x)
  obtain ⟨x, hx⟩ := hex
  let C' : Set {y : Y // y ≠ y₀} := Subtype.val ⁻¹' C
  have hC'img : Subtype.val '' C' = C := by
    ext y
    simp only [C', mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
    exact ⟨fun ⟨_, hy⟩ ↦ hy, fun hy ↦ ⟨hCsub hy, hy⟩⟩
  have hC'pc : IsPreconnected C' := by
    have hind : IsInducing (Subtype.val : {y : Y // y ≠ y₀} → Y) := ⟨rfl⟩
    rw [← hind.isPreconnected_image, hC'img]
    exact hCpc
  let S : Set (PointedCone X Y y₀) :=
    (fun z : {y : Y // y ≠ y₀} ↦ PointedCone.of (x, z)) '' C'
  have hSpc : IsPreconnected S :=
    hC'pc.image _
      (PointedCone.continuous_of.comp (continuous_const.prodMk continuous_id)).continuousOn
  have hSsub : S ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hx z.val hz
  have hss := hDtd S hSsub hSpc
  obtain ⟨a, haC, b, hbC, hab⟩ := hCnt
  have heq := hss ⟨⟨a, hCsub haC⟩, haC, rfl⟩ ⟨⟨b, hCsub hbC⟩, hbC, rfl⟩
  exact hab (congrArg (fun p : X × {y : Y // y ≠ y₀} ↦ p.2.val) (PointedCone.of_injective heq))

theorem fedorchukConeDuplicate_cardinality_le_two_pow_c (h : OrdinalCombinatorics.Diamond) :
    #(FedorchukConeDuplicate.Space h) ≤ 2 ^ 𝔠 := by
  unfold FedorchukConeDuplicate.Space
  have h1 : #(FedorchukDuplicate.Space h) ≤ 2 ^ 𝔠 := by
    have : T2Space (Fedorchuk.Space h) := Fedorchuk.t2Space (h := h)
    have hF : #(Fedorchuk.Space h) ≤ 2 ^ 𝔠 :=
      cardinality_le_two_pow_c_of_weightAtMostContinuum (Fedorchuk.weightAtMostContinuum (h := h))
    have hle : #(FedorchukDuplicate.Space h) ≤ #(Fedorchuk.Space h × Bool) := le_rfl
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool] at hle
    exact hle.trans (Cardinal.mul_le_of_le
      (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
      hF (le_trans (by norm_num) (Cardinal.aleph0_lt_continuum.le.trans (Cardinal.cantor 𝔠).le)))
  have h2 : #(ConnectedFedorchuk.Space h) ≤ 2 ^ 𝔠 := by
    have := ConnectedFedorchuk.instT2Space h
    exact cardinality_le_two_pow_c_of_weightAtMostContinuum
      (ConnectedFedorchuk.weightAtMostContinuum (h := h))
  have hsurj : Function.Surjective (PointedCone.quot :
      FedorchukDuplicate.Space h × ConnectedFedorchuk.Space h →
        PointedCone (FedorchukDuplicate.Space h) (ConnectedFedorchuk.Space h) (fedBasePt h)) :=
    PointedCone.quot_surjective
  have hle := Cardinal.mk_le_of_surjective hsurj
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id] at hle
  exact hle.trans (Cardinal.mul_le_of_le
    (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le) h1 h2)

theorem fedorchukConeDuplicate_not_locallyConnectedSpace (h : OrdinalCombinatorics.Diamond) :
    ¬ LocallyConnectedSpace (FedorchukConeDuplicate.Space h) := by
  unfold FedorchukConeDuplicate.Space
  have := ConnectedFedorchuk.instNontrivial h
  obtain ⟨y₁, hy₁⟩ := exists_ne (fedBasePt h)
  refine pointedCone_not_locallyConnectedSpace y₁ hy₁ fun _ ↦ ?_
  have := FedorchukDuplicate.instCompactSpace h
  have := FedorchukDuplicate.instT2Space h
  have := FedorchukDuplicate.instZeroDimensionalSpace h
  have : DiscreteTopology (FedorchukDuplicate.Space h) :=
    discreteTopology_of_locallyConnectedSpace_of_totallyDisconnectedSpace
  have : Finite (FedorchukDuplicate.Space h) := finite_of_compact_of_discrete
  exact FedorchukDuplicate.not_ccc (h := h) fun S _ _ ↦ to_countable S

theorem fedorchukConeDuplicate_not_hasCountableDispersionSet (h : OrdinalCombinatorics.Diamond) :
    ¬ HasCountableDispersionSet (FedorchukConeDuplicate.Space h) := by
  unfold FedorchukConeDuplicate.Space
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instNontrivial h
  refine pointedCone_not_hasCountableDispersionSet fun hc ↦ ?_
  have : Countable (FedorchukDuplicate.Space h) := countable_univ_iff.mp hc
  exact FedorchukDuplicate.not_ccc (h := h) fun S hS hpd ↦
    countableChainCondition_of_separableSpace S hS hpd

theorem fedorchukConePartialDuplicate_not_locallyConnectedSpace (h : OrdinalCombinatorics.Diamond) :
    ¬ LocallyConnectedSpace (FedorchukConePartialDuplicate.Space h) := by
  unfold FedorchukConePartialDuplicate.Space
  have := ConnectedFedorchuk.instNontrivial h
  obtain ⟨y₁, hy₁⟩ := exists_ne (fedBasePt h)
  refine pointedCone_not_locallyConnectedSpace y₁ hy₁ fun _ ↦ ?_
  have := FedorchukPartialDuplicate.instCompactSpace h
  have := FedorchukPartialDuplicate.instT2Space h
  have := FedorchukPartialDuplicate.instZeroDimensionalSpace h
  have : DiscreteTopology (FedorchukPartialDuplicate.Space h) :=
    discreteTopology_of_locallyConnectedSpace_of_totallyDisconnectedSpace
  have : Finite (FedorchukPartialDuplicate.Space h) := finite_of_compact_of_discrete
  exact FedorchukPartialDuplicate.not_ccc (h := h) fun S _ _ ↦ to_countable S

theorem fedorchukConePartialDuplicate_not_hasCountableDispersionSet
    (h : OrdinalCombinatorics.Diamond) :
    ¬ HasCountableDispersionSet (FedorchukConePartialDuplicate.Space h) := by
  unfold FedorchukConePartialDuplicate.Space
  have := ConnectedFedorchuk.instCompactSpace h
  have := ConnectedFedorchuk.instT2Space h
  have := ConnectedFedorchuk.instPreconnectedSpace h
  have := ConnectedFedorchuk.instNontrivial h
  refine pointedCone_not_hasCountableDispersionSet fun hc ↦ ?_
  have : Countable (FedorchukPartialDuplicate.Space h) := countable_univ_iff.mp hc
  exact FedorchukPartialDuplicate.not_ccc (h := h) fun S hS hpd ↦
    countableChainCondition_of_separableSpace S hS hpd

end CompactHausdorffBatch8QuickWins

end TopologyByExample.MediumCluster3MainClosures
