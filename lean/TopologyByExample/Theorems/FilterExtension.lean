/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IsolatedLayers
public import TopologyByExample.Theorems.ChoquetPairs
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Extending a discrete space by points with prescribed filters

Given a filter `F j` on `D` for each `j : J`, give `D ⊕ J` the topology in which the points of `D`
are isolated and a set is a neighbourhood of `j` when it contains `j` and a member of `F j`. The
file has criteria for the separation, compactness and generation properties of such a space in terms
of the filters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {D J : Type*}

/-- The points of `D` together with one point for each index in `J`. -/
def FilterExtension (_F : J → Filter D) := D ⊕ J

namespace FilterExtension

variable {F : J → Filter D}

/-- An isolated point. -/
def base (d : D) : FilterExtension F := Sum.inl d

/-- A limit point. -/
def pt (j : J) : FilterExtension F := Sum.inr j

theorem base_injective : Function.Injective (base : D → FilterExtension F) := Sum.inl_injective

theorem pt_injective : Function.Injective (pt : J → FilterExtension F) := Sum.inr_injective

theorem base_ne_pt (d : D) (j : J) : (base d : FilterExtension F) ≠ pt j := Sum.inl_ne_inr

theorem pt_ne_base (d : D) (j : J) : (pt j : FilterExtension F) ≠ base d := Sum.inr_ne_inl

/-- Case analysis on the points. -/
@[elab_as_elim]
theorem rec' {p : FilterExtension F → Prop} (h : ∀ d, p (base d)) (h' : ∀ j, p (pt j)) (x) :
    p x := Sum.rec h h' x

instance [Countable D] [Countable J] : Countable (FilterExtension F) :=
  inferInstanceAs (Countable (D ⊕ J))

/-- A set is open if it belongs, on `D`, to the filter of each of its limit points. -/
instance : TopologicalSpace (FilterExtension F) where
  IsOpen U := ∀ j, pt j ∈ U → base ⁻¹' U ∈ F j
  isOpen_univ _ _ := univ_mem
  isOpen_inter _ _ hU hV j hj := inter_mem (hU j hj.1) (hV j hj.2)
  isOpen_sUnion _ hS j := fun ⟨U, hU, hj⟩ ↦
    mem_of_superset (hS U hU j hj) fun _ hd ↦ ⟨U, hU, hd⟩

theorem isOpen_iff {U : Set (FilterExtension F)} :
    IsOpen U ↔ ∀ j, pt j ∈ U → base ⁻¹' U ∈ F j := Iff.rfl

theorem isClosed_iff {C : Set (FilterExtension F)} :
    IsClosed C ↔ ∀ j, pt j ∉ C → (base ⁻¹' C)ᶜ ∈ F j := isOpen_compl_iff.symm

/-- Sets of isolated points are open. -/
theorem isOpen_image_base (E : Set D) : IsOpen (base '' E : Set (FilterExtension F)) := by
  rintro j ⟨d, _, h⟩
  exact (base_ne_pt _ _ h).elim

theorem isOpen_base (d : D) : IsOpen ({base d} : Set (FilterExtension F)) := by
  simpa using isOpen_image_base (F := F) {d}

/-- The basic neighbourhoods of a limit point. -/
theorem isOpen_insert {j : J} {E : Set D} (hE : E ∈ F j) :
    IsOpen (insert (pt j) (base '' E) : Set (FilterExtension F)) := by
  intro i hi
  obtain rfl : i = j := by
    rcases hi with h | ⟨d, _, h⟩
    · exact pt_injective h
    · exact (base_ne_pt _ _ h).elim
  exact mem_of_superset hE fun d hd ↦ .inr ⟨d, hd, rfl⟩

theorem mem_nhds_pt {j : J} {U : Set (FilterExtension F)} (hU : U ∈ 𝓝 (pt j)) :
    base ⁻¹' U ∈ F j := by
  obtain ⟨V, hVU, hV, hj⟩ := mem_nhds_iff.mp hU
  exact mem_of_superset (hV j hj) (preimage_mono hVU)

/-- Free filters give a T₁ space. -/
theorem t1Space (h : ∀ j, F j ≤ cofinite) : T1Space (FilterExtension F) where
  t1 x := isClosed_iff.mpr fun j _ ↦ h j <| by
    rw [mem_cofinite, compl_compl]
    exact (finite_singleton x).preimage base_injective.injOn

/-- The space is scattered, since the limit points form a discrete closed set. -/
theorem scatteredSpace : ScatteredSpace (FilterExtension F) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro s hs
  by_cases h : ∃ d, base d ∈ s
  · obtain ⟨d, hd⟩ := h
    exact ⟨_, hd, _, (isOpen_base d).mem_nhds rfl, inter_subset_left⟩
  · obtain ⟨x, hx⟩ := hs
    induction x using rec' with
    | h d => exact (h ⟨d, hx⟩).elim
    | h' j =>
      refine ⟨_, hx, _, (isOpen_insert univ_mem).mem_nhds (mem_insert _ _), ?_⟩
      rintro _ ⟨rfl | ⟨d, _, rfl⟩, hd⟩
      · rfl
      · exact (h ⟨d, hd⟩).elim

/-- A set of isolated points with some limit points is regular open if it belongs to the filters of
exactly these limit points. -/
theorem interior_closure_eq {V : Set (FilterExtension F)}
    (h : ∀ j, pt j ∈ V ↔ base ⁻¹' V ∈ F j) : interior (closure V) = V := by
  have hV : IsOpen V := isOpen_iff.mpr fun j ↦ (h j).mp
  refine (interior_maximal subset_closure hV).antisymm' fun x hx ↦ ?_
  have hb (d : D) (hd : base d ∈ closure V) : base d ∈ V := by
    obtain ⟨_, rfl, h⟩ := mem_closure_iff.mp hd _ (isOpen_base d) rfl
    exact h
  induction x using rec' with
  | h d => exact hb d (interior_subset hx)
  | h' j =>
    refine (h j).mpr (mem_of_superset (isOpen_iff.mp isOpen_interior j hx) fun d hd ↦ hb d ?_)
    exact interior_subset (mem_preimage.mp hd)

/-- The space is semiregular if each filter has a base of sets that belong to no other filter, and
all filters are free. -/
theorem semiregularSpace (hf : ∀ j, F j ≤ cofinite) (hn : ∀ j, (F j).NeBot)
    (h : ∀ j, ∀ G ∈ F j, ∃ H ∈ F j, H ⊆ G ∧ ∀ i, i ≠ j → H ∉ F i) :
    SemiregularSpace (FilterExtension F) := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU ▸ isOpen_interior)
    fun x U hx hU ↦ ?_⟩
  induction x using rec' with
  | h d =>
    refine ⟨{base d}, interior_closure_eq fun j ↦ iff_of_false (pt_ne_base d j) fun hd ↦ ?_, rfl,
      singleton_subset_iff.mpr hx⟩
    have hc : (base ⁻¹' {(base d : FilterExtension F)})ᶜ ∈ F j :=
      hf j ((finite_singleton _).preimage base_injective.injOn).compl_mem_cofinite
    exact (hn j).ne (empty_mem_iff_bot.mp (by simpa using inter_mem hd hc))
  | h' j =>
    obtain ⟨H, hH, hHU, hne⟩ := h j _ (hU j hx)
    have hp : base ⁻¹' (insert (pt j) (base '' H) : Set (FilterExtension F)) = H := by
      ext d
      simp [base_ne_pt, base_injective.eq_iff]
    refine ⟨_, interior_closure_eq fun i ↦ ?_, mem_insert _ _,
      insert_subset hx (image_subset_iff.mpr hHU)⟩
    rw [hp]
    constructor
    · rintro (h | ⟨d, _, h⟩)
      · exact pt_injective h ▸ hH
      · exact (base_ne_pt _ _ h).elim
    · intro hi
      by_contra hij
      exact hne i (fun e ↦ hij (e ▸ mem_insert _ _)) hi

/-- A set of isolated points has the closed limit `j` if it converges to `j` and its complement
belongs to every other filter. -/
theorem closedLimit {E : Set D} {j : J} (h : ∀ G ∈ F j, (E \ G).Finite)
    (h' : ∀ i, i ≠ j → Eᶜ ∈ F i) :
    ClosedLimit (base '' E) (pt j : FilterExtension F) where
  isClosed := isClosed_iff.mpr fun i hi ↦ by
    refine mem_of_superset (h' i fun e ↦ hi (e ▸ mem_insert _ _)) fun d hd ↦ ?_
    rintro (h | ⟨e, he, h⟩)
    · exact base_ne_pt _ _ h
    · exact hd (base_injective h ▸ he)
  finite_sdiff U hU hj := ((h _ (hU j hj)).image base).subset <| by
    rintro _ ⟨⟨d, hd, rfl⟩, hn⟩
    exact ⟨d, ⟨hd, hn⟩, rfl⟩

/-- With finitely many limit points, limits of infinite sets of isolated points give the structure
used to describe the compact sets. -/
theorem isolatedLayer [Finite J] (h : ∀ E : Set D, E.Infinite → ∃ S ⊆ E, S.Infinite ∧
      ∃ j, (∀ G ∈ F j, (S \ G).Finite) ∧ ∀ i, i ≠ j → Sᶜ ∈ F i) :
    IsolatedLayer (range (base : D → FilterExtension F)) where
  isOpen_singleton := by
    rintro _ ⟨d, rfl⟩
    exact isOpen_base d
  isCompact K hK := by
    refine ((finite_range (pt : J → FilterExtension F)).subset fun x hx ↦ ?_).isCompact
    induction x using rec' with
    | h d => exact (hK hx (mem_range_self d)).elim
    | h' j => exact mem_range_self j
  exists_limit T hT hi := by
    obtain ⟨E, rfl⟩ := subset_range_iff_exists_image_eq.mp hT
    obtain ⟨S, hS, hSi, j, hj, hj'⟩ := h E hi.of_image
    exact ⟨_, image_mono hS, hSi.image base_injective.injOn, _, closedLimit hj hj'⟩

section Point

variable {p : J} {E₀ : Set D}

/-- Suppose that `p` is a limit of a set `E₀`, but not of any infinite set almost contained in its
neighbourhoods. A compact set whose only limit point is `p` meets `E₀` in a finite set. -/
theorem finite_of_isCompact (hE : ∀ E ⊆ E₀, E.Infinite → ∃ G ∈ F p, (E \ G).Infinite)
    {K : Set (FilterExtension F)} (hK : IsCompact K) (hp : ∀ j, j ≠ p → pt j ∉ K) :
    (E₀ ∩ base ⁻¹' K).Finite := by
  by_contra hi
  obtain ⟨G, hG, hGi⟩ := hE _ inter_subset_left hi
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover
    (fun o : Option D ↦ o.elim (insert (pt p) (base '' G)) fun d ↦ {base d})
    (fun o ↦ o.rec (isOpen_insert hG) isOpen_base) fun x hx ↦ by
      induction x using rec' with
      | h d => exact mem_iUnion.mpr ⟨some d, rfl⟩
      | h' j =>
        obtain rfl : j = p := by
          by_contra hj
          exact hp j hj hx
        exact mem_iUnion.mpr ⟨none, mem_insert _ _⟩
  classical
  refine hGi ((t.eraseNone.finite_toSet).subset fun d hd ↦ ?_)
  obtain ⟨o, ho, hdo⟩ := mem_iUnion₂.mp (ht hd.1.2)
  cases o with
  | none =>
    rcases hdo with h | ⟨e, he, h⟩
    · exact (base_ne_pt _ _ h).elim
    · exact (hd.2 (base_injective h ▸ he)).elim
  | some e =>
    obtain rfl := base_injective hdo
    simpa using ho

variable (hf : F p ≤ cofinite) (hc : E₀ᶜ ∉ F p)
  (hE : ∀ E ⊆ E₀, E.Infinite → ∃ G ∈ F p, (E \ G).Infinite)
include hf hc hE

/-- Such a point has no neighbourhood base of compact sets. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace (FilterExtension F) := by
  intro _
  obtain ⟨K, hK, hKU, hKc⟩ := LocallyCompactSpace.local_compact_nhds (pt p : FilterExtension F) _
    ((isOpen_insert (F := F) (j := p) univ_mem).mem_nhds (mem_insert _ _))
  have hfin := finite_of_isCompact hE hKc fun j hj hjK ↦ by
    rcases hKU hjK with h | ⟨d, _, h⟩
    · exact hj (pt_injective h)
    · exact base_ne_pt _ _ h
  refine hc (mem_of_superset (inter_mem (mem_nhds_pt hK) (hf hfin.compl_mem_cofinite)) ?_)
  exact fun d hd hd₀ ↦ hd.2 ⟨hd₀, hd.1⟩

omit hf hE in
/-- The set `E₀` together with the other limit points is not closed. -/
theorem not_isClosed : ¬IsClosed ({x | x ≠ pt p ∧ ∀ d ∉ E₀, x ≠ base d} :
    Set (FilterExtension F)) := by
  intro h
  refine hc (mem_of_superset (isClosed_iff.mp h p fun h ↦ h.1 rfl) fun d hd hd₀ ↦ hd ?_)
  exact ⟨base_ne_pt _ _, fun e he h ↦ he (base_injective h ▸ hd₀)⟩

omit hf in
/-- The space is not generated by its compact Hausdorff test maps. -/
theorem not_compactlyGeneratedSpace [T1Space (FilterExtension F)] :
    ¬CompactlyGeneratedSpace (FilterExtension F) := by
  intro _
  refine not_isClosed hc (CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hfc ↦ ?_)
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro t ht
  by_cases hp : f t = pt p
  · have hW := (isOpen_insert (F := F) (j := p) univ_mem).preimage hfc
    obtain ⟨N, hN, hNc, hNW⟩ := exists_mem_nhds_isClosed_subset
      (hW.mem_nhds (mem_insert_iff.mpr (.inl hp)))
    have hfin := finite_of_isCompact hE (hNc.isCompact.image hfc) fun j hj ⟨s, hs, hsj⟩ ↦ by
      rcases hNW hs with h | ⟨d, _, h⟩
      · exact hj (pt_injective (hsj.symm.trans h))
      · exact base_ne_pt _ _ (h.trans hsj)
    have hcl := (hfin.image (base : D → FilterExtension F)).isClosed.preimage hfc
    filter_upwards [hN, hcl.isOpen_compl.mem_nhds fun ⟨d, _, h⟩ ↦ base_ne_pt _ _ (h.trans hp)]
      with s hs hs' hsC
    rcases hNW hs with h | ⟨d, _, h⟩
    · exact hsC.1 h
    · refine hs' ⟨d, ⟨?_, s, hs, h.symm⟩, h⟩
      by_contra hd
      exact hsC.2 d hd h.symm
  · obtain ⟨d, hd, h⟩ : ∃ d ∉ E₀, f t = base d := by
      by_contra! h
      exact ht ⟨hp, h⟩
    filter_upwards [((isOpen_base d).preimage hfc).mem_nhds h] with s hs hsC
    exact hsC.2 d hd hs

omit hf in
/-- If the space is compactly described by its limits, some compact set is not closed. -/
theorem not_kcSpace (h : IsolatedLayer (range (base : D → FilterExtension F))) :
    ¬KCSpace (FilterExtension F) := by
  intro hk
  refine not_isClosed hc (hk.isClosed_of_isCompact _ (h.isCompact_iff.mpr ?_))
  intro T hT hD hi x hx
  constructor
  · rintro rfl
    obtain ⟨E, rfl⟩ := subset_range_iff_exists_image_eq.mp hD
    obtain ⟨G, hG, hGi⟩ := hE E (fun d hd ↦ by
      by_contra hd₀
      exact (hT ⟨d, hd, rfl⟩).2 d hd₀ rfl) hi.of_image
    refine hGi (((hx.finite_sdiff _ (isOpen_insert hG) (mem_insert _ _)).preimage
      base_injective.injOn).subset fun d hd ↦ ⟨⟨d, hd.1, rfl⟩, ?_⟩)
    rintro (h | ⟨e, he, h⟩)
    · exact base_ne_pt _ _ h
    · exact hd.2 (base_injective h ▸ he)
  · rintro d _ rfl
    obtain ⟨y, hy⟩ := (hi.sdiff ((hx.finite_sdiff _ (isOpen_base d) rfl).union
      (finite_singleton (base d)))).nonempty
    exact hy.2 (.inl ⟨hy.1, fun h ↦ hy.2 (.inr h)⟩)

end Point

end FilterExtension

end TopologyByExample
