/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Generic
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Schedule
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Order.Filter.Finite

/-!
# Sufficient forcing data for the countable cofinality assertion

Each vertical block supplies generic lists over an earlier model, with
colored compact promises. Each ground list of names of size below the
target passes through a common complete suborder with a symmetric poset.
The full iteration realizes both requirements in the proof of
`openSplittingModel`.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel Forcing.OpenSplit Filter

/-- Generic lists from one round, as found among the final rows U. -/
structure Block (V : Set ZFSet.{u}) [TransitiveModel V] (κ U : ZFSet.{u}) where
  /-- Family of promises at each label. -/
  X : κ → ZFSet.{u}
  /-- The promises are available in the earlier model. -/
  mem : ∀ a, X a ∈ V
  /-- Closure and separation properties of the promises. -/
  promises : ∀ a, Factor.Promises V (X a)
  /-- The color of a point. -/
  color : ZFSet.{u} → Set κ
  /-- No color includes all the labels. -/
  omission : ∀ x ∈ cantorRealsIn V, ∃ a, a ∉ color x
  /-- A promise has only finitely many colors. -/
  few : ∀ a, ∀ F ∈ X a, (color '' {x | x ∈ F}).Finite
  /-- Each promise carries its own label with only finitely many exceptions. -/
  good : ∀ a, ∀ F ∈ X a, {x | x ∈ F ∧ a ∉ color x}.Finite
  /-- Each list occurs as a row of U. -/
  row : ∀ a, ∃ i ∈ κ, ∃ G, IsGeneric (Factor.poset (mem a)) G ∧
    apply U i = Factor.openList (mem a) G

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ U f x : ZFSet.{u}}

/-- At one label, the sequence escapes every promise. The proof only
needs each color to omit one label, even for a singular index cardinal. -/
theorem Block.escapes (B : Block V κ U) (hf : IsInjection ZFSet.omega (cantorRealsIn V) f) :
    ∃ a, Factor.Escapes (B.X a) f := by
  let g (n : ℕ) := apply f (zfNat n)
  have hg : Function.Injective g := fun _ _ he ↦
    zfNat_injective (hf.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _) he)
  have hm (n) : g n ∈ cantorRealsIn V := apply_mem_codomain hf.1 (zfNat_mem_omega n)
  by_contra h
  have hc (a) : ∃ F ∈ B.X a, ∀ᶠ n in atTop, g n ∈ F := by
    have he : ¬ Factor.Escapes (B.X a) f := fun hh ↦ h ⟨a, hh⟩
    unfold Factor.Escapes at he
    push Not at he
    obtain ⟨F, hF, ht⟩ := he
    exact ⟨F, hF, by simpa [g] using ht⟩
  choose F hF ht using hc
  have fiber (k : ℕ) : {n | B.color (g n) = B.color (g k)}.Finite := by
    obtain ⟨a, ha⟩ := B.omission _ (hm k)
    have he := ht a
    rw [← Nat.cofinite_eq_atTop] at he
    have hs := (B.good a _ (hF a)).preimage hg.injOn
    refine (hs.union (show {n | g n ∈ F a}ᶜ.Finite from he)).subset ?_
    intro n hn
    by_cases hmem : g n ∈ F a
    · exact Or.inl ⟨hmem, (show B.color (g n) = B.color (g k) from hn).symm ▸ ha⟩
    exact Or.inr hmem
  obtain ⟨a, _⟩ := B.omission _ (hm 0)
  have he := ht a
  rw [← Nat.cofinite_eq_atTop] at he
  let S := {n | g n ∈ F a}
  have hs : S.Finite := by
    apply Set.Finite.of_finite_fibers (B.color ∘ g)
    · exact (B.few a _ (hF a)).subset (by rintro _ ⟨n, hn, rfl⟩; exact ⟨_, hn, rfl⟩)
    rintro _ ⟨k, _, rfl⟩
    exact (fiber k).subset fun _ h ↦ h.2
  exact Set.infinite_univ (α := ℕ) ((hs.union (show Sᶜ.Finite from he)).subset
    (by rw [Set.union_compl_self]))

/-- Each block handles all sequences present before that block. -/
theorem Block.split (B : Block V κ U) (hf : f ∈ V)
    (hi : IsInjection ZFSet.omega (cantorRealsIn V) f) (hx : x ∈ cantorRealsIn V)
    (hc : Converges f x) : ∃ i ∈ κ, OpenSplits (apply U i) f := by
  obtain ⟨a, ha⟩ := B.escapes hi
  obtain ⟨i, him, G, hG, he⟩ := B.row a
  exact ⟨i, him, he.symm ▸ Factor.split (B.promises a) hG hf hi.1 hx hc ha⟩

/-- Each sequence and its limit occur together before one of the blocks. -/
def Captured (V : Set ZFSet.{u}) [TransitiveModel V] (κ U : ZFSet.{u}) : Prop :=
  ∀ f ∈ V, IsInjection ZFSet.omega (cantorRealsIn V) f →
    ∀ x ∈ cantorRealsIn V, ∃ W : CTM.{u},
      f ∈ W.carrier ∧ x ∈ W.carrier ∧ Nonempty (Block W.carrier κ U)

/-- The upper bound includes sequences first appearing after earlier blocks. -/
theorem Captured.split (h : Captured V κ U) : CantorSplitIn V κ U := by
  intro f hf hi x hx hc
  obtain ⟨W, hfw, hxw, ⟨B⟩⟩ := h f hf hi x hx
  have hif : IsInjection ZFSet.omega (cantorRealsIn W.carrier) f := by
    refine ⟨⟨fun _ hp ↦ ?_, hi.1.2⟩, fun a ha b hb y _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl⟩ := ZFSet.mem_prod.1 (hi.1.1 hp)
      have hyw : y ∈ W.carrier := by
        rw [← apply_eq_of_mem (isFunction_of_isFunc hi.1) hp]
        exact apply_mem hfw (trans omega_mem hn)
      exact ZFSet.pair_mem_prod.2 ⟨hn, mem_cantorRealsIn.2 ⟨hyw, (mem_cantorRealsIn.1 hy).2⟩⟩
    exact hi.2 a ha b hb y (ZFSet.pair_mem_prod.1 (hi.1.1 h₁)).2 h₁ h₂
  exact B.split hfw hif (mem_cantorRealsIn.2 ⟨hxw, (mem_cantorRealsIn.1 hx).2⟩) hc

/-- Data for the forcing construction. -/
structure Construction where
  /-- Ground model. -/
  M : CTM.{u}
  /-- Final poset. -/
  P : ForcingPoset M.carrier
  /-- Chain condition preserving cardinals. -/
  ccc : HasCCC M.carrier P
  /-- Target cardinal. -/
  κ : ZFSet.{u}
  /-- Ground cofinal sequence. -/
  f : ZFSet.{u}
  /-- The cardinal belongs to the model. -/
  mem : κ ∈ M.carrier
  /-- The sequence belongs to the model. -/
  seq : f ∈ M.carrier
  /-- The cardinal already has cofinality ω before forcing. -/
  cof : CountableCofinalityIn M.carrier κ f
  /-- Common suborders for every smaller list of open names. -/
  schedule : Scheduled P κ
  /-- The lists from the blocks form one array in the final model. -/
  blocks : ∀ G, ∀ hG : IsGeneric P G, ∃ U ∈ (M.extend P hG).carrier,
    Captured (M.extend P hG).carrier κ U

/-- No additional cardinal arithmetic or regularity is needed for the last step. -/
theorem Construction.exists_model (C : Construction.{u}) :
    ∃ W : CTM.{u}, HasSplitModel W.carrier := by
  obtain ⟨G, hG, _⟩ := exists_generic C.M C.P C.P.one_mem_P
  obtain ⟨U, hU, hcap⟩ := C.blocks G hG
  have hs : C.M.carrier ⊆ (C.M.extend C.P hG).carrier := subset_genericExtension C.P hG.one_mem
  exact ⟨C.M.extend C.P hG, C.κ, hs C.mem, C.f, hs C.seq, U, hU,
    ⟨ccc_preserves_cardinals C.M C.P C.ccc hG C.mem C.cof.1, C.cof.2⟩, hcap.split,
    C.schedule.quiet C.mem C.cof.1.1 hG⟩

/-- The certificate is conditional on supplying a construction. -/
def Construction.consistent (C : Construction.{0}) : ConsistentWithZFC AmbientModel :=
  consistentOfModel C.exists_model

assert_standard_axioms Construction.consistent
assert_standard_axioms of_ambient

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
