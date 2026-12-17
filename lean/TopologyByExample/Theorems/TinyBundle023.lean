/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Topology.NatEmbedding
public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.SparseTwin051
public import TopologyByExample.Theorems.TinyBundle003
public import TopologyByExample.Theorems.TinyBundle006

/-!
# `TopologyByExample.Theorems.TinyBundle023`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.StoneCechClosedCopies
section _Consolidated_001

/-!
# Copies of βℕ in its infinite closed subsets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StoneCechNaturals

/-- Mapping ultrafilters by any map of discrete carriers is continuous. -/
theorem continuous_map_nat (q : ℕ → ℕ) : Continuous (fun u : Ultrafilter ℕ ↦ u.map q) := by
  apply ultrafilterBasis_is_basis.continuous_iff.2
  rintro _ ⟨A, rfl⟩
  exact ultrafilter_isOpen_basic (q ⁻¹' A)

/-- An infinite subspace has a sequence of points supported on disjoint sets of naturals. -/
theorem exists_disjoint_supports {K : Set (Ultrafilter ℕ)} (hK : K.Infinite) :
    ∃ (p : ℕ → K) (B : ℕ → Set ℕ), (∀ n, B n ∈ (p n).val) ∧
      Pairwise (fun m n ↦ Disjoint (B m) (B n)) := by
  classical
  let := hK.to_subtype
  obtain ⟨U, hUi, hUo, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint K
  choose p hp using fun n ↦ (hUi n).nonempty
  have hb := ultrafilterBasis_is_basis.induced (Subtype.val : K → Ultrafilter ℕ)
  have hA (n : ℕ) : ∃ A : Set ℕ, A ∈ (p n).val ∧
      (Subtype.val : K → Ultrafilter ℕ) ⁻¹' {u | A ∈ u} ⊆ U n := by
    obtain ⟨V, ⟨W, ⟨A, rfl⟩, rfl⟩, hm, hs⟩ :=
      hb.mem_nhds_iff.1 ((hUo n).mem_nhds (hp n))
    exact ⟨A, hm, hs⟩
  choose A hmem hsub using hA
  have hnot (m n : ℕ) (hmn : m ≠ n) : A m ∉ (p n).val := by
    intro hm
    exact disjoint_left.1 (hd hmn) (hsub m hm) (hp n)
  let B := fun n ↦ A n \ ⋃ i ∈ Iio n, A i
  refine ⟨p, B, ?_, ?_⟩
  · intro n
    apply ((p n).val.sdiff_mem_iff).2
    refine ⟨hmem n, ?_⟩
    intro h
    obtain ⟨i, hi, hm⟩ := ((p n).val.finite_biUnion_mem_iff (s := A) (finite_Iio n)).1 h
    exact hnot i n (ne_of_lt hi) hm
  · intro m n hmn
    refine disjoint_left.2 fun k hkm hkn ↦ ?_
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · exact hkn.2 (mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨hlt, hkm.1⟩⟩)
    · exact hkm.2 (mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨hgt, hkn.1⟩⟩)

/-- Every infinite closed subspace of βℕ contains a closed copy of βℕ. -/
theorem exists_closedEmbedding_of_infinite_isClosed {K : Set (Ultrafilter ℕ)}
    (hK : K.Infinite) (hclosed : IsClosed K) :
    ∃ g : Ultrafilter ℕ → K, IsClosedEmbedding g := by
  classical
  let : CompactSpace K := isCompact_iff_compactSpace.1 hclosed.isCompact
  obtain ⟨p, B, hB, hd⟩ := exists_disjoint_supports hK
  let q : ℕ → ℕ := fun k ↦ if h : ∃ n, k ∈ B n then h.choose else 0
  have hq (n : ℕ) {k : ℕ} (hk : k ∈ B n) : q k = n := by
    have hex : ∃ m, k ∈ B m := ⟨n, hk⟩
    dsimp only [q]
    rw [dite_eq_left hex]
    by_contra hne
    exact disjoint_left.1 (hd hne) hex.choose_spec hk
  have hpq (n : ℕ) : (p n).val.map q = pure n := by
    apply Ultrafilter.eq_of_le
    change ((p n).val.map q : Filter ℕ) ≤ (pure n : Filter ℕ)
    apply Filter.le_pure_iff.2
    exact Ultrafilter.mem_map.2 (mem_of_superset (hB n) (fun k hk ↦ hq n hk))
  let g : Ultrafilter ℕ → K := Ultrafilter.extend p
  have hg : Continuous g := continuous_ultrafilter_extend p
  have hleft : (fun u ↦ (g u).val.map q) = id := by
    apply denseRange_pure.equalizer
      ((continuous_map_nat q).comp (continuous_subtypeVal.comp hg)) continuous_id
    funext n
    have hext := congrFun (ultrafilter_extend_extends p) n
    change g (pure n) = p n at hext
    change (g (pure n)).val.map q = pure n
    rw [hext]
    exact hpq n
  refine ⟨g, hg.isClosedEmbedding ?_⟩
  intro u v huv
  have heq := congrArg (fun z : K ↦ z.val.map q) huv
  change (fun u ↦ (g u).val.map q) u = (fun u ↦ (g u).val.map q) v at heq
  exact (congrFun hleft u).symm.trans (heq.trans (congrFun hleft v))

/-- No injective sequence converges in βℕ. -/
theorem not_injective_of_tendsto {f : ℕ → Ultrafilter ℕ} {u : Ultrafilter ℕ}
    (hf : Tendsto f atTop (𝓝 u)) : ¬Function.Injective f := by
  let := extremallyDisconnected
  let := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto f u hf)
  intro hinj
  have h := hinj ((hN N le_rfl).trans (hN (N + 1) (by omega)).symm)
  omega

/-- βℕ has a closed subspace which is not extremally disconnected. -/
theorem exists_closed_not_extremallyDisconnected :
    ∃ K : Set (Ultrafilter ℕ), IsClosed K ∧ ¬ExtremallyDisconnected K := by
  refine ⟨(range (pure : ℕ → Ultrafilter ℕ))ᶜ,
    StoneCechRemainder.isOpen_range_pure.isClosed_compl, ?_⟩
  exact StoneCechRemainder.not_extremallyDisconnected

end TopologyByExample.StoneCechNaturals
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.OpenOrbitSeparation
section _Consolidated_002

/-!
# Isolated and closed points in open orbits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X]

/-- If the orbits are open, scattering forces discreteness. -/
theorem discreteTopology_of_scattered_openOrbits [ScatteredSpace X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  let O : Set X := {y | ∃ h : X ≃ₜ X, h x = y}
  have ho : IsOpen O := OpenOrbitsSpace.out x
  obtain ⟨y, hy, U, hu, hsub⟩ := ScatteredSpace.exists_isolated
    (s := O) ⟨x, Homeomorph.refl X, rfl⟩
  have hmem := Filter.mem_of_superset (Filter.inter_mem hu (ho.mem_nhds hy)) hsub
  obtain ⟨e, rfl⟩ := hy
  have hopen : IsOpen ({e x} : Set X) := isOpen_iff_mem_nhds.mpr (by simpa using hmem)
  have he : e ⁻¹' {e x} = {x} := by ext; simp
  rw [← he]
  exact hopen.preimage e.continuous

/-- On a compact T₀ space with open orbits all points are closed. -/
theorem t1Space_of_compact_t0_openOrbits [CompactSpace X] [T0Space X] : T1Space X where
  t1 x := by
    obtain ⟨y, -, hy, hmin⟩ := SecondScott.exists_minimal_below isCompact_univ (mem_univ x)
    obtain ⟨e, he⟩ := specLE_iff_forall_isOpen.mp hy _ (OpenOrbitsSpace.out y)
      ⟨Homeomorph.refl X, rfl⟩
    have hclosed : IsClosed ({y} : Set X) := closure_subset_iff_isClosed.mp
      fun z hz ↦ hmin z (mem_univ _) hz
    simpa [he] using e.isClosedMap _ hclosed

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.WeakPPoints
section _Consolidated_003

/-!
# `TopologyByExample.Theorems.WeakPPoints`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OKPoints
section _Consolidated_001

/-!
# OK points and weak P-points

An uncountable OK family of neighbourhoods rules out accumulation from a
countable set. This is the point-level implication used in the ZFC weak
P-point construction; existence of an OK point is a separate theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.SpecialPoints

variable {X : Type*} [TopologicalSpace X]

/-- The OK property with neighbourhoods indexed by a type `ι`: each sequence of
neighbourhoods has a family whose n-fold intersections refine its nth member. -/
def IsOKPoint (ι : Type*) (p : X) : Prop :=
  ∀ U : ℕ → Set X, (∀ n, U n ∈ 𝓝 p) → ∃ V : ι → Set X,
    (∀ i, V i ∈ 𝓝 p) ∧ ∀ s : Finset ι, s.Nonempty → (⋂ i ∈ s, V i) ⊆ U s.card

/-- Every P-point is an OK point for any index type. -/
theorem IsPPoint.isOKPoint {p : X} (hp : IsPPoint p) (ι : Type*) : IsOKPoint ι p := by
  let : CountableInterFilter (𝓝 p) := hp
  intro U hU
  refine ⟨fun _ ↦ ⋂ n, U n, fun _ ↦ countable_iInter_mem.mpr hU, fun s hs x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := hs
  exact mem_iInter.mp (mem_iInter₂.mp hx i hi) s.card

/-- An OK point with an uncountable index set is a weak P-point in a T₁ space. -/
theorem IsOKPoint.isWeakPPoint [T1Space X] {ι : Type*} [Uncountable ι]
    {p : X} (hp : IsOKPoint ι p) : IsWeakPPoint p := by
  classical
  intro D hD hpD hpcl
  rcases D.eq_empty_or_nonempty with he | hne
  · simp only [he, closure_empty, mem_empty_iff_false] at hpcl
  let : Countable D := hD.to_subtype
  let : Nonempty D := hne.to_subtype
  let : Encodable D := Encodable.ofCountable D
  let e : ℕ → D := fun n ↦ (Encodable.decode (α := D) n).getD (Classical.arbitrary D)
  have he : Function.Surjective e := fun d ↦ ⟨Encodable.encode d, by simp [e]⟩
  let F (n : ℕ) : Set X := (fun k ↦ (e k).val) '' Iio n
  have hF (n : ℕ) : (F n).Finite := (finite_Iio n).image _
  have hpF (n : ℕ) : p ∉ F n := by
    rintro ⟨k, _, hk⟩
    exact hpD (hk ▸ (e k).property)
  obtain ⟨V, hV, hVU⟩ := hp (fun n ↦ (F n)ᶜ)
    (fun n ↦ (hF n).isClosed.isOpen_compl.mem_nhds (hpF n))
  have hmeet (i : ι) : ∃ d : D, d.val ∈ V i := by
    obtain ⟨x, hxV, hxD⟩ := mem_closure_iff_nhds.mp hpcl _ (hV i)
    exact ⟨⟨x, hxD⟩, hxV⟩
  choose f hf using hmeet
  have hinf : ∃ d : D, (f ⁻¹' {d}).Infinite := by
    by_contra! h
    have : Countable ι := Set.Countable.of_preimage_singleton (fun d ↦ (h d).countable)
    exact Set.not_countable_univ (Set.countable_univ : (univ : Set ι).Countable)
  obtain ⟨d, hd⟩ := hinf
  obtain ⟨n, hn⟩ := he d
  obtain ⟨s, hsf, hscard⟩ := hd.exists_subset_card_eq (n + 1)
  have hsne : s.Nonempty := Finset.card_pos.mp (hscard ▸ Nat.succ_pos n)
  have hdV : d.val ∈ ⋂ i ∈ s, V i := by
    apply mem_iInter₂.mpr
    intro i hi
    have hfi : f i = d := hsf hi
    simpa only [hfi] using hf i
  have hdnot := hVU s hsne hdV
  apply hdnot
  rw [hscard]
  exact ⟨n, Nat.lt_succ_self n, congrArg Subtype.val hn⟩

end TopologyByExample.SpecialPoints

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.WeakPPoints
section _Consolidated_002

/-!
# A weak P-point which is not a P-point

The constructed OK ultrafilter is transported to the natural numbers and then
viewed as a point of their Stone–Čech remainder. Its OK property excludes
countable accumulation, while the preserved row-tail obstruction rules out
the P-point property. No additional set-theoretic hypothesis is used.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology
namespace TopologyByExample.LinkedFilters

/-- The combinatorial OK property is invariant under a bijection of the ground set. -/
theorem IsOKUltrafilter.map_equiv {ι α β : Type} {u : Ultrafilter α}
    (hu : IsOKUltrafilter ι u) (e : α ≃ β) : IsOKUltrafilter ι (u.map e) := by
  intro U hU
  obtain ⟨V, hV, hVU⟩ := hu (fun n ↦ e ⁻¹' U n) hU
  refine ⟨fun x ↦ e '' V x, fun x ↦ ?_, fun E hE ↦ ?_⟩
  · change e ⁻¹' (e '' V x) ∈ u
    simpa using hV x
  · apply ((hVU E hE).image e).subset
    rintro z ⟨hzV, hzU⟩
    refine ⟨e.symm z, ⟨mem_iInter₂.mpr fun x hx ↦ ?_, ?_⟩, e.apply_symm_apply z⟩
    · obtain ⟨y, hy, hyz⟩ := mem_iInter₂.mp hzV x hx
      simpa only [← hyz, e.symm_apply_apply] using hy
    · simpa using hzU

/-- Combinatorial OK refinements give topological OK neighbourhoods in the remainder. -/
theorem IsOKUltrafilter.isOKPoint {ι : Type} {p : StoneCechRemainder}
    (hp : IsOKUltrafilter ι p.val) : SpecialPoints.IsOKPoint ι p := by
  classical
  intro U hU
  have hb (n : ℕ) : ∃ A : Set ℕ, A ∈ p.val ∧ StoneCechRemainder.basicSet A ⊆ U n := by
    obtain ⟨_, ⟨A, rfl⟩, hpA, hAU⟩ :=
      StoneCechRemainder.isTopologicalBasis_basic.mem_nhds_iff.mp (hU n)
    exact ⟨A, hpA, hAU⟩
  choose A hA hAU using hb
  obtain ⟨V, hV, hVA⟩ := hp A hA
  refine ⟨fun x ↦ StoneCechRemainder.basicSet (V x), fun x ↦
    (StoneCechRemainder.isClopen_basicSet (V x)).isOpen.mem_nhds (hV x), ?_⟩
  intro E hE q hq
  apply hAU E.card
  apply (StoneCechRemainder.basic_subset_iff (finiteIntersection V E) (A E.card)).mpr
    (hVA E hE)
  change finiteIntersection V E ∈ q.val
  exact (biInter_mem E.finite_toSet).mpr fun x hx ↦ mem_iInter₂.mp hq x hx

end TopologyByExample.LinkedFilters

namespace TopologyByExample.SpecialPoints
open StoneCechRemainder LinkedFilters

/-- A topological P-point in the remainder has pseudointersections for all countable
families of members of its ultrafilter. -/
theorem IsPPoint.pseudointersection {p : StoneCechRemainder} (hp : IsPPoint p)
    (A : ℕ → Set ℕ) (hA : ∀ n, A n ∈ p.val) :
    ∃ H ∈ p.val, ∀ n, (H \ A n).Finite := by
  let : CountableInterFilter (𝓝 p) := hp
  have hn : (⋂ n, basicSet (A n)) ∈ 𝓝 p := countable_iInter_mem.mpr fun n ↦
    (isClopen_basicSet (A n)).isOpen.mem_nhds (hA n)
  obtain ⟨_, ⟨H, rfl⟩, hpH, hH⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hn
  exact ⟨H, hpH, fun n ↦ (basic_subset_iff H (A n)).mp
    (fun _ hx ↦ mem_iInter.mp (hH hx) n)⟩

/-- There is a weak P-point of the Stone–Čech remainder which is not a P-point, in ZFC. -/
theorem exists_weakPPoint_not_pPoint :
    ∃ p : StoneCechRemainder, IsWeakPPoint p ∧ ¬IsPPoint p := by
  classical
  obtain ⟨u, hu, hOK⟩ := LinkedMatrix.exists_row_ok_ultrafilter
  let e : LinkedMatrix.Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 LinkedMatrix.Ground).trans Cardinal.mk_nat.symm))
  have hfree : (u.map e : Filter ℕ) ≤ cofinite := by
    intro s hs
    change e ⁻¹' s ∈ u
    apply hu
    apply LinkedMatrix.rowFilter_le_cofinite
    exact mem_cofinite.mpr (by
      simpa only [preimage_compl] using (mem_cofinite.mp hs).preimage e.injective.injOn)
  let p : StoneCechRemainder := ⟨u.map e, by
    rintro ⟨n, hn⟩
    have h := hfree (finite_singleton n).compl_mem_cofinite
    rw [← hn] at h
    simp at h⟩
  let : Uncountable LinkedMatrix.Index := Cardinal.aleph0_lt_mk_iff.mp
    (by rw [LinkedMatrix.cardinal_index]; exact Cardinal.aleph0_lt_continuum)
  have hpOK : IsOKPoint LinkedMatrix.Index p := (hOK.map_equiv e).isOKPoint
  refine ⟨p, hpOK.isWeakPPoint, fun hp ↦ ?_⟩
  let A (N : ℕ) : Set ℕ := e '' {z : LinkedMatrix.Ground | N ≤ z.1}
  have hA (N : ℕ) : A N ∈ p.val := by
    change e ⁻¹' A N ∈ u
    dsimp only [A]
    rw [e.preimage_image]
    exact hu (LinkedMatrix.row_tail_mem N)
  obtain ⟨H, hH, hHA⟩ := hp.pseudointersection A hA
  apply LinkedMatrix.no_row_pseudointersection hu
  refine ⟨e ⁻¹' H, hH, fun N ↦ ?_⟩
  have hf := (hHA N).preimage (f := e) e.injective.injOn
  simpa only [preimage_sdiff, A, e.preimage_image] using hf

/-- A fixed weak P-point which is not a P-point. -/
def weakNonPPoint : StoneCechRemainder := exists_weakPPoint_not_pPoint.choose

/-- The chosen point is a weak P-point. -/
theorem weakNonPPoint_isWeakPPoint : IsWeakPPoint weakNonPPoint :=
  exists_weakPPoint_not_pPoint.choose_spec.1

/-- The chosen point is not a P-point. -/
theorem weakNonPPoint_not_isPPoint : ¬IsPPoint weakNonPPoint :=
  exists_weakPPoint_not_pPoint.choose_spec.2

end TopologyByExample.SpecialPoints

end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Theorems.UpperMetacompactness
section _Consolidated_004

/-!
# Countable metacompactness in linear upper topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A countably metacompact linear upper topology is countably compact. -/
theorem countablyCompactSpace_of_upper_of_countablyMetacompact
    {X : Type*} [LinearOrder X] [TopologicalSpace X] [Topology.IsUpper X]
    [CountablyMetacompactSpace X] : CountablyCompactSpace X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    obtain ⟨p⟩ := h
    refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUo hU ↦ ?_⟩
    obtain ⟨V, hVo, hV, hpf, href⟩ := CountablyMetacompactSpace.pointFinite_refinement
      (range U) (countable_range U) (forall_mem_range.2 hUo)
      (by rw [sUnion_range]; exact univ_subset_iff.1 hU)
    have hsub (v : V) : ∃ i, (v : Set X) ⊆ U i := by
      obtain ⟨_, ⟨i, rfl⟩, hi⟩ := href v v.property
      exact ⟨i, hi⟩
    choose f hf using hsub
    refine ⟨f '' {v : V | p ∈ (v : Set X)}, (hpf p).image f, fun x _ ↦ ?_⟩
    obtain ⟨v, hv, hmin⟩ := mem_sUnion.1 (hV ▸ mem_univ (min x p))
    have hupper := Topology.IsUpper.isUpperSet_of_isOpen (hVo v hv)
    exact mem_iUnion₂.2 ⟨f ⟨v, hv⟩, mem_image_of_mem f (hupper (min_le_right x p) hmin),
      hf ⟨v, hv⟩ (hupper (min_le_left x p) hmin)⟩

/-- A countably coinitial nonempty linear order with no least element
has a right order topology that fails countable metacompactness. -/
theorem RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial
    {X : Type*} [LinearOrder X] [Nonempty X] [NoMinOrder X]
    (h : ∃ s : Set X, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x) :
    ¬ CountablyMetacompactSpace (Topology.WithUpper X) := by
  intro hm
  exact RightOrderTopologies.not_countablyCompactSpace h
    countablyCompactSpace_of_upper_of_countablyMetacompact

end TopologyByExample
end

end _Consolidated_004
