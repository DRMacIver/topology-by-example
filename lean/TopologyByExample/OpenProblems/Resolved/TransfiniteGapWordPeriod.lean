/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapNeutral
import Mathlib.Tactic

/-!
# Square periods on the binary graphs over the word space

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

/-- Binary labels retain the same convention as in the ternary cover construction. -/
abbrev Bit := Gap.Bit

/-- Read a binary label as zero or one modulo three. -/
def sign (i : Bit) : F := if i = 0 then 0 else 1

/-- A primitive on one patch. -/
def PrimitiveOn {X : Type} (a : Two X) (b : One X) (U : Set X) :=
  ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, d₁ b x y z = a x y z

/-- An error supported where the chosen side changes. -/
def Binary (a : Two Z) : Prop :=
  ∃ (i : Z → F) (c : One Z), ∀ p : Z, ∀ᶠ U in (𝓝 p).smallSets,
    (∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, a x y z = c x y * (i z - i y)) ∧
    ((∀ x ∈ U, ∀ y ∈ U, i x = i y) ∨
      (∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, c x z = c x y + c y z))

/-- Every error coming from one binary cut is neutral on the axis. -/
theorem Binary.neutral {a : Two Z} (ha : Binary a) : D (q₂ a) = 0 ∧ Neutral (q₂ a) := by
  obtain ⟨i,c,h⟩ := ha
  have hc : D (q₂ a) = 0 := by
    rw [D₂]
    apply germ_zero.mpr
    intro p
    filter_upwards [h p] with U hu w hw
    match w with
    | [x,y,z,t] =>
      have hx := hw x (by simp)
      have hy := hw y (by simp)
      have hz := hw z (by simp)
      have ht := hw t (by simp)
      rw [tet,d₂,hu.1 _ hy _ hz _ ht,hu.1 _ hx _ hz _ ht,hu.1 _ hx _ hy _ ht,hu.1 _ hx _ hy _ hz]
      rcases hu.2 with e|e
      · rw [e _ hy _ hz,e _ hz _ ht]
        ring
      · rw [e _ hx _ hy _ hz]
        ring
    | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ :: _ => rfl
  refine ⟨hc, neutral_square (c := fun x y z t ↦ -(c x y * i y) * a y z t) hc ?_⟩
  intro p
  filter_upwards [h p,localClosed hc p] with U hu hv x hx y hy z hz t ht w hw
  apply binary_boundary i c a (hv y hy z hz t ht w hw) (hu.1 _ hx _ hy _ hz)
  rcases hu.2 with e|e
  · exact .inr (by rw [hu.1 _ hz _ ht _ hw,e _ ht _ hw,sub_self,mul_zero])
  · exact .inl (e _ hx _ hy _ hz)

/-- A finite closed cover with a choice of labels stable under small changes
of the point at which the choice is made. -/
structure Labels (J : Type) where
  /-- The allowed labels. -/
  sets : J → Set Z
  closed : ∀ i, IsClosed (sets i)
  /-- One label at each point. -/
  pick : Z → J
  robust : ∀ z, ∀ᶠ w in 𝓝 z, z ∈ interior (sets (pick w))

/-- A label allowed on a neighborhood. -/
def Labels.Active {J : Type} (L : Labels J) (z : Z) (j : J) : Prop :=
  z ∈ interior (L.sets j)

/-- The selected label is allowed. -/
theorem Labels.mem {J : Type} (L : Labels J) (z : Z) : z ∈ L.sets (L.pick z) :=
  interior_subset (L.robust z).self_of_nhds

/-- The projection of a stage to the word space. -/
structure Stage {X : Type} [TopologicalSpace X] (f : X → Z) : Prop where
  cont : Continuous f
  onto : Function.Surjective f
  fibre : ∀ z, IsPreconnected (f ⁻¹' {z})

variable {X J : Type} [TopologicalSpace X] {f : X → Z}

/-- The equations expressing horizontal transport across one join. -/
structure Frame (f : X → Z) (S : Labels Bit) (T : Labels J) (a : Two Z) where
  /-- Horizontal values at binary vertices. -/
  H : Bit → X → X → F
  /-- Horizontal values at fine vertices. -/
  G : J → X → X → F
  /-- Vertical corrections along edges. -/
  D : Bit → J → X → F
  horizontal : ∀ p, ∀ᶠ U in (𝓝 p).smallSets, ∀ i, S.Active (f p) i →
    PrimitiveOn (pull f a) (H i) U
  correction : ∀ p, ∀ᶠ U in (𝓝 p).smallSets, ∀ i, S.Active (f p) i →
    ∀ j, T.Active (f p) j → ∀ x ∈ U, ∀ y ∈ U, H i x y - G j x y = D i j y - D i j x

namespace Frame
variable {S : Labels Bit} {T : Labels J} {a : Two Z} (R : Frame f S T a)

/-- Vertical transport between the binary vertices via j. -/
def via (j : J) (x : X) : F := R.D 1 j x - R.D 0 j x

/-- The square with fine vertices j and k. -/
def period (j k : J) (x : X) : F := R.via k x - R.via j x

/-- A square period is constant near each point where its four vertices are active. -/
theorem period_near (p : X) (hs : ∀ i, S.Active (f p) i) {j k : J}
    (hj : T.Active (f p) j) (hk : T.Active (f p) k) :
    ∀ᶠ x in 𝓝 p, R.period j k x = R.period j k p := by
  obtain ⟨U, hu, he⟩ := (R.correction p).exists_mem_of_smallSets
  filter_upwards [hu] with x hx
  have hp := mem_of_mem_nhds hu
  have h₁ := he 0 (hs _) j hj x hx p hp
  have h₂ := he 0 (hs _) k hk x hx p hp
  have h₃ := he 1 (hs _) j hj x hx p hp
  have h₄ := he 1 (hs _) k hk x hx p hp
  unfold period via
  grind only

/-- A section for reading the period on the base. -/
def liftPoint (hf : Stage f) (z : Z) : X := (hf.onto z).choose

/-- The selected point belongs to the requested fibre. -/
theorem liftPoint_mem (hf : Stage f) (z : Z) : liftPoint hf z ∈ f ⁻¹' {z} :=
  (hf.onto z).choose_spec

/-- The period on a fibre at z is constant on the whole inverse image of a
neighborhood of z. -/
theorem period_base [CompactSpace X] (hf : Stage f) {z : Z} (hs : ∀ i, S.Active z i)
    {j k : J} (hj : T.Active z j) (hk : T.Active z k) :
    ∀ᶠ w in 𝓝 z, ∀ x ∈ f ⁻¹' {w}, R.period j k x = R.period j k (liftPoint hf z) := by
  have h : ∀ p ∈ f ⁻¹' {z}, ∀ᶠ x in 𝓝 p, R.period j k x = R.period j k p := by
    intro p hp
    change f p = z at hp
    subst z
    exact R.period_near p hs hj hk
  let : TopologicalSpace F := ⊥
  have : DiscreteTopology F := ⟨rfl⟩
  have hc : ContinuousOn (R.period j k) (f ⁻¹' {z}) := by
    intro p hp
    have e : (fun _ : X ↦ R.period j k p) =ᶠ[𝓝 p] R.period j k := (h p hp).mono fun _ he ↦ he.symm
    exact (continuousAt_const.congr e).continuousWithinAt
  refine hf.cont.isClosedMap.eventually_nhds_fiber z fun p hp ↦ ?_
  exact (h p hp).mono fun x hx ↦ hx.trans ((hf.fibre z).constant hc hp (liftPoint_mem hf z))

/-- A two-point function of the chosen fine labels. -/
def overlap (hf : Stage f) (x y : Z) : F :=
  R.period (T.pick x) (T.pick y) (liftPoint hf x)

/-- The error left by transporting the primitive down to the preceding stage. -/
def error (hf : Stage f) : Two Z :=
  fun x y z ↦ R.overlap hf x y * (sign (S.pick z) - sign (S.pick y))

/-- On small sets the period can be read on any nearby fibre. -/
theorem local_period [CompactSpace X] [Finite J] (hf : Stage f) {p : Z}
    (hs : ∀ i, S.Active p i) :
    ∀ᶠ U in (𝓝 p).smallSets, ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, ∀ w ∈ f ⁻¹' {z},
      R.overlap hf x y = R.period (T.pick x) (T.pick y) w := by
  have e : ∀ᶠ z in 𝓝 p, ∀ j k, T.Active p j → T.Active p k →
      ∀ w ∈ f ⁻¹' {z}, R.period j k w = R.period j k (liftPoint hf p) := by
    refine eventually_all.mpr fun j ↦ eventually_all.mpr fun k ↦ ?_
    by_cases h : T.Active p j ∧ T.Active p k
    · exact (R.period_base hf hs h.1 h.2).mono fun _ he _ _ ↦ he
    · exact Eventually.of_forall fun _ hj hk ↦ (h ⟨hj, hk⟩).elim
  filter_upwards [e.smallSets, (T.robust p).smallSets] with U hu ht x hx y hy z hz w hw
  exact (hu x hx _ _ (ht x hx) (ht y hy) _ (liftPoint_mem hf x)).trans
    (hu z hz _ _ (ht x hx) (ht y hy) w hw).symm

/-- The error is binary in the sense of the cup-square calculation. -/
theorem binary [CompactSpace X] [Finite J] (hf : Stage f) : Binary (R.error hf) := by
  refine ⟨sign ∘ S.pick, R.overlap hf, fun p ↦ ?_⟩
  by_cases hs : ∀ i, S.Active p i
  · filter_upwards [R.local_period hf hs] with U hu
    refine ⟨fun _ _ _ _ _ _ ↦ rfl, .inr ?_⟩
    intro x hx y hy z hz
    have hm := liftPoint_mem hf x
    rw [hu _ hx _ hz _ hx _ hm, hu _ hx _ hy _ hx _ hm, hu _ hy _ hz _ hx _ hm]
    unfold period
    grind only
  · filter_upwards [(S.robust p).smallSets] with U hu
    refine ⟨fun _ _ _ _ _ _ ↦ rfl, .inl ?_⟩
    intro x hx y hy
    apply congrArg sign
    by_contra h
    have he : ∀ i : Bit, i = S.pick x ∨ i = S.pick y :=
      (show ∀ a b : Bit, a ≠ b → ∀ i, i = a ∨ i = b by decide) _ _ h
    apply hs
    intro i
    rcases he i with rfl | rfl
    · exact hu x hx
    · exact hu y hy

end Frame

end TopologyByExample.OpenProblems.Resolved.GapProduct
