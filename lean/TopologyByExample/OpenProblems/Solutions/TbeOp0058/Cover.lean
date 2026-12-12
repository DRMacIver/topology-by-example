/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Hull

/-!
# From closed covers with connected cores to small retractions

Choose one subcontinuum inside each member of a finite closed cover, so that
intersecting members have intersecting subcontinua. A finite arc hull through a
point of each subcontinuum then admits a retraction controlled by stars of the
cover. No bound on the multiplicity of the cover is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X ι : Type*} [MetricSpace X]

/-- Closed cover of mesh at most `δ` with compact connected cores realizing every contact. -/
structure CoreCover (P D : ι → Set X) (δ : ℝ) : Prop where
  /-- The covering sets are closed. -/
  closed : ∀ i, IsClosed (P i)
  /-- Every point belongs to some covering set. -/
  cover : ∀ x, ∃ i, x ∈ P i
  /-- Strict mesh bound on each member. -/
  mesh : ∀ i, ∀ x ∈ P i, ∀ y ∈ P i, dist x y < δ
  /-- Each core is compact. -/
  compact : ∀ i, IsCompact (D i)
  /-- Each core is connected and nonempty. -/
  connected : ∀ i, IsConnected (D i)
  /-- Each core lies in the corresponding member. -/
  sub : ∀ i, D i ⊆ P i
  /-- For every contact between members, the two cores meet. -/
  meet : ∀ i j, (P i ∩ P j).Nonempty → (D i ∩ D j).Nonempty

/-- The target conclusion for one space and one scale. -/
def SmallRetraction (X : Type*) [MetricSpace X] (ε : ℝ) : Prop :=
  ∃ (T : Set X) (r : X → ↥T), IsCompact T ∧ IsFiniteTreeSpace ↥T ∧ Continuous r ∧
    (∀ t : ↥T, r t.val = t) ∧ ∀ t : ↥T, ∀ x₁ x₂ : X, r x₁ = t → r x₂ = t → dist x₁ x₂ < ε

namespace CoreCover

variable {P D : ι → Set X} {δ : ℝ} (c : CoreCover P D δ)

/-- A connected space covered by finitely many closed sets has a connected union of cores. -/
theorem connected_union [Finite ι] [ConnectedSpace X] (c : CoreCover P D δ) :
    IsConnected (⋃ i, D i) := by
  obtain ⟨x⟩ := ‹ConnectedSpace X›.toNonempty
  obtain ⟨i, _⟩ := c.cover x
  refine ⟨(c.connected i).nonempty.mono (subset_iUnion D i), ?_⟩
  rw [isPreconnected_closed_iff]
  intro U V hU hV hUV hu hv
  let A (W : Set X) := {j | (D j ∩ W).Nonempty}
  let F (W : Set X) := ⋃ j ∈ A W, P j
  have hF (W : Set X) : IsClosed (F W) :=
    (toFinite (A W)).isClosed_biUnion fun j _ ↦ c.closed j
  have hne (W : Set X) (h : ((⋃ j, D j) ∩ W).Nonempty) : (univ ∩ F W).Nonempty := by
    obtain ⟨y, hy, hw⟩ := h
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact ⟨y, mem_univ _, mem_biUnion ⟨y, hj, hw⟩ (c.sub j hj)⟩
  have hall : (univ : Set X) ⊆ F U ∪ F V := by
    intro y _
    obtain ⟨j, hj⟩ := c.cover y
    obtain ⟨z, hz⟩ := (c.connected j).nonempty
    rcases hUV (mem_iUnion.mpr ⟨j, hz⟩) with h | h
    · exact .inl (mem_biUnion (show j ∈ A U from ⟨z, hz, h⟩) hj)
    · exact .inr (mem_biUnion (show j ∈ A V from ⟨z, hz, h⟩) hj)
  obtain ⟨y, _, hyu, hyv⟩ := isPreconnected_closed_iff.mp isConnected_univ.isPreconnected
    _ _ (hF U) (hF V) hall (hne U hu) (hne V hv)
  obtain ⟨j, hju, hj⟩ := mem_iUnion₂.mp hyu
  obtain ⟨k, hkv, hk⟩ := mem_iUnion₂.mp hyv
  have hjk := IsConnected.union (c.meet j k ⟨y, hj, hk⟩) (c.connected j) (c.connected k)
  have hsub := union_subset (subset_iUnion D j) (subset_iUnion D k)
  obtain ⟨u, hu₁, hu₂⟩ := hju
  obtain ⟨v, hv₁, hv₂⟩ := hkv
  obtain ⟨z, hz, he⟩ := isPreconnected_closed_iff.mp hjk.isPreconnected U V hU hV
    (hsub.trans hUV) ⟨u, .inl hu₁, hu₂⟩ ⟨v, .inr hv₁, hv₂⟩
  exact ⟨z, hsub hz, he⟩

/-- The union of all cores indexed by neighbors of `i`, including `i`. -/
def star (P D : ι → Set X) (i : ι) : Set X :=
  ⋃ j ∈ {j | (P i ∩ P j).Nonempty}, D j

/-- Each star is a subcontinuum. -/
theorem star_continuum [Finite ι] (c : CoreCover P D δ) (i : ι) :
    IsCompact (star P D i) ∧ IsConnected (star P D i) := by
  have hm (j : ι) (h : (P i ∩ P j).Nonempty) : IsConnected (D i ∪ D j) :=
    IsConnected.union (c.meet i j h) (c.connected i) (c.connected j)
  obtain ⟨a, ha⟩ := (c.connected i).nonempty
  have hii : (P i ∩ P i).Nonempty := ⟨a, c.sub i ha, c.sub i ha⟩
  have hs : D i ⊆ star P D i := fun _ hx ↦ mem_iUnion₂.mpr ⟨i, hii, hx⟩
  refine ⟨(toFinite _).isCompact_biUnion (fun j _ ↦ c.compact j), ⟨a, hs ha⟩, ?_⟩
  apply isPreconnected_of_forall_pair
  intro x hx y hy
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
  obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp hy
  refine ⟨(D i ∪ D j) ∪ (D i ∪ D k),
    union_subset (union_subset hs (fun _ h ↦ mem_biUnion hj h))
      (union_subset hs (fun _ h ↦ mem_biUnion hk h)), .inl (.inr hxj), .inr (.inr hyk), ?_⟩
  exact IsPreconnected.union a (.inl ha) (.inl ha)
    (hm j hj).isPreconnected (hm k hk).isPreconnected

/-- A point in a cover member is within twice the mesh bound of every point of its star. -/
theorem dist_star (c : CoreCover P D δ) {i : ι} {x y : X} (hx : x ∈ P i)
    (hy : y ∈ star P D i) : dist x y < 2 * δ := by
  obtain ⟨j, ⟨z, hi, hj⟩, hz⟩ := mem_iUnion₂.mp hy
  rw [two_mul]
  exact (dist_triangle x z y).trans_lt
    (add_lt_add (c.mesh i x hx z hi) (c.mesh j z hj y (c.sub j hz)))

/-- A finite cover with compatible cores produces a retraction with fibers of
pairwise distances less than four times the mesh bound. -/
theorem smallRetraction [Finite ι] (c : CoreCover P D δ) (hX : IsDendroid X) :
    SmallRetraction X (4 * δ) := by
  classical
  let : ConnectedSpace X := hX.1.1.2.2.1
  let : Nonempty ι := (c.cover (Classical.arbitrary X)).nonempty
  let : Fintype ι := Fintype.ofFinite ι
  choose b hb using fun i ↦ (c.connected i).nonempty
  obtain ⟨T, hsub, hT, ht, hext, hbt⟩ :=
    finite_hull hX (isCompact_iUnion c.compact) c.connected_union b
      (fun i ↦ mem_iUnion.mpr ⟨i, hb i⟩)
  have htc : IsConnected T := isConnected_iff_connectedSpace.mpr ht.1.2.2.1
  let K := star P D
  have hfk : ∀ i ∈ (Finset.univ : Finset ι), MapsTo id (T ∩ P i) (K i) := by
    intro i _ x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hsub hx.1)
    exact mem_iUnion₂.mpr ⟨j, ⟨x, hx.2, c.sub j hj⟩, hj⟩
  have hposs : ∀ x ∈ (univ : Set X), ∃ y ∈ T, ∀ i ∈ (Finset.univ : Finset ι),
      x ∈ P i → y ∈ K i := by
    intro x _
    obtain ⟨j, hj⟩ := c.cover x
    exact ⟨b j, hbt j, fun i _ hi ↦
      mem_iUnion₂.mpr ⟨j, ⟨x, hi, hj⟩, hb j⟩⟩
  obtain ⟨g, hg, hgt, hgf, hgk⟩ :=
    hext.constrained (hereditary hX) P K c.closed (fun i ↦ (c.star_continuum i).1)
      (fun i ↦ (c.star_continuum i).2) Finset.univ isClosed_univ (Subset.refl T)
      hT htc.isPreconnected hT.isClosed (subset_univ T) id continuous_id.continuousOn
      (mapsTo_id T) hfk hposs
  let r : X → T := fun x ↦ ⟨g x, hgt (mem_univ _)⟩
  have hd (x : X) : dist x (r x).val < 2 * δ := by
    obtain ⟨i, hi⟩ := c.cover x
    exact c.dist_star hi (hgk i (Finset.mem_univ i) ⟨mem_univ _, hi⟩)
  refine ⟨T, r, hT, ht, (continuousOn_univ.mp hg).subtype_mk _,
    fun t ↦ Subtype.ext (hgf t.property), ?_⟩
  intro t x y hx hy
  have h₁ := hd x
  have h₂ := hd y
  rw [hx] at h₁
  rw [hy, dist_comm] at h₂
  linarith [dist_triangle x t.val y]

end CoreCover

end TopologyByExample.OpenProblems.Solutions.TbeOp0058
