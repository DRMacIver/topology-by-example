/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.UltrafilterIncidence
import all TopologyByExample.Spaces.UltrafilterIncidence
public import TopologyByExample.Theorems.SquareGrid
import all TopologyByExample.Spaces.NoncompactIncidence
import all TopologyByExample.Spaces.IncidenceTopology

/-!
# Common blocks in the two incidence topologies

Two group points lie in a common block whenever their difference occurs in the
label set. Since the multiplicities distinguish inverse pairs, at most one
inverse pair can have multiplicity zero. For either topology, each block is
minimal among the infinite closed irreducible sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.Spaces.Incidence.Model

open HomeoGroups

variable (M : Model)

private theorem missing_finite : {d : M.G | pairs M.S d = ∅}.Finite := by
  let D := {d : M.G | pairs M.S d = ∅}
  rcases D.eq_empty_or_nonempty with h | ⟨d, hd⟩
  · change D.Finite
    rw [h]
    exact finite_empty
  have ne (g : M.G) (hg : g ∈ D) : g ≠ 1 := by
    rintro rfl
    obtain ⟨x, hx⟩ := M.labels.infinite.nonempty
    have hm : x ∈ pairs M.S 1 := ⟨hx, by simpa using hx⟩
    rw [show pairs M.S 1 = ∅ from hg] at hm
    exact hm
  refine ((finite_singleton d⁻¹).insert d).subset fun g hg ↦ ?_
  exact M.labels.distinguish g (ne g hg) d (ne d hd)
    (congrArg ncard ((show pairs M.S g = ∅ from hg).trans (Eq.symm hd)))

private theorem exceptional (x : M.Y) :
    {y : M.Y | ¬ ∃ i, x ∈ M.B i ∧ y ∈ M.B i}.Finite := by
  let d (y : M.Y) := (M.old x).val⁻¹ * (M.old y).val
  have hi : Function.Injective d := fun _ _ h ↦ Point.ext (mul_left_cancel h)
  refine (M.missing_finite.preimage hi.injOn).subset fun y hy ↦ ?_
  apply eq_empty_of_forall_notMem
  intro s hs
  apply hy
  refine ⟨(M.old x).val * s⁻¹, ?_, ?_⟩
  · change ((M.old x).val * s⁻¹)⁻¹ * (M.old x).val ∈ M.S
    simpa [mul_assoc] using hs.1
  · change ((M.old x).val * s⁻¹)⁻¹ * (M.old y).val ∈ M.S
    simpa [d, mul_assoc] using hs.2

private theorem irredY (i : M.G) : IsPreirreducible (M.B i) := by
  rintro U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  have hi : (M.B i).Infinite := block_inf M.labels i
  have hf := ((M.open_iff.mp hu) i x hxu hx).union ((M.open_iff.mp hv) i y hyv hy)
  obtain ⟨z, hz, hn⟩ := (hi.sdiff hf).nonempty
  exact ⟨z, hz, by_contra fun he ↦ hn (Or.inl ⟨hz, he⟩),
    by_contra fun he ↦ hn (Or.inr ⟨hz, he⟩)⟩

/-- Each group point shares a minimal infinite closed irreducible subset
with all but finitely many points of the noncompact incidence space. -/
theorem neighboursY (x : M.Y) : {y | ¬ Neighbours x y}.Finite := by
  apply (M.exceptional x).subset
  intro y hy
  rintro ⟨i, hx, hy'⟩
  have hc : IsClosed (M.B i) :=
    isOpen_compl_iff.mp (M.original_open.mp (block_closed M.labels M.fc i).isOpen_compl).1
  apply hy
  refine ⟨M.B i, hc, M.irredY i, block_inf M.labels i, ?_, hx, hy'⟩
  intro C hC _ hi hs z hz
  by_contra hn
  have hf := M.open_iff.mp hC.isOpen_compl i z hn hz
  exact hi (hf.subset fun w hw ↦ ⟨hs hw, fun h ↦ h hw⟩)

/-- An irreducible set cannot meet both sides of a clopen cut. -/
theorem preconnectedY : PreconnectedSpace M.Y := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  have h (V : Set M.Y) (hv : IsClopen V) (x : M.Y) (hx : x ∈ V) : Vᶜ.Finite := by
    apply (M.neighboursY x).subset
    intro y hy
    rintro ⟨B, _, hb, _, _, hxB, hyB⟩
    obtain ⟨_, _, hz, hz'⟩ := hb V Vᶜ hv.isOpen hv.compl.isOpen ⟨x, hxB, hx⟩ ⟨y, hyB, hy⟩
    exact hz' hz
  rcases U.eq_empty_or_nonempty with he | ⟨x, hx⟩
  · exact Or.inl he
  right
  apply eq_univ_of_forall
  intro y
  by_contra hy
  have hf := h Uᶜ hu.compl y hy
  rw [compl_compl] at hf
  have : Infinite M.Y := inferInstanceAs (Infinite M.X)
  exact infinite_univ ((hf.union (h U hu x hx)).subset fun z _ ↦ em (z ∈ U))

/-- Any two nonempty open subsets of the noncompact incidence space meet. A nonempty open
set is infinite, so it contains a point sharing an irreducible block with a point of the
other open set. -/
instance preirreducibleSpace_Y : PreirreducibleSpace M.Y := by
  constructor
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  have hi : U.Infinite := by
    obtain ⟨d, hd⟩ := M.labels.infinite.nonempty
    let i := (M.old x).val * d⁻¹
    have hb : x ∈ M.B i := by
      change ((M.old x).val * d⁻¹)⁻¹ * (M.old x).val ∈ M.S
      simpa [mul_assoc] using hd
    intro hf
    exact (block_inf M.labels i) (((hu i x hx hb).union hf).subset fun a ha ↦
      (em (a ∈ U)).elim Or.inr fun hn ↦ Or.inl ⟨ha, hn⟩)
  obtain ⟨z, hz, hn⟩ := (hi.sdiff (M.neighboursY y)).nonempty
  obtain ⟨B, _, hr, _, _, hyB, hzB⟩ := not_not.mp hn
  obtain ⟨p, _, hp⟩ := hr U V hu hv ⟨z, hzB, hz⟩ ⟨y, hyB, hy⟩
  exact ⟨p, trivial, hp⟩

/-- Each group point shares a minimal infinite closed irreducible subset
with all but finitely many points of the ultrafilter incidence space. -/
theorem neighboursW (x : M.W (Fin 0)) : {y | ¬ Neighbours x y}.Finite := by
  rcases M.casesW _ x with ⟨x, rfl⟩ | ⟨i, _⟩
  · apply ((M.exceptional x).image (M.coreW (Fin 0))).subset
    intro y hy
    rcases M.casesW _ y with ⟨y, rfl⟩ | ⟨i, _⟩
    · refine ⟨y, ?_, rfl⟩
      rintro ⟨a, hx, hy'⟩
      apply hy
      refine ⟨M.blockW _ a, M.blockW_closed _ a, M.blockW_irred _ a, M.blockW_inf _ a, ?_,
        (M.coreW_mem _ x a).mpr hx, (M.coreW_mem _ y a).mpr hy'⟩
      intro C hc hr hi hs
      obtain ⟨b, hb⟩ := M.contains_blockW _ hi hc hr
      rwa [← M.blockW_antichain _ (hb.trans hs)]
    exact Fin.elim0 i
  exact Fin.elim0 i

end TopologyByExample.Spaces.Incidence.Model
