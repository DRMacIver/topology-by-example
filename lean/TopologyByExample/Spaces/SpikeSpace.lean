/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Connected.TotallyDisconnected
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CountableComplementDense
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.InfiniteProductNoIsolatedPoints
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# Spike spaces

Let `X` be a topological space and `D` a set of points of `X`. The *spike space* `SpikeSpace D`
consists of the points of `X` together with a sequence of new isolated points `spike d k`
(`k : ℕ`) for every `d ∈ D`. A set `O` is open when

* every point `x` of `X` in `O` has a neighbourhood `V` in `X` all of whose points *outside `D`*
  lie in `O`, and
* for every `d ∈ D` in `O`, the spikes `spike d k` lie in `O` for all large `k`.

So the points of `D` become a closed discrete set, a point of `D` no longer lies in the
neighbourhoods of the other points, and the sequence of spikes at `d` converges to `d`. The spikes
are what makes the space semiregular: a regular open set containing a neighbourhood of `d` must
contain a tail of the spikes at `d`.

## Main results

For a general space `X`:

* `SpikeSpace.continuous_proj`: the projection to `X` is continuous.
* `SpikeSpace.totallySeparatedSpace`: the spike space of a totally separated space is totally
  separated.
* `SpikeSpace.semiregularSpace`: if `X` is semiregular and the complement of `D` is dense, then
  the spike space is semiregular.
* `SpikeSpace.secondCountableTopology`: if `X` is second countable and `D` is countable, then the
  spike space is second countable.
* `SpikeSpace.not_regularSpace`: if the complement of `D` is dense and `D` has a point that is
  not isolated in `D`, then the spike space is not regular.
* `SpikeSpace.not_countablyMetacompactSpace`: if `X` is a nonempty Baire `T₁` space without
  isolated points and `D` is countable and dense, then the spike space is not countably
  metacompact.

The *Cantor spike space* `CantorSpike` is the spike space of the Cantor set `ℕ → Bool` over the
range of a dense sequence. It is second countable (so hereditarily separable, hereditarily
Lindelöf and with a σ-locally finite base), totally separated (so Hausdorff) and semiregular, but
it is neither regular nor countably metacompact (so not metacompact).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The spike space of a topological space `X` over a set `D`: the points of `X` together with a
sequence of isolated points converging to each point of `D`, where the neighbourhoods of a point
omit the other points of `D`. -/
inductive SpikeSpace (D : Set X) : Type u
  /-- A point of the original space. -/
  | pt : X → SpikeSpace D
  /-- The `k`-th spike at the point `d` of `D`. -/
  | spike : D → ℕ → SpikeSpace D

namespace SpikeSpace

variable {D : Set X} {V W : Set X}

instance : TopologicalSpace (SpikeSpace D) where
  IsOpen O := (∀ x, pt x ∈ O → ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∉ D → pt y ∈ O) ∧
    ∀ d : D, pt (d : X) ∈ O → ∃ m, ∀ k ≥ m, spike d k ∈ O
  isOpen_univ := ⟨fun x _ ↦ ⟨univ, isOpen_univ, mem_univ x, fun _ _ _ ↦ mem_univ _⟩,
    fun _ _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter := by
    rintro s t ⟨hs1, hs2⟩ ⟨ht1, ht2⟩
    refine ⟨fun x hx ↦ ?_, fun d hd ↦ ?_⟩
    · obtain ⟨V, hV, hxV, hVs⟩ := hs1 x hx.1
      obtain ⟨W, hW, hxW, hWt⟩ := ht1 x hx.2
      exact ⟨V ∩ W, hV.inter hW, ⟨hxV, hxW⟩, fun y hy hyD ↦ ⟨hVs y hy.1 hyD, hWt y hy.2 hyD⟩⟩
    · obtain ⟨m, hm⟩ := hs2 d hd.1
      obtain ⟨n, hn⟩ := ht2 d hd.2
      exact ⟨max m n, fun k hk ↦ ⟨hm k (le_trans (le_max_left _ _) hk),
        hn k (le_trans (le_max_right _ _) hk)⟩⟩
  isOpen_sUnion := by
    intro S hS
    refine ⟨fun x hx ↦ ?_, fun d hd ↦ ?_⟩
    · obtain ⟨s, hsS, hxs⟩ := hx
      obtain ⟨V, hV, hxV, hVs⟩ := (hS s hsS).1 x hxs
      exact ⟨V, hV, hxV, fun y hy hyD ↦ ⟨s, hsS, hVs y hy hyD⟩⟩
    · obtain ⟨s, hsS, hxs⟩ := hd
      obtain ⟨m, hm⟩ := (hS s hsS).2 d hxs
      exact ⟨m, fun k hk ↦ ⟨s, hsS, hm k hk⟩⟩

/-- A set is open in the spike space when each of its points of `X` has a neighbourhood in `X`
whose points outside `D` belong to the set, and it contains a tail of the spikes at each of its
points of `D`. -/
theorem isOpen_iff {O : Set (SpikeSpace D)} :
    IsOpen O ↔ (∀ x, pt x ∈ O → ∃ V, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, y ∉ D → pt y ∈ O) ∧
      ∀ d : D, pt (d : X) ∈ O → ∃ m, ∀ k ≥ m, spike d k ∈ O :=
  Iff.rfl

/-- The projection of the spike space onto the original space, sending each spike to the point
it is attached to. -/
def proj : SpikeSpace D → X
  | pt x => x
  | spike d _ => d

omit [TopologicalSpace X] in
/-- The projection fixes the points of the original space. -/
@[simp] theorem proj_pt (x : X) : proj (pt x : SpikeSpace D) = x := rfl

omit [TopologicalSpace X] in
/-- The projection sends a spike to the point it is attached to. -/
@[simp] theorem proj_spike (d : D) (k : ℕ) : proj (spike d k) = d := rfl

/-- The projection of the spike space onto the original space is continuous. -/
theorem continuous_proj : Continuous (proj : SpikeSpace D → X) :=
  continuous_def.2 fun V hV ↦ isOpen_iff.2
    ⟨fun _ hx ↦ ⟨V, hV, hx, fun _ hy _ ↦ hy⟩, fun _ hd ↦ ⟨0, fun _ _ ↦ hd⟩⟩

/-- Every spike is an isolated point. -/
theorem isOpen_singleton_spike (d : D) (k : ℕ) : IsOpen ({spike d k} : Set (SpikeSpace D)) :=
  isOpen_iff.2 ⟨fun _ hx ↦ (nomatch mem_singleton_iff.1 hx),
    fun _ hd ↦ (nomatch mem_singleton_iff.1 hd)⟩

/-- Every spike is a closed point. -/
theorem isClosed_singleton_spike (d : D) (k : ℕ) :
    IsClosed ({spike d k} : Set (SpikeSpace D)) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun x _ ↦ ⟨univ, isOpen_univ, mem_univ x,
    fun y _ _ hy ↦ (nomatch mem_singleton_iff.1 hy)⟩, fun d' _ ↦ ⟨k + 1, fun j hj hmem ↦ ?_⟩⟩)
  have h : j = k := (spike.inj (mem_singleton_iff.1 hmem)).2
  omega

/-- A spike in the closure of a set belongs to the set. -/
theorem spike_mem_of_mem_closure {G : Set (SpikeSpace D)} {d : D} {k : ℕ}
    (h : spike d k ∈ closure G) : spike d k ∈ G := by
  obtain ⟨p, hp, hpG⟩ := mem_closure_iff.1 h _ (isOpen_singleton_spike d k) (mem_singleton _)
  rwa [mem_singleton_iff.1 hp] at hpG

/-- Every set of points of `D` is closed in the spike space. -/
theorem isClosed_image_pt {E : Set X} (hE : E ⊆ D) :
    IsClosed (pt '' E : Set (SpikeSpace D)) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun x _ ↦ ⟨univ, isOpen_univ, mem_univ x,
    fun y _ hyD ↦ ?_⟩, fun d _ ↦ ⟨0, fun k _ ↦ ?_⟩⟩)
  · rintro ⟨z, hz, hzy⟩
    exact hyD (pt.inj hzy ▸ hE hz)
  · rintro ⟨z, -, hz⟩
    exact nomatch hz

/-- The points of an open set of `X` that lie outside `D`, as a subset of the spike space. -/
def irr (D : Set X) (V : Set X) : Set (SpikeSpace D) :=
  {p | match p with
    | pt x => x ∈ V ∧ x ∉ D
    | spike _ _ => False}

/-- The basic neighbourhood of a point `d` of `D`: the point itself, the points of `V` outside
`D`, and the spikes at `d` from the `m`-th onwards. -/
def basic (V : Set X) (d : D) (m : ℕ) : Set (SpikeSpace D) :=
  {p | match p with
    | pt x => x = d ∨ (x ∈ V ∧ x ∉ D)
    | spike d' k => d' = d ∧ m ≤ k}

/-- The points outside `D` of an open set of `X` form an open set of the spike space. -/
theorem isOpen_irr (hV : IsOpen V) : IsOpen (irr D V) :=
  isOpen_iff.2 ⟨fun _ hx ↦ ⟨V, hV, hx.1, fun _ hy hyD ↦ ⟨hy, hyD⟩⟩,
    fun d hd ↦ absurd d.property hd.2⟩

/-- The basic neighbourhoods of the points of `D` are open. -/
theorem isOpen_basic (hV : IsOpen V) {d : D} (hd : (d : X) ∈ V) (m : ℕ) :
    IsOpen (basic V d m) := by
  refine isOpen_iff.2 ⟨fun x hx ↦ ?_, fun d' hd' ↦ ?_⟩
  · have hxV : x ∈ V := by
      rcases hx with rfl | hx
      exacts [hd, hx.1]
    exact ⟨V, hV, hxV, fun y hy hyD ↦ Or.inr ⟨hy, hyD⟩⟩
  · rcases hd' with h | h
    · exact ⟨m, fun k hk ↦ ⟨Subtype.ext h, hk⟩⟩
    · exact absurd d'.property h.2

omit [TopologicalSpace X] in
/-- The set of points outside `D` of a set `V` is monotone in `V`. -/
theorem irr_mono (h : V ⊆ W) : irr D V ⊆ irr D W := by
  rintro (x | ⟨d, k⟩) hp
  · exact ⟨h hp.1, hp.2⟩
  · exact hp

omit [TopologicalSpace X] in
/-- The basic neighbourhoods of a point of `D` are monotone in the set `V`. -/
theorem basic_mono (h : V ⊆ W) (d : D) (m : ℕ) : basic V d m ⊆ basic W d m := by
  rintro (x | ⟨d', k⟩) hp
  · exact hp.imp_right fun hx ↦ ⟨h hx.1, hx.2⟩
  · exact hp

omit [TopologicalSpace X] in
/-- The points of `V` outside `D` lie over `V`. -/
theorem irr_subset_preimage_proj : irr D V ⊆ proj ⁻¹' V := by
  rintro (x | ⟨d, k⟩) hp
  · exact hp.1
  · exact hp.elim

omit [TopologicalSpace X] in
/-- A basic neighbourhood of a point of `V ∩ D` lies over `V`. -/
theorem basic_subset_preimage_proj {d : D} (hd : (d : X) ∈ V) (m : ℕ) :
    basic V d m ⊆ proj ⁻¹' V := by
  rintro (x | ⟨d', k⟩) hp
  · rcases hp with rfl | hx
    exacts [hd, hx.1]
  · obtain ⟨rfl, -⟩ := hp
    exact hd

/-- Every open set of the spike space containing a point `x` of `X` contains the points outside
`D` of a neighbourhood of `x`. -/
theorem exists_irr_subset {O : Set (SpikeSpace D)} (hO : IsOpen O) {x : X} (hx : pt x ∈ O) :
    ∃ V, IsOpen V ∧ x ∈ V ∧ irr D V ⊆ O := by
  obtain ⟨V, hV, hxV, h⟩ := (isOpen_iff.1 hO).1 x hx
  refine ⟨V, hV, hxV, ?_⟩
  rintro (y | ⟨d, k⟩) hy
  · exact h y hy.1 hy.2
  · exact hy.elim

/-- Every open set of the spike space containing a point `d` of `D` contains a basic
neighbourhood of `d`. -/
theorem exists_basic_subset {O : Set (SpikeSpace D)} (hO : IsOpen O) {d : D}
    (hd : pt (d : X) ∈ O) : ∃ V, IsOpen V ∧ (d : X) ∈ V ∧ ∃ m, basic V d m ⊆ O := by
  obtain ⟨V, hV, hdV, h⟩ := (isOpen_iff.1 hO).1 d hd
  obtain ⟨m, hm⟩ := (isOpen_iff.1 hO).2 d hd
  refine ⟨V, hV, hdV, m, ?_⟩
  rintro (y | ⟨d', k⟩) hy
  · rcases hy with rfl | hy
    · exact hd
    · exact h y hy.1 hy.2
  · obtain ⟨rfl, hk⟩ := hy
    exact hm k hk

/-- If the complement of `D` is dense, every point of an open set `V` of `X` lies in the closure
of the points of `V` outside `D`, also in the spike space. -/
theorem pt_mem_closure_irr (hDc : Dense Dᶜ) (hV : IsOpen V) {x : X} (hx : x ∈ V) :
    pt x ∈ closure (irr D V) := by
  refine mem_closure_iff.2 fun O hO hxO ↦ ?_
  obtain ⟨W, hW, hxW, hWO⟩ := exists_irr_subset hO hxO
  obtain ⟨z, hz, hzD⟩ := hDc.inter_open_nonempty (W ∩ V) (hW.inter hV) ⟨x, hxW, hx⟩
  exact ⟨pt z, hWO ⟨hz.1, hzD⟩, hz.2, hzD⟩

/-! ### Separation -/

/-- The spike space of a totally separated space is totally separated. -/
theorem totallySeparatedSpace [TotallySeparatedSpace X] :
    TotallySeparatedSpace (SpikeSpace D) := by
  have hspike : ∀ (d : D) (k : ℕ), IsClopen ({spike d k} : Set (SpikeSpace D)) := fun d k ↦
    ⟨isClosed_singleton_spike d k, isOpen_singleton_spike d k⟩
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun p q hpq ↦ ?_
  by_cases h : proj p = proj q
  · rcases p with x | ⟨d, k⟩
    · rcases q with y | ⟨d', k'⟩
      · exact absurd (congrArg pt h) hpq
      · exact ⟨{spike d' k'}ᶜ, (hspike d' k').compl, hpq, fun hq ↦ hq (mem_singleton _)⟩
    · exact ⟨{spike d k}, hspike d k, mem_singleton _, fun hq ↦ hpq (mem_singleton_iff.1 hq).symm⟩
  · obtain ⟨U, hU, hpU, hqU⟩ := exists_isClopen_of_totally_separated h
    exact ⟨proj ⁻¹' U, hU.preimage continuous_proj, hpU, hqU⟩

/-! ### Semiregularity -/

/-- If `V` is regular open in `X`, the complement of `D` is dense and `G` lies over `V`, then a
point of `X` in the interior of the closure of `G` lies in `V`. -/
theorem mem_of_pt_mem_interior_closure {G : Set (SpikeSpace D)} (hDc : Dense Dᶜ)
    (hV : interior (closure V) = V) (hG : G ⊆ proj ⁻¹' V) {x : X}
    (hx : pt x ∈ interior (closure G)) : x ∈ V := by
  obtain ⟨W, hW, hxW, hWI⟩ := exists_irr_subset isOpen_interior hx
  have hcl : closure G ⊆ proj ⁻¹' closure V :=
    closure_minimal (hG.trans (preimage_mono subset_closure))
      (isClosed_closure.preimage continuous_proj)
  have hWV : W ⊆ closure V := by
    refine (hDc.open_subset_closure_inter hW).trans (closure_minimal ?_ isClosed_closure)
    rintro z ⟨hzW, hzD⟩
    exact hcl (interior_subset (hWI (show pt z ∈ irr D W from ⟨hzW, hzD⟩)))
  rw [← hV]
  exact mem_interior.2 ⟨W, hWV, hW, hxW⟩

/-- Over a regular open set, the set of points outside `D` is regular open in the spike space. -/
theorem interior_closure_irr (hDc : Dense Dᶜ) (hV : interior (closure V) = V) :
    interior (closure (irr D V)) = irr D V := by
  have hVo : IsOpen V := hV ▸ isOpen_interior
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_irr hVo))
  rintro (x | ⟨d, k⟩) hp
  · have hxV := mem_of_pt_mem_interior_closure hDc hV irr_subset_preimage_proj hp
    refine ⟨hxV, fun hxD ↦ ?_⟩
    obtain ⟨m, hm⟩ := (isOpen_iff.1 isOpen_interior).2 ⟨x, hxD⟩ hp
    exact spike_mem_of_mem_closure (interior_subset (hm m le_rfl))
  · exact spike_mem_of_mem_closure (interior_subset hp)

/-- Over a regular open set, the basic neighbourhoods of the points of `D` are regular open in
the spike space. -/
theorem interior_closure_basic (hDc : Dense Dᶜ) (hV : interior (closure V) = V) {d : D}
    (hd : (d : X) ∈ V) (m : ℕ) : interior (closure (basic V d m)) = basic V d m := by
  have hVo : IsOpen V := hV ▸ isOpen_interior
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_basic hVo hd m))
  rintro (x | ⟨d', k⟩) hp
  · have hxV := mem_of_pt_mem_interior_closure hDc hV (basic_subset_preimage_proj hd m) hp
    by_cases hxD : x ∈ D
    · obtain ⟨m', hm'⟩ := (isOpen_iff.1 isOpen_interior).2 ⟨x, hxD⟩ hp
      have h : (⟨x, hxD⟩ : D) = d ∧ m ≤ m' :=
        spike_mem_of_mem_closure (interior_subset (hm' m' le_rfl))
      exact Or.inl (congrArg Subtype.val h.1)
    · exact Or.inr ⟨hxV, hxD⟩
  · exact spike_mem_of_mem_closure (interior_subset hp)

/-- The spike space of a semiregular space over a set with dense complement is semiregular. -/
theorem semiregularSpace [SemiregularSpace X] (hDc : Dense Dᶜ) :
    SemiregularSpace (SpikeSpace D) := by
  have hB := SemiregularSpace.isTopologicalBasis (X := X)
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun p O hp hO ↦ ?_⟩
  · rw [← (show interior (closure s) = s from hs)]
    exact isOpen_interior
  · rcases p with x | ⟨d, k⟩
    · by_cases hxD : x ∈ D
      · obtain ⟨V, hV, hdV, m, hsub⟩ := exists_basic_subset hO (d := ⟨x, hxD⟩) hp
        obtain ⟨W, hW, hxW, hWV⟩ := hB.exists_subset_of_mem_open hdV hV
        exact ⟨basic W ⟨x, hxD⟩ m, interior_closure_basic hDc hW hxW m, Or.inl rfl,
          (basic_mono hWV _ m).trans hsub⟩
      · obtain ⟨V, hV, hxV, hsub⟩ := exists_irr_subset hO hp
        obtain ⟨W, hW, hxW, hWV⟩ := hB.exists_subset_of_mem_open hxV hV
        exact ⟨irr D W, interior_closure_irr hDc hW, ⟨hxW, hxD⟩, (irr_mono hWV).trans hsub⟩
    · refine ⟨{spike d k}, ?_, mem_singleton _, singleton_subset_iff.2 hp⟩
      change interior (closure {spike d k}) = {spike d k}
      rw [(isClosed_singleton_spike d k).closure_eq, (isOpen_singleton_spike d k).interior_eq]

/-! ### Countability -/

/-- The spike space of a second countable space over a countable set is second countable. -/
theorem secondCountableTopology [SecondCountableTopology X] (hD : D.Countable) :
    SecondCountableTopology (SpikeSpace D) := by
  have := hD.to_subtype
  have := (countable_countableBasis X).to_subtype
  let B : Set (Set (SpikeSpace D)) :=
    (range (fun q : D × ℕ ↦ ({spike q.1 q.2} : Set (SpikeSpace D))) ∪
      range (fun V : countableBasis X ↦ irr D (V : Set X))) ∪
    {s | ∃ V ∈ countableBasis X, ∃ d : D, ∃ m : ℕ, (d : X) ∈ V ∧ s = basic V d m}
  have hBc : B.Countable := by
    refine ((countable_range _).union (countable_range _)).union ?_
    refine (countable_range
      (fun q : countableBasis X × D × ℕ ↦ basic (q.1 : Set X) q.2.1 q.2.2)).mono ?_
    rintro s ⟨V, hV, d, m, -, rfl⟩
    exact ⟨⟨⟨V, hV⟩, d, m⟩, rfl⟩
  have hB : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro s ((⟨q, rfl⟩ | ⟨V, rfl⟩) | ⟨V, hV, d, m, hd, rfl⟩)
      · exact isOpen_singleton_spike _ _
      · exact isOpen_irr (isOpen_of_mem_countableBasis V.property)
      · exact isOpen_basic (isOpen_of_mem_countableBasis hV) hd m
    · rintro (x | ⟨d, k⟩) O hp hO
      · by_cases hxD : x ∈ D
        · obtain ⟨V, hV, hdV, m, hsub⟩ := exists_basic_subset hO (d := ⟨x, hxD⟩) hp
          obtain ⟨W, hW, hxW, hWV⟩ :=
            (isBasis_countableBasis X).exists_subset_of_mem_open hdV hV
          exact ⟨_, Or.inr ⟨W, hW, ⟨x, hxD⟩, m, hxW, rfl⟩, Or.inl rfl,
            (basic_mono hWV _ m).trans hsub⟩
        · obtain ⟨V, hV, hxV, hsub⟩ := exists_irr_subset hO hp
          obtain ⟨W, hW, hxW, hWV⟩ :=
            (isBasis_countableBasis X).exists_subset_of_mem_open hxV hV
          exact ⟨_, Or.inl (Or.inr ⟨⟨W, hW⟩, rfl⟩), ⟨hxW, hxD⟩, (irr_mono hWV).trans hsub⟩
      · exact ⟨_, Or.inl (Or.inl ⟨(d, k), rfl⟩), mem_singleton _, singleton_subset_iff.2 hp⟩
  exact hB.secondCountableTopology hBc

/-! ### Failure of regularity and of countable metacompactness -/

/-- If the complement of `D` is dense and some point of `D` is a limit of other points of `D`,
then the spike space is not regular: the closure of every neighbourhood of that point contains
other points of `D`. -/
theorem not_regularSpace (hDc : Dense Dᶜ) {d : X} (hd : d ∈ D) (hacc : d ∈ closure (D \ {d})) :
    ¬RegularSpace (SpikeSpace D) := by
  intro hreg
  have hG : basic univ ⟨d, hd⟩ 0 ∈ 𝓝 (pt d : SpikeSpace D) :=
    (isOpen_basic isOpen_univ (mem_univ _) 0).mem_nhds (Or.inl rfl)
  obtain ⟨C, ⟨hC, hCc⟩, hCG⟩ := (closed_nhds_basis (pt d : SpikeSpace D)).mem_iff.1 hG
  obtain ⟨V, hV, hdV, hVC⟩ := exists_irr_subset isOpen_interior (mem_interior_iff_mem_nhds.2 hC)
  obtain ⟨d', hd'V, hd'D, hne⟩ := mem_closure_iff.1 hacc V hV hdV
  have h1 : pt d' ∈ closure (irr D V) := pt_mem_closure_irr hDc hV hd'V
  have h2 : pt d' ∈ C := hCc.closure_subset_iff.2 (hVC.trans interior_subset) h1
  rcases hCG h2 with h | h
  · exact hne h
  · exact h.2 hd'D

/-- If `X` is a nonempty Baire `T₁` space without isolated points and `D` is countable and
dense, the spike space is not countably metacompact: a decreasing sequence of cofinite subsets
of `D` with empty intersection consists of closed sets, but any open sets containing them have
a common point outside `D`. -/
theorem not_countablyMetacompactSpace [T1Space X] [BaireSpace X] [Nonempty X]
    [PerfectSpace X] (hD : D.Countable) (hDd : Dense D) :
    ¬CountablyMetacompactSpace (SpikeSpace D) := by
  intro hcm
  obtain ⟨g, hg⟩ := hD.exists_eq_range hDd.nonempty
  let F : ℕ → Set (SpikeSpace D) := fun n ↦ pt '' (D \ g '' Iio n)
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ isClosed_image_pt sdiff_subset
  have hFm : Antitone F := fun m n hmn ↦
    image_mono (sdiff_subset_sdiff_right (image_mono (Iio_subset_Iio hmn)))
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_
    obtain ⟨y, hy, rfl⟩ := mem_iInter.1 hp 0
    obtain ⟨i, rfl⟩ : y ∈ range g := hg ▸ hy.1
    obtain ⟨z, hz, hzy⟩ := mem_iInter.1 hp (i + 1)
    exact hz.2 ⟨i, Nat.lt_succ_self i, (pt.inj hzy).symm⟩
  obtain ⟨U, hUo, hFU, hU⟩ := exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hF
  let V : ℕ → Set X := fun n ↦ ⋃₀ {W | IsOpen W ∧ irr D W ⊆ U n}
  have hVo : ∀ n, IsOpen (V n) := fun n ↦ isOpen_sUnion fun W hW ↦ hW.1
  have hVd : ∀ n, Dense (V n) := fun n ↦ by
    refine (hDd.sdiff_finite ((finite_Iio n).image g)).mono fun y hy ↦ ?_
    obtain ⟨W, hW, hyW, hWU⟩ := exists_irr_subset (hUo n) (hFU n (mem_image_of_mem pt hy))
    exact ⟨W, ⟨hW, hWU⟩, hyW⟩
  have hdense : Dense (⋂ n, V n ∩ {g n}ᶜ) :=
    dense_iInter_of_isOpen_nat (fun n ↦ (hVo n).inter isOpen_compl_singleton)
      fun n ↦ (hVd n).inter_of_isOpen_left (dense_compl_singleton (g n)) (hVo n)
  obtain ⟨x, hx⟩ := hdense.nonempty
  have hxD : x ∉ D := by
    rw [hg]
    rintro ⟨n, rfl⟩
    exact (mem_iInter.1 hx n).2 rfl
  have hmem : pt x ∈ ⋂ n, U n := mem_iInter.2 fun n ↦ by
    obtain ⟨W, ⟨-, hWU⟩, hxW⟩ := (mem_iInter.1 hx n).1
    exact hWU ⟨hxW, hxD⟩
  rw [hU] at hmem
  exact hmem

end SpikeSpace

/-! ### The Cantor spike space -/

/-- A countable dense subset of the Cantor set: the range of a dense sequence. -/
noncomputable def cantorDense : Set (ℕ → Bool) := range (denseSeq (ℕ → Bool))

/-- The chosen dense subset of the Cantor set is countable. -/
theorem countable_cantorDense : cantorDense.Countable := countable_range _

/-- The chosen subset of the Cantor set is dense. -/
theorem dense_cantorDense : Dense cantorDense := denseRange_denseSeq _

/-- The complement of the chosen countable dense subset of the Cantor set is dense. -/
theorem dense_compl_cantorDense : Dense cantorDenseᶜ :=
  Set.Countable.dense_compl_of_baireSpace countable_cantorDense

/-- The Cantor spike space: the Cantor set in which the points of a countable dense set `D` are
removed from the neighbourhoods of all other points, with a sequence of isolated points
converging to each point of `D`. -/
abbrev CantorSpike : Type := SpikeSpace cantorDense

namespace CantorSpike

instance : SecondCountableTopology CantorSpike :=
  SpikeSpace.secondCountableTopology countable_cantorDense

instance : TotallySeparatedSpace CantorSpike := SpikeSpace.totallySeparatedSpace

instance : SemiregularSpace CantorSpike := SpikeSpace.semiregularSpace dense_compl_cantorDense

instance : HereditarilySeparableSpace CantorSpike :=
  CompactHausdorff.secondCountable_hereditarilySeparable

/-- The Cantor spike space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace CantorSpike :=
  SpikeSpace.not_countablyMetacompactSpace countable_cantorDense dense_cantorDense

/-- The Cantor spike space is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace CantorSpike := fun _ ↦
  not_countablyMetacompactSpace inferInstance

/-- The Cantor spike space is not regular. -/
theorem not_regularSpace : ¬RegularSpace CantorSpike := by
  have hd : denseSeq (ℕ → Bool) 0 ∈ cantorDense := mem_range_self 0
  refine SpikeSpace.not_regularSpace dense_compl_cantorDense hd ?_
  rw [(dense_cantorDense.sdiff_singleton _).closure_eq]
  exact mem_univ _

end CantorSpike

end TopologyByExample
