/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentMarks
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement
public import TopologyByExample.Theorems.ArtinianMarkedCutControl
import TopologyByExample.Theorems.ArtinianEndModels

/-!
# Closed points and cut points on products with an initial chain

The extension uses all closed points of the product when there are
any. Otherwise it marks the generic points over closed points of the
finite factor. Both choices fix the algebraic, symmetry and covering
properties while allowing control of separation and cut points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.ChainAttachment

universe u

variable {X F Y : Type u} [TopologicalSpace X] [TopologicalSpace F] [TopologicalSpace Y]

private theorem three {A B C : Set X} (ha : IsClosed A) (hb : IsClosed B) (hc : IsClosed C)
    (hab : Disjoint A B) (hac : Disjoint A C) (hbc : Disjoint B C)
    (p : X) (hA : ∃ x ∈ A, p ⤳ x) (hB : ∃ x ∈ B, p ⤳ x) (hC : ∃ x ∈ C, p ⤳ x) :
    ¬ DimAtMostOneSpace X := by
  intro hd
  let K : Option Bool → Set X
    | none => A
    | some false => B
    | some true => C
  have hs := hd.out.closed_bound p K (by
    rintro (_ | (_ | _)) <;> assumption) (by
    rintro (_ | (_ | _)) (_ | (_ | _)) h <;>
      first | exact (h rfl).elim | exact hab | exact hac | exact hbc |
        exact hab.symm | exact hac.symm | exact hbc.symm) (by
    rintro (_ | (_ | _)) <;> assumption)
  exact (by decide : ¬ Fintype.card (Option Bool) ≤ 1 + 1) hs

private theorem ultra_of_dimension [Nonempty (closedPoints F)] {b : Y} (hb : ∀ y, b ⤳ y)
    {n : ℕ} {m : Fin (n + 1)} (hm : m < ⊤)
    (hd : DimAtMostOneSpace (ChainAttachment (mark (F := F) b) m)) : UltraconnectedSpace Y := by
  obtain ⟨i⟩ := ‹Nonempty (closedPoints F)›
  let E := ChainAttachment (mark (F := F) b) m
  let f : F × Y → E := old
  refine ⟨fun y z ↦ ?_⟩
  by_contra hn
  have hdis : Disjoint (closure {y}) (closure {z}) := disjoint_left.mpr
    fun t hy hz ↦ hn ⟨t, hy, hz⟩
  have hcl : IsClosedEmbedding f := old_closed
  have hsep (D : Set (F × Y)) : Disjoint ({arm i ⊤} : Set E) (f '' D) := by
    simp [f, E]
  have hp (t : Y) : (arm i 0 : E) ⤳ old (i.val, t) := across.mpr
    ⟨Fin.zero_le _, specializes_prod.mpr ⟨specializes_rfl, hb _⟩⟩
  exact three (arm_isClosed.mpr ⟨rfl, hm⟩)
    (hcl.isClosedMap _ (isClosed_closure.preimage continuous_snd))
    (hcl.isClosedMap _ (isClosed_closure.preimage continuous_snd))
    (hsep _) (hsep _) (disjoint_image_of_injective hcl.injective (hdis.preimage Prod.snd))
    (arm i 0) ⟨_, mem_singleton _, arm_spec.mpr ⟨rfl, le_top⟩⟩
    ⟨_, mem_image_of_mem f (show (i.val, y) ∈ Prod.snd ⁻¹' closure {y}
      from subset_closure (mem_singleton _)), hp _⟩
    ⟨_, mem_image_of_mem f (show (i.val, z) ∈ Prod.snd ⁻¹' closure {z}
      from subset_closure (mem_singleton _)), hp _⟩ hd

/-- Simultaneous conclusions for a product equipped with new closed or cut points. -/
structure ProductExtension (F Y E : Type u) [TopologicalSpace F] [TopologicalSpace Y]
    [TopologicalSpace E] (cut : Bool) : Prop extends Agreement E (F × Y) where
  /-- A closed point always exists. -/
  closed : HasClosedPoint E
  /-- The chosen cut point behaviour in the connected case. -/
  cuts : HasCutPoint E ↔ PreconnectedSpace (F × Y) ∧ cut = true
  /-- The positions of cuts and the action on isolated and closed points. -/
  pointTests : PointTests F Y E
  /-- Collectionwise Hausdorffness. -/
  collectionwise : CollectionwiseHausdorffSpace E ↔
    ¬HasClosedPoint Y ∨ CollectionwiseHausdorffSpace (F × Y)
  /-- Pseudonormality. -/
  pseudo : PseudonormalSpace E ↔ HasClosedPoint Y ∧ PseudonormalSpace (F × Y)
  /-- Normality. -/
  normal : NormalSpace E ↔ HasClosedPoint Y ∧ NormalSpace (F × Y)
  /-- Extremal disconnectedness. -/
  extremal : ExtremallyDisconnected E ↔ DiscreteTopology F ∧ ¬HasClosedPoint Y
  /-- Exact effect on covering dimension at most one. -/
  dimension : DimAtMostOneSpace E ↔
    DimAtMostOneSpace (F × Y) ∧ (HasClosedPoint Y ∨ UltraconnectedSpace Y)

variable [Finite F] [Nontrivial F] [T0Space F] [Infinite Y] [ArtinianSpace Y] [T0Space Y]

private theorem product_existing (h : InitialChain Y (Nat.card F)) (hc : HasClosedPoint Y) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, ProductExtension F Y E true := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have : Finite (closedPoints (F × Y)) := finite_closed
  have : Nonempty (closedPoints (F × Y)) := closed_product_nonempty
  let a := (Subtype.val : closedPoints (F × Y) → F × Y)
  let E := ChainAttachment a (0 : Fin 1)
  obtain ⟨he, hw, hp, hd, hk, hi⟩ := predecessor (a := a) fun i ↦ i.property
  have ha : Agreement E (F × Y) := agreement (hi (isolated_specialisation h))
    (fun i j hs ↦ Subtype.ext (show a j = a i from
      hs.mem_closed i.property (mem_singleton _)).symm) (fun e ↦ ⟨closedPerm e, fun _ ↦ rfl⟩)
  obtain ⟨x⟩ := ‹Nonempty (closedPoints (F × Y))›
  refine ⟨E, inferInstance, ha, he.mpr ⟨x.val, x.property⟩,
    ⟨fun h' ↦ ⟨ha.algebraic.connected.mp h'.toPreconnectedSpace, rfl⟩,
      fun h' ↦ hk h'.1⟩, existing_tests h hc, ?_, ?_, ?_, ?_, ?_⟩
  · exact hw.trans ⟨Or.inr, fun h' ↦ h'.resolve_left (not_not.mpr hc)⟩
  · exact hp.trans ⟨fun h' ↦ ⟨hc, h'⟩, And.right⟩
  · exact (normal_iff (a := a) (m := (0 : Fin 1)) rfl).trans
      ⟨fun h' ↦ ⟨hc, h'⟩, And.right⟩
  · refine iff_of_false (fun h' ↦ ?_) (fun he ↦ he.2 hc)
    have := ArtinianSpace.alexandrov (X := F × Y)
    have ho := isolated_mark (a := a) (m := (0 : Fin 1)) x
    obtain ⟨z, hs, hn, _⟩ := isolated_specialisation h (a x) ho
    exact hn (show z = a x from hs.mem_closed x.property (mem_singleton _)).symm
  exact ⟨fun h' ↦ ⟨⟨(hd 1).mp h'.out⟩, Or.inl hc⟩, fun h' ↦ ⟨(hd 1).mpr h'.1.out⟩⟩

private theorem product_new (h : InitialChain Y (Nat.card F)) (hc : ¬ HasClosedPoint Y)
    {n : ℕ} (m : Fin (n + 1)) (hm : m < ⊤) (cut : Bool) (hcut : cut = true ↔ m = 0) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, ProductExtension F Y E cut := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have : Nonempty (closedPoints F) := finite_closed_nonempty
  obtain ⟨b, hb⟩ := (ArtinianEnds.End.generic_of_initial h).out
  let a := mark (F := F) b
  let E := ChainAttachment a m
  obtain ⟨he, hw, hp, hi, hk, hn⟩ := terminal (a := a) (product_no_closed hc) hm
  have ha : Agreement E (F × Y) := agreement hi (marks_incomparable b) (marks_permuted h hb)
  refine ⟨E, inferInstance, ha, he, ?_, terminal_tests h hc hb hm, iff_of_true hw (Or.inl hc),
    iff_of_false hp (fun h' ↦ hc h'.1),
    iff_of_false (fun _ ↦ hp PseudonormalSpace.of_normal) (fun h' ↦ hc h'.1),
    (ed_mark_iff hb).trans ⟨fun h' ↦ ⟨h', hc⟩, And.left⟩, ?_⟩
  · constructor
    · intro h'
      refine ⟨ha.algebraic.connected.mp h'.toPreconnectedSpace, hcut.mpr ?_⟩
      exact (Fin.zero_le m).eq_or_lt.elim Eq.symm (fun h'' ↦ (hn h'' product_no_cut h').elim)
    exact fun h' ↦ hk (hcut.mp h'.2) h'.1
  refine ⟨fun h' ↦ ⟨⟨dimension_restrict h'.out⟩, Or.inr (ultra_of_dimension hb hm h')⟩, ?_⟩
  rintro ⟨hd, hu⟩
  have := hu.resolve_left hc
  exact ⟨(dimension_iff_of_marks (marks_disjoint hb) (marks_ultra hb) le_rfl).mpr hd.out⟩

/-- Attach finite chains to a product with a long initial chain. A new
closed point can be introduced with or without a cut point. When the
product already has closed points, add a predecessor to each. -/
theorem product_extension (h : InitialChain Y (Nat.card F)) (cut : Bool)
    (hcut : HasClosedPoint Y → cut = true) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, ProductExtension F Y E cut := by
  by_cases hc : HasClosedPoint Y
  · rw [hcut hc]; exact product_existing h hc
  cases cut with
  | false => exact product_new h hc (1 : Fin 3) (by decide) false (by decide)
  | true => exact product_new h hc (0 : Fin 2) (by decide) true (by decide)

end TopologyByExample.ChainAttachment
