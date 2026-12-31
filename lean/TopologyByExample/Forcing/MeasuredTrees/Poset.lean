/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Bounded
public import TopologyByExample.Forcing.MeasuredTrees.Code
public import TopologyByExample.Forcing.MeasuredTrees.Fusion
public import TopologyByExample.Forcing.MeasuredTrees.Submodel
public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.RandomGuess.PureArith

/-!
# Forcing with supports of nearly fair masses

The conditions are the sets of natural numbers which represent nearly fair masses. A condition is
stronger than another one if its support is contained in the support of the other one. The empty
set represents the uniform mass and is the largest condition. All stages of an iteration use the
same bounded formulas.

* `nums`, `mass`, `tree`: the set of numbers, the mass and the tree given by a condition.
* `measuredBounded`, `measured`: the poset, given by bounded formulas.
* `mem_measured`, `measured_le`: its conditions and its order.
* `cond`: the condition given by a mass. `cond_mem`, `mass_cond`, `tree_cond`.
* `masses`: the masses which are arithmetical in a family of sets of natural numbers.
  `family_masses`: they form a family closed under the operations used in a fusion.
* `mass_mem`, `cond_mem_submodel`: the conditions in an elementary submodel.
* `measuredSpec`, `supplies_measured`: the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Encodable

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.ProperIteration
open Forcing.PPointLimit Forcing.CreatureQSet Forcing.RandomGuess

/-! ### The formulas -/

private theorem laws_iff {G : Set ℕ} : Laws G ↔
    (∀ x : List Bool × ℕ, ∀ p q : ℕ × ℕ, q.1 * (p.2 + 1) ≤ p.1 * (q.2 + 1) → Has G x p →
      Has G x q) ∧
    (∀ x : List Bool × ℕ, ∀ b : ℕ, Has G x (0, b)) ∧
    (∀ x : List Bool × ℕ, ∃ a : ℕ, ¬ Has G x (a, 0)) ∧
    (∀ s : List Bool, SumLe G (s ++ [false], 0) (s ++ [true], 0) (s, 0)) ∧
    (∀ s : List Bool, LeSum G (s, 0) (s ++ [false], 0) (s ++ [true], 0)) ∧
    (∀ s : List Bool, LeSum G (s ++ [true], 0) (s ++ [false], 0) (s, 1)) ∧
    (∀ s : List Bool, LeSum G (s ++ [false], 0) (s ++ [true], 0) (s, 1)) ∧
    (∀ s : List Bool, ∀ k : ℕ, SumLe G (s ++ [false], k + 1) (s ++ [true], k + 1) (s, k + 2)) ∧
    (∀ j : ℕ, ∃ K : ℕ, ∀ k : ℕ, K ≤ k → ¬ Has G ([], k + 1) (1, j)) ∧
    ∃ b : ℕ, Has G ([], 0) (1, b) :=
  ⟨fun ⟨a, b, c, d, e, f, g, h, i, j⟩ ↦ ⟨a, b, c, d, e, f, g, h, i, j⟩,
    fun ⟨a, b, c, d, e, f, g, h, i, j⟩ ↦ ⟨a, b, c, d, e, f, g, h, i, j⟩⟩

private theorem par_isCode : PAr.{u} fun G _ (_ : ℕ) ↦ IsCode G := by
  have h0 : PAr.{u} fun G _ (_ : ℕ) ↦ G = ∅ :=
    PAr.of_iff (R := fun G _ (_ : ℕ) ↦ ∀ n : ℕ, ¬ n ∈ G) (by parith) fun G _ _ ↦
      Set.eq_empty_iff_forall_notMem.symm
  unfold IsCode
  simp only [laws_iff, SumLe, LeSum, Has]
  refine h0.or (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_ (.and ?_
    (.and ?_ ?_))))))))) <;>
  parith [Primrec.nat_mul]

/-- The support of the first condition is contained in the support of the second one. -/
@[expose] def Below (G U : Set ℕ) : Prop :=
  ∀ s : List Bool, G = ∅ ∨ Positive G s → U = ∅ ∨ Positive U s

private theorem par_below : PAr.{u} fun G U (_ : ℕ) ↦ Below G U := by
  have h0 : PAr.{u} fun G _ (_ : ℕ × List Bool) ↦ G = ∅ :=
    PAr.of_iff (R := fun G _ (_ : ℕ × List Bool) ↦ ∀ n : ℕ, ¬ n ∈ G) (by parith) fun G _ _ ↦
      Set.eq_empty_iff_forall_notMem.symm
  have h1 : PAr.{u} fun _ U (_ : ℕ × List Bool) ↦ U = ∅ :=
    PAr.of_iff (R := fun _ U (_ : ℕ × List Bool) ↦ ∀ n : ℕ, ¬ n ∈ U) (by parith) fun _ U _ ↦
      Set.eq_empty_iff_forall_notMem.symm
  unfold Below Positive Has
  parith [h0, h1]

private theorem exists_code : ∃ F : (ℕ → ZFSet.{u}) → Prop, PureDelta0 F ∧ ∀ ρ : ℕ → ZFSet.{u},
    ρ 1 = ZFSet.omega → ρ 2 = primSet → ∀ G : Set ℕ, ρ 0 = natSet G → (F ρ ↔ IsCode G) := by
  obtain ⟨F, hF, h⟩ := PAr.sentence (R := fun G _ ↦ IsCode G) par_isCode
  exact ⟨_, hF.reindex (fun | 1 => 0 | 2 => 0 | 3 => 2 | _ => 1), fun ρ h1 h2 G h0 ↦
    h _ h2 h1 G G h0 h0⟩

private theorem exists_below : ∃ F : (ℕ → ZFSet.{u}) → Prop, PureDelta0 F ∧ ∀ ρ : ℕ → ZFSet.{u},
    ρ 2 = ZFSet.omega → ρ 3 = primSet → ∀ G U : Set ℕ, ρ 0 = natSet G → ρ 1 = natSet U →
      (F ρ ↔ Below G U) := by
  obtain ⟨F, hF, h⟩ := PAr.sentence (R := Below) par_below
  exact ⟨_, hF.reindex (fun | 1 => 0 | 2 => 1 | 3 => 3 | _ => 2), fun ρ h2 h3 G U h0 h1 ↦
    h (ρ ∘ fun | 1 => 0 | 2 => 1 | 3 => 3 | _ => 2) h3 h2 G U h0 h1⟩

/-! ### The poset -/

/-- The set of the natural numbers in a set. -/
@[expose] def nums (c : ZFSet.{u}) : Set ℕ := {n | zfNat n ∈ c}

@[simp] theorem nums_natSet (G : Set ℕ) : nums (natSet.{u} G) = G :=
  Set.ext fun _ ↦ zfNat_mem_natSet

variable {c d : ZFSet.{u}} {m : List Bool → ℝ} {s : List Bool}

theorem natSet_nums (hc : c ⊆ ZFSet.omega) : natSet (nums c) = c := by
  obtain ⟨G, rfl⟩ := exists_natSet hc
  rw [nums_natSet]

/-- The set `c` represents a nearly fair mass. -/
@[expose] def IsCond (c : ZFSet.{u}) : Prop := c ⊆ ZFSet.omega ∧ IsCode (nums c)

/-- The mass given by a condition. -/
@[expose] noncomputable def mass (c : ZFSet.{u}) : List Bool → ℝ := massOf (nums c)

/-- The tree given by a condition: the support of the mass. -/
@[expose] noncomputable def tree (c : ZFSet.{u}) : Set (List Bool) := supp (mass c)

theorem IsCond.nearlyFair (h : IsCond c) : NearlyFair (mass c) := massOf_nearlyFair h.2

theorem IsCond.pos (h : IsCond c) : 0 < mass c [] := massOf_pos h.2

/-- **Conditions are splitting trees.** -/
theorem IsCond.isSplitting (h : IsCond c) : SplittingTrees.IsSplitting (tree c) :=
  h.nearlyFair.isSplitting h.pos

theorem below_iff (hc : IsCond c) (hd : IsCond d) : Below (nums c) (nums d) ↔ tree c ⊆ tree d :=
  forall_congr' fun _ ↦ imp_congr (mem_supp_massOf hc.2).symm (mem_supp_massOf hd.2).symm

/-- The condition which represents a mass. -/
@[expose] noncomputable def cond (m : List Bool → ℝ) : ZFSet.{u} := natSet (code m)

theorem isCond_cond (hm : NearlyFair m) (h0 : 0 < m []) : IsCond (cond.{u} m) :=
  ⟨natSet_subset _, by rw [cond, nums_natSet]; exact isCode_code hm h0⟩

theorem mass_cond (hm : NearlyFair m) (h0 : 0 < m []) : mass (cond.{u} m) = m := by
  rw [mass, cond, nums_natSet, massOf_code hm h0]

theorem tree_cond (hm : NearlyFair m) (h0 : 0 < m []) : tree (cond.{u} m) = supp m := by
  rw [tree, mass_cond hm h0]

theorem isCond_empty : IsCond (∅ : ZFSet.{u}) :=
  ⟨ZFSet.empty_subset _, .inl (Set.eq_empty_of_forall_notMem fun _ ↦ ZFSet.notMem_empty _)⟩

theorem tree_empty : tree (∅ : ZFSet.{u}) = Set.univ := by
  have h : nums (∅ : ZFSet.{u}) = ∅ :=
    Set.eq_empty_of_forall_notMem fun _ ↦ ZFSet.notMem_empty _
  exact Set.eq_univ_of_forall fun s ↦ (mem_supp_massOf isCond_empty.2).mpr (.inl h)

/-- The parameters of the formulas. -/
private noncomputable def env : ℕ → ZFSet.{u} := fun | 0 => ZFSet.omega | _ => primSet

private theorem cond_formula (x : ZFSet.{u}) :
    (envCons x env 0 ⊆ envCons x env 1 ∧ exists_code.{u}.choose (envCons x env)) ↔ IsCond x := by
  refine and_congr_right fun hx ↦ ?_
  exact exists_code.{u}.choose_spec.2 _ rfl rfl _ (natSet_nums hx).symm

private theorem order_formula {x y : ZFSet.{u}} (hx : IsCond x) (hy : IsCond y) :
    exists_below.{u}.choose (envCons x (envCons y env)) ↔ tree x ⊆ tree y :=
  (exists_below.{u}.choose_spec.2 _ rfl rfl _ _ (natSet_nums hx.1).symm
    (natSet_nums hy.1).symm).trans (below_iff hx hy)

/-- The formulas for the conditions and their order. -/
noncomputable def measuredBounded (M : CTM.{u}) : BoundedPoset M where
  env := env
  env_mem := by
    rintro (_ | i)
    exacts [omega_mem, primSet_mem]
  C := fun ρ ↦ ρ 0 ⊆ ρ 1 ∧ exists_code.{u}.choose ρ
  C_def := (PureDelta0.subset 0 1).and exists_code.{u}.choose_spec.1
  L := exists_below.{u}.choose
  L_def := exists_below.{u}.choose_spec.1
  refl := fun x _ h ↦ by
    have h := (cond_formula x).mp h
    exact (order_formula h h).mpr subset_rfl
  trans := fun x _ y _ z _ hx hy hz h1 h2 ↦ by
    have hx := (cond_formula x).mp hx
    have hy := (cond_formula y).mp hy
    have hz := (cond_formula z).mp hz
    exact (order_formula hx hz).mpr (((order_formula hx hy).mp h1).trans
      ((order_formula hy hz).mp h2))
  empty := (cond_formula ∅).mpr isCond_empty
  le_empty := fun x _ h ↦ (order_formula ((cond_formula x).mp h) isCond_empty).mpr
    (tree_empty ▸ Set.subset_univ _)

section Poset

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)

/-- Forcing with supports of nearly fair masses in a model which contains `M`. -/
@[expose] noncomputable def measured : ForcingPoset V := (measuredBounded M).poset hV

private theorem cond_iff {x : ZFSet.{u}} : (measuredBounded M).Cond x ↔ IsCond x :=
  ⟨fun h ↦ (cond_formula x).mp h.2, fun h ↦ ⟨fun _ hz ↦ ZFSet.mem_union.mpr (.inr (h.1 hz)),
    (cond_formula x).mpr h⟩⟩

/-- **The conditions represent nearly fair masses.** -/
theorem mem_measured : c ∈ (measured hV).P ↔ c ∈ V ∧ IsCond c :=
  (BoundedPoset.mem_poset hV).trans (and_congr_right fun _ ↦ cond_iff)

/-- **The order is inclusion of the supports.** -/
theorem measured_le : (measured hV).Le c d ↔
    c ∈ (measured hV).P ∧ d ∈ (measured hV).P ∧ tree c ⊆ tree d := by
  constructor
  · intro h
    obtain ⟨-, -, h1, h2, h3⟩ := (BoundedPoset.poset_le hV).mp h
    exact ⟨h.mem_left, h.mem_right, (order_formula (cond_iff.mp h1) (cond_iff.mp h2)).mp h3⟩
  · rintro ⟨hc, hd, h⟩
    have h1 := (mem_measured hV).mp hc
    have h2 := (mem_measured hV).mp hd
    exact (BoundedPoset.poset_le hV).mpr ⟨h1.1, h2.1, cond_iff.mpr h1.2, cond_iff.mpr h2.2,
      (order_formula h1.2 h2.2).mpr h⟩

theorem one_measured : (measured hV).one = ∅ := rfl

/-- If the poset is proper, then it satisfies the isomorphism condition. -/
theorem isPicIn_measured (h : IsProperIn V (measured hV)) : IsPicIn V (measured hV) :=
  BoundedPoset.isPicIn_poset hV h

end Poset

/-! ### Masses in models -/

variable {𝒩 : Set (Set ℕ)}

/-- The nearly fair masses which are arithmetical in a family of sets of natural numbers. -/
@[expose] def masses (𝒩 : Set (Set ℕ)) : Set (List Bool → ℝ) := {m | NearlyFair m ∧ ArR 𝒩 m}

section Arith

variable (h𝒩 : ArithClosed 𝒩)

include h𝒩

private theorem ArR.zero : ArR 𝒩 fun _ : List Bool ↦ (0 : ℝ) :=
  ((ArR.rat h𝒩).comp h𝒩 (f := fun _ : List Bool ↦ ((0 : ℕ), (0 : ℕ))) (.const _)).congr
    fun _ ↦ by simp [MeasuredTrees.rat]

theorem ArR.cone {w : List Bool} (hm : ArR 𝒩 m) : ArR 𝒩 (cone m w) := by
  classical
  exact (ArR.ite h𝒩 (R := fun s ↦ w <+: s) (by arith h𝒩) hm (ArR.ite h𝒩
    (R := fun s ↦ s <+: w) (by arith h𝒩) (hm.comp h𝒩 (f := fun _ : List Bool ↦ w) (.const w))
      (ArR.zero h𝒩))).congr fun s ↦ by
        unfold MeasuredTrees.cone
        congr

theorem ArR.replace {w : List Bool} {r : List Bool → ℝ} (hm : ArR 𝒩 m) (hr : ArR 𝒩 r)
    (h0 : 0 < r w) : ArR 𝒩 (replace m w r) := by
  classical
  have h1 : ArR 𝒩 fun _ : List Bool ↦ m w / r w :=
    ArR.div h𝒩 (hm.comp h𝒩 (f := fun _ : List Bool ↦ w) (.const w))
      (hr.comp h𝒩 (f := fun _ : List Bool ↦ w) (.const w)) fun _ ↦ h0
  exact (ArR.ite h𝒩 (R := fun s ↦ w <+: s) (by arith h𝒩) (ArR.mul h𝒩 h1 hr) hm).congr
    fun s ↦ by
      unfold MeasuredTrees.replace
      congr

/-- **The masses of a model form a family closed under the operations used in a fusion.** -/
theorem family_masses : Family (masses 𝒩) where
  fair := fun _ hm ↦ hm.1
  cone_mem := fun _ hm _ _ ↦ ⟨hm.1.cone, hm.2.cone h𝒩⟩
  replace_mem := fun _ hm _ _ _ hr _ h0 ↦ ⟨hm.1.replace hr.1 h0, hm.2.replace h𝒩 hr.2 h0⟩

theorem uniform_mem_masses : uniform ∈ masses 𝒩 := ⟨uniform_nearlyFair, ArR.uniform h𝒩⟩

end Arith

section Models

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}

/-- The mass of a condition in a model is arithmetical in the model. -/
theorem mass_mem (hcV : c ∈ V) (hc : IsCond c) : mass c ∈ masses (reals V) :=
  ⟨hc.nearlyFair, ArR.massOf arithClosed_reals (show natSet (nums c) ∈ V from
    (natSet_nums hc.1).symm ▸ hcV) hc.2⟩

/-- The condition of an arithmetical mass belongs to the model. -/
theorem cond_mem (hm : m ∈ masses (reals V)) : cond m ∈ V := code_mem arithClosed_reals hm.2

theorem cond_mem_measured {M : CTM.{u}} (hV : M.carrier ⊆ V) (hm : m ∈ masses (reals V))
    (h0 : 0 < m []) : cond m ∈ (measured hV).P :=
  (mem_measured hV).mpr ⟨cond_mem hm, isCond_cond hm.1 h0⟩

theorem mass_mem_submodel (h : ArithModel V θ N) (hcN : c ∈ N) (hc : IsCond c) :
    mass c ∈ masses (reals N) :=
  ⟨hc.nearlyFair, ArR.massOf h.arithClosed (show natSet (nums c) ∈ N from
    (natSet_nums hc.1).symm ▸ hcN) hc.2⟩

theorem cond_mem_submodel (h : ArithModel V θ N) (hm : m ∈ masses (reals N)) : cond m ∈ N :=
  code_mem h.arithClosed hm.2

/-- The masses of a submodel belong to the model. -/
theorem masses_submodel (h : ArithModel V θ N) (hm : m ∈ masses (reals N)) :
    m ∈ masses (reals V) :=
  ⟨hm.1, hm.2.nonneg, h.model.trans hm.2.ar⟩

end Models

/-! ### The iteration -/

variable (M : CTM.{u})

/-- The iteration of forcing with supports of nearly fair masses. -/
noncomputable def measuredSpec : CSIterSpec M (aleph2In M.carrier) :=
  (measuredBounded M).spec aleph2In_mem isOrdinal_aleph2In

variable {M}

/-- Names in the measured-tree iteration can be chosen hereditarily small. -/
theorem measuredSpec_small : Iterand.HasSmallNames (measuredSpec M) :=
  (measuredBounded M).spec_small

/-- The iterand is the forcing with supports of nearly fair masses. -/
theorem supplies_measured : Supplies (measuredSpec M) fun N Q ↦
    ∃ h : M.carrier ⊆ N.carrier, Q = measured h :=
  (measuredBounded M).supplies_spec _ _

end TopologyByExample.MeasuredTrees
