/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedObstructions
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Topology.DiscreteSubset

/-!
# The finite-permutation amalgam

Identify the ports of all sheets according to their indexing permutations
and give the result the final topology. Closed discreteness of the ports
makes each sheet a closed copy of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedGluing

/-! ## Crowded spaces and clopen transversals

In a crowded totally disconnected space, every nonempty clopen can be
shrunk to avoid any prescribed finite set. Thus a set meeting every
nonempty clopen meets each of them infinitely often.
-/

section

variable {Z : Type*} [TopologicalSpace Z] {D U A B : Set Z}

/-- A transversal to the nonempty clopen subsets. -/
def HitsClopens (D : Set Z) : Prop := ∀ U : Set Z, IsClopen U → U.Nonempty → (U ∩ D).Nonempty

/-- The parts of any separation of a clopen subset are clopen. -/
theorem clopen_part (hu : IsClopen U) (ha : IsOpen A) (hb : IsOpen B)
    (hc : U ⊆ A ∪ B) (hs : ¬(U ∩ (A ∩ B)).Nonempty) : IsClopen (U ∩ A) := by
  refine ⟨?_, hu.2.inter ha⟩
  have he : U ∩ A = U ∩ Bᶜ := by
    ext x
    exact ⟨fun h ↦ ⟨h.1, fun h' ↦ hs ⟨x, h.1, h.2, h'⟩⟩,
      fun h ↦ ⟨h.1, (hc h.1).resolve_right h.2⟩⟩
  rw [he]
  exact hu.1.inter hb.isClosed_compl

variable [TotallyDisconnectedSpace Z]

/-- A nonempty clopen in a crowded totally disconnected space contains
two disjoint nonempty clopens. -/
theorem split (hz : ¬ HasIsolatedPoint Z) (hu : IsClopen U) (hn : U.Nonempty) :
    ∃ V W : Set Z, IsClopen V ∧ IsClopen W ∧ V.Nonempty ∧ W.Nonempty ∧
      V ⊆ U ∧ W ⊆ U ∧ Disjoint V W := by
  by_contra h
  have hp : IsPreconnected U := by
    intro S T hs ht hc hS hT
    by_contra hd
    have hdt : ¬(U ∩ (T ∩ S)).Nonempty := by rwa [inter_comm T S]
    exact h ⟨_, _, clopen_part hu hs ht hc hd,
      clopen_part hu ht hs (hc.trans (union_comm S T).subset) hdt, hS, hT,
      inter_subset_left, inter_subset_left, disjoint_left.mpr fun {x} hx hy ↦
        hd ⟨x, hx.1, hx.2, hy.2⟩⟩
  obtain ⟨x, hx⟩ := hn
  exact hz ⟨x, hp.subsingleton.eq_singleton_of_mem hx ▸ hu.2⟩

private theorem exists_avoiding (hz : ¬ HasIsolatedPoint Z) (hu : IsClopen U)
    (hn : U.Nonempty) {S : Set Z} (hS : S.Finite) :
    ∃ V : Set Z, IsClopen V ∧ V.Nonempty ∧ V ⊆ U ∧ Disjoint V S := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨U, hu, hn, Subset.rfl, disjoint_empty _⟩
  | @insert x S _ _ ih =>
    obtain ⟨V, hv, hnv, hvu, hvs⟩ := ih
    obtain ⟨A, B, ha, hb, hna, hnb, hAV, hBV, hd⟩ := split hz hv hnv
    by_cases hx : x ∈ A
    · refine ⟨B, hb, hnb, hBV.trans hvu, disjoint_insert_right.mpr ⟨?_, hvs.mono_left hBV⟩⟩
      exact disjoint_left.mp hd hx
    · exact ⟨A, ha, hna, hAV.trans hvu, disjoint_insert_right.mpr ⟨hx, hvs.mono_left hAV⟩⟩

/-- Every nonempty clopen meets a transversal in infinitely many points. -/
theorem HitsClopens.infinite (hd : HitsClopens D) (hz : ¬ HasIsolatedPoint Z)
    (hu : IsClopen U) (hn : U.Nonempty) : (U ∩ D).Infinite := by
  intro hf
  obtain ⟨V, hv, hnv, hvu, hvs⟩ := exists_avoiding hz hu hn hf
  obtain ⟨x, hx, hxD⟩ := hd V hv hnv
  exact disjoint_left.mp hvs hx ⟨hvu hx, hxD⟩

end

/-! ## Gluing copies indexed by finitely supported permutations

If a separation gives different colours to two ports, compare the
identity sheet with the sheet interchanging those ports. The pullbacks
of opposite colours would intersect in a nonempty clopen set meeting
the transversal only finitely often. This works within every clopen
part of the original space.
-/

section

variable {Z X : Type*}

/-- The permutations of a set of ports which move only finitely many ports. -/
abbrev Permutation (D : Set Z) := {σ : Equiv.Perm D // {d | σ d ≠ d}.Finite}

namespace Permutation

variable {D : Set Z} {U : Set Z}

private def code (σ : Permutation D) : Finset (D × D) :=
  (σ.property.image fun d ↦ (d, σ.val d)).toFinset

private theorem code_injective : Injective (code (D := D)) := by
  have h {σ τ : Permutation D} (he : code σ = code τ) (d : D) (hd : σ.val d ≠ d) :
      σ.val d = τ.val d := by
    have hm : (d, σ.val d) ∈ code σ := (Finite.mem_toFinset _).mpr ⟨d, hd, rfl⟩
    rw [he] at hm
    obtain ⟨e, _, hde⟩ := (Finite.mem_toFinset _).mp hm
    obtain ⟨rfl, ht⟩ := Prod.mk.inj hde
    exact ht.symm
  intro σ τ he
  apply Subtype.ext
  ext d
  by_cases hs : σ.val d = d
  · by_cases ht : τ.val d = d
    · rw [hs, ht]
    · rw [h he.symm d ht]
  · rw [h he d hs]

/-- Countably many ports give a countable family of sheets. -/
instance [Countable D] : Countable (Permutation D) := code_injective.countable

/-- The index of the unpermuted copy. -/
def identity (D : Set Z) : Permutation D :=
  ⟨Equiv.refl D, by simp⟩

/-- The index interchanging two given ports. -/
def exchange (d e : D) : Permutation D := by
  classical
  refine ⟨Equiv.swap d e, ((finite_singleton e).insert d).subset ?_⟩
  intro x hx
  exact Equiv.eq_or_eq_of_swap_apply_ne_self hx

/-- A permutation fixing all ports outside the designated set. -/
def Within (U : Set Z) (σ : Permutation D) : Prop := ∀ d : D, d.val ∉ U → σ.val d = d

private theorem Within.preserves {σ : Permutation D} (h : Within U σ)
    {d : D} (hd : d.val ∈ U) : (σ.val d).val ∈ U := by
  by_contra hm
  exact hm ((σ.val.injective (h _ hm)).symm ▸ hd)

private theorem identity_within (U : Set Z) : Within U (identity D) := fun _ _ ↦ rfl

private theorem exchange_within {d e : D} (hd : d.val ∈ U) (he : e.val ∈ U) :
    Within U (exchange d e) := by
  classical
  intro x hx
  exact Equiv.swap_apply_of_ne_of_ne (fun h ↦ hx (h ▸ hd)) (fun h ↦ hx (h ▸ he))

/-- Take the parts over `U` of just the sheets indexed by permutations
supported within `U`. -/
def portion (j : Permutation D → Z → X) (U : Set Z) : Set X :=
  {x | ∃ σ, Within U σ ∧ ∃ z ∈ U, j σ z = x}

variable {j : Permutation D → Z → X} {p : D → X}

/-- Every port in the chosen clopen is present in its portion. -/
theorem port_mem (hp : ∀ σ (d : D), j σ d = p (σ.val d)) {d : D} (h : d.val ∈ U) :
    p d ∈ portion j U :=
  ⟨identity D, identity_within U, d.val, h, hp _ _⟩

variable [TopologicalSpace Z] [TotallyDisconnectedSpace Z] [TopologicalSpace X]

omit [TotallyDisconnectedSpace Z] in
private theorem port_on_side (hd : HitsClopens D) (hu : IsClopen U)
    (hj : ∀ σ, Continuous (j σ)) (hp : ∀ σ (d : D), j σ d = p (σ.val d))
    {A B : Set X} (ha : IsOpen A) (hb : IsOpen B) (hc : portion j U ⊆ A ∪ B)
    (hs : ¬(portion j U ∩ (A ∩ B)).Nonempty) (hn : (portion j U ∩ A).Nonempty) :
    ∃ d : D, d.val ∈ U ∧ p d ∈ A := by
  obtain ⟨x, ⟨σ, hσ, z, hz, rfl⟩, hx⟩ := hn
  have hh : IsClopen (U ∩ j σ ⁻¹' A) :=
    clopen_part hu (ha.preimage (hj σ)) (hb.preimage (hj σ))
      (fun y hy ↦ hc ⟨σ, hσ, y, hy, rfl⟩)
      fun ⟨y, hy, hy'⟩ ↦ hs ⟨j σ y, ⟨σ, hσ, y, hy, rfl⟩, hy'⟩
  obtain ⟨y, ⟨hy, hy'⟩, hD⟩ := hd _ hh ⟨z, hz, hx⟩
  exact ⟨σ.val ⟨y, hD⟩, hσ.preserves hy, hp σ ⟨y, hD⟩ ▸ hy'⟩

/-- The copies indexed by permutations supported within a nonempty
clopen set connect all their parts in that set. -/
theorem portion_connected (hz : ¬ HasIsolatedPoint Z) (hd : HitsClopens D)
    (hu : IsClopen U) (hn : U.Nonempty) (hj : ∀ σ, Continuous (j σ))
    (hp : ∀ σ (d : D), j σ d = p (σ.val d)) : IsConnected (portion j U) := by
  classical
  obtain ⟨z, hzU⟩ := hn
  refine ⟨⟨_, identity D, identity_within U, z, hzU, rfl⟩, ?_⟩
  intro A B ha hb hc hnA hnB
  by_contra hs
  obtain ⟨d, hdu, hda⟩ := port_on_side hd hu hj hp ha hb hc hs hnA
  obtain ⟨e, heu, heb⟩ := port_on_side hd hu hj hp hb ha
    (hc.trans (union_comm A B).subset) (by rwa [inter_comm B A]) hnB
  let σ := exchange d e
  have hσ : Within U σ := exchange_within hdu heu
  have hi : IsClopen (U ∩ j (identity D) ⁻¹' A) :=
    clopen_part hu (ha.preimage (hj _)) (hb.preimage (hj _))
      (fun y hy ↦ hc ⟨_, identity_within U, y, hy, rfl⟩)
      fun ⟨y, hy, hy'⟩ ↦ hs ⟨_, ⟨_, identity_within U, y, hy, rfl⟩, hy'⟩
  have ht : IsClopen (U ∩ j σ ⁻¹' B) :=
    clopen_part hu (hb.preimage (hj _)) (ha.preimage (hj _))
      (fun y hy ↦ (hc ⟨σ, hσ, y, hy, rfl⟩).symm)
      fun ⟨y, hy, hyB, hyA⟩ ↦ hs ⟨_, ⟨σ, hσ, y, hy, rfl⟩, hyA, hyB⟩
  have hid (x : D) : j (identity D) x = p x := hp _ _
  have hsw : j σ d = p e := (hp σ d).trans (congrArg p (Equiv.swap_apply_left d e))
  apply hd.infinite hz (hi.inter ht)
    ⟨d.val, ⟨hdu, by rwa [mem_preimage, hid]⟩, hdu, by rwa [mem_preimage, hsw]⟩
  refine ((finite_singleton e.val).insert d.val).subset ?_
  rintro x ⟨⟨⟨hx, hxa⟩, _, hxb⟩, hxd⟩
  let k : D := ⟨x, hxd⟩
  have hne : σ.val k ≠ k := by
    intro he
    have hsame : j σ x = j (identity D) x :=
      (hp σ k).trans ((congrArg p he).trans (hid k).symm)
    exact hs ⟨_, ⟨_, hσ, x, hx, rfl⟩, hsame.symm ▸ hxa, hxb⟩
  exact (Equiv.eq_or_eq_of_swap_apply_ne_self hne).imp
    (congrArg Subtype.val) (congrArg Subtype.val)

/-- The union of all the sheets is connected. No separation conditions
on the images of distinct sheets are required here. -/
theorem connected_union [Nonempty Z] (hz : ¬ HasIsolatedPoint Z) (hd : HitsClopens D)
    (hj : ∀ σ, Continuous (j σ)) (hp : ∀ σ (d : D), j σ d = p (σ.val d)) :
    IsConnected (⋃ σ, range (j σ)) := by
  have he : (⋃ σ, range (j σ)) = portion j univ := by
    ext x
    rw [mem_iUnion]
    exact ⟨fun ⟨σ, z, hz'⟩ ↦ ⟨σ, fun _ h ↦ (h trivial).elim, z, trivial, hz'⟩,
      fun ⟨σ, _, z, _, hz'⟩ ↦ ⟨σ, z, hz'⟩⟩
  rw [he]
  exact portion_connected hz hd isClopen_univ univ_nonempty hj hp

omit [TopologicalSpace X] in
private theorem nonsingleton (hz : ¬ HasIsolatedPoint Z) (hd : HitsClopens D)
    (hu : IsClopen U) (hn : U.Nonempty) (hi : Injective p)
    (hp : ∀ σ (d : D), j σ d = p (σ.val d)) : ¬ (portion j U).Subsingleton := by
  obtain ⟨x, ⟨hx, hxD⟩, y, ⟨hy, hyD⟩, hxy⟩ := (hd.infinite hz hu hn).nontrivial
  intro h
  have he := h (port_mem hp (d := ⟨x, hxD⟩) hx) (port_mem hp (d := ⟨y, hyD⟩) hy)
  exact hxy (congrArg Subtype.val (hi he))

omit [TopologicalSpace Z] [TotallyDisconnectedSpace Z] [TopologicalSpace X] in
private theorem disjoint_portions {V : Set Z} (h : Disjoint U V)
    (hi : Injective p) (hp : ∀ σ (d : D), j σ d = p (σ.val d))
    (hin : ∀ σ, Injective (j σ))
    (hs : ∀ σ τ, σ ≠ τ → ∀ x y, j σ x = j τ y → x ∈ D ∧ y ∈ D) :
    Disjoint (portion j U) (portion j V) := by
  refine disjoint_left.mpr ?_
  rintro _ ⟨σ, hσ, x, hx, rfl⟩ ⟨τ, hτ, y, hy, he⟩
  by_cases e : σ = τ
  · subst τ
    exact disjoint_left.mp h hx (hin σ he ▸ hy)
  obtain ⟨ha, hb⟩ := hs σ τ e _ _ he.symm
  have hh : σ.val ⟨x, ha⟩ = τ.val ⟨y, hb⟩ :=
    hi ((hp σ ⟨x, ha⟩).symm.trans (he.symm.trans (hp τ ⟨y, hb⟩)))
  have hu := hσ.preserves (d := ⟨x, ha⟩) hx
  rw [hh] at hu
  exact disjoint_left.mp h hu (hτ.preserves hy)

/-- Even a larger space containing these sheets cannot be biconnected,
as long as the sheets have no identifications beyond those of ports. -/
theorem not_biconnected [Nonempty Z] (hz : ¬ HasIsolatedPoint Z) (hd : HitsClopens D)
    (hj : ∀ σ, Continuous (j σ)) (hi : Injective p)
    (hp : ∀ σ (d : D), j σ d = p (σ.val d))
    (hin : ∀ σ, Injective (j σ))
    (hs : ∀ σ τ, σ ≠ τ → ∀ x y, j σ x = j τ y → x ∈ D ∧ y ∈ D) :
    ¬ BiconnectedSpace X := by
  intro hbi
  obtain ⟨U, V, hu, hv, hnu, hnv, _, _, h⟩ := split hz isClopen_univ univ_nonempty
  exact (BiconnectedSpace.subsingleton_or_subsingleton
    (portion_connected hz hd hu hnu hj hp).2 (portion_connected hz hd hv hnv hj hp).2
    (disjoint_portions h hi hp hin hs)).elim
      (nonsingleton hz hd hu hnu hi hp) (nonsingleton hz hd hv hnv hi hp)

end Permutation

end

namespace Permutation

variable {Z : Type*} {D : Set Z}

/-- The amalgam consists of a common copy of the ports and one copy
of the complement for each indexing permutation. -/
def Amalgam (D : Set Z) := D ⊕ (Permutation D × ↥(Dᶜ))

/-- The common ports. -/
def port (d : D) : Amalgam D := Sum.inl d

/-- Send a port to its permuted label, and keep all other points
on the sheet corresponding to the permutation. -/
def sheet (σ : Permutation D) (z : Z) : Amalgam D := by
  classical
  exact if h : z ∈ D then port (σ.val ⟨z, h⟩) else Sum.inr (σ, ⟨z, h⟩)

/-- Identifications at the ports. -/
theorem sheet_port (σ : Permutation D) (d : D) : sheet σ d = port (σ.val d) :=
  dite_eq_left d.property

private theorem sheet_out (σ : Permutation D) (z : ↥(Dᶜ)) :
    sheet σ z.val = Sum.inr (σ, z) := dite_eq_right z.property

/-- Each sheet preserves distinct points. -/
theorem sheet_injective (σ : Permutation D) : Injective (sheet σ) := by
  let r : Amalgam D → Z :=
    Sum.elim (fun d : D ↦ (σ.val.symm d).val) (fun w : Permutation D × ↥(Dᶜ) ↦ w.2.val)
  suffices LeftInverse r (sheet σ) from this.injective
  intro z
  by_cases h : z ∈ D
  · rw [show sheet σ z = _ from sheet_port σ ⟨z, h⟩]
    exact congrArg Subtype.val (σ.val.symm_apply_apply ⟨z, h⟩)
  · rw [show sheet σ z = _ from sheet_out σ ⟨z, h⟩]
    rfl

/-- Different sheets have no unintended intersections. -/
theorem overlap (σ τ : Permutation D) (hne : σ ≠ τ) (x y : Z) (he : sheet σ x = sheet τ y) :
    x ∈ D ∧ y ∈ D := by
  by_cases hx : x ∈ D <;> by_cases hy : y ∈ D
  · exact ⟨hx, hy⟩
  · rw [show sheet σ x = _ from sheet_port σ ⟨x, hx⟩,
      show sheet τ y = _ from sheet_out τ ⟨y, hy⟩] at he
    cases he
  · rw [show sheet σ x = _ from sheet_out σ ⟨x, hx⟩,
      show sheet τ y = _ from sheet_port τ ⟨y, hy⟩] at he
    cases he
  · rw [show sheet σ x = _ from sheet_out σ ⟨x, hx⟩,
      show sheet τ y = _ from sheet_out τ ⟨y, hy⟩] at he
    exact (hne (Prod.mk.inj (Sum.inr.inj he)).1).elim

/-- The sheets cover the amalgam. -/
theorem cover : (⋃ σ : Permutation D, range (sheet σ)) = univ := by
  refine eq_univ_of_forall ?_
  rintro (d | ⟨σ, z⟩)
  · exact mem_iUnion.mpr ⟨identity D, d, sheet_port (identity D) d⟩
  · exact mem_iUnion.mpr ⟨σ, z, sheet_out σ z⟩

variable [TopologicalSpace Z]

instance : TopologicalSpace (Amalgam D) := ⨆ σ : Permutation D, coinduced (sheet σ) inferInstance

/-- Continuity follows from the final topology. -/
theorem continuous_sheet (σ : Permutation D) : Continuous (sheet σ) :=
  continuous_iff_coinduced_le.mpr (le_iSup (fun τ ↦ coinduced (sheet τ) inferInstance) σ)

/-- Closed discrete ports make the sheets closed embeddings. -/
theorem closed_sheet (hc : IsClosed D) (hd : IsDiscrete D) (σ : Permutation D) :
    IsClosedEmbedding (sheet σ) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_sheet _, sheet_injective _, ?_⟩
  intro S hs
  refine isClosed_iSup_iff.mpr fun τ ↦ isClosed_coinduced.mpr ?_
  by_cases he : σ = τ
  · subst τ
    rwa [preimage_image_eq _ (sheet_injective σ)]
  · refine isClosed_of_subset_discrete_closed ?_ hd hc
    rintro x ⟨y, _, h⟩
    exact (overlap σ τ he y x h).2

/-- The finite-permutation amalgam of a nonempty crowded totally disconnected
space along a clopen transversal is connected but never biconnected. -/
theorem profile [Nonempty Z] [TotallyDisconnectedSpace Z]
    (hz : ¬ HasIsolatedPoint Z) (hd : HitsClopens D) :
    ConnectedSpace (Amalgam D) ∧ ¬ BiconnectedSpace (Amalgam D) := by
  refine ⟨connectedSpace_iff_univ.mpr ?_,
    not_biconnected hz hd continuous_sheet Sum.inl_injective sheet_port sheet_injective overlap⟩
  rw [← cover]
  exact connected_union hz hd continuous_sheet sheet_port

end Permutation

end TopologyByExample.ConnectedGluing
