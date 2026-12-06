/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OscillatoryGraphApproach
public import TopologyByExample.Theorems.OscillatoryGraphTopology
public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# A connected punctiform Polish graph

The sum of positive summable rational oscillations has a connected Gδ graph
in the plane. Every compact connected subset is a singleton. Projection to
the real line is a continuous bijection, and every point is a cut point.
The graph is not biconnected: its portions over disjoint open intervals
are disjoint nontrivial connected subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OscillatoryGraph

/-- The graph of the uniformly convergent series of rational oscillations. -/
def graph : Set (ℝ × ℝ) := univ.graphOn oscillation

/-- The oscillatory graph with its subspace topology in the plane. -/
abbrev Space := graph

/-- The graph point with specified horizontal coordinate. -/
def point (x : ℝ) : Space := ⟨(x, oscillation x), ⟨x, mem_univ x, rfl⟩⟩

/-- Horizontal projection from the graph to the real line. -/
def projection (p : Space) : ℝ := p.val.1

/-- The value of a graph point at its horizontal coordinate. -/
theorem point_projection (p : Space) : point (projection p) = p := by
  apply Subtype.ext
  exact Prod.ext rfl (mem_graphOn.mp p.property).2

/-- Projection recovers the coordinate used to form a graph point. -/
@[simp] theorem projection_point (x : ℝ) : projection (point x) = x := rfl

/-- Projection is continuous. -/
@[continuity, fun_prop] theorem continuous_projection : Continuous projection :=
  continuous_fst.comp continuous_subtypeVal

/-- Projection is injective. -/
theorem projection_injective : Function.Injective projection := by
  intro p q h
  rw [← point_projection p, ← point_projection q, h]

/-- Projection is surjective onto the whole real line. -/
theorem projection_surjective : Function.Surjective projection := fun x ↦ ⟨point x, rfl⟩

/-- The graph is a Gδ subset of the plane. -/
theorem isGδ_graph : IsGδ graph :=
  isGδ_graph_of_countable_discontinuities oscillation rational
    (fun _ hx ↦ continuousAt_oscillation hx)

instance : PolishSpace Space := isGδ_graph.polishSpace

instance : Nonempty Space := ⟨point 0⟩

instance : Nontrivial Space := by
  refine ⟨point 0, point 1, ?_⟩
  intro h
  have : (0 : ℝ) = 1 := congrArg projection h
  norm_num at this

/-- The graph over any open connected real set is preconnected. -/
theorem isPreconnected_graphOn {s : Set ℝ} (hs : IsOpen s) (hc : IsPreconnected s) :
    IsPreconnected (s.graphOn oscillation) :=
  isPreconnected_graphOn_of_countable_discontinuities oscillation rational
    (fun _ hx ↦ continuousAt_oscillation hx) left_approach right_approach hs hc

/-- The whole oscillatory graph is connected. -/
theorem isConnected_graph : IsConnected graph :=
  ⟨⟨(0, oscillation 0), (point 0).property⟩, isPreconnected_graphOn isOpen_univ isPreconnected_univ⟩

instance : ConnectedSpace Space := isConnected_iff_connectedSpace.mp isConnected_graph

/-- Open connected horizontal intervals give preconnected subsets of the graph. -/
theorem isPreconnected_preimage_projection {s : Set ℝ} (hs : IsOpen s)
    (hc : IsPreconnected s) : IsPreconnected (projection ⁻¹' s) := by
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' (projection ⁻¹' s) = s.graphOn oscillation := by
    ext p
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact mem_graphOn.mpr ⟨hz, (mem_graphOn.mp z.property).2⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨point x, hx, rfl⟩
  rw [he]
  exact isPreconnected_graphOn hs hc

/-- No nondegenerate compact connected subset of the plane lies in the graph. -/
theorem subsingleton_of_isCompact_of_isPreconnected_subset_graph {K : Set (ℝ × ℝ)}
    (hK : IsCompact K) (hKc : IsPreconnected K) (hKG : K ⊆ graph) : K.Subsingleton := by
  have hfc := continuousOn_projection_of_isCompact_graph hK hKG
  have hIc := hKc.image Prod.fst continuous_fst.continuousOn
  have hno {a b : ℝ × ℝ} (ha : a ∈ K) (hb : b ∈ K) (hab : a.1 < b.1) : False := by
    obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
    obtain ⟨n, hn⟩ := rational_surjective r
    have hI : Ioo a.1 b.1 ⊆ Prod.fst '' K :=
      Ioo_subset_Icc_self.trans (hIc.Icc_subset (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
    have hcn : ContinuousAt oscillation (rational n) :=
      ((hfc.mono hI) (rational n) (by simpa [hn] using And.intro har hrb)).continuousAt
        (isOpen_Ioo.mem_nhds (by simpa [hn] using And.intro har hrb))
    exact not_continuousAt_oscillation_pole n hcn
  intro a ha b hb
  have hab : a.1 = b.1 := le_antisymm
    (not_lt.mp (fun h ↦ hno hb ha h)) (not_lt.mp (fun h ↦ hno ha hb h))
  apply Prod.ext hab
  exact ((mem_graphOn.mp (hKG ha)).2.symm.trans (congrArg oscillation hab)).trans
    (mem_graphOn.mp (hKG hb)).2

/-- Every compact connected subset of the oscillatory graph is a singleton or empty. -/
theorem subsingleton_of_isCompact_of_isPreconnected {K : Set Space} (hK : IsCompact K)
    (hKc : IsPreconnected K) : K.Subsingleton := by
  have hs := subsingleton_of_isCompact_of_isPreconnected_subset_graph
    (hK.image continuous_subtypeVal) (hKc.image Subtype.val continuous_subtypeVal.continuousOn)
    (fun z hz ↦ by obtain ⟨p, _, rfl⟩ := hz; exact p.property)
  intro a ha b hb
  exact Subtype.ext (hs (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

/-- Every compact subset of the oscillatory graph is totally disconnected. -/
theorem isTotallyDisconnected_of_isCompact {K : Set Space} (hK : IsCompact K) :
    IsTotallyDisconnected K := by
  intro s hsK hsc x hx y hy
  have hclK : closure s ⊆ K := closure_minimal hsK hK.isClosed
  have hclCompact : IsCompact (closure s) := hK.of_isClosed_subset isClosed_closure hclK
  exact subsingleton_of_isCompact_of_isPreconnected hclCompact hsc.closure
    (subset_closure hx) (subset_closure hy)

instance : TotallyPathDisconnectedSpace Space where
  eq_of_joined x y h := by
    obtain ⟨p⟩ := h
    have hs := subsingleton_of_isCompact_of_isPreconnected
      (isCompact_range p.continuous) (isPreconnected_range p.continuous)
    simpa using hs (mem_range_self (0 : unitInterval)) (mem_range_self (1 : unitInterval))

/-- Deleting any graph point disconnects the graph. -/
theorem not_isPreconnected_compl_singleton (p : Space) :
    ¬IsPreconnected ({p}ᶜ : Set Space) := by
  intro hc
  have hi := hc.image projection continuous_projection.continuousOn
  have hm : point (projection p - 1) ∈ ({p}ᶜ : Set Space) := by
    intro h
    have he := congrArg projection h
    simp only [projection_point] at he
    linarith
  have hp : point (projection p + 1) ∈ ({p}ᶜ : Set Space) := by
    intro h
    have he := congrArg projection h
    simp only [projection_point] at he
    linarith
  have hmem : projection p ∈ projection '' ({p}ᶜ : Set Space) :=
    hi.Icc_subset (mem_image_of_mem _ hm) (mem_image_of_mem _ hp) (by
      simp only [projection_point, mem_Icc]
      constructor <;> linarith)
  obtain ⟨z, hz, hzp⟩ := hmem
  exact hz (projection_injective hzp)

/-- Two disjoint open half-graphs witness failure of biconnectedness. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace Space := by
  intro hb
  let : BiconnectedSpace Space := hb
  let A : Set Space := projection ⁻¹' Iio 0
  let B : Set Space := projection ⁻¹' Ioi 0
  have hA : IsPreconnected A := isPreconnected_preimage_projection isOpen_Iio isPreconnected_Iio
  have hB : IsPreconnected B := isPreconnected_preimage_projection isOpen_Ioi isPreconnected_Ioi
  have hd : Disjoint A B := by
    apply disjoint_left.mpr
    intro x hxA hxB
    exact (lt_asymm hxA hxB)
  rcases BiconnectedSpace.subsingleton_or_subsingleton hA hB hd with ha | hb
  · have he := ha (x := point (-1)) (by norm_num [A]) (y := point (-2)) (by norm_num [A])
    have := congrArg projection he
    norm_num at this
  · have he := hb (x := point 1) (by norm_num [B]) (y := point 2) (by norm_num [B])
    have := congrArg projection he
    norm_num at this

/-- The countable set of graph points above the rational poles. -/
def poleSet : Set Space := range (fun n ↦ point (rational n))

/-- There are only countably many rational-pole graph points. -/
theorem countable_poleSet : poleSet.Countable := countable_range _

/-- Removing the graph points above all rational poles leaves a totally disconnected space. -/
theorem isTotallyDisconnected_compl_poleSet : IsTotallyDisconnected poleSetᶜ := by
  intro s hs hc x hx y hy
  have hi := hc.image projection continuous_projection.continuousOn
  have hno {a b : Space} (ha : a ∈ s) (hb : b ∈ s)
      (hab : projection a < projection b) : False := by
    obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
    obtain ⟨n, hn⟩ := rational_surjective r
    have hmem : rational n ∈ projection '' s :=
      hi.Icc_subset (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)
        (by simpa [hn] using And.intro har.le hrb.le)
    obtain ⟨z, hz, he⟩ := hmem
    apply hs hz
    refine ⟨n, projection_injective ?_⟩
    simpa only [projection_point] using he.symm
  apply projection_injective
  exact le_antisymm (not_lt.mp (fun h ↦ hno hy hx h))
    (not_lt.mp (fun h ↦ hno hx hy h))

/-- The graph has a countable dispersion set despite not being biconnected. -/
theorem exists_countable_dispersion_set :
    ∃ D : Set Space, D.Countable ∧ IsTotallyDisconnected Dᶜ :=
  ⟨poleSet, countable_poleSet, isTotallyDisconnected_compl_poleSet⟩

instance : HasCountableDispersionSet Space := ⟨exists_countable_dispersion_set⟩

/-- The oscillatory graph has more than one point. -/
theorem not_subsingleton : ¬Subsingleton Space := by
  intro h
  have he := congrArg projection (h.elim (point 0) (point 1))
  norm_num at he

/-- Projection is a continuous bijection from the oscillatory graph onto the real line. -/
theorem continuous_bijective_projection :
    Continuous projection ∧ Function.Bijective projection :=
  ⟨continuous_projection, projection_injective, projection_surjective⟩

/-- The unbounded continuous first projection witnesses failure of pseudocompactness. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Space := by
  intro ⟨h⟩
  obtain ⟨⟨b, hb⟩, -⟩ := h ⟨projection, continuous_projection⟩
  have : b + 1 ≤ b := hb ⟨point (b + 1), rfl⟩
  linarith

/-- The continuity points of the sum are exactly the points outside the rational enumeration. -/
theorem continuousAt_oscillation_iff (x : ℝ) :
    ContinuousAt oscillation x ↔ ∀ n, x ≠ rational n := by
  constructor
  · intro h n he
    exact not_continuousAt_oscillation_pole n (he ▸ h)
  · exact continuousAt_oscillation

/-- Every graph point is approached from both horizontal directions by graph points. -/
theorem bilateral_approach (x : ℝ) :
    (∃ u : ℕ → ℝ, (∀ n, u n < x) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x))) ∧
    (∃ v : ℕ → ℝ, (∀ n, x < v n) ∧ Tendsto v atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (v n)) atTop (𝓝 (oscillation x))) :=
  ⟨left_approach x, right_approach x⟩

end TopologyByExample.OscillatoryGraph
