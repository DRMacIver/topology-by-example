/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Layout
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Sequence.Binary

/-!
# The early points and their translates

The point read from a translated filter agrees with the translate of the point
read from the original filter. Its tag and the bits below it determine exactly
which changes fix it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

namespace Layout

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Layout.{u}}
  {O C G H g h a i j n b : ZFSet.{u}}

/-- The point with index `i` in the translate by `g`. -/
def point (D : Layout.{u}) (G g i : ZFSet.{u}) :=
  ZFSet.pairSep (fun n b ↦ D.Mark G g i n ↔ b = zfNat 1) ZFSet.omega (zfNat 2)

theorem pair_mem_point : ZFSet.pair n b ∈ D.point G g i ↔
    n ∈ ZFSet.omega ∧ b ∈ zfNat 2 ∧ (D.Mark G g i n ↔ b = zfNat 1) := pair_mem_pairSep

theorem one_mem_point (hn : n ∈ ZFSet.omega.{u}) :
    ZFSet.pair n (zfNat 1) ∈ D.point G g i ↔ D.Mark G g i n := by
  rw [pair_mem_point, and_iff_right hn, and_iff_right (zfNat_mem_iff.mpr (by decide)),
    eq_self, iff_true]

theorem point_func : ZFSet.IsFunc ZFSet.omega (zfNat 2) (D.point G g i) := by
  refine ⟨?_, fun n hn ↦ ?_⟩
  · intro z hz
    obtain ⟨k, hk, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hk, hb⟩
  by_cases h : D.Mark G g i n
  · refine ⟨_, (one_mem_point hn).mpr h, fun b hb ↦ ?_⟩
    exact (pair_mem_point.mp hb).2.2.mp h
  refine ⟨∅, pair_mem_point.mpr ⟨hn, empty_mem_zfNat_two, iff_of_false h empty_ne_zfNat_one⟩,
    fun b hb ↦ ?_⟩
  obtain ⟨-, hb, e⟩ := pair_mem_point.mp hb
  exact (mem_zfNat_two_iff.mp hb).resolve_right fun he ↦ h (e.mpr he)

theorem point_eq (e : ∀ n ∈ ZFSet.omega, D.Mark G g i n ↔ D.Mark H h j n) :
    D.point G g i = D.point H h j := by
  refine ZFSet.ext fun x ↦ ?_
  rw [point, point, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
  exact exists_congr fun n ↦ and_congr_right fun hn ↦ by rw [e n hn]

theorem point_agree (e : Agree i g h) : D.point G g i = D.point G h i := by
  refine point_eq fun n _ ↦ or_congr Iff.rfl ?_
  exact exists_congr fun j ↦ and_congr_right fun hj ↦ exists_congr fun k ↦
    and_congr_right fun hk ↦ by rw [Value, Value, (e j hj).toggle hk]

private theorem cancel_toggle {a b c : Prop} (h : ¬ (a ↔ b) ↔ ¬ (a ↔ c)) : b ↔ c := by
  by_cases ha : a
  · simpa only [ha, true_iff, not_iff_not] using h
  simpa only [ha, false_iff, not_not] using h

theorem Valid.eq_iff (hd : D.Valid O) (hc : Blocks O C) (hg : g ∈ C) (hh : h ∈ C)
    (hi : i ∈ O) (hj : j ∈ O) :
    D.point G g i = D.point G h j ↔ i = j ∧ Agree i g h := by
  refine ⟨fun e ↦ ?_, fun ⟨eq, h⟩ ↦ by subst j; exact point_agree h⟩
  have em (k) (hk : k ∈ ZFSet.omega) : D.Mark G g i k ↔ D.Mark G h j k := by
    rw [← one_mem_point hk, ← one_mem_point hk, e]
  have et (n) (hn : n ∈ ZFSet.omega) : n ∈ apply D.tag i ↔ n ∈ apply D.tag j := by
    simpa only [hd.left_iff hi hn, hd.left_iff hj hn] using em _ (hd.left_mem hn)
  obtain rfl := hd.distinct _ hi _ hj (ZFSet.ext fun n ↦
    ⟨fun h ↦ (et _ (hd.tag i hi h)).mp h, fun h ↦ (et _ (hd.tag j hj h)).mpr h⟩)
  refine ⟨rfl, fun j hj ↦ hc.same_of_toggle hg hh fun n hn ↦ ?_⟩
  have ev := em _ (hd.right_mem hi hj hn)
  rw [hd.right_iff hi hj hn, hd.right_iff hi hj hn, Value, Value] at ev
  exact cancel_toggle ev

/-- The changes between the early bits of two filters. -/
def Acts (D : Layout.{u}) (O a G H : ZFSet.{u}) :=
  ∀ j ∈ O, ∀ n ∈ ZFSet.omega,
    D.Value G ∅ j n ↔ D.Value H a j n

private theorem compose_toggle {a b c d : Prop} (h : a ↔ ¬ (b ↔ d)) :
    ¬ (a ↔ c) ↔ ¬ (b ↔ ¬ (c ↔ d)) := by
  rw [h]
  by_cases e : c <;> by_cases f : b <;> simp only [e, f, true_iff, false_iff,
    iff_true, iff_false, not_not]

theorem Acts.point_eq (he : D.Acts O a G H) (hc : Blocks O C) (hi : i ∈ O) (g : ZFSet.{u}) :
    D.point G g i = D.point H (mix g a) i := by
  refine Layout.point_eq fun k _ ↦ or_congr Iff.rfl ?_
  refine exists_congr fun j ↦ and_congr_right fun hj ↦ exists_congr fun n ↦
    and_congr_right fun hn ↦ and_congr_right fun _ ↦ ?_
  have hj' := (ZFSet.mem_insert_iff.mp hj).elim (fun e ↦ e ▸ hi) (hc.ord.isTransitive _ hi ·)
  have h := he _ hj' n hn
  simp only [Value, toggle_empty, iff_false, not_not] at h
  rw [Value, Value, toggle_mix]
  exact compose_toggle h

theorem point_mem (hd : D.Inside V) (hG : G ∈ V) (hg : g ∈ V) (hi : i ∈ V) :
    D.point G g i ∈ V := by
  obtain ⟨h₁, h₂, h₃, h₄, -⟩ := hd
  refine pairSep_mem ?_ omega_mem (zfNat_mem 2)
  unfold Mark left right Value Bit Toggle
  zfdef

end Layout

end TopologyByExample.Forcing.MixedTower.Orbit
