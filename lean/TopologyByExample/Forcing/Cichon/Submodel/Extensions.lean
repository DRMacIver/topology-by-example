/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Submodel.Diagram

/-!
# Simultaneous generic extensions over a collapsed ground

Choose one generic for the ambient algebra. Restriction gives a generic
for every member of the diagram. The extensions are nested whenever the
algebras are, and all sit in a common generic extension of the same ground.

Any countable collection of assertions about the corresponding individual
extensions transfers simultaneously, provided each assertion holds over
almost every hull for every generic of the corresponding collapsed cone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

open Filter

namespace TopologyByExample.Forcing.Reflection

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B] {I : Type v}

namespace ConeDiagram

variable {s : Hull.{u}} {F : I → CompleteSubalgebra B} (D : ConeDiagram s F)

/-- Restrict an ambient filter to one member of the diagram. -/
def part (G : Set ZFSet.{u}) (i : I) : Set ZFSet.{u} := (D.toTop i).preimage G

theorem part_edge (G : Set ZFSet.{u}) (i j : I) (h : F i ≤ F j) :
    (D.edge i j h).preimage (D.part G j) = D.part G i := by
  rw [part, part, ← CompleteEmbedding.preimage_comp, D.triangle i j h]

variable {G : Set ZFSet.{u}} (hG : IsGeneric D.full.poset G)

include hG in
theorem generic (i : I) : IsGeneric (D.step i).poset (D.part G i) :=
  (D.toTop i).preimage_isGeneric hG

/-- The actual countable transitive model obtained by restricting the
ambient generic and extending the common ground by that restriction. -/
def N (i : I) : CTM.{u} := s.model.extend (D.step i).poset (D.generic hG i)

theorem ground_subset (i : I) : s.model.carrier ⊆ (D.N hG i).carrier :=
  subset_genericExtension _ (D.generic hG i).one_mem

theorem subset (i j : I) (h : F i ≤ F j) : (D.N hG i).carrier ⊆ (D.N hG j).carrier := by
  change genericExtension s.model.carrier (D.step i).poset.P (D.part G i) ⊆
    genericExtension s.model.carrier (D.step j).poset.P (D.part G j)
  rw [← D.part_edge G i j h]
  exact (D.edge i j h).genericExtension_subset _

theorem subset_full (i : I) :
    (D.N hG i).carrier ⊆ (s.model.extend D.full.poset hG).carrier :=
  (D.toTop i).genericExtension_subset G

theorem monotone [Preorder I] (hF : Monotone F) :
    Monotone (fun i ↦ (D.N hG i).carrier) :=
  fun i j h ↦ D.subset hG i j (hF h)

theorem exists_generic : ∃ G, IsGeneric D.full.poset G := by
  obtain ⟨G, hg, _⟩ := Forcing.exists_generic s.model D.full.poset D.full.poset.one_mem_P
  exact ⟨G, hg⟩

end ConeDiagram

theorem eventually_models [Countable I] (F : I → CompleteSubalgebra B) (hc : BooleanCCC B)
    (Φ : I → Hull.{u} → Set ZFSet.{u} → Prop)
    (h : ∀ i, ∀ᶠ s in hulls, ∀ Q : ForcingPoset s.model.carrier,
      Restriction s (BooleanForcing.poset (F i)) Q → HasCCC s.model.carrier Q →
        ∀ G, ∀ hg : IsGeneric Q G, Φ i s (s.model.extend Q hg).carrier) :
    ∀ᶠ s in hulls, ∃ D : ConeDiagram s F, HasCCC s.model.carrier D.full.poset ∧
      ∀ G, ∀ hg : IsGeneric D.full.poset G, ∀ i, Φ i s (D.N hg i).carrier := by
  filter_upwards [eventually_diagram F, eventually_countable_forall.mpr h] with s hD hs
  obtain ⟨D⟩ := hD
  exact ⟨D, D.full_ccc hc,
    fun _ hg i ↦ hs i _ (D.step i).restrict (D.step_ccc hc i) _ (D.generic hg i)⟩

end TopologyByExample.Forcing.Reflection
