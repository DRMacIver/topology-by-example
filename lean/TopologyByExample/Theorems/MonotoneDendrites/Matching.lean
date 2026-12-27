/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Cuts
import Mathlib.Order.Preorder.Finite
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Two closed cut tests for maps of dendrites

Given placements of the same partial order into two rooted dendrites, match
points by requiring strict cut inequalities on either side to imply weak
ones on the other side. Compactness gives matches in both directions and
density of the target placement makes the match unique.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

namespace TopologyByExample.MonotoneDendrites

variable {I : Type*} {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {r : X} {s : Y} {e : I → X} {g : I → Y} {x : X} {y z : Y}

/-- A monotone surjection in the sense of continuum theory. -/
def MonotoneOnto (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧ ∀ y, IsConnected (f ⁻¹' {y})

/-- Agreement of two points to the extent detected by one pair of cuts. -/
def Fits (r : X) (s : Y) (u : X) (v : Y) (x : X) (y : Y) : Prop :=
  (Strict r u x → Under s v y) ∧ (Strict s v y → Under r u x)

/-- Agreement on all paired cuts. -/
def Matches (r : X) (s : Y) (e : I → X) (g : I → Y) (x : X) (y : Y) : Prop :=
  ∀ i, Fits r s (e i) (g i) x y

/-- Matching is symmetric. -/
theorem Matches.symm (h : Matches r s e g x y) : Matches s r g e y x :=
  fun i ↦ (h i).symm

variable [DendriteC2.Tree X] [DendriteC2.Tree Y]

/-- Both tests are closed conditions on the product. -/
theorem closed_fits (r u : X) (s v : Y) :
    IsClosed {p : X × Y | Fits r s u v p.1 p.2} :=
  (isClosed_imp ((open_strict r u).preimage continuous_fst)
    ((closed_upper s v).preimage continuous_snd)).inter
    (isClosed_imp ((open_strict s v).preimage continuous_snd)
      ((closed_upper r u).preimage continuous_fst))

/-- Matching is a closed relation. -/
theorem closed_matches (r : X) (s : Y) (e : I → X) (g : I → Y) :
    IsClosed {p : X × Y | Matches r s e g p.1 p.2} := by
  simp only [Matches, ofPred_forall]
  exact isClosed_iInter fun _ ↦ closed_fits _ _ _ _

omit [DendriteC2.Tree X] in
/-- The points matching a fixed point form an arc convex set. -/
theorem Matches.convex (h : Matches s r g e y x) (k : Matches s r g e z x)
    {u} (hu : u ∈ arcHull y z) : Matches s r g e u x := by
  intro i
  refine ⟨fun hi ↦ ?_, fun hi ↦ ((h i).2 hi).convex ((k i).2 hi) hu⟩
  rcases arc_under s hu with he | he
  · exact (h i).1 (hi.trans_le he)
  · exact (k i).1 (hi.trans_le he)

variable [PartialOrder I]

private theorem finite_match (he : Placed r e) (hg : Placed s g) (x : X) (F : Finset I) :
    ∃ y, ∀ i ∈ F, Fits r s (e i) (g i) x y := by
  let A := {i ∈ (F : Set I) | Under r (e i) x}
  rcases A.eq_empty_or_nonempty with ha | ha
  · refine ⟨s, fun i hi ↦ ⟨fun hx ↦ ?_, fun hs ↦ (hs.not_ge (.root _ _)).elim⟩⟩
    exact (notMem_empty i (ha ▸ (show i ∈ A from ⟨hi, hx.le⟩))).elim
  obtain ⟨j, hj, hm⟩ := (F.finite_toSet.subset (show A ⊆ ↑F from fun _ h ↦ h.1)).exists_maximal ha
  refine ⟨g j, fun i hi ↦ ⟨fun hx ↦ ?_, fun hy ↦ ((he i j).mp ((hg _ _).mpr hy.le)).trans hj.2⟩⟩
  apply (hg _ _).mp
  rcases hx.le.chain hj.2 with hl | hl
  · exact (he _ _).mpr hl
  · exact hm ⟨hi, hx.le⟩ ((he _ _).mpr hl)

/-- Every point has a match. -/
theorem Placed.exists_match (he : Placed r e) (hg : Placed s g) (x : X) :
    ∃ y, Matches r s e g x y := by
  classical
  let K (F : Finset I) := {y | ∀ i ∈ F, Fits r s (e i) (g i) x y}
  have hc (F) : IsClosed (K F) := by
    simp only [K, ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      (closed_fits _ _ _ _).preimage (continuous_const.prodMk continuous_id)
  have hd : Directed (· ⊇ ·) K := by
    intro F G
    exact ⟨F ∪ G, fun _ hy i hi ↦ hy i (Finset.mem_union_left _ hi),
      fun _ hy i hi ↦ hy i (Finset.mem_union_right _ hi)⟩
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    K hd (finite_match he hg x) (fun F ↦ (hc F).isCompact) hc
  exact ⟨y, fun i ↦ mem_iInter.mp hy {i} i (Finset.mem_singleton_self _)⟩

private theorem under_of_matches (he : Placed r e) (hg : Cuts s g)
    (h : Matches r s e g x y) (k : Matches r s e g x z) : Under s y z := by
  by_contra hn
  obtain ⟨i, j, hij, hj, hi⟩ := hg.separate hn
  exact hi ((k i).1 (((he.lt _ _).mp hij).trans_le ((h j).2 hj)))

/-- Density of the target cuts makes a match unique. -/
theorem Matches.unique (h : Matches r s e g x y) (k : Matches r s e g x z)
    (he : Placed r e) (hg : Cuts s g) : y = z :=
  (under_of_matches he hg h k).antisymm (under_of_matches he hg k h)

/-- Placing a system of cuts in another dendrite gives a monotone
surjection back to the original, taking corresponding cuts to each other. -/
theorem Placed.map (he : Placed r e) (hg : Cuts s g) :
    ∃ f : X → Y, MonotoneOnto f ∧ f r = s ∧ ∀ i, f (e i) = g i := by
  choose f hf using he.exists_match hg.placed
  have heq (x y) : f x = y ↔ Matches r s e g x y :=
    ⟨fun h ↦ h ▸ hf x, fun h ↦ (hf x).unique h he hg⟩
  have hs : Surjective f := by
    intro y
    obtain ⟨x, hx⟩ := hg.placed.exists_match he y
    exact ⟨x, (heq _ _).mpr hx.symm⟩
  refine ⟨f, ⟨?_, hs, ?_⟩, ?_, ?_⟩
  · apply continuous_of_isClosed_graph
    rw [show Function.graph f = {p : X × Y | Matches r s e g p.1 p.2} from
      Set.ext fun _ ↦ heq _ _]
    exact closed_matches _ _ _ _
  · intro y
    obtain ⟨x, hx⟩ := hs y
    refine ⟨⟨x, hx⟩, preconnected_of_convex (fun u hu v hv z hz ↦ ?_)⟩
    exact (heq z y).mpr (((heq _ _).mp hu).convex ((heq _ _).mp hv) hz)
  · exact (heq _ _).mpr fun _ ↦ ⟨fun h ↦ (h.not_ge (.root _ _)).elim,
      fun h ↦ (h.not_ge (.root _ _)).elim⟩
  · exact fun i ↦ (heq _ _).mpr fun j ↦
      ⟨fun h ↦ (hg.placed _ _).mp ((he _ _).mpr h.le),
       fun h ↦ (he _ _).mp ((hg.placed _ _).mpr h.le)⟩

end TopologyByExample.MonotoneDendrites
