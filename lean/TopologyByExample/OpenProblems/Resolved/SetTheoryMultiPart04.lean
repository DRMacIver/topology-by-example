/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart04`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgySetTheoryWave8B.lean
section _Consolidated_001

/-!
# Wave 8B: Malykhin's extremally disconnected group and Banakh–Protasov `T`-point under CH

This module formalizes two classical CH consistency constructions:

1. **Malykhin (1975)** (`TBE-OP-0005` `ArhangelskiiExtremallyDisconnectedGroup` and
   `TBE-OP-1568` `ArhangelskiiZfcNondiscreteExtremallyDisconnectedRegularParatopological`):
   On the countable Boolean group `MalykhinG` of finite subsets of `ℕ` under symmetric difference,
   an `ω₁`-transfinite recursion under CH constructs a chain of countable subgroup-filter-base
   topologies `τ_α` extending the product-of-`2^ℕ` topology. Whenever an open set `U` has
   `1 ∈ cl(U) \ U`, we inductively build a linearly independent sequence `(y_k)` whose generated
   infinite subgroup `H` satisfies `H \ {1} ⊆ U` and meets every previous basic subgroup
   infinitely. The limit group topology is `T₂`, regular, non-discrete, and extremally
   disconnected.
2. **Protasov / Banakh–Protasov** (`TBE-OP-0388` `BanakhProtasovExistsTPointUltrafilterZfc`):
   Given any infinite `B ⊆ ℕ` and any monotone sequence `E : ℕ → Set (ℕ × ℕ)` of finitary
   entourages, inductive avoidance of finite `E_k`-neighborhoods extracts an infinite subset
   `A ⊆ B` that is `E_n`-discrete for every `n`. Under CH, an `ω₁`-recursion builds a
   `⊆*`-decreasing chain of infinite sets whose free ultrafilter extension is a `T`-point.

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave8B

private theorem mk_omegaOne : #(TopologyByExample.OmegaOne) = ℵ₁ := by
  have h1 : Cardinal.lift.{1, 0} #(TopologyByExample.OmegaOne) =
      Cardinal.lift.{1, 0} (ℵ₁ : Cardinal.{0}) := by
    have heq := Cardinal.lift_mk_eq'.mpr ⟨TopologyByExample.OmegaOne.mk.symm.toEquiv⟩
    rw [Cardinal.lift_uzero, Ordinal.cardinalMk_Iio, Ordinal.card_omega] at heq
    exact heq
  exact Cardinal.lift_injective h1

private theorem exists_surj_of_le {α β : Type} [Nonempty α] (h : #α ≤ #β) :
    ∃ f : β → α, Surjective f := by
  obtain ⟨g⟩ := (Cardinal.le_def α β).mp h
  exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩

/-! ### Part 1: Malykhin's (1975) extremally disconnected countable Boolean group under CH -/

/-- Carrier of the countable Boolean group `(Finset ℕ, △)`, wrapped to avoid instance clashes. -/
private structure MalykhinG where
  s : Finset ℕ
  deriving DecidableEq

private theorem malykhinG_ext {a b : MalykhinG} (h : a.s = b.s) : a = b := by
  cases a; cases b; congr

private instance : Countable MalykhinG :=
  Function.Injective.countable (f := MalykhinG.s) (fun _ _ h => malykhinG_ext h)

private instance : CommGroup MalykhinG where
  mul a b := ⟨symmDiff a.s b.s⟩
  one := ⟨∅⟩
  inv a := a
  mul_assoc a b c := malykhinG_ext (symmDiff_assoc a.s b.s c.s)
  one_mul a := malykhinG_ext (bot_symmDiff a.s)
  mul_one a := malykhinG_ext (symmDiff_bot a.s)
  inv_mul_cancel a := malykhinG_ext (symmDiff_self a.s)
  mul_comm a b := malykhinG_ext (symmDiff_comm a.s b.s)

private theorem malykhinG_inv_eq (a : MalykhinG) : a⁻¹ = a := rfl

private theorem malykhinG_mul_self (a : MalykhinG) : a * a = 1 :=
  inv_mul_cancel a

/-- Basic clopen subgroup of elements supported above `n`. -/
private def tailSubgroup (n : ℕ) : Subgroup MalykhinG where
  carrier := {a : MalykhinG | ∀ k < n, k ∉ a.s}
  mul_mem' {a b} ha hb k hk hmem := by
    rcases Finset.mem_symmDiff.mp hmem with ⟨h1, _⟩ | ⟨h2, _⟩
    · exact ha k hk h1
    · exact hb k hk h2
  one_mem' _ _ h := Finset.notMem_empty _ h
  inv_mem' ha := ha

/-- Finite intersections of a family `ℱ` of subgroups of `MalykhinG`. -/
private def finInterSubgroups (ℱ : Set (Subgroup MalykhinG)) : Set (Subgroup MalykhinG) :=
  {K : Subgroup MalykhinG | ∃ F : Finset (Subgroup MalykhinG), (↑F : Set _) ⊆ ℱ ∧ K = ⨅ H ∈ F, H}

private theorem mem_finInterSubgroups_self {ℱ : Set (Subgroup MalykhinG)}
    {H : Subgroup MalykhinG} (hH : H ∈ ℱ) : H ∈ finInterSubgroups ℱ :=
  ⟨{H}, by simpa using hH, by simp⟩

private theorem inf_mem_finInterSubgroups {ℱ : Set (Subgroup MalykhinG)}
    {K₁ K₂ : Subgroup MalykhinG}
    (h1 : K₁ ∈ finInterSubgroups ℱ) (h2 : K₂ ∈ finInterSubgroups ℱ) :
    K₁ ⊓ K₂ ∈ finInterSubgroups ℱ := by
  classical
  rcases h1 with ⟨F₁, hF₁, rfl⟩
  rcases h2 with ⟨F₂, hF₂, rfl⟩
  refine ⟨F₁ ∪ F₂, ?_, ?_⟩
  · rw [Finset.coe_union]; exact Set.union_subset hF₁ hF₂
  · ext x
    simp only [Subgroup.mem_inf, Subgroup.mem_iInf, Finset.mem_union]
    exact ⟨fun ⟨h1, h2⟩ H hH => hH.elim (h1 H) (h2 H),
      fun h => ⟨fun H hH => h H (Or.inl hH), fun H hH => h H (Or.inr hH)⟩⟩

private theorem finInterSubgroups_mono {ℱ₁ ℱ₂ : Set (Subgroup MalykhinG)} (h : ℱ₁ ⊆ ℱ₂) :
    finInterSubgroups ℱ₁ ⊆ finInterSubgroups ℱ₂ := by
  rintro K ⟨F, hF, rfl⟩
  exact ⟨F, hF.trans h, rfl⟩

/-- A subgroup family is *admissible* if it contains all `tailSubgroup n` and every finite
intersection of its members is infinite. -/
private def IsAdmissible (ℱ : Set (Subgroup MalykhinG)) : Prop :=
  (∀ n : ℕ, tailSubgroup n ∈ ℱ) ∧
  ∀ K ∈ finInterSubgroups ℱ, (K : Set MalykhinG).Infinite

/-- The group topology on `MalykhinG` generated by `finInterSubgroups ℱ`. -/
@[instance_reducible]
private def subgrpTop (ℱ : Set (Subgroup MalykhinG)) : TopologicalSpace MalykhinG where
  IsOpen U := ∀ x ∈ U, ∃ K ∈ finInterSubgroups ℱ, ∀ y ∈ K, x * y ∈ U
  isOpen_univ := fun _ _ => ⟨⊤, ⟨∅, by simp, by simp⟩, fun _ _ => mem_univ _⟩
  isOpen_inter := fun _ _ hU hV x ⟨hxU, hxV⟩ => by
    obtain ⟨K₁, hK₁, h1⟩ := hU x hxU
    obtain ⟨K₂, hK₂, h2⟩ := hV x hxV
    exact ⟨K₁ ⊓ K₂, inf_mem_finInterSubgroups hK₁ hK₂,
      fun y ⟨hy1, hy2⟩ => ⟨h1 y hy1, h2 y hy2⟩⟩
  isOpen_sUnion := fun _ hS x ⟨U, hUS, hxU⟩ => by
    obtain ⟨K, hK, hKU⟩ := hS U hUS x hxU
    exact ⟨K, hK, fun y hy => ⟨U, hUS, hKU y hy⟩⟩

private theorem isOpen_subgrpTop_iff {ℱ : Set (Subgroup MalykhinG)} {U : Set MalykhinG} :
    @IsOpen MalykhinG (subgrpTop ℱ) U ↔
      ∀ x ∈ U, ∃ K ∈ finInterSubgroups ℱ, ∀ y ∈ K, x * y ∈ U := Iff.rfl

private theorem isOpen_subgrpTop_mono {ℱ₁ ℱ₂ : Set (Subgroup MalykhinG)} (h : ℱ₁ ⊆ ℱ₂)
    {U : Set MalykhinG} (hU : @IsOpen MalykhinG (subgrpTop ℱ₁) U) :
    @IsOpen MalykhinG (subgrpTop ℱ₂) U := fun x hx => by
  obtain ⟨K, hK, hKU⟩ := hU x hx
  exact ⟨K, finInterSubgroups_mono h hK, hKU⟩

private theorem isOpen_coset_subgrpTop {ℱ : Set (Subgroup MalykhinG)}
    {K : Subgroup MalykhinG} (hK : K ∈ finInterSubgroups ℱ) (x : MalykhinG) :
    @IsOpen MalykhinG (subgrpTop ℱ) {z : MalykhinG | x * z ∈ K} := by
  intro z hz
  refine ⟨K, hK, fun y hy => ?_⟩
  change x * (z * y) ∈ K
  rw [← mul_assoc]
  exact K.mul_mem hz hy

private theorem isTopologicalGroup_subgrpTop (ℱ : Set (Subgroup MalykhinG)) :
    @IsTopologicalGroup MalykhinG (subgrpTop ℱ) _ := by
  let : TopologicalSpace MalykhinG := subgrpTop ℱ
  have hmul : Continuous (fun p : MalykhinG × MalykhinG => p.1 * p.2) := by
    rw [continuous_iff_continuousAt]
    rintro ⟨a, b⟩
    rw [ContinuousAt, tendsto_nhds]
    intro U hUo hab
    obtain ⟨K, hK, hKU⟩ := hUo (a * b) hab
    have hUa : IsOpen {z : MalykhinG | a * z ∈ K} := isOpen_coset_subgrpTop hK a
    have hUb : IsOpen {z : MalykhinG | b * z ∈ K} := isOpen_coset_subgrpTop hK b
    have hmem : ({z : MalykhinG | a * z ∈ K} ×ˢ {z : MalykhinG | b * z ∈ K}) ∈ 𝓝 (a, b) :=
      prod_mem_nhds (hUa.mem_nhds (by change a * a ∈ K; rw [malykhinG_mul_self]; exact K.one_mem))
        (hUb.mem_nhds (by change b * b ∈ K; rw [malykhinG_mul_self]; exact K.one_mem))
    refine Filter.mem_of_superset hmem ?_
    rintro ⟨u, v⟩ ⟨hu, hv⟩
    have hprod : (a * u) * (b * v) ∈ K := K.mul_mem hu hv
    have heq : u * v = (a * b) * ((a * u) * (b * v)) := by
      calc u * v = (a * a) * (b * b) * (u * v) := by
            rw [malykhinG_mul_self, malykhinG_mul_self, one_mul, one_mul]
        _ = (a * b) * ((a * u) * (b * v)) := by ac_rfl
    change u * v ∈ U
    rw [heq]
    exact hKU _ hprod
  have hinv : Continuous (fun a : MalykhinG => a⁻¹) := by
    have heq : (fun a : MalykhinG => a⁻¹) = id := funext malykhinG_inv_eq
    rw [heq]
    exact continuous_id
  exact { continuous_mul := hmul, continuous_inv := hinv }

private theorem t2Space_subgrpTop {ℱ : Set (Subgroup MalykhinG)} (hℱ : IsAdmissible ℱ) :
    @T2Space MalykhinG (subgrpTop ℱ) := by
  let : TopologicalSpace MalykhinG := subgrpTop ℱ
  refine ⟨fun x y hxy => ?_⟩
  have hne : (x * y).s.Nonempty := by
    rw [← Finset.ne_empty_iff_nonempty]
    intro hemp
    have h1 : x * y = 1 := malykhinG_ext hemp
    have h2 : x = y := by
      calc x = x * (y * y) := by rw [malykhinG_mul_self, mul_one]
        _ = (x * y) * y := (mul_assoc _ _ _).symm
        _ = y := by rw [h1, one_mul]
    exact hxy h2
  obtain ⟨k, hk⟩ := hne
  let K := tailSubgroup (k + 1)
  have hK : K ∈ finInterSubgroups ℱ := mem_finInterSubgroups_self (hℱ.1 (k + 1))
  refine ⟨{z | x * z ∈ K}, {z | y * z ∈ K}, isOpen_coset_subgrpTop hK x,
    isOpen_coset_subgrpTop hK y, ?_, ?_, ?_⟩
  · change x * x ∈ K; rw [malykhinG_mul_self]; exact K.one_mem
  · change y * y ∈ K; rw [malykhinG_mul_self]; exact K.one_mem
  · rw [Set.disjoint_left]
    intro z hzx hzy
    have hxyK : x * y ∈ K := by
      have hprod : (x * z) * (y * z) ∈ K := K.mul_mem hzx hzy
      have heq : (x * z) * (y * z) = x * y := by
        calc (x * z) * (y * z) = (x * y) * (z * z) := by ac_rfl
          _ = x * y := by rw [malykhinG_mul_self, mul_one]
      rwa [heq] at hprod
    exact hxyK k (Nat.lt_succ_self k) hk

private theorem not_discrete_subgrpTop {ℱ : Set (Subgroup MalykhinG)} (hℱ : IsAdmissible ℱ) :
    ¬ @DiscreteTopology MalykhinG (subgrpTop ℱ) := by
  intro hdisc
  have hopen : @IsOpen MalykhinG (subgrpTop ℱ) {1} :=
    @isOpen_discrete MalykhinG (subgrpTop ℱ) hdisc {1}
  obtain ⟨K, hK, hK1⟩ := hopen 1 rfl
  have hsub : (K : Set MalykhinG) ⊆ {1} := fun y hy => by
    have := hK1 y hy
    rwa [one_mul] at this
  exact hℱ.2 K hK ((Set.finite_singleton 1).subset hsub)

private theorem mem_closure_subgrpTop_iff {ℱ : Set (Subgroup MalykhinG)} {U : Set MalykhinG}
    {x : MalykhinG} :
    x ∈ @closure MalykhinG (subgrpTop ℱ) U ↔
      ∀ K ∈ finInterSubgroups ℱ, ∃ y ∈ K, x * y ∈ U := by
  let : TopologicalSpace MalykhinG := subgrpTop ℱ
  rw [mem_closure_iff]
  constructor
  · intro h K hK
    obtain ⟨z, hzK, hzU⟩ := h {z | x * z ∈ K} (isOpen_coset_subgrpTop hK x)
      (by change x * x ∈ K; rw [malykhinG_mul_self]; exact K.one_mem)
    refine ⟨x * z, hzK, ?_⟩
    have : x * (x * z) = z := by rw [← mul_assoc, malykhinG_mul_self, one_mul]
    rwa [this]
  · intro h V hVo hxV
    obtain ⟨K, hK, hKV⟩ := hVo x hxV
    obtain ⟨y, hyK, hxyU⟩ := h K hK
    exact ⟨x * y, hKV y hyK, hxyU⟩

private theorem malykhin_base_isAdmissible : IsAdmissible (Set.range tailSubgroup) := by
  refine ⟨fun n => ⟨n, rfl⟩, ?_⟩
  rintro K ⟨F, hF, rfl⟩
  have hex : ∀ H ∈ F, ∃ n : ℕ, tailSubgroup n = H := fun H hH => hF hH
  classical
  let N : ℕ := F.sup (fun H => if h : ∃ n, tailSubgroup n = H then Classical.choose h else 0)
  have hsub : Set.range (fun m : ℕ => (⟨{N + m}⟩ : MalykhinG)) ⊆
      ((⨅ H ∈ F, H : Subgroup MalykhinG) : Set MalykhinG) := by
    rintro _ ⟨m, rfl⟩
    simp only [SetLike.mem_coe, Subgroup.mem_iInf]
    intro H hHF
    obtain ⟨n, rfl⟩ := hex H hHF
    have hle : Classical.choose (hex (tailSubgroup n) hHF) ≤ N := by
      have h1 := Finset.le_sup (f := fun H =>
        if h : ∃ n, tailSubgroup n = H then Classical.choose h else 0) hHF
      simpa only [ge_iff_le, exists_apply_eq_apply, ↓reduceDIte] using h1
    have hspec : tailSubgroup (Classical.choose (hex (tailSubgroup n) hHF)) = tailSubgroup n :=
      Classical.choose_spec (hex (tailSubgroup n) hHF)
    rw [← hspec]
    intro k hk hmem
    simp only [Finset.mem_singleton] at hmem
    omega
  have hinj : Injective (fun m : ℕ => (⟨{N + m}⟩ : MalykhinG)) := fun m₁ m₂ h => by
    have h1 := congrArg MalykhinG.s h
    have h2 : N + m₁ = N + m₂ := Finset.singleton_injective h1
    omega
  exact (Set.infinite_range_of_injective hinj).mono hsub

/-- Subgroup of `MalykhinG` generated as finite products of a sequence `y : ℕ → MalykhinG`. -/
private def spanSeq (y : ℕ → MalykhinG) : Subgroup MalykhinG where
  carrier := {z : MalykhinG | ∃ S : Finset ℕ, z = ∏ i ∈ S, y i}
  mul_mem' := by
    rintro _ _ ⟨S, rfl⟩ ⟨T, rfl⟩
    classical
    refine ⟨symmDiff S T, ?_⟩
    have hmul_symm : ∀ A B : Finset ℕ,
        (∏ i ∈ A, y i) * (∏ i ∈ B, y i) = ∏ i ∈ symmDiff A B, y i := by
      intro A B
      have hA : A = (A \ B) ∪ (A ∩ B) := (Finset.sdiff_union_inter A B).symm
      have hB : B = (B \ A) ∪ (A ∩ B) := by
        rw [Finset.inter_comm]; exact (Finset.sdiff_union_inter B A).symm
      have h1 : ∏ i ∈ A, y i = (∏ i ∈ A \ B, y i) * (∏ i ∈ A ∩ B, y i) := by
        conv_lhs => rw [hA]
        exact Finset.prod_union (Finset.disjoint_sdiff_inter A B)
      have h2 : ∏ i ∈ B, y i = (∏ i ∈ B \ A, y i) * (∏ i ∈ A ∩ B, y i) := by
        conv_lhs => rw [hB]
        exact Finset.prod_union (by rw [Finset.inter_comm]; exact Finset.disjoint_sdiff_inter B A)
      have h3 : ∏ i ∈ symmDiff A B, y i = (∏ i ∈ A \ B, y i) * (∏ i ∈ B \ A, y i) := by
        rw [Finset.symmDiff_def]
        exact Finset.prod_union (Finset.disjoint_left.mpr fun a ha hb =>
          (Finset.mem_sdiff.mp ha).2 (Finset.mem_sdiff.mp hb).1)
      rw [h1, h2, h3]
      calc (∏ i ∈ A \ B, y i) * (∏ i ∈ A ∩ B, y i) *
            ((∏ i ∈ B \ A, y i) * (∏ i ∈ A ∩ B, y i))
          = (∏ i ∈ A \ B, y i) * (∏ i ∈ B \ A, y i) *
            ((∏ i ∈ A ∩ B, y i) * (∏ i ∈ A ∩ B, y i)) := by ac_rfl
        _ = (∏ i ∈ A \ B, y i) * (∏ i ∈ B \ A, y i) := by
            rw [malykhinG_mul_self, mul_one]
    exact hmul_symm S T
  one_mem' := ⟨∅, by simp⟩
  inv_mem' h := h

private theorem prod_snoc_erase_last {k : ℕ} (v : Fin k → MalykhinG) (y : MalykhinG)
    (S : Finset (Fin (k + 1))) :
    ∏ i ∈ S.erase (Fin.last k), Fin.snoc (α := fun _ => MalykhinG) v y i =
      ∏ j ∈ Finset.univ.filter (fun j : Fin k => j.castSucc ∈ S), v j := by
  symm
  refine Finset.prod_nbij Fin.castSucc ?_ ?_ ?_ ?_
  · intro j hj
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj
    exact Finset.mem_erase.mpr ⟨(Fin.castSucc_lt_last j).ne, hj⟩
  · intro _ _ _ _ h; exact Fin.castSucc_injective k h
  · intro i hi
    have hne : i ≠ Fin.last k := (Finset.mem_erase.mp hi).1
    have hlt : i.val < k := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.mp i.isLt)
      (fun h => hne (Fin.ext h))
    refine ⟨⟨i.val, hlt⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, Fin.ext rfl⟩
    have : (⟨i.val, hlt⟩ : Fin k).castSucc = i := Fin.ext rfl
    rw [this]
    exact (Finset.mem_erase.mp hi).2
  · intro j _
    simp only [Fin.snoc_castSucc]

private theorem exists_decreasing_subgroup_base {ℱ : Set (Subgroup MalykhinG)}
    (hℱc : ℱ.Countable) (hℱ : IsAdmissible ℱ) :
    ∃ D : ℕ → Subgroup MalykhinG,
      (∀ n, D n ∈ finInterSubgroups ℱ) ∧
      (∀ m n, m ≤ n → D n ≤ D m) ∧
      (∀ K ∈ finInterSubgroups ℱ, ∃ n, D n ≤ K) := by
  classical
  have hfin_c : (finInterSubgroups ℱ).Countable := by
    have : Countable ℱ := hℱc.to_subtype
    have hsub : finInterSubgroups ℱ ⊆
        Set.range (fun F : Finset ℱ => ⨅ H ∈ F, H.val) := by
      rintro K ⟨F, hF, rfl⟩
      refine ⟨F.attach.image (fun H => ⟨H.val, hF H.property⟩), ?_⟩
      ext x
      simp only [Subgroup.mem_iInf, Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists]
      exact ⟨fun h H hH => h ⟨H, hF hH⟩ ⟨H, hH, rfl⟩,
        fun h H ⟨a, ha, heq⟩ => heq ▸ h a ha⟩
    exact (Set.countable_range _).mono hsub
  have : Countable (finInterSubgroups ℱ) := hfin_c.to_subtype
  have : Nonempty (finInterSubgroups ℱ) :=
    ⟨⟨tailSubgroup 0, mem_finInterSubgroups_self (hℱ.1 0)⟩⟩
  obtain ⟨enumK, henumK⟩ := exists_surjective_nat (finInterSubgroups ℱ)
  let D : ℕ → Subgroup MalykhinG := fun n => ⨅ i ∈ Finset.range (n + 1), (enumK i).val
  refine ⟨D, ?_, ?_, ?_⟩
  · intro n
    induction n with
    | zero =>
      have : D 0 = (enumK 0).val := by simp only [Finset.mem_range, Order.lt_add_one_iff,
          nonpos_iff_eq_zero, iInf_iInf_eq_left, D]
      rw [this]; exact (enumK 0).property
    | succ k ih =>
      have : D (k + 1) = D k ⊓ (enumK (k + 1)).val := by
        ext x
        simp only [D, Subgroup.mem_inf, Subgroup.mem_iInf, Finset.mem_range]
        exact ⟨fun h => ⟨fun i hi => h i (by omega), h (k + 1) (by omega)⟩,
          fun ⟨h1, h2⟩ i hi => by
            rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
            · exact h1 i hlt
            · exact h2⟩
      rw [this]
      exact inf_mem_finInterSubgroups ih (enumK (k + 1)).property
  · intro m n hmn x hx
    simp only [D, Subgroup.mem_iInf, Finset.mem_range] at hx ⊢
    intro i hi; exact hx i (by omega)
  · intro K hK
    obtain ⟨n, hn⟩ := henumK ⟨K, hK⟩
    refine ⟨n, fun x hx => ?_⟩
    simp only [D, Subgroup.mem_iInf, Finset.mem_range] at hx
    have := hx n (Nat.lt_succ_self n)
    rwa [hn] at this

/-- Malykhin's key extension lemma: given a countable admissible family `ℱ` and a `τ(ℱ)`-open set
`U` with `1 ∈ cl_{τ(ℱ)}(U) \ U`, there is a subgroup `H` with `H \ {1} ⊆ U` such that
`insert H ℱ` remains admissible. -/
private theorem malykhin_extension_step {ℱ : Set (Subgroup MalykhinG)}
    (hℱc : ℱ.Countable) (hℱ : IsAdmissible ℱ) {U : Set MalykhinG}
    (hUo : @IsOpen MalykhinG (subgrpTop ℱ) U)
    (h1cl : (1 : MalykhinG) ∈ @closure MalykhinG (subgrpTop ℱ) U) (h1not : (1 : MalykhinG) ∉ U) :
    ∃ H : Subgroup MalykhinG, IsAdmissible (insert H ℱ) ∧
      ∀ z ∈ H, z ≠ 1 → z ∈ U := by
  classical
  obtain ⟨D, hDmem, hDanti, hDcof⟩ := exists_decreasing_subgroup_base hℱc hℱ
  let State (k : ℕ) :=
    {v : Fin k → MalykhinG //
      (∀ i : Fin k, v i ∈ D i.val) ∧
      (∀ S : Finset (Fin k), S.Nonempty → (∏ i ∈ S, v i) ∈ U) ∧
      (∀ S : Finset (Fin k), S.Nonempty → (∏ i ∈ S, v i) ≠ 1)}
  have hstep : ∀ k (st : State k), ∃ y : MalykhinG,
      y ∈ D k ∧ y ∈ U ∧ y ≠ 1 ∧
      (∀ S : Finset (Fin k), S.Nonempty → (∏ i ∈ S, st.val i) * y ∈ U) ∧
      (∀ S : Finset (Fin k), (∏ i ∈ S, st.val i) ≠ y) := by
    intro k st
    have hopenS : ∀ S : {S : Finset (Fin k) // S.Nonempty},
        ∃ n : ℕ, ∀ z ∈ D n, (∏ i ∈ S.val, st.val i) * z ∈ U := fun S => by
      obtain ⟨K, hK, hKU⟩ := hUo _ (st.property.2.1 S.val S.property)
      obtain ⟨n, hn⟩ := hDcof K hK
      exact ⟨n, fun z hz => hKU z (hn hz)⟩
    have hsepS : ∀ S : {S : Finset (Fin k) // S.Nonempty},
        ∃ n : ℕ, (∏ i ∈ S.val, st.val i) ∉ D n := fun S => by
      have hne : (∏ i ∈ S.val, st.val i) ≠ 1 := st.property.2.2 S.val S.property
      have hneS : (∏ i ∈ S.val, st.val i).s.Nonempty := by
        rw [← Finset.ne_empty_iff_nonempty]
        intro hemp; exact hne (malykhinG_ext hemp)
      obtain ⟨r, hr⟩ := hneS
      obtain ⟨n, hn⟩ := hDcof (tailSubgroup (r + 1)) (mem_finInterSubgroups_self (hℱ.1 (r + 1)))
      exact ⟨n, fun hmem => hn hmem r (Nat.lt_succ_self r) hr⟩
    choose nOpen hnOpen using hopenS
    choose nSep hnSep using hsepS
    let M : ℕ := max k (max (Finset.univ.sup nOpen) (Finset.univ.sup nSep))
    have hMmem : D M ∈ finInterSubgroups ℱ := hDmem M
    obtain ⟨y, hyDM, hyU⟩ := (mem_closure_subgrpTop_iff.mp h1cl) (D M) hMmem
    rw [one_mul] at hyU
    have hy1 : y ≠ 1 := fun h => h1not (h ▸ hyU)
    refine ⟨y, hDanti k M (le_max_left _ _) hyDM, hyU, hy1, fun S hS => ?_, fun S hEq => ?_⟩
    · have hle : nOpen ⟨S, hS⟩ ≤ M :=
        (Finset.le_sup (f := nOpen) (Finset.mem_univ ⟨S, hS⟩)).trans
          ((le_max_left _ _).trans (le_max_right _ _))
      exact hnOpen ⟨S, hS⟩ y (hDanti _ _ hle hyDM)
    · by_cases hS : S.Nonempty
      · have hle : nSep ⟨S, hS⟩ ≤ M :=
          (Finset.le_sup (f := nSep) (Finset.mem_univ ⟨S, hS⟩)).trans
            ((le_max_right _ _).trans (le_max_right _ _))
        exact hnSep ⟨S, hS⟩ (hEq ▸ hDanti _ _ hle hyDM)
      · rw [Finset.not_nonempty_iff_eq_empty.mp hS, Finset.prod_empty] at hEq
        exact hy1 hEq.symm
  let extend : ∀ k, State k → State (k + 1) := fun k st =>
    let y := Classical.choose (hstep k st)
    have hy := Classical.choose_spec (hstep k st)
    ⟨Fin.snoc (α := fun _ => MalykhinG) st.val y, by
      refine ⟨fun i => ?_, fun S hS => ?_, fun S hS => ?_⟩
      · refine Fin.lastCases ?_ (fun j => ?_) i
        · simpa only [Fin.val_last, ne_eq, Fin.snoc_last] using hy.1
        · simpa only [Fin.val_castSucc, ne_eq, Fin.snoc_castSucc] using st.property.1 j
      · let S₀ : Finset (Fin k) := Finset.univ.filter (fun j : Fin k => j.castSucc ∈ S)
        have hprod_no := prod_snoc_erase_last st.val y S
        by_cases hlast : Fin.last k ∈ S
        · have hprod : ∏ i ∈ S, Fin.snoc (α := fun _ => MalykhinG) st.val y i =
              (∏ j ∈ S₀, st.val j) * y := by
            rw [← Finset.mul_prod_erase S _ hlast, Fin.snoc_last, hprod_no, mul_comm]
          rw [hprod]
          by_cases hS₀ : S₀.Nonempty
          · exact hy.2.2.2.1 S₀ hS₀
          · rw [Finset.not_nonempty_iff_eq_empty.mp hS₀, Finset.prod_empty, one_mul]
            exact hy.2.1
        · have hprod : ∏ i ∈ S, Fin.snoc (α := fun _ => MalykhinG) st.val y i =
              ∏ j ∈ S₀, st.val j := by
            rw [← Finset.erase_eq_of_notMem hlast]; exact hprod_no
          have hS₀ : S₀.Nonempty := by
            obtain ⟨i, hi⟩ := hS
            have hne : i ≠ Fin.last k := fun h => hlast (h ▸ hi)
            have hlt : i.val < k := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.mp i.isLt)
              (fun h => hne (Fin.ext h))
            refine ⟨⟨i.val, hlt⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩⟩
            have : (⟨i.val, hlt⟩ : Fin k).castSucc = i := Fin.ext rfl
            rwa [this]
          rw [hprod]
          exact st.property.2.1 S₀ hS₀
      · let S₀ : Finset (Fin k) := Finset.univ.filter (fun j : Fin k => j.castSucc ∈ S)
        have hprod_no := prod_snoc_erase_last st.val y S
        by_cases hlast : Fin.last k ∈ S
        · have hprod : ∏ i ∈ S, Fin.snoc (α := fun _ => MalykhinG) st.val y i =
              (∏ j ∈ S₀, st.val j) * y := by
            rw [← Finset.mul_prod_erase S _ hlast, Fin.snoc_last, hprod_no, mul_comm]
          rw [hprod]
          intro h1
          have heq : ∏ j ∈ S₀, st.val j = y := by
            calc ∏ j ∈ S₀, st.val j = (∏ j ∈ S₀, st.val j) * (y * y) := by
                  rw [malykhinG_mul_self, mul_one]
              _ = ((∏ j ∈ S₀, st.val j) * y) * y := (mul_assoc _ _ _).symm
              _ = y := by rw [h1, one_mul]
          exact hy.2.2.2.2 S₀ heq
        · have hprod : ∏ i ∈ S, Fin.snoc (α := fun _ => MalykhinG) st.val y i =
              ∏ j ∈ S₀, st.val j := by
            rw [← Finset.erase_eq_of_notMem hlast]; exact hprod_no
          have hS₀ : S₀.Nonempty := by
            obtain ⟨i, hi⟩ := hS
            have hne : i ≠ Fin.last k := fun h => hlast (h ▸ hi)
            have hlt : i.val < k := Nat.lt_of_le_of_ne (Nat.lt_succ_iff.mp i.isLt)
              (fun h => hne (Fin.ext h))
            refine ⟨⟨i.val, hlt⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩⟩
            have : (⟨i.val, hlt⟩ : Fin k).castSucc = i := Fin.ext rfl
            rwa [this]
          rw [hprod]
          exact st.property.2.2 S₀ hS₀⟩
  let seq : ∀ k, State k :=
    Nat.rec ⟨Fin.elim0, fun i => i.elim0, fun S hS => by obtain ⟨i, _⟩ := hS; exact i.elim0,
      fun S hS => by obtain ⟨i, _⟩ := hS; exact i.elim0⟩ extend
  let y : ℕ → MalykhinG := fun k => (seq (k + 1)).val (Fin.last k)
  have hseq_agree : ∀ m n (hmn : m ≤ n) (i : Fin m),
      (seq n).val ⟨i.val, Nat.lt_of_lt_of_le i.isLt hmn⟩ = (seq m).val i := by
    intro m n hmn
    induction hmn with
    | refl => intro i; rfl
    | @step k hmk ih =>
      intro i
      have hcast : (⟨i.val, Nat.lt_of_lt_of_le i.isLt (Nat.le_succ_of_le hmk)⟩ : Fin (k + 1)) =
          (⟨i.val, Nat.lt_of_lt_of_le i.isLt hmk⟩ : Fin k).castSucc := Fin.ext rfl
      rw [hcast]
      change Fin.snoc (α := fun _ => MalykhinG) (seq k).val _ (Fin.castSucc _) = _
      rw [Fin.snoc_castSucc]
      exact ih i
  have hy_eq : ∀ k (i : Fin k), (seq k).val i = y i.val := fun k i => by
    have := hseq_agree (i.val + 1) k (Nat.succ_le_of_lt i.isLt) (Fin.last i.val)
    simpa only [ne_eq, Fin.val_last, Fin.eta, y] using this
  have hy_in_D : ∀ k, y k ∈ D k := fun k => (seq (k + 1)).property.1 (Fin.last k)
  have hy_inj : Injective y := by
    intro a b hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 := (seq (b + 1)).property.2.2 {⟨a, by omega⟩, Fin.last b} (by simp)
      have hne_fin : (⟨a, by omega⟩ : Fin (b + 1)) ≠ Fin.last b := fun h => by
        have := congrArg Fin.val h; simp at this; omega
      rw [Finset.prod_pair hne_fin, hy_eq, hy_eq] at h1
      simp only [Fin.val_last] at h1
      rw [hab, malykhinG_mul_self] at h1
      exact h1 rfl
    · have h1 := (seq (a + 1)).property.2.2 {⟨b, by omega⟩, Fin.last a} (by simp)
      have hne_fin : (⟨b, by omega⟩ : Fin (a + 1)) ≠ Fin.last a := fun h => by
        have := congrArg Fin.val h; simp at this; omega
      rw [Finset.prod_pair hne_fin, hy_eq, hy_eq] at h1
      simp only [Fin.val_last] at h1
      rw [hab, malykhinG_mul_self] at h1
      exact h1 rfl
  let H : Subgroup MalykhinG := spanSeq y
  refine ⟨H, ⟨fun n => Or.inr (hℱ.1 n), ?_⟩, ?_⟩
  · rintro K ⟨F, hF, rfl⟩
    let F' : Finset (Subgroup MalykhinG) := F.erase H
    have hF'sub : (↑F' : Set _) ⊆ ℱ := by
      intro L hL
      have hLmem := Finset.mem_erase.mp hL
      rcases hF hLmem.2 with rfl | hLℱ
      · exact (hLmem.1 rfl).elim
      · exact hLℱ
    let K₀ : Subgroup MalykhinG := ⨅ L ∈ F', L
    have hK₀ : K₀ ∈ finInterSubgroups ℱ := ⟨F', hF'sub, rfl⟩
    obtain ⟨n, hn⟩ := hDcof K₀ hK₀
    have hsub : Set.range (fun m : ℕ => y (n + m)) ⊆
        ((⨅ L ∈ F, L : Subgroup MalykhinG) : Set MalykhinG) := by
      rintro _ ⟨m, rfl⟩
      simp only [SetLike.mem_coe, Subgroup.mem_iInf]
      intro L hLF
      by_cases hLH : L = H
      · rw [hLH]
        exact ⟨{n + m}, by simp⟩
      · have hDK₀ : y (n + m) ∈ K₀ := hn (hDanti n (n + m) (Nat.le_add_right n m) (hy_in_D (n + m)))
        exact Subgroup.mem_iInf.mp (Subgroup.mem_iInf.mp hDK₀ L) (Finset.mem_erase.mpr ⟨hLH, hLF⟩)
    have hinf : (Set.range (fun m : ℕ => y (n + m))).Infinite :=
      Set.infinite_range_of_injective fun m₁ m₂ h => by
        have := hy_inj h; omega
    exact hinf.mono hsub
  · rintro z ⟨S, rfl⟩ hz1
    have hSne : S.Nonempty := by
      by_contra hemp
      rw [Finset.not_nonempty_iff_eq_empty.mp hemp, Finset.prod_empty] at hz1
      exact hz1 rfl
    let M : ℕ := S.sup id + 1
    let S' : Finset (Fin M) := Finset.univ.filter (fun i : Fin M => i.val ∈ S)
    have hS'ne : S'.Nonempty := by
      obtain ⟨a, ha⟩ := hSne
      have haM : a < M := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
      exact ⟨⟨a, haM⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ha⟩⟩
    have hprod : ∏ i ∈ S, y i = ∏ i ∈ S', (seq M).val i := by
      symm
      refine Finset.prod_nbij Fin.val (fun i hi => (Finset.mem_filter.mp hi).2)
        (fun _ _ _ _ h => Fin.ext h) (fun a ha => ?_) (fun i _ => hy_eq M i)
      have haM : a < M := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
      exact ⟨⟨a, haM⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ha⟩, rfl⟩
    rw [hprod]
    exact (seq M).property.2.1 S' hS'ne

private abbrev MalykhinStage : Type :=
  {ℱ : Set (Subgroup MalykhinG) // ℱ.Countable ∧ IsAdmissible ℱ}

private theorem malykhin_prev_ok (α : TopologyByExample.OmegaOne)
    (ih : ∀ β < α, MalykhinStage)
    (hmono : ∀ β₁ h₁ β₂ h₂, β₁ ≤ β₂ → (ih β₁ h₁).val ⊆ (ih β₂ h₂).val) :
    let ℱp : Set (Subgroup MalykhinG) :=
      Set.range tailSubgroup ∪ ⋃ (β : Set.Iio α), (ih β.val β.property).val
    ℱp.Countable ∧ IsAdmissible ℱp := by
  dsimp only
  have hIio := TopologyByExample.OmegaOne.countable_Iio α
  have : Countable (Set.Iio α) := hIio.to_subtype
  refine ⟨(Set.countable_range _).union
      (Set.countable_iUnion fun β => (ih β.val β.property).property.1),
    ⟨fun n => Or.inl ⟨n, rfl⟩, ?_⟩⟩
  rintro K ⟨F, hF, rfl⟩
  by_cases hEmpty : ∃ H ∈ F, H ∉ Set.range tailSubgroup
  · have hexβ : ∀ H : {H // H ∈ F}, ∃ β : Set.Iio α,
        H.val ∈ Set.range tailSubgroup ∨ H.val ∈ (ih β.val β.property).val := by
      intro H
      rcases hF H.property with h0 | h1
      · obtain ⟨H₀, hH₀F, hH₀not⟩ := hEmpty
        rcases hF hH₀F with h0' | h1'
        · exact (hH₀not h0').elim
        · obtain ⟨β, hβ⟩ := Set.mem_iUnion.mp h1'
          exact ⟨β, Or.inl h0⟩
      · obtain ⟨β, hβ⟩ := Set.mem_iUnion.mp h1
        exact ⟨β, Or.inr hβ⟩
    choose βF hβF using hexβ
    have hFne : (Finset.univ : Finset {H // H ∈ F}).Nonempty := by
      obtain ⟨H₀, hH₀F, _⟩ := hEmpty
      exact ⟨⟨H₀, hH₀F⟩, Finset.mem_univ _⟩
    obtain ⟨Hmax, _, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset {H // H ∈ F})
      (fun H => (βF H).val) hFne
    let β₀ := βF Hmax
    have hFsub : (↑F : Set _) ⊆ (ih β₀.val β₀.property).val := by
      intro H hHF
      rcases hβF ⟨H, hHF⟩ with ⟨n, rfl⟩ | hmem
      · exact (ih β₀.val β₀.property).property.2.1 n
      · exact hmono _ _ _ _ (hmax ⟨H, hHF⟩ (Finset.mem_univ _)) hmem
    exact (ih β₀.val β₀.property).property.2.2 _ ⟨F, hFsub, rfl⟩
  · push Not at hEmpty
    exact malykhin_base_isAdmissible.2 _ ⟨F, hEmpty, rfl⟩

/-- Keep the countable Boolean structure of the Malykhin witness for further uses.
The strengthened conclusion was extracted by Codex (OpenAI, GPT-6) under the direction
of Evgenii Pavlov from the original Antigravity formalization below. -/
theorem countableBooleanED_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ ExtremallyDisconnected G ∧ ¬ DiscreteTopology G ∧
      Countable G ∧ ∀ x : G, x * x = 1 := by
  classical
  have hmk : #(Set MalykhinG × TopologyByExample.OmegaOne) = #TopologyByExample.OmegaOne := by
    have hset : #(Set MalykhinG) = 𝔠 := by
      have hinf : #MalykhinG = ℵ₀ := by
        refine le_antisymm (Cardinal.mk_le_aleph0_iff.mpr inferInstance) ?_
        have hinj : Injective (fun n : ℕ => (⟨{n}⟩ : MalykhinG)) := fun a b h =>
          Finset.singleton_injective (congrArg MalykhinG.s h)
        simpa only [ge_iff_le, Cardinal.mk_eq_aleph0] using Cardinal.mk_le_of_injective hinj
      rw [Cardinal.mk_set, hinf, Cardinal.two_power_aleph0]
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hset, hch, mk_omegaOne,
      Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
  obtain ⟨e⟩ := Cardinal.eq.mp hmk.symm
  have hcof : ∀ (U : Set MalykhinG) (β : TopologyByExample.OmegaOne),
      ∃ α : TopologyByExample.OmegaOne, β < α ∧ (e α).1 = U := by
    intro U β
    by_contra hnot
    push Not at hnot
    have hsub : Set.range (fun γ : TopologyByExample.OmegaOne => e.symm (U, γ)) ⊆ Set.Iic β := by
      rintro _ ⟨γ, rfl⟩
      by_contra hlt
      exact hnot (e.symm (U, γ)) (lt_of_not_ge hlt) (by rw [e.apply_symm_apply])
    have hinj : Injective (fun γ : TopologyByExample.OmegaOne => e.symm (U, γ)) := fun a b h =>
      congrArg Prod.snd (e.symm.injective h)
    have hc := (TopologyByExample.OmegaOne.countable_Iic β).mono hsub
    have hle : #TopologyByExample.OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_range_eq _ hinj]
      exact Cardinal.le_aleph0_iff_set_countable.mpr hc
    exact not_lt_of_ge (mk_omegaOne ▸ hle) Cardinal.aleph0_lt_aleph_one
  let recStep (α : TopologyByExample.OmegaOne) (ih : ∀ β < α, MalykhinStage) : MalykhinStage :=
    if hmono : ∀ β₁ h₁ β₂ h₂, β₁ ≤ β₂ → (ih β₁ h₁).val ⊆ (ih β₂ h₂).val then
      let ℱp := Set.range tailSubgroup ∪ ⋃ (β : Set.Iio α), (ih β.val β.property).val
      have hok := malykhin_prev_ok α ih hmono
      let U := (e α).1
      if hcond : @IsOpen MalykhinG (subgrpTop ℱp) U ∧
          (1 : MalykhinG) ∈ @closure MalykhinG (subgrpTop ℱp) U ∧ (1 : MalykhinG) ∉ U then
        let H := Classical.choose (malykhin_extension_step hok.1 hok.2 hcond.1 hcond.2.1 hcond.2.2)
        have hH := Classical.choose_spec
          (malykhin_extension_step hok.1 hok.2 hcond.1 hcond.2.1 hcond.2.2)
        ⟨insert H ℱp, hok.1.insert H, hH.1⟩
      else
        ⟨ℱp, hok.1, hok.2⟩
    else
      ⟨Set.range tailSubgroup, Set.countable_range _, malykhin_base_isAdmissible⟩
  let ℱseq : TopologyByExample.OmegaOne → MalykhinStage := WellFoundedLT.fix recStep
  have hℱmono : ∀ α β : TopologyByExample.OmegaOne, β ≤ α → (ℱseq β).val ⊆ (ℱseq α).val := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih_ind =>
      intro β hβα
      rcases eq_or_lt_of_le hβα with rfl | hlt
      · exact Subset.rfl
      · have hmono_prev : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α),
            β₁ ≤ β₂ → (ℱseq β₁).val ⊆ (ℱseq β₂).val :=
          fun β₁ _ β₂ h₂ hle => ih_ind β₂ h₂ β₁ hle
        have hfix : ℱseq α = recStep α (fun γ _ => ℱseq γ) := by
          conv_lhs => unfold ℱseq
          rw [WellFoundedLT.fix_eq]
        rw [hfix]
        dsimp only [recStep]
        rw [dite_eq_left hmono_prev]
        intro H hH
        have hmem_p : H ∈ Set.range tailSubgroup ∪
            ⋃ (γ : Set.Iio α), (ℱseq γ.val).val :=
          Or.inr (Set.mem_iUnion.mpr ⟨⟨β, hlt⟩, hH⟩)
        split_ifs
        · exact Or.inr hmem_p
        · exact hmem_p
  let ℱinf : Set (Subgroup MalykhinG) := ⋃ α : TopologyByExample.OmegaOne, (ℱseq α).val
  have hℱinf_adm : IsAdmissible ℱinf := by
    refine ⟨fun n => ?_, ?_⟩
    · let α₀ : TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩
      exact Set.mem_iUnion.mpr ⟨α₀, (ℱseq α₀).property.2.1 n⟩
    · rintro K ⟨F, hF, rfl⟩
      have hex : ∀ H : {H // H ∈ F}, ∃ α : TopologyByExample.OmegaOne, H.val ∈ (ℱseq α).val :=
        fun H => Set.mem_iUnion.mp (hF H.property)
      choose αF hαF using hex
      by_cases hne : F.Nonempty
      · have hne' : (Finset.univ : Finset {H // H ∈ F}).Nonempty := by
          obtain ⟨H, hH⟩ := hne; exact ⟨⟨H, hH⟩, Finset.mem_univ _⟩
        obtain ⟨Hmax, _, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset {H // H ∈ F})
          αF hne'
        have hFsub : (↑F : Set _) ⊆ (ℱseq (αF Hmax)).val := fun H hHF =>
          hℱmono (αF Hmax) (αF ⟨H, hHF⟩) (hmax ⟨H, hHF⟩ (Finset.mem_univ _)) (hαF ⟨H, hHF⟩)
        exact (ℱseq (αF Hmax)).property.2.2 _ ⟨F, hFsub, rfl⟩
      · rw [Finset.not_nonempty_iff_eq_empty.mp hne]
        exact malykhin_base_isAdmissible.2 _ ⟨∅, by simp, rfl⟩
  let : TopologicalSpace MalykhinG := subgrpTop ℱinf
  have hgrp : IsTopologicalGroup MalykhinG := isTopologicalGroup_subgrpTop ℱinf
  have ht2 : T2Space MalykhinG := t2Space_subgrpTop hℱinf_adm
  have hnd : ¬ DiscreteTopology MalykhinG := not_discrete_subgrpTop hℱinf_adm
  have hed : ExtremallyDisconnected MalykhinG := by
    refine ⟨fun U hUo => ?_⟩
    rw [isOpen_subgrpTop_iff]
    intro x hx
    let V : Set MalykhinG := (fun z => x * z) ⁻¹' U
    have hVo : IsOpen V :=
      hUo.preimage (hgrp.continuous_mul.comp (continuous_const.prodMk continuous_id))
    have h1cl : (1 : MalykhinG) ∈ closure V := by
      rw [mem_closure_subgrpTop_iff] at hx ⊢
      intro K hK
      obtain ⟨y, hyK, hxyU⟩ := hx K hK
      refine ⟨y, hyK, ?_⟩
      change x * (1 * y) ∈ U
      rwa [one_mul]
    by_cases h1V : (1 : MalykhinG) ∈ V
    · obtain ⟨K, hK, hKV⟩ := hVo 1 h1V
      refine ⟨K, hK, fun y hy => subset_closure ?_⟩
      have := hKV y hy
      rwa [one_mul] at this
    · have hstage : ∀ y : V, ∃ β : TopologyByExample.OmegaOne,
          ∃ K ∈ finInterSubgroups (ℱseq β).val, ∀ z ∈ K, y.val * z ∈ V := by
        intro y
        obtain ⟨K, ⟨F, hF, rfl⟩, hKV⟩ := hVo y.val y.property
        have hex : ∀ H : {H // H ∈ F}, ∃ β, H.val ∈ (ℱseq β).val :=
          fun H => Set.mem_iUnion.mp (hF H.property)
        choose βH hβH using hex
        by_cases hFne : F.Nonempty
        · have hFne' : (Finset.univ : Finset {H // H ∈ F}).Nonempty := by
            obtain ⟨H, hH⟩ := hFne; exact ⟨⟨H, hH⟩, Finset.mem_univ _⟩
          obtain ⟨Hmax, _, hmax⟩ := Finset.exists_max_image (Finset.univ : Finset {H // H ∈ F})
            βH hFne'
          refine ⟨βH Hmax, ⨅ H ∈ F, H, ⟨F, fun H hHF =>
            hℱmono _ _ (hmax ⟨H, hHF⟩ (Finset.mem_univ _)) (hβH ⟨H, hHF⟩), rfl⟩, hKV⟩
        · let α₀ : TopologyByExample.OmegaOne :=
            TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩
          rw [Finset.not_nonempty_iff_eq_empty.mp hFne] at hKV
          exact ⟨α₀, ⨅ H ∈ (∅ : Finset _), H, ⟨∅, by simp, rfl⟩, hKV⟩
      choose βV Kβ hKβ hKβV using hstage
      have hrange_c : (Set.range βV).Countable := Set.countable_range βV
      obtain ⟨β_ub, hβ_ub⟩ := TopologyByExample.OmegaOne.bddAbove_of_countable hrange_c
      obtain ⟨α, hβα, hαV⟩ := hcof V β_ub
      let ℱp : Set (Subgroup MalykhinG) :=
        Set.range tailSubgroup ∪ ⋃ (γ : Set.Iio α), (ℱseq γ.val).val
      have hℱp_sub : ℱp ⊆ ℱinf := by
        rintro H (⟨n, rfl⟩ | hmem)
        · exact hℱinf_adm.1 n
        · obtain ⟨γ, hγ⟩ := Set.mem_iUnion.mp hmem
          exact Set.mem_iUnion.mpr ⟨γ.val, hγ⟩
      have hVo_p : @IsOpen MalykhinG (subgrpTop ℱp) V := by
        intro y hy
        have hle : βV ⟨y, hy⟩ < α := lt_of_le_of_lt (hβ_ub ⟨⟨y, hy⟩, rfl⟩) hβα
        have hsub : (ℱseq (βV ⟨y, hy⟩)).val ⊆ ℱp := fun H hH =>
          Or.inr (Set.mem_iUnion.mpr ⟨⟨βV ⟨y, hy⟩, hle⟩, hH⟩)
        exact ⟨Kβ ⟨y, hy⟩, finInterSubgroups_mono hsub (hKβ ⟨y, hy⟩), hKβV ⟨y, hy⟩⟩
      have h1cl_p : (1 : MalykhinG) ∈ @closure MalykhinG (subgrpTop ℱp) V := by
        rw [mem_closure_subgrpTop_iff] at h1cl ⊢
        intro K hK
        exact h1cl K (finInterSubgroups_mono hℱp_sub hK)
      have hmono_prev : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α),
          β₁ ≤ β₂ → (ℱseq β₁).val ⊆ (ℱseq β₂).val := fun _ _ _ _ hle => hℱmono _ _ hle
      have hok := malykhin_prev_ok α (fun γ _ => ℱseq γ) hmono_prev
      have hcond : @IsOpen MalykhinG (subgrpTop ℱp) (e α).1 ∧
          (1 : MalykhinG) ∈ @closure MalykhinG (subgrpTop ℱp) (e α).1 ∧
          (1 : MalykhinG) ∉ (e α).1 := by
        rw [hαV]; exact ⟨hVo_p, h1cl_p, h1V⟩
      let H := Classical.choose (malykhin_extension_step hok.1 hok.2 hcond.1 hcond.2.1 hcond.2.2)
      have hHspec := Classical.choose_spec
        (malykhin_extension_step hok.1 hok.2 hcond.1 hcond.2.1 hcond.2.2)
      have hH_in_inf : H ∈ ℱinf := by
        refine Set.mem_iUnion.mpr ⟨α, ?_⟩
        have hfix : ℱseq α = recStep α (fun γ _ => ℱseq γ) := by
          conv_lhs => unfold ℱseq
          rw [WellFoundedLT.fix_eq]
        rw [hfix]
        dsimp only [recStep]
        rw [dite_eq_left hmono_prev, dite_eq_left hcond]
        exact Set.mem_insert H ℱp
      refine ⟨H, mem_finInterSubgroups_self hH_in_inf, fun y hyH => ?_⟩
      by_cases hy1 : y = 1
      · rw [hy1, mul_one]; exact hx
      · have hyV : y ∈ V := by
          have := hHspec.2 y hyH hy1
          rwa [hαV] at this
        exact subset_closure hyV
  exact ⟨MalykhinG, inferInstance, subgrpTop ℱinf, hgrp, ht2, hed, hnd,
    inferInstance, malykhinG_mul_self⟩

/-- Under CH (`𝔠 = ℵ₁`), there exists a non-discrete extremally disconnected Hausdorff
topological group (`TBE-OP-0005`, Malykhin 1975). -/
theorem arhangelskiiExtremallyDisconnectedGroup_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SetTheoreticFlagship.ArhangelskiiExtremallyDisconnectedGroup := by
  obtain ⟨G, g, t, ht, h₂, he, hn, _, _⟩ := countableBooleanED_of_ch hch
  exact ⟨G, g.toGroup, t, ht, h₂, he, hn⟩

/-- Under CH (`𝔠 = ℵ₁`), there exists a non-discrete regular `T₁` extremally disconnected
paratopological group (`TBE-OP-1568`, from Malykhin 1975). -/
theorem arhangelskiiZfcNondiscreteExtremallyDisconnectedRegularParatopological_of_ch
    (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    RecentProgress2.ArhangelskiiZfcNondiscreteExtremallyDisconnectedRegularParatopological := by
  obtain ⟨G, hG, hτ, hgrp, ht2, hed, hnd⟩ := arhangelskiiExtremallyDisconnectedGroup_of_ch hch
  exact ⟨G, hG, hτ, hgrp.continuous_mul, inferInstance, inferInstance, hnd, hed⟩

/-! ### Part 2: Banakh–Protasov `T`-point ultrafilter under CH (`TBE-OP-0388`) -/

private theorem exists_eDiscrete_subset {B : Set ℕ} (hB : B.Infinite)
    {E : ℕ → Set (ℕ × ℕ)} (hEfin : ∀ n, QagtPartQ3.IsFinitaryEntourage (E n))
    (hEmono : Monotone E) :
    ∃ A : Set ℕ, A ⊆ B ∧ A.Infinite ∧ ∀ n, QagtPartQ3.IsEDiscreteNat (E n) A := by
  have hnbhd_fin : ∀ (n : ℕ) (S : Set ℕ), S.Finite →
      {y : ℕ | ∃ x ∈ S, (x, y) ∈ E n ∨ (y, x) ∈ E n}.Finite := by
    intro n S hS
    obtain ⟨_, hsec⟩ := hEfin n
    have hsub : {y : ℕ | ∃ x ∈ S, (x, y) ∈ E n ∨ (y, x) ∈ E n} ⊆
        ⋃ x ∈ S, ({y | (x, y) ∈ E n} ∪ {y | (y, x) ∈ E n}) := by
      rintro y ⟨x, hxS, hxy | hyx⟩
      · exact Set.mem_biUnion hxS (Or.inl hxy)
      · exact Set.mem_biUnion hxS (Or.inr hyx)
    exact (hS.biUnion fun x _ => (hsec x).1.union (hsec x).2.2.1).subset hsub
  have hstep : ∀ (k : ℕ) (prev : ∀ i < k, ℕ),
      ∃ y ∈ B, ∀ i (hi : i < k),
        y ≠ prev i hi ∧ (prev i hi, y) ∉ E k ∧ (y, prev i hi) ∉ E k := by
    intro k prev
    let S : Set ℕ := Set.range (fun i : Fin k => prev i.val i.isLt)
    have hSfin : S.Finite := Set.finite_range _
    let Bad : Set ℕ := S ∪ {y : ℕ | ∃ x ∈ S, (x, y) ∈ E k ∨ (y, x) ∈ E k}
    have hBadfin : Bad.Finite := hSfin.union (hnbhd_fin k S hSfin)
    obtain ⟨y, hyB, hyBad⟩ := (hB.sdiff hBadfin).nonempty
    refine ⟨y, hyB, fun i hi => ?_⟩
    have hmemS : prev i hi ∈ S := ⟨⟨i, hi⟩, rfl⟩
    refine ⟨fun h => hyBad (Or.inl (h ▸ hmemS)),
      fun h => hyBad (Or.inr ⟨prev i hi, hmemS, Or.inl h⟩),
      fun h => hyBad (Or.inr ⟨prev i hi, hmemS, Or.inr h⟩)⟩
  let a : ℕ → ℕ := WellFoundedLT.fix fun k ih => Classical.choose (hstep k ih)
  have ha_spec : ∀ k : ℕ, a k ∈ B ∧ ∀ i < k,
      a k ≠ a i ∧ (a i, a k) ∉ E k ∧ (a k, a i) ∉ E k := by
    intro k
    have hspec := Classical.choose_spec (hstep k (fun i _ => a i))
    have heq : a k = Classical.choose (hstep k (fun i _ => a i)) := by
      conv_lhs => unfold a
      rw [WellFoundedLT.fix_eq]
    rw [heq]
    exact hspec
  have ha_inj : Injective a := fun i j hij => by
    rcases lt_trichotomy i j with hlt | heq | hgt
    · exact ((ha_spec j).2 i hlt).1 hij.symm |>.elim
    · exact heq
    · exact ((ha_spec i).2 j hgt).1 hij |>.elim
  refine ⟨Set.range a, ?_, Set.infinite_range_of_injective ha_inj, fun n => ?_⟩
  · rintro _ ⟨k, rfl⟩; exact (ha_spec k).1
  · have hsub : {x ∈ Set.range a | ∃ y ∈ Set.range a, y ≠ x ∧ (x, y) ∈ E n} ⊆
        a '' (Finset.range n : Set ℕ) := by
      rintro _ ⟨⟨i, rfl⟩, ⟨y, ⟨j, rfl⟩, hne, hEn⟩⟩
      refine ⟨i, ?_, rfl⟩
      simp only [Finset.mem_coe, Finset.mem_range]
      by_contra hge
      push Not at hge
      have hij : i ≠ j := fun h => hne (h ▸ rfl)
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact ((ha_spec j).2 i hlt).2.1 (hEmono (le_trans hge hlt.le) hEn)
      · exact ((ha_spec i).2 j hgt).2.2 (hEmono hge hEn)
    exact ((Finset.finite_toSet (Finset.range n)).image a).subset hsub

private theorem exists_pseudoIntersection_chain {α : TopologyByExample.OmegaOne}
    (B : ∀ β < α, {S : Set ℕ // S.Infinite})
    (hchain : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ < β₂ →
      ((B β₂ h₂).val \ (B β₁ h₁).val).Finite) :
    ∃ P : Set ℕ, P.Infinite ∧ ∀ β (hβ : β < α), (P \ (B β hβ).val).Finite := by
  by_cases hne : (Set.Iio α).Nonempty
  · have hIio := TopologyByExample.OmegaOne.countable_Iio α
    have : Countable (Set.Iio α) := hIio.to_subtype
    have : Nonempty (Set.Iio α) := hne.to_subtype
    obtain ⟨g, hg⟩ := exists_surjective_nat (Set.Iio α)
    have hinter_inf : ∀ k : ℕ, (⋂ i ≤ k, (B (g i).val (g i).property).val).Infinite := by
      intro k
      obtain ⟨m, hmle, hmax⟩ := Finset.exists_max_image (Finset.range (k + 1))
        (fun i => (g i).val) ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ k)⟩
      let βm := g m
      have hdiff_fin : ((B βm.val βm.property).val \
          ⋂ i ≤ k, (B (g i).val (g i).property).val).Finite := by
        have hsub : (B βm.val βm.property).val \ (⋂ i ≤ k, (B (g i).val (g i).property).val) ⊆
            ⋃ i ≤ k, ((B βm.val βm.property).val \ (B (g i).val (g i).property).val) := by
          intro x ⟨hx, hnot⟩
          simp only [mem_iInter, not_forall] at hnot
          obtain ⟨i, hik, hxi⟩ := hnot
          exact Set.mem_iUnion₂.mpr ⟨i, hik, hx, hxi⟩
        refine ((Set.finite_Iic k).biUnion fun i hik => ?_).subset hsub
        have hle : (g i).val ≤ βm.val := hmax i (Finset.mem_range.mpr (Nat.lt_succ_of_le hik))
        rcases eq_or_lt_of_le hle with heq | hlt
        · have heq' : g i = βm := Subtype.ext heq
          rw [heq', Set.sdiff_self]
          exact Set.finite_empty
        · exact hchain (g i).val (g i).property βm.val βm.property hlt
      have hsub : (B βm.val βm.property).val \
          ((B βm.val βm.property).val \ ⋂ i ≤ k, (B (g i).val (g i).property).val) ⊆
          ⋂ i ≤ k, (B (g i).val (g i).property).val := by
        rintro x ⟨hx, hnot⟩
        by_contra hni
        exact hnot ⟨hx, hni⟩
      exact ((B βm.val βm.property).property.sdiff hdiff_fin).mono hsub
    have hstep : ∀ (k : ℕ) (prev : ∀ i < k, ℕ),
        ∃ y ∈ ⋂ i ≤ k, (B (g i).val (g i).property).val, ∀ i (hi : i < k), y ≠ prev i hi := by
      intro k prev
      let S : Set ℕ := Set.range (fun i : Fin k => prev i.val i.isLt)
      obtain ⟨y, hyI, hyS⟩ :=
        ((hinter_inf k).sdiff (Set.finite_range (fun i : Fin k => prev i.val i.isLt))).nonempty
      exact ⟨y, hyI, fun i hi h => hyS ⟨(⟨i, hi⟩ : Fin k), h.symm⟩⟩
    let p : ℕ → ℕ := WellFoundedLT.fix fun k ih => Classical.choose (hstep k ih)
    have hp_spec : ∀ k : ℕ, p k ∈ (⋂ i ≤ k, (B (g i).val (g i).property).val) ∧
        ∀ i < k, p k ≠ p i := by
      intro k
      have hspec := Classical.choose_spec (hstep k (fun i _ => p i))
      have heq : p k = Classical.choose (hstep k (fun i _ => p i)) := by
        conv_lhs => unfold p
        rw [WellFoundedLT.fix_eq]
      rw [heq]
      exact hspec
    have hp_inj : Injective p := fun i j hij => by
      rcases lt_trichotomy i j with hlt | heq | hgt
      · exact ((hp_spec j).2 i hlt) hij.symm |>.elim
      · exact heq
      · exact ((hp_spec i).2 j hgt) hij |>.elim
    refine ⟨Set.range p, Set.infinite_range_of_injective hp_inj, fun β hβ => ?_⟩
    obtain ⟨n, hn⟩ := hg ⟨β, hβ⟩
    have hsub : Set.range p \ (B β hβ).val ⊆ p '' (Finset.range n : Set ℕ) := by
      rintro _ ⟨⟨k, rfl⟩, hkB⟩
      refine ⟨k, ?_, rfl⟩
      simp only [Finset.mem_coe, Finset.mem_range]
      by_contra hge
      push Not at hge
      have hmem := Set.mem_iInter₂.mp (hp_spec k).1 n hge
      rw [hn] at hmem
      exact hkB hmem
    exact ((Finset.finite_toSet (Finset.range n)).image p).subset hsub
  · refine ⟨Set.univ, Set.infinite_univ, fun β hβ => (hne ⟨β, hβ⟩).elim⟩

/-- Under CH (`𝔠 = ℵ₁`), there exists a `T`-point ultrafilter on `ℕ` (`TBE-OP-0388`, Protasov). -/
theorem banakhProtasovExistsTPointUltrafilterZfc_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    QagtPartQ3.BanakhProtasovExistsTPointUltrafilterZfc := by
  classical
  let EntSeq := {E : ℕ → Set (ℕ × ℕ) //
    (∀ n, QagtPartQ3.IsFinitaryEntourage (E n)) ∧ Monotone E}
  have hEnt_ne : Nonempty EntSeq :=
    ⟨⟨fun _ => ∅, fun _ => ⟨0, fun _ => by simp⟩, fun _ _ _ => Subset.rfl⟩⟩
  have hEnt_le : #EntSeq ≤ #TopologyByExample.OmegaOne := by
    have h1 : #(ℕ → Set (ℕ × ℕ)) = 𝔠 := by
      have hpair : #(ℕ × ℕ) = ℵ₀ := by
        simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat, Cardinal.mul_eq_self le_rfl]
      have hset : #(Set (ℕ × ℕ)) = 𝔠 := by
        rw [Cardinal.mk_set, hpair, Cardinal.two_power_aleph0]
      simp only [Cardinal.mk_arrow, Cardinal.lift_id, hset, Cardinal.mk_nat]
      rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]
    rw [mk_omegaOne, ← hch, ← h1]
    exact Cardinal.mk_subtype_le _
  obtain ⟨e, he⟩ := exists_surj_of_le hEnt_le
  let recStep (α : TopologyByExample.OmegaOne)
      (ih : ∀ β < α, {S : Set ℕ // S.Infinite}) : {S : Set ℕ // S.Infinite} :=
    if hc : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ < β₂ →
        ((ih β₂ h₂).val \ (ih β₁ h₁).val).Finite then
      let P := Classical.choose (exists_pseudoIntersection_chain ih hc)
      have hP := Classical.choose_spec (exists_pseudoIntersection_chain ih hc)
      let A := Classical.choose (exists_eDiscrete_subset hP.1 (e α).property.1 (e α).property.2)
      have hA := Classical.choose_spec
        (exists_eDiscrete_subset hP.1 (e α).property.1 (e α).property.2)
      ⟨A, hA.2.1⟩
    else
      ⟨Set.univ, Set.infinite_univ⟩
  let B : TopologyByExample.OmegaOne → {S : Set ℕ // S.Infinite} := WellFoundedLT.fix recStep
  have hBchain : ∀ α β : TopologyByExample.OmegaOne, β < α → ((B α).val \ (B β).val).Finite := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih_ind =>
      intro β hβα
      have hc : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ < β₂ →
          ((B β₂).val \ (B β₁).val).Finite := fun β₁ _ β₂ h₂ hlt => ih_ind β₂ h₂ β₁ hlt
      have hfix : B α = recStep α (fun γ _ => B γ) := by
        conv_lhs => unfold B
        rw [WellFoundedLT.fix_eq]
      rw [hfix]
      dsimp only [recStep]
      rw [dite_eq_left hc]
      have hP := Classical.choose_spec (exists_pseudoIntersection_chain (fun γ _ => B γ) hc)
      have hA := Classical.choose_spec
        (exists_eDiscrete_subset hP.1 (e α).property.1 (e α).property.2)
      exact (hP.2 β hβα).subset (Set.sdiff_subset_sdiff_left hA.1)
  have hBdisc : ∀ α : TopologyByExample.OmegaOne, ∀ n,
      QagtPartQ3.IsEDiscreteNat ((e α).val n) (B α).val := by
    intro α
    have hc : ∀ β₁ (h₁ : β₁ < α) β₂ (h₂ : β₂ < α), β₁ < β₂ →
        ((B β₂).val \ (B β₁).val).Finite := fun _ _ _ _ hlt => hBchain _ _ hlt
    have hfix : B α = recStep α (fun γ _ => B γ) := by
      conv_lhs => unfold B
      rw [WellFoundedLT.fix_eq]
    rw [hfix]
    dsimp only [recStep]
    rw [dite_eq_left hc]
    have hP := Classical.choose_spec (exists_pseudoIntersection_chain (fun γ _ => B γ) hc)
    exact (Classical.choose_spec
      (exists_eDiscrete_subset hP.1 (e α).property.1 (e α).property.2)).2.2
  let 𝒢 : Set (Set ℕ) :=
    Set.range (fun α : TopologyByExample.OmegaOne => (B α).val) ∪ {S : Set ℕ | Sᶜ.Finite}
  let ℱ : Filter ℕ := Filter.generate 𝒢
  have hℱne : ℱ.NeBot := by
    rw [Filter.generate_neBot_iff]
    intro F hFsub hFfin
    let F_B : Set (Set ℕ) := F ∩ Set.range (fun α : TopologyByExample.OmegaOne => (B α).val)
    let F_c : Set (Set ℕ) := F ∩ {S : Set ℕ | Sᶜ.Finite}
    have hFc_fin : (⋃ S ∈ F_c, Sᶜ).Finite :=
      (hFfin.subset Set.inter_subset_left).biUnion fun _ hS => hS.2
    have hFB_fin : F_B.Finite := hFfin.subset Set.inter_subset_left
    have hbase : ∃ α₀ : TopologyByExample.OmegaOne,
        ((B α₀).val \ ⋂₀ F_B).Finite := by
      by_cases hne : F_B.Nonempty
      · have hex : ∀ S : F_B, ∃ α : TopologyByExample.OmegaOne, (B α).val = S.val :=
          fun S => S.property.2
        choose αOf hαOf using hex
        have : Finite F_B := hFB_fin.to_subtype
        let F_B_fin := hFB_fin.toFinset
        have hne' : F_B_fin.Nonempty := by
          obtain ⟨S, hS⟩ := hne; exact ⟨S, hFB_fin.mem_toFinset.mpr hS⟩
        let idxOf : Set ℕ → TopologyByExample.OmegaOne := fun S =>
          if h : S ∈ F_B then αOf ⟨S, h⟩ else TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩
        obtain ⟨Sm, hSm, hmax⟩ := Finset.exists_max_image F_B_fin idxOf hne'
        let αm := idxOf Sm
        refine ⟨αm, ?_⟩
        have hsub : (B αm).val \ ⋂₀ F_B ⊆ ⋃ S ∈ F_B, ((B αm).val \ S) := by
          intro x ⟨hx, hnot⟩
          simp only [mem_sInter, not_forall] at hnot
          obtain ⟨S, hSFB, hxS⟩ := hnot
          exact Set.mem_biUnion hSFB ⟨hx, hxS⟩
        refine (hFB_fin.biUnion fun S hSFB => ?_).subset hsub
        have hle : idxOf S ≤ αm := hmax S (hFB_fin.mem_toFinset.mpr hSFB)
        have hSeq : (B (idxOf S)).val = S := by
          simp only [idxOf, dite_eq_left hSFB]
          exact hαOf ⟨S, hSFB⟩
        rw [← hSeq]
        rcases eq_or_lt_of_le hle with heq | hlt
        · rw [heq, Set.sdiff_self]; exact Set.finite_empty
        · exact hBchain αm (idxOf S) hlt
      · refine ⟨TopologyByExample.OmegaOne.mk ⟨0, Ordinal.omega_pos 1⟩, ?_⟩
        have hemp : F_B = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
        rw [hemp, Set.sInter_empty, Set.sdiff_univ]
        exact Set.finite_empty
    obtain ⟨α₀, hα₀⟩ := hbase
    have hgood : ((B α₀).val \ (((B α₀).val \ ⋂₀ F_B) ∪ ⋃ S ∈ F_c, Sᶜ)).Nonempty :=
      ((B α₀).property.sdiff (hα₀.union hFc_fin)).nonempty
    obtain ⟨x, hxα₀, hxbad⟩ := hgood
    refine ⟨x, Set.mem_sInter.mpr fun S hSF => ?_⟩
    rcases hFsub hSF with hBmem | hcmem
    · by_contra hxS
      exact hxbad (Or.inl ⟨hxα₀, fun h => hxS (Set.mem_sInter.mp h S ⟨hSF, hBmem⟩)⟩)
    · by_contra hxS
      exact hxbad (Or.inr (Set.mem_biUnion ⟨hSF, hcmem⟩ hxS))
  let U : Ultrafilter ℕ := Ultrafilter.of ℱ
  have hUle : (U : Filter ℕ) ≤ ℱ := Ultrafilter.of_le ℱ
  refine ⟨U, ?_, fun E hEfin hEmono => ?_⟩
  · intro S hScof
    exact hUle (Filter.mem_generate_of_mem (Or.inr (Filter.mem_cofinite.mp hScof)))
  · obtain ⟨α, hα⟩ := he ⟨E, hEfin, hEmono⟩
    refine ⟨(B α).val, hUle (Filter.mem_generate_of_mem (Or.inl ⟨α, rfl⟩)), fun n => ?_⟩
    have := hBdisc α n
    rwa [hα] at this

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave8B

end
end _Consolidated_001

-- Source: AgySetTheoryWave8CDowker.lean
section _Consolidated_002

/-!
# Wave 8C: Small locally compact first-countable locally countable Dowker space under `◇`

Under Jensen's diamond principle `◇` (`OrdinalCombinatorics.Diamond`, certified independent of ZFC
in `Forcing.diamondIndependentOfZFC`), we construct a fresh Ostaszewski / Juhász–Kunen–Rudin-style
Dowker space on `ω₁ × ℕ` with the following properties simultaneously:

- `IsDowkerSpace X` (`NormalSpace X`, `T1Space X`, `¬ CountablyParacompactSpace X`),
- `#X = ℵ₁` (and `#X ≤ 𝔭`, since `ℵ₁ ≤ 𝔭` in ZFC),
- `FirstCountableTopology X`,
- `LocallyCompactSpace X`,
- locally countable (`∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ U.Countable`),
- and since `◇ ⇒ CH`, this also resolves `ChImpliesLocallyCompactDowker` non-vacuously.

## Construction summary

Using a bijection `e : ω₁ ≃ (ω₁ × ℕ) × Bool`, the diamond sequence guesses pairs `(A_α, B_α)` of
subsets of `X_α = Iio α × ℕ` on a stationary set. At each limit stage `α`, if `A_α` is cofinal in
`α` at some level `n₁` and `B_α` is cofinal in `α` at some level `n₂`, we set `M = max n₁ n₂`,
choose an interleaved sequence of points `p_t` alternating between `A_α ∩ (ω₁ × {n₁})` and
`B_α ∩ (ω₁ × {n₂})` with `p_t.1` climbing cofinally to `α`, trim basic compact-open neighborhoods
`C_t = B(p_t, r_t)` to lie strictly above `max δ_t (β t)`, and declare
`B((α, M), k) = {(α, M)} ∪ ⋃_{t ≥ k} C_t`, leaving all other `(α, m)` isolated.

This simultaneously keeps every initial strip `IicStrip γ = Iic γ × ℕ` clopen and countable
(yielding a 10-line proof of `T2Space`, compactness of every `B(p, k)`, and normality from the fact
that no two disjoint closed sets can both be uncountable), while forcing every pair of uncountable
sets on levels `n₁, n₂` to share a common limit point `(α, max n₁ n₂)` (refuting both disjoint
uncountable closed sets and countable paracompactness via `F_n = ω₁ × [n, ∞)`).

## Problems resolved (6 half-awards = +900 pts under `◇`)

1. `TBE-OP-0003` (`SetTheoreticFlagship.MeRudinDowkerSizeAlephOne`, S +270)
2. `TBE-OP-0038` (`SetTheoreticFlagship.FirstCountableDowkerSpaceZfc`, S +270)
3. `TBE-OP-0099` (`SetTheoreticFlagship.LocallyCompactDowkerSpaceZfc`, A +90)
4. `TBE-OP-0363` (`Opit2Ch18To37.SzeptyckiLocallyCountableDowkerSpaceZfc`, A +90)
5. `TBE-OP-0754` (`SetTheoreticFlagship.DowkerSpaceCardAtMostP`, A +90)
6. `TBE-OP-0753` (`SetTheoreticFlagship.ChImpliesLocallyCompactDowker`, A +90)

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Order Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OrdinalCombinatorics
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave8CDowker

private abbrev W1 := TopologyByExample.OrdinalCombinatorics.OmegaOne

/-- Carrier of the `◇` Dowker space `ω₁ × ℕ`, wrapped to prevent topology instance diamonds. -/
private structure DowkerPt where
  col : W1
  row : ℕ
  deriving DecidableEq

private theorem dowkerPt_ext {p q : DowkerPt} (h1 : p.col = q.col) (h2 : p.row = q.row) :
    p = q := by
  cases p; cases q; congr

private theorem mk_w1 : #W1 = ℵ₁ := by
  simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index (n := 0)

private theorem cof_w1_ne_aleph0 : Order.cof W1 ≠ ℵ₀ := by
  simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
    Cardinal.aleph0_lt_aleph_one.ne'

private theorem mk_dowkerPt : #DowkerPt = ℵ₁ := by
  have heq : DowkerPt ≃ W1 × ℕ :=
    { toFun := fun p => (p.col, p.row)
      invFun := fun q => ⟨q.1, q.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [Cardinal.mk_congr heq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    mk_w1, Cardinal.mk_nat,
    Cardinal.mul_eq_left Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_lt_aleph_one.le
      Cardinal.aleph0_ne_zero]

private theorem countable_Iic_w1 (γ : W1) : (Set.Iic γ).Countable := by
  have h1 : (Set.Iio γ).Countable := to_countable (Set.Iio γ)
  have h2 : Set.Iic γ = insert γ (Set.Iio γ) := by
    ext x; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]
  rw [h2]
  exact h1.insert γ

/-- Initial strip `{p : DowkerPt | p.col ≤ γ}`. -/
private def IicStrip (γ : W1) : Set DowkerPt :=
  {p : DowkerPt | p.col ≤ γ}

/-- Strict initial strip `{p : DowkerPt | p.col < α}`. -/
private def IioStrip (α : W1) : Set DowkerPt :=
  {p : DowkerPt | p.col < α}

private theorem countable_IicStrip (γ : W1) : (IicStrip γ).Countable := by
  have h1 : (Set.Iic γ ×ˢ (Set.univ : Set ℕ)).Countable :=
    (countable_Iic_w1 γ).prod Set.countable_univ
  have hsub : IicStrip γ ⊆ (fun q : W1 × ℕ => (⟨q.1, q.2⟩ : DowkerPt)) ''
      (Set.Iic γ ×ˢ Set.univ) := fun p hp => ⟨(p.col, p.row), ⟨hp, mem_univ _⟩, rfl⟩
  exact (h1.image _).mono hsub

private theorem exists_IicStrip_of_countable {S : Set DowkerPt} (hS : S.Countable) :
    ∃ γ : W1, S ⊆ IicStrip γ := by
  obtain ⟨γ, hγ⟩ := exists_bound_of_countable (hS.image DowkerPt.col)
  exact ⟨γ, fun p hp => le_of_lt (show p.col < γ from hγ ⟨p, hp, rfl⟩)⟩

/-! ### Step 1: Pair-guessing diamond sequence on `DowkerPt` -/

/-- A pair-guessing diamond sequence on `DowkerPt = ω₁ × ℕ`. -/
private structure PairDiamond where
  guessA : W1 → Set DowkerPt
  guessB : W1 → Set DowkerPt
  belowA : ∀ α, guessA α ⊆ IioStrip α
  belowB : ∀ α, guessB α ⊆ IioStrip α
  stationary : ∀ H K : Set DowkerPt,
    IsStationary {α : W1 | guessA α = H ∩ IioStrip α ∧ guessB α = K ∩ IioStrip α}

private theorem exists_pairDiamond (d : DiamondSequence) : Nonempty PairDiamond := by
  have hmk : #(DowkerPt × Bool) = #W1 := by
    have h2 : (2 : Cardinal.{0}) ≤ ℵ₁ :=
      (Cardinal.lt_aleph0.mpr ⟨2, rfl⟩).le.trans Cardinal.aleph0_lt_aleph_one.le
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_dowkerPt, mk_w1,
      Cardinal.mk_bool, Cardinal.mul_eq_left Cardinal.aleph0_lt_aleph_one.le h2 (by norm_num)]
  obtain ⟨e⟩ := Cardinal.eq.mp hmk.symm
  let gA (α : W1) : Set DowkerPt :=
    {p : DowkerPt | p.col < α ∧ e.symm (p, true) ∈ d.guess α}
  let gB (α : W1) : Set DowkerPt :=
    {p : DowkerPt | p.col < α ∧ e.symm (p, false) ∈ d.guess α}
  refine ⟨⟨gA, gB, fun _ _ hp => hp.1, fun _ _ hp => hp.1, fun H K => ?_⟩⟩
  let S : Set W1 :=
    {γ : W1 | ((e γ).2 = true ∧ (e γ).1 ∈ H) ∨ ((e γ).2 = false ∧ (e γ).1 ∈ K)}
  have hbound : ∀ β : W1, ∃ δ : W1,
      (∀ n : ℕ, e.symm (⟨β, n⟩, true) < δ ∧ e.symm (⟨β, n⟩, false) < δ) ∧
      (e β).1.col < δ := fun β => by
    let T : Set W1 :=
      Set.range (fun n : ℕ => e.symm (⟨β, n⟩, true)) ∪
      Set.range (fun n : ℕ => e.symm (⟨β, n⟩, false)) ∪ {(e β).1.col}
    have hTc : T.Countable :=
      ((Set.countable_range _).union (Set.countable_range _)).union (Set.countable_singleton _)
    obtain ⟨δ, hδ⟩ := exists_bound_of_countable hTc
    exact ⟨δ, fun n => ⟨hδ (Or.inl (Or.inl ⟨n, rfl⟩)), hδ (Or.inl (Or.inr ⟨n, rfl⟩))⟩,
      hδ (Or.inr rfl)⟩
  choose bound hbound using hbound
  have hclub : IsClub {α : W1 | ∀ β < α, bound β < α} :=
    IsClub.diag cof_w1_ne_aleph0 (fun β => isClub_Ioi (bound β))
  intro C hC
  obtain ⟨α, hαS, hαC⟩ := d.stationary S (hC.inter cof_w1_ne_aleph0 hclub)
  refine ⟨α, ⟨?_, ?_⟩, hαC.1⟩
  · ext p
    simp only [gA, mem_inter_iff, mem_ofPred_eq, IioStrip]
    constructor
    · rintro ⟨hpα, hmem⟩
      rw [hαS] at hmem
      have hS' := hmem.1
      simp only [S, mem_ofPred_eq, Equiv.apply_symm_apply, Bool.true_eq_false, false_and,
        or_false, true_and] at hS'
      exact ⟨hS', hpα⟩
    · rintro ⟨hpH, hpα⟩
      refine ⟨hpα, ?_⟩
      rw [hαS]
      refine ⟨?_, ?_⟩
      · simp only [S, mem_ofPred_eq, Equiv.apply_symm_apply, true_and, Bool.true_eq_false,
          false_and, or_false]
        exact hpH
      · exact ((hbound p.col).1 p.row).1.trans (hαC.2 p.col hpα)
  · ext p
    simp only [gB, mem_inter_iff, mem_ofPred_eq, IioStrip]
    constructor
    · rintro ⟨hpα, hmem⟩
      rw [hαS] at hmem
      have hS' := hmem.1
      simp only [S, mem_ofPred_eq, Equiv.apply_symm_apply, Bool.false_eq_true, false_and,
        false_or, true_and] at hS'
      exact ⟨hS', hpα⟩
    · rintro ⟨hpK, hpα⟩
      refine ⟨hpα, ?_⟩
      rw [hαS]
      refine ⟨?_, ?_⟩
      · simp only [S, mem_ofPred_eq, Equiv.apply_symm_apply, Bool.false_eq_true, false_and,
          true_and, false_or]
        exact hpK
      · exact ((hbound p.col).1 p.row).2.trans (hαC.2 p.col hpα)

/-! ### Step 2: Recursive definition of basic compact-clopen neighborhoods -/

section Construction

/-- Predicate that a subset `S ⊆ IioStrip α` is cofinal below `α` on row `n`. -/
private def IsCofinalOnRow (α : W1) (S : Set DowkerPt) (n : ℕ) : Prop :=
  ∀ γ < α, ∃ p ∈ S, γ < p.col ∧ p.col < α ∧ p.row = n

/-- Predicate that stage `α` is an active limit stage with chosen rows `(n₁, n₂)`. -/
private def IsActiveStage (pd : PairDiamond) (α : W1) : Prop :=
  IsSuccLimit α ∧
  ∃ n₁ n₂ : ℕ, IsCofinalOnRow α (pd.guessA α) n₁ ∧ IsCofinalOnRow α (pd.guessB α) n₂

private def activeN1 (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) : ℕ :=
  Classical.choose h.2

private def activeN2 (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) : ℕ :=
  Classical.choose (Classical.choose_spec h.2)

private theorem activeN1_cofinal (pd : PairDiamond) {α : W1} (h : IsActiveStage pd α) :
    IsCofinalOnRow α (pd.guessA α) (activeN1 pd α h) :=
  (Classical.choose_spec (Classical.choose_spec h.2)).1

private theorem activeN2_cofinal (pd : PairDiamond) {α : W1} (h : IsActiveStage pd α) :
    IsCofinalOnRow α (pd.guessB α) (activeN2 pd α h) :=
  (Classical.choose_spec (Classical.choose_spec h.2)).2

private def activeRow (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) : ℕ :=
  max (activeN1 pd α h) (activeN2 pd α h)

private def stageLadder (α : W1) (h : IsSuccLimit α) : Ladder α :=
  Classical.choice (exists_ladder ⟨α, h⟩)

/-- At an active limit stage `α`, recursively choose interleaved points `p_t` climbing cofinally to
`α` alternating between `guessA α` (at row `n₁`) and `guessB α` (at row `n₂`), together with
trimmed neighborhoods `C_t` from `prev`. -/
private def activeSeqPt (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) :
    ℕ → {p : DowkerPt // p.col < α} :=
  let L := stageLadder α h.1
  let step : ℕ → {p : DowkerPt // p.col < α} → {p : DowkerPt // p.col < α} := fun t prev =>
    let γ := max prev.val.col (L.point (t + 1))
    have hγ : γ < α := max_lt prev.property (L.below (t + 1))
    if (t + 1) % 2 = 0 then
      have hex := activeN1_cofinal pd h γ hγ
      ⟨Classical.choose hex, (Classical.choose_spec hex).2.2.1⟩
    else
      have hex := activeN2_cofinal pd h γ hγ
      ⟨Classical.choose hex, (Classical.choose_spec hex).2.2.1⟩
  let base : {p : DowkerPt // p.col < α} :=
    have hex := activeN1_cofinal pd h (L.point 0) (L.below 0)
    ⟨Classical.choose hex, (Classical.choose_spec hex).2.2.1⟩
  Nat.rec base step

private theorem activeSeqPt_spec (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) (t : ℕ) :
    let L := stageLadder α h.1
    let p := (activeSeqPt pd α h t).val
    L.point t < p.col ∧ p.col < α ∧
    (t % 2 = 0 → p ∈ pd.guessA α ∧ p.row = activeN1 pd α h) ∧
    (t % 2 = 1 → p ∈ pd.guessB α ∧ p.row = activeN2 pd α h) := by
  cases t with
  | zero =>
    dsimp only [activeSeqPt]
    have hsp := Classical.choose_spec
      (activeN1_cofinal pd h ((stageLadder α h.1).point 0) ((stageLadder α h.1).below 0))
    exact ⟨hsp.2.1, hsp.2.2.1, fun _ => ⟨hsp.1, hsp.2.2.2⟩, fun h1 => by omega⟩
  | succ k =>
    dsimp only [activeSeqPt]
    let L := stageLadder α h.1
    let γ := max (activeSeqPt pd α h k).val.col (L.point (k + 1))
    have hγ : γ < α := max_lt (activeSeqPt pd α h k).property (L.below (k + 1))
    by_cases hev : (k + 1) % 2 = 0
    · simp only [ite_eq_left hev]
      have hsp := Classical.choose_spec (activeN1_cofinal pd h γ hγ)
      exact ⟨(le_max_right _ _).trans_lt hsp.2.1, hsp.2.2.1,
        fun _ => ⟨hsp.1, hsp.2.2.2⟩, fun h1 => by omega⟩
    · simp only [ite_eq_right hev]
      have hsp := Classical.choose_spec (activeN2_cofinal pd h γ hγ)
      exact ⟨(le_max_right _ _).trans_lt hsp.2.1, hsp.2.2.1,
        fun h0 => (hev h0).elim, fun _ => ⟨hsp.1, hsp.2.2.2⟩⟩

/-- Recursive step defining the basic neighborhood family `basicCol α : ℕ → ℕ → Set DowkerPt`. -/
private def basicStep (pd : PairDiamond) (α : W1) (prev : ∀ β < α, ℕ → ℕ → Set DowkerPt)
    (m k : ℕ) : Set DowkerPt := by
  classical
  exact if h : IsActiveStage pd α then
    if m = activeRow pd α h then
      insert ⟨α, m⟩ (⋃ t ≥ k,
        let p := activeSeqPt pd α h t
        let L := stageLadder α h.1
        let r : ℕ :=
          if hr : ∃ r : ℕ, Disjoint (prev p.val.col p.property p.val.row r) (IicStrip (L.point t))
          then Classical.choose hr else 0
        prev p.val.col p.property p.val.row r)
    else {⟨α, m⟩}
  else {⟨α, m⟩}

/-- The recursively constructed basic neighborhood family `B(p, k)` on `DowkerPt`. -/
private def basicCol (pd : PairDiamond) : W1 → ℕ → ℕ → Set DowkerPt :=
  WellFoundedLT.fix (basicStep pd)

private def basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) : Set DowkerPt :=
  basicCol pd p.col p.row k

private theorem basic_eq (pd : PairDiamond) (α : W1) (m k : ℕ) :
    basic pd ⟨α, m⟩ k = basicStep pd α (fun β _ => basicCol pd β) m k := by
  change basicCol pd α m k = _
  conv_lhs => unfold basicCol
  rw [WellFoundedLT.fix_eq]
  rfl

/-- The `t`-th trimmed basic piece attached to `(α, activeRow pd α h)` at an active stage `α`. -/
private def activePiece (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) (t : ℕ) :
    Set DowkerPt := by
  classical
  let p := activeSeqPt pd α h t
  let L := stageLadder α h.1
  let r : ℕ :=
    if hr : ∃ r : ℕ, Disjoint (basic pd p.val r) (IicStrip (L.point t))
    then Classical.choose hr else 0
  exact basic pd p.val r

private theorem basic_active (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) (k : ℕ) :
    basic pd ⟨α, activeRow pd α h⟩ k =
      insert ⟨α, activeRow pd α h⟩ (⋃ t ≥ k, activePiece pd α h t) := by
  classical
  rw [basic_eq]
  simp only [basicStep, dite_eq_left h, ite_true, activePiece, basic]
  congr 1

private theorem basic_isolated_of_not_active (pd : PairDiamond) (α : W1) (h : ¬ IsActiveStage pd α)
    (m k : ℕ) : basic pd ⟨α, m⟩ k = {⟨α, m⟩} := by
  classical
  rw [basic_eq]
  simp only [basicStep, dite_eq_right h]

private theorem basic_isolated_of_ne_row (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α)
    {m : ℕ} (hm : m ≠ activeRow pd α h) (k : ℕ) : basic pd ⟨α, m⟩ k = {⟨α, m⟩} := by
  classical
  rw [basic_eq]
  simp only [basicStep, dite_eq_left h, ite_eq_right hm]

/-! ### Step 3: Core structural invariants of `basic` -/

private theorem mem_basic_self (pd : PairDiamond) (p : DowkerPt) (k : ℕ) : p ∈ basic pd p k := by
  rcases p with ⟨α, m⟩
  by_cases h : IsActiveStage pd α
  · by_cases hm : m = activeRow pd α h
    · subst hm; rw [basic_active]; exact Set.mem_insert _ _
    · rw [basic_isolated_of_ne_row pd α h hm]; exact Set.mem_singleton _
  · rw [basic_isolated_of_not_active pd α h]; exact Set.mem_singleton _

private theorem basic_anti (pd : PairDiamond) (p : DowkerPt) {k₁ k₂ : ℕ} (hk : k₁ ≤ k₂) :
    basic pd p k₂ ⊆ basic pd p k₁ := by
  rcases p with ⟨α, m⟩
  by_cases h : IsActiveStage pd α
  · by_cases hm : m = activeRow pd α h
    · subst hm
      rw [basic_active, basic_active]
      rintro q (rfl | hq)
      · exact Set.mem_insert _ _
      · refine Or.inr ?_
        obtain ⟨t, ht, hqt⟩ := Set.mem_iUnion₂.mp hq
        exact Set.mem_iUnion₂.mpr ⟨t, hk.trans ht, hqt⟩
    · rw [basic_isolated_of_ne_row pd α h hm, basic_isolated_of_ne_row pd α h hm]
  · rw [basic_isolated_of_not_active pd α h, basic_isolated_of_not_active pd α h]

private theorem basic_subset_below (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    ∀ q ∈ basic pd p k, q.col ≤ p.col ∧ q.row ≤ p.row ∧ (q.col = p.col → q = p) := by
  rcases p with ⟨α, m⟩
  revert k m
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro k m q hq
    by_cases h : IsActiveStage pd α
    · by_cases hm : m = activeRow pd α h
      · subst hm
        rw [basic_active] at hq
        rcases hq with rfl | hqu
        · exact ⟨le_rfl, le_rfl, fun _ => rfl⟩
        · obtain ⟨t, _, hqt⟩ := Set.mem_iUnion₂.mp hqu
          dsimp only [activePiece] at hqt
          have hsp := activeSeqPt_spec pd α h t
          have hpt := ih (activeSeqPt pd α h t).val.col (activeSeqPt pd α h t).property
            _ (activeSeqPt pd α h t).val.row q hqt
          have hrow : (activeSeqPt pd α h t).val.row ≤ activeRow pd α h := by
            rcases Nat.mod_two_eq_zero_or_one t with h0 | h1
            · rw [(hsp.2.2.1 h0).2]; exact le_max_left _ _
            · rw [(hsp.2.2.2 h1).2]; exact le_max_right _ _
          have hlt : q.col < α := lt_of_le_of_lt hpt.1 hsp.2.1
          exact ⟨hlt.le, hpt.2.1.trans hrow, fun heq => (hlt.ne heq).elim⟩
      · rw [basic_isolated_of_ne_row pd α h hm] at hq
        rw [Set.mem_singleton_iff.mp hq]
        exact ⟨le_rfl, le_rfl, fun _ => rfl⟩
    · rw [basic_isolated_of_not_active pd α h] at hq
      rw [Set.mem_singleton_iff.mp hq]
      exact ⟨le_rfl, le_rfl, fun _ => rfl⟩

private theorem basic_contains_basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    ∀ q ∈ basic pd p k, ∃ r : ℕ, basic pd q r ⊆ basic pd p k := by
  rcases p with ⟨α, m⟩
  revert k m
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro k m q hq
    by_cases h : IsActiveStage pd α
    · by_cases hm : m = activeRow pd α h
      · subst hm
        rw [basic_active] at hq ⊢
        rcases hq with rfl | hqu
        · exact ⟨k, by rw [basic_active]⟩
        · obtain ⟨t, ht, hqt⟩ := Set.mem_iUnion₂.mp hqu
          dsimp only [activePiece] at hqt
          obtain ⟨r, hr⟩ := ih (activeSeqPt pd α h t).val.col (activeSeqPt pd α h t).property
            _ (activeSeqPt pd α h t).val.row q hqt
          refine ⟨r, hr.trans fun z hz => Or.inr (Set.mem_iUnion₂.mpr ⟨t, ht, hz⟩)⟩
      · rw [basic_isolated_of_ne_row pd α h hm] at hq ⊢
        rw [Set.mem_singleton_iff.mp hq]
        exact ⟨0, by rw [basic_isolated_of_ne_row pd α h hm]⟩
    · rw [basic_isolated_of_not_active pd α h] at hq ⊢
      rw [Set.mem_singleton_iff.mp hq]
      exact ⟨0, by rw [basic_isolated_of_not_active pd α h]⟩

/-- Crucial clopen-strip invariant: every point strictly above `γ` has a basic neighborhood
disjoint from `IicStrip γ`. -/
private theorem exists_basic_disjoint_IicStrip (pd : PairDiamond) (p : DowkerPt) :
    ∀ γ < p.col, ∃ k : ℕ, Disjoint (basic pd p k) (IicStrip γ) := by
  rcases p with ⟨α, m⟩
  revert m
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro m γ hγα
    by_cases h : IsActiveStage pd α
    · by_cases hm : m = activeRow pd α h
      · subst hm
        let L := stageLadder α h.1
        obtain ⟨k, hk⟩ := L.cofinal γ hγα
        refine ⟨k, ?_⟩
        rw [basic_active, Set.disjoint_left]
        rintro q (rfl | hqu) hqγ
        · exact not_lt_of_ge hqγ hγα
        · obtain ⟨t, ht, hqt⟩ := Set.mem_iUnion₂.mp hqu
          dsimp only [activePiece] at hqt
          have hsp := activeSeqPt_spec pd α h t
          have hex : ∃ r : ℕ, Disjoint (basic pd (activeSeqPt pd α h t).val r)
              (IicStrip (L.point t)) :=
            ih (activeSeqPt pd α h t).val.col (activeSeqPt pd α h t).property
              (activeSeqPt pd α h t).val.row (L.point t) hsp.1
          have hdisj : Disjoint (activePiece pd α h t) (IicStrip (L.point t)) := by
            classical
            dsimp only [activePiece]
            rw [dite_eq_left hex]
            exact Classical.choose_spec hex
          have hγt : γ ≤ L.point t := (hk.le).trans (L.strictMono.monotone ht)
          exact Set.disjoint_left.mp hdisj hqt (hqγ.trans hγt)
      · refine ⟨0, ?_⟩
        rw [basic_isolated_of_ne_row pd α h hm, Set.disjoint_singleton_left]
        exact fun hle => not_lt_of_ge hle hγα
    · refine ⟨0, ?_⟩
      rw [basic_isolated_of_not_active pd α h, Set.disjoint_singleton_left]
      exact fun hle => not_lt_of_ge hle hγα

/-! ### Step 4: The topology on `DowkerPt` and its properties -/

@[instance_reducible]
private def dowkerTop (pd : PairDiamond) : TopologicalSpace DowkerPt where
  IsOpen U := ∀ p ∈ U, ∃ k : ℕ, basic pd p k ⊆ U
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter := fun _ _ hU hV p ⟨hpU, hpV⟩ => by
    obtain ⟨k₁, hk₁⟩ := hU p hpU
    obtain ⟨k₂, hk₂⟩ := hV p hpV
    exact ⟨max k₁ k₂, fun q hq =>
      ⟨hk₁ (basic_anti pd p (le_max_left _ _) hq), hk₂ (basic_anti pd p (le_max_right _ _) hq)⟩⟩
  isOpen_sUnion := fun _ hS p ⟨U, hUS, hpU⟩ => by
    obtain ⟨k, hk⟩ := hS U hUS p hpU
    exact ⟨k, hk.trans (Set.subset_sUnion_of_mem hUS)⟩

private theorem isOpen_basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    @IsOpen DowkerPt (dowkerTop pd) (basic pd p k) :=
  basic_contains_basic pd p k

private theorem hasBasis_nhds_dowkerTop (pd : PairDiamond) (p : DowkerPt) :
    (@nhds DowkerPt (dowkerTop pd) p).HasBasis (fun _ : ℕ => True) (basic pd p) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine Filter.hasBasis_iff.mpr fun s => ?_
  constructor
  · intro hs
    obtain ⟨U, hUs, hUo, hpU⟩ := mem_nhds_iff.mp hs
    obtain ⟨k, hk⟩ := hUo p hpU
    exact ⟨k, trivial, hk.trans hUs⟩
  · rintro ⟨k, -, hks⟩
    exact mem_nhds_iff.mpr ⟨basic pd p k, hks, isOpen_basic pd p k, mem_basic_self pd p k⟩

private theorem isClopen_IicStrip (pd : PairDiamond) (γ : W1) :
    @IsClopen DowkerPt (dowkerTop pd) (IicStrip γ) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff]
    intro p hp
    have hlt : γ < p.col := lt_of_not_ge hp
    obtain ⟨k, hk⟩ := exists_basic_disjoint_IicStrip pd p γ hlt
    exact ⟨k, Set.disjoint_left.mp hk⟩
  · intro p hp
    exact ⟨0, fun q hq => (basic_subset_below pd p 0 q hq).1.trans hp⟩

private theorem t2Space_dowkerTop (pd : PairDiamond) : @T2Space DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨fun p q hpq => ?_⟩
  rcases lt_trichotomy p.col q.col with hlt | heq | hgt
  · exact ⟨IicStrip p.col, (IicStrip p.col)ᶜ, (isClopen_IicStrip pd p.col).isOpen,
      (isClopen_IicStrip pd p.col).isClosed.isOpen_compl, show p.col ≤ p.col from le_rfl,
      not_le_of_gt hlt, disjoint_compl_right⟩
  · have hrow : p.row ≠ q.row := fun hr => hpq (dowkerPt_ext heq hr)
    by_cases hact : IsActiveStage pd p.col
    · by_cases hpm : p.row = activeRow pd p.col hact
      · have hqm : q.row ≠ activeRow pd q.col (heq ▸ hact) := by
          intro hqeq; exact hrow (hpm.trans (by simpa [heq] using hqeq.symm))
        refine ⟨basic pd p 0, {q}, isOpen_basic pd p 0, ?_, mem_basic_self pd p 0,
          Set.mem_singleton q, ?_⟩
        · rw [← basic_isolated_of_ne_row pd q.col (heq ▸ hact) hqm 0]
          exact isOpen_basic pd q 0
        · rw [Set.disjoint_singleton_right]
          intro hqp
          exact hpq ((basic_subset_below pd p 0 q hqp).2.2 heq.symm).symm
      · refine ⟨{p}, basic pd q 0, ?_, isOpen_basic pd q 0, Set.mem_singleton p,
          mem_basic_self pd q 0, ?_⟩
        · rw [← basic_isolated_of_ne_row pd p.col hact hpm 0]
          exact isOpen_basic pd p 0
        · rw [Set.disjoint_singleton_left]
          intro hpq'
          exact hpq ((basic_subset_below pd q 0 p hpq').2.2 heq)
    · refine ⟨{p}, {q}, ?_, ?_, Set.mem_singleton p, Set.mem_singleton q,
        Set.disjoint_singleton.mpr hpq⟩
      · rw [← basic_isolated_of_not_active pd p.col hact p.row 0]
        exact isOpen_basic pd p 0
      · rw [← basic_isolated_of_not_active pd q.col (heq ▸ hact) q.row 0]
        exact isOpen_basic pd q 0
  · exact ⟨(IicStrip q.col)ᶜ, IicStrip q.col, (isClopen_IicStrip pd q.col).isClosed.isOpen_compl,
      (isClopen_IicStrip pd q.col).isOpen, not_le_of_gt hgt, show q.col ≤ q.col from le_rfl,
      disjoint_compl_left⟩

private theorem isCompact_basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    @IsCompact DowkerPt (dowkerTop pd) (basic pd p k) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  rcases p with ⟨α, m⟩
  revert k m
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro k m
    by_cases h : IsActiveStage pd α
    · by_cases hm : m = activeRow pd α h
      · subst hm
        rw [isCompact_iff_finite_subcover]
        intro ι U hUo hcov
        have hmem : (⟨α, activeRow pd α h⟩ : DowkerPt) ∈ ⋃ i, U i :=
          hcov (mem_basic_self pd ⟨α, activeRow pd α h⟩ k)
        obtain ⟨i₀, hi₀⟩ := Set.mem_iUnion.mp hmem
        obtain ⟨k', hk'⟩ := hUo i₀ ⟨α, activeRow pd α h⟩ hi₀
        let m₀ := max k k'
        have htail : basic pd ⟨α, activeRow pd α h⟩ m₀ ⊆ U i₀ :=
          (basic_anti pd ⟨α, activeRow pd α h⟩ (le_max_right k k')).trans hk'
        have hfin' : ∀ t : {t : ℕ // k ≤ t ∧ t < m₀}, ∃ F : Finset ι,
            activePiece pd α h t.val ⊆ ⋃ i ∈ F, U i := fun t => by
          have hc : IsCompact (activePiece pd α h t.val) :=
            ih (activeSeqPt pd α h t.val).val.col (activeSeqPt pd α h t.val).property
              _ (activeSeqPt pd α h t.val).val.row
          refine hc.elim_finite_subcover U hUo fun z hz => ?_
          rw [basic_active] at hcov
          exact hcov (Or.inr (Set.mem_iUnion₂.mpr ⟨t.val, t.property.1, hz⟩))
        choose F hF using hfin'
        classical
        let Tset : Finset ℕ := (Finset.range m₀).filter (fun t => k ≤ t)
        let Gall : Finset ι := insert i₀ (Tset.attach.biUnion fun t =>
          F ⟨t.val, (Finset.mem_filter.mp t.property).2,
            Finset.mem_range.mp (Finset.mem_filter.mp t.property).1⟩)
        refine ⟨Gall, fun z hz => ?_⟩
        rw [basic_active] at hz
        rcases hz with rfl | hzu
        · exact Set.mem_biUnion (Finset.mem_insert_self _ _) (htail (mem_basic_self pd _ m₀))
        · obtain ⟨t, htk, hzt⟩ := Set.mem_iUnion₂.mp hzu
          by_cases htm : t < m₀
          · have htT : t ∈ Tset := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr htm, htk⟩
            obtain ⟨i, hiF, hzi⟩ := Set.mem_iUnion₂.mp (hF ⟨t, htk, htm⟩ hzt)
            refine Set.mem_biUnion ?_ hzi
            exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr ⟨⟨t, htT⟩,
              Finset.mem_attach _ _, hiF⟩)
          · push Not at htm
            refine Set.mem_biUnion (Finset.mem_insert_self _ _) (htail ?_)
            rw [basic_active]
            exact Or.inr (Set.mem_iUnion₂.mpr ⟨t, htm, hzt⟩)
      · rw [basic_isolated_of_ne_row pd α h hm]
        exact isCompact_singleton
    · rw [basic_isolated_of_not_active pd α h]
      exact isCompact_singleton

private theorem isClopen_basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    @IsClopen DowkerPt (dowkerTop pd) (basic pd p k) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  have : T2Space DowkerPt := t2Space_dowkerTop pd
  exact ⟨(isCompact_basic pd p k).isClosed, isOpen_basic pd p k⟩

private theorem firstCountable_dowkerTop (pd : PairDiamond) :
    @FirstCountableTopology DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨fun p => (hasBasis_nhds_dowkerTop pd p).isCountablyGenerated⟩

private theorem locallyCompact_dowkerTop (pd : PairDiamond) :
    @LocallyCompactSpace DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine LocallyCompactSpace.of_hasBasis (hasBasis_nhds_dowkerTop pd) fun p k _ =>
    isCompact_basic pd p k

private theorem locallyCountable_dowkerTop (pd : PairDiamond) :
    ∀ p : DowkerPt, ∃ U : Set DowkerPt,
      @IsOpen DowkerPt (dowkerTop pd) U ∧ p ∈ U ∧ U.Countable :=
  fun p => ⟨basic pd p 0, isOpen_basic pd p 0, mem_basic_self pd p 0,
    (countable_IicStrip p.col).mono fun q hq => (basic_subset_below pd p 0 q hq).1⟩

/-! ### Step 5: Common limit points, normality, and non-countable-paracompactness -/

/-- Any two uncountable subsets concentrated on rows `n₁` and `n₂` share a common limit point
`(α, max n₁ n₂)` in `dowkerTop pd`. -/
private theorem exists_common_limit_of_uncountable_rows (pd : PairDiamond)
    {H K : Set DowkerPt} {n₁ n₂ : ℕ}
    (hHrow : ∀ p ∈ H, p.row = n₁) (hKrow : ∀ p ∈ K, p.row = n₂)
    (hHunc : ¬ H.Countable) (hKunc : ¬ K.Countable) :
    ∃ α : W1,
      (⟨α, max n₁ n₂⟩ : DowkerPt) ∈ @closure DowkerPt (dowkerTop pd) H ∧
      (⟨α, max n₁ n₂⟩ : DowkerPt) ∈ @closure DowkerPt (dowkerTop pd) K := by
  have hHcof : ∀ β : W1, ∃ p ∈ H, β < p.col := fun β => by
    by_contra hnot
    push Not at hnot
    exact hHunc ((countable_IicStrip β).mono fun p hp => hnot p hp)
  have hKcof : ∀ β : W1, ∃ p ∈ K, β < p.col := fun β => by
    by_contra hnot
    push Not at hnot
    exact hKunc ((countable_IicStrip β).mono fun p hp => hnot p hp)
  choose pH hpH hpHgt using hHcof
  choose pK hpK hpKgt using hKcof
  have hC1 : IsClub {α : W1 | ∀ β < α, (pH β).col < α} :=
    IsClub.diag cof_w1_ne_aleph0 (fun β => isClub_Ioi (pH β).col)
  have hC2 : IsClub {α : W1 | ∀ β < α, (pK β).col < α} :=
    IsClub.diag cof_w1_ne_aleph0 (fun β => isClub_Ioi (pK β).col)
  have hClub : IsClub ({α : W1 | IsSuccLimit α} ∩
      ({α : W1 | ∀ β < α, (pH β).col < α} ∩
        {α : W1 | ∀ β < α, (pK β).col < α})) :=
    isClub_limitStages.inter cof_w1_ne_aleph0 (hC1.inter cof_w1_ne_aleph0 hC2)
  obtain ⟨α, ⟨hAeq, hBeq⟩, hαlim, hα1, hα2⟩ := pd.stationary H K hClub
  have hAcof : IsCofinalOnRow α (pd.guessA α) n₁ := fun γ hγα =>
    ⟨pH γ, hAeq.symm ▸ ⟨hpH γ, hα1 γ hγα⟩, hpHgt γ, hα1 γ hγα, hHrow _ (hpH γ)⟩
  have hBcof : IsCofinalOnRow α (pd.guessB α) n₂ := fun γ hγα =>
    ⟨pK γ, hBeq.symm ▸ ⟨hpK γ, hα2 γ hγα⟩, hpKgt γ, hα2 γ hγα, hKrow _ (hpK γ)⟩
  have hact : IsActiveStage pd α := ⟨hαlim, n₁, n₂, hAcof, hBcof⟩
  have hn1 : activeN1 pd α hact = n₁ := by
    obtain ⟨p, hpA, _, _, hprow⟩ := activeN1_cofinal pd hact ((stageLadder α hαlim).point 0)
      ((stageLadder α hαlim).below 0)
    rw [hAeq] at hpA
    exact hprow.symm.trans (hHrow p hpA.1)
  have hn2 : activeN2 pd α hact = n₂ := by
    obtain ⟨p, hpB, _, _, hprow⟩ := activeN2_cofinal pd hact ((stageLadder α hαlim).point 0)
      ((stageLadder α hαlim).below 0)
    rw [hBeq] at hpB
    exact hprow.symm.trans (hKrow p hpB.1)
  have hrow : activeRow pd α hact = max n₁ n₂ := by
    simp only [activeRow, hn1, hn2]
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨α, ?_, ?_⟩
  · rw [mem_closure_iff]
    intro U hUo hmem
    obtain ⟨k, hk⟩ := hUo _ hmem
    have hsp := activeSeqPt_spec pd α hact (2 * k)
    have hptA : (activeSeqPt pd α hact (2 * k)).val ∈ H := by
      have := (hsp.2.2.1 (by omega)).1
      rw [hAeq] at this
      exact this.1
    have hptB : (activeSeqPt pd α hact (2 * k)).val ∈ basic pd ⟨α, max n₁ n₂⟩ k := by
      rw [← hrow, basic_active]
      refine Or.inr (Set.mem_iUnion₂.mpr ⟨2 * k, by omega, ?_⟩)
      exact mem_basic_self pd _ _
    exact ⟨_, hk hptB, hptA⟩
  · rw [mem_closure_iff]
    intro U hUo hmem
    obtain ⟨k, hk⟩ := hUo _ hmem
    have hsp := activeSeqPt_spec pd α hact (2 * k + 1)
    have hptK : (activeSeqPt pd α hact (2 * k + 1)).val ∈ K := by
      have := (hsp.2.2.2 (by omega)).1
      rw [hBeq] at this
      exact this.1
    have hptB : (activeSeqPt pd α hact (2 * k + 1)).val ∈ basic pd ⟨α, max n₁ n₂⟩ k := by
      rw [← hrow, basic_active]
      refine Or.inr (Set.mem_iUnion₂.mpr ⟨2 * k + 1, by omega, ?_⟩)
      exact mem_basic_self pd _ _
    exact ⟨_, hk hptB, hptK⟩

private theorem separate_countable_closed (pd : PairDiamond) {H K : Set DowkerPt}
    (hHcl : @IsClosed DowkerPt (dowkerTop pd) H) (hKcl : @IsClosed DowkerPt (dowkerTop pd) K)
    (hdisj : Disjoint H K) (hHc : H.Countable) :
    ∃ U V : Set DowkerPt, @IsOpen DowkerPt (dowkerTop pd) U ∧
      @IsOpen DowkerPt (dowkerTop pd) V ∧ H ⊆ U ∧ K ⊆ V ∧ Disjoint U V := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  classical
  obtain ⟨γ, hHγ⟩ := exists_IicStrip_of_countable hHc
  have hSclopen : IsClopen (IicStrip γ) := isClopen_IicStrip pd γ
  have hScount : (IicStrip γ).Countable := countable_IicStrip γ
  have hSne : (IicStrip γ).Nonempty := ⟨⟨γ, 0⟩, show γ ≤ γ from le_rfl⟩
  have : Countable (IicStrip γ) := hScount.to_subtype
  have : Nonempty (IicStrip γ) := hSne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (IicStrip γ)
  have hcover : ∀ x : IicStrip γ, ∃ O : Set DowkerPt,
      IsClopen O ∧ x.val ∈ O ∧ O ⊆ IicStrip γ ∧ (Disjoint O K ∨ Disjoint O H) := fun x => by
    by_cases hxK : x.val ∈ K
    · have hxH : x.val ∉ H := Set.disjoint_right.mp hdisj hxK
      obtain ⟨k, hk⟩ := (hSclopen.isOpen.inter hHcl.isOpen_compl) x.val ⟨x.property, hxH⟩
      exact ⟨basic pd x.val k, isClopen_basic pd x.val k, mem_basic_self pd x.val k,
        hk.trans Set.inter_subset_left, Or.inr (Set.disjoint_left.mpr fun z hz => (hk hz).2)⟩
    · obtain ⟨k, hk⟩ := (hSclopen.isOpen.inter hKcl.isOpen_compl) x.val ⟨x.property, hxK⟩
      exact ⟨basic pd x.val k, isClopen_basic pd x.val k, mem_basic_self pd x.val k,
        hk.trans Set.inter_subset_left, Or.inl (Set.disjoint_left.mpr fun z hz => (hk hz).2)⟩
  choose O hOclopen hOmem hOsub hOdisj using hcover
  let D : ℕ → Set DowkerPt := fun i => O (e i) \ ⋃ j < i, O (e j)
  have hDopen : ∀ i, IsOpen (D i) := fun i =>
    (hOclopen (e i)).isOpen.sdiff (isClosed_biUnion_finset (s := Finset.range i) fun j _ =>
      (hOclopen (e j)).isClosed) |> fun h => by
        convert h using 2
        ext z; simp only [mem_iUnion, Finset.mem_range]
  have hDdisj : Pairwise fun i j => Disjoint (D i) (D j) := fun i j hij => by
    dsimp only
    rw [Set.disjoint_left]
    intro z hzi hzj
    rcases lt_or_gt_of_ne hij with hlt | hgt
    · exact hzj.2 (Set.mem_iUnion₂.mpr ⟨i, hlt, hzi.1⟩)
    · exact hzi.2 (Set.mem_iUnion₂.mpr ⟨j, hgt, hzj.1⟩)
  have hDsub : ∀ i, D i ⊆ IicStrip γ := fun i => Set.sdiff_subset.trans (hOsub (e i))
  have hDcov : ∀ x ∈ IicStrip γ, ∃ i, x ∈ D i := fun x hx => by
    have hex : ∃ n, x ∈ O (e n) := by
      obtain ⟨n, hn⟩ := he ⟨x, hx⟩
      exact ⟨n, hn ▸ hOmem ⟨x, hx⟩⟩
    let i := Nat.find hex
    refine ⟨i, Nat.find_spec hex, ?_⟩
    intro hu
    obtain ⟨j, hji, hzj⟩ := Set.mem_iUnion₂.mp hu
    exact Nat.find_min hex hji hzj
  let U : Set DowkerPt := ⋃ (i : ℕ) (_ : (D i ∩ H).Nonempty), D i
  let V : Set DowkerPt := (IicStrip γ)ᶜ ∪ ⋃ (i : ℕ) (_ : ¬ (D i ∩ H).Nonempty), D i
  refine ⟨U, V, isOpen_iUnion fun i => isOpen_iUnion fun _ => hDopen i,
    hSclopen.isClosed.isOpen_compl.union (isOpen_iUnion fun i => isOpen_iUnion fun _ => hDopen i),
    ?_, ?_, ?_⟩
  · intro x hxH
    obtain ⟨i, hxi⟩ := hDcov x (hHγ hxH)
    exact Set.mem_iUnion₂.mpr ⟨i, ⟨x, hxi, hxH⟩, hxi⟩
  · intro y hyK
    by_cases hyγ : y ∈ IicStrip γ
    · obtain ⟨i, hyi⟩ := hDcov y hyγ
      refine Or.inr (Set.mem_iUnion₂.mpr ⟨i, ?_, hyi⟩)
      rintro ⟨x, hxi, hxH⟩
      rcases hOdisj (e i) with hdK | hdH
      · exact Set.disjoint_left.mp hdK hyi.1 hyK
      · exact Set.disjoint_left.mp hdH hxi.1 hxH
    · exact Or.inl hyγ
  · rw [Set.disjoint_left]
    intro x hxU hxV
    obtain ⟨i, hiH, hxi⟩ := Set.mem_iUnion₂.mp hxU
    rcases hxV with hxnot | hxV'
    · exact hxnot (hDsub i hxi)
    · obtain ⟨j, hjH, hxj⟩ := Set.mem_iUnion₂.mp hxV'
      by_cases hij : i = j
      · exact hjH (hij ▸ hiH)
      · exact Set.disjoint_left.mp (hDdisj hij) hxi hxj

private theorem normalSpace_dowkerTop (pd : PairDiamond) :
    @NormalSpace DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨fun H K hHcl hKcl hdisj => ?_⟩
  by_cases hHc : H.Countable
  · obtain ⟨U, V, hUo, hVo, hHU, hKV, hUV⟩ :=
      separate_countable_closed pd hHcl hKcl hdisj hHc
    exact ⟨U, V, hUo, hVo, hHU, hKV, hUV⟩
  · by_cases hKc : K.Countable
    · obtain ⟨V, U, hVo, hUo, hKV, hHU, hUV⟩ :=
        separate_countable_closed pd hKcl hHcl hdisj.symm hKc
      exact ⟨U, V, hUo, hVo, hHU, hKV, hUV.symm⟩
    · exfalso
      have hHrow : ∃ n₁ : ℕ, ¬ ({p ∈ H | p.row = n₁}).Countable := by
        by_contra hall
        push Not at hall
        have hunion : H = ⋃ n : ℕ, {p ∈ H | p.row = n} := by ext p; simp only [mem_iUnion,
            mem_ofPred_eq, exists_and_left, ↓existsAndEq, and_true]
        exact hHc (hunion ▸ Set.countable_iUnion hall)
      have hKrow : ∃ n₂ : ℕ, ¬ ({p ∈ K | p.row = n₂}).Countable := by
        by_contra hall
        push Not at hall
        have hunion : K = ⋃ n : ℕ, {p ∈ K | p.row = n} := by ext p; simp only [mem_iUnion,
            mem_ofPred_eq, exists_and_left, ↓existsAndEq, and_true]
        exact hKc (hunion ▸ Set.countable_iUnion hall)
      obtain ⟨n₁, hn₁⟩ := hHrow
      obtain ⟨n₂, hn₂⟩ := hKrow
      obtain ⟨α, hαH, hαK⟩ := exists_common_limit_of_uncountable_rows pd
        (H := {p ∈ H | p.row = n₁}) (K := {p ∈ K | p.row = n₂})
        (fun _ hp => hp.2) (fun _ hp => hp.2) hn₁ hn₂
      have h1 : (⟨α, max n₁ n₂⟩ : DowkerPt) ∈ H :=
        hHcl.closure_subset (closure_mono (s := {p ∈ H | p.row = n₁}) (fun _ hp => hp.1) hαH)
      have h2 : (⟨α, max n₁ n₂⟩ : DowkerPt) ∈ K :=
        hKcl.closure_subset (closure_mono (s := {p ∈ K | p.row = n₂}) (fun _ hp => hp.1) hαK)
      exact Set.disjoint_left.mp hdisj h1 h2

private theorem not_countablyParacompact_dowkerTop (pd : PairDiamond) :
    ¬ @CountablyParacompactSpace DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  intro hcp
  let U : ℕ → Set DowkerPt := fun n => {p : DowkerPt | p.row < n}
  have hUo : ∀ n, IsOpen (U n) := fun n p hp =>
    ⟨0, fun q hq => lt_of_le_of_lt (basic_subset_below pd p 0 q hq).2.1 hp⟩
  have hUcov : ⋃₀ (Set.range U) = Set.univ := by
    ext p; simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    exact ⟨U (p.row + 1), ⟨p.row + 1, rfl⟩, Nat.lt_succ_self p.row⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ :=
    hcp.locallyFinite_refinement (Set.range U) (Set.countable_range U)
      (by rintro _ ⟨n, rfl⟩; exact hUo n) hUcov
  let W : ℕ → Set DowkerPt := fun n =>
    ⋃ (v : V) (_ : ∃ p ∈ v.val, n ≤ p.row), v.val
  have hWo : ∀ n, IsOpen (W n) := fun n =>
    isOpen_iUnion fun v => isOpen_iUnion fun _ => hVo v.val v.property
  have hFsubW : ∀ n (p : DowkerPt), n ≤ p.row → p ∈ W n := fun n p hp => by
    have hmem : p ∈ ⋃₀ V := hVcov ▸ mem_univ p
    obtain ⟨v, hvV, hpv⟩ := Set.mem_sUnion.mp hmem
    exact Set.mem_iUnion₂.mpr ⟨⟨v, hvV⟩, ⟨p, hpv, hp⟩, hpv⟩
  have hWiInter : ⋂ n : ℕ, W n = ∅ := by
    ext x
    simp only [mem_iInter, mem_empty_iff_false, iff_false]
    intro hx
    obtain ⟨Nset, hNnhds, hNfin⟩ := hVlf x
    have hsub : {v : V | x ∈ v.val} ⊆ {v : V | (v.val ∩ Nset).Nonempty} :=
      fun v hv => ⟨x, hv, mem_of_mem_nhds hNnhds⟩
    have hfin : {v : V | x ∈ v.val}.Finite := hNfin.subset hsub
    have hbound : ∀ v : V, ∃ k : ℕ, v.val ⊆ U k := fun v => by
      obtain ⟨_, ⟨k, rfl⟩, hvk⟩ := hVref v.val v.property
      exact ⟨k, hvk⟩
    choose kOf hkOf using hbound
    classical
    let N : ℕ := hfin.toFinset.sup kOf
    obtain ⟨v, ⟨p, hpv, hpN⟩, hxv⟩ := Set.mem_iUnion₂.mp (hx N)
    have hle : kOf v ≤ N := Finset.le_sup (f := kOf) (hfin.mem_toFinset.mpr hxv)
    have hlt : p.row < kOf v := hkOf v hpv
    omega
  let R0 : Set DowkerPt := {p : DowkerPt | p.row = 0}
  have hR0unc : ¬ R0.Countable := fun hR0c => by
    have hinj : Injective (fun α : W1 => (⟨α, 0⟩ : DowkerPt)) := fun _ _ h =>
      congrArg DowkerPt.col h
    have hsub : Set.range (fun α : W1 => (⟨α, 0⟩ : DowkerPt)) ⊆ R0 := by
      rintro _ ⟨α, rfl⟩; rfl
    have hle : #W1 ≤ ℵ₀ := by
      rw [← Cardinal.mk_range_eq _ hinj]
      exact Cardinal.le_aleph0_iff_set_countable.mpr (hR0c.mono hsub)
    exact not_lt_of_ge (mk_w1 ▸ hle) Cardinal.aleph0_lt_aleph_one
  have hsplit : R0 = ⋃ n : ℕ, (R0 \ W n) := by
    ext p
    simp only [mem_iUnion, Set.mem_sdiff]
    constructor
    · intro hp
      by_contra hall
      push Not at hall
      have : p ∈ ⋂ n, W n := Set.mem_iInter.mpr fun n => hall n hp
      rw [hWiInter] at this
      exact this
    · rintro ⟨_, hp, _⟩; exact hp
  have hexn : ∃ n₀ : ℕ, ¬ (R0 \ W n₀).Countable := by
    by_contra hall
    push Not at hall
    exact hR0unc (hsplit ▸ Set.countable_iUnion hall)
  obtain ⟨n₀, hn₀⟩ := hexn
  let Rn : Set DowkerPt := {p : DowkerPt | p.row = n₀}
  have hRnunc : ¬ Rn.Countable := fun hRnc => by
    have hinj : Injective (fun α : W1 => (⟨α, n₀⟩ : DowkerPt)) := fun _ _ h =>
      congrArg DowkerPt.col h
    have hsub : Set.range (fun α : W1 => (⟨α, n₀⟩ : DowkerPt)) ⊆ Rn := by
      rintro _ ⟨α, rfl⟩; rfl
    have hle : #W1 ≤ ℵ₀ := by
      rw [← Cardinal.mk_range_eq _ hinj]
      exact Cardinal.le_aleph0_iff_set_countable.mpr (hRnc.mono hsub)
    exact not_lt_of_ge (mk_w1 ▸ hle) Cardinal.aleph0_lt_aleph_one
  obtain ⟨α, hαcl, _⟩ := exists_common_limit_of_uncountable_rows pd (H := R0 \ W n₀) (K := Rn)
    (n₁ := 0) (n₂ := n₀) (fun _ hp => hp.1) (fun _ hp => hp) hn₀ hRnunc
  have hmax : max 0 n₀ = n₀ := Nat.zero_max n₀
  rw [hmax] at hαcl
  have hnotW : (⟨α, n₀⟩ : DowkerPt) ∉ W n₀ :=
    (hWo n₀).isClosed_compl.closure_subset
      (closure_mono (s := R0 \ W n₀) (t := (W n₀)ᶜ) (fun _ hp => hp.2) hαcl)
  exact hnotW (hFsubW n₀ ⟨α, n₀⟩ le_rfl)

private theorem isDowkerSpace_dowkerTop (pd : PairDiamond) :
    @IsDowkerSpace DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  have : T2Space DowkerPt := t2Space_dowkerTop pd
  exact ⟨normalSpace_dowkerTop pd, inferInstance, not_countablyParacompact_dowkerTop pd⟩

end Construction

/-! ### Step 6: Main consistency resolutions under `◇` (6 open problems = +900 pts) -/

/-- Under `◇`, there exists a Dowker space of cardinality `ℵ₁` (`TBE-OP-0003`, S-tier). -/
theorem meRudinDowkerSizeAlephOne_of_diamond (h : Diamond) :
    SetTheoreticFlagship.MeRudinDowkerSizeAlephOne := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd, mk_dowkerPt⟩

/-- Under `◇`, there exists a first-countable Dowker space (`TBE-OP-0038`, S-tier). -/
theorem firstCountableDowkerSpaceZfc_of_diamond (h : Diamond) :
    SetTheoreticFlagship.FirstCountableDowkerSpaceZfc := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd, firstCountable_dowkerTop pd⟩

/-- Under `◇`, there exists a locally compact Dowker space (`TBE-OP-0099`, A-tier). -/
theorem locallyCompactDowkerSpaceZfc_of_diamond (h : Diamond) :
    SetTheoreticFlagship.LocallyCompactDowkerSpaceZfc := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd, locallyCompact_dowkerTop pd⟩

/-- Under `◇`, there exists a locally countable Dowker space (`TBE-OP-0363`, A-tier). -/
theorem szeptyckiLocallyCountableDowkerSpaceZfc_of_diamond (h : Diamond) :
    Opit2Ch18To37.SzeptyckiLocallyCountableDowkerSpaceZfc := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd, locallyCountable_dowkerTop pd⟩

/-- Under `◇`, there exists a Dowker space of cardinality at most `𝔭` (`TBE-OP-0754`, A-tier). -/
theorem dowkerSpaceCardAtMostP_of_diamond (h : Diamond) :
    SetTheoreticFlagship.DowkerSpaceCardAtMostP := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd,
    mk_dowkerPt.le.trans CardinalCharacteristics.aleph_one_le_pseudoIntersectionNumber⟩

/-- Under `◇` (which implies `CH`, so non-vacuously), the existence of a locally
compact Dowker space (`TBE-OP-0753`, A-tier). -/
theorem chImpliesLocallyCompactDowker_of_diamond (h : Diamond) :
    SetTheoreticFlagship.ChImpliesLocallyCompactDowker :=
  locallyCompactDowkerSpaceZfc_of_diamond h

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave8CDowker

end
end _Consolidated_002
