/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FrechetJoin
public import TopologyByExample.Theorems.JoinTightness
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# One test of an eventual value

We keep the discrete observations of all sequence terms but record only
a homomorphic image of the eventual value. The sequence terms alone
give a common coarser Hausdorff first-countable topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.FrechetJoin

open OpenProblems.Solutions.OkunevProduct

variable {L G : Type} [AddCommGroup L] [AddCommGroup G] [TopologicalSpace G]

/-- The whole sequence observed in a product of discrete groups. -/
def terms : Egrp L →+ (ℕ → Disc L) where
  toFun e := e.val.2
  map_zero' := rfl
  map_add' _ _ := rfl

/-- The test applied to the eventual value. -/
def value (h : L →+ G) : Egrp L →+ G where
  toFun e := h e.val.1
  map_zero' := h.map_zero
  map_add' _ _ := h.map_add _ _

/-- The topology given by a single test and all the discrete observations. -/
@[instance_reducible] def tested (h : L →+ G) : TopologicalSpace (Egrp L) :=
  induced ((value h).prod terms) inferInstance

/-- The common topology of the discrete observations. -/
@[instance_reducible] def coarse (L : Type) [AddCommGroup L] : TopologicalSpace (Egrp L) :=
  induced terms inferInstance

/-- The common topology is Hausdorff, first countable and compatible with addition. -/
theorem coarse_properties (L : Type) [AddCommGroup L] :
    letI := coarse L
    IsTopologicalAddGroup (Egrp L) ∧ T2Space (Egrp L) ∧ FirstCountableTopology (Egrp L) := by
  let := coarse L
  have he : IsEmbedding (terms (L := L)) := ⟨⟨rfl⟩, injective_snd⟩
  exact ⟨isTopologicalAddGroup_induced terms, he.t2Space, he.firstCountableTopology⟩

/-- The test and observation map is an embedding. -/
theorem tested_embedding (h : L →+ G) :
    letI := tested h
    IsEmbedding ((value h).prod terms) := by
  let := tested h
  refine ⟨⟨rfl⟩, fun x y he ↦ ?_⟩
  have ht := congrArg Prod.snd he
  exact injective_snd ht

/-- Both observations are continuous. In particular the tested topology
is finer than the common topology. -/
theorem tested_continuous (h : L →+ G) :
    letI := tested h
    Continuous (value h) ∧ Continuous (terms (L := L)) ∧ tested h ≤ coarse L := by
  let := tested h
  have hmap := (tested_embedding h).continuous
  have hf := continuous_fst.comp hmap
  have hs := continuous_snd.comp hmap
  exact ⟨hf, hs, hs.le_induced⟩

/-- A Hausdorff Fréchet group target gives a Hausdorff Fréchet group topology. -/
theorem tested_frechet [IsTopologicalAddGroup G] [T2Space G] [FrechetUrysohnSpace G]
    (h : L →+ G) :
    letI := tested h
    IsTopologicalAddGroup (Egrp L) ∧ T2Space (Egrp L) ∧ FrechetUrysohnSpace (Egrp L) := by
  let := tested h
  have := product_first_countable (G := G) (Y := ℕ → Disc L)
  have he := tested_embedding h
  exact ⟨isTopologicalAddGroup_induced ((value h).prod terms), he.t2Space,
    he.isInducing.frechetUrysohnSpace⟩

/-- A countable base on the trace of the neighbourhood filter at every
point on every countable set suffices for the α₁ property. -/
theorem alpha_of_traces {X : Type*} [TopologicalSpace X]
    (h : ∀ x : X, ∀ s : Set X, s.Countable → (𝓝[s] x).IsCountablyGenerated) :
    Alpha.Space .one X :=
  Alpha.of_countably_generated h

/-- Countably based traces of neighbourhoods are preserved by binary products. -/
theorem traces_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hx : ∀ x : X, ∀ s : Set X, s.Countable → (𝓝[s] x).IsCountablyGenerated)
    (hy : ∀ y : Y, ∀ s : Set Y, s.Countable → (𝓝[s] y).IsCountablyGenerated) :
    ∀ z : X × Y, ∀ s : Set (X × Y), s.Countable → (𝓝[s] z).IsCountablyGenerated :=
  Alpha.small_prod hx hy

/-- Countable traces of the neighbourhood filters in the target suffice
for the α₁ property of the tested topology. -/
theorem tested_alpha (h : L →+ G)
    (hc : ∀ x : G, ∀ s : Set G, s.Countable → (𝓝[s] x).IsCountablyGenerated) :
    letI := tested h
    Alpha.Space .one (Egrp L) := by
  let := tested h
  have : Alpha.Space .one (G × (ℕ → Disc L)) :=
    alpha_of_traces (traces_prod hc (fun _ _ _ ↦ inferInstance))
  exact Alpha.of_embedding (tested_embedding h)

/-- Finitely many terms and the eventual value can be prescribed independently. -/
theorem prescribe (e : Egrp L) (F : Finset ℕ) (l : L) :
    ∃ z : Egrp L, z.val.1 = l ∧ ∀ j ∈ F, terms z j = terms e j := by
  let s : ℕ → Disc L := fun j ↦ if j ∈ F then terms e j else toDisc l
  have hs : (l, s) ∈ Egrp L := by
    refine ⟨F.sup id + 1, fun j hj ↦ ?_⟩
    have hn : j ∉ F := fun h ↦ Nat.not_succ_le_self _ (hj.trans (Finset.le_sup (f := id) h))
    change ofDisc (if j ∈ F then terms e j else toDisc l) = l
    simp only [hn, ↓reduceIte]
    rfl
  exact ⟨⟨_, hs⟩, rfl, fun j hj ↦ by simp [terms, s, hj]⟩

end TopologyByExample.FrechetJoin
