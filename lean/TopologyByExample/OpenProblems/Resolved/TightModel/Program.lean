/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CrownReflect

/-!
# Parameters of the level forcing

Keep the model closure parameter, the row index and the raw
array space together in one tag. Its first two components must
be fixed by the isomorphism.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

variable {A₀ : Deck V} {S : D.Filters} {u₀ : ZFSet.{u}}

variable {D} {Λ : Kit V} {I₀ : Index V D.allRows} {h : ZFSet.{u}}

/-- Requirements on the choices of labels and tables. -/
structure Program (S : D.Filters) (I₀ : Index V D.allRows) (Λ : Kit V) : Prop where
  /-- The shifts are available. -/
  merging : Merging D.T
  /-- Bounds and backward tests. -/
  rule : Rule S I₀ Λ
  /-- The table space has no additional codes. -/
  tables : Λ.U ⊆ S.stock
  /-- Trace comparison is the table relation. -/
  traces : Λ.rel = S.Related I₀
  /-- Labels are triples of a countable ordinal, a row and a tree node. -/
  labels : Λ.L ⊆ ZFSet.prod (aleph1In V) (ZFSet.prod D.allRows D.T)
  /-- There is a label. -/
  inhabited : ∃ l, l ∈ Λ.L
  /-- There is a table. -/
  code : ∃ p, p ∈ Λ.U
  /-- Geometric interpretation of the tests. -/
  display : ∀ {τ} (hτ : τ ∈ V), D.Display (Λ.deck hτ)
  /-- Supply a master label above an arbitrary node. -/
  supply : ∀ {θ K}, Model V θ K → S.Equipped K → Filters.Indexed I₀ K →
    ∀ s ∈ D.T, ∃ l, Λ.Offers K l ∧ S.Master K (line l) ∧ s ⊆ point l

namespace Program

/-- The three parameters bundled in a tag. -/
abbrev tag (Λ : Kit V) (I₀ : Index V D.allRows) (z : ZFSet.{u}) :=
  ZFSet.pair Λ.raw (ZFSet.pair I₀.f z)

/-- A label in the model is fixed by an isomorphism fixing the row index. -/
theorem fixed (P₀ : Program S I₀ Λ) (I' : IsoPair V θ K L h)
    (hj : I₀.f ∈ K) (he : apply h I₀.f = I₀.f)
    (hl : l ∈ Λ.L) (hk : l ∈ K) : apply h l = l := by
  obtain ⟨α, ha, p, hp, rfl⟩ := ZFSet.mem_prod.mp (P₀.labels hl)
  obtain ⟨x, hx, s, hs, rfl⟩ := ZFSet.mem_prod.mp hp
  obtain ⟨hak, hpk⟩ := I'.model₁.unpair hk
  obtain ⟨hxk, hsk⟩ := I'.model₁.unpair hpk
  rw [I'.map_pair hak hpk, I'.map_pair hxk hsk, I₀.fixed I' hj he hx hxk,
    I'.fix hak (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In ha),
    I'.fix hsk (TreePoset.node_hered (TreePoset.mem_trees.mpr ⟨D.tree, D.souslin⟩) hs)]

/-- The tag fixes the parameters needed for the comparison of the arrays. -/
theorem aligned (P₀ : Program S I₀ Λ) (I' : IsoPair V θ K L h)
    (ht : tag Λ I₀ z ∈ K) (he : apply h (tag Λ I₀ z) = tag Λ I₀ z)
    (hc : Configured S Λ K) (hr : D.allRows ∈ K) :
    Λ.Aligned K h (tag Λ I₀ z) := by
  obtain ⟨ha, hb⟩ := I'.model₁.unpair ht
  obtain ⟨hf, hz⟩ := I'.model₁.unpair hb
  refine ⟨ht, he, ha, ?_, ?_, ?_⟩ <;> unfold tag at he <;>
    rw [I'.map_pair ha hb, I'.map_pair hf hz] at he
  · exact (ZFSet.pair_inj.mp he).1
  · exact fun _ hl ↦ P₀.fixed I' hf (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).1 hl
  intro p hp hk hp'
  rw [P₀.traces]
  exact S.related_image I₀ I' ⟨hr, hf⟩ hc.equipped.toPrepared
    (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2).1 (P₀.tables hp) hk (P₀.tables hp')

/-- Closure properties at a given tag. -/
structure Suitable (S : D.Filters) (I₀ : Index V D.allRows) (Λ : Kit V) (τ : ZFSet.{u}) :
    Prop where
  /-- Array parameters and all witness choices are present. -/
  config : ∀ {θ K}, Model V θ K → τ ∈ K → Configured S Λ K
  /-- The index and its domain are present. -/
  indexed : ∀ {θ K}, Model V θ K → τ ∈ K → Filters.Indexed I₀ K
  /-- The tag enforces agreement through the common cut. -/
  align : ∀ {θ K L h}, IsoPair V θ K L h → τ ∈ K → apply h τ = τ → Λ.Aligned K h τ

/-- A single ground tag suffices. -/
theorem suitable (P₀ : Program S I₀ Λ) : ∃ τ ∈ V, Suitable S I₀ Λ τ := by
  obtain ⟨l, hl⟩ := P₀.inhabited
  obtain ⟨p, hp⟩ := P₀.code
  obtain ⟨z, hz, h⟩ := (tagged_configured S Λ hl hp).both (Tagged.has D.allRows_mem)
  have hm {θ K} (N : Model V θ K) (ht : tag Λ I₀ z ∈ K) :=
    h N (N.unpair (N.unpair ht).2).2
  refine ⟨_, pair_mem Λ.raw_mem (pair_mem I₀.graph hz), fun N ht ↦ (hm N ht).1,
    fun N ht ↦ ⟨(hm N ht).2, (N.unpair (N.unpair ht).2).1⟩, ?_⟩
  intro θ K L h I' ht he
  exact P₀.aligned I' ht he (hm I'.model₁ ht).1 (hm I'.model₁ ht).2

end Program

end Chart

end TopologyByExample.Forcing.LevelSelection
