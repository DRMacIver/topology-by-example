/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SouslinDowker.Topology
public import TopologyByExample.Theorems.RealUltrafilters

/-!
# Realcompactness of all subspaces

An ultrafilter along which every continuous real function converges must choose
a member of every countable clopen cover. If it converges to no point then,
at each level, it must choose a strict cone. The roots of these cones would form
a branch through all levels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.SouslinDowker

open Filter Topology TopologicalSpace

/-- Any countable clopen cover has a member in an ultrafilter along which all
continuous real functions have finite limits. -/
theorem clopen_cover_mem {X ι : Type} [TopologicalSpace X] [Countable ι]
    {F : Ultrafilter X} (hF : RealConvergent (F : Filter X)) (U : ι → Set X)
    (hc : ∀ i, IsClopen (U i)) (hu : ∀ x, ∃ i, x ∈ U i) : ∃ i, U i ∈ F := by
  classical
  obtain ⟨x₀, _⟩ := Filter.nonempty_of_mem (univ_mem (f := (F : Filter X)))
  have : Nonempty ι := ⟨(hu x₀).choose⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  have hex (x) : ∃ n, x ∈ U (e n) := by
    obtain ⟨i, hi⟩ := hu x
    obtain ⟨n, rfl⟩ := he i
    exact ⟨n, hi⟩
  let k (x) := Nat.find (hex x)
  have hloc : IsLocallyConstant k := by
    rw [IsLocallyConstant.iff_exists_open]
    intro x
    let V := U (e (k x)) ∩ ⋂ j : Fin (k x), (U (e j))ᶜ
    have ho : IsOpen V := (hc _).isOpen.inter
      (isOpen_iInter_of_finite fun _ ↦ (hc _).isClosed.isOpen_compl)
    refine ⟨V, ho, ⟨Nat.find_spec (hex x), mem_iInter.mpr fun j ↦
      Nat.find_min (hex x) j.isLt⟩, fun y hy ↦ ?_⟩
    exact (Nat.find_eq_iff (hex y)).mpr
      ⟨hy.1, fun j hj ↦ mem_iInter.mp hy.2 ⟨j, hj⟩⟩
  by_contra! hn
  have ht : Tendsto k (F : Filter X) atTop := by
    refine tendsto_atTop.mpr fun n ↦ ?_
    have h : (⋂ j : Fin n, (U (e j))ᶜ) ∈ (F : Filter X) :=
      Filter.iInter_mem.mpr fun _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (hn _)
    filter_upwards [h] with x hx
    exact le_of_not_gt fun hlt ↦ mem_iInter.mp hx ⟨k x, hlt⟩ (Nat.find_spec (hex x))
  let f : C(X, ℝ) := ⟨fun x ↦ (k x : ℝ), continuous_of_discreteTopology.comp hloc.continuous⟩
  obtain ⟨r, hr⟩ := hF f
  exact not_tendsto_atTop_of_tendsto_nhds hr (tendsto_natCast_atTop_atTop.comp ht)

namespace Point

variable {T : Tree}

/-- Realcompactness holds even on arbitrary subspaces of the construction. -/
theorem realcompact_subspace (A : Set (Point T)) : RealcompactSpace A := by
  classical
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  by_contra! hn
  let e : A → Point T := Subtype.val
  have hm (p : A) : ∃ n, e ⁻¹' basic p.val n ∉ F := by
    by_contra! h
    apply hn p
    rw [nhds_subtype, ← map_le_iff_le_comap]
    intro s hs
    obtain ⟨n, _, hns⟩ := (basis p.val).mem_iff.mp hs
    exact mem_of_superset (h n) (preimage_mono hns)
  choose n hnm using hm
  have hlevel (a : OmegaOne) : ∃ x, T.height x = a ∧ e ⁻¹' cone x ∈ F := by
    let I := {p : A | p.val.ht ≤ a}
    let L := {x | T.height x = a}
    have : Countable I := (countable_initial (T := T) a).preimage Subtype.val_injective
    have : Countable L := T.countable_level a
    let U : I ⊕ L → Set A := Sum.elim (fun p ↦ e ⁻¹' basic p.val.val (n p.val))
      (fun x ↦ e ⁻¹' cone x.val)
    have hc : ∀ i, IsClopen (U i) := by
      rintro (p | x)
      · exact (clopen_basic _ _).preimage continuous_subtypeVal
      · exact (clopen_cone _).preimage continuous_subtypeVal
    have hu (p : A) : ∃ i, p ∈ U i := by
      rcases le_or_gt p.val.ht a with hp | hp
      · exact ⟨.inl ⟨p, hp⟩, mem_tail _ _ _⟩
      obtain ⟨x, hx, hxp⟩ := T.initial p.val.node a hp.le
      exact ⟨.inr ⟨x, hx⟩, hxp, hx.trans_lt hp⟩
    obtain ⟨p | x, h⟩ := clopen_cover_mem hF U hc hu
    · exact (hnm _ h).elim
    · exact ⟨x, x.property, h⟩
  choose b hb hmem using hlevel
  apply T.no_branch b hb
  intro a d had
  obtain ⟨p, hp, hp'⟩ := Filter.nonempty_of_mem
    (inter_mem (show e ⁻¹' cone (b a) ∈ (F : Filter A) from hmem a) (hmem d))
  exact T.compare hp.1 hp'.1 ((hb a).le.trans (had.trans (hb d).ge))

end Point

end TopologyByExample.SouslinDowker
