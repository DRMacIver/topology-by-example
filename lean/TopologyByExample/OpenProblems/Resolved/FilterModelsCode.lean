/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterModelsStates
public import TopologyByExample.Forcing.FilterMiller.Poset
import TopologyByExample.Forcing.PartitionPromise.Definable
public import TopologyByExample.Forcing.TreePoset.Definable

/-!
# Bounded formulas for pairs with promises

We give bounded formulas, with hereditarily countable parameters, for positivity, for test sequences
and for the refinement of families, and we derive that being a promise and having a test
sequence are given by one formula in all transitive models.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.AlmostDisjointness

open Forcing Forcing.FilterMiller Forcing.TransitiveModel Forcing.TreePoset

/-! ### Parameters -/

/-- The parameters: those for the order between pairs, and two further graphs. -/
noncomputable def prm : ℕ → ZFSet.{u}
  | 9 => graph (fun (i : ℕ) (z : Finset ℕ) ↦ i ∈ z)
  | 10 => graph Below
  | n => par n

/-- The first parameters, collected in one set. -/
noncomputable def pack : ℕ → ZFSet.{u}
  | 0 => prm 0
  | n + 1 => ZFSet.pair (prm (n + 1)) (pack n)

/-- The constant which occurs in each condition. -/
noncomputable def con : ZFSet.{u} := pack 10

/-- The environment with two given sets, the parameters and the constant. -/
noncomputable def env' (q p : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => q
  | 1 => p
  | n + 2 => if n = 11 then con else prm n

/-! ### Bounded formulas -/

/-- The part of the row `j` of `t` inside `a` is positive for the family coded by `x`. -/
def PosOn (π : ℕ → ZFSet.{u}) (x t j a : ZFSet.{u}) : Prop :=
  ∀ e ∈ π 2, ∃ F ∈ π 2, ZFSet.pair e F ∈ π 4 ∧ ∀ c ∈ π 2, ZFSet.pair c F ∈ π 5 →
    snoc (π 0) c ∈ x ∧ ∀ i ∈ π 2, ZFSet.pair i c ∈ π 9 → i ∈ a ∧ ZFSet.pair i j ∈ t

/-- The rows of `t` form a test sequence for `𝒜` with respect to the family coded by `x`. -/
def TestOn (π : ℕ → ZFSet.{u}) (x 𝒜 t : ZFSet.{u}) : Prop :=
  (∀ j ∈ π 2, PosOn π x t j (π 2)) ∧
    ∀ a ∈ 𝒜, ∃ k ∈ π 2, ∀ j ∈ π 2, j ∈ k ∨ ¬ PosOn π x t j a

/-- The family coded by `x` refines the family coded by `y`. -/
def RefineOn (π : ℕ → ZFSet.{u}) (x y : ZFSet.{u}) : Prop :=
  ∀ z ∈ π 2, snoc (π 0) z ∈ x → ∃ w ∈ π 2, snoc (π 0) w ∈ y ∧ ZFSet.pair w z ∈ π 7

open PureDelta0 in
/-- Positivity is given by a bounded formula. -/
theorem posOn_pure (σ : ℕ → ℕ) (x t j a : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    PosOn (fun n ↦ ρ (σ n)) (ρ x) (ρ t) (ρ j) (ρ a) :=
  .ball (σ 2) (.bex (σ 2 + 1) ((pair_mem 1 0 (σ 4 + 2)).and
    (.ball (σ 2 + 2) ((pair_mem 0 1 (σ 5 + 3)).imp ((snoc_mem (x + 3) (σ 0 + 3) 0).and
      (.ball (σ 2 + 3) ((pair_mem 0 1 (σ 9 + 4)).imp
        ((mem 0 (a + 4)).and (pair_mem 0 (j + 4) (t + 4))))))))))

open PureDelta0 in
/-- Being a test sequence is given by a bounded formula. -/
theorem testOn_pure (σ : ℕ → ℕ) (x A t : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    TestOn (fun n ↦ ρ (σ n)) (ρ x) (ρ A) (ρ t) :=
  .and (.ball (σ 2) (posOn_pure (fun n ↦ σ n + 1) (x + 1) (t + 1) 0 (σ 2 + 1)))
    (.ball A (.bex (σ 2 + 1) (.ball (σ 2 + 2)
      ((mem 0 1).or (posOn_pure (fun n ↦ σ n + 3) (x + 3) (t + 3) 0 2).not))))

open PureDelta0 in
/-- Refinement is given by a bounded formula. -/
theorem refineOn_pure (σ : ℕ → ℕ) (x y : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    RefineOn (fun n ↦ ρ (σ n)) (ρ x) (ρ y) :=
  .ball (σ 2) ((snoc_mem (x + 1) (σ 0 + 1) 0).imp (.bex (σ 2 + 1)
    ((snoc_mem (y + 2) (σ 0 + 2) 0).and (pair_mem 0 1 (σ 7 + 2)))))

/-! ### Their meaning -/

variable {x y t a 𝒜 : ZFSet.{u}} {p q : Pre}

/-- The set of pairs of numbers given by a set of ordered pairs. -/
def pairsOf (t : ZFSet.{u}) : Set (ℕ × ℕ) := {z | ZFSet.pair (en z.1) (en z.2) ∈ t}

/-- The pairs given by the graph of a relation. -/
@[simp] theorem pairsOf_graph (T : Set (ℕ × ℕ)) :
    pairsOf (graph.{u} fun i j : ℕ ↦ (i, j) ∈ T) = T := Set.ext fun _ ↦ mem_graph

/-- The meaning of `PosOn`. -/
theorem posOn_iff {j : ℕ} : PosOn prm x t (en j) a ↔
    Pos (dp x).Z (row (pairsOf t) j ∩ rd ℕ a) := by
  have h9 : prm.{u} 9 = graph (fun (i : ℕ) (z : Finset ℕ) ↦ i ∈ z) := rfl
  have hin (c : ZFSet.{u}) : (∀ i ∈ ZFSet.omega, ZFSet.pair i c ∈ prm 9 →
      i ∈ a ∧ ZFSet.pair i (en j) ∈ t) ↔ ∀ i : ℕ, ZFSet.pair (en i) c ∈ prm 9 →
        en i ∈ a ∧ ZFSet.pair (en i) (en j) ∈ t := forall_omega (α := ℕ)
  unfold PosOn
  change (∀ e ∈ ZFSet.omega, ∃ F ∈ ZFSet.omega, _ ∈ par 4 ∧ ∀ c ∈ ZFSet.omega, _ ∈ par 5 →
    snoc ∅ c ∈ x ∧ ∀ i ∈ ZFSet.omega, _ ∈ prm 9 → _) ↔ _
  rw [Pos, big_iff, forall_omega (α := ℕ × ℕ), Prod.forall]
  simp only [hin]
  simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ), par, h9, mem_graph]
  refine forall_congr' fun k ↦ forall_congr' fun m ↦ exists_congr fun F ↦
    and_congr_right fun _ ↦ ?_
  constructor
  · intro h c hc
    obtain ⟨h1, h2⟩ := h (fs c) (by rwa [code_fs])
    exact ⟨h1, fun i hi ↦ (h2 i hi).symm⟩
  · intro h z hz
    have := h _ hz
    rw [fs_code] at this
    exact ⟨this.1, fun i hi ↦ (this.2 i hi).symm⟩

/-- The meaning of `TestOn`. -/
theorem testOn_iff : TestOn prm x 𝒜 t ↔ IsTest (pairsOf t) (dp x).Z 𝒜 := by
  have hw : rd ℕ ZFSet.omega.{u} = Set.univ := Set.eq_univ_of_forall fun n ↦ en_mem_omega n
  refine and_congr ?_ (forall_congr' fun a ↦ forall_congr' fun _ ↦ ?_)
  · change (∀ j ∈ ZFSet.omega, PosOn prm x t j ZFSet.omega) ↔ _
    rw [forall_omega (α := ℕ)]
    simp only [posOn_iff, hw, Set.inter_univ]
  · change (∃ k ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, j ∈ k ∨ ¬ PosOn prm x t j a) ↔ _
    simp only [exists_omega (α := ℕ), forall_omega (α := ℕ), posOn_iff]
    refine exists_congr fun k ↦ forall_congr' fun j ↦ ?_
    rw [show en.{u} j ∈ en k ↔ j < k from zfNat_mem_iff, or_iff_not_imp_left, not_lt]

/-- The meaning of `RefineOn`. -/
theorem refineOn_iff : RefineOn prm x y ↔ Refine (dp x).Z (dp y).Z := by
  change (∀ z ∈ ZFSet.omega, snoc ∅ z ∈ x → ∃ w ∈ ZFSet.omega, snoc ∅ w ∈ y ∧ _ ∈ par 7) ↔ _
  simp only [exists_omega (α := Finset ℕ), forall_omega (α := Finset ℕ), par, mem_graph]
  rfl

/-! ### Wideness for promises -/

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Wideness for a promise, in terms of test sequences of the model. -/
theorem wide_iff_testOn (hr : Rows V 𝒜) (hx : x ∈ V) (hne : ∀ z ∈ (dp x).Z, z.Nonempty) :
    Wide (fam 𝒜) (dp x).Z ↔ ∃ t ∈ V, TestOn prm x 𝒜 t := by
  constructor
  · intro h
    obtain ⟨T, hT, h⟩ := Good.exists_isTest ⟨.dp hx, hr, h, hne⟩
    refine ⟨graph fun i j : ℕ ↦ (i, j) ∈ T, graph_mem (by rdef), testOn_iff.mpr ?_⟩
    rwa [pairsOf_graph]
  · rintro ⟨t, -, h⟩
    exact (testOn_iff.mp h).wide hne

/-- Being a promise is uniformly definable. -/
theorem uniform_rows : Uniform.{u} fun V _ ρ ↦ Rows V (ρ 0) := by
  have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∀ a ∈ ρ 1, a ⊆ ρ 0 :=
    .ball 1 (PureDelta0.subset 0 1)
  have h2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      (∀ a ∈ ρ 2, ∃ n ∈ ρ 1, ZFSet.pair n a ∈ ρ 0) ∧
        ∀ n ∈ ρ 1, ∀ a ∈ ρ 2, ∀ b ∈ ρ 2, ZFSet.pair n a ∈ ρ 0 → ZFSet.pair n b ∈ ρ 0 →
          a = b ∨ ∃ k ∈ ρ 1, ∀ i ∈ a, i ∈ b → i ∈ k :=
    (PureDelta0.ball 2 (.bex 2 (PureDelta0.pair_mem 0 1 2))).and (.ball 1 (.ball 3 (.ball 4
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.eq 1 0).or
        (.bex 4 (.ball 2 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1))))))))))
  refine (Uniform.subst (F := fun _ _ ↦ ZFSet.omega.{u}) (fun _ ↦ omega_mem)
    (.bounded (PureDelta0.isOmega 0)) ((Uniform.bounded h1).and (Uniform.bounded h2).ex)).of_iff
      fun V _ ρ hρ ↦ ⟨fun ⟨h, e, he, h'⟩ ↦ ⟨hρ 0, h, e, he, h'⟩, fun h ↦ ⟨h.sub, h.count⟩⟩

end TopologyByExample.OpenProblems.Resolved.AlmostDisjointness
