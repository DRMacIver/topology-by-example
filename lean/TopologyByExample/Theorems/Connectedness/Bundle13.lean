/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
import TopologyByExample.Operators.ConsolidatedPart03
import all TopologyByExample.Spaces.GroupsAndActions.Bundle08
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
import all TopologyByExample.Theorems.AlgebraicTopology.Bundle02
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle03
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness.Bundle04
import TopologyByExample.Theorems.DomainTheory.Bundle03
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.General.Bundle22
import all TopologyByExample.Theorems.Polish.Bundle03
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle13`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CutPointExamples
section _Consolidated_001

/-!
# Cut-point spaces and attaching lines

Each cut point is open or closed. The sides of the cut points directed
away from a fixed root give an obstruction to compactness. In the other
direction, every connected nonempty T₁ space is a retract of a cut-point
space obtained by attaching a real line to each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CutPointSpace

variable [CutPointSpace X]

/-- A singleton whose removal disconnects a connected space is open or closed. -/
theorem open_or_closed (p : X) : IsOpen ({p} : Set X) ∨ IsClosed ({p} : Set X) := by
  have h := cut p
  unfold IsPreconnected at h
  push Not at h
  obtain ⟨u, v, hu, hv, hcov, ⟨x, hx, hxu⟩, ⟨y, hy, hyv⟩, hd⟩ := h
  have hsub : u ∩ v ⊆ {p} := by
    intro x hx
    by_contra hxp
    have : x ∈ ({p} : Set X)ᶜ ∩ (u ∩ v) := ⟨hxp, hx⟩
    exact Set.notMem_empty x (hd ▸ this)
  by_cases hp : p ∈ u ∪ v
  · obtain ⟨z, -, hz⟩ := isPreconnected_univ u v hu hv (by grind)
      ⟨x, mem_univ x, hxu⟩ ⟨y, mem_univ y, hyv⟩
    have : u ∩ v = {p} := by grind
    exact .inl (this ▸ hu.inter hv)
  · have : u ∪ v = {p}ᶜ := by grind
    exact .inr (isOpen_compl_iff.mp (this ▸ hu.union hv))

/-- Every point of a cut-point space is locally closed. -/
theorem td : TDSpace X :=
  ⟨fun p ↦ (open_or_closed p).elim IsOpen.isLocallyClosed IsClosed.isLocallyClosed⟩

/-- Every nonempty directed set in a cut-point space has a maximum. -/
theorem dSpace : DSpace X := by
  let : TDSpace X := td
  refine ⟨t0Space_of_tdSpace, fun D hD hd ↦ ?_⟩
  suffices ∃ x ∈ D, ∀ y ∈ D, SpecLE y x by
    obtain ⟨x, hx, hm⟩ := this
    exact ⟨x, ⟨hm, fun _ h ↦ h x hx⟩, subset_closure hx⟩
  by_cases h : ∃ x ∈ D, IsOpen ({x} : Set X)
  · obtain ⟨x, hx, ho⟩ := h
    refine ⟨x, hx, fun y hy ↦ ?_⟩
    obtain ⟨z, -, hxz, hyz⟩ := hd x hx y hy
    have hz : z = x := specLE_iff_forall_isOpen.mp hxz _ ho rfl
    exact hz ▸ hyz
  · obtain ⟨x, hx⟩ := hD
    refine ⟨x, hx, fun y hy ↦ ?_⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    have hc := (open_or_closed z).resolve_left fun ho ↦ h ⟨z, hz, ho⟩
    have he : x = z := hc.closure_subset hxz
    exact he.symm ▸ hyz

/-- A cut-point space has at least one closed point. -/
theorem closedPoint : HasClosedPoint X := by
  constructor
  by_contra h
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun p ↦
    (open_or_closed p).resolve_right fun hp ↦ h ⟨p, hp⟩
  exact h ⟨Classical.arbitrary X, isClosed_singleton⟩

/-- An away side, chosen relative to a fixed root. -/
private structure Side (b p : X) where
  far : Set X
  near : Set X
  far_nonempty : far.Nonempty
  root : b ∉ far
  cover : far ∪ near = {p}ᶜ
  separated : SeparatedPair far near

private theorem side_nonempty (b p : X) : Nonempty (Side b p) := by
  obtain ⟨u, v, hu, hv, hcov, hd⟩ := exists_separatedPair (cut p)
  by_cases hb : b ∈ u
  · exact ⟨⟨v, u, hv, fun h ↦ disjoint_left.mp hd.1 hb (subset_closure h),
      (union_comm ..).trans hcov, hd.symm⟩⟩
  exact ⟨⟨u, v, hu, hb, hcov, hd⟩⟩

namespace Side

variable {b p q : X}

omit [CutPointSpace X] in
private theorem disjoint (s : Side b p) : Disjoint s.far s.near :=
  s.separated.1.mono_right subset_closure

omit [CutPointSpace X] in
private theorem self (s : Side b p) : p ∉ s.far := by
  intro hp
  have h : p ∈ s.far ∪ s.near := Or.inl hp
  rw [s.cover] at h
  exact h rfl

omit [CutPointSpace X] in
private theorem outside (s : Side b p) {x : X} (hx : x ∉ s.far) : x ∈ insert p s.near := by
  by_cases h : x = p
  · exact Or.inl h
  have h' : x ∈ s.far ∪ s.near := by rw [s.cover]; exact h
  exact Or.inr (h'.resolve_left hx)

omit [CutPointSpace X] in
private theorem cl (s : Side b p) : closure s.far ⊆ insert p s.far := by
  intro x hx
  by_cases h : x = p
  · exact Or.inl h
  have h' : x ∈ s.far ∪ s.near := by rw [s.cover]; exact h
  exact Or.inr (h'.resolve_right fun hn ↦ disjoint_left.mp s.separated.2 hn hx)

private theorem step (s : Side b p) (t : Side b q) (hq : q ∈ s.far) :
    insert q t.far ⊆ s.far := by
  have hpre := isPreconnected_insert_of_separatedPair s.cover s.separated
  have hsub : insert p s.near ⊆ t.far ∪ t.near := by
    rw [t.cover]
    rintro x hx (rfl : x = q)
    rcases hx with rfl | hx
    · exact s.self hq
    exact disjoint_left.mp s.disjoint hq hx
  have h := (subset_left_or_right_of_separatedPair hpre hsub t.separated).resolve_left
    fun h ↦ t.root (h (s.outside s.root))
  exact insert_subset hq fun _ hx ↦ by
    by_contra hn
    exact disjoint_left.mp t.disjoint hx (h (s.outside hn))

omit [CutPointSpace X] in
private theorem open_piece (s : Side b p) :
    (interior (insert p s.far)).Nonempty := by
  obtain ⟨x, hx⟩ := s.far_nonempty
  refine ⟨x, interior_maximal (t := (closure s.near)ᶜ) ?_ isClosed_closure.isOpen_compl
    (disjoint_left.mp s.separated.1 hx)⟩
  intro y hy
  by_cases h : y = p
  · exact Or.inl h
  have h' : y ∈ s.far ∪ s.near := by rw [s.cover]; exact h
  exact Or.inr (h'.resolve_right fun hn ↦ hy (subset_closure hn))

end Side

/-- A nonempty compact connected space has a non-cut point, without any
separation axiom. -/
theorem not_compact : ¬ CompactSpace X := by
  intro h
  let b := Classical.arbitrary X
  let s (p : X) := Classical.choice (side_nonempty b p)
  let r (p q : X) := q ∈ (s p).far
  have step {p q : X} (hq : r p q) : (s q).far ⊆ (s p).far :=
    (subset_insert _ _).trans ((s p).step (s q) hq)
  have trans {p q z : X} (hq : r p q) (hz : r q z) : r p z := step hq hz
  suffices hchain : ∀ c : Set X, IsChain r c → c.Nonempty → ∃ z, ∀ x ∈ c, r x z by
    obtain ⟨m, hm⟩ := exists_maximal_of_nonempty_chains_bounded hchain trans
    obtain ⟨z, hz⟩ := (s m).far_nonempty
    exact (s m).self (trans (q := z) hz (hm z hz))
  intro c hc hne
  let : Nonempty c := hne.to_subtype
  let F (p : c) := closure (s p).far
  have hd : Directed (· ⊇ ·) F := by
    intro x y
    rcases eq_or_ne x y with rfl | hxy
    · exact ⟨x, Subset.rfl, Subset.rfl⟩
    rcases hc x.property y.property (fun he ↦ hxy (Subtype.ext he)) with h | h
    · exact ⟨y, closure_mono (step h), Subset.rfl⟩
    · exact ⟨x, Subset.rfl, closure_mono (step h)⟩
  obtain ⟨q, hq⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F hd
    (fun p ↦ (s p).far_nonempty.closure) (fun _ ↦ isClosed_closure.isCompact)
    (fun _ ↦ isClosed_closure)
  obtain ⟨z, hz⟩ := (s q).far_nonempty
  refine ⟨z, fun x hx ↦ ?_⟩
  rcases (s x).cl (mem_iInter.mp hq ⟨x, hx⟩) with h | h
  · exact (show q = x from h) ▸ hz
  exact trans (q := q) h hz

/-- The interiors of the away sides admit no minimal member. -/
theorem not_artinian : ¬ ArtinianSpace X := by
  intro h
  let b := Classical.arbitrary X
  let s (p : X) := Classical.choice (side_nonempty b p)
  let U (p : X) : Opens X := ⟨interior (s p).far, isOpen_interior⟩
  obtain ⟨_, ⟨p, rfl⟩, hp⟩ := h.has_min (range U) (range_nonempty _)
  obtain ⟨z, hz⟩ := (s p).far_nonempty
  obtain ⟨q, hq⟩ := (s z).open_piece
  have hqp := interior_mono ((s p).step (s z) hz) hq
  apply hp (U q) (mem_range_self q)
  refine lt_of_le_not_ge (interior_mono ?_) (fun h ↦ (s q).self (interior_subset (h hqp)))
  exact (subset_insert _ _).trans ((s p).step (s q) (interior_subset hqp))

/-- A cut-point space cannot be hyperconnected, since deletion of a
closed point leaves two disjoint nonempty open sets. -/
theorem not_preirreducible : ¬ PreirreducibleSpace X := by
  intro h
  obtain ⟨p, hp⟩ := (closedPoint (X := X)).exists_isClosed
  apply cut p
  intro U V hU hV _ h1 h2
  obtain ⟨x, ⟨hx, hu⟩, -, hv⟩ := nonempty_preirreducible_inter (hp.isOpen_compl.inter hU)
    (hp.isOpen_compl.inter hV) h1 h2
  exact ⟨x, hx, hu, hv⟩

end CutPointSpace

/-- A closed point in an ultraconnected space is focal. -/
theorem focalPoint_of_closedPoint_ultraconnected [HasClosedPoint X] [UltraconnectedSpace X] :
    HasFocalPoint X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨p, fun x ↦ specializes_iff_mem_closure.mpr ?_⟩
  obtain ⟨q, hq, hq'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty p x
  exact (show q = p from hp.closure_subset hq) ▸ hq'

/-- Every puncture of an infinite Toronto space is homeomorphic to it. -/
theorem noCutPoint_of_infinite_toronto (hf : ¬ Finite X) [TorontoSpace X] :
    ¬ HasCutPoint X := by
  classical
  have : Infinite X := not_finite_iff_infinite.mp hf
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  have he : #X = #(({p} : Set X)ᶜ : Set X) := by
    simpa using (mk_compl_finset_of_infinite ({p} : Finset X)).symm
  obtain ⟨e⟩ := TorontoSpace.out _ (Cardinal.eq.mp he)
  exact hp (isPreconnected_iff_preconnectedSpace.mpr
    (e.surjective.denseRange.preconnectedSpace e.continuous))

private theorem door_open [DoorSpace X] (s : Set X) (hs : ¬ s.Subsingleton) :
    ∃ G : Set X, IsOpen G ∧ (s ∩ G).Nonempty ∧ (s ∩ Gᶜ).Nonempty := by
  obtain ⟨x, hx, y, hy, hxy⟩ := Set.not_subsingleton_iff.mp hs
  rcases DoorSpace.out ({x} : Set X) with ho | hc
  · exact ⟨_, ho, ⟨x, hx, rfl⟩, y, hy, hxy.symm⟩
  exact ⟨_, hc.isOpen_compl, ⟨y, hy, hxy.symm⟩, x, hx, by simp⟩

/-- Disjoint connected nonsingletons violate the door property. -/
theorem biconnected_of_connected_door [PreconnectedSpace X] [DoorSpace X] :
    BiconnectedSpace X where
  partition_subsingleton s t hs ht hd _ := by
    by_contra! h
    obtain ⟨U, hu, hsu, x, hx, hxu⟩ := door_open s h.1.not_subsingleton
    obtain ⟨V, hv, htv, y, hy, hyv⟩ := door_open t h.2.not_subsingleton
    let A := s ∩ U ∪ t ∩ Vᶜ
    have d := disjoint_left.mp hd
    rcases DoorSpace.out A with ho | hc
    · obtain ⟨z, hz, hzv, hza⟩ := ht V A hv ho (by unfold A; grind) htv
        ⟨y, hy, Or.inr ⟨hy, hyv⟩⟩
      rcases hza with h | h
      · exact d h.1 hz
      exact h.2 hzv
    · have hxa : x ∉ A := fun h ↦ h.elim (fun h ↦ hxu h.2) (fun h ↦ d hx h.1)
      obtain ⟨z, hz, hzu, hza⟩ := hs U Aᶜ hu hc.isOpen_compl (by unfold A; grind)
        hsu ⟨x, hx, hxa⟩
      exact hza (Or.inl ⟨hz, hzu⟩)

/-- A copy of the real line is attached at its origin to each point of X. -/
structure AttachedLines (X : Type*) where
  /-- The point where this line is attached. -/
  base : X
  /-- The signed coordinate along the line. -/
  height : ℝ

namespace AttachedLines

/-- Inclusion of the original space. -/
def zeroSection (x : X) : AttachedLines X := ⟨x, 0⟩

/-- The line attached at x. -/
def line (x : X) (t : ℝ) : AttachedLines X := ⟨x, t⟩

instance : TopologicalSpace (AttachedLines X) :=
  coinduced zeroSection inferInstance ⊔ ⨆ x : X, coinduced (line x) inferInstance

private theorem open_iff {U : Set (AttachedLines X)} :
    IsOpen U ↔ IsOpen (zeroSection ⁻¹' U) ∧ ∀ x : X, IsOpen (line x ⁻¹' U) := by
  refine (isOpen_sup (t₁ := coinduced zeroSection inferInstance)
    (t₂ := ⨆ x : X, coinduced (line x) inferInstance)).trans ?_
  exact and_congr isOpen_coinduced (isOpen_iSup_iff.trans (forall_congr' fun _ ↦ isOpen_coinduced))

/-- Continuity is tested on the base and individual lines. -/
theorem continuous_iff {f : AttachedLines X → Y} :
    Continuous f ↔ Continuous (f ∘ zeroSection) ∧ ∀ x, Continuous (f ∘ line x) := by
  refine (continuous_sup_dom (t₁ := coinduced zeroSection inferInstance)
    (t₂ := ⨆ x : X, coinduced (line x) inferInstance)).trans ?_
  exact and_congr continuous_coinduced_dom
    (continuous_iSup_dom.trans (forall_congr' fun _ ↦ continuous_coinduced_dom))

/-- The zero section is continuous. -/
theorem continuous_zeroSection : Continuous (zeroSection (X := X)) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

/-- Every individual line is continuous. -/
theorem continuous_line (x : X) : Continuous (line x) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).2 x

/-- Collapsing each line to its attachment point is continuous. -/
theorem continuous_base : Continuous (base (X := X)) :=
  continuous_iff.mpr ⟨continuous_id, fun _ ↦ continuous_const⟩

/-- The signed coordinate is continuous. -/
theorem continuous_height : Continuous (height (X := X)) :=
  continuous_iff.mpr ⟨continuous_const, fun _ ↦ continuous_id⟩

/-- The base is a closed retract of the space with attached lines. -/
theorem closedEmbedding : IsClosedEmbedding (zeroSection (X := X)) := by
  refine ⟨IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_base continuous_zeroSection, ?_⟩
  have he : range (zeroSection (X := X)) = height ⁻¹' {0} := by
    ext ⟨x, t⟩
    simp [zeroSection, eq_comm]
  exact he.symm ▸ isClosed_singleton.preimage continuous_height

/-- A homeomorphism of the bases extends along the attached lines. -/
def congr (e : X ≃ₜ Y) : AttachedLines X ≃ₜ AttachedLines Y where
  toFun p := ⟨e p.base, p.height⟩
  invFun p := ⟨e.symm p.base, p.height⟩
  left_inv p := by simp
  right_inv p := by simp
  continuous_toFun := continuous_iff.mpr
    ⟨continuous_zeroSection.comp e.continuous, fun x ↦ continuous_line (e x)⟩
  continuous_invFun := continuous_iff.mpr
    ⟨continuous_zeroSection.comp e.symm.continuous, fun y ↦ continuous_line (e.symm y)⟩

instance [Nonempty X] : Nonempty (AttachedLines X) :=
  Nonempty.map zeroSection inferInstance

instance [Nonempty X] : Nontrivial (AttachedLines X) := by
  let x := Classical.arbitrary X
  exact ⟨line x 0, line x 1, fun h ↦ zero_ne_one (congrArg height h)⟩

omit [TopologicalSpace X] in
private theorem injection : Function.Injective (fun p : AttachedLines X ↦ (p.base, p.height)) := by
  rintro ⟨x, t⟩ ⟨y, u⟩ h
  simpa using h

/-- The identity map to the ordinary product is a continuous injection. -/
theorem t1 [T1Space X] : T1Space (AttachedLines X) :=
  t1Space_of_injective_of_continuous injection (continuous_base.prodMk continuous_height)

/-- A Hausdorff base gives a Hausdorff space with attached lines. -/
theorem t2 [T2Space X] : T2Space (AttachedLines X) :=
  T2Space.of_injective_continuous injection (continuous_base.prodMk continuous_height)

/-- Paths into the base extend along the attached lines. -/
theorem pathConnected [PathPreconnectedSpace X] : PathPreconnectedSpace (AttachedLines X) where
  joined p q := by
    have h1 : Joined p (zeroSection p.base) :=
      (PathConnectedSpace.joined p.height 0).map (continuous_line p.base)
    have h2 : Joined (zeroSection q.base) q :=
      (PathConnectedSpace.joined 0 q.height).map (continuous_line q.base)
    exact h1.trans
      (((PathPreconnectedSpace.joined p.base q.base).map continuous_zeroSection).trans h2)

/-- The connected zero section meets every line. -/
theorem connected [PreconnectedSpace X] : PreconnectedSpace (AttachedLines X) where
  isPreconnected_univ := by
    rcases isEmpty_or_nonempty X with h | h
    · exact fun U V _ _ _ ⟨p, _⟩ ↦ isEmptyElim p.base
    let b := Classical.arbitrary X
    let S (x : X) := range zeroSection ∪ range (line x)
    have hc : ∀ x, IsPreconnected (S x) := fun x ↦
      IsPreconnected.union (zeroSection x) (mem_range_self x) ⟨0, rfl⟩
        (isPreconnected_range continuous_zeroSection) (isPreconnected_range (continuous_line x))
    have he : (⋃ x : X, S x) = Set.univ := eq_univ_of_forall fun p ↦
      mem_iUnion.mpr ⟨p.base, Or.inr ⟨p.height, rfl⟩⟩
    rw [← he]
    exact isPreconnected_iUnion ⟨zeroSection b, mem_iInter.mpr fun _ ↦
      Or.inl (mem_range_self b)⟩ hc

private theorem cut_at [T1Space X] (x : X) (t : ℝ) (L R : Set ℝ)
    (hl : IsOpen L) (hr : IsOpen R) (hl0 : 0 ∉ L) (hd : Disjoint L R)
    (hlr : {t}ᶜ ⊆ L ∪ R) (hne : (L \ {t}).Nonempty) (hne' : (R \ {t}).Nonempty) :
    ¬ IsPreconnected ({line x t}ᶜ : Set (AttachedLines X)) := by
  let U := {p : AttachedLines X | p.base = x ∧ p.height ∈ L}
  let V := {p : AttachedLines X | p.base ≠ x ∨ p.height ∈ R}
  have hu : IsOpen U := by
    refine open_iff.mpr ⟨?_, fun y ↦ ?_⟩
    · simp [U, preimage, zeroSection, hl0]
    · by_cases h : y = x <;> simp [U, preimage, line, h, hl]
  have hv : IsOpen V := by
    refine open_iff.mpr ⟨?_, fun y ↦ ?_⟩
    · by_cases h : 0 ∈ R
      · simp [V, preimage, zeroSection, h]
      · simpa [V, preimage, zeroSection, h, compl_def] using
          (isClosed_singleton (x := x)).isOpen_compl
    · by_cases h : y = x <;> simp [V, preimage, line, h, hr]
  have hcov : ({line x t}ᶜ : Set (AttachedLines X)) ⊆ U ∪ V := by
    rintro ⟨y, z⟩ h
    by_cases hy : y = x
    · subst y
      exact (hlr (show z ∈ {t}ᶜ from fun he ↦ h (congrArg (line x) he))).imp
        (fun hz ↦ ⟨rfl, hz⟩) Or.inr
    exact Or.inr (Or.inl hy)
  obtain ⟨a, ha, hat⟩ := hne
  obtain ⟨b, hb, hbt⟩ := hne'
  intro h
  obtain ⟨p, -, ⟨hpx, hpl⟩, hp⟩ := h U V hu hv hcov
    ⟨line x a, fun he ↦ hat (congrArg height he), rfl, ha⟩
    ⟨line x b, fun he ↦ hbt (congrArg height he), Or.inr hb⟩
  exact disjoint_left.mp hd hpl (hp.resolve_left fun h ↦ h hpx)

/-- Attaching a line to every point of a connected nonempty T₁ space
makes every point a cut point. -/
theorem cutPointSpace [PreconnectedSpace X] [T1Space X] [Nonempty X] :
    CutPointSpace (AttachedLines X) where
  toConnectedSpace := { connected with toNonempty := inferInstance }
  cut := by
    rintro ⟨x, t⟩
    have h1 : (Iio t \ {t}).Nonempty :=
      ⟨t - 1, sub_one_lt t, (sub_one_lt t).ne⟩
    have h2 : (Ioi t \ {t}).Nonempty :=
      ⟨t + 1, lt_add_one t, (lt_add_one t).ne'⟩
    have he : {t}ᶜ ⊆ Iio t ∪ Ioi t := fun _ ht ↦ lt_or_gt_of_ne ht
    have hd : Disjoint (Iio t) (Ioi t) := disjoint_left.mpr fun _ h k ↦ lt_asymm h k
    rcases le_total 0 t with h | h
    · exact cut_at x t _ _ isOpen_Ioi isOpen_Iio (not_lt.mpr h) hd.symm
        (he.trans (union_comm ..).subset) h2 h1
    exact cut_at x t _ _ isOpen_Iio isOpen_Ioi (not_lt.mpr h) hd he h1 h2

private def inclusion : C(X, AttachedLines X) := ⟨zeroSection, continuous_zeroSection⟩

private def projection : C(AttachedLines X, X) := ⟨base, continuous_base⟩

/-- The zero section is a retract, so the base inherits semilocal
simple connectedness. -/
theorem semiSimple (h : LocalHomotopy.SemiSimple (AttachedLines X)) :
    LocalHomotopy.SemiSimple X :=
  h.of_retract inclusion projection (fun _ ↦ rfl)

/-- Asphericity passes to the base. -/
theorem aspherical [AsphericalSpace (AttachedLines X)] : AsphericalSpace X :=
  asphericalSpace_of_retract inclusion projection (fun _ ↦ rfl)

/-- Commutativity of fundamental groups passes to the base. -/
theorem abelian [AbelianFundamentalGroupSpace (AttachedLines X)] :
    AbelianFundamentalGroupSpace X :=
  abelianFundamentalGroupSpace_of_retract inclusion projection (fun _ ↦ rfl)

/-- Finiteness of fundamental groups passes to the base. -/
theorem finitePiOne [h : FiniteFundamentalGroupSpace (AttachedLines X)] :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := h.out (inclusion x)
  exact Finite.of_injective _ (fundamental_leftInverse inclusion projection
    (fun _ ↦ rfl) x).injective

/-- Finite generation of fundamental groups passes to the base. -/
theorem fgPiOne [h : FinitelyGeneratedFundamentalGroupSpace (AttachedLines X)] :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := h.out (inclusion x)
  exact Group.fg_of_surjective (fundamental_leftInverse inclusion projection
    (fun _ ↦ rfl) x).surjective

/-- Torsion-freeness of fundamental groups passes to the base. -/
theorem torsionFreePiOne [TorsionFreeFundamentalGroupSpace (AttachedLines X)] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroupSpace_of_retract inclusion projection (fun _ ↦ rfl)

/-- Vanishing of first singular homology passes to the base. -/
theorem trivialFirst (h : TrivialFirstHomologySpace (AttachedLines X)) :
    TrivialFirstHomologySpace X :=
  CWComplexes.retract_trivial inclusion projection (fun _ ↦ rfl) h

/-- Torsion-freeness of integral singular homology passes to the base. -/
theorem torsionFree (h : TorsionFreeHomologySpace (AttachedLines X)) :
    TorsionFreeHomologySpace X :=
  CWComplexes.retract_tf inclusion projection (fun _ ↦ rfl) h

/-- Collapsing each line by linear interpolation gives a homotopy
equivalence with the base. -/
theorem homotopyEquiv (X : Type*) [TopologicalSpace X] :
    Nonempty (ContinuousMap.HomotopyEquiv X (AttachedLines X)) := by
  let H (p : AttachedLines X) : C(unitInterval, AttachedLines X) :=
    ⟨fun t ↦ line p.base (t.val * p.height), (continuous_line _).comp
      (continuous_subtypeVal.mul continuous_const)⟩
  have hc : Continuous H := by
    refine continuous_iff.mpr ⟨ContinuousMap.continuous_of_continuous_uncurry _ ?_,
      fun x ↦ ContinuousMap.continuous_of_continuous_uncurry _ ?_⟩
    · have he : Function.uncurry (fun x t ↦ H (zeroSection x) t) =
          fun z : X × unitInterval ↦ zeroSection z.1 := by
        ext ⟨x, t⟩
        simp [H, line, zeroSection]
      rw [show Function.uncurry (fun x t ↦ (H ∘ zeroSection) x t) = _ from he]
      exact continuous_zeroSection.comp continuous_fst
    exact (continuous_line x).comp
      ((continuous_subtypeVal.comp continuous_snd).mul continuous_fst)
  refine ⟨inclusion, projection, ContinuousMap.Homotopic.refl _, ⟨{
    toFun := fun z ↦ H z.2 z.1
    continuous_toFun := (ContinuousMap.continuous_uncurry_of_continuous
      (⟨H, hc⟩ : C(AttachedLines X, C(unitInterval, AttachedLines X)))).comp continuous_swap
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · rintro ⟨x, t⟩
    change line x ((0 : unitInterval).val * t) = zeroSection x
    simp [line, zeroSection]
  · rintro ⟨x, t⟩
    change line x ((1 : unitInterval).val * t) = ⟨x, t⟩
    simp [line]

/-- Linear contraction of the lines preserves the Euler characteristic. -/
theorem eulerZero : EulerCharacteristicZeroSpace (AttachedLines X) ↔
    EulerCharacteristicZeroSpace X :=
  (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv
    (homotopyEquiv X).some).symm

/-- An embedded copy of the Stone–Čech compactification remains embedded. -/
theorem containsBetaNat [h : ContainsBetaNat X] : ContainsBetaNat (AttachedLines X) := by
  obtain ⟨f, hf⟩ := h.out
  exact ⟨_, closedEmbedding.isEmbedding.comp hf⟩

/-- A closed retract inherits coherence. -/
theorem coherent [CoherentSpace (AttachedLines X)] : CoherentSpace X :=
  coherentSpace_of_retract zeroSection base continuous_zeroSection continuous_base (fun _ ↦ rfl)

/-- A retract inherits well-filteredness. -/
theorem wellFiltered [WellFilteredSpace (AttachedLines X)] : WellFilteredSpace X :=
  wellFilteredSpace_of_retract zeroSection base continuous_zeroSection continuous_base (fun _ ↦ rfl)

/-- The base inherits compact coherence by lifting compact tests. -/
theorem compactlyCoherent [CompactlyCoherentSpace (AttachedLines X)] :
    CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isOpen_forall_compactSpace fun s hs ↦ ?_
  have h : IsOpen (base ⁻¹' s) :=
    (CompactlyCoherentSpace.isOpen_iff_forall_compactSpace _).mpr fun K _ _ f hf ↦
      hs K _ (continuous_base.comp hf)
  exact h.preimage continuous_zeroSection

/-- Pseudoradiality passes down the retraction. -/
theorem pseudo [h : RadialMore.Pseudo (AttachedLines X)] : RadialMore.Pseudo X :=
  ⟨fun _ hs ↦ (h.out _ (hs.preimage continuous_base)).preimage continuous_zeroSection⟩

/-- Countable dimensionality passes to the zero section. -/
theorem countableDimensional [CountableDimensionalSpace (AttachedLines X)] :
    CountableDimensionalSpace X :=
  PolishSpaces.countableDimensionalSpace_of_isEmbedding closedEmbedding.isEmbedding

/-- Finite dimensionality passes to the closed zero section. -/
theorem finiteDimensional [FiniteDimensionalSpace (AttachedLines X)] : FiniteDimensionalSpace X :=
  PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding closedEmbedding

/-- A covering dimension bound of one passes to the closed zero section. -/
theorem dimAtMostOne [DimAtMostOneSpace (AttachedLines X)] : DimAtMostOneSpace X :=
  PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding closedEmbedding

/-- A cardinal bound for the enlarged space also bounds the base. -/
theorem cardinal (h : #(AttachedLines X) ≤ 2 ^ 𝔠) : #X ≤ 2 ^ 𝔠 :=
  (mk_le_of_injective (f := zeroSection) closedEmbedding.injective).trans h

omit [TopologicalSpace X] in
/-- Attaching lines preserves cardinality two to the continuum. -/
theorem cardinalEq (h : #X = 2 ^ 𝔠) : #(AttachedLines X) = 2 ^ 𝔠 := by
  let e : AttachedLines X ≃ X × ℝ :=
    ⟨fun p ↦ (p.base, p.height), fun q ↦ ⟨q.1, q.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_uzero, mk_real, lift_continuum, h]
  exact mul_eq_left (aleph0_le_continuum.trans (cantor _).le) (cantor _).le
    continuum_ne_zero

/-- A dense subset must meet each line away from zero. -/
theorem smallDensity (h : Cardinals.density (AttachedLines X) ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨D, hd, hD⟩ := Cardinals.exists_dense_mk_le_density (AttachedLines X)
  have hs : Function.Surjective (fun p : D ↦ p.val.base) := by
    intro x
    let U := {p : AttachedLines X | p.base = x ∧ p.height ≠ 0}
    have hu : IsOpen U := by
      refine open_iff.mpr ⟨?_, fun y ↦ ?_⟩
      · simp [U, preimage, zeroSection]
      · by_cases h : y = x
        · simpa [U, preimage, line, h, compl_def] using
            (isClosed_singleton (x := (0 : ℝ))).isOpen_compl
        · simp [U, preimage, line, h]
    obtain ⟨p, ⟨hpx, -⟩, hp⟩ := hd.inter_open_nonempty U hu
      ⟨line x 1, rfl, one_ne_zero⟩
    exact ⟨⟨p, hp⟩, hpx⟩
  exact (mk_le_of_surjective hs).trans (hD.trans h)

end AttachedLines

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CutPointMaps
section _Consolidated_002

/-!
# Continuous self-maps of cut-point spaces

A countable T₁ cut-point space admits a locally finite family of
disjoint closed sides of cuts. These can be collapsed independently,
which yields uncountably many continuous self-maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

section

open Set Topology

namespace TopologyByExample.CutPointSpace

variable {X : Type*} [TopologicalSpace X]

section Sides

variable [CutPointSpace X] [T1Space X] {b : X} (s : ∀ x : X, Side b x)

private def body (x : X) : Set X := insert x (s x).far

omit [CutPointSpace X] in
private theorem body_closed (x : X) : IsClosed (body s x) := by
  apply isClosed_of_closure_subset
  rw [body, insert_eq, closure_union, isClosed_singleton.closure_eq, ← insert_eq]
  exact insert_subset (mem_insert _ _) (s x).cl

omit [CutPointSpace X] in
private theorem far_open (x : X) : IsOpen (s x).far := by
  have he : (s x).far = ({x}ᶜ : Set X) ∩ (closure (s x).near)ᶜ := by
    ext y
    constructor
    · intro hy
      exact ⟨fun e ↦ (s x).self ((show y = x from e) ▸ hy),
        disjoint_left.mp (s x).separated.1 hy⟩
    rintro ⟨hy, hz⟩
    have h : y ∈ (s x).far ∪ (s x).near := by rw [(s x).cover]; exact hy
    exact h.resolve_right fun h' ↦ hz (subset_closure h')
  rw [he]
  exact isClosed_singleton.isOpen_compl.inter isClosed_closure.isOpen_compl

omit [T1Space X] in
private theorem comparable (x y : X) (hne : x ≠ y)
    (hm : ¬ Disjoint (body s x) (body s y)) : y ∈ (s x).far ∨ x ∈ (s y).far := by
  by_contra! h
  have hc : IsPreconnected (body s x) := isPreconnected_insert_of_separatedPair
    ((union_comm ..).trans (s x).cover) (s x).separated.symm
  have hs : body s x ⊆ (s y).far ∪ (s y).near := by
    rw [(s y).cover]
    rintro z hz (rfl : z = y)
    exact hz.elim (fun e ↦ hne e.symm) h.1
  have ht := (subset_left_or_right_of_separatedPair hc hs (s y).separated).resolve_left
    fun h' ↦ h.2 (h' (mem_insert _ _))
  apply hm
  refine disjoint_left.mpr fun z hz hz' ↦ ?_
  have hn := ht hz
  rcases hz' with rfl | ha
  · have hh : z ∈ (s z).far ∪ (s z).near := .inr hn
    rw [(s z).cover] at hh
    exact hh rfl
  exact disjoint_left.mp (s y).disjoint ha hn

private theorem middle {p : X}
    (h : ∀ x ∈ (s p).far, ∀ y ∈ (s p).far, ¬ Disjoint (body s x) (body s y))
    {x y : X} (hx : x ∈ (s p).far) (hy : y ∈ (s x).far) :
    ∃ z ∈ (s x).far, y ∈ (s z).far := by
  have ht : ¬ (s x).far ⊆ body s y := by
    intro he
    have hc : IsClopen (s x).far :=
      ⟨by rw [Subset.antisymm he ((s x).step (s y) hy)]; exact body_closed s y, far_open s x⟩
    exact (s x).self (hc.eq_univ (s x).far_nonempty ▸ mem_univ _)
  obtain ⟨z, hz, hn⟩ := not_subset.mp ht
  have he : z ≠ y := fun e ↦ hn (.inl e)
  have hm := h z ((s p).step (s x) hx (.inr hz)) y ((s p).step (s x) hx (.inr hy))
  exact ⟨z, hz, (comparable s z y he hm).resolve_right fun h' ↦ hn (.inr h')⟩

private theorem split_far [Countable X] (p : X) :
    ∃ x ∈ (s p).far, ∃ y ∈ (s p).far, Disjoint (body s x) (body s y) := by
  by_contra! h
  let I := {t : X × X // t.1 ∈ (s p).far ∧ t.2 ∈ (s t.1).far}
  let L (i : I) := (body s i.val.1)ᶜ
  let R (i : I) := (s i.val.2).far
  have hd (i : I) : Disjoint (L i) (R i) :=
    disjoint_left.mpr fun _ hl hr ↦ hl (.inr ((s _).step (s _) i.property.2 (.inr hr)))
  have grow (i : I) (z : X) : ∃ j : I, L i ⊆ L j ∧ R i ⊆ R j ∧ z ∈ L j ∪ R j := by
    obtain ⟨⟨x, y⟩, hx, hy⟩ := i
    obtain ⟨c, hc, hyc⟩ := middle s h hx hy
    have hcp := (s p).step (s x) hx (.inr hc)
    by_cases hz : z ∈ (s c).far
    · exact ⟨⟨(x, c), hx, hc⟩, Subset.rfl, fun _ hw ↦
        (s c).step (s y) hyc (.inr hw), .inr hz⟩
    obtain ⟨d, hd', hyd⟩ := middle s h hcp hyc
    have sub := (s c).step (s d) hd'
    exact ⟨⟨(d, y), (s p).step (s c) hcp (.inr hd'), hyd⟩,
      fun _ hw hh ↦ hw (.inr ((s x).step (s c) hc (.inr (sub hh)))),
      Subset.rfl, .inl (fun hh ↦ hz (sub hh))⟩
  choose grow' hs using grow
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨x, hx⟩ := (s p).far_nonempty
  obtain ⟨y, hy⟩ := (s x).far_nonempty
  let i : ℕ → I := Nat.rec ⟨(x, y), hx, hy⟩ fun n j ↦ grow' j (e n)
  have hl : Monotone (L ∘ i) := monotone_nat_of_le_succ fun n ↦ (hs _ _).1
  have hr : Monotone (R ∘ i) := monotone_nat_of_le_succ fun n ↦ (hs _ _).2.1
  have hc : univ ⊆ (⋃ n, L (i n)) ∪ (⋃ n, R (i n)) := by
    intro z _
    obtain ⟨n, rfl⟩ := he z
    exact ((hs (i n) (e n)).2.2).imp
      (fun h' ↦ mem_iUnion.mpr ⟨n+1, h'⟩) fun h' ↦ mem_iUnion.mpr ⟨n+1, h'⟩
  obtain ⟨z, -, hz, hz'⟩ := isPreconnected_univ _ _ (isOpen_iUnion fun n ↦
    (body_closed s _).isOpen_compl) (isOpen_iUnion fun n ↦ far_open s _) hc
    ⟨p, mem_univ _, mem_iUnion.mpr ⟨0, fun h' ↦ (s p).self ((s p).step (s x) hx h')⟩⟩
    ((s y).far_nonempty.imp fun _ hy' ↦ ⟨mem_univ _, mem_iUnion.mpr ⟨0, hy'⟩⟩)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hz
  obtain ⟨m, hm⟩ := mem_iUnion.mp hz'
  exact disjoint_left.mp (hd (i (max n m))) (hl (le_max_left _ _) hn)
    (hr (le_max_right _ _) hm)

end Sides

/-- A countable T₁ cut-point space has infinitely many disjoint closed
sides of cuts, forming a locally finite family. -/
public theorem locally_finite_sides [CutPointSpace X] [T1Space X] [Countable X] :
    ∃ (U : ℕ → Set X) (q : ℕ → X),
      (∀ n, (U n).Nonempty ∧ IsOpen (U n) ∧ q n ∉ U n ∧ IsClosed (insert (q n) (U n))) ∧
      Pairwise (fun i j ↦ Disjoint (insert (q i) (U i)) (insert (q j) (U j))) ∧
      LocallyFinite (fun i ↦ insert (q i) (U i)) := by
  let b := Classical.arbitrary X
  let s (x : X) := Classical.choice (side_nonempty b x)
  have choose_pair (p z : X) : ∃ x y, body s x ⊆ body s p ∧ body s y ⊆ body s p ∧
      Disjoint (body s y) (body s x) ∧ z ∉ body s x := by
    obtain ⟨x, hx, y, hy, hd⟩ := split_far s p
    have hx' : body s x ⊆ body s p :=
      ((s p).step (s x) hx).trans (subset_insert _ _)
    have hy' : body s y ⊆ body s p :=
      ((s p).step (s y) hy).trans (subset_insert _ _)
    by_cases hz : z ∈ body s x
    · exact ⟨y, x, hy', hx', hd, disjoint_left.mp hd hz⟩
    exact ⟨x, y, hx', hy', hd.symm, hz⟩
  choose f g hs using choose_pair
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let p : ℕ → X := Nat.rec b fun n x ↦ f x (e n)
  let q (n : ℕ) := g (p n) (e n)
  have step (n : ℕ) : body s (p (n+1)) ⊆ body s (p n) ∧ body s (q n) ⊆ body s (p n) ∧
      Disjoint (body s (q n)) (body s (p (n+1))) ∧ e n ∉ body s (p (n+1)) := hs _ _
  have hanti : Antitone (body s ∘ p) := antitone_nat_of_succ_le fun n ↦ (step n).1
  have tail {i j : ℕ} (h : i < j) : body s (q j) ⊆ body s (p (i+1)) :=
    (step j).2.1.trans (hanti h)
  refine ⟨fun i ↦ (s (q i)).far, q, fun n ↦
    ⟨(s _).far_nonempty, far_open s _, (s _).self, body_closed s _⟩, ?_, ?_⟩
  · intro i j h
    rcases h.lt_or_gt with h | h
    · exact (step i).2.2.1.mono_right (tail h)
    exact ((step j).2.2.1.mono_right (tail h)).symm
  intro x
  obtain ⟨n, rfl⟩ := he x
  refine ⟨(body s (p (n+1)))ᶜ, (body_closed s _).isOpen_compl.mem_nhds (step n).2.2.2,
    (finite_Iic n).subset ?_⟩
  rintro i ⟨z, hz, hn⟩
  exact le_of_not_gt fun h ↦ hn (tail h hz)

/-- Collapsing subfamilies to their attaching points yields distinct continuous maps.
Only disjointness and local finiteness of the closed pieces are needed. -/
public theorem collapse_subfamilies (U : ℕ → Set X) (q : ℕ → X)
    (hp : ∀ n, (U n).Nonempty ∧ IsOpen (U n) ∧ q n ∉ U n ∧ IsClosed (insert (q n) (U n)))
    (hd : Pairwise fun i j ↦ Disjoint (insert (q i) (U i)) (insert (q j) (U j)))
    (hl : LocallyFinite fun i ↦ insert (q i) (U i)) :
    ∃ f : Set ℕ → C(X, X), Function.Injective f := by
  classical
  let f (S : Set ℕ) (x : X) := if h : ∃ n ∈ S, x ∈ U n then q h.choose else x
  have hit {S : Set ℕ} {i : ℕ} {x : X} (hi : i ∈ S) (hx : x ∈ U i) :
      f S x = q i := by
    have h : ∃ n ∈ S, x ∈ U n := ⟨i, hi, hx⟩
    have he : h.choose = i := by
      by_contra hn
      exact disjoint_left.mp (hd hn) (.inr h.choose_spec.2) (.inr hx)
    dsimp only [f]
    rw [dite_eq_left h, he]
  have miss {S : Set ℕ} {x : X} (h : ¬ ∃ n ∈ S, x ∈ U n) : f S x = x := dite_eq_right h
  have hc (S : Set ℕ) : Continuous (f S) := by
    apply continuous_iff_isClosed.mpr
    intro C hC
    let T := {n : ℕ // n ∈ S ∧ q n ∈ C}
    have he : f S ⁻¹' C =
        (C \ ⋃ n ∈ S, U n) ∪ ⋃ n : T, insert (q n.val) (U n.val) := by
      ext x
      constructor
      · intro hx
        change f S x ∈ C at hx
        by_cases h : ∃ n ∈ S, x ∈ U n
        · obtain ⟨n, hn, hu⟩ := h
          rw [hit hn hu] at hx
          exact .inr (mem_iUnion.mpr ⟨⟨n, hn, hx⟩, .inr hu⟩)
        rw [miss h] at hx
        exact .inl ⟨hx, fun h' ↦ by
          obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp h'
          exact h ⟨i, hi, hu⟩⟩
      intro hx
      change f S x ∈ C
      rcases hx with ⟨hx, hn⟩ | hx
      · rw [miss (S := S) (x := x) (by
          rintro ⟨i, hi, hu⟩
          exact hn (mem_iUnion₂.mpr ⟨i, hi, hu⟩))]
        exact hx
      obtain ⟨⟨n, hn, hq⟩, he | hu⟩ := mem_iUnion.mp hx
      · subst x
        rw [miss]
        · exact hq
        rintro ⟨j, _, hj⟩
        by_cases h : n = j
        · subst j
          exact (hp n).2.2.1 hj
        exact disjoint_left.mp (hd h) (mem_insert _ _) (.inr hj)
      rw [hit hn hu]
      exact hq
    rw [he]
    exact (hC.sdiff (isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ (hp n).2.1)).union
      ((hl.comp_injective (Subtype.val_injective (p := fun n ↦ n ∈ S ∧ q n ∈ C))).isClosed_iUnion
        fun i ↦ (hp _).2.2.2)
  have test (S : Set ℕ) (n : ℕ) (x : X) (hx : x ∈ U n) : f S x = q n ↔ n ∈ S := by
    refine ⟨fun he ↦ ?_, fun hn ↦ hit hn hx⟩
    by_contra hn
    rw [miss] at he
    · exact (hp n).2.2.1 (he ▸ hx)
    rintro ⟨j, hj, hj'⟩
    exact disjoint_left.mp (hd (show n ≠ j from fun h ↦ hn (h.symm ▸ hj))) (.inr hx) (.inr hj')
  refine ⟨fun S ↦ ⟨f S, hc S⟩, ?_⟩
  intro S T he
  ext n
  obtain ⟨x, hx⟩ := (hp n).1
  have h : f S x = f T x := DFunLike.congr_fun he x
  rw [← test S n x hx, ← test T n x hx, h]

/-- Every cut-point space has uncountably many continuous self-maps. -/
public theorem not_countable_endomorphisms [CutPointSpace X] :
    ¬ CountableEndomorphisms X := by
  intro h
  have : Countable X := countable_of_countableEndomorphisms
  have : T1Space X := by
    by_contra ht
    have := CountableEndomorphisms.noetherian ht
    exact not_compact (X := X) inferInstance
  obtain ⟨U, q, hp, hd, hl⟩ := locally_finite_sides (X := X)
  obtain ⟨f, hf⟩ := collapse_subfamilies U q hp hd hl
  have := h.out
  obtain ⟨e, he⟩ := Countable.exists_injective_nat C(X, X)
  exact Function.cantor_injective (e ∘ f) (he.comp hf)

end TopologyByExample.CutPointSpace

end

end _Consolidated_002
