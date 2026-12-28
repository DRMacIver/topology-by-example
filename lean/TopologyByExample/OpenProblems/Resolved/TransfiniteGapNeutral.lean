/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapWord
import Mathlib.Tactic

/-!
# The common-axis test for a two-cochain

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X : Type} [TopologicalSpace X]

/-- The lateral faces. -/
def side (i : Bool) (t : I) : Box := (endAt i,t)

/-- The lateral inclusions are continuous. -/
theorem cs (i : Bool) : Continuous (side i) := continuous_const.prodMk continuous_id

/-- A square cochain integrates to zero, using the last coordinate first. -/
def ZeroArea (a : Q Box) : Prop :=
  ∃ (l : Q Box) (k : I → F), D l = a ∧ (∀ i, P (cs i) l = 0) ∧
    D (q₀ k) = P (time 1) l - P (time 0) l ∧ k 0 = k 1

/-- A class is neutral if its common-axis integral is zero. -/
def Neutral (a : Q Z) : Prop :=
  ZeroArea (P ca a - P (continuous_const (y := j star) (X := Box)) a)

/-- Differences of vertex cochains. -/
theorem sub₀ (a b : X → F) : q₀ (a - b) = q₀ a - q₀ b := by
  unfold q₀
  rw [← map_sub]
  apply congrArg germ
  funext w
  match w with
  | [] | [_] | _ :: _ :: _ => simp [vtx]

/-- The axis test is additive. -/
theorem Neutral.sub {a b : Q Z} (ha : Neutral a) (hb : Neutral b) : Neutral (a - b) := by
  obtain ⟨l,k,hl,hs,hk,he⟩ := ha
  obtain ⟨l',k',hl',hs',hk',he'⟩ := hb
  exact ⟨l-l',k-k',by simp only [map_sub,hl,hl']; abel,
    fun i ↦ by rw [map_sub,hs,hs',sub_zero],by simp only [sub₀,map_sub,hk,hk']; abel,
    by simp only [Pi.sub_apply,he,he']⟩

/-- A coboundary on the sphere is neutral. -/
theorem neutral_of_axis {a : Q Z} {b : Q S} (h : D b = P cj a) : Neutral a := by
  let c : Box → S := fun _ ↦ star
  have hc : Continuous c := continuous_const
  refine ⟨P cp b - P hc b,fun _ ↦ 0,?_,?_,?_,rfl⟩
  · rw [map_sub,DP,DP,h,PP,PP]
    rfl
  · intro i
    rw [map_sub,PP,PP,sub_eq_zero]
    exact P_eq _ _ (funext fun x ↦ end_p i x) _
  · have he (i : Bool) : P (time (endAt i)) (P cp b - P hc b) = 0 := by
      rw [map_sub,PP,PP,sub_eq_zero]
      exact P_eq _ _ (funext fun x ↦ p_end i x) _
    have h₀ : q₀ (fun _ : I ↦ 0) = 0 := q₀_zero.mpr fun _ ↦ rfl
    rw [h₀,map_zero]
    exact (sub_eq_zero.mpr ((he true).trans (he false).symm)).symm

/-- In particular every exact cochain is neutral. -/
theorem neutral_exact {a : Q Z} {b : Q Z} (h : D b = a) : Neutral a :=
  neutral_of_axis (b := P cj b) (by rw [DP,h])

/-- Evaluation of the second transgression on the first sphere. -/
def strip (a : Q Z) := P cf a - P cb a

/-- The difference is relative to the horizontal edges. -/
theorem strip_end (a : Q Z) (i : Bool) : P (time (endAt i)) (strip a) = 0 := by
  unfold strip
  rw [map_sub,PP,PP,sub_eq_zero]
  exact P_eq _ _ (full_time i) _

/-- The difference is relative to the lateral edges. -/
theorem strip_side (a : Q Z) (i : Bool) : P (cc (time (X := S) (endAt i))) (strip a) = 0 := by
  unfold strip
  rw [map_sub,PP,PP,sub_eq_zero]
  exact P_eq _ _ (full_side i) _

/-- The edge cochain from integrating the difference in the last parameter. -/
structure EdgeData (a : Two Z) (l : One Quad) : Prop where
  diff : D (q₁ l) = strip (q₂ a)
  bot : P (time 0) (q₁ l) = 0
  sides : ∀ i, P (cc (time (X := S) (endAt i))) (q₁ l) = 0

/-- Integration can be done in homogeneous degree one. -/
theorem edge_data {a : Two Z} (ha : D (q₂ a) = 0) : ∃ l, EdgeData a l := by
  have hd : D (strip (q₂ a)) = 0 := by
    unfold strip
    rw [map_sub,DP,DP,ha,map_zero,map_zero,sub_zero]
  obtain ⟨b,hb,h₀,h₁⟩ := integrate (fun i ↦ time (X := S) (endAt i)) hd
    (strip_end _ false) (strip_side _)
  obtain ⟨l,hl⟩ := grab₁ b
  refine ⟨l,⟨?_,by rw [hl,PN,h₀,map_zero],fun i ↦ by rw [hl,PN,h₁,map_zero]⟩⟩
  rw [hl,DN,hb]
  unfold strip
  rw [map_sub,← PN,← PN]
  simp

/-- The vertex function on integrating the remaining parameter. -/
structure VertexData (l : One Quad) (k : S × I → F) : Prop where
  diff : D (q₀ k) = P (time 1) (q₁ l)
  bot : ∀ s, k (s,0) = 0
  top : ∀ s, k (s,1) = k (star, 1)

/-- The second integral has constant terminal value. -/
theorem vertex_data {a : Two Z} {l : One Quad} (h : EdgeData a l) :
    ∃ k, VertexData l k := by
  have hz (i : Bool) : P (time (endAt i)) (P (time 1) (q₁ l)) = 0 := by
    rw [PP]
    have he := congrArg (P (time 1)) (h.sides i)
    rw [map_zero,PP] at he
    exact he
  have hd : D (P (time 1) (q₁ l)) = 0 := by rw [DP,h.diff]; exact strip_end _ true
  obtain ⟨b,hb,h₀⟩ := integrate' hd (hz false)
  obtain ⟨k,hk⟩ := grab₀ b
  have hk' : D (q₀ k) = P (time 1) (q₁ l) := by rw [hk,DN,hb,← PN]; simp
  have he : P (time 0) (q₀ k) = 0 := by rw [hk,PN,h₀,map_zero]
  rw [P₀] at he
  refine ⟨k,hk',q₀_zero.mp he,fun s ↦ ?_⟩
  have ht : D (P (time 1) (q₀ k)) = 0 := by rw [DP,hk']; exact hz true
  rw [P₀] at ht
  exact constant ht s star

/-- When the terminal value is zero, restricting to the origin witnesses neutrality. -/
theorem neutral_vertex {a : Two Z} {l : One Quad} {k : S × I → F}
    (hl : EdgeData a l) (hk : VertexData l k) (he : k (star, 1) = 0) : Neutral (q₂ a) := by
  let g : I → S × I := fun x ↦ (star,x)
  have hg : Continuous g := continuous_const.prodMk continuous_id
  refine ⟨P (cc hg) (q₁ l), k ∘ g, ?_, ?_, ?_, (hk.bot star).trans he.symm⟩
  · rw [DP,hl.diff]
    unfold strip
    rw [map_sub,PP,PP]
    have e : full ∘ cyl g = axis := funext fun _ ↦ star_join _
    rw [P_eq _ ca e]
    rfl
  · intro i
    rw [PP]
    have h := congrArg (P (show Continuous (fun t : I ↦ (star,t)) from hg)) (hl.sides i)
    rw [PP,map_zero] at h
    exact h
  · rw [← P₀ hg,DP,hk.diff,PP,PP,PP]
    have h := congrArg (P hg) hl.bot
    rw [PP,map_zero] at h
    exact (sub_eq_self.mpr h).symm

private theorem trans_zero {l : One Quad} {a b : Two Quad} {Y : Type} [TopologicalSpace Y]
    {f : Y → Quad} (hf : Continuous f) (hz : P hf (q₁ l) = 0) :
    P hf (q₃ (first l a b)) = 0 := by
  rw [P₁] at hz
  rw [P₃]
  exact first_zero (pull f a) (pull f b) hz

private theorem cross_primitive {a : Two Z} {l : One Quad} {c : Three Z}
    (ha : D (q₂ a) = 0) (hc : Square a c) (hl : EdgeData a l) :
    ∃ H : Q (S × I), D H = q₃ (first (fun x y ↦ l (x,1) (y,1))
      (pull (j ∘ Prod.fst) a) (pull (j ∘ Prod.fst) a)) ∧ ∀ i, P (time (endAt i)) H = 0 := by
  let w := q₃ (first l (pull full a) (pull base a)) - strip (q₃ c)
  have hd : D w = 0 := by
    have eq (f : Quad → Z) (hf : Continuous f) : D (q₂ (pull f a)) = 0 :=
      by unfold pull; rw [← P₂ hf,DP,ha,map_zero]
    have hd := hl.diff
    unfold strip at hd
    rw [P₂,P₂] at hd
    unfold w strip
    rw [P₃,P₃]
    exact first_closed (eq _ cf) (eq _ cb) (hc.pre cf) (hc.pre cb) hd
  have hr (i : Bool) : P (cc (time (X := S) (endAt i))) w = 0 := by
    unfold w
    rw [map_sub,strip_side,sub_zero]
    exact trans_zero _ (hl.sides i)
  have hz : P (time 0) w = 0 := by
    unfold w
    rw [map_sub,show P (time 0) (strip (q₃ c)) = 0 from strip_end _ false,sub_zero]
    exact trans_zero _ hl.bot
  obtain ⟨H,hH,hv⟩ := ends (fun i ↦ time (X := S) (endAt i)) hd hr
  refine ⟨H,?_,hv⟩
  rw [hH,hz,sub_zero]
  unfold w
  rw [map_sub,show P (time 1) (strip (q₃ c)) = 0 from strip_end _ true,sub_zero,P₃]
  change q₃ (first (fun x y ↦ l (x,1) (y,1))
    (pull (full ∘ atT (1 : I)) a) (pull (base ∘ atT (1 : I)) a)) = _
  rw [show full ∘ atT (1 : I) = base ∘ atT (1 : I) from full_time true]
  rfl

/-- A class with zero square has zero integral on the common axis.
The cross terms are detected with coefficients modulo three. -/
theorem neutral_square {a : Two Z} {c : Three Z} (ha : D (q₂ a) = 0)
    (hc : Square a c) : Neutral (q₂ a) := by
  obtain ⟨l,hl⟩ := edge_data ha
  obtain ⟨k,hk⟩ := vertex_data hl
  by_cases he : k (star, 1) = 0
  · exact neutral_vertex hl hk he
  obtain ⟨H,hH,hv⟩ := cross_primitive ha hc hl
  let b := pull (j ∘ Prod.fst : S × I → Z) a
  have hb : D (q₂ b) = 0 := by
    unfold b pull
    rw [← P₂ (cj.comp continuous_fst),DP,ha,map_zero]
  have hd : D (q₂ (second k b) - H) = 0 := by
    rw [map_sub,hH,sub_eq_zero]
    have hh := hk.diff
    rw [P₁] at hh
    exact second_diff hh hb
  obtain ⟨c',hc'⟩ := ends' hd
  have h₀ : P (time 0) (q₂ (second k b) - H) = 0 := by
    rw [map_sub,show P (time 0) H = 0 from hv false,sub_zero,P₂]
    apply germ_zero.mpr
    intro p
    filter_upwards with U w hw
    match w with
    | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ => simp [tri,second,atT,hk.bot]
  rw [h₀,sub_zero,map_sub,show P (time 1) H = 0 from hv true,sub_zero,P₂] at hc'
  have h₁ : D c' = q₂ (second (fun _ ↦ k (star, 1)) (pull j a)) := by
    rw [hc']
    congr 1
    funext x y z
    simp only [second,atT,hk.top]
    rfl
  obtain ⟨w,hw⟩ := twice_exact _ he _ h₁
  apply neutral_of_axis (b := w)
  rw [P₂]
  exact hw

end TopologyByExample.OpenProblems.Resolved.GapProduct
