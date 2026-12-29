/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Order.Filter.Curry
import Mathlib.Tactic

/-!
# A countable Boolean group with a missing double limit

Use a generator at each point of the grid of natural numbers. Test finite sums
against the binary matrices with a common eventual value on
all sufficiently late rows. Evaluation on the generators converges along the iterated
Fréchet filter to the functional taking this common value. This functional
is missing from the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.DoubleLimit

/-- Grid of generators. -/
abbrev Grid := ℕ × ℕ

/-- All sufficiently late columns of all sufficiently late rows. -/
def rows : Filter Grid := (atTop : Filter ℕ).curry atTop

instance : rows.NeBot := by
  apply neBot_iff.mpr
  intro h
  have he : ∀ᶠ i in (atTop : Filter ℕ), ∀ᶠ j in (atTop : Filter ℕ), False :=
    show (∅ : Set Grid) ∈ rows from h.symm ▸ (show (∅ : Set Grid) ∈ (⊥ : Filter Grid) from trivial)
  exact he.exists.choose_spec.exists.choose_spec

/-- A binary array with an eventual value along the grid filter. -/
structure Test where
  /-- Array of coefficients. -/
  val : Grid → ZMod 2
  /-- The common eventual value on all sufficiently late rows. -/
  bias : ZMod 2
  tends : ∀ᶠ p in rows, val p = bias

/-- Ambient compact group. -/
abbrev Cube := Test → ZMod 2

/-- The countable Boolean group of finite words. -/
abbrev G := Multiplicative (Grid →₀ ZMod 2)

/-- Pair a word with a binary test. -/
def eval : (Grid →₀ ZMod 2) →+ Cube :=
  AddMonoidHom.pi fun t ↦ Finsupp.liftAddHom fun p ↦ AddMonoidHom.mulRight (t.val p)

theorem eval_sum (x : Grid →₀ ZMod 2) (t : Test) :
    eval x t = ∑ p ∈ x.support, x p * t.val p := by
  change (Finsupp.liftAddHom fun p ↦ AddMonoidHom.mulRight (t.val p)) x = _
  rw [Finsupp.liftAddHom_apply]
  rfl

/-- Testing a single entry is allowed. -/
def singleton (p : Grid) : Test where
  val q := if q = p then 1 else 0
  bias := 0
  tends := by
    rw [rows, eventually_curry_iff]
    filter_upwards [eventually_gt_atTop p.1] with i hi
    exact Eventually.of_forall fun j ↦ ite_eq_right fun e ↦ hi.ne (congrArg Prod.fst e).symm

theorem eval_singleton (x : Grid →₀ ZMod 2) (p : Grid) : eval x (singleton p) = x p := by
  rw [eval_sum]
  by_cases h : x p = 0 <;> simp [singleton, Finset.sum_ite_eq', Finsupp.mem_support_iff, h]

/-- The map into the cube, inducing the topology on the group. -/
def embed (x : G) : Cube := eval x.toAdd

instance : TopologicalSpace G := .induced embed inferInstance

theorem embedding : IsEmbedding embed := by
  apply IsEmbedding.induced
  intro x y e
  apply Multiplicative.toAdd.injective
  exact Finsupp.ext fun p ↦ by
    simpa only [embed, eval_singleton] using congrFun e (singleton p)

theorem precompact : IsPrecompactGroup G :=
  Solutions.TbeOp1944.SigmaProduct.isPrecompactGroup_induced (G := G) eval

instance : IsTopologicalGroup G := precompact.1
instance : T2Space G := embedding.t2Space

/-- The individual letters. -/
def letter (p : Grid) : G := Multiplicative.ofAdd (Finsupp.single p 1)

theorem tends_bias : Tendsto (embed ∘ letter) rows (𝓝 Test.bias) := by
  refine tendsto_pi_nhds.mpr fun t ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [t.tends] with p hp
  change t.bias = eval (Finsupp.single p 1) t
  simp [eval, hp]

theorem bias_missing : Test.bias ∉ range embed := by
  rintro ⟨x, hx⟩
  have h : x.toAdd = 0 := by
    ext p
    rw [← eval_singleton]
    exact congrFun hx (singleton p)
  let t : Test := ⟨fun _ ↦ 1, 1, Eventually.of_forall fun _ ↦ rfl⟩
  have he : eval x.toAdd t = 1 := congrFun hx t
  rw [h, map_zero, Pi.zero_apply] at he
  exact zero_ne_one he

end TopologyByExample.OpenProblems.Resolved.DoubleLimit
