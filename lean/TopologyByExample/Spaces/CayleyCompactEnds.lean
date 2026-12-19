/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactLabels
public import TopologyByExample.Spaces.RigidSlots.Compact
public import Mathlib.Topology.WithTopology

/-!
# Compactifying a countable group orbit by finitely many ends

For an infinite countable group H and a finite group F, compactify H × F
by one point for each value of the finite coordinate. Ordinary vertices
are exactly the isolated points. A shift on the finite coordinate moves
even the added vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Ends

open Cardinal

variable (H F : Type)

/-- Each value of the second coordinate supplies a separate point at infinity. -/
abbrev Base := OnePoint (WithDiscreteTopology H) × WithDiscreteTopology F

/-- Include the ordinary group elements. -/
def incl (g : H × F) : Base H F :=
  (↑(WithTopology.toTopology ⊥ g.1), WithTopology.toTopology ⊥ g.2)

theorem injective : Injective (incl H F) := by
  intro x y h
  exact Prod.ext
    (WithTopology.toTopology_injective _ (OnePoint.coe_injective (congrArg Prod.fst h)))
    (WithTopology.toTopology_injective _ (congrArg Prod.snd h))

theorem open_incl (g : H × F) : IsOpen {incl H F g} := by
  rw [incl, ← singleton_prod_singleton]
  have ho := OnePoint.isOpenEmbedding_coe.isOpenMap _
    (isOpen_discrete ({WithTopology.toTopology ⊥ g.1} : Set (WithDiscreteTopology H)))
  rw [image_singleton] at ho
  exact ho.prod (isOpen_discrete _)

variable [Infinite H]

theorem dense : DenseRange (incl H F) := by
  have : NoncompactSpace (WithDiscreteTopology H) :=
    ⟨fun h ↦ infinite_univ h.finite_of_discrete⟩
  have h := (OnePoint.denseRange_coe (X := WithDiscreteTopology H)).prodMap
    (denseRange_id (X := WithDiscreteTopology F))
  intro b
  refine closure_mono ?_ (h b)
  rintro _ ⟨⟨x, y⟩, rfl⟩
  exact ⟨(x.ofTopology, y.ofTopology), rfl⟩

theorem invariant (h : Base H F ≃ₜ Base H F) :
    MapsTo h (range (incl H F)) (range (incl H F)) := by
  rintro _ ⟨g, rfl⟩
  have ho := h.isOpenMap _ (open_incl H F g)
  rw [image_singleton] at ho
  obtain ⟨x, hx, hq⟩ :=
    (show Dense (range (incl H F)) from dense H F).inter_open_nonempty _ ho (singleton_nonempty _)
  exact (show x = _ from hx) ▸ hq

variable [Countable H] [Finite F]

omit [Infinite H] in
theorem secondCountable : SecondCountableTopology (Base H F) := by
  have : Countable (WithDiscreteTopology H) := .of_equiv H (WithTopology.equiv H ⊥).symm
  have : SecondCountableTopology (OnePoint (WithDiscreteTopology H)) :=
    TopologyByExample.OnePoint.secondCountableTopology_of
  infer_instance

variable [Group H] [Group F]

/-- Translation in a discrete group as a homeomorphism. -/
def discreteShift {K : Type} [Group K] (a : K) :
    WithDiscreteTopology K ≃ₜ WithDiscreteTopology K :=
  ((WithTopology.equiv K ⊥).trans
    ((Equiv.mulLeft a).trans (WithTopology.equiv K ⊥).symm)).toHomeomorphOfDiscrete

/-- Extension of left translation to the compactified product. -/
def shift (a : H × F) : Base H F ≃ₜ Base H F :=
  (discreteShift a.1).onePointCongr.prodCongr (discreteShift a.2)

/-- Choose pairwise distinct labels for the countable group. -/
def code : (H × F) ↪ Bits :=
  Classical.choice (show #(H × F) ≤ #Bits from
    (mk_le_aleph0_iff.mpr (inferInstance : Countable (H × F))).trans
      (aleph0_lt_mk_iff.mpr uncountable_bits).le)

omit [Infinite H] in
theorem unique (g k : H × F) (s : Bits) (hs :
    (incl H F g, incl H F k, s) ∈ closure (range
      (fun z : (H × F) × (H × F) ↦ triple (incl H F) (code H F) z.1 z.2))) :
    s = code H F (g⁻¹ * k) := by
  by_contra hn
  have ho := (open_incl H F g).prod ((open_incl H F k).prod
    (isOpen_compl_singleton (x := code H F (g⁻¹ * k))))
  obtain ⟨_, hx, ⟨⟨a, b⟩, rfl⟩⟩ := mem_closure_iff.mp hs _ ho ⟨rfl, rfl, hn⟩
  have ha : a = g := injective H F hx.1
  have hb : b = k := injective H F hx.2.1
  subst a b
  exact hx.2.2 rfl

/-- The compact orbit of H × F. -/
def orbit : Orbit (H × F) (Base H F) where
  incl := incl H F
  injective := injective H F
  dense := dense H F
  label := code H F
  translate := shift H F
  regular _ _ := rfl
  invariant := invariant H F
  unique := unique H F

end Ends

end TopologyByExample.Cayley.Compact
