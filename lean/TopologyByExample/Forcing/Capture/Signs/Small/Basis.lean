/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Ingredients
public import TopologyByExample.Forcing.Capture.Signs.Small.Enumerate

/-!
# A countable basis of variables at each parameter

Collect the variables of any finite family of arrays, with the
original parameter enlarged to remember every input. Measurably
enumerate the permitted variables without repetitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

variable {W D : ZFSet.{u}}

/-- Measurable lists of distinct variables from the specified pool. -/
structure Basis (S B W v : ZFSet.{u}) : Prop extends Array S B v where
  /-- Each list has no repetitions. -/
  inj : ∀ ⦃t⦄, t ∈ S → Function.Injective (seq v t)
  /-- The listed variables belong to the pool. -/
  pool : ∀ ⦃t⦄, t ∈ S → ∀ n, seq v t n ∈ W

/-- A basis containing all natural numbers. -/
structure Full (S B v : ZFSet.{u}) : Prop extends Basis S B S v where
  /-- The natural numbers are listed at each parameter. -/
  includes : ∀ t ∈ S, ∀ i, zfNat i ∈ Set.range (seq v t)

/-- The list contains each allowed configuration with support in the
specified set of constants and the parameter. -/
def ListsAll (F : Frame V S X B) (W D v : ZFSet.{u}) :=
  ∀ t ∈ S, ∀ x ∈ W, Supported F D t x → x ∈ Set.range (seq v t)

/-- Existence of a basis containing all variables with restricted supports. -/
theorem basis (F : Frame V S X B) (hs : Stored V S B) (hw : W ∈ B)
    (hω : ZFSet.omega ⊆ W) (hd : Constants V X B D) :
    ∃ v, Basis S B W v ∧ ListsAll F W D v := by
  obtain ⟨G, hg, he⟩ := F.list D hd
  obtain ⟨f, hf, hh⟩ := array_of_listing F.alg F.naturals hg
  have ha : ListsAll F W D f := by
    intro t ht x hx hp
    have hx' := F.alg.sub hw hx
    obtain ⟨l, hl, hl'⟩ := he _ ht _ hx' hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
    exact ⟨n, (hg.unique _ ht _ hl).unique ⟨hf.seq_mem ht n, hh _ ht _ hl⟩ ⟨hx', hl'⟩⟩
  obtain ⟨v, hv, h⟩ := enumerate F hs hf hw hω (by
    intro t ht n
    exact ha t ht _ (hω (zfNat_mem_omega n)) (by simp [Supported, F.supp_nat]))
  refine ⟨_, ⟨hv, fun _ ht ↦ (h _ ht).1, fun _ ht n ↦
    ((h _ ht).2 _ |>.mp ⟨n, rfl⟩).1⟩, fun t ht x hx hp ↦ ?_⟩
  exact ((h t ht).2 x).mpr ⟨hx, ha _ ht _ hx hp⟩

/-- A common basis containing the values of all the indicated arrays when
their parameters use only vertices in the joint parameter. -/
theorem common_basis (F : Frame V S X B) (hs : Stored V S B) (hw : W ∈ B)
    (hω : ZFSet.omega ⊆ W) {T : Set ZFSet.{u}} (ht : T.Finite)
    (ha : ∀ f ∈ T, Array S B f) :
    ∃ v, Basis S B W v ∧ ∀ t ∈ S, ∀ f ∈ T, ∀ x ∈ S, F.supp x ⊆ F.supp t →
      ∀ i, seq f x i ∈ W → seq f x i ∈ Set.range (seq v t) := by
  obtain ⟨D, hd, -, hh⟩ := supports F F.no_constants ht ha
  obtain ⟨v, hv, hu⟩ := basis F hs hw hω hd
  exact ⟨v, hv, fun _ ht f hf x hx h i hi ↦ hu _ ht _ hi fun _ hz ↦
    (hh f hf x hx _ (zfNat_mem_omega i) _ hz).imp id (fun e ↦ h e)⟩

end Germ

end TopologyByExample.Forcing.CaptureSmall
