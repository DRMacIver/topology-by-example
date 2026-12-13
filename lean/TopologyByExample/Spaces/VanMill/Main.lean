/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanMill.Construction
public import TopologyByExample.Spaces.VanMill.CH
public import TopologyByExample.Spaces.VanMill.General
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Van Mill's translation group and its rigid puncture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

open VanMillProfile

/-- The two defining properties of the chosen proper subgroup. -/
theorem construction : subgroup ≠ ⊤ ∧
    (∀ K : Set Plane, IsClosed K → ¬ K.Countable → #↥(K ∩ (subgroup : Set Plane)) = 𝔠) ∧
    ∀ A : Set Carrier, A.Countable → ∀ f : Carrier → Carrier, ContinuousOn f Aᶜ →
      ∃ S : Set Carrier, #S < 𝔠 ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S :=
  (coded twice size_plane).choose_spec

/-- The injective special case of the extension theorem. -/
theorem extend_injection (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) (hi : InjOn f Aᶜ) :
    ∃ a : Carrier, ∀ x ∈ Aᶜ, f x = x + a :=
  extend A ha f hf fun _ ↦ Set.Subsingleton.countable
    fun _ hx _ hy ↦ hi hx.1 hy.1 (hx.2.trans hy.2.symm)

/-- Van Mill's Theorem 3.1 for the constructed group. -/
theorem translations (e : Carrier ≃ₜ Carrier) : ∃ a : Carrier, ∀ x, e x = x + a := by
  obtain ⟨a, ha⟩ := extend_injection ∅ countable_empty e e.continuous.continuousOn
    e.injective.injOn
  exact ⟨a, fun x ↦ ha x (by simp)⟩

/-- Under CH the countability assumption on fibres can be dropped at the
cost of allowing constant maps (van Mill's Theorem 4.1). -/
theorem dichotomy (ch : continuum.{0} = aleph 1) (A : Set Carrier) (ha : A.Countable)
    (f : Carrier → Carrier) (hf : ContinuousOn f Aᶜ) :
    (∃ a, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a, ∀ x ∈ Aᶜ, f x = x + a :=
  constant_or_translation_of_ch subgroup (fun _ ↦ meets_gdelta_of_meets_closed hits)
    dense_grid boolean (coded twice size_plane).choose_spec.2.2 ch A ha f hf

/-- Topological automorphisms are trivial. -/
theorem automorphism (e : Carrier ≃ₜ+ Carrier) : ∀ x, e x = x :=
  automorphism_eq_id translations e

/-- The compact-open group is isomorphic to the original group. -/
def evaluation :
    let : TopologicalSpace (Carrier ≃ₜ Carrier) := compactOpenHomeoTopology Carrier
    (Carrier ≃ₜ Carrier) ≃ₜ* Multiplicative Carrier :=
  evalZeroIso translations

/-- The topological group of homeomorphisms recovers the space. -/
theorem evaluation_iso :
    let : TopologicalSpace (Carrier ≃ₜ Carrier) := compactOpenHomeoTopology Carrier
    Nonempty ((Carrier ≃ₜ Carrier) ≃ₜ* Multiplicative Carrier) := ⟨evaluation⟩

/-- The self-map case of Theorem 4.1. -/
theorem self_maps (ch : continuum.{0} = aleph 1) (f : Carrier → Carrier) (hf : Continuous f) :
    (∃ a, ∀ x, f x = a) ∨ ∃ a, ∀ x, f x = x + a := by
  simpa using dichotomy ch ∅ countable_empty f hf.continuousOn

/-- Every compact subset is countable. -/
theorem small_compact : ∀ K : Set Carrier, IsCompact K → K.Countable :=
  compact_countable subgroup
    (fun he ↦ (coded twice size_plane).choose_spec.1 (SetLike.coe_injective he)) hits

instance : SecondCountableTopology Carrier :=
  IsEmbedding.subtypeVal.secondCountableTopology
instance : PunctiformSpace Carrier := punctiform small_compact
instance : AdmitsTopologicalGroupStructure Carrier := admitsTopologicalGroupStructure
instance : UniquelyHomogeneousSpace Carrier := uniquelyHomogeneous translations
instance : CompactOpenHomeoGroup Carrier := compactOpenHomeoGroup translations
instance : TorsionHomeomorphismGroup Carrier := torsion boolean translations
instance : AbelianHomeomorphismGroup Carrier := abelian translations
instance : BihomogeneousSpace Carrier := bihomogeneous boolean

/-- This transitive group of involutions is uncountable. -/
theorem uncountable_group : ¬CountableHomeomorphismGroup Carrier :=
  not_countableHomeomorphismGroup

/-- The group has size continuum. -/
theorem cardinality : #(Carrier ≃ₜ Carrier) = 𝔠 := by
  obtain ⟨x, y, hn⟩ := exists_pair_ne Carrier
  let : TopologicalSpace (Carrier ≃ₜ Carrier) := compactOpenHomeoTopology Carrier
  rw [mk_congr (evalZeroHomeomorph translations).toEquiv]
  refine le_antisymm cardinal_mk_le_continuum_of_secondCountable_t0 ?_
  simpa using large_connected isPreconnected_univ (mem_univ x) (mem_univ y) hn

/-- A dense connected complement cannot be totally disconnected. -/
private theorem no_dispersion {Y : Type} [TopologicalSpace Y] [T1Space Y] [Nontrivial Y]
    (h : ∀ A : Set Y, A.Countable → Dense Aᶜ ∧ IsPreconnected Aᶜ) :
    ¬HasCountableDispersionSet Y := by
  rintro ⟨A, ha, hd⟩
  obtain ⟨dens, conn⟩ := h A ha
  have hs := hd _ Subset.rfl conn
  have hu := hs.isClosed.closure_eq.symm.trans dens.closure_eq
  rw [hu] at hs
  exact not_subsingleton Y ⟨fun x y ↦ hs (mem_univ x) (mem_univ y)⟩

/-- No countable deletion disperses the group. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Carrier :=
  no_dispersion fun _ ha ↦ deletion
    ((le_aleph0_iff_set_countable.mpr ha).trans_lt aleph0_lt_continuum)

/-- Theorem 6.1 holds at every point. -/
theorem rigid_compl (p : Carrier) : RigidSpace ({p}ᶜ : Set Carrier) :=
  punctured_rigid extend_injection p

/-- The rigid space obtained by removing the identity. -/
abbrev Punctured := ↥({0}ᶜ : Set Carrier)

namespace Punctured

instance : RigidSpace Punctured := rigid_compl 0

instance : ConnectedSpace Punctured :=
  isConnected_iff_connectedSpace.mp
    (let h := deletion (A := {0}) (mk_le_aleph0.trans_lt aleph0_lt_continuum)
     ⟨h.1.nonempty, h.2⟩)

instance : LocallyConnectedSpace Punctured := isOpen_compl_singleton.locallyConnectedSpace
instance : BaireSpace Punctured := baireSpace_open_of_meets_closed hits isOpen_compl_singleton
instance : PunctiformSpace Punctured := punctiform fun _ hk ↦
  countable_of_injective_of_countable_image Subtype.val_injective.injOn
    (small_compact _ (hk.image continuous_subtypeVal))

instance : Nontrivial Punctured := by
  obtain ⟨x, hx⟩ := (deletion (A := {0}) (mk_le_aleph0.trans_lt aleph0_lt_continuum)).1.nonempty
  obtain ⟨y, hy⟩ := (deletion (A := {0, x}) (mk_le_aleph0.trans_lt aleph0_lt_continuum)).1.nonempty
  exact ⟨⟨x, hx⟩, ⟨y, fun h ↦ hy (Or.inl h)⟩, fun e ↦ hy
    (Or.inr (congrArg Subtype.val e.symm))⟩

/-- The puncture also withstands any countable deletion. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Punctured := by
  apply no_dispersion
  intro A ha
  have he : Subtype.val '' Aᶜ = (insert 0 (Subtype.val '' A) : Set Carrier)ᶜ := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩ (hz | ⟨z, hz, he⟩)
      · exact y.property hz
      · exact hy (Subtype.val_injective he ▸ hz)
    · intro hx
      exact ⟨⟨x, fun he ↦ hx (Or.inl he)⟩, fun h ↦ hx (Or.inr ⟨_, h, rfl⟩), rfl⟩
  obtain ⟨hd, hc⟩ := deletion ((le_aleph0_iff_set_countable.mpr
    ((ha.image Subtype.val).insert 0)).trans_lt aleph0_lt_continuum)
  rw [← he] at hd hc
  exact ⟨IsInducing.subtypeVal.dense_iff.mpr fun x ↦ hd x.val,
    IsInducing.subtypeVal.isPreconnected_image.mp hc⟩

/-- Under CH a continuous self-map of the puncture is constant or the identity. -/
theorem constant_or_id (ch : continuum.{0} = aleph 1)
    (f : Punctured → Punctured) (hf : Continuous f) :
    (∀ x y, f x = f y) ∨ f = id :=
  punctured_constant_or_id (dichotomy ch) 0 f hf

end Punctured
end TopologyByExample.VanMill
