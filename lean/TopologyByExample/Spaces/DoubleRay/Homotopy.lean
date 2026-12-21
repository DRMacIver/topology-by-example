/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Weak and semilocal contractibility of the doubled long ray

Any map whose image meets the base in a bounded set is nullhomotopic. The parts
of the two sides beyond the bound can first be sent to poles. The remaining
ray coordinates then move together towards the minimum of the long ray.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.DoubleRay

open Space SpecializationContractions

/-- Clip the three copies at the moving point `p`, sending both tails to their
corresponding poles. We use this only on sets whose base points lie below `a`. -/
private def move (a p : LongRay) : Space LongRay → Space LongRay
  | base x => base (min x p)
  | wing b x => if x < a then wing b (min x p) else pole b false
  | pole b _ => pole b false

private theorem move_cap (a p : LongRay) {b : Bool} {z : Space LongRay} (hz : z ∈ cap b) :
    move a p z ∈ cap b := by
  cases z with
  | base _ => exact (base_notMem_cap hz).elim
  | wing c x => by_cases h : x < a <;> simpa [move, h] using hz
  | pole _ _ => simpa [move] using hz

private theorem rectangle {a : LongRay} (u : Path a ⊥) (t : I) {x : LongRay} (hx : x < a)
    {V : Set LongRay} (hV : IsOpen V) (h : min x (u t) ∈ V) :
    ∃ T U, IsOpen T ∧ t ∈ T ∧ IsOpen U ∧ x ∈ U ∧
      ∀ s ∈ T, ∀ w ∈ U, w < a ∧ min w (u s) ∈ V := by
  have hc : Continuous (fun z : I × LongRay ↦ min z.2 (u z.1)) :=
    continuous_snd.min (u.continuous.comp continuous_fst)
  have ho : IsOpen {z : I × LongRay | z.2 < a ∧ min z.2 (u z.1) ∈ V} :=
    (isOpen_Iio.preimage continuous_snd).inter (hV.preimage hc)
  obtain ⟨T, U, ht, ht', hu, hu', hsub⟩ :=
    mem_nhds_prod_iff'.mp (ho.mem_nhds (x := (t, x)) ⟨hx, h⟩)
  exact ⟨T, U, ht, ht', hu, hu', fun s hs w hw ↦ hsub (a := (s, w)) ⟨hs, hw⟩⟩

variable {Y : Type} [TopologicalSpace Y] (f : C(Y, Space LongRay)) {a : LongRay}

private theorem move_cont (u : Path a ⊥) (hb : ∀ y x, f y = base x → x < a) :
    Continuous (fun z : I × Y ↦ move a (u z.1) (f z.2)) := by
  refine continuous_def.mpr fun W hw ↦ isOpen_prod_iff.mpr ?_
  intro t y hy
  change move a (u t) (f y) ∈ W at hy
  by_cases hc : ∃ b, f y ∈ cap b ∧ pole b false ∈ W
  · obtain ⟨b, h, hp⟩ := hc
    refine ⟨univ, f ⁻¹' cap b, isOpen_univ, (cap_open b).preimage f.continuous,
      mem_univ _, h, ?_⟩
    rintro ⟨s, w⟩ ⟨-, hz⟩
    exact cap_sub hw hp (move_cap a (u s) hz)
  cases he : f y with
  | base x =>
    rw [he, move] at hy
    obtain ⟨T, U, ht, ht', hu, hu', hsub⟩ := rectangle u t (hb y x he) hw.1 hy
    refine ⟨T, f ⁻¹' band U, ht, (band_open hu).preimage f.continuous, ht',
      by simpa [he] using hu', ?_⟩
    rintro ⟨s, w⟩ ⟨hs, hz⟩
    change f w ∈ band U at hz
    change move a (u s) (f w) ∈ W
    revert hz
    cases f w <;> intro hz
    case base v => exact (hsub s hs v (base_mem_band.mp hz)).2
    case wing b v =>
      obtain ⟨hv, hv'⟩ := hsub s hs v (wing_mem_band.mp hz)
      rw [move, ite_eq_left hv]
      exact hw.2.2.1 _ hv' b
    case pole => exact (pole_notMem_band hz).elim
  | wing b x =>
    rw [he, move] at hy
    by_cases hx : x < a
    · rw [ite_eq_left hx] at hy
      obtain ⟨T, U, ht, ht', hu, hu', hsub⟩ := rectangle u t hx (hw.2.1 b) hy
      refine ⟨T, f ⁻¹' (wing b '' U), ht, (wing_open b _ hu).preimage f.continuous,
        ht', ⟨x, hu', he.symm⟩, ?_⟩
      rintro ⟨s, w⟩ ⟨hs, v, hv, hv'⟩
      change wing b v = f w at hv'
      change move a (u s) (f w) ∈ W
      rw [← hv', move, ite_eq_left (hsub s hs v hv).1]
      exact (hsub s hs v hv).2
    · rw [ite_eq_right hx] at hy
      exact (hc ⟨b, by simp [he], hy⟩).elim
  | pole b i =>
    rw [he, move] at hy
    exact (hc ⟨b, by simp [he], hy⟩).elim

/-- At the end of the motion, the poles can move back to their wing minima. -/
private def floorMap : Space LongRay → Space LongRay
  | base _ => base ⊥
  | wing b _ | pole b _ => wing b ⊥

private theorem floorMap_cont : Continuous floorMap := by
  refine continuous_def.mpr fun W hw ↦ ⟨?_, fun b ↦ ?_, fun x hx b ↦ hw.2.2.1 ⊥ hx b, ?_⟩
  · exact hw.preimage (continuous_const (y := base (⊥ : LongRay)))
  · exact hw.preimage (continuous_const (y := wing b (⊥ : LongRay)))
  · rintro b i h _ (⟨x, rfl⟩ | ⟨j, rfl⟩) <;> exact h

private theorem move_start (x : Space LongRay) (hx : ∀ w, x = base w → w < a) :
    x ⤳ move a a x := by
  cases x with
  | base w =>
    rw [move, min_eq_left (hx w rfl).le]
  | wing b w =>
    by_cases h : w < a
    · rw [move, ite_eq_left h, min_eq_left h.le]
    · rw [move, ite_eq_right h]
      exact spec_pole (wing_mem_cap.mpr rfl) _
  | pole b i => exact spec_pole (pole_mem_cap.mpr rfl) _

private theorem move_end (a : LongRay) (x : Space LongRay) : floorMap x ⤳ move a ⊥ x := by
  cases x with
  | base w =>
    rw [move, min_eq_right bot_le]
    exact specializes_refl _
  | wing b w =>
    by_cases h : w < a
    · rw [move, ite_eq_left h, min_eq_right bot_le]
      exact specializes_refl _
    · rw [move, ite_eq_right h]
      exact spec_pole (wing_mem_cap.mpr rfl) _
  | pole b i => exact spec_pole (wing_mem_cap.mpr rfl) _

/-- A bound on just the base points suffices to contract a map. -/
private theorem null_of_bound (a : LongRay) (hb : ∀ y x, f y = base x → x < a) :
    f.Nullhomotopic := by
  obtain ⟨u⟩ := PathPreconnectedSpace.joined a (⊥ : LongRay)
  have hm := move_cont f u hb
  let m (t : I) : C(Y, Space LongRay) := ⟨fun y ↦ move a (u t) (f y),
    hm.comp (continuous_const.prodMk continuous_id)⟩
  let g : C(Y, Space LongRay) := ⟨floorMap ∘ f, floorMap_cont.comp f.continuous⟩
  have h₀ : f.Homotopic (m 0) := by
    refine homotopic_of_specializes fun y ↦ ?_
    change f y ⤳ move a (u 0) (f y)
    rw [u.source]
    exact move_start _ (hb y)
  have h : (m 0).Homotopic (m 1) := ⟨{
    toFun := fun z ↦ move a (u z.1) (f z.2)
    continuous_toFun := hm
    map_zero_left := fun _ ↦ rfl
    map_one_left := fun _ ↦ rfl }⟩
  have h₁ : g.Homotopic (m 1) := by
    refine homotopic_of_specializes fun y ↦ ?_
    change floorMap (f y) ⤳ move a (u 1) (f y)
    rw [u.target]
    exact move_end _ _
  refine ⟨base ⊥, ((h₀.trans h).trans h₁.symm).trans (homotopic_of_specializes ?_)⟩
  intro y
  change floorMap (f y) ⤳ base ⊥
  cases f y with
  | base _ => exact specializes_refl _
  | wing b _ | pole b _ => exact wing_base b ⊥

/-- Sphere maps contract since the base points in their images form bounded sets. -/
theorem weak : LocalHomotopy.WeakContractible (Space LongRay) := by
  refine ⟨inferInstance, fun _ g ↦ ?_⟩
  obtain ⟨b, hb⟩ := (base_emb.isCompact_preimage (isCompact_range g.continuous)).bddAbove
  obtain ⟨a, ha⟩ := exists_gt b
  exact null_of_bound g a fun y x he ↦
    (hb (show x ∈ base ⁻¹' range g from ⟨y, he⟩)).trans_lt ha

/-- The open sets consisting of both caps and a bounded open initial interval
of the base cover the space, and each inclusion is nullhomotopic. -/
theorem semi : LocalHomotopy.SemiContractible (Space LongRay) := by
  intro z
  let U (a : LongRay) := band (Iio a) ∪ ⋃ b, cap b
  obtain ⟨a, ha⟩ : ∃ a, z ∈ U a := by
    cases z with
    | base x =>
      obtain ⟨a, ha⟩ := exists_gt x
      exact ⟨a, Or.inl (base_mem_band.mpr ha)⟩
    | wing b x => exact ⟨⊥, Or.inr (mem_iUnion.mpr ⟨b, wing_mem_cap.mpr rfl⟩)⟩
    | pole b i => exact ⟨⊥, Or.inr (mem_iUnion.mpr ⟨b, pole_mem_cap.mpr rfl⟩)⟩
  have ho : IsOpen (U a) := (band_open isOpen_Iio).union (isOpen_iUnion cap_open)
  refine ⟨U a, ho.mem_nhds ha, null_of_bound _ a ?_⟩
  intro w x he
  change w.val = base x at he
  have hw := w.property
  rw [he] at hw
  simpa [U] using hw

end TopologyByExample.DoubleRay
