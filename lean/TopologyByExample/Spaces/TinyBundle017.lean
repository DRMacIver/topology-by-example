/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HewittCondensedCorkscrew
public import TopologyByExample.Spaces.LiphamLocallyConnectedWitnesses
public import TopologyByExample.Spaces.TinyBundle016
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.TinyBundle018
public import TopologyByExample.Theorems.TinyBundle050

/-!
# `TopologyByExample.Spaces.TinyBundle017`

Antichain bundle of 7 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.HewittNeighbourhoods
section _Consolidated_001

/-!
# Neighbourhoods in Hewitt's condensed corkscrew

Starting with a set of ordinary points, add a specified neighbourhood of
each end attached to a point already reached. This describes both open
neighbourhoods and closed neighbourhoods of controlled size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.HewittCondensedCorkscrew

/-- One of the two ends before attachment. -/
def tip : Bool → TychonoffCorkscrew.Space
  | false => .neg | true => .pos

/-- The ordinary point to which the indicated end is attached. -/
noncomputable def anchor (i : OmegaOne) (b : Bool) := copy i (tip b)

/-- Ordinary points reached by starting with a seed in each copy and
successively adding the indicated parts of every attached corkscrew. -/
inductive Reached (S : OmegaOne → Set TychonoffCorkscrew.Space)
    (T : OmegaOne → Bool → Set TychonoffCorkscrew.Space) : Space → Prop
  | seed (x : Space) (hx : ordinary x ∈ S x.index) : Reached S T x
  | child (x : Space) (b : Bool) (hp : Reached S T (anchor x.index b))
      (ht : ordinary x ∈ T x.index b) : Reached S T x

/-- The set of points reached after finitely many steps of the construction. -/
def grow (S : OmegaOne → Set TychonoffCorkscrew.Space)
    (T : OmegaOne → Bool → Set TychonoffCorkscrew.Space) : Set Space := {x | Reached S T x}

variable {S S' : OmegaOne → Set TychonoffCorkscrew.Space}
variable {T T' : OmegaOne → Bool → Set TychonoffCorkscrew.Space}

/-- A set containing the seeds and closed under the attachment steps contains
all points reached. -/
theorem grow_subset {U : Set Space} (hs : ∀ x, ordinary x ∈ S x.index → x ∈ U)
    (ht : ∀ x b, anchor x.index b ∈ U → ordinary x ∈ T x.index b → x ∈ U) :
    grow S T ⊆ U := by
  intro x hx
  change Reached S T x at hx
  induction hx with
  | seed x h => exact hs x h
  | child x b _ h ih => exact ht x b ih h

/-- Increasing the seeds or available attachment neighbourhoods increases the result. -/
theorem grow_mono (hs : ∀ i, S i ⊆ S' i) (ht : ∀ i b, T i b ⊆ T' i b) :
    grow S T ⊆ grow S' T' :=
  grow_subset (fun x h ↦ .seed x (hs _ h)) (fun x b h h' ↦ .child x b h (ht _ _ h'))

/-- In a single corkscrew only its seed and the two parts attached at its own
ends can contribute to the result. -/
theorem preimage_grow (hs : ∀ i b, tip b ∉ S i)
    (ht : ∀ i b c, tip c ∈ T i b ↔ c = b) (i : OmegaOne) :
    copy i ⁻¹' grow S T = S i ∪ ⋃ b, ⋃ (_ : anchor i b ∈ grow S T), T i b := by
  have htip (b : Bool) : tip b ∈ copy i ⁻¹' grow S T ↔
      tip b ∈ S i ∪ ⋃ c, ⋃ (_ : anchor i c ∈ grow S T), T i c := by
    constructor
    · intro h
      exact Or.inr (mem_iUnion₂.mpr ⟨b, h, (ht i b b).mpr rfl⟩)
    · rintro (h | h)
      · exact (hs i b h).elim
      · obtain ⟨c, hc, hbc⟩ := mem_iUnion₂.mp h
        exact (ht i c b).mp hbc ▸ hc
  ext t
  cases t with
  | neg => exact htip false
  | pos => exact htip true
  | point k y =>
    constructor
    · intro hx
      cases (show Reached S T ⟨i,k,y⟩ from hx) with
      | seed _ h => exact Or.inl h
      | child _ b h ht => exact Or.inr (mem_iUnion₂.mpr ⟨b, h, ht⟩)
    · rintro (h | h)
      · exact Reached.seed _ h
      · obtain ⟨b, hb, ht⟩ := mem_iUnion₂.mp h
        exact Reached.child _ b hb ht

/-- Open seeds and open end neighbourhoods produce an open set. -/
theorem isOpen_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (ho : ∀ i, IsOpen (S i)) (hTo : ∀ i b, IsOpen (T i b)) : IsOpen (grow S T) := by
  apply isOpen_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (ho i).union (isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hTo i b)

/-- Closed seeds and closed end neighbourhoods give a closed set, since
each individual corkscrew has only two ends. -/
theorem isClosed_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (hc : ∀ i, IsClosed (S i)) (hTc : ∀ i b, IsClosed (T i b)) : IsClosed (grow S T) := by
  apply isClosed_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (hc i).union (isClosed_iUnion_of_finite fun b ↦
    isClosed_iUnion_of_finite fun _ ↦ hTc i b)

private theorem tip_injective : Function.Injective tip := by
  rintro (_ | _) (_ | _) h <;> first | rfl | cases h

/-- Each open neighbourhood of a point contains a closed neighbourhood obtained
by successively shrinking seeds and the two end neighbourhoods on every copy. -/
instance regularSpace : RegularSpace Space := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨U, hUW, hu, hx⟩ := mem_nhds_iff.mp hW
  let P := copy x.index ⁻¹' U \ {tip false, tip true}
  have hP : IsOpen P := ((isOpen_iff.mp hu) _).sdiff
    (show ({tip false, tip true} : Set _).Finite by simp).isClosed
  have hxP : ordinary x ∈ P := ⟨hx, by simp [ordinary, tip]⟩
  obtain ⟨V, ⟨hxV, hv⟩, hVP⟩ := (hasBasis_opens_closure _).mem_iff.mp (hP.mem_nhds hxP)
  let S (i : OmegaOne) := if i = x.index then V else ∅
  let C (i : OmegaOne) := closure (S i)
  have hs i : IsOpen (S i) := by dsimp [S]; split <;> simp [hv]
  have hC i : C i ⊆ copy i ⁻¹' U \ {tip false, tip true} := by
    by_cases hi : i = x.index
    · subst i; simpa [C, S] using hVP
    · simp [C, S, hi]
  let bound (i : OmegaOne) (b : Bool) := {tip (!b)}ᶜ ∩
    (if anchor i b ∈ U then copy i ⁻¹' U else univ)
  have hbound i b : bound i b ∈ 𝓝 (tip b) := by
    have hd : tip b ≠ tip (!b) := fun h ↦ by cases b <;> cases tip_injective h
    refine inter_mem (isOpen_compl_singleton.mem_nhds hd) ?_
    by_cases hb : anchor i b ∈ U
    · simpa [hb] using ((isOpen_iff.mp hu) i).mem_nhds hb
    · simp [hb]
  choose T hT hTb using fun i b ↦ (hasBasis_opens_closure _).mem_iff.mp (hbound i b)
  have htc (i : OmegaOne) (b c : Bool) : tip c ∈ closure (T i b) ↔ c = b := by
    constructor
    · intro h
      have hne := (hTb i b h).1
      cases b <;> cases c <;> first | rfl | exact (hne rfl).elim
    · rintro rfl
      exact subset_closure (hT i c).1
  have hto i b c : tip c ∈ T i b ↔ c = b :=
    ⟨fun h ↦ (htc i b c).mp (subset_closure h), fun h ↦ h ▸ (hT i b).1⟩
  have htip i b : tip b ∉ C i := fun h ↦ (hC i h).2 (by cases b <;> simp)
  have hcl : IsClosed (grow C (fun i b ↦ closure (T i b))) :=
    isClosed_grow htip htc (fun _ ↦ isClosed_closure) (fun _ _ ↦ isClosed_closure)
  have hop : IsOpen (grow S T) :=
    isOpen_grow (fun i b h ↦ htip i b (subset_closure h)) hto hs (fun i b ↦ (hT i b).2)
  have hxin : x ∈ grow S T := Reached.seed _ (by simpa [S] using hxV)
  refine ⟨_, mem_of_superset (hop.mem_nhds hxin)
    (grow_mono (fun _ ↦ subset_closure) (fun _ _ ↦ subset_closure)), hcl, ?_⟩
  apply Subset.trans _ hUW
  apply grow_subset (fun y h ↦ (hC y.index h).1)
  intro y b hb hy
  simpa only [hb, ↓reduceIte, mem_preimage, copy_ordinary] using (hTb y.index b hy).2

end TopologyByExample.HewittCondensedCorkscrew
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HewittBands
section _Consolidated_002

/-!
# The closed plank bands of Hewitt's condensed corkscrew

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The topological disjoint sum of countably metacompact spaces is countably metacompact. -/
theorem countablyMetacompactSpace_sigma {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] (h : ∀ i, CountablyMetacompactSpace (Y i)) :
    CountablyMetacompactSpace (Σ i, Y i) := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  have hcover (i : ι) : ⋃₀ ((preimage (Sigma.mk i)) '' U) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (Sigma.mk i x) : Sigma.mk i x ∈ ⋃₀ U)
    exact mem_sUnion_of_mem hxu (mem_image_of_mem (preimage (Sigma.mk i)) hu)
  choose V ho hVc hf hr using fun i ↦ (h i).pointFinite_refinement
    (preimage (Sigma.mk i) '' U) (hUc.image _) (by
      rintro _ ⟨u, hu, rfl⟩; exact (hUo _ hu).preimage continuous_sigmaMk) (hcover i)
  let W (v : Σ i, V i) : Set (Σ i, Y i) := Sigma.mk v.1 '' v.2.val
  refine ⟨range W, forall_mem_range.mpr (fun ⟨i,v⟩ ↦ isOpenMap_sigmaMk _ (ho i v v.property)),
    ?_, ?_, ?_⟩
  · apply eq_univ_of_forall
    rintro ⟨i, x⟩
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hVc i ▸ mem_univ x : x ∈ ⋃₀ V i)
    exact mem_sUnion_of_mem (mem_image_of_mem (Sigma.mk i) hx)
      (mem_range_self (f := W) ⟨i, v, hv⟩)
  · rintro ⟨i,x⟩
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hf i x).image (fun v ↦ W ⟨i,v⟩)).subset
    rintro _ ⟨⟨_, ⟨k, v⟩, rfl⟩, ⟨w, hw, he⟩, rfl⟩
    cases he
    exact ⟨v, hw, rfl⟩
  · rintro _ ⟨⟨i, v⟩, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hr i v v.property
    exact ⟨u, hu, image_subset_iff.mpr hsub⟩

namespace HewittCondensedCorkscrew
open DoubleJones
open TychonoffCorkscrew (gluing)

/-- The disjoint union of one fixed quadrant from each original corkscrew. -/
noncomputable def bandMap (n : ℤ) (x : Σ _ : OmegaOne, DeletedTychonoffPlank) : Space :=
  copy x.1 (gluing.chart n x.2)

/-- Each band has exactly the topology of the disjoint sum of its quadrants. -/
theorem closedEmbedding_bandMap (n : ℤ) : IsClosedEmbedding (bandMap n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_sigma fun i ↦ (closedEmbedding_chart i n).continuous)
  · rintro ⟨i, y⟩ ⟨j, z⟩ h
    exact Sigma.ext (congrArg Space.index h) (heq_of_eq (congrArg Space.coord h))
  · intro C hC
    apply isClosed_iff.mpr
    intro i
    let B := gluing.chart n '' ((@Sigma.mk OmegaOne (fun _ ↦ DeletedTychonoffPlank) i) ⁻¹' C)
    let F := copy i ⁻¹' (bandMap n '' C)
    have hb : IsClosed B := (gluing.closedEmbedding_chart n).isClosedMap _
      (hC.preimage continuous_sigmaMk)
    have hbf : B ⊆ F := by
      rintro _ ⟨y, hy, rfl⟩
      exact ⟨⟨i,y⟩, hy, rfl⟩
    have hf : (F \ B).Finite := by
      apply (show ({DoubleJones.Space.neg, .pos} : Set TychonoffCorkscrew.Space).Finite by
        simp).subset
      rintro (_ | _ | ⟨k, y⟩) hx
      · simp
      · simp
      · obtain ⟨⟨j,z⟩, hz, he⟩ := hx.1
        change Space.mk j (gluing.slot n z) z = Space.mk i k y at he
        cases he
        exact (hx.2 ⟨_, hz, rfl⟩).elim
    change IsClosed F
    simpa only [union_sdiff_cancel hbf] using hb.union hf.isClosed

/-- The integer bands cover all ordinary points. -/
theorem iUnion_band : ⋃ n, range (bandMap n) = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨t, ht⟩ := gluing.surjective_quotient (ordinary x)
  cases t with
  | neg => contradiction
  | pos => contradiction
  | layer n y => exact mem_iUnion.mpr ⟨n, ⟨x.index,y⟩, congrArg (copy x.index) ht⟩

/-- Each band misses an entire further quadrant in any nonempty open set. -/
theorem nowhereDense_band (n : ℤ) : IsNowhereDense (range (bandMap n)) := by
  rw [IsNowhereDense, (closedEmbedding_bandMap n).isClosed_range.closure_eq]
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  let i := pairs.symm (x,x)
  have hpos : copy i .pos ∈ interior (range (bandMap n)) := by simpa [i, copy] using hx
  obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp (isOpen_interior.preimage (continuous_copy i))).2.2 hpos
  let m := max N (n+2)
  let y := DeletedTychonoffPlank.mkCoe ⊥ (0 : ℕ)
  obtain ⟨⟨j,z⟩, he⟩ := interior_subset (hN m (le_max_left ..) y)
  have hcoord := congrArg Space.coord he
  change z = y at hcoord
  subst z
  have hs := gluing.nearby (congrArg Space.level he)
  have := le_max_right N (n+2)
  omega

/-- The condensed corkscrew is a countable union of nowhere dense sets. -/
theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  rw [← iUnion_band]
  exact isMeagre_iUnion fun n ↦ (nowhereDense_band n).isMeagre

/-- Each band is a disjoint sum of countably metacompact planks. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let e := Equiv.intEquivNat.symm
  refine countablyMetacompactSpace_of_countable_closed_cover (fun k ↦ range (bandMap (e k)))
    (fun k ↦ (closedEmbedding_bandMap _).isClosed_range) ?_ (fun k ↦ ?_)
  · exact (e.surjective.iUnion_comp (g := fun n ↦ range (bandMap n))).trans iUnion_band
  · exact (Homeomorph.countablyMetacompactSpace_iff
      (closedEmbedding_bandMap _).isEmbedding.toHomeomorph).mp
        (countablyMetacompactSpace_sigma fun _ ↦ DeletedTychonoffPlank.countablyMetacompactSpace)

end HewittCondensedCorkscrew
end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.NovakScattered
section _Consolidated_003

/-!
# Novak's space is not scattered

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.NovakSpace
open NovakAccumulation

/-- Every basic neighbourhood of a selected point contains another selected point. -/
theorem selected_basic_neighbour {p : Ultrafilter ℕ} (hp : p ∈ selected)
    {A : Set ℕ} (hA : A ∈ p) : ∃ q ∈ selected, A ∈ q ∧ q ≠ p := by
  classical
  have hAI : A.Infinite := by
    intro hfin
    obtain ⟨n, _, hn⟩ := Ultrafilter.eq_pure_of_finite_mem hfin hA
    exact disjoint_left.mp selected_disjoint_principals hp ⟨n, hn.symm⟩
  let e := hAI.natEmbedding
  let E : Set ℕ := range (fun n ↦ (e (2 * n)).val)
  let O : Set ℕ := range (fun n ↦ (e (2 * n + 1)).val)
  have hi (k : ℕ) : Function.Injective (fun n ↦ (e (2 * n + k)).val) := by
    intro m n he
    have := e.injective (Subtype.ext he)
    omega
  have hEO : Disjoint E O := by
    apply disjoint_left.mpr
    rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
    have := e.injective (Subtype.ext hn)
    omega
  obtain ⟨T, hTA, hTI, hTp⟩ : ∃ T : Set ℕ, T ⊆ A ∧ T.Infinite ∧ T ∉ p := by
    by_cases hE : E ∈ p
    · refine ⟨O, ?_, infinite_range_of_injective (hi 1), ?_⟩
      · rintro _ ⟨n, rfl⟩; exact (e _).property
      · intro hO
        have he := Ultrafilter.nonempty_of_mem (inter_mem hE hO)
        exact he.ne_empty hEO.inter_eq
    · refine ⟨E, ?_, ?_, hE⟩
      · rintro _ ⟨n, rfl⟩; exact (e _).property
      · simpa only [Nat.add_zero] using infinite_range_of_injective (hi 0)
  let B : Set (Ultrafilter ℕ) := (pure : ℕ → Ultrafilter ℕ) '' T
  have hBI : B.Infinite := hTI.image Ultrafilter.pure_injective.injOn
  obtain ⟨q, hq, hqc, -⟩ := meets_accumulation ⟨B, (to_countable T).image _, hBI⟩
  have hBT : B ⊆ {u : Ultrafilter ℕ | T ∈ u} := by
    rintro _ ⟨n, hn, rfl⟩
    exact hn
  have hTq : T ∈ q := closure_minimal hBT (ultrafilter_isClosed_basic T) hqc
  exact ⟨q, hq, mem_of_superset hTq hTA, fun he ↦ hTp (he ▸ hTq)⟩

/-- The selected nonprincipal points have no isolated points in their subspace. -/
theorem preperfect_selected : Preperfect selected := by
  apply preperfect_iff_nhds.mpr
  intro p hp U hU
  obtain ⟨_, ⟨A, rfl⟩, hA, hAU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hU
  obtain ⟨q, hq, hAq, hqp⟩ := selected_basic_neighbour hp hA
  exact ⟨q, ⟨hAU hAq, hq⟩, hqp⟩

/-- Novak's space is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Carrier := by
  intro h
  let := h
  obtain ⟨p, hp, -⟩ := meets_accumulation ⟨principals, principals_countable, principals_infinite⟩
  have hs : selected ⊆ range (Subtype.val : Carrier → Ultrafilter ℕ) := by
    intro q hq
    exact ⟨⟨q, Or.inr hq⟩, rfl⟩
  obtain ⟨q, hq, U, hU, hUs⟩ :=
    ScatteredSpace.exists_isolated_of_isEmbedding IsEmbedding.subtypeVal hs ⟨p, hp⟩
  obtain ⟨r, hr, hrq⟩ := preperfect_iff_nhds.mp preperfect_selected q hq U hU
  exact hrq (hUs hr)

end TopologyByExample.NovakSpace
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.NovakProducts
section _Consolidated_004

/-!
# The non-pseudocompact square of Novák's space

The restricted involution graph is an infinite closed set of isolated points.
Thus the square admits an unbounded continuous real-valued function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.NovakSpace
open NovakAccumulation NovakInvolution

/-- The restricted involution graph is infinite. -/
theorem infinite_graph : graph.Infinite := by
  intro h
  exact principals_infinite (image_graph ▸ h.image (fun z ↦ z.1.val))

/-- Every point of the restricted involution graph is isolated in the square. -/
theorem isOpen_singleton_of_mem_graph {z : Carrier × Carrier} (hz : z ∈ graph) :
    IsOpen ({z} : Set (Carrier × Carrier)) := by
  have hx : z.1.val ∈ principals := image_graph ▸ mem_image_of_mem _ hz
  obtain ⟨n, hn⟩ := hx
  have hfst : z.1 = nat n := Subtype.ext hn.symm
  have hsnd : z.2 = nat (swap n) := by
    apply Subtype.ext
    change z.2.val = pure (swap n)
    change extension z.1.val = z.2.val at hz
    rw [← hn, extension_pure] at hz
    exact hz.symm
  have hz' : z = (nat n, nat (swap n)) := Prod.ext hfst hsnd
  rw [hz', ← singleton_prod_singleton]
  exact (isOpen_singleton_nat n).prod (isOpen_singleton_nat (swap n))

/-- Novák's square is not pseudocompact. -/
theorem not_pseudocompactSpace_square : ¬PseudocompactSpace (Carrier × Carrier) :=
  not_pseudocompactSpace_of_isClosed_of_isOpen_singleton infinite_graph isClosed_graph
    (fun _ hz ↦ isOpen_singleton_of_mem_graph hz)

end TopologyByExample.NovakSpace
end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.SeparableLevelsTails
section _Consolidated_005

/-!
# Connected tails of the space of partial binary rows

Opposite sides of a separation give incompatible finite assignments. At the largest
conflicting level a boundary point agrees with both assignments on higher levels.
Its neighbourhood on its own side has no conflicts at this or any higher level with
the opposite assignment, giving a strict descent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.SeparableLevels

/-- All the points from one level onwards. -/
def tail (l : Level) := {x : Point | l ≤ level x}

private theorem largest_conflict {l : Level} {U V : Set Point}
    (hd : ¬ (tail l ∩ (U ∩ V)).Nonempty)
    {F G : Set Coord} {p q : Coord → Bool} (hf : F.Finite) (hg : G.Finite)
    (hu : box F p ⊆ U) (hv : box G q ⊆ V) {x y : Point}
    (hx : x ∈ tail l) (hx' : x ∈ box F p) (hy : y ∈ tail l) (hy' : y ∈ box G q) :
    ∃ k : Level, l ≤ k ∧ (∃ i ∈ F ∩ G, p i ≠ q i ∧ k = i.1) ∧
      ∀ i ∈ F ∩ G, p i ≠ q i → i.1 ≤ k := by
  classical
  let H := {i ∈ F ∩ G | p i ≠ q i}
  have hh : H.Nonempty := by
    by_contra hn
    let r : Coord → Bool := fun i ↦ if i ∈ F then p i else q i
    have hr (i) (hi : i ∈ G) : r i = q i := by
      by_cases h : i ∈ F
      · exact (ite_eq_left h).trans (of_not_not fun he ↦ hn ⟨i, ⟨h, hi⟩, he⟩)
      exact ite_eq_right h
    have hz : ∀ i ∈ F ∪ G, i.1 < l → r i = false := by
      intro i hi he
      rcases hi with h | h
      · exact (ite_eq_left h).trans ((hx' i h).2.symm.trans (bit_below (he.trans_le hx)))
      exact (hr i h).trans ((hy' i h).2.symm.trans (bit_below (he.trans_le hy)))
    obtain ⟨n, hn⟩ := base_fill l (hf.union hg) hz
    exact hd ⟨base l n, le_refl l, hu (fun i hi ↦
      ⟨(hn i (.inl hi)).1, (hn i (.inl hi)).2.trans (ite_eq_left hi)⟩), hv (fun i hi ↦
      ⟨(hn i (.inr hi)).1, (hn i (.inr hi)).2.trans (hr i hi)⟩)⟩
  obtain ⟨i, ⟨hi, he⟩, hmax⟩ := Set.exists_max_image H Prod.fst
    (hf.subset fun _ h ↦ h.1.1) hh
  refine ⟨i.1, ?_, ⟨i, hi, he, rfl⟩, fun j hj hne ↦ hmax j ⟨hj, hne⟩⟩
  by_contra! hh
  exact he (((hx' i hi.1).2.symm.trans (bit_below (hh.trans_le hx))).trans
    ((hy' i hi.2).2.symm.trans (bit_below (hh.trans_le hy))).symm)

private theorem no_separation {l : Level} {U V : Set Point} (ho : IsOpen U) (ho' : IsOpen V)
    (hc : tail l ⊆ U ∪ V) (hd : ¬ (tail l ∩ (U ∩ V)).Nonempty)
    (k : Level) (hl : l ≤ k) {F G : Set Coord} {p q : Coord → Bool} (hf : F.Finite)
    (hg : G.Finite) (hu : box F p ⊆ U) (hv : box G q ⊆ V) {x y : Point}
    (hx : x ∈ tail l) (hx' : x ∈ box F p) (hy : y ∈ tail l) (hy' : y ∈ box G q)
    (hb : ∀ i ∈ F ∩ G, p i ≠ q i → i.1 ≤ k) : False := by
  classical
  induction k using WellFoundedLT.induction generalizing F G p q x y with
  | ind k ih =>
    let r : Coord → Bool := fun i ↦ if i ∈ F then p i else q i
    obtain ⟨z, he, hz⟩ := edge_fill k ((hf.union hg).sep fun i ↦ k < i.1) r
      (fun _ h ↦ h.2)
    have hzt : z ∈ tail l := hl.trans_eq he.1.symm
    rcases hc hzt with h | h
    · obtain ⟨D, hD, d, hzd, hdU⟩ := box_inside ho h
      obtain ⟨b, hbl, ⟨i, ⟨hi, hi'⟩, hne, rfl⟩, hmax⟩ :=
        largest_conflict hd hD hg hdU hv hzt hzd hy hy'
      refine ih i.1 ?_ hbl hD hg hdU hv hzt hzd hy hy' hmax
      rcases lt_trichotomy i.1 k with hlt | heq | hgt
      · exact hlt
      · exact ((hzd i hi).1 (heq.symm ▸ he)).elim
      apply (hne _).elim
      refine (hzd i hi).2.symm.trans ((hz i ⟨.inr hi', hgt⟩).2.trans ?_)
      by_cases hif : i ∈ F
      · exact (ite_eq_left hif).trans (of_not_not fun hh ↦ hgt.not_ge (hb i ⟨hif, hi'⟩ hh))
      exact ite_eq_right hif
    · obtain ⟨D, hD, d, hzd, hdV⟩ := box_inside ho' h
      obtain ⟨b, hbl, ⟨i, ⟨hi, hi'⟩, hne, rfl⟩, hmax⟩ :=
        largest_conflict hd hf hD hu hdV hx hx' hzt hzd
      refine ih i.1 ?_ hbl hf hD hu hdV hx hx' hzt hzd hmax
      rcases lt_trichotomy i.1 k with hlt | heq | hgt
      · exact hlt
      · exact ((hzd i hi').1 (heq.symm ▸ he)).elim
      exact (hne (((hzd i hi').2.symm.trans
        ((hz i ⟨.inl hi, hgt⟩).2.trans (ite_eq_left hi))).symm)).elim

/-- Every tail is connected, as witnessed by a descent on the largest conflict. -/
theorem tail_preconnected (l : Level) : IsPreconnected (tail l) := by
  rintro U V ho ho' hc ⟨x, hx, hu⟩ ⟨y, hy, hv⟩
  by_contra hd
  obtain ⟨F, hf, p, hx', hU⟩ := box_inside ho hu
  obtain ⟨G, hg, q, hy', hV⟩ := box_inside ho' hv
  obtain ⟨k, hl, -, hb⟩ := largest_conflict hd hf hg hU hV hx hx' hy hy'
  exact no_separation ho ho' hc hd k hl hf hg hU hV hx hx' hy hy' hb

/-- The first ordinary level is a countable dense subset. -/
theorem separableSpace : SeparableSpace Point := by
  refine ⟨range (base ⊥), countable_range _, dense_iff_inter_open.mpr ?_⟩
  rintro U hU ⟨x, hx⟩
  obtain ⟨F, hf, p, -, hsub⟩ := box_inside hU hx
  obtain ⟨n, hn⟩ := base_fill ⊥ (p := p) hf (fun _ _ h ↦ (not_lt_bot h).elim)
  exact ⟨_, hsub hn, mem_range_self n⟩

/-- Deleting countably many points cannot destroy every connected tail. -/
theorem no_dispersion : ¬HasCountableDispersionSet Point := by
  rintro ⟨D, hc, hd⟩
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable
    (hc.image fun x ↦ (ofLex (level x)).1)
  obtain ⟨b, hb⟩ := exists_gt a
  have hsub : tail (stage b 0) ⊆ Dᶜ := by
    intro x hx hD
    exact hb.not_ge (((Prod.Lex.le_iff'.mp hx).1).trans (ha (mem_image_of_mem _ hD)))
  have he := hd _ hsub (tail_preconnected _)
    (show base (stage b 0) 0 ∈ tail _ from le_refl (stage b 0))
    (show base (stage b 0) 1 ∈ tail _ from le_refl (stage b 0))
  exact zero_ne_one (congrArg (fun x ↦ x.key.2) he)

end TopologyByExample.SeparableLevels
end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.SequentialBridgeTree
section _Consolidated_006

/-!
# A sequential tree without a countable dispersion set

Each vertex has children indexed by the defective points of a binary cube.
A sequence of children converging in the cube to the centre must converge
to the parent. If it converges to a principal mark it must converge to the
corresponding global apex. Clopen labels on the children extend over the
whole cube, so nonempty clopen sets contain almost all apexes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample

/-- The tree of sequential attachments to the common apex set. -/
inductive SequentialBridgeTree where
  /-- A principal mark shared by every generation. -/
  | apex (i : I)
  /-- Ordinary point in the cube attached at a vertex. -/
  | child (w : SequentialBridgeTree) (z : {x : Cube // Bad x})

namespace SequentialBridgeTree

instance : Nontrivial SequentialBridgeTree := by
  obtain ⟨i, -⟩ := ultra.nonempty_of_mem univ_mem
  exact ⟨apex i, child (apex i) ⟨shift i centre, shift_bad _ _⟩, by simp⟩

/-- The apexes are distinct. -/
theorem apex_injective : Function.Injective apex := fun _ _ he ↦ by cases he; rfl

/-- The image of a point of the cube attached at a given vertex.
Only the centre, principal marks and defective points are used. -/
def point (w : SequentialBridgeTree) (x : Cube) : SequentialBridgeTree := by
  classical
  exact if hx : Bad x then child w ⟨x, hx⟩
    else if h : ∃ i, mark i = x then apex h.choose else w

/-- The centre is the attaching vertex. -/
@[simp] theorem point_centre (w : SequentialBridgeTree) : point w centre = w := by
  simp [point, not_bad_centre, mark_ne_centre]

/-- Each mark maps to its global apex. -/
@[simp] theorem point_mark (w : SequentialBridgeTree) (i : I) : point w (mark i) = apex i := by
  have h : ∃ j, mark j = mark i := ⟨i, rfl⟩
  simp only [point, dite_eq_right (not_bad_mark i), dite_eq_left h]
  exact congrArg apex (mark_injective h.choose_spec)

/-- Ordinary points map to children. -/
@[simp] theorem point_bad (w : SequentialBridgeTree) {x : Cube} (hx : Bad x) :
    point w x = child w ⟨x, hx⟩ := dite_eq_left hx

/-- Points of the cube used by a single attachment. -/
def Used (x : Cube) : Prop := x = centre ∨ (∃ i, x = mark i) ∨ Bad x

/-- Test openness along all convergent sequences of ordinary points. -/
def OpenTest (U : Set SequentialBridgeTree) : Prop :=
  ∀ w x, Used x → point w x ∈ U → ∀ u : ℕ → Cube, (∀ n, Bad (u n)) →
    Tendsto u atTop (𝓝 x) → ∀ᶠ n in atTop, point w (u n) ∈ U

instance : TopologicalSpace SequentialBridgeTree where
  IsOpen := OpenTest
  isOpen_univ := fun _ _ _ _ _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hV hW := fun w x hx h u hu ht ↦
    (hV w x hx h.1 u hu ht).and (hW w x hx h.2 u hu ht)
  isOpen_sUnion F h := by
    intro w x hx hw u hu ht
    obtain ⟨U, hU, hwU⟩ := mem_sUnion.mp hw
    exact (h _ hU _ _ hx hwU u hu ht).mono fun _ hn ↦ mem_sUnion.mpr ⟨U, hU, hn⟩

/-- The sequence test characterises openness. -/
theorem isOpen_iff {U : Set SequentialBridgeTree} : IsOpen U ↔ OpenTest U := Iff.rfl

/-- Attaching preserves each convergent sequence of ordinary points. -/
theorem tendsto_point (w : SequentialBridgeTree) {x : Cube} (hx : Used x)
    {u : ℕ → Cube} (hu : ∀ n, Bad (u n)) (ht : Tendsto u atTop (𝓝 x)) :
    Tendsto (point w ∘ u) atTop (𝓝 (point w x)) :=
  tendsto_nhds.mpr fun _ ho h ↦ isOpen_iff.mp ho w x hx h u hu ht

instance : SequentialSpace SequentialBridgeTree where
  isClosed_of_seq F h := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    intro w x hx hw u hu ht
    by_contra hn
    obtain ⟨φ, hm, hφ⟩ := extraction_of_frequently_atTop
      (show ∃ᶠ n in atTop, point w (u n) ∈ F from hn)
    exact hw (h hφ ((tendsto_point w hx hu ht).comp hm.tendsto_atTop))

/-- Any collection of apexes is closed. -/
theorem isClosed_apex (D : Set I) : IsClosed (apex '' D) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro w x _ _ u hu _
  refine Eventually.of_forall fun n ↦ ?_
  rw [point_bad w (hu n)]
  rintro ⟨i, -, he⟩
  cases he

/-- A subtree containing the children of all its vertices and almost all apexes
is connected, using the extension theorem for binary functions. -/
theorem descendants
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f)
    {S : Set SequentialBridgeTree} (hs : ∀ w ∈ S, ∀ z, child w z ∈ S)
    (ha : {i | apex i ∈ S} ∈ ultra) : IsPreconnected S := by
  rw [isPreconnected_iff_preconnectedSpace]
  have visit {V : Set S} (hv : IsClopen V) (w : S) (hw : w ∈ V) :
      {i | ∃ hi : apex i ∈ S, (⟨apex i, hi⟩ : S) ∈ V} ∈ ultra := by
    let T := {x | Used x ∧ point w.val x ∈ S}
    have hT : {x | Bad x} ⊆ T := by
      intro x hx
      exact ⟨Or.inr (Or.inr hx), (point_bad _ hx).symm ▸ hs _ w.property _⟩
    let r (x : T) : S := ⟨point w.val x.val, x.property.2⟩
    let f := V.boolIndicator ∘ r
    have hf (u : ℕ → T) (x : T) (hu : ∀ n, Bad (u n).val)
        (ht : Tendsto u atTop (𝓝 x)) : Tendsto (f ∘ u) atTop (𝓝 (f x)) := by
      have hr : Tendsto (r ∘ u) atTop (𝓝 (r x)) :=
        tendsto_subtype_rng.mpr (tendsto_point w.val x.property.1 hu (tendsto_subtype_rng.mp ht))
      exact ((continuous_boolIndicator_iff_isClopen _).mpr hv).seqContinuous hr
    obtain ⟨g, hg, he⟩ := exists_continuous_extension_of_bad hfull hT hf
    have hc : centre ∈ T := ⟨Or.inl rfl, by rw [point_centre]; exact w.property⟩
    have hgc : g centre = true := by
      rw [he ⟨centre, hc⟩]
      exact (V.mem_iff_boolIndicator _).mp (show r ⟨centre, hc⟩ ∈ V by
        rwa [show r ⟨centre, hc⟩ = w from Subtype.ext (point_centre _)])
    have hh : {i | g (mark i) = true} ∈ ultra :=
      ((hg.tendsto _).comp tendsto_mark) (isOpen_discrete ({true} : Set Bool) |>.mem_nhds hgc)
    refine mem_of_superset (ultra.inter_mem ha hh) ?_
    rintro i ⟨hi, hgi⟩
    have hi' : mark i ∈ T := ⟨Or.inr (Or.inl ⟨i, rfl⟩), by rw [point_mark]; exact hi⟩
    refine ⟨hi, (V.mem_iff_boolIndicator _).mpr ?_⟩
    have hr : r ⟨mark i, hi'⟩ = ⟨apex i, hi⟩ := Subtype.ext (point_mark _ _)
    rw [← hr]
    exact (he ⟨mark i, hi'⟩).symm.trans hgi
  apply preconnectedSpace_iff_clopen.mpr
  intro V hv
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨i, ⟨_, hi⟩, ⟨_, hi'⟩⟩ := ultra.nonempty_of_mem
    (ultra.inter_mem (visit hv x hx) (visit hv.compl y hy))
  exact hi' hi

/-- The root of a branch. -/
def root : SequentialBridgeTree → I
  | apex i => i
  | child w _ => root w

/-- Deleting countably many roots and their descendants leaves a nondegenerate
connected subspace. -/
theorem not_hasCountableDispersionSet_of_cube
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f) :
    ¬HasCountableDispersionSet SequentialBridgeTree := by
  rintro ⟨D, hc, hd⟩
  let J := (root '' D)ᶜ
  let S := root ⁻¹' J
  have hJ : J ∈ ultra := mem_ultra_of_countable_compl (by simpa [J] using hc.image root)
  have hs : IsPreconnected S := descendants hfull (fun _ h _ ↦ h) hJ
  have hsub : S ⊆ Dᶜ := fun _ hx h ↦ hx (mem_image_of_mem _ h)
  exact notMem_ultra_of_countable (Set.Subsingleton.countable
    (show J.Subsingleton from fun _ hi _ hj ↦ apex_injective (hd S hsub hs hi hj))) hJ

end SequentialBridgeTree

end TopologyByExample
end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.UniformUltrafilterSequences
section _Consolidated_007

/-!
# Sequences in the compactified uniform ultrafilter space

Every sequence taking each value only finitely often converges to the added point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology

namespace TopologyByExample.CompactUniformUltrafilterOmegaOne

/-- The cofinite neighbourhoods at infinity suffice for sequential compactness. -/
public theorem seqCompactSpace : SeqCompactSpace CompactUniformUltrafilterOmegaOne := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases h : ∃ y, ∃ᶠ n in atTop, x n = y
  · obtain ⟨y, hy⟩ := h
    obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hy
    refine ⟨y, mem_univ y, φ, hφ, ?_⟩
    rw [show x ∘ φ = fun _ ↦ y from funext he]
    exact tendsto_const_nhds
  simp only [not_exists, not_frequently] at h
  refine ⟨infty, mem_univ _, id, strictMono_id, ?_⟩
  rw [Function.comp_id, tendsto_nhds]
  intro U ho hi
  rcases ho with he | ⟨-, hf⟩
  · exact (he ▸ hi : infty ∈ (∅ : Set CompactUniformUltrafilterOmegaOne)).elim
  have fin : Uᶜ.Finite := by
    apply ((hf hi).image core).subset
    rintro (_ | y) hy
    · exact ⟨_, hy, rfl⟩
    · exact (hy hi).elim
  filter_upwards [(eventually_all_finite fin).mpr fun y _ ↦ h y] with n hn
  exact not_not.mp fun hx ↦ hn _ hx rfl

end TopologyByExample.CompactUniformUltrafilterOmegaOne

end _Consolidated_007
