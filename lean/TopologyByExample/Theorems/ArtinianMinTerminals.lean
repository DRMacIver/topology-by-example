/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinDimension
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement

/-!
# Terminal arms at several minima on each closed line

The length of the initial part of an arm decides whether its first
point is a cut point. The fixed-point-free symmetry of the second
factor ensures there are at least two marks per line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.MultiMarks

open ChainAttachment
open MarkedFibres.InfiniteBase (Controlled IsolatedCuts)

universe u

/-- The properties of an extension by terminal arms. -/
structure Terminal (F Y E : Type u) [TopologicalSpace F] [TopologicalSpace Y]
    [TopologicalSpace E] (cut : Bool) : Prop extends Agreement E (F × Y) where
  /-- The tips of the new arms are closed. -/
  closed : HasClosedPoint E
  /-- The first point can be made a cut exactly when the product is connected. -/
  cuts : HasCutPoint E ↔ PreconnectedSpace (F × Y) ∧ cut = true
  /-- Only isolated nonclosed points can be cut points. -/
  isolated : PreconnectedSpace E → IsolatedCuts E
  /-- Each point is controlled by one neither isolated nor closed. -/
  control : Controlled (univ : Set E)
  /-- Closed discrete sets admit pairwise disjoint neighbourhoods. -/
  collectionwise : CollectionwiseHausdorffSpace E
  /-- A tip cannot be separated from the old subspace. -/
  notPseudo : ¬PseudonormalSpace E
  /-- The same two closed sets obstruct normality. -/
  notNormal : ¬NormalSpace E
  /-- First points of two arms have intersecting closures. -/
  notExtremal : ¬ExtremallyDisconnected E
  /-- The covering dimension test is unchanged. -/
  dimension : DimAtMostOneSpace E ↔ DimAtMostOneSpace (F × Y)

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]
  [Finite F] [Nonempty F] [T0Space F]
  [Infinite Y] [ArtinianSpace Y] [T0Space Y] [UltraconnectedSpace Y]

private theorem no_extremal_terminal (hm : ¬HomeomorphismFixedPointProperty Y)
    {n : ℕ} (m : Fin (n + 1)) :
    ¬ExtremallyDisconnected (ChainAttachment (point (F := F) (Y := Y)) m) := by
  obtain ⟨i, j, z, hn, hi, hj⟩ := common (F := F) hm
  have ho (l : Indices F Y) :
      IsOpen ({arm l 0} : Set (ChainAttachment point m)) := by
    simpa only [show Iic (0 : Fin (n + 1)) = {0} by ext; simp, image_singleton] using
      open_segment (a := point) (m := m) l 0
  exact not_extremal (fun he ↦ hn (arm.inj he).1) (ho i) (ho j)
    (across.mpr ⟨Fin.zero_le _, hi⟩) (across.mpr ⟨Fin.zero_le _, hj⟩)

private theorem terminal_aux (h : InitialChains Y (Nat.card F)) (hn : ¬HasClosedPoint Y)
    (hm : ¬HomeomorphismFixedPointProperty Y) {n : ℕ} (m : Fin (n + 1)) (ht : m < ⊤)
    (cut : Bool) (hcut : cut = true ↔ m = 0) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, Terminal F Y E cut := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (F × Y) := ArtinianSpace.prod
  have : Nonempty (Indices F Y) := nonempty
  have : Finite (Indices F Y) := finite
  let a := point (F := F) (Y := Y)
  let E := ChainAttachment a m
  have hl : RigidChainProduct.PreservesLines F Y := h.preserves
  have hc : ¬HasClosedPoint (F × Y) := product_no_closed hn
  have hk : ¬HasCutPoint (F × Y) := no_cut hn
  obtain ⟨he, hw, hp, hi, hy, hz⟩ := terminal (a := a) hc ht
  have ha : Agreement E (F × Y) := agreement hi antichain (permuted hl)
  refine ⟨E, inferInstance, ha, he, ?_, ?_,
    controlled_attachment hi antichain (permuted hl) (controlled_product hl (controlled h hn)),
    hw, hp, fun _ ↦ hp PseudonormalSpace.of_normal, no_extremal_terminal hm m,
    ⟨fun d ↦ ⟨(terminal_dimension le_rfl).mp d.out⟩,
      fun d ↦ ⟨(terminal_dimension le_rfl).mpr d.out⟩⟩⟩
  · constructor
    · intro h'
      refine ⟨ha.algebraic.connected.mp h'.toPreconnectedSpace, hcut.mpr ?_⟩
      exact (Fin.zero_le m).eq_or_lt.elim Eq.symm (fun h'' ↦ (hz h'' hk h').elim)
    exact fun h' ↦ hy (hcut.mp h'.2) h'.1
  intro h'
  have := ha.algebraic.connected.mp h'
  exact isolated_cuts hk hc

/-- Attach a terminal arm at each mark of a product with long initial
chains. Both choices keep covering dimension at most one unchanged. -/
theorem terminal_extension (h : InitialChains Y (Nat.card F)) (hn : ¬HasClosedPoint Y)
    (hm : ¬HomeomorphismFixedPointProperty Y) (cut : Bool) :
    ∃ E : Type u, ∃ _ : TopologicalSpace E, Terminal F Y E cut := by
  cases cut with
  | false => exact terminal_aux h hn hm (1 : Fin 3) (by decide) false (by decide)
  | true => exact terminal_aux h hn hm (0 : Fin 2) (by decide) true (by decide)

end TopologyByExample.MultiMarks
