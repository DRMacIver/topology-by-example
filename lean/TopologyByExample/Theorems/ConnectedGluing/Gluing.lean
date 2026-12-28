/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Atlas
public import TopologyByExample.Theorems.CompleteBiconnectedPart04

/-!
# Countable metric gluing with a continuous label map

Glue the normalized, padded sheets along their unit-discrete cores.
Auxiliary real coordinates on the sheets agree at the core and descend
nonexpansively. They control the neighbourhoods of labels there, even
when the space of labels is non-Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.ConnectedGluing

/-! ## Metric charts for a countable gluing

Normalize each sheet using a continuous auxiliary map into a bounded
metric space. Pad out the labels missing from that sheet by isolated
points. The resulting complete metric pieces contain a copy of the full
discrete core, and the auxiliary map extends nonexpansively over the padding.
-/

section

namespace Patch

open MetricAmalgam

variable (s : Seed) {J K M : Type} [MetricSpace M] (u : J → s.D → K)
  (g : J → C(s.Z, BoundedMetric M))

/-- A continuous coordinate separating distinct ports by at least one. -/
def separator : C(s.Z, ℝ) := by
  have : Countable (range s.port) := (countable_range _).to_subtype
  have : DiscreteTopology (range s.port) := isDiscrete_iff_discreteTopology.mp s.discrete
  exact separatingFunction _ s.closed

lemma separator_dist (d e : s.D) (h : d ≠ e) :
    1 ≤ dist (separator s (s.port d)) (separator s (s.port e)) := by
  have : Countable (range s.port) := (countable_range _).to_subtype
  have : DiscreteTopology (range s.port) := isDiscrete_iff_discreteTopology.mp s.discrete
  exact separatingFunction_dist _ s.closed ⟨_, mem_range_self d⟩ ⟨_, mem_range_self e⟩
    fun he ↦ h (s.injective (congrArg Subtype.val he))

/-- Normalized sheet. -/
abbrev Normal (i : J) := NormalizedMetric (separator s) (g i)

/-- Change of metric. -/
def norm (i : J) : s.Z ≃ₜ Normal s g i :=
  (normalizedHomeomorph (separator s) (g i)).symm

/-- The port corresponding to a used label. -/
def used (i : J) (k : range (u i)) : Normal s g i :=
  norm s g i (s.port k.property.choose)

/-- Padded sheet. -/
abbrev Padded (i : J) := Padding (Normal s g i) K (range (u i))

/-- Embedding of a seed into the padded piece. -/
def embed (i : J) (z : s.Z) : Padded s u g i := UnitSum.inl (norm s g i z)

/-- The embedding has closed image. -/
lemma closed_embed (i : J) : IsClosedEmbedding (embed s u g i) :=
  (UnitSum.isometry_inl (Y := DiscreteCore ↥((range (u i))ᶜ))
    (X := Normal s g i) fun x y ↦ BoundedMetric.dist_le_one x y).isClosedEmbedding.comp
    (norm s g i).isClosedEmbedding

/-- The inclusion of the full core in a padded piece. -/
def port (i : J) : DiscreteCore K → Padded s u g i :=
  Padding.port _ (used s u g i)

/-- The core has the unit metric in every padded piece. -/
lemma isometry (i : J) : Isometry (port s u g i) := by
  refine Padding.isometry_port _ _ fun k l h ↦ ?_
  apply normalized_dist_eq_one
  apply separator_dist
  exact fun he ↦ h (Subtype.ext (k.property.choose_spec.symm.trans
    ((congrArg (u i) he).trans l.property.choose_spec)))

lemma embed_port (i : J) (hi : Injective (u i)) (d : s.D) :
    embed s u g i (s.port d) = port s u g i ⟨u i d⟩ := by
  rw [port, Padding.port_mem _ _ _ (mem_range_self d)]
  simp only [used, embed]
  congr 3
  exact (hi (mem_range_self (f := u i) d).choose_spec).symm

lemma embed_core (i : J) (z : s.Z) (k : K)
    (he : embed s u g i z = port s u g i ⟨k⟩) : z ∈ range s.port := by
  unfold port at he
  by_cases h : k ∈ range (u i)
  · rw [Padding.port_mem _ _ _ h] at he
    exact ⟨h.choose, ((closed_embed s u g i).injective he).symm⟩
  rw [Padding.port_notMem _ _ _ h] at he
  cases he

lemma embed_far (i : J) (z : s.Z) {k : K} (h : k ∉ range (u i)) :
    dist (embed s u g i z) (port s u g i ⟨k⟩) = 1 := by
  rw [port, Padding.port_notMem _ _ _ h]
  exact UnitSum.dist_inl_inr _ _

lemma cases (i : J) (p : Padded s u g i) :
    (∃ z, embed s u g i z = p) ∨ ∃ k, port s u g i ⟨k⟩ = p := by
  rcases p with ⟨x | ⟨⟨k, hk⟩⟩⟩
  · exact .inl ⟨(norm s g i).symm x, congrArg UnitSum.inl ((norm s g i).apply_symm_apply x)⟩
  · exact .inr ⟨k, Padding.port_notMem _ _ _ hk⟩

/-- Extension to the missing core points. -/
def lift (c : K → BoundedMetric M) (i : J) : Padded s u g i → BoundedMetric M :=
  Padding.map _ (g i ∘ (norm s g i).symm) c

lemma lipschitz (c : K → BoundedMetric M) (i : J) : LipschitzWith 1 (lift s u g c i) :=
  Padding.lipschitz_map _ _ _ (lipschitz_normalized_map _ _
    (fun _ _ ↦ BoundedMetric.dist_le_one _ _)) BoundedMetric.dist_le_one

lemma lift_port (c : K → BoundedMetric M)
    (hc : ∀ i d, g i (s.port d) = c (u i d)) (i : J) (k : DiscreteCore K) :
    lift s u g c i (port s u g i k) = c k.val := by
  refine Padding.map_port _ _ _ _ ?_ k
  intro l
  simp only [comp_apply, used, Homeomorph.symm_apply_apply, hc, l.property.choose_spec]

lemma lift_embed (c : K → BoundedMetric M) (i : J) (z : s.Z) :
    lift s u g c i (embed s u g i z) = g i z := by
  rw [lift, embed, Padding.map_inl, comp_apply, Homeomorph.symm_apply_apply]

end Patch

end

namespace Atlas

open MetricAmalgam

variable (s : Seed) {J K M : Type} (u : J → s.D → K)

/-- A continuous bounded-metric coordinate on each piece, compatible at
the core, extends continuously for a suitable complete gluing. -/
theorem exists_coordinate [Countable J] [Countable K] [Nonempty J] [Nonempty K]
    [MetricSpace M] (hu : ∀ i, Injective (u i)) (g : J → C(s.Z, BoundedMetric M))
    (c : K → BoundedMetric M) (hc : ∀ i d, g i (s.port d) = c (u i d)) :
    ∃ a : Atlas s u, ∃ G : a.X → BoundedMetric M, Continuous G ∧
      (∀ k, G (a.core k) = c k) ∧ ∀ i z, G (a.sheet i z) = g i z := by
  let e := Patch.port s u g
  have he := Patch.isometry s u g
  let X := Space e he
  let r : K → X := fun k ↦ MetricAmalgam.core e he ⟨k⟩
  let j : J → s.Z → X := fun i ↦ ofPiece e he i ∘ Patch.embed s u g i
  have hr : range r = range (MetricAmalgam.core e he) := by
    ext x
    exact ⟨by rintro ⟨k, rfl⟩; exact ⟨⟨k⟩, rfl⟩, by rintro ⟨⟨k⟩, rfl⟩; exact ⟨k, rfl⟩⟩
  have hj (i : J) : IsClosedEmbedding (j i) :=
    (isometry_ofPiece e he i).isClosedEmbedding.comp (Patch.closed_embed s u g i)
  have hbr (i : J) : range (j i) \ range r =
      range (ofPiece e he i) \ range (MetricAmalgam.core e he) := by
    rw [← hr]
    refine Subset.antisymm (sdiff_subset_sdiff_left (range_comp_subset_range _ _)) ?_
    rintro _ ⟨⟨p, rfl⟩, hn⟩
    refine ⟨?_, hn⟩
    rcases Patch.cases s u g i p with ⟨z, rfl⟩ | ⟨k, rfl⟩
    · exact ⟨z, rfl⟩
    exact (hn ⟨k, core_eq_ofPiece e he i _⟩).elim
  have hcov (x : X) (hx : x ∉ range r) : ∃ i z, j i z = x := by
    obtain ⟨i, p, rfl⟩ := exists_piece e he x
    have h : ofPiece e he i p ∈ range (j i) \ range r := by
      rw [hbr, ← hr]
      exact ⟨mem_range_self _, hx⟩
    exact ⟨i, h.1⟩
  have hse : SeparableSpace X := by
    apply isSeparable_univ_iff.mp
    refine ((countable_range r).isSeparable.union
      (.iUnion fun i ↦ isSeparable_range (hj i).continuous)).mono ?_
    intro x _
    by_cases h : x ∈ range r
    · exact .inl h
    obtain ⟨i, hi⟩ := hcov x h
    exact .inr (mem_iUnion.mpr ⟨i, hi⟩)
  have ho (i : J) (z : s.Z) (h : j i z ∈ range r) : z ∈ range s.port := by
    obtain ⟨k, hk⟩ := h
    exact Patch.embed_core s u g i z k
      ((isometry_ofPiece e he i).injective (hk.symm.trans (core_eq_ofPiece e he i ⟨k⟩)))
  let a : Atlas s u := {
    X := X
    core := r
    injective := fun _ _ h ↦ congrArg DiscreteCore.val ((isometry_core e he).injective h)
    closed := hr.symm ▸ isClosed_range_core e he
    sheet := j
    embedding := hj
    ports := fun i d ↦ (congrArg (ofPiece e he i) (Patch.embed_port s u g i (hu i) d)).trans
      (core_eq_ofPiece e he i _).symm
    only := ho
    cover := hcov
    separate := by
      intro i l z w h hn
      by_contra hne
      apply hn
      apply ho i z
      rw [hr]
      exact ofPiece_eq_of_ne_mem_core e he hne h
    bulk := fun i ↦ (hbr i).symm ▸ isOpen_bulk e he i
    star := by
      intro k
      refine ⟨Metric.ball (r k) 1, Metric.isOpen_ball, Metric.mem_ball_self one_pos, ?_, ?_⟩
      · intro l hl
        by_contra hne
        have h : dist (r l) (r k) = 1 := ((isometry_core e he).dist_eq ⟨l⟩ ⟨k⟩).trans
          (DiscreteCore.dist_eq_one fun he ↦ hne (congrArg DiscreteCore.val he))
        exact (Metric.mem_ball.mp hl).ne h
      · intro i z hz
        by_contra hn
        have h : dist (j i z) (r k) = 1 := by
          change dist (ofPiece e he i _) (MetricAmalgam.core e he ⟨k⟩) = 1
          rw [core_eq_ofPiece e he i, (isometry_ofPiece e he i).dist_eq]
          exact Patch.embed_far s u g i z hn
        exact (Metric.mem_ball.mp hz).ne h }
  let v := Patch.lift s u g c
  have hv := Patch.lipschitz s u g c
  have hva := Patch.lift_port s u g c hc
  refine ⟨a, MetricAmalgam.map e he v (c ∘ DiscreteCore.val) hv hva,
    (lipschitz_map _ _ _ _ _ _).continuous,
    fun k ↦ map_core e he v (c ∘ DiscreteCore.val) hv hva ⟨k⟩, ?_⟩
  exact fun i z ↦ Patch.lift_embed s u g c i z

variable {Y : Type} [TopologicalSpace Y]

open Classical in
private theorem bump (l : s.Z → Y) (hl : Continuous l) (y : Y)
    (U : Set Y) (hy : y ∈ U) (hu : IsOpen U) :
    ∃ f : C(s.Z, ℝ), (∀ d, f (s.port d) = if l (s.port d) = y then 1 else 0) ∧
      ∀ x, f x ≠ 0 → l x ∈ U := by
  let P := range s.port
  let T := P ∩ l ⁻¹' {y}
  let S := (P \ T) ∪ (l ⁻¹' U)ᶜ
  have ht : IsClosed T := isClosed_of_subset_discrete_closed inter_subset_left s.discrete s.closed
  have hs : IsClosed S :=
    (isClosed_of_subset_discrete_closed sdiff_subset s.discrete s.closed).union
      (hu.preimage hl).isClosed_compl
  have hd : Disjoint S T := by
    rw [disjoint_left]
    rintro z (⟨-, hn⟩ | hn) hz
    · exact hn hz
    exact hn (show l z ∈ U from (show l z = y from hz.2).symm ▸ hy)
  obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed hs ht hd
  refine ⟨f, fun d ↦ ?_, fun x h ↦ by_contra fun hn ↦ h (h0 (.inr hn))⟩
  split
  · exact h1 ⟨mem_range_self d, ‹_›⟩
  · exact h0 (.inl ⟨mem_range_self d, fun h ↦ ‹l (s.port d) ≠ y› h.2⟩)

/-- The complete countable gluing may be chosen so that labels vary continuously
across the core. The carrier only needs a countable underlying set and countable
local bases. -/
theorem exists_labelled [Countable J] [Countable K] [Nonempty J] [Nonempty K]
    [Countable Y] [FirstCountableTopology Y] (hu : ∀ i, Injective (u i))
    (l : J → s.Z → Y) (hl : ∀ i, Continuous (l i))
    (b : K → Y) (hb : ∀ i d, l i (s.port d) = b (u i d)) :
    ∃ a : Atlas s u, ∃ L : a.X → Y, Continuous L ∧
      (∀ k, L (a.core k) = b k) ∧ ∀ i z, L (a.sheet i z) = l i z := by
  classical
  choose U hU hB using fun y : Y ↦ (nhds_basis_opens y).exists_antitone_subbasis
  choose f hf hf' using fun i (p : Y × ℕ) ↦ bump s (l i) (hl i) p.1
    (U p.1 p.2) (hU p.1 p.2).1 (hU p.1 p.2).2
  let : MetricSpace (Y × ℕ → ℝ) := metrizableSpaceMetric _
  let g : J → C(s.Z, BoundedMetric (Y × ℕ → ℝ)) := fun i ↦
    ⟨fun x ↦ ⟨fun p ↦ f i p x⟩, BoundedMetric.homeomorph.symm.continuous.comp
      (continuous_pi fun p ↦ (f i p).continuous)⟩
  let c : K → BoundedMetric (Y × ℕ → ℝ) :=
    fun k ↦ ⟨fun p ↦ if b k = p.1 then 1 else 0⟩
  have hc (i d) : g i (s.port d) = c (u i d) := by
    apply BoundedMetric.homeomorph.injective
    funext p
    change f i p (s.port d) = if b (u i d) = p.1 then 1 else 0
    rw [hf, hb]
  obtain ⟨a, G, hG, hGc, hGs⟩ := exists_coordinate s u hu g c hc
  let L := a.fill b l
  have hL := a.fill_sheet b l hb
  refine ⟨a, L, continuous_iff_continuousAt.mpr ?_, a.fill_core b l, hL⟩
  intro x
  rcases a.cases x with ⟨k, rfl⟩ | ⟨i, z, hz, rfl⟩
  · rw [ContinuousAt, show L (a.core k) = b k from a.fill_core b l k,
      (hB (b k)).tendsto_right_iff]
    intro n _
    let p := (b k, n)
    have h : Continuous (fun x ↦ (G x).val p) :=
      (continuous_apply p).comp (BoundedMetric.homeomorph.continuous.comp hG)
    have h0 : (G (a.core k)).val p ≠ 0 := by simp [hGc, c, p]
    filter_upwards [h.continuousAt.eventually (eventually_ne_nhds h0)] with x hx
    rcases a.cases x with ⟨r, rfl⟩ | ⟨i, z, -, rfl⟩
    · change (G (a.core r)).val p ≠ 0 at hx
      have he : b r = b k := by simpa [hGc, c, p] using hx
      rw [show L (a.core r) = b r from a.fill_core b l r, he]
      exact (hU (b k) n).1
    · change (G (a.sheet i z)).val p ≠ 0 at hx
      rw [hGs] at hx
      rw [show L (a.sheet i z) = l i z from hL i z]
      exact hf' i p z hx
  · apply a.continuousAt_off i hz
    rw [show L ∘ a.sheet i = l i from funext (hL i)]
    exact (hl i).continuousAt

end Atlas

end TopologyByExample.ConnectedGluing
