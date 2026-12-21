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
# Contractions of the double ray with identical wings

A motion of the base contracts all three copies together. If only an open
part of the base needs to move, the remaining wing points can first be
sent to the poles. In particular, any map whose image meets the long ray
base in a bounded set is nullhomotopic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.DoubleRay

open Space SpecializationContractions

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Use a common motion on the three copies of the open set. Outside it
the two wings are collapsed to their respective poles. -/
private def move (D : Set X) (u : C(I × X, X)) (t : I) :
    Space (Link.refl X) → Space (Link.refl X) := by
  classical
  exact fun
    | base x => base (u (t, x))
    | wing b x => if x ∈ D then wing b (u (t, x)) else pole b false
    | pole b _ => pole b false

private theorem move_cap (D : Set X) (u : C(I × X, X)) (t : I) {b : Bool}
    {z : Space (Link.refl X)} (hz : z ∈ cap b) : move D u t z ∈ cap b := by
  cases z with
  | base _ => exact (base_notMem_cap hz).elim
  | wing c x => by_cases h : x ∈ D <;> simpa [move, h] using hz
  | pole _ _ => simpa [move] using hz

private theorem rectangle {D : Set X} (hd : IsOpen D) (u : C(I × X, X)) (t : I)
    {x : X} (hx : x ∈ D) {V : Set X} (hv : IsOpen V) (h : u (t, x) ∈ V) :
    ∃ T U, IsOpen T ∧ t ∈ T ∧ IsOpen U ∧ x ∈ U ∧
      ∀ s ∈ T, ∀ w ∈ U, w ∈ D ∧ u (s, w) ∈ V := by
  have ho := (hd.preimage (continuous_snd (X := I))).inter (hv.preimage u.continuous)
  obtain ⟨T, U, ht, ht', hu, hu', hsub⟩ :=
    mem_nhds_prod_iff'.mp (ho.mem_nhds (x := (t, x)) ⟨hx, h⟩)
  exact ⟨T, U, ht, ht', hu, hu', fun s hs w hw ↦ hsub (a := (s, w)) ⟨hs, hw⟩⟩

private theorem move_cont (f : C(Y, Space (Link.refl X))) {D : Set X} (hd : IsOpen D)
    (u : C(I × X, X)) (hb : ∀ y x, f y = base x → x ∈ D) :
    Continuous (fun z : I × Y ↦ move D u z.1 (f z.2)) := by
  refine continuous_def.mpr fun W hw ↦ isOpen_prod_iff.mpr ?_
  intro t y hy
  change move D u t (f y) ∈ W at hy
  by_cases hc : ∃ b, f y ∈ cap b ∧ pole b false ∈ W
  · obtain ⟨b, h, hp⟩ := hc
    refine ⟨univ, f ⁻¹' cap b, isOpen_univ, (cap_open b).preimage f.continuous,
      mem_univ _, h, ?_⟩
    rintro ⟨s, w⟩ ⟨-, hz⟩
    exact cap_sub hw hp (move_cap D u s hz)
  cases he : f y with
  | base x =>
    rw [he, move] at hy
    obtain ⟨T, U, ht, ht', hu, hu', hsub⟩ := rectangle hd u t (hb y x he) hw.1 hy
    refine ⟨T, f ⁻¹' band (Link.refl X) U, ht, (band_open hu).preimage f.continuous, ht',
      by simpa [he] using hu', ?_⟩
    rintro ⟨s, w⟩ ⟨hs, hz⟩
    change f w ∈ band (Link.refl X) U at hz
    change move D u s (f w) ∈ W
    revert hz
    cases f w <;> intro hz
    case base v => exact (hsub s hs v (base_mem_band.mp hz)).2
    case wing b v =>
      obtain ⟨hv, hv'⟩ := hsub s hs v (wing_mem_band.mp hz)
      rw [move, ite_eq_left hv]
      exact hw.2.2.1 (u (s, v)) hv' b
    case pole => exact (pole_notMem_band hz).elim
  | wing b x =>
    rw [he, move] at hy
    by_cases hx : x ∈ D
    · rw [ite_eq_left hx] at hy
      obtain ⟨T, U, ht, ht', hu, hu', hsub⟩ := rectangle hd u t hx (hw.2.1 b) hy
      refine ⟨T, f ⁻¹' (wing b '' U), ht, (wing_open b _ hu).preimage f.continuous,
        ht', ⟨x, hu', he.symm⟩, ?_⟩
      rintro ⟨s, w⟩ ⟨hs, v, hv, hv'⟩
      change wing b v = f w at hv'
      change move D u s (f w) ∈ W
      rw [← hv', move, ite_eq_left (hsub s hs v hv).1]
      exact (hsub s hs v hv).2
    · rw [ite_eq_right hx] at hy
      exact (hc ⟨b, by simp [he], hy⟩).elim
  | pole b i =>
    rw [he, move] at hy
    exact (hc ⟨b, by simp [he], hy⟩).elim

/-- At the end of the motion the poles can move to the chosen wing points. -/
private def floorMap (c : X) : Space (Link.refl X) → Space (Link.refl X)
  | base _ => base c
  | wing b _ | pole b _ => wing b c

private theorem floorMap_cont (c : X) : Continuous (floorMap c) := by
  refine continuous_def.mpr fun W hw ↦ ⟨?_, fun b ↦ ?_, fun x hx b ↦ hw.2.2.1 c hx b, ?_⟩
  · exact hw.preimage (continuous_const (y := base c))
  · exact hw.preimage (continuous_const (y := wing b c))
  · rintro b i h _ (⟨x, rfl⟩ | ⟨j, rfl⟩) <;> exact h

private theorem move_start {D : Set X} {u : C(I × X, X)} (h : ∀ w ∈ D, u (0, w) = w)
    (x : Space (Link.refl X)) (hx : ∀ w, x = base w → w ∈ D) : x ⤳ move D u 0 x := by
  cases x with
  | base w =>
    rw [move, h w (hx w rfl)]
  | wing b w =>
    by_cases hw : w ∈ D
    · rw [move, ite_eq_left hw, h w hw]
    · rw [move, ite_eq_right hw]
      exact spec_pole (wing_mem_cap.mpr rfl) _
  | pole b i => exact spec_pole (pole_mem_cap.mpr rfl) _

private theorem move_end (D : Set X) {u : C(I × X, X)} {c : X} (h : ∀ w, u (1, w) = c)
    (x : Space (Link.refl X)) : floorMap c x ⤳ move D u 1 x := by
  cases x with
  | base w =>
    rw [move, h w]
    exact specializes_refl _
  | wing b w =>
    by_cases hw : w ∈ D
    · rw [move, ite_eq_left hw, h w]
      exact specializes_refl _
    · rw [move, ite_eq_right hw]
      exact spec_pole (wing_mem_cap.mpr rfl) _
  | pole b i => exact spec_pole (wing_mem_cap.mpr rfl) _

private theorem null_of_motion (f : C(Y, Space (Link.refl X))) {D : Set X}
    (hd : IsOpen D) (hb : ∀ y x, f y = base x → x ∈ D)
    (u : C(I × X, X)) (c : X) (hs : ∀ w ∈ D, u (0, w) = w) (ht : ∀ w, u (1, w) = c) :
    f.Nullhomotopic := by
  have hm := move_cont f hd u hb
  let m (t : I) : C(Y, Space (Link.refl X)) := ⟨fun y ↦ move D u t (f y),
    hm.comp (continuous_const.prodMk continuous_id)⟩
  let g : C(Y, Space (Link.refl X)) := ⟨floorMap c ∘ f, (floorMap_cont c).comp f.continuous⟩
  have h₀ : f.Homotopic (m 0) :=
    homotopic_of_specializes fun y ↦ move_start hs _ (hb y)
  have h : (m 0).Homotopic (m 1) := ⟨{
    toFun := fun z ↦ move D u z.1 (f z.2)
    continuous_toFun := hm
    map_zero_left := fun _ ↦ rfl
    map_one_left := fun _ ↦ rfl }⟩
  have h₁ : g.Homotopic (m 1) :=
    homotopic_of_specializes fun y ↦ move_end D ht (f y)
  refine ⟨base c, ((h₀.trans h).trans h₁.symm).trans (homotopic_of_specializes ?_)⟩
  intro y
  change floorMap c (f y) ⤳ base c
  cases f y with
  | base _ => exact specializes_refl _
  | wing b _ | pole b _ => exact wing_base b c

/-- A contraction of the original space lifts to all three copies and
then contracts the two caps onto the chosen base point. -/
theorem contractible (X : Type) [TopologicalSpace X] [ContractibleSpace X] :
    ContractibleSpace (Space (Link.refl X)) := by
  obtain ⟨c, ⟨H⟩⟩ := id_nullhomotopic X
  exact (contractible_iff_id_nullhomotopic _).mpr
    (null_of_motion (ContinuousMap.id _) isOpen_univ (fun _ _ _ ↦ trivial)
      H.toContinuousMap c (fun x _ ↦ H.map_zero_left x) H.map_one_left)

/-- A bound on just the base points suffices to contract a map. -/
private theorem null_of_bound (f : C(Y, Space (Link.refl LongRay))) (a : LongRay)
    (hb : ∀ y x, f y = base x → x < a) : f.Nullhomotopic := by
  obtain ⟨u⟩ := PathPreconnectedSpace.joined a (⊥ : LongRay)
  let H : C(I × LongRay, LongRay) :=
    ⟨fun z ↦ min z.2 (u z.1), continuous_snd.min (u.continuous.comp continuous_fst)⟩
  refine null_of_motion f (isOpen_Iio (a := a)) hb H ⊥ ?_ ?_
  · intro x hx
    change min x (u 0) = x
    rw [u.source, min_eq_left (le_of_lt hx)]
  · intro x
    change min x (u 1) = ⊥
    rw [u.target, min_eq_right bot_le]

/-- Sphere maps contract since the base points in their images form bounded sets. -/
theorem weak : LocalHomotopy.WeakContractible (Space (Link.refl LongRay)) := by
  refine ⟨inferInstance, fun _ g ↦ ?_⟩
  obtain ⟨b, hb⟩ := (base_emb.isCompact_preimage (isCompact_range g.continuous)).bddAbove
  obtain ⟨a, ha⟩ := exists_gt b
  exact null_of_bound g a fun y x he ↦
    (hb (show x ∈ base ⁻¹' range g from ⟨y, he⟩)).trans_lt ha

/-- The open sets consisting of both caps and a bounded open initial interval
of the base cover the space, and each inclusion is nullhomotopic. -/
theorem semi : LocalHomotopy.SemiContractible (Space (Link.refl LongRay)) := by
  intro z
  let U (a : LongRay) := band (Link.refl LongRay) (Iio a) ∪ ⋃ b, cap b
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
