/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactProperties
public import TopologyByExample.Theorems.UniversalSpaces
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Compact networks indexed by profinite groups

On each side of a complete bipartite network we use a copy of the
group and finitely many extra vertices. Labels specify the type of both
vertices and, between ordinary vertices, their group difference. A
Cantor set of parallel arrows gives each vertex uncountable degree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact.Profinite

variable (G : Type) (n : ℕ)

/-- Indices for either class of vertices. -/
abbrev Base := G ⊕ Fin n

/-- The two endpoint indices and an index for the parallel arrows. -/
abbrev Arrows := Base G n × Base G n × Bits

/-- The two endpoint tags. -/
abbrev Tags := Fin (n + 1) × Fin (n + 1)

/-- The additional vertices are tagged separately. -/
def tag : Base G n → Fin (n + 1) := Sum.elim (fun _ ↦ 0) Fin.succ

variable [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Extend the identity to all vertices by using the group identity at extra vertices. -/
def value : Base G n → G := Sum.elim id (fun _ ↦ 1)

/-- Discard the difference when one of the endpoints is extra. -/
def mask (p : Tags n × G) : G :=
  if p.1 = (0, 0) then p.2 else 1

/-- Differences are recorded only for arrows between two ordinary vertices. -/
def label (x y : Base G n) : Tags n × G :=
  let t := (tag G n x, tag G n y)
  (t, mask G n (t, (value G n x)⁻¹ * value G n y))

theorem continuous_label :
    Continuous (fun e : Arrows G n ↦ label G n e.1 e.2.1) := by
  have ht : Continuous (tag G n) := continuous_sumElim.mpr
    ⟨continuous_const, continuous_of_discreteTopology⟩
  have hv : Continuous (value G n) := continuous_sumElim.mpr ⟨continuous_id, continuous_const⟩
  have hm : Continuous (mask G n) := by
    rw [continuous_prod_of_discrete_left]
    intro t
    by_cases h : t = (0, 0)
    · simp only [mask, h, ↓reduceIte]
      exact continuous_id
    · simp only [mask, h, ↓reduceIte]
      exact continuous_const
  have hc : Continuous (fun e : Arrows G n ↦ (tag G n e.1, tag G n e.2.1)) :=
    (ht.comp continuous_fst).prodMk (ht.comp continuous_snd.fst)
  exact hc.prodMk (hm.comp (hc.prodMk
    ((hv.comp continuous_fst).inv.mul (hv.comp continuous_snd.fst))))

variable [CompactSpace G] [T2Space G] [TotallyDisconnectedSpace G] [SecondCountableTopology G]

/-- Encode the labels by Cantor points. -/
def encode : Tags n × G → Bits := Classical.choose
  (UniversalSpaces.exists_isEmbedding_cantorSet (X := Tags n × G))

omit [Group G] [IsTopologicalGroup G] in
theorem embedding : IsEmbedding (encode G n) :=
  Classical.choose_spec UniversalSpaces.exists_isEmbedding_cantorSet

/-- A complete labelled bipartite network. -/
def diagram : Diagram (Base G n) (Arrows G n) where
  endpoint i e := if i then e.2.1 else e.1
  mark e := height (encode G n (label G n e.1 e.2.1), e.2.2)
  nz _ := height_ne _
  endpoint_cont i := by
    cases i
    · exact continuous_fst
    exact continuous_snd.fst
  mark_cont := continuous_height.comp
    (((embedding G n).continuous.comp (continuous_label G n)).prodMk continuous_snd.snd)
  many i b := by
    let f (s : Bits) : {e : Arrows G n | (if i then e.2.1 else e.1) = b} :=
      ⟨(b, b, s), by cases i <;> rfl⟩
    have hf : Injective f := fun _ _ h ↦ congrArg (fun z ↦ z.val.2.2) h
    intro hc
    have := hc.to_subtype
    have := uncountable_bits
    exact not_countable hf.countable

/-- The network with the quotient topology from the compact family of squares. -/
abbrev Space := (diagram G n).Point

instance : Nonempty (Space G n) := ⟨(diagram G n).vertex false (.inl 1)⟩

theorem connected : PreconnectedSpace (Space G n) := by
  let := RigidSquare.preconnectedSpace
  let D := diagram G n
  let base : Base G n := .inl 1
  constructor
  apply isPreconnected_of_forall (D.vertex false base)
  intro z _
  obtain ⟨⟨⟨b, c, j⟩, x⟩, rfl⟩ := D.surj z
  let R (a : Base G n) := range (D.put (a, c, j))
  have hc (a) : IsPreconnected (R a) := isPreconnected_range (D.continuous_put _)
  have hm (a) : D.vertex true c ∈ R a := ⟨_, D.put_pin true (a, c, j)⟩
  exact ⟨_, subset_univ _, Or.inl ⟨_, D.put_pin false (base, c, j)⟩, Or.inr (mem_range_self x),
    (hc base).union _ (hm base) (hm b) (hc b)⟩

theorem metrizable : MetrizableSpace (Space G n) := (diagram G n).metrizable

theorem orbits : ¬FinitelyManyOrbitsSpace (Space G n) :=
  (diagram G n).orbits (.inl 1, .inl 1, fun _ ↦ false)

theorem not_cdh : ¬CountableDenseHomogeneousSpace (Space G n) :=
  (diagram G n).not_cdh (.inl 1, .inl 1, fun _ ↦ false)

end TopologyByExample.Cayley.Compact.Profinite
