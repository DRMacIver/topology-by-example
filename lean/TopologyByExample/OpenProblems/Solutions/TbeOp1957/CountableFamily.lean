/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp1957.Tests
import Mathlib.Data.Fintype.Order

/-!
# A countable family of tests stable under translations and pair detection

Each stage adds translations by a countable dense set of group elements and the
countably many witnesses needed for all basic neighborhoods at the previous stage.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1957

variable {X G Q : Type} [TopologicalSpace X] [TopologicalSpace Q]
variable [Group G] [TopologicalSpace G] [MulAction G X] [ContinuousSMul G X]

/-- A countable family of continuous observations. -/
structure Family (X : Type) [TopologicalSpace X] where
  /-- Its set of functions. -/
  carrier : Set (Test X)
  /-- Countability of the set of functions. -/
  countable : carrier.Countable

instance (S : Family X) : Countable S.carrier := S.countable.to_subtype

private theorem countable_values (S : Family X) :
    SecondCountableTopology (S.carrier → unitInterval) := inferInstance

private def translate (g : G) (f : Test X) : Test X :=
  ⟨fun x => f (g • x), f.continuous.comp (continuous_const_smul _)⟩

private def stageWindow (S : Family X) (B : countableBasis (S.carrier → unitInterval)) :=
  evaluate S.carrier ⁻¹' B.val

private theorem stage [SecondCountableTopology Q] [CompletelyRegularSpace X] (q : X → Q)
    (hq : IsOpenMap q) (D : Set G) (hD : D.Countable) (R : ℕ → Set (X × X))
    (hr : ∀ n, IsClosed (R n)) (S : Family X) :
    ∃ T : Family X, S.carrier ⊆ T.carrier ∧
      (∀ g ∈ D, ∀ f ∈ S.carrier, translate g f ∈ T.carrier) ∧
      ∀ n B, ∀ x ∈ stageWindow S B, ∀ y ∈ stageWindow S B, q x = q y → (x, y) ∉ R n →
        ∃ a ∈ stageWindow S B, ∃ b ∈ stageWindow S B, q a = q x ∧ q b = q x ∧
          Detects T.carrier (R n) a b := by
  classical
  have hw (B) : IsOpen (stageWindow S B) :=
    (isOpen_of_mem_countableBasis B.property).preimage (continuous_evaluate _)
  choose T ht hp using fun (n : ℕ) B => select_tests q hq (hw B) (hr n)
  let L := S.carrier ∪ (fun p : G × Test X => translate p.1 p.2) '' (D ×ˢ S.carrier)
  have hL : L.Countable := S.countable.union ((hD.prod S.countable).image _)
  let E := L ∪ ⋃ n, ⋃ B, T n B
  refine ⟨⟨E, hL.union (countable_iUnion fun n => countable_iUnion (ht n))⟩,
    fun _ h => Or.inl (Or.inl h), fun g hg f hf => Or.inl (Or.inr ⟨(g, f), ⟨hg, hf⟩, rfl⟩), ?_⟩
  intro n B x hx y hy hxy hn
  obtain ⟨a, ha, b, hb, hax, hbx, h⟩ := hp n B x hx y hy hxy hn
  exact ⟨a, ha, b, hb, hax, hbx, h.mono (fun _ hh => Or.inr (mem_iUnion₂.mpr ⟨n, B, hh⟩))⟩

private def allValues (F : ℕ → Family X) (x : X) (n : ℕ) := evaluate (F n).carrier x

private theorem finite_window (F : ℕ → Family X) (hm : Monotone fun n => (F n).carrier)
    {x : X} {W : Set (∀ n, (F n).carrier → unitInterval)} (hW : W ∈ 𝓝 (allValues F x)) :
    ∃ n B, x ∈ stageWindow (F n) B ∧ stageWindow (F n) B ⊆ allValues F ⁻¹' W := by
  classical
  rw [nhds_pi, Filter.mem_pi] at hW
  obtain ⟨N, hN, U, hU, hsub⟩ := hW
  obtain ⟨n, hn⟩ := hN.exists_le
  let r (i : N) (t : (F n).carrier → unitInterval) (f : (F i.val).carrier) :=
    t ⟨f.val, hm (hn i.val i.property) f.property⟩
  have hr (i : N) : Continuous (r i) := continuous_pi fun _ => continuous_apply _
  let T := ⋂ i : N, r i ⁻¹' U i.val
  have : Finite N := hN.to_subtype
  have hT : T ∈ 𝓝 (evaluate (F n).carrier x) :=
    iInter_mem.mpr fun i => (hr i).continuousAt (hU i.val)
  obtain ⟨B, hB, hxB, hBT⟩ := (isBasis_countableBasis _).mem_nhds_iff.mp hT
  refine ⟨n, ⟨B, hB⟩, hxB, fun z hz => hsub (fun i hi => ?_)⟩
  exact mem_iInter.mp (hBT hz) ⟨i, hi⟩

/-- There is a single second-countable factor which respects the group action and detects
separated pairs in every neighborhood of a common image, within the same original orbit. -/
theorem countable_factor [SecondCountableTopology Q] [SecondCountableTopology G]
    [CompletelyRegularSpace X] (q : X → Q) (hq : IsOpenMap q)
    (R : ℕ → Set (X × X)) (hr : ∀ n, IsClosed (R n)) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : SecondCountableTopology Y) (_ : T2Space Y)
      (f : X → Y), Continuous f ∧ (∀ g : G, ∀ a b, f a = f b → f (g • a) = f (g • b)) ∧
      ∀ (n : ℕ) (x y : X), q x = q y → f x = f y → (x, y) ∉ R n →
        ∀ W ∈ 𝓝 (f x), ∃ a b, q a = q x ∧ q b = q x ∧ f a ∈ W ∧ f b ∈ W ∧
          ∀ u v, f u = f a → f v = f b → (u, v) ∉ R n := by
  classical
  obtain ⟨D, hD, hdense⟩ := exists_countable_dense G
  choose next hsub htr htest using stage q hq D hD R hr
  let F (n : ℕ) : Family X := Nat.rec (⟨∅, countable_empty⟩ : Family X) (fun _ S => next S) n
  have hm : Monotone (fun n => (F n).carrier) := monotone_nat_of_le_succ fun n => hsub (F n)
  let f := allValues F
  let Y := ∀ n, (F n).carrier → unitInterval
  have _ (n : ℕ) : SecondCountableTopology ((F n).carrier → unitInterval) := countable_values (F n)
  have hY : SecondCountableTopology Y := inferInstanceAs
    (SecondCountableTopology (∀ n, (F n).carrier → unitInterval))
  refine ⟨Y, (inferInstance : TopologicalSpace Y), hY, inferInstance, f,
    continuous_pi (fun n => continuous_evaluate _), ?_, ?_⟩
  · intro g a b he
    funext n t
    let A := {k : G | t.val (k • a) = t.val (k • b)}
    have hA : IsClosed A := isClosed_eq
      (t.val.continuous.comp (continuous_id.smul continuous_const))
      (t.val.continuous.comp (continuous_id.smul continuous_const))
    apply closure_minimal (s := D) _ hA (hdense g)
    intro k hk
    exact congrFun (congrFun he (n + 1)) ⟨translate k t.val, htr (F n) k hk t.val t.property⟩
  · intro n x y hqxy hxy hsep W hW
    obtain ⟨m, B, hx, hBW⟩ := finite_window F hm hW
    have hy : y ∈ stageWindow (F m) B := by
      change f y m ∈ B.val
      rw [← congrFun hxy m]
      exact hx
    obtain ⟨a, ha, b, hb, hax, hbx, h⟩ := htest (F m) n B x hx y hy hqxy hsep
    exact ⟨a, b, hax, hbx, hBW ha, hBW hb, fun u v hu hv =>
      h u v (congrFun hu (m + 1)) (congrFun hv (m + 1))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1957
