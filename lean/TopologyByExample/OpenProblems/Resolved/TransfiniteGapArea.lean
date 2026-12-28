/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapAxis
import Mathlib.Tactic

/-!
# Nonvanishing of the two-dimensional axis integral

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X : Type}

/-- Pullback of multiplication on a slice with constant value zero. -/
theorem bottom {q : X × I → F} (h : ∀ x, q (x, 0) = 0) (a : Raw (X × I)) :
    back (atT 0) (mul q a) = 0 := by
  funext w
  cases w <;> simp [back,mul,atT,h]

/-- Pullback of multiplication on a slice with constant value one. -/
theorem top {q : X × I → F} (h : ∀ x, q (x, 1) = 1) {a : Raw (X × I)} (ha : a [] = 0) :
    back (atT 1) (mul q a) = back (atT 1) a := by
  funext w
  cases w <;> simp [back,mul,atT,h,ha]

/-- A primitive for the difference of a bit. -/
theorem basic_diff [TopologicalSpace X] (u : X → F) :
    germ (cut u (vtx (fun _ ↦ 1))) = D (q₀ u) := by
  rw [D₀]
  unfold q₁
  apply congrArg germ
  funext w
  match w with
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ => simp [edge,d₀,cut,vtx]

/-- Standard one-dimensional bit. -/
def gate (t : I) := bit ((t : ℝ) - 1/2)

/-- Area form on the square. -/
def area : Raw Box :=
  cut (gate ∘ Prod.snd) (cut (gate ∘ Prod.fst) (vtx (fun _ ↦ 1)))

/-- Primitive on the square. -/
def areaP : Raw Box :=
  mul (gate ∘ Prod.snd) (cut (gate ∘ Prod.fst) (vtx (fun _ ↦ 1)))

/-- This primitive has zero restriction on both lateral edges. -/
theorem areaP_side (i) : P (cs i) (germ areaP) = 0 := by
  rw [P_germ,areaP,back_mul,back_cut]
  apply germ_zero.mpr
  intro p
  filter_upwards with U
  exact (cut_const (r := gate (endAt i)) (fun _ _ ↦ rfl) _).mul _

/-- Its two end values differ by the basic one-dimensional class. -/
theorem areaP_delta : P (time 1) (germ areaP) - P (time 0) (germ areaP) = D (q₀ gate) := by
  have hz (x : I) : (gate ∘ Prod.snd) (x,(0 : I)) = 0 := by norm_num [gate,bit]
  have ht (x : I) : (gate ∘ Prod.snd) (x,(1 : I)) = 1 := by norm_num [gate,bit]
  rw [areaP,P_germ,P_germ,bottom hz,map_zero,sub_zero,top ht rfl,back_cut,← basic_diff]
  have e : back (atT (X := I) 1) (vtx (fun _ ↦ 1)) = vtx (fun _ ↦ 1) := by
    funext w; match w with | [] | [_] | _ :: _ :: _ => rfl
  rw [e]
  rfl

/-- The oriented unit square has nonzero integral. -/
theorem nonzero_area : ¬ ZeroArea (germ area) := by
  rintro ⟨l,k,hl,hs,hk,he⟩
  have hd : D (germ areaP - l) = 0 := by
    rw [map_sub,hl,sub_eq_zero]
    exact cut_diff rfl (by rw [basic_diff,DD]) _
  let z (i : Bool) : Unit → I := fun _ ↦ endAt i
  have hz (i) : Continuous (z i) := continuous_const
  have hr (i) : P (cc (hz i)) (germ areaP - l) = 0 := by
    have e := congrArg (P (continuous_snd (X := Unit) (Y := I))) (areaP_side i)
    have e' := congrArg (P (continuous_snd (X := Unit) (Y := I))) (hs i)
    rw [map_zero,PP] at e e'
    rw [map_sub, sub_eq_zero]
    exact e.trans e'.symm
  obtain ⟨b,hb,hv⟩ := ends hz hd hr
  have ht : D b = D (q₀ (gate - k)) := by
    rw [hb,sub₀,map_sub,map_sub,map_sub,areaP_delta.symm,hk]
    abel
  obtain ⟨f,hf⟩ := grab₀ b
  have hf' (i) : f (endAt i) = 0 := by
    have e : P (hz i) (q₀ f) = 0 := by rw [hf,PN,hv,map_zero]
    rw [P₀] at e
    exact q₀_zero.mp e ()
  have hc : D (q₀ (gate - k - f)) = 0 := by
    rw [sub₀,map_sub,hf,DN,ht,D₀,N₁,sub_self]
  have h := constant hc 0 1
  have h₀ : f 0 = 0 := hf' false
  have h₁ : f 1 = 0 := hf' true
  norm_num [gate,bit,h₀,h₁,he] at h
  grind only

/-- A standard primitive of the three-dimensional volume on the marked cube. -/
def solid := mul (thresholds 2) (back (Prod.fst : Box × I → Box) area)

/-- Integrating along time recovers area. -/
theorem solid_eq : D (germ solid) = germ (cube thresholds) := by
  have e : back (Prod.fst : Box × I → Box) area =
      cut (thresholds 1) (cut (thresholds 0) (vtx (fun _ ↦ 1))) := by
    rw [area,back_cut,back_cut]
    have h : back (Prod.fst : Box × I → Box) (vtx (fun _ ↦ 1)) = vtx (fun _ ↦ 1) := by
      funext w; match w with | [] | [_] | _ :: _ :: _ => rfl
    rw [h]
    rfl
  rw [solid,e]
  exact cut_diff rfl (cut_closed rfl (by rw [basic_diff,DD]) _) _

/-- Terminal and initial slices. -/
theorem solid_delta :
    P (time 1) (germ solid) - P (time 0) (germ solid) = germ area := by
  have hz (x : Box) : thresholds 2 (x, 0) = 0 := by norm_num [thresholds,centre,bit]
  have ht (x : Box) : thresholds 2 (x, 1) = 1 := by norm_num [thresholds,centre,bit]
  rw [solid,P_germ,P_germ,bottom hz,map_zero,sub_zero,top ht rfl]
  exact congrArg germ (funext fun l ↦ by simp [back,List.map_map,Function.comp_def,atT])

/-- The primitive also vanishes on the lateral faces. -/
theorem solid_side (i) : P (cc (cs i)) (germ solid) = 0 := by
  rw [solid,P_germ,back_mul,area,back_cut,back_cut,back_cut,back_cut]
  apply germ_zero.mpr
  intro x
  filter_upwards with U
  apply Vanish.mul
  apply Vanish.cut
  apply cut_const (r := gate (endAt i))
  exact fun _ _ ↦ rfl

/-- Both horizontal walls of the square also kill the standard primitive. -/
theorem solid_wall (i) : P (cc (time (X := I) (endAt i))) (germ solid) = 0 := by
  rw [solid,P_germ,back_mul,area,back_cut,back_cut]
  apply germ_zero.mpr
  intro x
  filter_upwards with U
  apply Vanish.mul
  apply cut_const (r := gate (endAt i))
  exact fun _ _ ↦ rfl

/-- All four square walls in one family. -/
def wall (i : Bool × Bool) : I → Box := cond i.1 (atT (endAt i.2)) (side i.2)

/-- Continuity of the four walls. -/
theorem cw (i : Bool × Bool) : Continuous (wall i) := by
  rcases i with ⟨_|_,i⟩
  · exact cs _
  · exact time _

/-- The marked parametrization sends the walls to a single point. -/
theorem wall_axis (i : Bool × Bool) : axis ∘ wall i = fun _ ↦ j star := by
  rcases i with ⟨_|_,i⟩
  · exact funext fun x ↦ congrArg j (end_p i x)
  · exact funext fun x ↦ congrArg j (p_end i x)

/-- Integration of the volume between its time ends gives a nonneutral class. -/
theorem volume_detects {b : Q (Z × I)} (hd : D b = germ volume) (hb : P (time 0) b = 0) :
    ¬ Neutral (P (time 1) b) := by
  let c : Box → Z := fun _ ↦ j star
  have hc : Continuous c := continuous_const
  let v := P (cc ca) b - P (cc hc) b
  have h₁ : D (germ solid - v) = 0 := by
    have hz : P (cc hc) (germ volume) = 0 := by
      rw [volume,P_germ,back_pulse,pulse_out (f := id ∘ cyl c)
        (fun x ↦ outside_star x.2),map_zero]
    unfold v
    rw [map_sub,solid_eq,map_sub,DP,DP,hd,hz,volume_axis,sub_zero,sub_self]
  have h₂ (i) : P (cc (cw i)) (germ solid - v) = 0 := by
    have he : P (cc (cw i)) (germ solid) = 0 := by
      rcases i with ⟨_|_,i⟩
      · exact solid_side i
      · exact solid_wall i
    unfold v
    rw [map_sub,he,map_sub,PP,PP,sub_eq_zero,eq_comm,sub_eq_zero]
    apply P_eq
    exact funext fun w ↦ Prod.ext (congrFun (wall_axis i) w.1) rfl
  obtain ⟨r,hr,hr'⟩ := ends cw h₁ h₂
  have hs (i : Bool) : P (cs i) r = 0 := hr' (false,i)
  have ht (i : Bool) : P (time (endAt i)) r = 0 := hr' (true,i)
  have he (t : I) : P (time t) v = P ca (P (time t) b) - P hc (P (time t) b) := by
    unfold v
    rw [map_sub,PP,PP,PP,PP]
    rfl
  rw [map_sub (P (time 1)) (germ solid) v,map_sub (P (time 0)) (germ solid) v,
    he,he,hb,map_zero,map_zero,sub_zero,sub_zero] at hr
  rintro ⟨l,k,hl,hx,hk,he'⟩
  apply nonzero_area
  refine ⟨r+l,k,?_,fun i ↦ by rw [map_add,hs,hx,add_zero],?_,he'⟩
  · rw [map_add,hr,hl,← solid_delta]
    change _ - (P ca (P (time 1) b) - P hc (P (time 1) b)) - _ +
      (P ca (P (time 1) b) - P hc (P (time 1) b)) = _
    abel
  · have t₁ : P (time 1) r = 0 := ht true
    have t₀ : P (time 0) r = 0 := ht false
    rw [map_add,map_add,t₁,t₀,zero_add,zero_add,hk]

end TopologyByExample.OpenProblems.Resolved.GapProduct
