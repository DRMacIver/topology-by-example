/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapCochain
import Mathlib.Tactic

/-!
# Periods of a binary join

A primitive upstairs gives a horizontal cochain for each allowed vertex
and a correction along each joining edge. The four corrections around
a square add to a locally constant period. It descends across a closed
surjection with connected fibres.
This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology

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

/-- The projection of a stage to the six-sheet base. -/
structure Stage {X : Type} [TopologicalSpace X] (f : X → Z) : Prop where
  cont : Continuous f
  onto : Function.Surjective f
  fibre : ∀ z, IsPreconnected (f ⁻¹' {z})

variable {X J : Type} [TopologicalSpace X] {f : X → Z}

/-- The equations expressing horizontal transport across one join. -/
structure Frame (f : X → Z) (S : Labels Bit) (T : Labels J) (a : Two Z) where
  /-- Horizontal values at binary vertices. -/
  H : Bit → X → X → Bit
  /-- Horizontal values at fine vertices. -/
  G : J → X → X → Bit
  /-- Vertical corrections along edges. -/
  D : Bit → J → X → Bit
  horizontal : ∀ p, ∀ᶠ U in (𝓝 p).smallSets, ∀ i, S.Active (f p) i →
    PrimitiveOn (pull f a) (H i) U
  correction : ∀ p, ∀ᶠ U in (𝓝 p).smallSets, ∀ i, S.Active (f p) i →
    ∀ j, T.Active (f p) j → ∀ x ∈ U, ∀ y ∈ U, H i x y + G j x y = D i j x + D i j y

namespace Frame
variable {S : Labels Bit} {T : Labels J} {a : Two Z} (F : Frame f S T a)

/-- Vertical transport between the binary vertices via j. -/
def via (j : J) (x : X) : Bit := F.D 0 j x + F.D 1 j x

/-- The square with fine vertices j and k. -/
def period (j k : J) (x : X) : Bit := F.via j x + F.via k x

/-- A square period is constant near each point where its four vertices are active. -/
theorem period_near (p : X) (hs : ∀ i, S.Active (f p) i) {j k : J}
    (hj : T.Active (f p) j) (hk : T.Active (f p) k) :
    ∀ᶠ x in 𝓝 p, F.period j k x = F.period j k p := by
  obtain ⟨U, hu, he⟩ := (F.correction p).exists_mem_of_smallSets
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
    ∀ᶠ w in 𝓝 z, ∀ x ∈ f ⁻¹' {w}, F.period j k x = F.period j k (liftPoint hf z) := by
  have h : ∀ p ∈ f ⁻¹' {z}, ∀ᶠ x in 𝓝 p, F.period j k x = F.period j k p := by
    intro p hp
    change f p = z at hp
    subst z
    exact F.period_near p hs hj hk
  let : TopologicalSpace Bit := ⊥
  have : DiscreteTopology Bit := ⟨rfl⟩
  have hc : ContinuousOn (F.period j k) (f ⁻¹' {z}) := by
    intro p hp
    have e : (fun _ : X ↦ F.period j k p) =ᶠ[𝓝 p] F.period j k := (h p hp).mono fun _ he ↦ he.symm
    exact (continuousAt_const.congr e).continuousWithinAt
  refine hf.cont.isClosedMap.eventually_nhds_fiber z fun p hp ↦ ?_
  exact (h p hp).mono fun x hx ↦ hx.trans ((hf.fibre z).constant hc hp (liftPoint_mem hf z))

/-- A two-point function of the chosen fine labels. -/
def overlap (hf : Stage f) (x y : Z) : Bit :=
  F.period (T.pick x) (T.pick y) (liftPoint hf x)

/-- The error left by transporting the primitive down to the preceding stage. -/
def error (hf : Stage f) : Two Z :=
  fun x y z ↦ F.overlap hf x y * (S.pick y + S.pick z)

/-- On small sets the period can be read on any nearby fibre. -/
theorem local_period [CompactSpace X] [Finite J] (hf : Stage f) {p : Z}
    (hs : ∀ i, S.Active p i) :
    ∀ᶠ U in (𝓝 p).smallSets, ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, ∀ w ∈ f ⁻¹' {z},
      F.overlap hf x y = F.period (T.pick x) (T.pick y) w := by
  have e : ∀ᶠ z in 𝓝 p, ∀ j k, T.Active p j → T.Active p k →
      ∀ w ∈ f ⁻¹' {z}, F.period j k w = F.period j k (liftPoint hf p) := by
    refine eventually_all.mpr fun j ↦ eventually_all.mpr fun k ↦ ?_
    by_cases h : T.Active p j ∧ T.Active p k
    · exact (F.period_base hf hs h.1 h.2).mono fun _ he _ _ ↦ he
    · exact Eventually.of_forall fun _ hj hk ↦ (h ⟨hj, hk⟩).elim
  filter_upwards [e.smallSets, (T.robust p).smallSets] with U hu ht x hx y hy z hz w hw
  exact (hu x hx _ _ (ht x hx) (ht y hy) _ (liftPoint_mem hf x)).trans
    (hu z hz _ _ (ht x hx) (ht y hy) w hw).symm

/-- The error is binary in the sense of the cup-square calculation. -/
theorem binary [CompactSpace X] [Finite J] (hf : Stage f) : Binary (F.error hf) := by
  refine ⟨S.pick, F.overlap hf, fun p ↦ ?_⟩
  by_cases hs : ∀ i, S.Active p i
  · filter_upwards [F.local_period hf hs] with U hu
    refine ⟨fun _ _ _ _ _ _ ↦ rfl, .inr ?_⟩
    intro x hx y hy z hz
    have hm := liftPoint_mem hf x
    rw [hu _ hx _ hz _ hx _ hm, hu _ hx _ hy _ hx _ hm, hu _ hy _ hz _ hx _ hm]
    unfold period
    grind only
  · filter_upwards [(S.robust p).smallSets] with U hu
    refine ⟨fun _ _ _ _ _ _ ↦ rfl, .inl ?_⟩
    intro x hx y hy
    by_contra h
    have he : ∀ i : Bit, i = S.pick x ∨ i = S.pick y :=
      (show ∀ a b : Bit, a ≠ b → ∀ i, i = a ∨ i = b by decide) _ _ h
    apply hs
    intro i
    rcases he i with rfl | rfl
    · exact hu x hx
    · exact hu y hy

end Frame
end TopologyByExample.OpenProblems.Resolved.Gap
