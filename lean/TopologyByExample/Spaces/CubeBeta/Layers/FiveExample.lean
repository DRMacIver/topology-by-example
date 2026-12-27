/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Transport
public import TopologyByExample.Spaces.CubeBeta.Layers.NoSequences
public import TopologyByExample.Spaces.CubeBeta.Layers.Five
public import TopologyByExample.Theorems.TinyBundle033
public import TopologyByExample.Theorems.TinyBundle047
public import TopologyByExample.Spaces.CubeBeta.Layers.Profile

/-!
# The crossing space with five orbits under CH

The finite-sum group for the Stone–Čech remainder supplies the upper space.
Its affine symmetries and the transitivity theorem for the countable
atomless subalgebras give the orbit count. In every small domain there
remain two distinct signatures indistinguishable by a prescribed finite
test. Their difference supplies the obstruction to coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Affine symmetries of the finite-sum group

A homeomorphism reindexes the clopen coordinates and hence acts on the
finite sums. Follow this by a translation to arrange the image of any
specified point of the group.
-/

section

open Set Function TopologicalSpace Topology

namespace Sums

open Atomless

variable {X : Type} [TopologicalSpace X]

/-- Changing the point of evaluation by a homeomorphism induces a
permutation of the group. -/
def changePoints (e : X ≃ₜ X) (t : group X) : group X := by
  refine ⟨fun b ↦ t.val ((perm e).symm b), ?_⟩
  obtain ⟨s, hs⟩ := t.property
  refine ⟨s.map e.toEquiv.toEmbedding, ?_⟩
  funext b
  rw [← hs, parity, parity, Finset.sum_map]
  apply Finset.sum_congr rfl
  intro x _
  have h : e x ∈ b ↔ x ∈ (perm e).symm b := Iff.rfl
  by_cases hx : e x ∈ b
  · exact (code_one (c := id) (b := b) hx).trans
      (code_one (c := id) (b := (perm e).symm b) (h.mp hx)).symm
  exact (code_zero (c := id) (b := b) hx).trans
    (code_zero (c := id) (b := (perm e).symm b) (mt h.mpr hx)).symm

theorem changePoints_apply (e : X ≃ₜ X) (t : group X) (c : Clopens X) :
    (changePoints e t).val (perm e c) = t.val c :=
  congrArg t.val (Equiv.symm_apply_apply _ _)

private theorem change_inverse (e : X ≃ₜ X) (t : group X) :
    changePoints e.symm (changePoints e t) = t := by
  apply Subtype.ext
  funext c
  exact changePoints_apply e t c

/-- Reindex the group and simultaneously translate to send one
prescribed element to another. -/
theorem affine (e : X ≃ₜ X) (t u : group X) :
    ∃ (f : group X ≃ group X) (v : Clopens X → ZMod 2 ≃ ZMod 2),
      f t = u ∧ ∀ (z : group X) c, (f z).val (perm e c) = v c (z.val c) := by
  let g : group X ≃ group X :=
    ⟨changePoints e, changePoints e.symm, change_inverse e, change_inverse e.symm⟩
  let w : group X := ⟨_, add_mem (g t).property u.property⟩
  let l (y : group X) : group X := ⟨_, add_mem y.property w.property⟩
  have il : Involutive l := by
    intro y
    apply Subtype.ext
    funext b
    change y.val b + w.val b + w.val b = _
    rw [add_assoc, double, add_zero]
  let d (c : Clopens X) (a : ZMod 2) := a + w.val (perm e c)
  have hd (c : Clopens X) : Involutive (d c) := by
    intro a
    unfold d
    rw [add_assoc, double, add_zero]
  refine ⟨g.trans ⟨l, l, il, il⟩, fun c ↦ ⟨d c, d c, hd c, hd c⟩, ?_, ?_⟩
  · apply Subtype.ext
    funext b
    change (g t).val b + ((g t).val b + u.val b) = _
    rw [← add_assoc, double, zero_add]
  intro z c
  exact congrArg (d c) (changePoints_apply e z c)

theorem eval_embedding [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X] :
    IsEmbedding (fun x : X ↦ (⟨_, eval_mem x⟩ : group X)) := by
  have hi : IsEmbedding (code (id : Clopens X → Clopens X)) := by
    apply embedding_code
    intro x y h
    by_contra hn
    obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_singleton (x := y)).isOpen_compl hn
    exact hy ((h ⟨U, hu⟩).mp hx) rfl
  exact ((hi.continuous.subtype_mk eval_mem).isClosedEmbedding
    (fun _ _ h ↦ hi.injective (congrArg Subtype.val h))).isEmbedding

end Sums

end

section

open Set Filter Function TopologicalSpace Topology Cardinal

open ClopenPatterns StoneCechRemainder Piece

theorem clopens_remainder : #(Clopens StoneCechRemainder) = 𝔠 := by
  refine le_antisymm (cardinal_clopens_le aleph0_le_continuum weightAtMost_continuum) ?_
  refine (continuum_le_cardinal_basis isTopologicalBasis_isClopen).trans
    (mk_le_of_surjective (f := fun b : Clopens StoneCechRemainder ↦
      (⟨b, b.isClopen⟩ : {U : Set StoneCechRemainder | IsClopen U})) ?_)
  exact fun U ↦ ⟨⟨_, U.property⟩, rfl⟩

theorem remainder_no_sequence (u : ℕ → StoneCechRemainder) (x : StoneCechRemainder)
    (h : Tendsto u atTop (𝓝 x)) : ¬Injective u := by
  intro hi
  have hu : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x.val) :=
    (continuous_subtypeVal.tendsto _).comp h
  exact StoneCechNaturals.not_injective_of_tendsto hu (Subtype.val_injective.comp hi)

/-- The parameters for the crossing example. -/
def crossingSetup : Setup where
  B := Clopens StoneCechRemainder
  size := clopens_remainder
  d := Atomless.domains _
  T := Sums.group StoneCechRemainder
  still := Sums.still remainder_no_sequence countableSeparation
  style := .cross
  compact h := by cases h

/-- The example with five orbits. -/
abbrev FiveExample := Space crossingSetup

theorem five_beta : ContainsBetaNat crossingSetup.T :=
  ⟨_, Sums.eval_embedding.comp isClosedEmbedding_betaEmbedding.isEmbedding⟩

theorem crossing_transitive (hch : Cardinal.continuum.{0} = aleph 1) :
    Transitive crossingSetup := by
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hch weightAtMost_continuum
  intro t u D E
  obtain ⟨e, he⟩ := Atomless.transport countableSeparation infiniteGdeltaInterior hA
    (D := D.val) (E := E.val) D.property E.property
  obtain ⟨f, v, hf, hv⟩ := Sums.affine e t u
  exact ⟨⟨Atomless.perm e, v, f, hv, fun _ ↦ Atomless.good_image_iff e⟩, hf, he⟩

/-- The origin of the finite-sum group. -/
def origin : crossingSetup.T := ⟨_, Sums.zero_mem (X := StoneCechRemainder)⟩

theorem five_not_coherent : ¬CoherentSpace FiveExample := by
  obtain ⟨D, hd, _⟩ := Atomless.extend (X := StoneCechRemainder) countable_empty
  apply Core.crossing_limits (P := crossingSetup) (D := ⟨D, hd⟩) (t := origin) rfl
  intro F
  obtain ⟨x, y, ha, hb⟩ := hd.finite_misses F
  let v : crossingSetup.T := ⟨_, Sums.add_mem (Sums.eval_mem x) (Sums.eval_mem y)⟩
  have he (c : Clopens StoneCechRemainder) :
      v.val c = origin.val c ↔ (x ∈ c ↔ y ∈ c) := (Sums.cancel _ _).trans code_eq
  refine ⟨v, fun c hc ↦ ⟨trivial, trivial, (he c).mpr (ha c hc)⟩, ?_⟩
  unfold Atomless.Agree at hb
  push Not at hb
  obtain ⟨c, hc, hn⟩ := hb
  refine ⟨c, trivial, hc, ?_⟩
  intro hh
  have h' := (he c).mp (hh.trans (cut_val origin ⟨D, hd⟩ (b := c) hc))
  exact hn.elim (fun h ↦ h.2 (h'.mp h.1)) fun h ↦ h.1 (h'.mpr h.2)

theorem five_example (hch : Cardinal.continuum.{0} = aleph 1) :
    Profile FiveExample ∧ ¬CoherentSpace FiveExample ∧
      #(Orbits FiveExample) = 5 ∧ FinitelyManyOrbitsSpace FiveExample :=
  ⟨profile hch five_beta, five_not_coherent, five_orbits rfl (crossing_transitive hch) origin⟩

theorem five_pseudo_iff :
    RadialMore.Pseudo FiveExample ↔ Cardinal.continuum.{0} = aleph 1 :=
  pseudo_iff_ch origin

end

end TopologyByExample.CubeBeta.Layers
