/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Products
public import TopologyByExample.Theorems.AlphaSupports
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Local comparisons of sequences on countable supports

The comparison may depend on the point and on the countable
support. It need not be injective. In this generality it passes
to products and reflects four α-properties. The trick in reflecting
selection is to tag the values by an indiscrete coordinate, making
them distinguishable without changing any convergence tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

/-- Read convergence to x on the support D by labelling its points in Y. -/
def SimulatesOn {X : Type*} [TopologicalSpace X] (x : X) (D : Set X)
    (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∃ f : X → Y, ∀ a : ℕ → X, (∀ n, a n ∈ D) →
    (Tendsto a atTop (𝓝 x) ↔ Tendsto (f ∘ a) atTop (𝓝 (f x)))

/-- Every countable convergence problem in X can be read in Y. -/
def Simulates (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ (x : X) (D : Set X), D.Countable → SimulatesOn x D Y

variable {X Y Z W : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [TopologicalSpace W] {k : Kind}

/-- Combine comparisons on the two projections of a support. -/
theorem SimulatesOn.prod {x : X × Z} {D : Set (X × Z)}
    (h : SimulatesOn x.1 (Prod.fst '' D) Y) (h' : SimulatesOn x.2 (Prod.snd '' D) W) :
    SimulatesOn x D (Y × W) := by
  obtain ⟨f, hf⟩ := h
  obtain ⟨g, hg⟩ := h'
  refine ⟨Prod.map f g, fun a ha ↦ ?_⟩
  have h₁ := hf (Prod.fst ∘ a) fun n ↦ mem_image_of_mem _ (ha n)
  have h₂ := hg (Prod.snd ∘ a) fun n ↦ mem_image_of_mem _ (ha n)
  exact ⟨fun ht ↦ (h₁.mp ht.fst_nhds).prodMk_nhds (h₂.mp ht.snd_nhds),
    fun ht ↦ (h₁.mpr ht.fst_nhds).prodMk_nhds (h₂.mpr ht.snd_nhds)⟩

/-- Read a product point by point on every projection of a support. -/
theorem SimulatesOn.pi {I : Type*} {B C : I → Type*} [∀ i, TopologicalSpace (B i)]
    [∀ i, TopologicalSpace (C i)] {x : ∀ i, B i} {D : Set (∀ i, B i)}
    (h : ∀ i, SimulatesOn (x i) ((fun b ↦ b i) '' D) (C i)) :
    SimulatesOn x D (∀ i, C i) := by
  choose f hf using h
  refine ⟨fun b i ↦ f i (b i), fun a ha ↦ ?_⟩
  rw [tendsto_pi_nhds, tendsto_pi_nhds]
  exact forall_congr' fun i ↦ hf i (fun n ↦ a n i) fun n ↦ mem_image_of_mem _ (ha n)

namespace Simulates

/-- The relation is reflexive. -/
theorem refl (X : Type*) [TopologicalSpace X] : Simulates X X :=
  fun _ _ _ ↦ ⟨id, fun _ _ ↦ Iff.rfl⟩

/-- Only countably many intermediate labels need to be read. -/
theorem trans (h : Simulates X Y) (h' : Simulates Y Z) : Simulates X Z := by
  intro x D hd
  obtain ⟨f, hf⟩ := h x D hd
  obtain ⟨g, hg⟩ := h' (f x) _ (hd.image f)
  exact ⟨g ∘ f, fun a ha ↦ (hf a ha).trans
    (hg (f ∘ a) fun n ↦ mem_image_of_mem f (ha n))⟩

/-- Combine two comparisons. -/
theorem prod (h : Simulates X Y) (h' : Simulates Z W) : Simulates (X × Z) (Y × W) :=
  fun _ _ hd ↦ SimulatesOn.prod (h _ _ (hd.image _)) (h' _ _ (hd.image _))

/-- No bound on the number of factors is needed. -/
theorem pi {I : Type*} {B C : I → Type*} [∀ i, TopologicalSpace (B i)]
    [∀ i, TopologicalSpace (C i)] (h : ∀ i, Simulates (B i) (C i)) :
    Simulates (∀ i, B i) (∀ i, C i) :=
  fun _ _ hd ↦ SimulatesOn.pi fun i ↦ h i _ _ (hd.image _)

/-- Add indiscrete labels so that selections pull back to the original rows. -/
theorem selects {x : X} (h : ∀ D : Set X, D.Countable → SimulatesOn x D Y)
    (hk : k ≠ .half) (hy : Space k Y) : Selects k x := by
  intro s hs hdis
  let D := insert x (⋃ n, s n)
  let p : D := ⟨x, mem_insert _ _⟩
  have hd : D.Countable := (countable_iUnion (fun n ↦ (hs n).1)).insert _
  obtain ⟨f, hf⟩ := h D hd
  have : Countable D := hd
  obtain ⟨e, he⟩ := Countable.exists_injective_nat D
  let _ : TopologicalSpace ℕ := ⊤
  have ht : Space .one ℕ := by
    constructor
    intro z
    apply selects_of_countable
    rw [nhds_top]
    infer_instance
  let g : D → Y × ℕ := fun b ↦ (f b.val, e b)
  have hm : Matches p g := by
    refine ⟨fun _ _ h ↦ he (Prod.mk.inj h).2, fun a ↦ ?_⟩
    have ha := hf (Subtype.val ∘ a) fun n ↦ (a n).property
    rw [IsEmbedding.subtypeVal.tendsto_nhds_iff]
    refine ⟨fun hh ↦ ha.mpr hh.fst_nhds, fun hh ↦ (ha.mp hh).prodMk_nhds ?_⟩
    rw [nhds_top]
    exact tendsto_top
  have hu : Selects k p := hm.selects ((Companion.prod_one hk hy ht).out _)
  exact (selectsOn_iff_subspace (D := ⋃ n, s n) (x := x)).mpr hu s hs
    (fun i ↦ subset_iUnion s i) hdis

/-- Reflect each stable property on the whole space. -/
theorem space (h : Simulates X Y) (hk : k ≠ .half) (hy : Space k Y) : Space k X :=
  ⟨fun x ↦ selects (h x) hk hy⟩

end Simulates

end TopologyByExample.Alpha
