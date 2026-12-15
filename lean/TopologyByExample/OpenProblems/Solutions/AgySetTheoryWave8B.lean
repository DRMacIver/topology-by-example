/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Algebra.Group.Basic
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Spaces.OmegaOne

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
      simpa [dite_eq_left (hex (tailSubgroup n) hHF)] using h1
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
      have : D 0 = (enumK 0).val := by simp [D]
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
        · simpa using hy.1
        · simpa using st.property.1 j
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
    simpa [y] using this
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

/-- Under CH (`𝔠 = ℵ₁`), there exists a non-discrete extremally disconnected Hausdorff
topological group (`TBE-OP-0005`, Malykhin 1975). -/
theorem arhangelskiiExtremallyDisconnectedGroup_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    SetTheoreticFlagship.ArhangelskiiExtremallyDisconnectedGroup := by
  classical
  have hmk : #(Set MalykhinG × TopologyByExample.OmegaOne) = #TopologyByExample.OmegaOne := by
    have hset : #(Set MalykhinG) = 𝔠 := by
      have hinf : #MalykhinG = ℵ₀ := by
        refine le_antisymm (Cardinal.mk_le_aleph0_iff.mpr inferInstance) ?_
        have hinj : Injective (fun n : ℕ => (⟨{n}⟩ : MalykhinG)) := fun a b h =>
          Finset.singleton_injective (congrArg MalykhinG.s h)
        simpa using Cardinal.mk_le_of_injective hinj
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
  exact ⟨MalykhinG, inferInstance, subgrpTop ℱinf, hgrp, ht2, hed, hnd⟩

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
