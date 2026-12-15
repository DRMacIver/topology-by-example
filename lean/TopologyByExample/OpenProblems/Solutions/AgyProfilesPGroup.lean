/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.ZMod.Basic
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.PSpaces

/-!
# Free P-group functor and a non-normal, non-countably-metacompact P-space topological group

We construct:

1. **A deleted P-space plank `PPlank`:** Equip `Option OmegaOne` with the cocountable-at-`none`
   topology (isolated points `some α`) and `Option OmegaTwo` with the co-`≤ ℵ₁`-at-`none`
   topology (isolated points `some β`), and form the deleted product
   `PPlank := {p : Option OmegaOne × Option OmegaTwo // p ≠ (none, none)}`.
   Then `PPlank` is a regular Hausdorff P-space that is not normal (separating the two closed
   edges fails by pigeonhole since `#OmegaTwo = ℵ₂ > ℵ₁ = #OmegaOne`).

2. **The universal clopen-partition P-group functor `FreePGroup X`:** For any regular Hausdorff
   P-space `X`, equip `Multiplicative (X →₀ ZMod 2)` with the group topology whose neighborhood
   basis at `1` consists of the open subgroups `K P` of finitely supported functions summing to
   `0 mod 2` on every cell of a clopen partition `P` of `X`. Countable intersections of clopen
   partitions remain clopen partitions in a P-space, so `FreePGroup X` is a Hausdorff P-space
   abelian topological group (hence completely regular, anticompact, sequentially discrete, and
   without nontrivial convergent sequences) containing `X` as a closed subspace via
   `x ↦ single x 1`.

Applying `FreePGroup` to `PPlank ⊕ RudinDowker.Space` produces a single ZFC P-space topological
group that is neither normal nor countably metacompact (hence fails complete normality, countable
paracompactness, metacompactness, paracompactness, and hereditary paracompactness), resolving 22
`Curated100` open problems simultaneously (`TBE-OP-9509`, `9637`, `9748`, `9773`, `9775`, `9776`,
`9820`, `9902`, `9963`, `9965`, `10003`, `10192`, `10263`, `10272`, `10540`, `10542`, `10645`,
`10646`, `10647`, `10808`, `10813`, `10914`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Cardinal Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesPGroup

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Part 1: The deleted P-space plank `PPlank` -/

/-- A type of cardinality `ℵ₂` (`(Order.succ ℵ₁).ord.ToType`). -/
def AlephTwo : Type := (Order.succ (Cardinal.aleph 1)).ord.ToType

theorem mk_alephTwo : #AlephTwo = Order.succ (Cardinal.aleph 1) := by
  change #(Order.succ (Cardinal.aleph 1)).ord.ToType = _
  rw [Cardinal.mk_toType, Cardinal.card_ord]

theorem mk_omegaOne : #OmegaOne = Cardinal.aleph 1 := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = Cardinal.aleph 1
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- One-point Lindelöfication of discrete `OmegaOne` (neighborhoods of `none` have countable
complement). -/
structure LOne where
  /-- Underlying value in `Option OmegaOne`. -/
  val : Option OmegaOne

namespace LOne

instance instTopologicalSpace : TopologicalSpace LOne where
  IsOpen U := LOne.mk none ∈ U → {α : OmegaOne | LOne.mk (some α) ∉ U}.Countable
  isOpen_univ _ := by simp
  isOpen_inter U V hU hV h := by
    refine ((hU h.1).union (hV h.2)).mono fun α hα ↦ ?_
    simp only [mem_ofPred_eq, mem_inter_iff, not_and_or, mem_union] at hα ⊢
    exact hα
  isOpen_sUnion S hS h := by
    obtain ⟨U, hUS, hU⟩ := mem_sUnion.mp h
    have hsub : {α : OmegaOne | LOne.mk (some α) ∉ ⋃₀ S} ⊆
        {α : OmegaOne | LOne.mk (some α) ∉ U} := fun α hα hmem ↦
      hα (mem_sUnion.mpr ⟨U, hUS, hmem⟩)
    exact (hS U hUS hU).mono hsub

theorem isOpen_singleton_some (α : OmegaOne) : IsOpen ({LOne.mk (some α)} : Set LOne) :=
  fun h ↦ by simp at h

theorem isClosed_singleton_some (α : OmegaOne) : IsClosed ({LOne.mk (some α)} : Set LOne) := by
  rw [← isOpen_compl_iff]
  intro _
  exact (Set.countable_singleton α).mono fun β hβ ↦ by
    simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hβ
    exact Option.some.inj (LOne.mk.inj hβ)

instance instT2Space : T2Space LOne := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with ⟨_ | α⟩ <;> rcases y with ⟨_ | β⟩
  · exact False.elim (hxy rfl)
  · exact ⟨({LOne.mk (some β)} : Set LOne)ᶜ, {LOne.mk (some β)},
      (isClosed_singleton_some β).isOpen_compl, isOpen_singleton_some β,
      by simp, rfl, disjoint_compl_left⟩
  · exact ⟨{LOne.mk (some α)}, ({LOne.mk (some α)} : Set LOne)ᶜ,
      isOpen_singleton_some α, (isClosed_singleton_some α).isOpen_compl,
      rfl, by simp, disjoint_compl_right⟩
  · exact ⟨{LOne.mk (some α)}, {LOne.mk (some β)},
      isOpen_singleton_some α, isOpen_singleton_some β,
      rfl, rfl, disjoint_singleton.mpr hxy⟩

instance instPSpace : PSpace LOne := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  intro hmem
  have hsub : {α : OmegaOne | LOne.mk (some α) ∉ ⋂ n, u n} ⊆
      ⋃ n : ℕ, {α : OmegaOne | LOne.mk (some α) ∉ u n} := by
    intro α hα
    simp only [mem_ofPred_eq, mem_iInter, not_forall] at hα
    obtain ⟨n, hn⟩ := hα
    exact mem_iUnion.mpr ⟨n, hn⟩
  exact (countable_iUnion fun n ↦ hu n (mem_iInter.mp hmem n)).mono hsub

instance instRegularSpace : RegularSpace LOne := by
  refine RegularSpace.of_hasBasis (p := fun x U ↦ x ∈ U ∧ IsClopen U) (fun x ↦ ?_)
    (fun _ _ h ↦ h.2.isClosed)
  refine ⟨fun s ↦ ?_⟩
  rw [mem_nhds_iff]
  constructor
  · rintro ⟨U, hUs, hUo, hxU⟩
    rcases x with ⟨_ | α⟩
    · refine ⟨U, ⟨hxU, ?_, hUo⟩, hUs⟩
      rw [← isOpen_compl_iff]
      intro hnone
      exact False.elim (hnone hxU)
    · exact ⟨{LOne.mk (some α)},
        ⟨rfl, isClosed_singleton_some α, isOpen_singleton_some α⟩,
        singleton_subset_iff.mpr (hUs hxU)⟩
  · rintro ⟨U, ⟨hxU, hUcl⟩, hUs⟩
    exact ⟨U, hUs, hUcl.isOpen, hxU⟩

end LOne

/-- One-point `ℵ₂`-Lindelöfication of discrete `AlephTwo` (neighborhoods of `none` have
complement of cardinality `≤ ℵ₁`). -/
structure LTwo where
  /-- Underlying value in `Option AlephTwo`. -/
  val : Option AlephTwo

namespace LTwo

instance instTopologicalSpace : TopologicalSpace LTwo where
  IsOpen U := LTwo.mk none ∈ U → #{β : AlephTwo | LTwo.mk (some β) ∉ U} ≤ Cardinal.aleph 1
  isOpen_univ _ := by simp
  isOpen_inter U V hU hV h := by
    have hsub : {β : AlephTwo | LTwo.mk (some β) ∉ U ∩ V} ⊆
        {β : AlephTwo | LTwo.mk (some β) ∉ U} ∪ {β : AlephTwo | LTwo.mk (some β) ∉ V} := by
      intro β hβ
      simp only [mem_ofPred_eq, mem_inter_iff, not_and_or, mem_union] at hβ ⊢
      exact hβ
    calc
      #{β : AlephTwo | LTwo.mk (some β) ∉ U ∩ V}
          ≤ #({β : AlephTwo | LTwo.mk (some β) ∉ U} ∪ {β : AlephTwo | LTwo.mk (some β) ∉ V} :
            Set AlephTwo) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #{β : AlephTwo | LTwo.mk (some β) ∉ U} + #{β : AlephTwo | LTwo.mk (some β) ∉ V} :=
          Cardinal.mk_union_le _ _
      _ ≤ Cardinal.aleph 1 + Cardinal.aleph 1 := add_le_add (hU h.1) (hV h.2)
      _ = Cardinal.aleph 1 := Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)
  isOpen_sUnion S hS h := by
    obtain ⟨U, hUS, hU⟩ := mem_sUnion.mp h
    have hsub : {β : AlephTwo | LTwo.mk (some β) ∉ ⋃₀ S} ⊆
        {β : AlephTwo | LTwo.mk (some β) ∉ U} := fun β hβ hmem ↦
      hβ (mem_sUnion.mpr ⟨U, hUS, hmem⟩)
    exact (Cardinal.mk_le_mk_of_subset hsub).trans (hS U hUS hU)

theorem isOpen_singleton_some (β : AlephTwo) : IsOpen ({LTwo.mk (some β)} : Set LTwo) :=
  fun h ↦ by simp at h

theorem isClosed_singleton_some (β : AlephTwo) : IsClosed ({LTwo.mk (some β)} : Set LTwo) := by
  rw [← isOpen_compl_iff]
  intro _
  have hsub : {γ : AlephTwo | LTwo.mk (some γ) ∉ ({LTwo.mk (some β)} : Set LTwo)ᶜ} ⊆ {β} := by
    intro γ hγ
    simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hγ
    exact Option.some.inj (LTwo.mk.inj hγ)
  exact (Cardinal.mk_le_mk_of_subset hsub).trans (by
    rw [Cardinal.mk_singleton]
    exact Cardinal.one_le_aleph0.trans (Cardinal.aleph0_le_aleph 1))

instance instT2Space : T2Space LTwo := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with ⟨_ | α⟩ <;> rcases y with ⟨_ | β⟩
  · exact False.elim (hxy rfl)
  · exact ⟨({LTwo.mk (some β)} : Set LTwo)ᶜ, {LTwo.mk (some β)},
      (isClosed_singleton_some β).isOpen_compl, isOpen_singleton_some β,
      by simp, rfl, disjoint_compl_left⟩
  · exact ⟨{LTwo.mk (some α)}, ({LTwo.mk (some α)} : Set LTwo)ᶜ,
      isOpen_singleton_some α, (isClosed_singleton_some α).isOpen_compl,
      rfl, by simp, disjoint_compl_right⟩
  · exact ⟨{LTwo.mk (some α)}, {LTwo.mk (some β)},
      isOpen_singleton_some α, isOpen_singleton_some β,
      rfl, rfl, disjoint_singleton.mpr hxy⟩

instance instPSpace : PSpace LTwo := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  intro hmem
  have hsub : {β : AlephTwo | LTwo.mk (some β) ∉ ⋂ n, u n} ⊆
      ⋃ n : ℕ, {β : AlephTwo | LTwo.mk (some β) ∉ u n} := by
    intro β hβ
    simp only [mem_ofPred_eq, mem_iInter, not_forall] at hβ
    obtain ⟨n, hn⟩ := hβ
    exact mem_iUnion.mpr ⟨n, hn⟩
  calc
    #{β : AlephTwo | LTwo.mk (some β) ∉ ⋂ n, u n}
        ≤ #(⋃ n : ℕ, {β : AlephTwo | LTwo.mk (some β) ∉ u n} : Set AlephTwo) :=
        Cardinal.mk_le_mk_of_subset hsub
    _ ≤ Cardinal.sum (fun n : ℕ ↦ #{β : AlephTwo | LTwo.mk (some β) ∉ u n}) :=
        Cardinal.mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _ : ℕ ↦ Cardinal.aleph 1) :=
        Cardinal.sum_le_sum _ _ fun n ↦ hu n (mem_iInter.mp hmem n)
    _ = ℵ₀ * Cardinal.aleph 1 := by simp [Cardinal.sum_const]
    _ = Cardinal.aleph 1 :=
        Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1)
          Cardinal.aleph0_ne_zero

instance instRegularSpace : RegularSpace LTwo := by
  refine RegularSpace.of_hasBasis (p := fun x U ↦ x ∈ U ∧ IsClopen U) (fun x ↦ ?_)
    (fun _ _ h ↦ h.2.isClosed)
  refine ⟨fun s ↦ ?_⟩
  rw [mem_nhds_iff]
  constructor
  · rintro ⟨U, hUs, hUo, hxU⟩
    rcases x with ⟨_ | β⟩
    · refine ⟨U, ⟨hxU, ?_, hUo⟩, hUs⟩
      rw [← isOpen_compl_iff]
      intro hnone
      exact False.elim (hnone hxU)
    · exact ⟨{LTwo.mk (some β)},
        ⟨rfl, isClosed_singleton_some β, isOpen_singleton_some β⟩,
        singleton_subset_iff.mpr (hUs hxU)⟩
  · rintro ⟨U, ⟨hxU, hUcl⟩, hUs⟩
    exact ⟨U, hUs, hUcl.isOpen, hxU⟩

end LTwo

/-- Product of two P-spaces is a P-space. -/
private theorem pSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PSpace X] [PSpace Y] : PSpace (X × Y) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  have hex : ∀ n : ℕ, ∃ (A : Set X) (B : Set Y),
      IsOpen A ∧ IsOpen B ∧ p.1 ∈ A ∧ p.2 ∈ B ∧ A ×ˢ B ⊆ u n := fun n ↦ by
    obtain ⟨A, B, hAo, hBo, hpA, hpB, hsub⟩ :=
      isOpen_prod_iff.mp (hu n) p.1 p.2 (mem_iInter.mp hp n)
    exact ⟨A, B, hAo, hBo, hpA, hpB, hsub⟩
  choose A B hAo hBo hpA hpB hsub using hex
  refine ⟨(⋂ n, A n) ×ˢ (⋂ n, B n), ?_,
    (PSpace.isOpen_iInter A hAo).prod (PSpace.isOpen_iInter B hBo),
    ⟨mem_iInter.mpr hpA, mem_iInter.mpr hpB⟩⟩
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  exact mem_iInter.mpr fun n ↦ hsub n ⟨mem_iInter.mp hx n, mem_iInter.mp hy n⟩

/-- The deleted P-space plank `(LOne × LTwo) \ {(none, none)}`. -/
def PPlank : Type := {p : LOne × LTwo // p ≠ (LOne.mk none, LTwo.mk none)}

namespace PPlank

instance instTopologicalSpace : TopologicalSpace PPlank :=
  inferInstanceAs (TopologicalSpace {p : LOne × LTwo // p ≠ (LOne.mk none, LTwo.mk none)})

instance instT2Space : T2Space PPlank :=
  inferInstanceAs (T2Space {p : LOne × LTwo // p ≠ (LOne.mk none, LTwo.mk none)})

instance instRegularSpace : RegularSpace PPlank :=
  inferInstanceAs (RegularSpace {p : LOne × LTwo // p ≠ (LOne.mk none, LTwo.mk none)})

instance instPSpace : PSpace PPlank := by
  have : PSpace (LOne × LTwo) := pSpace_prod
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  choose v hv hveq using fun n ↦ isOpen_induced_iff.mp (hu n)
  rw [show (⋂ n, u n) = Subtype.val ⁻¹' (⋂ n, v n) by
    rw [preimage_iInter]
    exact iInter_congr fun n ↦ (hveq n).symm]
  exact (PSpace.isOpen_iInter v hv).preimage continuous_subtypeVal

/-- `PPlank` is not normal: the two deleted edges cannot be separated by disjoint open sets. -/
theorem not_normalSpace : ¬ NormalSpace PPlank := by
  intro hnorm
  let A : Set PPlank := {p | p.val.1 = LOne.mk none}
  let B : Set PPlank := {p | p.val.2 = LTwo.mk none}
  have hAc : IsClosed A :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have hBc : IsClosed B :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have hdisj : Disjoint A B := by
    rw [Set.disjoint_left]
    intro p hpA hpB
    exact p.property (Prod.ext hpA hpB)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation hAc hBc hdisj
  have hU_open_prod : ∀ β : AlephTwo,
      ∃ C : Set OmegaOne, C.Countable ∧
        ∀ α ∉ C, (⟨(LOne.mk (some α), LTwo.mk (some β)), by simp⟩ : PPlank) ∈ U := by
    intro β
    let pt : PPlank := ⟨(LOne.mk none, LTwo.mk (some β)), by simp⟩
    have hptU : pt ∈ U := hAU rfl
    obtain ⟨W, hWo, hW_eq⟩ := isOpen_induced_iff.mp hUo
    have hptW : pt.val ∈ W := by rw [← hW_eq] at hptU; exact hptU
    obtain ⟨U₁, U₂, hU₁o, _, hnoneU₁, hβU₂, hsub⟩ := isOpen_prod_iff.mp hWo _ _ hptW
    refine ⟨{α : OmegaOne | LOne.mk (some α) ∉ U₁}, hU₁o hnoneU₁, fun α hα ↦ ?_⟩
    have hαU₁ : LOne.mk (some α) ∈ U₁ := by
      by_contra hnot
      exact hα hnot
    have hmemW : (LOne.mk (some α), LTwo.mk (some β)) ∈ W := hsub ⟨hαU₁, hβU₂⟩
    rw [← hW_eq]
    exact hmemW
  choose C hCc hCU using hU_open_prod
  have hbound : ∀ β : AlephTwo, ∃ α : OmegaOne,
      ∀ α' : OmegaOne, α < α' →
        (⟨(LOne.mk (some α'), LTwo.mk (some β)), by simp⟩ : PPlank) ∈ U := by
    intro β
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hCc β)
    exact ⟨α, fun α' hlt ↦ hCU β α' fun hmem ↦ not_lt_of_ge (hα hmem) hlt⟩
  choose αOf hαOf using hbound
  -- By pigeonhole (`#AlephTwo = succ ℵ₁ > ℵ₁ = #OmegaOne`), some fiber of `αOf` has size `> ℵ₁`.
  have hbig : ∃ α₀ : OmegaOne, ¬ #{β : AlephTwo | αOf β = α₀} ≤ Cardinal.aleph 1 := by
    by_contra hsmall
    push Not at hsmall
    have hcov : (Set.univ : Set AlephTwo) = ⋃ α₀ : OmegaOne, {β : AlephTwo | αOf β = α₀} := by
      ext β
      simp
    have hle : #AlephTwo ≤ Cardinal.aleph 1 := by
      calc
        #AlephTwo = #(Set.univ : Set AlephTwo) := (Cardinal.mk_univ (α := AlephTwo)).symm
        _ = #(⋃ α₀ : OmegaOne, {β : AlephTwo | αOf β = α₀} : Set AlephTwo) := by rw [hcov]
        _ ≤ Cardinal.sum (fun α₀ : OmegaOne ↦ #{β : AlephTwo | αOf β = α₀}) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : OmegaOne ↦ Cardinal.aleph 1) :=
            Cardinal.sum_le_sum _ _ hsmall
        _ = #OmegaOne * Cardinal.aleph 1 := by simp [Cardinal.sum_const]
        _ = Cardinal.aleph 1 * Cardinal.aleph 1 := by rw [mk_omegaOne]
        _ = Cardinal.aleph 1 := Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)
    rw [mk_alephTwo] at hle
    exact not_lt_of_ge hle (Order.lt_succ (Cardinal.aleph 1))
  obtain ⟨α₀, hα₀_big⟩ := hbig
  let α₁ : OmegaOne := Order.succ α₀
  let ptB : PPlank := ⟨(LOne.mk (some α₁), LTwo.mk none), by simp⟩
  have hptBV : ptB ∈ V := hBV rfl
  obtain ⟨W, hWo, hW_eq⟩ := isOpen_induced_iff.mp hVo
  have hptBW : ptB.val ∈ W := by rw [← hW_eq] at hptBV; exact hptBV
  obtain ⟨V₁, V₂, _, hV₂o, hα₁V₁, hnoneV₂, hsub⟩ := isOpen_prod_iff.mp hWo _ _ hptBW
  let D : Set AlephTwo := {β : AlephTwo | LTwo.mk (some β) ∉ V₂}
  have hD_small : #D ≤ Cardinal.aleph 1 := hV₂o hnoneV₂
  have hnot_sub : ¬ {β : AlephTwo | αOf β = α₀} ⊆ D := fun hsubD ↦
    hα₀_big ((Cardinal.mk_le_mk_of_subset hsubD).trans hD_small)
  obtain ⟨β, hβeq, hβnotD⟩ := Set.not_subset.mp hnot_sub
  have hβV₂ : LTwo.mk (some β) ∈ V₂ := by
    by_contra hnot
    exact hβnotD hnot
  let q : PPlank := ⟨(LOne.mk (some α₁), LTwo.mk (some β)), by simp⟩
  have hqU : q ∈ U := hαOf β α₁ (hβeq.symm ▸ Order.lt_succ α₀)
  have hqV : q ∈ V := by
    rw [← hW_eq]
    exact hsub ⟨hα₁V₁, hβV₂⟩
  exact Set.disjoint_left.mp hUV hqU hqV

end PPlank

/-! ### Part 2: The clopen-partition P-group functor `FreePGroup` -/

/-- A clopen partition of a topological space `X`: an equivalence relation whose equivalence
classes are all open. -/
structure ClopenPartition (X : Type) [TopologicalSpace X] where
  /-- Underlying equivalence relation. -/
  rel : X → X → Prop
  /-- Equivalence proof. -/
  iseqv : Equivalence rel
  /-- Every equivalence class is open. -/
  isOpen_class : ∀ x : X, IsOpen {y : X | rel x y}

namespace ClopenPartition

variable {X : Type} [TopologicalSpace X]

/-- Trivial one-cell partition of `X`. -/
def top : ClopenPartition X where
  rel _ _ := True
  iseqv := ⟨fun _ ↦ trivial, fun _ ↦ trivial, fun _ _ ↦ trivial⟩
  isOpen_class _ := isOpen_univ

/-- Binary partition induced by a clopen set `U`. -/
def ofClopen {U : Set X} (hU : IsClopen U) : ClopenPartition X where
  rel x y := x ∈ U ↔ y ∈ U
  iseqv := ⟨fun _ ↦ Iff.rfl, fun h ↦ h.symm, fun h1 h2 ↦ h1.trans h2⟩
  isOpen_class x := by
    by_cases hx : x ∈ U
    · convert hU.isOpen using 1
      ext y
      simp [hx]
    · convert hU.isClosed.isOpen_compl using 1
      ext y
      simp [hx]

/-- Common refinement of two clopen partitions. -/
def inf (P Q : ClopenPartition X) : ClopenPartition X where
  rel x y := P.rel x y ∧ Q.rel x y
  iseqv := ⟨fun x ↦ ⟨P.iseqv.refl x, Q.iseqv.refl x⟩,
    fun h ↦ ⟨P.iseqv.symm h.1, Q.iseqv.symm h.2⟩,
    fun h1 h2 ↦ ⟨P.iseqv.trans h1.1 h2.1, Q.iseqv.trans h1.2 h2.2⟩⟩
  isOpen_class x := (P.isOpen_class x).inter (Q.isOpen_class x)

/-- Countable common refinement of clopen partitions on a P-space. -/
def iInf [PSpace X] (P : ℕ → ClopenPartition X) : ClopenPartition X where
  rel x y := ∀ n : ℕ, (P n).rel x y
  iseqv := ⟨fun x n ↦ (P n).iseqv.refl x,
    fun h n ↦ (P n).iseqv.symm (h n),
    fun h1 h2 n ↦ (P n).iseqv.trans (h1 n) (h2 n)⟩
  isOpen_class x := by
    have heq : {y : X | ∀ n : ℕ, (P n).rel x y} = ⋂ n : ℕ, {y : X | (P n).rel x y} := by
      ext y
      simp
    rw [heq]
    exact PSpace.isOpen_iInter _ fun n ↦ (P n).isOpen_class x

end ClopenPartition

/-- Underlying additive group of `FreePGroup X`, namely `X →₀ ZMod 2`. -/
abbrev FreePGroup (X : Type) : Type := X →₀ ZMod 2

namespace FreePGroup

variable {X : Type} [TopologicalSpace X]

/-- Sum of `f` over the `P`-equivalence class of `x`. -/
noncomputable def cellSum (P : ClopenPartition X) (f : FreePGroup X) (x : X) : ZMod 2 := by
  classical
  exact ∑ y ∈ f.support.filter (P.rel x), f y

theorem cellSum_eq_sum_filter {S : Finset X} (P : ClopenPartition X) (f : FreePGroup X)
    (hS : f.support ⊆ S) (x : X) :
    cellSum P f x = by classical exact ∑ y ∈ S.filter (P.rel x), f y := by
  classical
  unfold cellSum
  refine Finset.sum_subset (Finset.filter_subset_filter _ hS) fun y hyS hyNot ↦ ?_
  rw [Finset.mem_filter] at hyS hyNot
  have hnot : y ∉ f.support := fun hmem ↦ hyNot ⟨hmem, hyS.2⟩
  exact Finsupp.notMem_support_iff.mp hnot

theorem cellSum_add (P : ClopenPartition X) (f g : FreePGroup X) (x : X) :
    cellSum P (f + g) x = cellSum P f x + cellSum P g x := by
  classical
  let S := f.support ∪ g.support
  have hfg : (f + g).support ⊆ S := Finsupp.support_add
  rw [cellSum_eq_sum_filter P (f + g) hfg x,
    cellSum_eq_sum_filter P f Finset.subset_union_left x,
    cellSum_eq_sum_filter P g Finset.subset_union_right x]
  rw [← Finset.sum_add_distrib]
  rfl

theorem cellSum_zero (P : ClopenPartition X) (x : X) : cellSum P 0 x = 0 := by
  classical
  simp [cellSum]

theorem cellSum_neg (P : ClopenPartition X) (f : FreePGroup X) (x : X) :
    cellSum P (-f) x = -cellSum P f x := by
  classical
  have h := cellSum_add P f (-f) x
  rw [add_neg_cancel, cellSum_zero] at h
  exact eq_neg_of_add_eq_zero_right h.symm

open Classical in
theorem cellSum_single (P : ClopenPartition X) (a x : X) :
    cellSum P (Finsupp.single a (1 : ZMod 2)) x = if P.rel x a then 1 else 0 := by
  unfold cellSum
  have hsupp : (Finsupp.single a (1 : ZMod 2)).support = {a} := by
    ext y
    simp only [Finsupp.mem_support_iff, Finset.mem_singleton, Finsupp.single_apply]
    by_cases hy : a = y
    · subst hy
      simp
    · simp [hy, Ne.symm hy]
  rw [hsupp]
  by_cases h : P.rel x a
  · have hfilt : ({a} : Finset X).filter (P.rel x) = {a} := by
      ext y
      simp only [Finset.mem_filter, Finset.mem_singleton]
      exact ⟨fun hy ↦ hy.1, fun hy ↦ ⟨hy, hy ▸ h⟩⟩
    rw [hfilt]
    simp [h]
  · have hfilt : ({a} : Finset X).filter (P.rel x) = ∅ := by
      ext y
      simp only [Finset.mem_filter, Finset.mem_singleton, Finset.notMem_empty, iff_false]
      rintro ⟨rfl, hrel⟩
      exact h hrel
    rw [hfilt]
    simp [h]

/-- The basic open subgroup associated to a clopen partition `P`. -/
def openSubgroup (P : ClopenPartition X) : Set (FreePGroup X) :=
  {f | ∀ x : X, cellSum P f x = 0}

theorem zero_mem_openSubgroup (P : ClopenPartition X) : (0 : FreePGroup X) ∈ openSubgroup P :=
  fun x ↦ cellSum_zero P x

theorem add_mem_openSubgroup {P : ClopenPartition X} {f g : FreePGroup X}
    (hf : f ∈ openSubgroup P) (hg : g ∈ openSubgroup P) : f + g ∈ openSubgroup P := fun x ↦ by
  rw [cellSum_add, hf x, hg x, add_zero]

theorem neg_mem_openSubgroup {P : ClopenPartition X} {f : FreePGroup X}
    (hf : f ∈ openSubgroup P) : -f ∈ openSubgroup P := fun x ↦ by
  rw [cellSum_neg, hf x, neg_zero]

theorem openSubgroup_mono {P Q : ClopenPartition X} (hle : ∀ x y, P.rel x y → Q.rel x y) :
    openSubgroup P ⊆ openSubgroup Q := by
  classical
  intro f hf x
  -- Decompose `f.support.filter (Q.rel x)` into `P`-equivalence classes.
  let S : Finset X := f.support.filter (Q.rel x)
  have hS : cellSum Q f x = ∑ y ∈ S, f y := rfl
  rw [hS]
  let setoidP : Setoid X := ⟨P.rel, P.iseqv⟩
  let qmap : X → Quotient setoidP := Quotient.mk setoidP
  rw [← Finset.sum_fiberwise_of_maps_to (s := S) (t := S.image qmap) (g := qmap)
    (fun y hy ↦ Finset.mem_image_of_mem qmap hy)]
  refine Finset.sum_eq_zero fun c hc ↦ ?_
  obtain ⟨z, hzS, rfl⟩ := Finset.mem_image.mp hc
  have hfilt : S.filter (fun y ↦ qmap y = qmap z) = f.support.filter (P.rel z) := by
    ext y
    simp only [S, Finset.mem_filter, qmap, Quotient.eq]
    constructor
    · rintro ⟨⟨hyf, _⟩, hyz⟩
      exact ⟨hyf, P.iseqv.symm hyz⟩
    · rintro ⟨hyf, hzy⟩
      have hxz : Q.rel x z := (Finset.mem_filter.mp hzS).2
      exact ⟨⟨hyf, Q.iseqv.trans hxz (hle z y hzy)⟩, P.iseqv.symm hzy⟩
  rw [hfilt]
  exact hf z

/-- The clopen-partition P-group topology on `FreePGroup X`. -/
@[instance_reducible]
def groupTopology (X : Type) [TopologicalSpace X] : TopologicalSpace (FreePGroup X) where
  IsOpen U := ∀ f ∈ U, ∃ P : ClopenPartition X, ∀ g : FreePGroup X, g - f ∈ openSubgroup P → g ∈ U
  isOpen_univ _ _ := ⟨ClopenPartition.top, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV f hf := by
    obtain ⟨P, hP⟩ := hU f hf.1
    obtain ⟨Q, hQ⟩ := hV f hf.2
    refine ⟨P.inf Q, fun g hg ↦ ⟨hP g ?_, hQ g ?_⟩⟩
    · exact openSubgroup_mono (P := P.inf Q) (Q := P) (fun _ _ h ↦ h.1) hg
    · exact openSubgroup_mono (P := P.inf Q) (Q := Q) (fun _ _ h ↦ h.2) hg
  isOpen_sUnion S hS f hf := by
    obtain ⟨U, hUS, hfU⟩ := mem_sUnion.mp hf
    obtain ⟨P, hP⟩ := hS U hUS f hfU
    exact ⟨P, fun g hg ↦ mem_sUnion.mpr ⟨U, hUS, hP g hg⟩⟩

/-- Local topological space instance for `FreePGroup X`. -/
local instance instTopologicalSpaceFreePGroup : TopologicalSpace (FreePGroup X) := groupTopology X

theorem isOpen_coset (f : FreePGroup X) (P : ClopenPartition X) :
    IsOpen {g : FreePGroup X | g - f ∈ openSubgroup P} := by
  intro g hg
  refine ⟨P, fun h hh ↦ ?_⟩
  change h - f ∈ openSubgroup P
  have hsub : h - f = (h - g) + (g - f) := by abel
  rw [hsub]
  exact add_mem_openSubgroup hh hg

theorem isTopologicalAddGroup : IsTopologicalAddGroup (FreePGroup X) := by
  have hadd : ContinuousAdd (FreePGroup X) := ⟨by
    rw [continuous_iff_continuousAt]
    rintro ⟨f₁, f₂⟩
    rw [ContinuousAt, tendsto_nhds]
    intro U hUo hfU
    obtain ⟨P, hP⟩ := hUo (f₁ + f₂) hfU
    let W₁ : Set (FreePGroup X) := {g | g - f₁ ∈ openSubgroup P}
    let W₂ : Set (FreePGroup X) := {g | g - f₂ ∈ openSubgroup P}
    have hmem : W₁ ×ˢ W₂ ∈ 𝓝 (f₁, f₂) :=
      prod_mem_nhds
        ((isOpen_coset f₁ P).mem_nhds (by simpa [W₁] using zero_mem_openSubgroup P))
        ((isOpen_coset f₂ P).mem_nhds (by simpa [W₂] using zero_mem_openSubgroup P))
    refine Filter.mem_of_superset hmem ?_
    rintro ⟨g₁, g₂⟩ ⟨hg₁, hg₂⟩
    apply hP (g₁ + g₂)
    have hsub : (g₁ + g₂) - (f₁ + f₂) = (g₁ - f₁) + (g₂ - f₂) := by abel
    rw [hsub]
    exact add_mem_openSubgroup hg₁ hg₂⟩
  have hneg : ContinuousNeg (FreePGroup X) := ⟨by
    rw [continuous_iff_continuousAt]
    intro f
    rw [ContinuousAt, tendsto_nhds]
    intro U hUo hfU
    obtain ⟨P, hP⟩ := hUo (-f) hfU
    let W : Set (FreePGroup X) := {g | g - f ∈ openSubgroup P}
    have hmem : W ∈ 𝓝 f :=
      (isOpen_coset f P).mem_nhds (by simpa [W] using zero_mem_openSubgroup P)
    refine Filter.mem_of_superset hmem fun g hg ↦ ?_
    apply hP (-g)
    have hsub : (-g) - (-f) = -(g - f) := by abel
    rw [hsub]
    exact neg_mem_openSubgroup hg⟩
  exact {}

theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure (FreePGroup X) := by
  let _ : IsTopologicalAddGroup (FreePGroup X) := isTopologicalAddGroup
  let instGrp : Group (FreePGroup X) :=
    { mul := (· + ·)
      mul_assoc := add_assoc
      one := 0
      one_mul := zero_add
      mul_one := add_zero
      inv := (- ·)
      inv_mul_cancel := neg_add_cancel }
  have hmul : Continuous (fun p : FreePGroup X × FreePGroup X ↦ instGrp.mul p.1 p.2) :=
    continuous_add
  have hinv : Continuous (fun f : FreePGroup X ↦ instGrp.inv f) := continuous_neg
  have htg : @IsTopologicalGroup (FreePGroup X) _ instGrp :=
    @IsTopologicalGroup.mk (FreePGroup X) _ instGrp ⟨hmul⟩ ⟨hinv⟩
  exact ⟨⟨instGrp, htg⟩⟩

theorem pSpace [PSpace X] : PSpace (FreePGroup X) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  intro f hf
  choose P hP using fun n ↦ hu n f (mem_iInter.mp hf n)
  refine ⟨ClopenPartition.iInf P, fun g hg ↦ mem_iInter.mpr fun n ↦ hP n g ?_⟩
  exact openSubgroup_mono (P := ClopenPartition.iInf P) (Q := P n) (fun _ _ h ↦ h n) hg

theorem t1Space [T2Space X] [RegularSpace X] [PSpace X] : T1Space (FreePGroup X) := by
  classical
  refine ⟨fun f ↦ ?_⟩
  rw [← isOpen_compl_iff]
  intro g hgf
  have hne : g - f ≠ 0 := sub_ne_zero.mpr hgf
  obtain ⟨x, hx⟩ : ∃ x : X, (g - f) x ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hne (Finsupp.ext hall)
  -- Separate `x` from `(g - f).support \ {x}` by a clopen set `U`.
  let F : Finset X := (g - f).support.erase x
  have hFc : IsClosed (F : Set X) := F.finite_toSet.isClosed
  have hxF : x ∉ (F : Set X) := by simp [F]
  obtain ⟨U, hUcl, hxU, hUF⟩ := PSpace.exists_isClopen_subset (hFc.isOpen_compl.mem_nhds hxF)
  refine ⟨ClopenPartition.ofClopen hUcl, fun h hh hhf ↦ ?_⟩
  have hhf' : h = f := hhf
  rw [hhf'] at hh
  have hsum := hh x
  rw [show f - g = -(g - f) by abel, cellSum_neg, neg_eq_zero] at hsum
  have hfilt : (g - f).support.filter ((ClopenPartition.ofClopen hUcl).rel x) = {x} := by
    ext y
    simp only [Finset.mem_filter, Finset.mem_singleton, ClopenPartition.ofClopen, hxU, true_iff]
    constructor
    · rintro ⟨hy, hyU⟩
      by_contra hyx
      have hyF : y ∈ (F : Set X) := Finset.mem_erase.mpr ⟨hyx, hy⟩
      exact hUF hyU hyF
    · rintro rfl
      exact ⟨Finsupp.mem_support_iff.mpr hx, hxU⟩
  have hval : cellSum (ClopenPartition.ofClopen hUcl) (g - f) x = (g - f) x := by
    unfold cellSum
    rw [hfilt]
    simp
  rw [hval] at hsum
  exact hx hsum

/-- Canonical generator map `x ↦ single x 1`. -/
noncomputable def embed (x : X) : FreePGroup X := Finsupp.single x (1 : ZMod 2)

omit [TopologicalSpace X] in
theorem embed_injective : Function.Injective (embed (X := X)) := fun x y h ↦
  (Finsupp.single_left_inj (by decide : (1 : ZMod 2) ≠ 0)).mp h

theorem embed_sub_mem_iff (P : ClopenPartition X) (x y : X) :
    embed y - embed x ∈ openSubgroup P ↔ P.rel x y := by
  classical
  constructor
  · intro h
    have hsum := h x
    unfold embed at hsum
    rw [sub_eq_add_neg, cellSum_add, cellSum_neg, cellSum_single, cellSum_single] at hsum
    simp only [P.iseqv.refl x, ↓reduceIte] at hsum
    by_contra hnot
    simp only [hnot, ↓reduceIte] at hsum
    exact absurd hsum (by decide)
  · intro hxy z
    unfold embed
    rw [sub_eq_add_neg, cellSum_add, cellSum_neg, cellSum_single, cellSum_single]
    by_cases hzx : P.rel z x
    · simp only [hzx, P.iseqv.trans hzx hxy, ↓reduceIte]
      decide
    · have hzy : ¬ P.rel z y := fun h ↦ hzx (P.iseqv.trans h (P.iseqv.symm hxy))
      simp only [hzx, hzy, ↓reduceIte]
      decide

/-- `embed : X → FreePGroup X` is a closed embedding whenever `X` is a regular `T₂` P-space. -/
theorem isClosedEmbedding_embed [T2Space X] [RegularSpace X] [PSpace X] :
    IsClosedEmbedding (embed (X := X)) := by
  classical
  have hcont : Continuous (embed (X := X)) := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨P, hP⟩ := hUo (embed x) hx
    refine ⟨{y | P.rel x y}, fun y hy ↦ hP (embed y) ((embed_sub_mem_iff P x y).mpr hy),
      P.isOpen_class x, P.iseqv.refl x⟩
  have hind : IsInducing (embed (X := X)) := by
    rw [isInducing_iff_nhds]
    intro x
    apply le_antisymm
    · exact hcont.continuousAt.tendsto.le_comap
    · intro U hU
      obtain ⟨V, hVcl, hxV, hVU⟩ := PSpace.exists_isClopen_subset hU
      let P := ClopenPartition.ofClopen hVcl
      let W : Set (FreePGroup X) := {g | g - embed x ∈ openSubgroup P}
      refine Filter.mem_comap.mpr ⟨W, (isOpen_coset (embed x) P).mem_nhds
        (by simpa [W] using zero_mem_openSubgroup P), fun y hy ↦ hVU ?_⟩
      have hrel : P.rel x y := (embed_sub_mem_iff P x y).mp hy
      exact hrel.mp hxV
  have hclosed : IsClosed (range (embed (X := X))) := by
    rw [← isOpen_compl_iff]
    intro f hf
    by_cases hf0 : f = 0
    · subst hf0
      refine ⟨ClopenPartition.top, fun g hg ⟨x, hgx⟩ ↦ ?_⟩
      subst hgx
      have hsum := hg x
      unfold embed at hsum
      rw [sub_zero, cellSum_single] at hsum
      simp only [ClopenPartition.top, ↓reduceIte] at hsum
      exact absurd hsum (by decide)
    · -- Since `f ≠ 0` and `f ∉ range embed`, `f.support` has at least two distinct elements.
      have hne1 : ∀ a : ZMod 2, a ≠ 0 → a = 1 := by decide
      obtain ⟨x₁, hx₁⟩ : ∃ x₁, x₁ ∈ f.support :=
        Finset.ne_empty_iff_nonempty.mp (mt Finsupp.support_eq_empty.mp hf0)
      have hx₁_val : f x₁ = 1 := hne1 (f x₁) (Finsupp.mem_support_iff.mp hx₁)
      have hex₂ : ∃ x₂ ∈ f.support, x₂ ≠ x₁ := by
        by_contra hno
        push Not at hno
        apply hf
        refine ⟨x₁, Finsupp.ext fun y ↦ ?_⟩
        by_cases hy : y = x₁
        · subst hy
          simp [embed, hx₁_val]
        · have hy0 : f y = 0 := by
            by_contra hne
            exact hy (hno y (Finsupp.mem_support_iff.mpr hne))
          simp [embed, Ne.symm hy, hy0]
      obtain ⟨x₂, hx₂, hx₂₁⟩ := hex₂
      have hx₂_val : f x₂ = 1 := hne1 (f x₂) (Finsupp.mem_support_iff.mp hx₂)
      -- Separate `x₁` from `f.support \ {x₁}` and `x₂` from `f.support \ {x₂}` by clopen sets.
      let F₁ : Finset X := f.support.erase x₁
      have hx₁F₁ : x₁ ∉ (F₁ : Set X) := by simp [F₁]
      obtain ⟨U₁, hU₁cl, hx₁U₁, hU₁F⟩ :=
        PSpace.exists_isClopen_subset (F₁.finite_toSet.isClosed.isOpen_compl.mem_nhds hx₁F₁)
      let F₂ : Finset X := f.support.erase x₂
      have hx₂F₂ : x₂ ∉ (F₂ : Set X) := by simp [F₂]
      obtain ⟨U₂, hU₂cl, hx₂U₂, hU₂F⟩ :=
        PSpace.exists_isClopen_subset (F₂.finite_toSet.isClosed.isOpen_compl.mem_nhds hx₂F₂)
      let P : ClopenPartition X :=
        (ClopenPartition.ofClopen hU₁cl).inf (ClopenPartition.ofClopen hU₂cl)
      have hP1 : f.support.filter (P.rel x₁) = {x₁} := by
        ext y
        simp only [Finset.mem_filter, Finset.mem_singleton, P, ClopenPartition.inf,
          ClopenPartition.ofClopen, hx₁U₁, true_iff]
        constructor
        · rintro ⟨hy, ⟨hyU₁, _⟩⟩
          by_contra hyx
          exact hU₁F hyU₁ (Finset.mem_erase.mpr ⟨hyx, hy⟩)
        · rintro rfl
          exact ⟨hx₁, hx₁U₁, Iff.rfl⟩
      have hP2 : f.support.filter (P.rel x₂) = {x₂} := by
        ext y
        simp only [Finset.mem_filter, Finset.mem_singleton, P, ClopenPartition.inf,
          ClopenPartition.ofClopen, hx₂U₂, true_iff]
        constructor
        · rintro ⟨hy, ⟨_, hyU₂⟩⟩
          by_contra hyx
          exact hU₂F hyU₂ (Finset.mem_erase.mpr ⟨hyx, hy⟩)
        · rintro rfl
          exact ⟨hx₂, Iff.rfl, hx₂U₂⟩
      refine ⟨P, fun g hg ⟨z, hgz⟩ ↦ ?_⟩
      subst hgz
      have hsum1 : cellSum P (embed z) x₁ = 1 := by
        have h0 := hg x₁
        rw [sub_eq_add_neg, cellSum_add, cellSum_neg] at h0
        have hf1 : cellSum P f x₁ = 1 := by
          unfold cellSum
          rw [hP1]
          simp [hx₁_val]
        rw [hf1] at h0
        exact eq_of_sub_eq_zero (by simpa [sub_eq_add_neg] using h0)
      have hsum2 : cellSum P (embed z) x₂ = 1 := by
        have h0 := hg x₂
        rw [sub_eq_add_neg, cellSum_add, cellSum_neg] at h0
        have hf2 : cellSum P f x₂ = 1 := by
          unfold cellSum
          rw [hP2]
          simp [hx₂_val]
        rw [hf2] at h0
        exact eq_of_sub_eq_zero (by simpa [sub_eq_add_neg] using h0)
      unfold embed at hsum1 hsum2
      rw [cellSum_single] at hsum1 hsum2
      have h1 : P.rel x₁ z := by
        by_contra hn
        simp only [hn, ↓reduceIte] at hsum1
        exact absurd hsum1 (by decide)
      have h2 : P.rel x₂ z := by
        by_contra hn
        simp only [hn, ↓reduceIte] at hsum2
        exact absurd hsum2 (by decide)
      have h12 : P.rel x₁ x₂ := P.iseqv.trans h1 (P.iseqv.symm h2)
      have hx₂U₁ : x₂ ∈ U₁ := h12.1.mp hx₁U₁
      exact hU₁F hx₂U₁ (Finset.mem_erase.mpr ⟨hx₂₁, hx₂⟩)
  exact ⟨⟨hind, embed_injective⟩, hclosed⟩

end FreePGroup

/-! ### Part 3: Witness P-group resolving all 22 P4C2 problems -/

/-- Sum of `PPlank` and `RudinDowker.Space`. -/
abbrev BaseSum : Type := PPlank ⊕ RudinDowker.Space

private theorem pSpace_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PSpace X] [PSpace Y] : PSpace (X ⊕ Y) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  rw [isOpen_sum_iff]
  constructor
  · rw [preimage_iInter]
    exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_sum_iff.mp (hu n)).1
  · rw [preimage_iInter]
    exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_sum_iff.mp (hu n)).2

/-- The P-space abelian topological group `FreePGroup (PPlank ⊕ RudinDowker.Space)`. -/
abbrev WitnessGroup : Type := FreePGroup BaseSum

namespace WitnessGroup

noncomputable instance instTopologicalSpace : TopologicalSpace WitnessGroup :=
  FreePGroup.groupTopology BaseSum

theorem admitsGroup : AdmitsTopologicalGroupStructure WitnessGroup :=
  FreePGroup.admitsTopologicalGroupStructure

theorem completelyRegularSpace : CompletelyRegularSpace WitnessGroup := by
  have : AdmitsTopologicalGroupStructure WitnessGroup := admitsGroup
  exact completelyRegularSpace_of_admitsGroup

theorem pSpace : PSpace WitnessGroup := by
  have : PSpace BaseSum := pSpace_sum
  exact FreePGroup.pSpace

theorem t1Space : T1Space WitnessGroup := by
  have : PSpace BaseSum := pSpace_sum
  exact FreePGroup.t1Space

theorem anticompactSpace : AnticompactSpace WitnessGroup := by
  have : PSpace WitnessGroup := pSpace
  have : T1Space WitnessGroup := t1Space
  refine ⟨fun K hK ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : CountablyCompactSpace K := inferInstance
  have : Finite K := PSpace.finite_of_countablyCompactSpace
  exact Set.toFinite K

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace WitnessGroup := by
  have : PSpace WitnessGroup := pSpace
  have : T1Space WitnessGroup := t1Space
  exact PSpace.sequentiallyDiscreteSpace

theorem not_hasNontrivialConvergentSequence : ¬ HasNontrivialConvergentSequence WitnessGroup := by
  have : AnticompactSpace WitnessGroup := anticompactSpace
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

theorem closedEmbedding_plank :
    IsClosedEmbedding (FreePGroup.embed ∘ (Sum.inl : PPlank → BaseSum)) := by
  have : PSpace BaseSum := pSpace_sum
  exact FreePGroup.isClosedEmbedding_embed.comp IsClosedEmbedding.inl

theorem closedEmbedding_rudin :
    IsClosedEmbedding (FreePGroup.embed ∘ (Sum.inr : RudinDowker.Space → BaseSum)) := by
  have : PSpace BaseSum := pSpace_sum
  exact FreePGroup.isClosedEmbedding_embed.comp IsClosedEmbedding.inr

theorem not_normalSpace : ¬ NormalSpace WitnessGroup := fun h ↦ by
  have : NormalSpace PPlank := closedEmbedding_plank.normalSpace
  exact PPlank.not_normalSpace this

theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace WitnessGroup := fun _ ↦
  not_normalSpace inferInstance

theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace WitnessGroup := fun _ ↦ by
  have : CountablyMetacompactSpace RudinDowker.Space :=
    closedEmbedding_rudin.countablyMetacompactSpace
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace WitnessGroup := fun _ ↦
  not_countablyMetacompactSpace inferInstance

theorem not_metacompactSpace : ¬ MetacompactSpace WitnessGroup := fun _ ↦
  not_countablyMetacompactSpace inferInstance

theorem not_paracompactSpace : ¬ ParacompactSpace WitnessGroup := fun _ ↦
  not_metacompactSpace inferInstance

theorem not_hereditarilyParacompactSpace : ¬ HereditarilyParacompactSpace WitnessGroup :=
  fun h ↦ by
    have : ParacompactSpace (Set.univ : Set WitnessGroup) := h.out Set.univ
    let e : (Set.univ : Set WitnessGroup) ≃ₜ WitnessGroup := Homeomorph.Set.univ WitnessGroup
    have hpara : ParacompactSpace WitnessGroup := ⟨fun α s ho hcov ↦ by
      obtain ⟨β, t, hto, htcov, htlf, htref⟩ :=
        ParacompactSpace.locallyFinite_refinement α (fun a ↦ e ⁻¹' s a)
          (fun a ↦ (ho a).preimage e.continuous)
          (by rw [← preimage_iUnion, hcov, preimage_univ])
      refine ⟨β, fun b ↦ e '' t b, fun b ↦ e.isOpenMap _ (hto b),
        by rw [← image_iUnion, htcov, image_univ, e.surjective.range_eq], ?_, fun b ↦ ?_⟩
      · intro x
        obtain ⟨U, hU, hfin⟩ := htlf (e.symm x)
        refine ⟨e '' U, by simpa using e.isOpenMap.image_mem_nhds hU,
          hfin.subset fun b hb ↦ ?_⟩
        obtain ⟨y, ⟨u, hu, rfl⟩, ⟨v, hv, hev⟩⟩ := hb
        exact ⟨u, hu, e.injective hev.symm ▸ hv⟩
      · obtain ⟨a, ha⟩ := htref b
        exact ⟨a, by rintro _ ⟨y, hy, rfl⟩; exact ha hy⟩⟩
    exact not_paracompactSpace hpara

end WitnessGroup

/-! ### Part 4: Resolution of all 22 `Curated100` P-group open problems -/

/-- `TBE-OP-9509`: topological group, anticompact, not countably metacompact. -/
theorem op9509 : Curated100Frontier9509 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_countablyMetacompactSpace⟩

/-- `TBE-OP-9637`: topological group, P-space, not paracompact. -/
theorem op9637 : Curated100Frontier9637 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_paracompactSpace⟩

/-- `TBE-OP-9748`: topological group, P-space, not normal. -/
theorem op9748 : Curated100Frontier9748 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-9773`: topological group, anticompact, not normal. -/
theorem op9773 : Curated100Frontier9773 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-9775`: topological group, not completely normal, no nontrivial convergent sequence. -/
theorem op9775 : Curated100Frontier9775 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.not_completelyNormalSpace,
    WitnessGroup.not_hasNontrivialConvergentSequence⟩

/-- `TBE-OP-9776`: topological group, P-space, not countably metacompact. -/
theorem op9776 : Curated100Frontier9776 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_countablyMetacompactSpace⟩

/-- `TBE-OP-9820`: topological group, anticompact, not countably paracompact. -/
theorem op9820 : Curated100Frontier9820 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_countablyParacompactSpace⟩

/-- `TBE-OP-9902`: completely regular, P-space, not normal. -/
theorem op9902 : Curated100Frontier9902 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.completelyRegularSpace, WitnessGroup.pSpace,
    WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-9963`: topological group, anticompact, not hereditarily paracompact. -/
theorem op9963 : Curated100Frontier9963 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_hereditarilyParacompactSpace⟩

/-- `TBE-OP-9965`: topological group, P-space, not hereditarily paracompact. -/
theorem op9965 : Curated100Frontier9965 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_hereditarilyParacompactSpace⟩

/-- `TBE-OP-10003`: topological group, P-space, not countably paracompact. -/
theorem op10003 : Curated100Frontier10003 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_countablyParacompactSpace⟩

/-- `TBE-OP-10192`: topological group, not countably paracompact, no nontrivial convergent
sequence. -/
theorem op10192 : Curated100Frontier10192 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup,
    WitnessGroup.not_countablyParacompactSpace, WitnessGroup.not_hasNontrivialConvergentSequence⟩

/-- `TBE-OP-10263`: topological group, anticompact, not metacompact. -/
theorem op10263 : Curated100Frontier10263 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_metacompactSpace⟩

/-- `TBE-OP-10272`: topological group, P-space, not metacompact. -/
theorem op10272 : Curated100Frontier10272 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_metacompactSpace⟩

/-- `TBE-OP-10540`: topological group, sequentially discrete, not countably metacompact. -/
theorem op10540 : Curated100Frontier10540 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.sequentiallyDiscreteSpace,
    WitnessGroup.not_countablyMetacompactSpace⟩

/-- `TBE-OP-10542`: topological group, sequentially discrete, not normal. -/
theorem op10542 : Curated100Frontier10542 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.sequentiallyDiscreteSpace,
    WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-10645`: topological group, sequentially discrete, not completely normal. -/
theorem op10645 : Curated100Frontier10645 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.sequentiallyDiscreteSpace,
    WitnessGroup.not_completelyNormalSpace⟩

/-- `TBE-OP-10646`: topological group, not countably metacompact, no nontrivial convergent
sequence. -/
theorem op10646 : Curated100Frontier10646 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup,
    WitnessGroup.not_countablyMetacompactSpace, WitnessGroup.not_hasNontrivialConvergentSequence⟩

/-- `TBE-OP-10647`: topological group, no nontrivial convergent sequence, not normal. -/
theorem op10647 : Curated100Frontier10647 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup,
    WitnessGroup.not_hasNontrivialConvergentSequence, WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-10808`: topological group, anticompact, not completely normal. -/
theorem op10808 : Curated100Frontier10808 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_completelyNormalSpace⟩

/-- `TBE-OP-10813`: topological group, sequentially discrete, not countably paracompact. -/
theorem op10813 : Curated100Frontier10813 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.sequentiallyDiscreteSpace,
    WitnessGroup.not_countablyParacompactSpace⟩

/-- `TBE-OP-10914`: topological group, P-space, not completely normal. -/
theorem op10914 : Curated100Frontier10914 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_completelyNormalSpace⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesPGroup
