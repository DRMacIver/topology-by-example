/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Visitors.Pieces
public import TopologyByExample.OpenProblems.Resolved.Visitors.Approx
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A nonseparable crowded space

On the union of the stages take the topology induced by the ambient product
and all interval-valued functions continuous on each stage. The neighbourhood
argument from each stage to the next excludes isolated points. A
continuous projection onto the first coordinate certifies nonseparability.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open scoped _root_.OnePoint


/-- The set of points, to carry the topology tested by real functions. -/
structure Base where
  /-- The underlying point of the compact product. -/
  val : W
  property : val ∈ points

/-- An interval-valued function continuous on every finite stage. -/
abbrev Test := {f : W → unitInterval // ∀ n, ContinuousOn f (level n)}

/-- Evaluate all the tests, and record the underlying point. -/
def probe (x : Base) : W × (Test → unitInterval) := (x.val, fun f ↦ f.val x.val)

instance : TopologicalSpace Base := .induced probe inferInstance

theorem val_inj : Injective Base.val := by
  rintro ⟨_, _⟩ ⟨_, _⟩ h
  cases h
  rfl

theorem embedded : IsEmbedding probe :=
  ⟨⟨rfl⟩, fun _ _ h ↦ val_inj (congrArg Prod.fst h)⟩

instance : T35Space Base := embedded.t35Space

theorem val_cont : Continuous Base.val := embedded.continuous.fst

/-- The stage inclusion. -/
def enter (n : ℕ) (x : level n) : Base := ⟨x, level_le n x.property⟩

theorem enter_cont (n : ℕ) : Continuous (enter n) := by
  apply embedded.isInducing.continuous_iff.mpr
  exact continuous_subtypeVal.prodMk (continuous_pi fun t : Test ↦ (t.property n).domRestrict)

theorem regular_target {Y : Type} [TopologicalSpace Y] [CompletelyRegularSpace Y]
    {f : W → Y} (hf : ∀ n, ContinuousOn f (level n)) :
    Continuous (fun x : Base ↦ f x.val) := by
  refine ⟨fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_⟩
  obtain ⟨g, hg, hz, he⟩ := CompletelyRegularSpace.completely_regular_isOpen (f x.val) U hu hx
  let t : Test := ⟨g ∘ f, fun n ↦ hg.comp_continuousOn (hf n)⟩
  have ht : Continuous (fun x : Base ↦ g (f x.val)) :=
    (continuous_apply t).comp embedded.continuous.snd
  refine ⟨_, ?_, (isClosed_singleton (x := (1 : unitInterval))).isOpen_compl.preimage ht, ?_⟩
  · intro y hy
    by_contra hn
    exact hy (he hn)
  change g (f x.val) ≠ 1
  simp [hz]

theorem crowded (x : Base) : ¬ IsOpen ({x} : Set Base) := by
  obtain ⟨n, hn⟩ := mem_iUnion.mp x.property
  have hm := level_mono (Nat.le_succ _) hn
  let u : level (n + 1) := ⟨x.val, hm⟩
  intro h
  have h₁ : IsOpen (enter (n + 1) ⁻¹' {x}) := h.preimage (enter_cont _)
  obtain ⟨U, hU, he⟩ := isOpen_induced_iff.mp h₁
  have hu : x.val ∈ U := show u ∈ Subtype.val ⁻¹' U from he.symm ▸
    (show u ∈ enter (n + 1) ⁻¹' {x} from rfl)
  obtain ⟨y, hy, hyu, hne⟩ := crowded_level hn (hU.mem_nhds hu)
  have hy' : (⟨y, hy⟩ : level (n + 1)) ∈ enter (n + 1) ⁻¹' {x} := by
    rw [← he]
    exact hyu
  exact hne (congrArg Base.val hy')

theorem nonseparable : ¬ TopologicalSpace.SeparableSpace Base := by
  intro h
  have hle (d : D) : letter d ∈ points := level_le 0 (mem_range_self _)
  have : Nonempty Base := ⟨⟨_, hle (Classical.arbitrary D)⟩⟩
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq Base
  have hf : Continuous (fun x : Base ↦ x.val 0) := (continuous_apply _).comp val_cont
  have hs (d : D) : ∃ i, (u i).val 0 = ↑d := by
    have hm : (⟨_, hle d⟩ : Base).val 0 = (d : A) := by simp [letter]
    exact hu.exists_mem_open ((open_letter d).preimage hf) ⟨⟨_, hle d⟩, hm⟩
  choose n hn using hs
  exact not_countable (α := D) (Injective.countable (f := n) fun a b he ↦
    OnePoint.coe_injective (by rw [← hn, ← hn, he]))

assert_standard_axioms crowded
assert_standard_axioms nonseparable

end

end TopologyByExample.OpenProblems.Resolved.Visitors
