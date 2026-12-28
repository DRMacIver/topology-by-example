/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapWordPeriod
import Mathlib.Tactic

/-!
# Signed descent across a binary graph

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X : Type} [TopologicalSpace X]

/-- Local primitive equation in degree two. -/
def ExactNear (a : Two X) :=
  ∃ l : One X, ∀ p, ∀ᶠ U in (𝓝 p).smallSets, PrimitiveOn a l U

/-- The equation on triangles suffices for equality of the two germs. -/
theorem edge_eq {a : Two X} {l : One X}
    (h : ∀ p, ∀ᶠ U in (𝓝 p).smallSets, PrimitiveOn a l U) : D (q₁ l) = q₂ a := by
  rw [D₁]
  apply agree.mpr
  intro p
  filter_upwards [h p] with U hu w hw
  match w with
  | [x,y,z] => exact hu x (hw _ (by simp)) y (hw _ (by simp)) z (hw _ (by simp))
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => rfl

/-- Retrieve a homogeneous primitive. -/
theorem exact_of {a : Two X} {b : Q X} (h : D b = q₂ a) : ExactNear a := by
  obtain ⟨l,hl⟩ := grab₁ b
  have he : D (q₁ l) = q₂ a := by rw [hl,DN,h]; simp
  rw [D₁] at he
  exact ⟨l,local₂ he⟩

/-- A class lost on this stage must have zero common-axis integral. -/
def Keeps (f : X → Z) :=
  ∀ a : Two Z, D (q₂ a) = 0 → ExactNear (pull f a) → Neutral (q₂ a)

/-- The initial stage. -/
theorem keeps_id : Keeps id := fun _ _ ⟨_,hl⟩ ↦ neutral_exact (edge_eq hl)

namespace Frame
variable {X J : Type} [TopologicalSpace X] {f : X → Z}
  {S : Labels Bit} {T : Labels J} {a : Two Z} (R : Frame f S T a)

/-- Transport between the chosen binary vertices via the first fine vertex,
then use the second binary vertex on the horizontal edge. -/
def travel (x y : X) : F := R.H (S.pick (f y)) x y +
  R.D (S.pick (f y)) (T.pick (f x)) x - R.D (S.pick (f x)) (T.pick (f x)) x

private theorem period_mul (i j : Bit) (k l : J) (x : X) :
    R.period k l x * (sign j - sign i) = R.D j l x - R.D i l x - (R.D j k x - R.D i k x) := by
  have h : ∀ a : Bit, a = 0 ∨ a = 1 := by decide
  unfold period via
  rcases h i with rfl | rfl <;> rcases h j with rfl | rfl <;> simp [sign]
  ring

private theorem travel_eq {U : Set X} {x y z : X}
    (hu : PrimitiveOn (pull f a) (R.H (S.pick (f z))) U)
    (hx : x ∈ U) (hy : y ∈ U) (hz : z ∈ U)
    (hc : ∀ i, i = S.pick (f y) ∨ i = S.pick (f z) →
      R.H i x y - R.G (T.pick (f y)) x y =
        R.D i (T.pick (f y)) y - R.D i (T.pick (f y)) x) :
    R.travel y z - R.travel x z + R.travel x y =
      pull f a x y z + R.period (T.pick (f x)) (T.pick (f y)) x *
        (sign (S.pick (f z)) - sign (S.pick (f y))) := by
  have h₁ := hc _ (.inl rfl)
  have h₂ := hc _ (.inr rfl)
  rw [period_mul, ← hu x hx y hy z hz]
  unfold travel d₁
  grind only

/-- The adjusted primitive works on the preceding stage. -/
theorem descend [CompactSpace X] [Finite J] (hf : Stage f) :
    ExactNear (pull f (a + R.error hf)) := by
  refine ⟨R.travel, fun p ↦ ?_⟩
  have ht : ∀ᶠ U in (𝓝 p).smallSets, ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U,
      R.period (T.pick (f x)) (T.pick (f y)) x * (sign (S.pick (f z)) - sign (S.pick (f y))) =
        R.error hf (f x) (f y) (f z) := by
    by_cases hs : ∀ i, S.Active (f p) i
    · obtain ⟨V, hv, he⟩ := (R.local_period hf hs).exists_mem_of_smallSets
      filter_upwards [eventually_smallSets_subset.mpr (hf.cont.continuousAt (x := p) hv)]
        with U hu x hx y hy z hz
      unfold error
      rw [he (f x) (hu hx) (f y) (hu hy) (f x) (hu hx) x rfl]
    · filter_upwards [(hf.cont.continuousAt.eventually (S.robust (f p))).smallSets]
        with U hu x hx y hy z hz
      have e : S.pick (f y) = S.pick (f z) := by
        by_contra h
        have he := (show ∀ a b : Bit, a ≠ b → ∀ i, i = a ∨ i = b by decide) _ _ h
        apply hs
        intro i
        rcases he i with rfl | rfl
        · exact hu y hy
        · exact hu z hz
      unfold error
      rw [e,sub_self,mul_zero,mul_zero]
  filter_upwards [ht, R.horizontal p, R.correction p,
    (hf.cont.continuousAt.eventually (S.robust (f p))).smallSets,
    (hf.cont.continuousAt.eventually (T.robust (f p))).smallSets]
    with U he hh hc hs hk x hx y hy z hz
  refine (R.travel_eq (hh _ (hs z hz)) hx hy hz ?_).trans
    (congrArg (pull f a x y z + ·) (he x hx y hy z hz))
  intro i hi
  rcases hi with rfl | rfl
  · exact hc _ (hs y hy) _ (hk y hy) x hx y hy
  · exact hc _ (hs z hz) _ (hk y hy) x hx y hy

/-- Descent preserves a nonzero integral on the common axis. -/
theorem neutral [CompactSpace X] [Finite J] (hf : Stage f)
    (hk : Keeps f) (ha : GapProduct.D (q₂ a) = 0) (frame : Frame f S T a) : Neutral (q₂ a) := by
  obtain ⟨hb,he⟩ := (frame.binary hf).neutral
  have hadd (a b : Two Z) : q₂ (a + b) = q₂ a + q₂ b := by
    unfold q₂
    rw [← map_add]
    apply congrArg germ
    funext w
    match w with
    | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ => simp [tri]
  have h := hk _ (by rw [hadd,map_add,ha,hb,add_zero]) (frame.descend hf)
  have hh := h.sub he
  rwa [hadd,add_sub_cancel_right] at hh

end Frame

/-- The difference of the endpoint edge cochains is the coboundary of
a function on the allowed domain. -/
theorem vertical [CompactSpace X] (a : Two X) (b : One (X × I))
    (hb : ∀ p, ∀ᶠ U in (𝓝 p).smallSets, PrimitiveOn (pull Prod.fst a) b U) :
    ∃ d : X → F, ∀ p, ∀ᶠ U in (𝓝 p).smallSets,
      ∀ x ∈ U, ∀ y ∈ U, b (x,0) (y,0) - b (x,1) (y,1) = d y - d x := by
  have hh : D (q₁ b) = P continuous_fst (q₂ a) := by rw [P₂]; exact edge_eq hb
  let z := P floor_cont (q₁ b) - q₁ b
  have hd : D z = 0 := by
    unfold z
    rw [map_sub,DP,hh,PP,sub_eq_zero]
    rfl
  obtain ⟨c,hc⟩ := ends' hd
  unfold z at hc
  rw [map_sub,map_sub,PP,PP,
    P_eq (floor_cont.comp (time 1)) (time 0) rfl,
    P_eq (floor_cont.comp (time 0)) (time 0) rfl,sub_self,sub_zero] at hc
  obtain ⟨k,hk⟩ := grab₀ c
  have he : D (q₀ k) = P (time 0) (q₁ b) - P (time 1) (q₁ b) := by
    rw [hk,DN,hc,map_sub,← PN,← PN]; simp
  rw [D₀,P₁,P₁] at he
  unfold q₁ at he
  rw [← map_sub] at he
  refine ⟨k, fun p ↦ ?_⟩
  filter_upwards [agree.mp he p] with U hu x hx y hy
  exact (hu [x,y] (by simp [Inside,hx,hy])).symm

end TopologyByExample.OpenProblems.Resolved.GapProduct
