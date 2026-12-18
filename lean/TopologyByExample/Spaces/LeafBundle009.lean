/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finsupp.Pointwise
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import all TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.EmbeddedArcs
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.SeparationMore
import Mathlib.Tactic.Lemma

/-!
# `TopologyByExample.Spaces.LeafBundle009`

Sparse DAG bundle of 8 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CountableDenseExtensionBingExampleH
section _Consolidated_001

/-!
# The countable dense extension of a space

For a space `Z`, the *countable dense extension* `CountableDenseExtension Z` is the set `Z ⊕ ℕ` in
which a set is open when its trace on `Z` is open in `Z` and, if that trace is nonempty, its trace
on `ℕ` is cofinite. The points of `ℕ` are isolated, they form a dense set, and `Z` is a subspace.
Every point of `ℕ` converges to every point of `Z`.

For `Z` a nonempty `G_δ` space the extension is a `G_δ` space, and it has a nontrivial convergent
sequence. If `Z` is T₁ the extension is T₁; if `Z` has two points it is not Hausdorff, not KC,
not `k₂`-Hausdorff (nor `k₁`-Hausdorff), not anticompact and not countable dense homogeneous.
It is separable with a countable `π`-base, and countable tightness fails if it fails in `Z`.
With `Z` Bing's Example H these are the properties of the brief.

## Main results

* `CountableDenseExtension.t1Space`, `gDeltaSpace`, `separableSpace`, `countablePiWeight`,
  `hasNontrivialConvergentSequence`
* `CountableDenseExtension.not_t2Space`, `not_kcSpace`, `not_kTwoHausdorff`, `not_anticompactSpace`,
  `not_countableDenseHomogeneousSpace`, `not_countablyTightSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

/-- The countable dense extension of `Z`: the space `Z ⊕ ℕ` in which a set is open when its trace
on `Z` is open and, if that trace is nonempty, its trace on `ℕ` is cofinite. -/
def CountableDenseExtension (Z : Type u) : Type u := Z ⊕ ℕ

namespace CountableDenseExtension

variable {Z : Type u}

/-- The point of the extension coming from `Z`. -/
def ofZ (z : Z) : CountableDenseExtension Z := Sum.inl z

/-- The isolated point of the extension with index `n`. -/
def ofNat (n : ℕ) : CountableDenseExtension Z := Sum.inr n

lemma ofZ_injective : Function.Injective (ofZ : Z → CountableDenseExtension Z) :=
  fun _ _ h ↦ Sum.inl_injective h

lemma ofNat_injective : Function.Injective (ofNat : ℕ → CountableDenseExtension Z) :=
  fun _ _ h ↦ Sum.inr_injective h

/-- Induction on points of the extension. -/
lemma ind {P : CountableDenseExtension Z → Prop} (hz : ∀ z, P (ofZ z)) (hn : ∀ n, P (ofNat n))
    (x : CountableDenseExtension Z) : P x := by
  rcases x with z | n
  · exact hz z
  · exact hn n

lemma ofZ_ne_ofNat (z : Z) (n : ℕ) : (ofZ z : CountableDenseExtension Z) ≠ ofNat n :=
  fun h ↦ Sum.inl_ne_inr h

@[simp] lemma ofZ_ne_ofNat' (z : Z) (n : ℕ) : (ofZ z : CountableDenseExtension Z) = ofNat n ↔
    False := iff_false_intro (ofZ_ne_ofNat z n)

@[simp] lemma ofNat_ne_ofZ (n : ℕ) (z : Z) : (ofNat n : CountableDenseExtension Z) = ofZ z ↔
    False := iff_false_intro (ofZ_ne_ofNat z n).symm

@[simp] lemma ofZ_inj {z w : Z} : (ofZ z : CountableDenseExtension Z) = ofZ w ↔ z = w :=
  ofZ_injective.eq_iff

@[simp] lemma ofNat_inj {n m : ℕ} : (ofNat n : CountableDenseExtension Z) = ofNat m ↔ n = m :=
  ofNat_injective.eq_iff

/-- The trace of a set on `Z`. -/
def trZ (s : Set (CountableDenseExtension Z)) : Set Z := {z | ofZ z ∈ s}

/-- The trace of a set on the isolated points. -/
def trN (s : Set (CountableDenseExtension Z)) : Set ℕ := {n | ofNat n ∈ s}

@[simp] lemma mem_trZ {s : Set (CountableDenseExtension Z)} {z : Z} : z ∈ trZ s ↔ ofZ z ∈ s :=
  Iff.rfl

@[simp] lemma mem_trN {s : Set (CountableDenseExtension Z)} {n : ℕ} : n ∈ trN s ↔ ofNat n ∈ s :=
  Iff.rfl

/-- The set with trace `V` on `Z` and trace `T` on the isolated points. -/
def mk (V : Set Z) (T : Set ℕ) : Set (CountableDenseExtension Z) := ofZ '' V ∪ ofNat '' T

@[simp] lemma trZ_mk (V : Set Z) (T : Set ℕ) : trZ (mk V T) = V := by
  ext z
  simp only [mk, mem_trZ, mem_union, mem_image]
  constructor
  · rintro (⟨w, hw, e⟩ | ⟨k, _, e⟩)
    · exact ofZ_injective e ▸ hw
    · exact absurd e.symm (ofZ_ne_ofNat z k)
  · exact fun h ↦ Or.inl ⟨z, h, rfl⟩

@[simp] lemma trN_mk (V : Set Z) (T : Set ℕ) : trN (mk V T) = T := by
  ext n
  simp only [mk, mem_trN, mem_union, mem_image]
  constructor
  · rintro (⟨w, _, e⟩ | ⟨k, hk, e⟩)
    · exact absurd e (ofZ_ne_ofNat w n)
    · exact ofNat_injective e ▸ hk
  · exact fun h ↦ Or.inr ⟨n, h, rfl⟩

variable [TopologicalSpace Z]

instance instTopologicalSpace : TopologicalSpace (CountableDenseExtension Z) where
  IsOpen s := IsOpen (trZ s) ∧ ((trZ s).Nonempty → (trN s)ᶜ.Finite)
  isOpen_univ := by
    refine ⟨?_, by simp only [trN, mem_univ, ofPred_true, compl_univ, finite_empty, implies_true]⟩
    have : trZ (univ : Set (CountableDenseExtension Z)) = univ := by ext; simp only [mem_trZ,
        mem_univ]
    rw [this]; exact isOpen_univ
  isOpen_inter s t hs ht := by
    have e1 : trZ (s ∩ t) = trZ s ∩ trZ t := by ext; simp only [mem_trZ, mem_inter_iff]
    have e2 : trN (s ∩ t) = trN s ∩ trN t := by ext; simp only [mem_trN, mem_inter_iff]
    refine ⟨by rw [e1]; exact hs.1.inter ht.1, fun h ↦ ?_⟩
    rw [e1] at h
    have h1 : (trZ s).Nonempty := h.mono inter_subset_left
    have h2 : (trZ t).Nonempty := h.mono inter_subset_right
    rw [e2, compl_inter]
    exact (hs.2 h1).union (ht.2 h2)
  isOpen_sUnion S hS := by
    have e1 : trZ (⋃₀ S) = ⋃ t ∈ S, trZ t := by ext; simp only [trZ, mem_sUnion, mem_ofPred_eq,
        mem_iUnion, exists_prop]
    refine ⟨by rw [e1]; exact isOpen_biUnion fun t ht ↦ (hS t ht).1, fun h ↦ ?_⟩
    rw [e1] at h
    obtain ⟨z, hz⟩ := h
    simp only [mem_iUnion] at hz
    obtain ⟨t, ht, hzt⟩ := hz
    refine ((hS t ht).2 ⟨z, hzt⟩).subset ?_
    intro n hn hn'
    exact hn ⟨t, ht, hn'⟩

lemma isOpen_iff {s : Set (CountableDenseExtension Z)} :
    IsOpen s ↔ IsOpen (trZ s) ∧ ((trZ s).Nonempty → (trN s)ᶜ.Finite) := Iff.rfl

lemma isOpen_singleton_ofNat (n : ℕ) : IsOpen ({ofNat n} : Set (CountableDenseExtension Z)) := by
  refine isOpen_iff.2 ⟨?_, fun ⟨z, hz⟩ ↦ ?_⟩
  · have : trZ ({ofNat n} : Set (CountableDenseExtension Z)) = ∅ := by
      ext z; simp only [mem_trZ, mem_singleton_iff, ofZ_ne_ofNat, mem_empty_iff_false]
    rw [this]; exact isOpen_empty
  · exact absurd hz (by simp [ofZ_ne_ofNat])

/-- Every open set meeting `Z` contains all but finitely many of the points `ofNat n`. -/
lemma finite_compl_of_mem {s : Set (CountableDenseExtension Z)} (hs : IsOpen s) {z : Z}
    (hz : ofZ z ∈ s) : (trN s)ᶜ.Finite :=
  hs.2 ⟨z, hz⟩

lemma exists_mem_ofNat {s : Set (CountableDenseExtension Z)} (hs : IsOpen s) {z : Z}
    (hz : ofZ z ∈ s) : ∃ N, ∀ n, N ≤ n → ofNat n ∈ s := by
  obtain ⟨N, hN⟩ := (finite_compl_of_mem hs hz).bddAbove
  refine ⟨N + 1, fun n hn ↦ ?_⟩
  by_contra h
  have := hN (show n ∈ (trN s)ᶜ from h)
  omega

/-- The isolated points converge to each point of `Z`. -/
theorem tendsto_ofNat (z : Z) : Tendsto (ofNat : ℕ → CountableDenseExtension Z) atTop
    (𝓝 (ofZ z)) := by
  intro s hs
  obtain ⟨t, hts, ht, hzt⟩ := mem_nhds_iff.1 hs
  obtain ⟨N, hN⟩ := exists_mem_ofNat ht hzt
  rw [mem_map, mem_atTop_sets]
  exact ⟨N, fun n hn ↦ hts (hN n hn)⟩

/-- The inclusion of `Z` is an embedding. -/
theorem isEmbedding_ofZ : IsEmbedding (ofZ : Z → CountableDenseExtension Z) := by
  refine ⟨⟨le_antisymm (fun U hU ↦ ?_) (fun U hU ↦ ?_)⟩, ofZ_injective⟩
  · obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    exact hV.1
  · refine isOpen_induced_iff.2 ⟨mk U univ, isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩, ?_⟩
    · simpa only [trZ_mk] using hU
    · simp only [trN_mk, compl_univ, finite_empty]
    · ext z
      have : z ∈ trZ (mk U univ) ↔ z ∈ U := by rw [trZ_mk]
      exact this

lemma isOpen_compl_singleton_ofNat (n : ℕ) :
    IsOpen ({ofNat n} : Set (CountableDenseExtension Z))ᶜ := by
  refine isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
  · have : trZ ({ofNat n} : Set (CountableDenseExtension Z))ᶜ = univ := by
      ext z; simp only [mem_trZ, mem_compl_iff, mem_singleton_iff, ofZ_ne_ofNat, not_false_eq_true,
          mem_univ]
    rw [this]; exact isOpen_univ
  · have : (trN ({ofNat n} : Set (CountableDenseExtension Z))ᶜ)ᶜ = {n} := by
      ext m; simp only [mem_compl_iff, mem_trN, mem_singleton_iff, ofNat_injective.eq_iff,
          Decidable.not_not]
    rw [this]; exact finite_singleton n

instance t1Space [T1Space Z] : T1Space (CountableDenseExtension Z) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  induction x using ind with
  | hn n => exact isOpen_compl_singleton_ofNat n
  | hz z =>
  refine isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
  · have : trZ ({ofZ z} : Set (CountableDenseExtension Z))ᶜ = {z}ᶜ := by
      ext w; simp only [mem_trZ, mem_compl_iff, mem_singleton_iff, ofZ_injective.eq_iff]
    rw [this]; exact isOpen_compl_singleton
  · have : (trN ({ofZ z} : Set (CountableDenseExtension Z))ᶜ)ᶜ = ∅ := by
      ext m; simp only [trN, mem_compl_iff, mem_singleton_iff, ofNat_ne_ofZ, not_false_eq_true,
          ofPred_true, compl_univ, mem_empty_iff_false]
    rw [this]; exact finite_empty

/-- The extension of a space with two points is not Hausdorff. -/
theorem not_t2Space [Nontrivial Z] : ¬ T2Space (CountableDenseExtension Z) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Z
  exact hab (ofZ_injective (tendsto_nhds_unique (tendsto_ofNat a) (tendsto_ofNat b)))

/-- The isolated points are dense. -/
theorem dense_range_ofNat : Dense (range (ofNat : ℕ → CountableDenseExtension Z)) := by
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hx⟩
  induction x using ind with
  | hn n => exact ⟨ofNat n, hx, mem_range_self _⟩
  | hz z =>
    obtain ⟨N, hN⟩ := exists_mem_ofNat hU hx
    exact ⟨ofNat N, hN N le_rfl, mem_range_self _⟩

/-- The isolated points are dense, so the extension is separable. -/
instance separableSpace : SeparableSpace (CountableDenseExtension Z) :=
  ⟨⟨range ofNat, countable_range _, dense_range_ofNat⟩⟩

/-- The singletons of isolated points form a countable `π`-base. -/
instance countablePiWeight : CountablePiWeight (CountableDenseExtension Z) := by
  refine ⟨⟨range fun n ↦ ({ofNat n} : Set (CountableDenseExtension Z)), ⟨?_, ?_⟩,
    countable_range _⟩⟩
  · rintro b ⟨n, rfl⟩
    exact ⟨isOpen_singleton_ofNat n, singleton_nonempty _⟩
  · intro U hU ⟨x, hx⟩
    induction x using ind with
    | hn n => exact ⟨_, ⟨n, rfl⟩, by simpa only [singleton_subset_iff] using hx⟩
    | hz z =>
      obtain ⟨N, hN⟩ := exists_mem_ofNat hU hx
      exact ⟨_, ⟨N, rfl⟩, by simpa only [singleton_subset_iff] using hN N le_rfl⟩

/-- The extension of a nonempty space has a nontrivial convergent sequence. -/
instance hasNontrivialConvergentSequence [Nonempty Z] :
    HasNontrivialConvergentSequence (CountableDenseExtension Z) := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  exact ⟨⟨ofNat, ofZ z, ofNat_injective, tendsto_ofNat z⟩⟩

/-- The extension of a nonempty space is not anticompact: a sequence together with its limit is an
infinite compact set. -/
theorem not_anticompactSpace [Nonempty Z] : ¬ AnticompactSpace (CountableDenseExtension Z) := by
  intro h
  obtain ⟨z⟩ := ‹Nonempty Z›
  have hc := (tendsto_ofNat z).isCompact_insert_range
  have := h.finite_of_isCompact _ hc
  exact (infinite_range_of_injective (ofNat_injective (Z := Z)))
    (this.subset (subset_insert _ _))

/-- The extension of a space with two points is not KC. -/
theorem not_kcSpace [Nontrivial Z] : ¬ KCSpace (CountableDenseExtension Z) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Z
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := CountableDenseExtension Z)
  exact hab (ofZ_injective (this.eq_of_tendsto (tendsto_ofNat a) (tendsto_ofNat b)))

/-- The extension of a space with two points is not `k₂`-Hausdorff. -/
theorem not_kTwoHausdorff [Nontrivial Z] :
    ¬ CompactTests.KTwoHausdorff (CountableDenseExtension Z) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Z
  exact hab (ofZ_injective ((CompactTests.k2h_us (X := CountableDenseExtension Z)).eq_of_tendsto
    (tendsto_ofNat a) (tendsto_ofNat b)))

/-- The extension of a nonempty space is not countable dense homogeneous: a homeomorphism
preserves the set of isolated points, so it cannot carry the dense set of isolated points onto that
set together with a point of `Z`. -/
theorem not_countableDenseHomogeneousSpace [Nonempty Z] :
    ¬ CountableDenseHomogeneousSpace (CountableDenseExtension Z) := by
  intro h
  obtain ⟨z⟩ := ‹Nonempty Z›
  have hd' : Dense (insert (ofZ z) (range (ofNat : ℕ → CountableDenseExtension Z))) :=
    dense_range_ofNat.mono (subset_insert _ _)
  obtain ⟨e, he⟩ := h.out _ _ (countable_range _) dense_range_ofNat
    ((countable_range _).insert _) hd'
  have hmem : ofZ z ∈ e '' range (ofNat : ℕ → CountableDenseExtension Z) := by
    rw [he]; exact mem_insert _ _
  obtain ⟨x, ⟨n, rfl⟩, hx⟩ := hmem
  have hopen : IsOpen ({ofZ z} : Set (CountableDenseExtension Z)) := by
    have := e.isOpenMap _ (isOpen_singleton_ofNat (Z := Z) n)
    rwa [image_singleton, hx] at this
  have hfin := finite_compl_of_mem hopen (mem_singleton _)
  have hinf : (trN ({ofZ z} : Set (CountableDenseExtension Z)))ᶜ = (univ : Set ℕ) := by
    ext m; simp only [trN, mem_singleton_iff, ofNat_ne_ofZ, ofPred_false, compl_empty, mem_univ]
  rw [hinf] at hfin
  exact infinite_univ hfin

/-- If the space `Z` is not countably tight, neither is its extension, since `Z` is a
subspace. -/
theorem not_countablyTightSpace (h : ¬ CountablyTightSpace Z) :
    ¬ CountablyTightSpace (CountableDenseExtension Z) := fun hc ↦
  h (CompactHausdorff.countablyTight_of_isEmbedding (hct := hc) isEmbedding_ofZ)

/-- If `Z` is a `G_δ` space, so is its countable dense extension: a closed set `C` is the
intersection of the open sets `V_n ∪ (C ∩ ℕ ∪ [n, ∞))`, where `V_n` are open sets of `Z` with
intersection `C ∩ Z`. -/
instance gDeltaSpace [GDeltaSpace Z] : GDeltaSpace (CountableDenseExtension Z) := by
  refine ⟨fun C hC ↦ ?_⟩
  have hCz : IsClosed (trZ C) := hC.preimage isEmbedding_ofZ.continuous
  obtain ⟨V, hV, hCV⟩ := (GDeltaSpace.out hCz).eq_iInter_nat
  let W : ℕ → Set (CountableDenseExtension Z) := fun n ↦ mk (V n) (trN C ∪ Ici n)
  have hrepr : C = ⋂ n : ℕ, W n := by
    ext x
    induction x using ind with
    | hz z =>
      have h1 : ∀ n, ofZ z ∈ W n ↔ z ∈ V n := fun n ↦ by
        have : z ∈ trZ (W n) ↔ z ∈ V n := by simp only [W, trZ_mk]
        exact this
      simp only [mem_iInter, h1]
      have : ofZ z ∈ C ↔ z ∈ trZ C := Iff.rfl
      rw [this, hCV, mem_iInter]
    | hn m =>
      have h1 : ∀ n, ofNat m ∈ W n ↔ m ∈ trN C ∨ n ≤ m := fun n ↦ by
        have : m ∈ trN (W n) ↔ m ∈ trN C ∪ Ici n := by simp only [W, trN_mk]
        simpa only [mem_trN, mem_union, mem_Ici] using this
      simp only [mem_iInter, h1]
      constructor
      · intro hm n
        exact Or.inl hm
      · intro h
        rcases h (m + 1) with hk | hk
        · exact hk
        · omega
  rw [hrepr]
  refine IsGδ.iInter_of_isOpen fun n ↦ isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
  · simpa only [W, trZ_mk] using hV n
  · refine (finite_Iio n).subset fun m hm ↦ ?_
    by_contra hmn
    apply hm
    have : m ∈ trN (W n) ↔ m ∈ trN C ∪ Ici n := by simp only [W, trN_mk]
    exact this.2 (Or.inr (mem_Ici.2 (not_lt.1 hmn)))

end CountableDenseExtension

namespace CountableDenseExtensionBingExampleH

/-- The countable dense extension of Bing's Example H. -/
abbrev Space : Type := CountableDenseExtension BingExampleH.Space

instance : Nonempty Space := ⟨CountableDenseExtension.ofZ (Classical.arbitrary _)⟩

instance : Nontrivial Space :=
  ⟨⟨CountableDenseExtension.ofNat 0, CountableDenseExtension.ofNat 1, by simp⟩⟩

/-- The extension is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space Space := CountableDenseExtension.not_t2Space

/-- The extension is not anticompact. -/
theorem not_anticompactSpace : ¬ AnticompactSpace Space :=
  CountableDenseExtension.not_anticompactSpace

/-- The extension is not KC. -/
theorem not_kcSpace : ¬ KCSpace Space := CountableDenseExtension.not_kcSpace

/-- The extension is not `k₂`-Hausdorff. -/
theorem not_kTwoHausdorff : ¬ CompactTests.KTwoHausdorff Space :=
  CountableDenseExtension.not_kTwoHausdorff

/-- The extension is not `k₁`-Hausdorff. -/
theorem not_kOneHausdorff : ¬ CompactTests.KOneHausdorff Space := fun _ ↦
  not_kTwoHausdorff (CompactTests.k1h_k2h (X := Space))

/-- The extension is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace Space :=
  CountableDenseExtension.not_countableDenseHomogeneousSpace

/-- The extension is not countably tight, since Example H is not. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace Space :=
  CountableDenseExtension.not_countablyTightSpace BingSupport.h_not_tight

/-- The extension is a `G_δ` space, since Example H is perfectly normal. -/
theorem gDeltaSpace : GDeltaSpace Space :=
  have : GDeltaSpace BingExampleH.Space := GDeltaSpace.of_perfectlyNormal
  inferInstance

/-- The extension has countable `π`-weight. -/
theorem countablePiWeight : CountablePiWeight Space := inferInstance

/-- The extension has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := inferInstance

/-- The extension is separable. -/
theorem separableSpace : SeparableSpace Space := inferInstance

/-- The extension is T₁. -/
theorem t1Space : T1Space Space := inferInstance

end CountableDenseExtensionBingExampleH

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.EllentuckCompactness
section _Consolidated_002

/-!
# Compactness obstructions in the Ellentuck topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.Ellentuck

/-- Requiring membership of one natural number is an open condition. -/
theorem isOpen_mem (k : ℕ) : IsOpen {B : Ellentuck | k ∈ val B} := by
  intro B hB
  exact ⟨{k}, by simpa using (singleton_subset_iff.mpr hB), fun C hC ↦ hC.1 (by simp)⟩

/-- A nonempty basic set is not countably compact. -/
theorem not_isCountablyCompact_basic {s : Finset ℕ} {A : Set ℕ} (hne : (basic s A).Nonempty) :
    ¬ IsCountablyCompact (basic s A) := by
  classical
  intro hc
  let U : ℕ → Set Ellentuck := fun k ↦ {B | k ∉ s ∧ k ∈ val B}
  have hUo (k : ℕ) : IsOpen (U k) := by
    by_cases hk : k ∈ s
    · have he : U k = ∅ := by ext B; simp [U, hk]
      rw [he]; exact isOpen_empty
    · simpa [U, hk] using isOpen_mem k
  have hcover : basic s A ⊆ ⋃ k, U k := by
    intro B _
    obtain ⟨k, hkB, hks⟩ := (infinite_val B).exists_notMem_finite s.finite_toSet
    exact mem_iUnion.mpr ⟨k, hks, hkB⟩
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover hUo hcover
  obtain ⟨B, hsB, hBA⟩ := hne
  let C : Ellentuck := ⟨val B \ ((t \ s : Finset ℕ) : Set ℕ),
    (infinite_val B).sdiff (t \ s).finite_toSet⟩
  have hC : C ∈ basic s A := by
    refine ⟨fun k hk ↦ ⟨hsB hk, ?_⟩, sdiff_subset.trans hBA⟩
    intro h
    exact (Finset.mem_sdiff.mp h).2 hk
  obtain ⟨k, hkt, hku⟩ := mem_iUnion₂.mp (ht hC)
  exact hku.2.2 (Finset.mem_sdiff.mpr ⟨hkt, hku.1⟩)

/-- The Ellentuck space is not countably compact. -/
theorem not_countablyCompactSpace : ¬ CountablyCompactSpace Ellentuck := by
  intro h
  have he : basic ∅ (univ : Set ℕ) = (univ : Set Ellentuck) := by
    ext B; simp only [basic, Finset.coe_empty, empty_subset, subset_univ, and_self, ofPred_true,
        mem_univ]
  apply not_isCountablyCompact_basic (s := ∅) (A := univ)
    ⟨whole, by simp [basic]⟩
  rw [he]
  exact h.isCountablyCompact_univ

/-- No point has a compact neighborhood. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Ellentuck := by
  intro h
  obtain ⟨K, hK, hKB⟩ := h.exists_compact_mem_nhds whole
  obtain ⟨s, hs, hsK⟩ := (hasBasis whole).mem_iff.mp hKB
  exact not_isCountablyCompact_basic ⟨whole, hs, subset_rfl⟩
    (hK.of_isClosed_subset (isClosed_basic _ _) hsK).isCountablyCompact

/-- The least element of an infinite set. -/
noncomputable def minimum (B : Ellentuck) : ℕ := by
  classical
  exact Nat.find (infinite_val B).nonempty

/-- The least element belongs to its set. -/
theorem minimum_mem (B : Ellentuck) : minimum B ∈ val B := by
  classical
  exact Nat.find_spec _

/-- Every member is at least the least element. -/
theorem minimum_le {B : Ellentuck} {n : ℕ} (hn : n ∈ val B) : minimum B ≤ n := by
  classical
  exact Nat.find_min' _ hn

/-- The minimum is constant on the neighborhood that retains it. -/
theorem minimum_eq_of_mem_basic {B C : Ellentuck}
    (h : C ∈ basic {minimum B} (val B)) : minimum C = minimum B :=
  le_antisymm (minimum_le (h.1 (by simp))) (minimum_le (h.2 (minimum_mem C)))

/-- The least-element function is a continuous real-valued map. -/
noncomputable def minimumFunction : C(Ellentuck, ℝ) where
  toFun B := minimum B
  continuous_toFun := by
    apply continuous_def.mpr
    intro U _ B hB
    refine ⟨{minimum B}, by simpa using (singleton_subset_iff.mpr (minimum_mem B)), ?_⟩
    intro C hC
    change (minimum C : ℝ) ∈ U
    rw [minimum_eq_of_mem_basic hC]
    exact hB

/-- An infinite tail of the natural numbers. -/
def tail (n : ℕ) : Ellentuck := ⟨Ici n, Set.Ici_infinite n⟩

/-- The least element of a tail is its endpoint. -/
theorem minimum_tail (n : ℕ) : minimum (tail n) = n :=
  le_antisymm (minimum_le (B := tail n) (mem_Ici.mpr le_rfl)) (minimum_mem (tail n))

/-- The least-element function is unbounded, so the space is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Ellentuck := by
  intro h
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range minimumFunction).1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hm := hM (mem_range_self (tail n))
  change (minimum (tail n) : ℝ) ≤ M at hm
  rw [minimum_tail] at hm
  exact (not_le_of_gt hn) hm

end TopologyByExample.Ellentuck

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.InfiniteSimplexWeakTopology
section _Consolidated_003

/-!
# The infinite simplex with the absorbing weak topology `A_∞`

`TopologyByExample.InfiniteSimplexWeak` is the infinite simplex `Δ^∞ = ⋃_n Δ^n` (finitely supported
nonnegative real sequences summing to `1`) endowed with the coarsening of the weak topology in which
every open neighbourhood of the `(n + 1)`-st vertex `z_{n+1}` contains all but finitely many points
of the previous face `Δ^n`.

The space is connected by embedded arcs (hence `T₁`, arc connected, path connected, and connected),
strategically Rothberger (hence Rothberger, Menger, and Lindelöf), separable, and hemicompact
(hence `σ`-compact), while failing to be compact, locally Hausdorff, or extremally disconnected.

## Main results

* `InfiniteSimplexWeak.embeddedArcConnected`
* `InfiniteSimplexWeak.wins_history`
* `InfiniteSimplexWeak.hemicompact`, `.not_compactSpace`
* `InfiniteSimplexWeak.separableSpace`
* `InfiniteSimplexWeak.not_locallyHausdorffSpace`, `.not_extremallyDisconnected`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

namespace InfiniteSimplexWeakAux

/-- Points of the infinite simplex `Δ^∞`: finitely supported nonnegative real sequences summing
to `1`. -/
abbrev SimplexPt : Type :=
  {f : ℕ →₀ ℝ // (∀ i, 0 ≤ f i) ∧ f.sum (fun _ r ↦ r) = 1}

/-- The standard Euclidean `n`-simplex `Δ^n`. -/
abbrev StdSimplex (n : ℕ) : Type :=
  {v : Fin (n + 1) → ℝ // (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1}

/-- Embedding of the standard `n`-simplex `Δ^n` into `Δ^∞`. -/
def embed (n : ℕ) (v : StdSimplex n) : SimplexPt :=
  ⟨Finsupp.onFinset (Finset.range (n + 1))
    (fun k ↦ if h : k < n + 1 then v.val ⟨k, h⟩ else 0)
    (fun k hk ↦ by
      rw [Finset.mem_range]
      by_contra h
      exact hk (dite_eq_right_iff.2 fun h' ↦ (h h').elim)),
    by
      intro i
      simp only [Finsupp.onFinset_apply]
      split_ifs with h
      · exact v.property.1 ⟨i, h⟩
      · exact le_rfl,
    by
      rw [Finsupp.sum_of_support_subset _ (Finsupp.support_onFinset_subset) _ (fun _ _ ↦ rfl)]
      rw [Finset.sum_range]
      simp only [Finsupp.onFinset_apply, Fin.isLt, ↓reduceDIte]
      exact v.property.2⟩

theorem embed_apply (n : ℕ) (v : StdSimplex n) (k : ℕ) :
    (embed n v).val k = if h : k < n + 1 then v.val ⟨k, h⟩ else 0 :=
  rfl

theorem embed_injective (n : ℕ) : Function.Injective (embed n) := by
  intro v₁ v₂ h
  apply Subtype.ext
  funext i
  have h1 := congrArg (fun x : SimplexPt ↦ x.val i.val) h
  simp only [embed_apply, i.isLt, ↓reduceDIte] at h1
  exact h1

/-- The `n`-th vertex `z_n` of `Δ^∞`. -/
def vertex (n : ℕ) : SimplexPt :=
  ⟨Finsupp.single n 1,
    fun i ↦ by
      by_cases h : i = n
      · subst h; simp only [Finsupp.single_eq_same, zero_le_one]
      · rw [Finsupp.single_eq_of_ne h],
    by exact Finsupp.sum_single_index rfl⟩

theorem vertex_apply (n k : ℕ) : (vertex n).val k = if n = k then 1 else 0 := by
  simp only [vertex, Finsupp.single_apply]

theorem vertex_injective : Function.Injective vertex := by
  intro m n h
  have h1 := congrArg (fun x : SimplexPt ↦ x.val m) h
  simp only [vertex_apply, ↓reduceIte] at h1
  by_contra hne
  rw [ite_eq_right_iff.2 fun h' ↦ (hne h'.symm).elim] at h1
  norm_num at h1

/-- The `n`-th finite face `Δ^n ⊆ Δ^∞`. -/
def face (n : ℕ) : Set SimplexPt := {x | ∀ i, n < i → x.val i = 0}

theorem mem_face_iff {n : ℕ} {x : SimplexPt} : x ∈ face n ↔ ∀ i, n < i → x.val i = 0 := Iff.rfl

theorem range_embed_eq_face (n : ℕ) : range (embed n) = face n := by
  ext x
  constructor
  · rintro ⟨v, rfl⟩ i hi
    simp only [embed_apply, not_lt.2 (Nat.succ_le_of_lt hi), ↓reduceDIte]
  · intro hx
    let v : StdSimplex n := ⟨fun i ↦ x.val i.val, fun i ↦ x.property.1 i.val, by
      have hsub : x.val.support ⊆ Finset.range (n + 1) := by
        intro k hk
        rw [Finset.mem_range]
        by_contra h
        exact Finsupp.mem_support_iff.1 hk (hx k (Nat.lt_of_succ_le (not_lt.1 h)))
      have hsum := Finsupp.sum_of_support_subset x.val hsub (fun _ r ↦ r) (fun _ _ ↦ rfl)
      rw [← Finset.sum_range, ← hsum, x.property.2]⟩
    refine ⟨v, Subtype.ext ?_⟩
    ext k
    rw [embed_apply]
    split_ifs with hk
    · rfl
    · exact (hx k (Nat.lt_of_succ_le (not_lt.1 hk))).symm

theorem exists_mem_face (x : SimplexPt) : ∃ n : ℕ, x ∈ face n := by
  refine ⟨x.val.support.sup id, fun i hi ↦ ?_⟩
  by_contra hne
  have hle : i ≤ x.val.support.sup id := Finset.le_sup (f := id) (Finsupp.mem_support_iff.2 hne)
  exact not_le.2 hi hle

theorem vertex_mem_face_iff {m n : ℕ} : vertex m ∈ face n ↔ m ≤ n := by
  constructor
  · intro hm
    by_contra hgt
    have := hm m (not_le.1 hgt)
    simp only [vertex_apply, ↓reduceIte, one_ne_zero] at this
  · intro hle i hi
    rw [vertex_apply, ite_eq_right_iff.2 (by omega)]

theorem face_mono {m n : ℕ} (h : m ≤ n) : face m ⊆ face n :=
  fun _ hx i hi ↦ hx i (lt_of_le_of_lt h hi)

/-- Standard inclusion `Δ^m → Δ^n` for `m ≤ n`. -/
def stdInc {m n : ℕ} (h : m ≤ n) (v : StdSimplex m) : StdSimplex n :=
  ⟨fun i ↦ if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0,
    fun i ↦ by
      dsimp only
      split_ifs with hi
      · exact v.property.1 ⟨i.val, hi⟩
      · exact le_rfl,
    by
      have hfilt : (∑ i : Fin (n + 1), if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0) =
          ∑ i ∈ Finset.univ.filter (fun i : Fin (n + 1) ↦ i.val < m + 1),
            if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0 := by
        symm
        refine Finset.sum_subset (Finset.filter_subset _ _) fun i _ hi ↦ ?_
        have hnot : ¬ (i.val < m + 1) := by simpa only [Order.lt_add_one_iff, not_le,
            Finset.mem_filter, Finset.mem_univ, true_and] using hi
        exact dite_eq_right_iff.2 fun h' ↦ (hnot h').elim
      rw [hfilt]
      have hsum : (∑ i ∈ Finset.univ.filter (fun i : Fin (n + 1) ↦ i.val < m + 1),
            if hi : i.val < m + 1 then v.val ⟨i.val, hi⟩ else 0) =
          ∑ j : Fin (m + 1), v.val j := by
        refine Finset.sum_bij (fun i hi ↦ ⟨i.val, (Finset.mem_filter.1 hi).2⟩)
          (fun _ _ ↦ Finset.mem_univ _)
          (fun _ _ _ _ h ↦ Fin.ext (congrArg (fun x : Fin (m + 1) ↦ x.val) h))
          (fun j _ ↦ ⟨⟨j.val, lt_of_lt_of_le j.isLt (Nat.succ_le_succ h)⟩,
            Finset.mem_filter.2 ⟨Finset.mem_univ _, j.isLt⟩, rfl⟩)
          (fun i hi ↦ by
            have hlt : i.val < m + 1 := (Finset.mem_filter.1 hi).2
            simp only [hlt, ↓reduceDIte])
      rw [hsum, v.property.2]⟩

theorem continuous_stdInc {m n : ℕ} (h : m ≤ n) : Continuous (stdInc h) := by
  refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
  by_cases hi : i.val < m + 1
  · simp only [hi, ↓reduceDIte]
    exact (continuous_apply (⟨i.val, hi⟩ : Fin (m + 1))).comp continuous_subtypeVal
  · simp only [hi, ↓reduceDIte]
    exact continuous_const

theorem embed_stdInc {m n : ℕ} (h : m ≤ n) (v : StdSimplex m) :
    embed n (stdInc h v) = embed m v := by
  apply Subtype.ext
  ext k
  simp only [embed_apply, stdInc]
  by_cases h1 : k < n + 1 <;> by_cases h2 : k < m + 1
  · simp only [h1, h2, ↓reduceDIte]
  · simp only [h1, h2, ↓reduceDIte]
  · exact absurd (lt_of_lt_of_le h2 (Nat.succ_le_succ h)) h1
  · simp only [h1, h2, ↓reduceDIte]

/-- `StdSimplex n` is compact. -/
instance compactSpace_stdSimplex (n : ℕ) : CompactSpace (StdSimplex n) := by
  rw [← isCompact_univ_iff]
  have hsub : IsCompact {v : Fin (n + 1) → ℝ | (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1} := by
    have hbox : IsCompact (Set.pi Set.univ fun _ : Fin (n + 1) ↦ Set.Icc (0 : ℝ) 1) :=
      isCompact_univ_pi fun _ ↦ isCompact_Icc
    refine hbox.of_isClosed_subset ?_ ?_
    · have hsum_cont : Continuous (fun v : Fin (n + 1) → ℝ ↦ ∑ i, v i) := by fun_prop
      have hcl : IsClosed ((⋂ i : Fin (n + 1), {v : Fin (n + 1) → ℝ | 0 ≤ v i}) ∩
          {v : Fin (n + 1) → ℝ | ∑ i, v i = 1}) :=
        (isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)).inter
          (isClosed_eq hsum_cont continuous_const)
      have heq : {v : Fin (n + 1) → ℝ | (∀ i, 0 ≤ v i) ∧ ∑ i, v i = 1} =
          (⋂ i : Fin (n + 1), {v : Fin (n + 1) → ℝ | 0 ≤ v i}) ∩
          {v : Fin (n + 1) → ℝ | ∑ i, v i = 1} := by
        ext v; simp only [mem_ofPred_eq, mem_inter_iff, mem_iInter]
      rw [heq]
      exact hcl
    · intro v ⟨hv0, hv1⟩ i _
      refine ⟨hv0 i, ?_⟩
      have hle : v i ≤ ∑ j : Fin (n + 1), v j :=
        Finset.single_le_sum (fun j _ ↦ hv0 j) (Finset.mem_univ i)
      linarith
  exact isCompact_iff_isCompact_univ.1 hsub

/-- Weakly open sets of `Δ^∞`: open on every finite face `Δ^n`. -/
def IsWeakOpen (U : Set SimplexPt) : Prop :=
  ∀ n : ℕ, IsOpen (embed n ⁻¹' U)

theorem isWeakOpen_univ : IsWeakOpen univ := fun _ ↦ isOpen_univ

theorem isWeakOpen_inter {U V : Set SimplexPt} (hU : IsWeakOpen U) (hV : IsWeakOpen V) :
    IsWeakOpen (U ∩ V) := fun n ↦ (hU n).inter (hV n)

theorem isWeakOpen_sUnion {S : Set (Set SimplexPt)} (hS : ∀ U ∈ S, IsWeakOpen U) :
    IsWeakOpen (⋃₀ S) := fun n ↦ by
  rw [preimage_sUnion]
  exact isOpen_biUnion fun U hU ↦ hS U hU n

/-- A set whose intersection with every `face n` is finite has weakly open complement. -/
theorem isWeakOpen_compl_of_finite_inter {S : Set SimplexPt}
    (hS : ∀ n : ℕ, (S ∩ face n).Finite) : IsWeakOpen Sᶜ := by
  intro n
  rw [preimage_compl]
  refine Set.Finite.isClosed ?_ |>.isOpen_compl
  have hsub : embed n ⁻¹' S ⊆ embed n ⁻¹' (S ∩ face n) := fun v hv ↦
    ⟨hv, range_embed_eq_face n ▸ mem_range_self v⟩
  exact ((hS n).preimage (embed_injective n).injOn).subset hsub

/-- The set of vertices meets each `face n` finitely. -/
theorem range_vertex_inter_face_finite (n : ℕ) : (range vertex ∩ face n).Finite := by
  refine ((Finset.range (n + 1)).finite_toSet.image vertex).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, Finset.mem_range.2 (Nat.lt_succ_of_le (vertex_mem_face_iff.1 hm)), rfl⟩

/-- The `k`-th coordinate function is weakly continuous (its preimage of any open set is weakly
open). -/
theorem isWeakOpen_coord {k : ℕ} {O : Set ℝ} (hO : IsOpen O) :
    IsWeakOpen {x : SimplexPt | x.val k ∈ O} := by
  intro n
  change IsOpen {v : StdSimplex n | (embed n v).val k ∈ O}
  by_cases hk : k < n + 1
  · have hcont : Continuous (fun v : StdSimplex n ↦ (embed n v).val k) := by
      simp only [embed_apply, hk, ↓reduceDIte]
      exact (continuous_apply (⟨k, hk⟩ : Fin (n + 1))).comp continuous_subtypeVal
    exact hO.preimage hcont
  · have hcont : Continuous (fun v : StdSimplex n ↦ (embed n v).val k) := by
      simp only [embed_apply, hk, ↓reduceDIte]
      exact continuous_const
    exact hO.preimage hcont

/-- The absorbing weak topology on `Δ^∞`. -/
@[instance_reducible]
def absorbingWeakTopology : TopologicalSpace SimplexPt where
  IsOpen U := IsWeakOpen U ∧ ∀ n : ℕ, vertex (n + 1) ∈ U → (face n \ U).Finite
  isOpen_univ := ⟨isWeakOpen_univ, fun _ _ ↦ by simp only [sdiff_univ, finite_empty]⟩
  isOpen_inter U V hU hV :=
    ⟨isWeakOpen_inter hU.1 hV.1, fun n ⟨hnU, hnV⟩ ↦ by
      rw [sdiff_inter]
      exact (hU.2 n hnU).union (hV.2 n hnV)⟩
  isOpen_sUnion S hS :=
    ⟨isWeakOpen_sUnion fun U hU ↦ (hS U hU).1, fun n ⟨U, hUS, hnU⟩ ↦
      ((hS U hUS).2 n hnU).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hUS))⟩

end InfiniteSimplexWeakAux

open InfiniteSimplexWeakAux

/-- The infinite simplex `Δ^∞` with the weak topology coarsened so that every open neighbourhood of
the `(n + 1)`-st vertex contains all but finitely many points of the previous face `Δ^n`. -/
abbrev InfiniteSimplexWeak : Type :=
  WithTopology SimplexPt absorbingWeakTopology

namespace InfiniteSimplexWeak

/-- The identity map from `SimplexPt` to `InfiniteSimplexWeak`. -/
abbrev toX : SimplexPt → InfiniteSimplexWeak := WithTopology.toTopology _

/-- The identity map from `InfiniteSimplexWeak` to `SimplexPt`. -/
abbrev ofX : InfiniteSimplexWeak → SimplexPt := WithTopology.ofTopology

theorem toX_injective : Function.Injective toX := WithTopology.toTopology_injective _

theorem ofX_injective : Function.Injective ofX := WithTopology.ofTopology_injective _

theorem isOpen_iff {U : Set InfiniteSimplexWeak} :
    IsOpen U ↔ IsWeakOpen (toX ⁻¹' U) ∧
      ∀ n : ℕ, vertex (n + 1) ∈ toX ⁻¹' U → (face n \ toX ⁻¹' U).Finite :=
  Iff.rfl

theorem continuous_embed (n : ℕ) : Continuous (fun v : StdSimplex n ↦ toX (embed n v)) :=
  continuous_def.2 fun _ hU ↦ (isOpen_iff.1 hU).1 n

instance : Nonempty InfiniteSimplexWeak := ⟨toX (vertex 0)⟩

instance : Nontrivial InfiniteSimplexWeak :=
  ⟨⟨toX (vertex 0), toX (vertex 1), toX_injective.ne (vertex_injective.ne (by norm_num))⟩⟩

/-- Every finite face `Δ^n` is compact in `InfiniteSimplexWeak`. -/
theorem isCompact_face (n : ℕ) : IsCompact (toX '' face n) := by
  rw [← range_embed_eq_face n, ← range_comp]
  exact isCompact_range (continuous_embed n)

/-- The space is hemicompact, witnessed by the finite faces `Δ^n`. -/
instance hemicompact : CompactTests.Hemicompact InfiniteSimplexWeak := by
  classical
  refine ⟨⟨fun n ↦ toX '' face n, isCompact_face, fun A hA ↦ ?_⟩⟩
  by_contra hnot
  push Not at hnot
  -- Build a sequence `s : ℕ → SimplexPt` in `toX ⁻¹' A` with `s (k + 1) ∉ face (maxSupp (s k))`.
  have hstep : ∀ n : ℕ, ∃ x ∈ toX ⁻¹' A, x ∉ face n := by
    intro n
    have h := hnot n
    rw [not_subset] at h
    obtain ⟨z, hzA, hznot⟩ := h
    exact ⟨ofX z, hzA, fun hf ↦ hznot ⟨ofX z, hf, rfl⟩⟩
  let maxSupp : SimplexPt → ℕ := fun x ↦ x.val.support.sup id
  let s : ℕ → SimplexPt := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (maxSupp prev)).choose
  have hsA : ∀ k, s k ∈ toX ⁻¹' A := by
    intro k
    cases k with
    | zero => exact (hstep 0).choose_spec.1
    | succ k => exact (hstep (maxSupp (s k))).choose_spec.1
  have hs_gt : ∀ k, maxSupp (s k) < maxSupp (s (k + 1)) := by
    intro k
    have hnotf : s (k + 1) ∉ face (maxSupp (s k)) := (hstep (maxSupp (s k))).choose_spec.2
    rw [mem_face_iff] at hnotf
    push Not at hnotf
    obtain ⟨i, hi, hne⟩ := hnotf
    exact lt_of_lt_of_le hi (Finset.le_sup (f := id) (Finsupp.mem_support_iff.2 hne))
  have hmax_strictMono : StrictMono (fun k ↦ maxSupp (s k)) :=
    strictMono_nat_of_lt_succ hs_gt
  have hs_inj : Function.Injective s := fun a b hab ↦
    hmax_strictMono.injective (congrArg maxSupp hab)
  set S : Set SimplexPt := range s
  set Z : Set SimplexPt := range vertex
  have hS_fin : ∀ n : ℕ, (S ∩ face n).Finite := by
    intro n
    refine ((Finset.range (n + 1)).finite_toSet.image s).subset ?_
    rintro _ ⟨⟨k, rfl⟩, hkf⟩
    have hle : maxSupp (s k) ≤ n := Finset.sup_le fun i hi ↦ by
      by_contra hgt
      exact Finsupp.mem_support_iff.1 hi (hkf i (not_le.1 hgt))
    have hk_le : k ≤ maxSupp (s k) := hmax_strictMono.id_le k
    exact ⟨k, Finset.mem_range.2 (Nat.lt_succ_of_le (hk_le.trans hle)), rfl⟩
  have hSZ_fin : ∀ n : ℕ, ((S ∪ Z) ∩ face n).Finite := by
    intro n
    rw [union_inter_distrib_right]
    exact (hS_fin n).union (range_vertex_inter_face_finite n)
  -- Open cover of `InfiniteSimplexWeak` indexed by `Unit ⊕ ℕ ⊕ ℕ`:
  -- `U₀ = (S ∪ Z)ᶜ`, `V k = ((S \ {s k}) ∪ (Z \ {s k}))ᶜ`, `W m = (S ∪ (Z \ {vertex m}))ᶜ`.
  let U : Unit ⊕ ℕ ⊕ ℕ → Set InfiniteSimplexWeak
    | Sum.inl () => ofX ⁻¹' (S ∪ Z)ᶜ
    | Sum.inr (Sum.inl k) => ofX ⁻¹' ((S \ {s k}) ∪ (Z \ {s k}))ᶜ
    | Sum.inr (Sum.inr m) => ofX ⁻¹' (S ∪ (Z \ {vertex m}))ᶜ
  have hU_open : ∀ idx, IsOpen (U idx) := by
    rintro (⟨⟩ | k | m)
    · rw [isOpen_iff]
      refine ⟨isWeakOpen_compl_of_finite_inter hSZ_fin, fun n hn ↦ ?_⟩
      exact (hn (Or.inr (mem_range_self _))).elim
    · rw [isOpen_iff]
      have hsub : (S \ {s k}) ∪ (Z \ {s k}) ⊆ S ∪ Z := union_subset_union sdiff_subset sdiff_subset
      refine ⟨isWeakOpen_compl_of_finite_inter fun n ↦
        (hSZ_fin n).subset (inter_subset_inter_left _ hsub), fun n _ ↦ ?_⟩
      change (face n \ ((S \ {s k}) ∪ (Z \ {s k}))ᶜ).Finite
      rw [sdiff_compl, inter_comm]
      exact (hSZ_fin n).subset (inter_subset_inter_left _ hsub)
    · rw [isOpen_iff]
      have hsub : S ∪ (Z \ {vertex m}) ⊆ S ∪ Z := union_subset_union Subset.rfl sdiff_subset
      refine ⟨isWeakOpen_compl_of_finite_inter fun n ↦
        (hSZ_fin n).subset (inter_subset_inter_left _ hsub), fun n _ ↦ ?_⟩
      change (face n \ (S ∪ (Z \ {vertex m}))ᶜ).Finite
      rw [sdiff_compl, inter_comm]
      exact (hSZ_fin n).subset (inter_subset_inter_left _ hsub)
  have hU_cov : A ⊆ ⋃ idx, U idx := by
    intro z _
    rcases Classical.em (ofX z ∈ S) with hzS | hzS
    · obtain ⟨k, hk⟩ := hzS
      refine mem_iUnion.2 ⟨Sum.inr (Sum.inl k), ?_⟩
      change ofX z ∉ (S \ {s k}) ∪ (Z \ {s k})
      rintro (⟨_, hne⟩ | ⟨_, hne⟩) <;> exact hne hk.symm
    · rcases Classical.em (ofX z ∈ Z) with hzZ | hzZ
      · obtain ⟨m, hm⟩ := hzZ
        refine mem_iUnion.2 ⟨Sum.inr (Sum.inr m), ?_⟩
        change ofX z ∉ S ∪ (Z \ {vertex m})
        rintro (h1 | ⟨_, hne⟩)
        · exact hzS h1
        · exact hne hm.symm
      · refine mem_iUnion.2 ⟨Sum.inl (), ?_⟩
        change ofX z ∉ S ∪ Z
        rintro (h1 | h2)
        · exact hzS h1
        · exact hzZ h2
  obtain ⟨t, ht⟩ := hA.elim_finite_subcover U hU_open hU_cov
  let ks : Finset ℕ := t.biUnion fun idx ↦ match idx with
    | Sum.inr (Sum.inl k) => {k}
    | _ => ∅
  let k : ℕ := ks.sup id + 1
  have hk_not : (Sum.inr (Sum.inl k) : Unit ⊕ ℕ ⊕ ℕ) ∉ t := by
    intro hmem
    have h1 : k ∈ ks :=
      Finset.mem_biUnion.2 ⟨Sum.inr (Sum.inl k), hmem, Finset.mem_singleton_self k⟩
    have h2 : k ≤ ks.sup id := Finset.le_sup (f := id) h1
    omega
  obtain ⟨idx, hidxt, hmem⟩ := mem_iUnion₂.1 (ht (hsA k))
  rcases idx with ⟨⟩ | j | m
  · change s k ∉ S ∪ Z at hmem
    exact hmem (Or.inl (mem_range_self k))
  · change s k ∉ (S \ {s j}) ∪ (Z \ {s j}) at hmem
    have hjk : k ≠ j := fun h ↦ hk_not (h ▸ hidxt)
    exact hmem (Or.inl ⟨mem_range_self k, hs_inj.ne hjk⟩)
  · change s k ∉ S ∪ (Z \ {vertex m}) at hmem
    exact hmem (Or.inl (mem_range_self k))

/-- The space is not compact. -/
theorem not_compactSpace : ¬ CompactSpace InfiniteSimplexWeak := by
  intro hcomp
  let Z : Set SimplexPt := range vertex
  let U : ℕ → Set InfiniteSimplexWeak := fun n ↦
    ofX ⁻¹' ({x : SimplexPt | (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), x.val i} \
      (Z \ {vertex n}))
  have hU_open : ∀ n, IsOpen (U n) := by
    intro n
    rw [isOpen_iff]
    constructor
    · intro m
      have hsum_open : IsOpen (embed m ⁻¹'
          {x : SimplexPt | (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), x.val i}) := by
        have hcoord : ∀ i : ℕ, Continuous (fun v : StdSimplex m ↦ (embed m v).val i) := fun i ↦ by
          by_cases hi : i < m + 1
          · simp only [embed_apply, hi, ↓reduceDIte]
            exact (continuous_apply (⟨i, hi⟩ : Fin (m + 1))).comp continuous_subtypeVal
          · simp only [embed_apply, hi, ↓reduceDIte]
            exact continuous_const
        have hcont : Continuous (fun v : StdSimplex m ↦
            ∑ i ∈ Finset.range (n + 1), (embed m v).val i) := by
          have := hcoord; fun_prop
        exact isOpen_lt continuous_const hcont
      have hZ_open : IsOpen (embed m ⁻¹' (Z \ {vertex n})ᶜ) :=
        isWeakOpen_compl_of_finite_inter
          (fun r ↦ (range_vertex_inter_face_finite r).subset
            (inter_subset_inter_left _ sdiff_subset)) m
      change IsOpen (embed m ⁻¹'
        ({x : SimplexPt | (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), x.val i} ∩
          (Z \ {vertex n})ᶜ))
      rw [preimage_inter]
      exact hsum_open.inter hZ_open
    · intro m hm
      have hmn : m + 1 = n := by
        by_contra hne
        exact hm.2 ⟨mem_range_self (m + 1), vertex_injective.ne hne⟩
      subst hmn
      refine (range_vertex_inter_face_finite m).subset ?_
      rintro x ⟨hxf, hxnot⟩
      have hsum1 : ∑ i ∈ Finset.range (m + 1 + 1), x.val i = 1 := by
        have hsub : x.val.support ⊆ Finset.range (m + 1 + 1) := by
          intro k hk
          rw [Finset.mem_range]
          by_contra h
          exact Finsupp.mem_support_iff.1 hk (hxf k (by omega))
        rw [← Finsupp.sum_of_support_subset x.val hsub (fun _ r ↦ r) (fun _ _ ↦ rfl), x.property.2]
      have hxZ : x ∈ Z \ {vertex (m + 1)} := by
        by_contra hnotZ
        exact hxnot ⟨show (1 / 2 : ℝ) < ∑ i ∈ Finset.range (m + 1 + 1), x.val i by linarith, hnotZ⟩
      exact ⟨hxZ.1, hxf⟩
  have hU_cov : (univ : Set InfiniteSimplexWeak) ⊆ ⋃ n, U n := by
    intro z _
    let n : ℕ := (ofX z).val.support.sup id
    refine mem_iUnion.2 ⟨n, ?_⟩
    have hsum1 : ∑ i ∈ Finset.range (n + 1), (ofX z).val i = 1 := by
      have hsub : (ofX z).val.support ⊆ Finset.range (n + 1) := fun k hk ↦
        Finset.mem_range.2 (Nat.lt_succ_of_le (Finset.le_sup (f := id) hk))
      rw [← Finsupp.sum_of_support_subset (ofX z).val hsub (fun _ r ↦ r) (fun _ _ ↦ rfl),
        (ofX z).property.2]
    refine ⟨show (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), (ofX z).val i by linarith, ?_⟩
    rintro ⟨⟨m, hm⟩, hne⟩
    have hmn : m = n := by
      dsimp only [n]
      rw [← hm]
      have hsupp : (vertex m).val.support = {m} := by
        ext k
        simp only [Finsupp.mem_support_iff, vertex_apply, ne_eq, eq_comm, right_eq_ite_iff,
            zero_ne_one, imp_false, Decidable.not_not, Finset.mem_singleton]
      simp only [hsupp, Finset.sup_singleton, id_eq]
    exact hne (hmn ▸ hm.symm)
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hU_open hU_cov
  let M : ℕ := t.sup id + 1
  obtain ⟨n, hnt, hnM⟩ := mem_iUnion₂.1 (ht (mem_univ (toX (vertex M))))
  have hn_lt : n < M := Nat.lt_succ_of_le (Finset.le_sup (f := id) hnt)
  have hsum0 : ∑ i ∈ Finset.range (n + 1), (vertex M).val i = 0 :=
    Finset.sum_eq_zero fun i hi ↦ by
      rw [vertex_apply, ite_eq_right_iff.2 (by rw [Finset.mem_range] at hi; omega)]
  have hgt : (1 / 2 : ℝ) < ∑ i ∈ Finset.range (n + 1), (vertex M).val i := hnM.1
  linarith

/-- The space is not locally Hausdorff: every neighbourhood of `vertex 2` contains all but finitely
many points of `face 1`, and no point of `face 1` can be separated from `vertex 2`. -/
theorem not_locallyHausdorffSpace : ¬ LocallyHausdorffSpace InfiniteSimplexWeak := by
  intro h
  obtain ⟨N, hNnhds, hNt2⟩ := h.out (toX (vertex 2))
  obtain ⟨U, hUN, hUopen, h2U⟩ := mem_nhds_iff.1 hNnhds
  have hfin : (face 1 \ toX ⁻¹' U).Finite := (isOpen_iff.1 hUopen).2 1 h2U
  -- Construct an infinite family in `face 1`: `t • e_0 + (1 - t) • e_1` for `t ∈ (0, 1)`.
  let seg : Ioo (0 : ℝ) 1 → StdSimplex 1 := fun t ↦
    ⟨fun i ↦ if i.val = 0 then t.val else 1 - t.val,
      fun i ↦ by
        dsimp only
        split_ifs
        · exact le_of_lt t.property.1
        · exact le_of_lt (sub_pos.2 t.property.2),
      by simp [Fin.sum_univ_two]⟩
  have hseg_inj : Function.Injective seg := fun a b hab ↦ by
    have := congrArg (fun v : StdSimplex 1 ↦ v.val 0) hab
    simpa only using Subtype.ext this
  have hIoo_inf : (univ : Set (Ioo (0 : ℝ) 1)).Infinite :=
    Set.infinite_univ_iff.2 (Set.Ioo_infinite zero_lt_one).to_subtype
  have hne : ∃ t : Ioo (0 : ℝ) 1, embed 1 (seg t) ∈ toX ⁻¹' U := by
    by_contra hall
    push Not at hall
    have hsub : range (fun t ↦ embed 1 (seg t)) ⊆ face 1 \ toX ⁻¹' U := by
      rintro _ ⟨t, rfl⟩
      exact ⟨show embed 1 (seg t) ∈ face 1 from range_embed_eq_face 1 ▸ ⟨seg t, rfl⟩, hall t⟩
    exact hIoo_inf ((hfin.subset hsub).preimage
      ((embed_injective 1).comp hseg_inj).injOn |>.subset fun t _ ↦
        show embed 1 (seg t) ∈ range (fun s ↦ embed 1 (seg s)) from ⟨t, rfl⟩)
  obtain ⟨t, htU⟩ := hne
  let y : InfiniteSimplexWeak := toX (embed 1 (seg t))
  have hy_ne : (⟨toX (vertex 2), hUN h2U⟩ : N) ≠ ⟨y, hUN htU⟩ := by
    intro heq
    have hval := congrArg (fun z : N ↦ (ofX z.val).val 2) heq
    have h2 : (vertex 2).val 2 = 1 := by simp only [vertex_apply, ↓reduceIte]
    have h0 : (embed 1 (seg t)).val 2 = 0 := by simp only [embed_apply, Nat.reduceAdd,
        lt_self_iff_false, ↓reduceDIte]
    change (vertex 2).val 2 = (embed 1 (seg t)).val 2 at hval
    linarith
  obtain ⟨u, v, hu, hv, h2u, hyv, huv⟩ := t2_separation hy_ne
  rw [isOpen_induced_iff] at hu hv
  obtain ⟨V₁, hV₁, rfl⟩ := hu
  obtain ⟨V₂, hV₂, rfl⟩ := hv
  have h2VU : toX (vertex 2) ∈ V₁ ∩ U := ⟨h2u, h2U⟩
  have hyVU : y ∈ V₂ ∩ U := ⟨hyv, htU⟩
  have hfin1 : (face 1 \ toX ⁻¹' (V₁ ∩ U)).Finite := (isOpen_iff.1 (hV₁.inter hUopen)).2 1 h2VU
  -- `seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))` is a nonempty open subset of `Ioo 0 1`,
  -- hence infinite.
  have hseg_cont : Continuous seg := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    dsimp only [Nat.reduceAdd, Fin.val_eq_zero_iff, Fin.isValue]
    split_ifs
    · exact continuous_subtypeVal
    · exact continuous_const.sub continuous_subtypeVal
  have hopen_t : IsOpen (seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))) :=
    ((isOpen_iff.1 (hV₂.inter hUopen)).1 1).preimage hseg_cont
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 hopen_t t hyVU
  let r' : ℝ := min (r / 2) (min (t.val / 2) ((1 - t.val) / 2))
  have hr' : 0 < r' :=
    lt_min (half_pos hr) (lt_min (half_pos t.property.1) (half_pos (sub_pos.2 t.property.2)))
  have hinf2 : (seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))).Infinite := by
    let g : Ioo (0 : ℝ) r' → Ioo (0 : ℝ) 1 := fun s ↦
      ⟨t.val + s.val, by linarith [t.property.1, s.property.1],
        by
          have h1 : r' ≤ (1 - t.val) / 2 := (min_le_right _ _).trans (min_le_right _ _)
          linarith [s.property.2]⟩
    have hg_inj : Function.Injective g := fun a b hab ↦
      Subtype.ext (by have := congrArg Subtype.val hab; dsimp only [g] at this; linarith)
    have hgsub : range g ⊆ seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U))) := by
      rintro _ ⟨s, rfl⟩
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      dsimp only [g]; rw [add_sub_cancel_left, abs_of_pos s.property.1]
      exact lt_of_lt_of_le s.property.2 ((min_le_left _ _).trans (le_of_lt (half_lt_self hr)))
    have hinf_r' : (univ : Set (Ioo (0 : ℝ) r')).Infinite :=
      Set.infinite_univ_iff.2 (Set.Ioo_infinite hr').to_subtype
    exact (hinf_r'.image hg_inj.injOn).mono (by simpa [image_univ] using hgsub)
  have hmeet : ∃ s ∈ seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U))),
      embed 1 (seg s) ∈ toX ⁻¹' (V₁ ∩ U) := by
    by_contra hmiss
    push Not at hmiss
    have hsub : (fun s ↦ embed 1 (seg s)) '' (seg ⁻¹' (embed 1 ⁻¹' (toX ⁻¹' (V₂ ∩ U)))) ⊆
        face 1 \ toX ⁻¹' (V₁ ∩ U) := by
      rintro _ ⟨s, hs, rfl⟩
      exact ⟨range_embed_eq_face 1 ▸ mem_range_self _, hmiss s hs⟩
    exact hinf2 ((hfin1.subset hsub).preimage
      ((embed_injective 1).comp hseg_inj).injOn |>.subset fun s hs ↦ mem_image_of_mem _ hs)
  obtain ⟨s, hs2, hs1⟩ := hmeet
  exact Set.disjoint_left.1 huv (show (⟨toX (embed 1 (seg s)), hUN hs1.2⟩ : N) ∈ _ from hs1.1) hs2.1

/-- The space is not extremally disconnected: the open set `{x | x 0 > 1/4 ∧ x 1 > 1/4 ∧ x 2 > 1/4}`
has closure containing `vertex 3` but missing infinitely many points of `face 2`. -/
theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected InfiniteSimplexWeak := by
  intro hED
  let U : Set InfiniteSimplexWeak :=
    ofX ⁻¹' {x : SimplexPt | 1 / 4 < x.val 0 ∧ 1 / 4 < x.val 1 ∧ 1 / 4 < x.val 2}
  have hU_open : IsOpen U := by
    rw [isOpen_iff]
    refine ⟨isWeakOpen_inter (isWeakOpen_coord (isOpen_Ioi (a := (1 / 4 : ℝ))))
      (isWeakOpen_inter (isWeakOpen_coord (isOpen_Ioi (a := (1 / 4 : ℝ))))
        (isWeakOpen_coord (isOpen_Ioi (a := (1 / 4 : ℝ))))), fun n hn ↦ ?_⟩
    have h0 : (1 / 4 : ℝ) < (vertex (n + 1)).val 0 := hn.1
    simp only [one_div, vertex_apply, Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte,
        inv_neg''] at h0
    norm_num at h0
  have hcl_open : IsOpen (closure U) := hED.open_closure U hU_open
  -- `vertex 3 ∈ closure U`: every open neighbourhood of `vertex 3` contains all but finitely many
  -- points of `face 2`, while `U ∩ face 2` is infinite.
  have h3_cl : toX (vertex 3) ∈ closure U := by
    rw [mem_closure_iff]
    intro V hV h3V
    have hfin : (face 2 \ toX ⁻¹' V).Finite := (isOpen_iff.1 hV).2 2 h3V
    let tri : Ioo (0 : ℝ) (1 / 12) → StdSimplex 2 := fun t ↦
      ⟨fun i ↦ if i.val = 0 then 1 / 3 + t.val else if i.val = 1 then 1 / 3 - t.val else 1 / 3,
        fun i ↦ by dsimp only; split_ifs <;> linarith [t.property.1, t.property.2],
        by simp [Fin.sum_univ_three]; ring⟩
    have htri_inj : Function.Injective tri := fun a b hab ↦ by
      have := congrArg (fun v : StdSimplex 2 ↦ v.val 0) hab
      dsimp only [Nat.reduceAdd, Fin.val_eq_zero_iff, Fin.isValue, Fin.coe_ofNat_eq_mod,
          Nat.zero_mod, ↓dreduceIte, tri] at this
      exact Subtype.ext (by linarith)
    have hinf : (univ : Set (Ioo (0 : ℝ) (1 / 12))).Infinite :=
      Set.infinite_univ_iff.2 (Set.Ioo_infinite (by norm_num)).to_subtype
    have hex : ∃ t : Ioo (0 : ℝ) (1 / 12), embed 2 (tri t) ∈ toX ⁻¹' V := by
      by_contra hmiss
      push Not at hmiss
      have hsub : range (fun t ↦ embed 2 (tri t)) ⊆ face 2 \ toX ⁻¹' V := by
        rintro _ ⟨t, rfl⟩
        exact ⟨range_embed_eq_face 2 ▸ mem_range_self _, hmiss t⟩
      exact hinf ((hfin.subset hsub).preimage
        ((embed_injective 2).comp htri_inj).injOn |>.subset fun t _ ↦
          show embed 2 (tri t) ∈ range (fun s ↦ embed 2 (tri s)) from ⟨t, rfl⟩)
    obtain ⟨t, htV⟩ := hex
    refine ⟨toX (embed 2 (tri t)), htV, ?_⟩
    change 1 / 4 < (embed 2 (tri t)).val 0 ∧ 1 / 4 < (embed 2 (tri t)).val 1 ∧
      1 / 4 < (embed 2 (tri t)).val 2
    refine ⟨by simp [embed_apply, tri]; linarith [t.property.1],
      by simp [embed_apply, tri]; linarith [t.property.2],
      by simp [embed_apply, tri]; norm_num⟩
  -- Since `closure U` is open and contains `vertex 3`, `face 2 \ closure U` is finite.
  have hfin_cl : (face 2 \ toX ⁻¹' closure U).Finite := (isOpen_iff.1 hcl_open).2 2 h3_cl
  -- Yet `W = {x | x 2 < 1 / 4} \ Z` is open, disjoint from `U`, hence disjoint from `closure U`.
  let W : Set InfiniteSimplexWeak :=
    ofX ⁻¹' ({x : SimplexPt | x.val 2 < 1 / 4} \ range vertex)
  have hW_open : IsOpen W := by
    rw [isOpen_iff]
    refine ⟨isWeakOpen_inter (isWeakOpen_coord (isOpen_Iio (a := (1 / 4 : ℝ))))
      (isWeakOpen_compl_of_finite_inter range_vertex_inter_face_finite), fun n hn ↦ ?_⟩
    exact (hn.2 (mem_range_self _)).elim
  have hWU_disj : Disjoint W U := by
    rw [Set.disjoint_left]
    intro z hzW hzU
    have h1 : (ofX z).val 2 < 1 / 4 := hzW.1
    have h2 : 1 / 4 < (ofX z).val 2 := hzU.2.2
    linarith
  have hWcl_disj : Disjoint W (closure U) := hWU_disj.closure_right hW_open
  -- The open edge `{t • e_0 + (1 - t) • e_1 : t ∈ (0, 1)}` lies in `face 2 ∩ W`, hence in
  -- `face 2 \ closure U`, contradicting finiteness.
  let edge : Ioo (0 : ℝ) 1 → StdSimplex 2 := fun t ↦
    ⟨fun i ↦ if i.val = 0 then t.val else if i.val = 1 then 1 - t.val else 0,
      fun i ↦ by
        dsimp only
        split_ifs
        · exact le_of_lt t.property.1
        · exact le_of_lt (sub_pos.2 t.property.2)
        · exact le_rfl,
      by simp [Fin.sum_univ_three]⟩
  have hedge_inj : Function.Injective edge := fun a b hab ↦ by
    have := congrArg (fun v : StdSimplex 2 ↦ v.val 0) hab
    dsimp only [Nat.reduceAdd, Fin.val_eq_zero_iff, Fin.isValue, Fin.coe_ofNat_eq_mod,
        Nat.zero_mod, ↓dreduceIte, edge] at this
    exact Subtype.ext this
  have hinf : (univ : Set (Ioo (0 : ℝ) 1)).Infinite :=
    Set.infinite_univ_iff.2 (Set.Ioo_infinite zero_lt_one).to_subtype
  have hsub : range (fun t ↦ embed 2 (edge t)) ⊆ face 2 \ toX ⁻¹' closure U := by
    rintro _ ⟨t, rfl⟩
    refine ⟨show embed 2 (edge t) ∈ face 2 from range_embed_eq_face 2 ▸ ⟨edge t, rfl⟩,
      fun hmem ↦ ?_⟩
    refine Set.disjoint_left.1 hWcl_disj ?_ hmem
    refine ⟨by change (embed 2 (edge t)).val 2 < 1 / 4; simp [embed_apply, edge], ?_⟩
    rintro ⟨m, hm⟩
    have h0 := congrArg (fun x : SimplexPt ↦ x.val 0) hm
    have hv : (embed 2 (edge t)).val 0 = t.val := by simp only [Nat.reduceAdd, Fin.val_eq_zero_iff,
        Fin.isValue, embed_apply, Nat.ofNat_pos, ↓reduceDIte, Fin.zero_eta, ↓reduceIte, edge]
    rw [hv, vertex_apply] at h0
    split_ifs at h0
    · linarith [t.property.2]
    · linarith [t.property.1]
  exact hinf ((hfin_cl.subset hsub).preimage
    ((embed_injective 2).comp hedge_inj).injOn |>.subset fun t _ ↦
      show embed 2 (edge t) ∈ range (fun s ↦ embed 2 (edge s)) from ⟨t, rfl⟩)

/-- The space is separable: points with rational coordinates are countable and dense. -/
instance separableSpace : TopologicalSpace.SeparableSpace InfiniteSimplexWeak := by
  classical
  let D : Set InfiniteSimplexWeak :=
    {z | ∀ i : ℕ, ∃ q : ℚ, (ofX z).val i = q}
  have hD_count : D.Countable := by
    let φ : D → (ℕ →₀ ℚ) := fun z ↦
      Finsupp.onFinset (ofX z.val).val.support
        (fun i ↦ (z.property i).choose)
        (fun i hi ↦ by
          by_contra hnot
          have h0 : (ofX z.val).val i = 0 := Finsupp.notMem_support_iff.1 hnot
          have hq : ((z.property i).choose : ℝ) = 0 := (z.property i).choose_spec.symm.trans h0
          exact hi (by exact_mod_cast hq))
    have hφ_inj : Function.Injective φ := by
      intro a b hab
      apply Subtype.ext
      apply ofX_injective
      apply Subtype.ext
      ext i
      have h1 := congrArg (fun f : ℕ →₀ ℚ ↦ (f i : ℝ)) hab
      simp only [φ, Finsupp.onFinset_apply] at h1
      rw [(a.property i).choose_spec, (b.property i).choose_spec, h1]
    exact Set.countable_coe_iff.1 (Function.Injective.countable hφ_inj)
  have hD_dense : Dense D := by
    rw [dense_iff_inter_open]
    intro U hU ⟨z, hzU⟩
    obtain ⟨n, hn⟩ := exists_mem_face (ofX z)
    rw [← range_embed_eq_face n] at hn
    obtain ⟨v, hv⟩ := hn
    have hvU : v ∈ embed n ⁻¹' (toX ⁻¹' U) := by simpa only [mem_preimage, hv,
        WithTopology.toTopology_ofTopology] using hzU
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 ((isOpen_iff.1 hU).1 n) v hvU
    -- Shrink `v` toward the barycentre by `α = min (1 / 2) (ε / 4)` so every coordinate is `> 0`,
    -- then approximate the first `n` coordinates by rationals.
    let α : ℝ := min (1 / 2) (ε / 4)
    have hα_pos : 0 < α := lt_min (by norm_num) (by positivity)
    have hα_le_half : α ≤ 1 / 2 := min_le_left _ _
    have hα_le_eps : α ≤ ε / 4 := min_le_right _ _
    let w : Fin (n + 1) → ℝ := fun i ↦ (1 - α) * v.val i + α / (n + 1 : ℝ)
    have hw_pos : ∀ i, 0 < w i := fun i ↦ by
      dsimp only [w]
      have h1 : 0 ≤ (1 - α) * v.val i := mul_nonneg (by linarith) (v.property.1 i)
      have h2 : 0 < α / (n + 1 : ℝ) := by positivity
      linarith
    have hw_sum : ∑ i : Fin (n + 1), w i = 1 := by
      simp only [w, Finset.sum_add_distrib, ← Finset.mul_sum, v.property.2, mul_one,
        Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
      push_cast
      field_simp
      ring
    have hw_dist : ∀ i, |w i - v.val i| ≤ ε / 4 := fun i ↦ by
      have hv_le1 : v.val i ≤ 1 := by
        have := Finset.single_le_sum (fun j _ ↦ v.property.1 j) (Finset.mem_univ i)
        linarith [v.property.2]
      have hdiff : w i - v.val i = α * (1 / (n + 1 : ℝ) - v.val i) := by dsimp only [w]; ring
      rw [hdiff, abs_mul, abs_of_pos hα_pos]
      have hbound : |1 / (n + 1 : ℝ) - v.val i| ≤ 1 := by
        rw [abs_le]
        have h1 : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
        have h2 : 1 / (n + 1 : ℝ) ≤ 1 := div_le_one_of_le₀ (by norm_cast; omega) (by positivity)
        constructor <;> linarith [v.property.1 i]
      nlinarith
    let δ : ℝ := min (ε / (4 * (n + 1 : ℝ))) (w (Fin.last n) / (2 * (n + 1 : ℝ)))
    have hδ_pos : 0 < δ := lt_min (by positivity) (div_pos (hw_pos _) (by positivity))
    -- Approximate each `w i` (`i ≠ last n`) by a rational `q i ∈ (0, w i)` within `δ`?
    -- Better: `q i ∈ (max 0 (w i - δ), w i)`.
    have hq_ex : ∀ i : Fin (n + 1), ∃ q : ℚ,
        0 < (q : ℝ) ∧ |(q : ℝ) - w i| < δ := fun i ↦ by
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show max 0 (w i - δ) < w i from
        max_lt (hw_pos i) (by linarith))
      refine ⟨q, lt_of_le_of_lt (le_max_left _ _) hq1, ?_⟩
      rw [abs_lt]
      exact ⟨by linarith [le_max_right (0 : ℝ) (w i - δ)], by linarith⟩
    choose q hq_pos hq_dist using hq_ex
    let qLast : ℚ := 1 - ∑ i : Fin n, q i.castSucc
    let qVec : Fin (n + 1) → ℚ := fun i ↦
      if h : i.val < n then q ⟨i.val, Nat.lt_succ_of_lt h⟩ else qLast
    have hqVec_sum : ∑ i : Fin (n + 1), (qVec i : ℝ) = 1 := by
      rw [Fin.sum_univ_castSucc]
      have hcast : ∀ i : Fin n, qVec i.castSucc = q i.castSucc := fun i ↦ by
        simp only [Fin.eta, dite_eq_ite, Fin.val_castSucc, i.isLt, ↓reduceIte, qVec]
      have hlast : qVec (Fin.last n) = qLast := by simp only [Fin.eta, dite_eq_ite, Fin.val_last,
          lt_self_iff_false, ↓reduceIte, qVec]
      simp only [hcast, hlast, qLast, Rat.cast_sub, Rat.cast_one, Rat.cast_sum]
      ring
    have hqLast_dist : |(qLast : ℝ) - w (Fin.last n)| ≤ (n : ℝ) * δ := by
      have hwLast : w (Fin.last n) = 1 - ∑ i : Fin n, w i.castSucc := by
        rw [Fin.sum_univ_castSucc] at hw_sum; linarith
      rw [hwLast]
      have hsub : (qLast : ℝ) - (1 - ∑ i : Fin n, w i.castSucc) =
          ∑ i : Fin n, (w i.castSucc - (q i.castSucc : ℝ)) := by
        simp only [Rat.cast_sub, Rat.cast_one, Rat.cast_sum, sub_sub_sub_cancel_left,
            Finset.sum_sub_distrib, qLast]
      rw [hsub]
      calc |∑ i : Fin n, (w i.castSucc - (q i.castSucc : ℝ))|
          ≤ ∑ i : Fin n, |w i.castSucc - (q i.castSucc : ℝ)| := Finset.abs_sum_le_sum_abs _ _
        _ ≤ ∑ _i : Fin n, δ := Finset.sum_le_sum fun i _ ↦ by
            rw [abs_sub_comm]; exact le_of_lt (hq_dist i.castSucc)
        _ = (n : ℝ) * δ := by simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin,
            nsmul_eq_mul]
    have hqLast_pos : 0 ≤ (qLast : ℝ) := by
      have h1 : δ ≤ w (Fin.last n) / (2 * (n + 1 : ℝ)) := min_le_right _ _
      have h2 : (n : ℝ) * δ ≤ w (Fin.last n) / 2 := by
        have h3 : (n : ℝ) ≤ n + 1 := by linarith
        have h4 : (n : ℝ) * (w (Fin.last n) / (2 * (n + 1 : ℝ))) ≤ w (Fin.last n) / 2 := by
          rw [mul_div_assoc', div_le_div_iff₀ (by positivity) two_pos]
          nlinarith [hw_pos (Fin.last n)]
        exact (mul_le_mul_of_nonneg_left h1 (Nat.cast_nonneg n)).trans h4
      have := (abs_le.1 hqLast_dist).1
      linarith [hw_pos (Fin.last n)]
    let u : StdSimplex n := ⟨fun i ↦ (qVec i : ℝ), fun i ↦ by
      dsimp only [Fin.eta, dite_eq_ite, qVec]
      split_ifs
      · exact le_of_lt (hq_pos _)
      · exact hqLast_pos,
      hqVec_sum⟩
    have hu_ball : u ∈ Metric.ball v ε := by
      rw [Metric.mem_ball, Subtype.dist_eq, dist_pi_lt_iff hε]
      intro i
      rw [Real.dist_eq]
      have h1 : |u.val i - w i| ≤ (n + 1 : ℝ) * δ := by
        dsimp only [u, qVec]
        split_ifs with hi
        · have hle : δ ≤ (n + 1 : ℝ) * δ :=
            le_mul_of_one_le_left (le_of_lt hδ_pos) (by norm_cast; omega)
          have heq : (⟨i.val, Nat.lt_succ_of_lt hi⟩ : Fin (n + 1)) = i := Fin.ext rfl
          rw [heq]
          exact (le_of_lt (hq_dist i)).trans hle
        · have hlast : i = Fin.last n := Fin.ext (by have := i.isLt; simp [Fin.val_last]; omega)
          rw [hlast]
          exact hqLast_dist.trans (mul_le_mul_of_nonneg_right (by linarith) (le_of_lt hδ_pos))
      have h2 : (n + 1 : ℝ) * δ ≤ ε / 4 := by
        have h3 : δ ≤ ε / (4 * (n + 1 : ℝ)) := min_le_left _ _
        calc (n + 1 : ℝ) * δ ≤ (n + 1 : ℝ) * (ε / (4 * (n + 1 : ℝ))) :=
              mul_le_mul_of_nonneg_left h3 (by positivity)
          _ = ε / 4 := by field_simp
      have htri : |u.val i - v.val i| ≤ |u.val i - w i| + |w i - v.val i| :=
        abs_sub_le (u.val i) (w i) (v.val i)
      linarith [hw_dist i]
    refine ⟨toX (embed n u), hball hu_ball, fun i ↦ ?_⟩
    change ∃ r : ℚ, (embed n u).val i = r
    rw [embed_apply]
    split_ifs with hi
    · exact ⟨qVec ⟨i, hi⟩, rfl⟩
    · exact ⟨0, by simp only [Rat.cast_zero]⟩
  exact ⟨⟨D, hD_count, hD_dense⟩⟩

/-- The second player wins the Rothberger game with full history (dovetailing over the finite
exceptional sets `face k \ U_{2k}`). -/
theorem wins_history : CoverGames.Wins .point .one .history InfiniteSimplexWeak := by
  classical
  -- Helper: given a cover `C` and a point `x`, pick a member of `C` containing `x` if one exists.
  let pick (C : Set (Set InfiniteSimplexWeak)) (x : InfiniteSimplexWeak) :
      Set InfiniteSimplexWeak :=
    if h : ∃ u ∈ C, x ∈ u then h.choose else ∅
  have hpick_mem : ∀ {C : Set (Set InfiniteSimplexWeak)}, CoverGames.Legal .point C →
      ∀ x : InfiniteSimplexWeak, pick C x ∈ C ∧ x ∈ pick C x := by
    intro C hC x
    obtain ⟨_, _, _, hcov⟩ := hC
    obtain ⟨u, huC, hxu⟩ := hcov {x} ⟨x, rfl⟩
    have hex : ∃ u ∈ C, x ∈ u := ⟨u, huC, hxu (mem_singleton x)⟩
    simpa [pick, hex] using hex.choose_spec
  let enum (S : Set SimplexPt) (j : ℕ) : SimplexPt :=
    if h : S.Finite ∧ S.Nonempty then
      (h.1.toFinset.equivFin.symm ⟨j % h.1.toFinset.card,
        Nat.mod_lt _ (Finset.card_pos.2 (h.1.toFinset_nonempty.2 h.2))⟩).val
    else vertex 0
  have henum_surj : ∀ {S : Set SimplexPt}, S.Finite → ∀ x ∈ S, ∃ j : ℕ, enum S j = x := by
    intro S hS x hx
    have hne : S.Nonempty := ⟨x, hx⟩
    have hboth : S.Finite ∧ S.Nonempty := ⟨hS, hne⟩
    let i : Fin hS.toFinset.card := hS.toFinset.equivFin ⟨x, hS.mem_toFinset.2 hx⟩
    refine ⟨i.val, ?_⟩
    dsimp only [enum]
    split_ifs
    have hmod : i.val % hS.toFinset.card = i.val := Nat.mod_eq_of_lt i.isLt
    have hfin : (⟨i.val % hS.toFinset.card,
        Nat.mod_lt _ (Finset.card_pos.2 (hS.toFinset_nonempty.2 hne))⟩ :
        Fin hS.toFinset.card) = i := Fin.ext hmod
    rw [hfin]
    simp only [Equiv.symm_apply_apply, i]
  let F : (ℕ → Set (Set InfiniteSimplexWeak)) → ℕ → Set (Set InfiniteSimplexWeak) := fun U n ↦
    if n % 2 = 0 then
      {pick (U n) (toX (vertex (n / 2 + 1)))}
    else
      let m := n / 2
      let k := (Nat.unpair m).1
      let j := (Nat.unpair m).2
      let W := pick (U (2 * k)) (toX (vertex (k + 1)))
      {pick (U n) (toX (enum (face k \ toX ⁻¹' W) j))}
  refine ⟨⟨F, ?_, ?_⟩⟩
  · intro U V n hUV
    dsimp only [F]
    split_ifs with hpar
    · rw [hUV n (show CoverGames.Memory.sees .history n n from le_rfl)]
    · have hk_le : 2 * (Nat.unpair (n / 2)).1 ≤ n := by
        have h1 : (Nat.unpair (n / 2)).1 ≤ n / 2 := Nat.unpair_left_le (n / 2)
        omega
      rw [hUV (2 * (Nat.unpair (n / 2)).1)
        (show CoverGames.Memory.sees .history n (2 * (Nat.unpair (n / 2)).1) from hk_le),
        hUV n (show CoverGames.Memory.sees .history n n from le_rfl)]
  · intro U hU
    refine ⟨fun n ↦ ?_, ?_⟩
    · dsimp only [F]
      split_ifs with hpar
      · exact ⟨singleton_subset_iff.2 (hpick_mem (hU n) _).1,
          show CoverGames.Size.allows .one _ from ⟨_, rfl⟩⟩
      · exact ⟨singleton_subset_iff.2 (hpick_mem (hU n) _).1,
          show CoverGames.Size.allows .one _ from ⟨_, rfl⟩⟩
    · intro s hs
      obtain ⟨z, rfl⟩ := hs
      obtain ⟨k, hkf⟩ := exists_mem_face (ofX z)
      let W := pick (U (2 * k)) (toX (vertex (k + 1)))
      have hW_mem : W ∈ U (2 * k) ∧ toX (vertex (k + 1)) ∈ W :=
        hpick_mem (hU (2 * k)) _
      by_cases hzW : z ∈ W
      · refine ⟨W, mem_iUnion.2 ⟨2 * k, ?_⟩, singleton_subset_iff.2 hzW⟩
        dsimp only [F]
        have hpar : (2 * k) % 2 = 0 := by omega
        rw [ite_eq_left_iff.2 fun h ↦ (h hpar).elim, show (2 * k) / 2 = k by omega]
        exact mem_singleton W
      · have hW_open : IsOpen W := (hU (2 * k)).2.1 W hW_mem.1
        have hfin : (face k \ toX ⁻¹' W).Finite := (isOpen_iff.1 hW_open).2 k hW_mem.2
        obtain ⟨j, hj⟩ := henum_surj hfin (ofX z) ⟨hkf, hzW⟩
        let m : ℕ := Nat.pair k j
        let n : ℕ := 2 * m + 1
        have hodd : ¬ (n % 2 = 0) := by dsimp only [n]; omega
        have hdiv : n / 2 = m := by dsimp only [n]; omega
        have hunpair : Nat.unpair m = (k, j) := Nat.unpair_pair k j
        let W' := pick (U n) z
        refine ⟨W', mem_iUnion.2 ⟨n, ?_⟩, singleton_subset_iff.2 (hpick_mem (hU n) z).2⟩
        dsimp only [F]
        rw [ite_eq_right_iff.2 fun h ↦ (hodd h).elim]
        simp only [hdiv, hunpair]
        change W' ∈ {pick (U n) (toX (enum (face k \ toX ⁻¹' W) j))}
        rw [hj]
        exact mem_singleton W'

/-- The image in `Δ^∞` of a compact subset of a finite face `Δ^M` has weakly open complement. -/
private theorem isWeakOpen_compl_image_compact {M : ℕ} {C : Set (StdSimplex M)} (hC : IsCompact C) :
    IsWeakOpen (embed M '' C)ᶜ := by
  intro m
  rw [preimage_compl, ← isClosed_compl_iff, compl_compl]
  by_cases hm : m ≤ M
  · have heq : embed m ⁻¹' (embed M '' C) = stdInc hm ⁻¹' C := by
      ext v
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨w, hw, hwe⟩
        rw [← embed_stdInc hm v] at hwe
        exact (embed_injective M hwe) ▸ hw
      · intro hv
        exact ⟨stdInc hm v, hv, embed_stdInc hm v⟩
    rw [heq]
    exact hC.isClosed.preimage (continuous_stdInc hm)
  · have hle : M ≤ m := le_of_lt (not_le.1 hm)
    have hcomp : IsCompact (stdInc hle '' C) := hC.image (continuous_stdInc hle)
    have heq : embed m ⁻¹' (embed M '' C) = stdInc hle '' C := by
      ext v
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨w, hw, hwe⟩
        rw [← embed_stdInc hle w] at hwe
        exact ⟨w, hw, embed_injective m hwe⟩
      · rintro ⟨w, hw, rfl⟩
        exact ⟨w, hw, (embed_stdInc hle w).symm⟩
    rw [heq]
    exact hcomp.isClosed

/-- The space is connected by embedded arcs: any two distinct points `x, y ∈ face N` are joined by
the two-segment path through `vertex (N + 1)`. -/
instance embeddedArcConnected : ArcConnectedSpace InfiniteSimplexWeak := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨nx, hnx⟩ := exists_mem_face (ofX x)
  obtain ⟨ny, hny⟩ := exists_mem_face (ofX y)
  let N : ℕ := max nx ny
  have hxN : ofX x ∈ face N := face_mono (le_max_left nx ny) hnx
  have hyN : ofX y ∈ face N := face_mono (le_max_right nx ny) hny
  rw [← range_embed_eq_face N] at hxN hyN
  obtain ⟨vx, hvx⟩ := hxN
  obtain ⟨vy, hvy⟩ := hyN
  -- Lift `vx, vy` to `StdSimplex (N + 1)` and define the apex `vz = stdVertex (N + 1)`.
  let vx' : StdSimplex (N + 1) := stdInc (Nat.le_succ N) vx
  let vy' : StdSimplex (N + 1) := stdInc (Nat.le_succ N) vy
  let vz' : StdSimplex (N + 1) :=
    ⟨fun i ↦ if i = Fin.last (N + 1) then 1 else 0,
      fun i ↦ by dsimp only; split_ifs <;> norm_num,
      by simp only [Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]⟩
  have hvx'_embed : embed (N + 1) vx' = ofX x := by rw [embed_stdInc, hvx]
  have hvy'_embed : embed (N + 1) vy' = ofX y := by rw [embed_stdInc, hvy]
  have hvz'_embed : embed (N + 1) vz' = vertex (N + 1) := by
    apply Subtype.ext
    ext k
    rw [embed_apply, vertex_apply]
    by_cases h1 : k < N + 1 + 1
    · simp only [h1, ↓reduceDIte]
      by_cases h2 : N + 1 = k
      · simp only [Fin.ext_iff, Fin.val_last, h2, ↓reduceIte, vz']
      · simp only [Fin.ext_iff, Fin.val_last, Ne.symm h2, ↓reduceIte, h2, vz']
    · simp only [h1, ↓reduceDIte]
      rw [ite_eq_right_iff.2 (by omega)]
  -- Two-segment continuous map `γ₀ : unitInterval → StdSimplex (N + 1)`.
  let γ₀Fun : unitInterval → Fin (N + 1 + 1) → ℝ := fun t i ↦
    if (t : ℝ) ≤ 1 / 2 then
      (1 - 2 * (t : ℝ)) * vx'.val i + (2 * (t : ℝ)) * vz'.val i
    else
      (2 * (t : ℝ) - 1) * vy'.val i + (2 - 2 * (t : ℝ)) * vz'.val i
  have hγ₀_nonneg : ∀ t i, 0 ≤ γ₀Fun t i := fun t i ↦ by
    dsimp only [one_div, γ₀Fun]
    split_ifs with h
    · exact add_nonneg (mul_nonneg (by linarith) (vx'.property.1 i))
        (mul_nonneg (by linarith [t.property.1]) (vz'.property.1 i))
    · exact add_nonneg (mul_nonneg (by linarith) (vy'.property.1 i))
        (mul_nonneg (by linarith [t.property.2]) (vz'.property.1 i))
  have hγ₀_sum : ∀ t, ∑ i, γ₀Fun t i = 1 := fun t ↦ by
    dsimp only [one_div, γ₀Fun]
    split_ifs with h
    · simp only [Finset.sum_add_distrib, ← Finset.mul_sum, vx'.property.2, vz'.property.2]
      ring
    · simp only [Finset.sum_add_distrib, ← Finset.mul_sum, vy'.property.2, vz'.property.2]
      ring
  let γ₀ : unitInterval → StdSimplex (N + 1) := fun t ↦ ⟨γ₀Fun t, hγ₀_nonneg t, hγ₀_sum t⟩
  have hγ₀_cont : Continuous γ₀ := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    have hcont1 : Continuous (fun t : unitInterval ↦
        (1 - 2 * (t : ℝ)) * vx'.val i + (2 * (t : ℝ)) * vz'.val i) := by fun_prop
    have hcont2 : Continuous (fun t : unitInterval ↦
        (2 * (t : ℝ) - 1) * vy'.val i + (2 - 2 * (t : ℝ)) * vz'.val i) := by fun_prop
    refine Continuous.if_le hcont1 hcont2 continuous_subtypeVal continuous_const ?_
    intro t ht
    change (t : ℝ) = 1 / 2 at ht
    rw [ht]
    ring
  have hγ₀_last : ∀ t : unitInterval, (γ₀ t).val (Fin.last (N + 1)) =
      if (t : ℝ) ≤ 1 / 2 then 2 * (t : ℝ) else 2 - 2 * (t : ℝ) := fun t ↦ by
    by_cases h : (t : ℝ) ≤ 1 / 2 <;> simp [γ₀, γ₀Fun, vx', vy', vz', stdInc]
  have hγ₀_inj : Function.Injective γ₀ := by
    intro t₁ t₂ h
    have hlast := congrArg (fun v : StdSimplex (N + 1) ↦ v.val (Fin.last (N + 1))) h
    rw [hγ₀_last t₁, hγ₀_last t₂] at hlast
    by_cases h1 : (t₁ : ℝ) ≤ 1 / 2 <;> by_cases h2 : (t₂ : ℝ) ≤ 1 / 2
    · simp only [h1, h2, ↓reduceIte] at hlast
      exact Subtype.ext (by linarith)
    · simp only [h1, h2, ↓reduceIte] at hlast
      have hsym : 2 * (t₁ : ℝ) = 2 - 2 * (t₂ : ℝ) := hlast
      have hpos : 0 < 1 - 2 * (t₁ : ℝ) := by linarith
      have hxy_val : vx' = vy' := by
        apply Subtype.ext
        funext i
        have hi := congrArg (fun v : StdSimplex (N + 1) ↦ v.val i) h
        dsimp only [one_div, γ₀, γ₀Fun] at hi
        simp only [h1, h2, ↓reduceIte] at hi
        have hcoeff : 1 - 2 * (t₁ : ℝ) = 2 * (t₂ : ℝ) - 1 := by linarith
        rw [← hsym, ← hcoeff] at hi
        nlinarith
      exact (hxy (ofX_injective (by rw [← hvx'_embed, ← hvy'_embed, hxy_val]))).elim
    · simp only [h1, h2, ↓reduceIte] at hlast
      have hsym : 2 - 2 * (t₁ : ℝ) = 2 * (t₂ : ℝ) := hlast
      have hpos : 0 < 1 - 2 * (t₂ : ℝ) := by linarith
      have hxy_val : vx' = vy' := by
        apply Subtype.ext
        funext i
        have hi := congrArg (fun v : StdSimplex (N + 1) ↦ v.val i) h
        dsimp only [one_div, γ₀, γ₀Fun] at hi
        simp only [h1, h2, ↓reduceIte] at hi
        have hcoeff : 2 * (t₁ : ℝ) - 1 = 1 - 2 * (t₂ : ℝ) := by linarith
        rw [hsym, hcoeff] at hi
        nlinarith
      exact (hxy (ofX_injective (by rw [← hvx'_embed, ← hvy'_embed, hxy_val]))).elim
    · simp only [h1, h2, ↓reduceIte] at hlast
      exact Subtype.ext (by linarith)
  have hγ₀_0 : γ₀ 0 = vx' := by
    apply Subtype.ext; funext i
    dsimp only [one_div, Icc.coe_zero, inv_nonneg, Nat.ofNat_nonneg, γ₀Fun, γ₀]
    rw [ite_eq_left_iff.2 (by norm_num)]
    simp only [mul_zero, sub_zero, one_mul, zero_mul, add_zero]
  have hγ₀_1 : γ₀ 1 = vy' := by
    apply Subtype.ext; funext i
    dsimp only [one_div, Icc.coe_one, γ₀Fun, γ₀]
    rw [ite_eq_right_iff.2 (by norm_num)]
    simp only [mul_one, sub_self, zero_mul, add_zero]; ring
  have hγ0 : toX (embed (N + 1) (γ₀ 0)) = x := by
    rw [hγ₀_0, hvx'_embed]
  have hγ1 : toX (embed (N + 1) (γ₀ 1)) = y := by
    rw [hγ₀_1, hvy'_embed]
  let γ : Path x y := ⟨⟨fun t ↦ toX (embed (N + 1) (γ₀ t)),
    (continuous_embed (N + 1)).comp hγ₀_cont⟩, hγ0, hγ1⟩
  have hγ_inj : Function.Injective γ :=
    (toX_injective.comp (embed_injective (N + 1))).comp hγ₀_inj
  -- Prove `IsEmbedding γ` by showing every open `u ⊆ unitInterval` is `γ ⁻¹' U` for some open `U`.
  refine ⟨γ, Topology.IsEmbedding.mk ?_ hγ_inj⟩
  rw [Topology.isInducing_iff]
  refine le_antisymm (continuous_iff_le_induced.1 γ.continuous) ?_
  intro u hu
  rw [isOpen_induced_iff]
  -- For each `t ∈ u`, construct an open `U_t` in `InfiniteSimplexWeak` with `γ t ∈ U_t` and
  -- `γ ⁻¹' U_t ⊆ u`.
  have hloc : ∀ t ∈ u, ∃ U : Set InfiniteSimplexWeak, IsOpen U ∧ γ t ∈ U ∧ γ ⁻¹' U ⊆ u := by
    intro t ht
    let K : Set SimplexPt := embed (N + 1) '' (γ₀ '' uᶜ)
    let Z : Set SimplexPt := range vertex
    let U : Set InfiniteSimplexWeak := ofX ⁻¹' (K ∪ (Z \ {ofX (γ t)}))ᶜ
    have hK_weak : IsWeakOpen Kᶜ :=
      isWeakOpen_compl_image_compact ((hu.isClosed_compl.isCompact).image hγ₀_cont)
    have hU_open : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨by
        change IsWeakOpen (K ∪ (Z \ {ofX (γ t)}))ᶜ
        rw [compl_union]
        exact isWeakOpen_inter hK_weak (isWeakOpen_compl_of_finite_inter fun r ↦
          (range_vertex_inter_face_finite r).subset (inter_subset_inter_left _ sdiff_subset)),
        fun m hm ↦ ?_⟩
      -- If `vertex (m + 1) ∈ U`, then `vertex (m + 1) = ofX (γ t)`.
      have hvm : vertex (m + 1) = ofX (γ t) := by
        by_contra hne
        exact hm (Or.inr ⟨mem_range_self (m + 1), hne⟩)
      -- Therefore `face m \ U ⊆ (face m ∩ range (embed (N+1) ∘ γ₀)) ∪ (face m ∩ Z)`.
      have hsub : face m \ toX ⁻¹' U ⊆
          (face m ∩ range (fun s ↦ embed (N + 1) (γ₀ s))) ∪ (Z ∩ face m) := by
        rintro p ⟨hpf, hpnot⟩
        have hpnot' : p ∈ K ∪ (Z \ {ofX (γ t)}) := not_not.1 hpnot
        rcases hpnot' with ⟨_, ⟨s, _, rfl⟩, rfl⟩ | ⟨hpZ, _⟩
        · exact Or.inl ⟨hpf, mem_range_self s⟩
        · exact Or.inr ⟨hpZ, hpf⟩
      refine Set.Finite.subset (Set.Finite.union ?_ (range_vertex_inter_face_finite m)) hsub
      -- Show `face m ∩ range (embed (N + 1) ∘ γ₀)` is finite (at most `{ofX x, ofX y}`).
      refine ((Set.finite_singleton (ofX x)).union (Set.finite_singleton (ofX y))).subset ?_
      rintro p ⟨hpf, s, rfl⟩
      by_cases hs0 : s = 0
      · left; subst hs0; exact congrArg ofX hγ0
      by_cases hs1 : s = 1
      · right; subst hs1; exact congrArg ofX hγ1
      exfalso
      have hs_pos : 0 < (s : ℝ) := lt_of_le_of_ne s.property.1 (fun h ↦ hs0 (Subtype.ext h.symm))
      have hs_lt1 : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))
      have hlast_pos : 0 < (embed (N + 1) (γ₀ s)).val (Fin.last (N + 1)).val := by
        simp only [embed_apply, Fin.isLt, ↓reduceDIte, Fin.eta, hγ₀_last s]
        split_ifs <;> linarith
      have hNm : N + 1 ≤ m := by
        by_contra hgt
        have := hpf (N + 1) (not_le.1 hgt)
        simp only [Fin.val_last] at hlast_pos
        linarith
      have hmN : m + 1 ≤ N + 1 := vertex_mem_face_iff.1 (by
        rw [hvm]; exact range_embed_eq_face (N + 1) ▸ mem_range_self (γ₀ t))
      omega
    refine ⟨U, hU_open, ?_, ?_⟩
    · change ofX (γ t) ∉ K ∪ (Z \ {ofX (γ t)})
      rintro (⟨_, ⟨s, hsu, rfl⟩, hse⟩ | ⟨_, hne⟩)
      · exact hsu ((hγ_inj (ofX_injective hse)) ▸ ht)
      · exact hne rfl
    · intro s hsU
      by_contra hsu
      exact hsU (Or.inl ⟨γ₀ s, ⟨s, hsu, rfl⟩, rfl⟩)
  choose U hU_open hU_mem hU_sub using hloc
  refine ⟨⋃ t : u, U t.val t.property, isOpen_iUnion fun t ↦ hU_open t.val t.property, ?_⟩
  ext s
  simp only [mem_preimage, mem_iUnion]
  exact ⟨fun ⟨t, hst⟩ ↦ hU_sub t.val t.property hst,
    fun hs ↦ ⟨⟨s, hs⟩, hU_mem s hs⟩⟩

end InfiniteSimplexWeak

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.MinimalHausdorffIdentification
section _Consolidated_004

/-!
# The ordered-column presentation of the minimal Hausdorff space

The ordered column has order type `ω + 1 + ω*`. Its left and right points are indexed
from zero: index `m` represents the positive integer `m + 1` or its negative.
Columns are also indexed from zero. Adding two poles with the prescribed one-sided
column tails gives a space homeomorphic to `NonUrysohn`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MinimalHausdorff

/-- The ordered set `1, 2, …, ω, …, -2, -1`, with finite indices shifted down by one. -/
def Column := WithTop ℕ ⊕ₗ ℕᵒᵈ

instance : LinearOrder Column := inferInstanceAs (LinearOrder (WithTop ℕ ⊕ₗ ℕᵒᵈ))
instance : TopologicalSpace Column := Preorder.topology Column
instance : OrderTopology Column := ⟨rfl⟩

/-- The central point of the ordered column. -/
def center : Column := toLex (Sum.inl ⊤)

/-- A point on the increasing left side. -/
def left (m : ℕ) : Column := toLex (Sum.inl (m : WithTop ℕ))

/-- A point on the decreasing right side. -/
def right (m : ℕ) : Column := toLex (Sum.inr (OrderDual.toDual m))

/-- Every column point is central or lies on one of the two sides. -/
theorem column_cases (x : Column) : x = center ∨ (∃ m, x = left m) ∨ ∃ m, x = right m := by
  obtain ⟨x | x, rfl⟩ := toLex.surjective x
  · cases x with
    | top => exact .inl rfl
    | coe m => exact .inr (.inl ⟨m, rfl⟩)
  · exact .inr (.inr ⟨x, rfl⟩)

/-- The left points are ordered by their indices. -/
@[simp] theorem left_lt_left {m n : ℕ} : left m < left n ↔ m < n := by
  exact Sum.Lex.inl_lt_inl_iff.trans WithTop.coe_lt_coe

/-- The right points are ordered by the reverse of their indices. -/
@[simp] theorem right_lt_right {m n : ℕ} : right m < right n ↔ n < m :=
  Sum.Lex.inr_lt_inr_iff

/-- Every left point is below the centre. -/
@[simp] theorem left_lt_center (m : ℕ) : left m < center := by
  exact Sum.Lex.inl_lt_inl_iff.2 (WithTop.coe_lt_top m)

/-- Every right point is above the centre. -/
@[simp] theorem center_lt_right (m : ℕ) : center < right m := Sum.Lex.inl_lt_inr _ _

/-- Every left point is below every right point. -/
@[simp] theorem left_lt_right (m n : ℕ) : left m < right n := Sum.Lex.inl_lt_inr _ _

/-- Distinct indices give distinct left points. -/
@[simp] theorem left_inj {m n : ℕ} : left m = left n ↔ m = n := by
  change toLex (Sum.inl (m : WithTop ℕ) : WithTop ℕ ⊕ ℕᵒᵈ) =
    toLex (Sum.inl (n : WithTop ℕ)) ↔ m = n
  simp only [EmbeddingLike.apply_eq_iff_eq, Sum.inl.injEq, Nat.cast_inj]

/-- Distinct indices give distinct right points. -/
@[simp] theorem right_inj {m n : ℕ} : right m = right n ↔ m = n := by
  change toLex (Sum.inr (OrderDual.toDual m) : WithTop ℕ ⊕ ℕᵒᵈ) =
    toLex (Sum.inr (OrderDual.toDual n)) ↔ m = n
  simp only [EmbeddingLike.apply_eq_iff_eq, Sum.inr.injEq]

/-- Every point on the left side is isolated in the order topology. -/
theorem isOpen_singleton_left (m : ℕ) : IsOpen ({left m} : Set Column) := by
  cases m with
  | zero =>
    have h : Iio (left 1) = ({left 0} : Set Column) := by
      ext x
      rcases column_cases x with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · simp only [mem_Iio, not_lt_of_gt (left_lt_center 1), mem_singleton_iff,
          ne_of_gt (left_lt_center 0)]
      · simp only [mem_Iio, left_lt_left, mem_singleton_iff, left_inj]
        omega
      · simp only [mem_Iio, not_lt_of_gt (left_lt_right 1 n), mem_singleton_iff,
          ne_of_gt (left_lt_right 0 n)]
    rw [← h]
    exact isOpen_Iio
  | succ m =>
    have h : Ioo (left m) (left (m + 2)) = ({left (m + 1)} : Set Column) := by
      ext x
      rcases column_cases x with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · simp only [mem_Ioo, left_lt_center, not_lt_of_gt (left_lt_center (m + 2)), and_false,
          mem_singleton_iff, ne_of_gt (left_lt_center (m + 1))]
      · simp only [mem_Ioo, left_lt_left, mem_singleton_iff, left_inj]
        omega
      · simp [ne_of_gt (left_lt_right (m + 1) n),
          not_lt_of_gt (left_lt_right (m + 2) n)]
    rw [← h]
    exact isOpen_Ioo

/-- Every point on the right side is isolated in the order topology. -/
theorem isOpen_singleton_right (m : ℕ) : IsOpen ({right m} : Set Column) := by
  cases m with
  | zero =>
    have h : Ioi (right 1) = ({right 0} : Set Column) := by
      ext x
      rcases column_cases x with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · simp only [mem_Ioi, not_lt_of_gt (center_lt_right 1), mem_singleton_iff,
          ne_of_lt (center_lt_right 0)]
      · simp only [mem_Ioi, not_lt_of_gt (left_lt_right n 1), mem_singleton_iff,
          ne_of_lt (left_lt_right n 0)]
      · simp only [mem_Ioi, right_lt_right, mem_singleton_iff, right_inj]
        omega
    rw [← h]
    exact isOpen_Ioi
  | succ m =>
    have h : Ioo (right (m + 2)) (right m) = ({right (m + 1)} : Set Column) := by
      ext x
      rcases column_cases x with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · simp only [mem_Ioo, not_lt_of_gt (center_lt_right (m + 2)), center_lt_right, and_true,
          mem_singleton_iff, ne_of_lt (center_lt_right (m + 1))]
      · simp [ne_of_lt (left_lt_right n (m + 1)),
          not_lt_of_gt (left_lt_right n (m + 2))]
      · simp only [mem_Ioo, right_lt_right, mem_singleton_iff, right_inj]
        omega
    rw [← h]
    exact isOpen_Ioo

/-- The left side converges to the central point in the order topology. -/
theorem tendsto_left : Tendsto left atTop (𝓝 center) := by
  rw [tendsto_order]
  constructor
  · intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact (lt_irrefl _ hx).elim
    · exact (eventually_gt_atTop m).mono fun n hn ↦ left_lt_left.2 hn
    · exact (not_lt_of_gt (center_lt_right m) hx).elim
  · intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact (lt_irrefl _ hx).elim
    · exact (not_lt_of_gt (left_lt_center m) hx).elim
    · exact .of_forall fun n ↦ left_lt_right n m

/-- The right side converges to the central point in the order topology. -/
theorem tendsto_right : Tendsto right atTop (𝓝 center) := by
  rw [tendsto_order]
  constructor
  · intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact (lt_irrefl _ hx).elim
    · exact .of_forall fun n ↦ left_lt_right m n
    · exact (not_lt_of_gt (center_lt_right m) hx).elim
  · intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · exact (lt_irrefl _ hx).elim
    · exact (not_lt_of_gt (left_lt_center m) hx).elim
    · exact (eventually_gt_atTop m).mono fun n hn ↦ right_lt_right.2 hn

/-- A subset of the ordered column is open exactly when, if it contains the centre,
it contains a tail of each side. -/
theorem isOpen_column_iff {U : Set Column} :
    IsOpen U ↔ (center ∈ U → (∀ᶠ m in atTop, left m ∈ U) ∧
      ∀ᶠ m in atTop, right m ∈ U) := by
  constructor
  · intro hU hc
    exact ⟨tendsto_left.eventually (hU.mem_nhds hc),
      tendsto_right.eventually (hU.mem_nhds hc)⟩
  · intro hU
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩
    · obtain ⟨hl, hr⟩ := hU hx
      obtain ⟨M, hM⟩ := eventually_atTop.1 (hl.and hr)
      refine mem_of_superset (Ioo_mem_nhds (left_lt_center M) (center_lt_right M)) ?_
      intro y hy
      rcases column_cases y with rfl | ⟨n, rfl⟩ | ⟨n, rfl⟩
      · exact hx
      · exact (hM n (le_of_lt (left_lt_left.1 hy.1))).1
      · exact (hM n (le_of_lt (right_lt_right.1 hy.2))).2
    · exact mem_of_superset ((isOpen_singleton_left m).mem_nhds rfl)
        (singleton_subset_iff.2 hx)
    · exact mem_of_superset ((isOpen_singleton_right m).mem_nhds rfl)
        (singleton_subset_iff.2 hx)

/-- Side `false` is the positive side, and side `true` is the negative side. -/
def side (i : Bool) (m : ℕ) : Column := if i then right m else left m

/-- The open sets of the product with a discrete set of column indices are precisely
those whose sections in every column are open. -/
theorem isOpen_product_iff {U : Set (Column × ℕ)} :
    IsOpen U ↔ ∀ n, IsOpen ((fun x ↦ (x, n)) ⁻¹' U) := by
  constructor
  · intro h n
    exact h.preimage (continuous_id.prodMk continuous_const)
  · intro h
    rw [isOpen_prod_iff]
    intro x n hx
    refine ⟨(fun x ↦ (x, n)) ⁻¹' U, {n}, h n, isOpen_discrete _, hx, rfl, ?_⟩
    rintro ⟨y, m⟩ ⟨hy, hm⟩
    obtain rfl := mem_singleton_iff.1 hm
    exact hy

/-- The product of the ordered column with the discrete natural numbers, with two
additional poles. Index `n` denotes the positive column number `n + 1`. -/
def Space := Bool ⊕ (Column × ℕ)

/-- The topology extends the product topology by one-sided tails at the two poles. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (Sum.inr ⁻¹' U : Set (Column × ℕ)) ∧
    ∀ i, Sum.inl i ∈ U → ∀ᶠ n in atTop, ∀ m, Sum.inr (side i m, n) ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ .of_forall fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1,
    fun i hi ↦ ((hU.2 i hi.1).and (hV.2 i hi.2)).mono fun n hn m ↦ ⟨hn.1 m, hn.2 m⟩⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [isOpen_iff_mem_nhds]
      rintro x ⟨U, hUS, hxU⟩
      exact mem_of_superset ((hS U hUS).1.mem_nhds hxU) fun y hy ↦ ⟨U, hUS, hy⟩
    · rintro i ⟨U, hUS, hiU⟩
      exact ((hS U hUS).2 i hiU).mono fun n hn m ↦ ⟨U, hUS, hn m⟩

/-- The topology of the ordered-column presentation, stated directly. -/
theorem isOpen_space_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (Sum.inr ⁻¹' U : Set (Column × ℕ)) ∧
      ∀ i, Sum.inl i ∈ U → ∀ᶠ n in atTop, ∀ m, Sum.inr (side i m, n) ∈ U := Iff.rfl

/-- The reindexing from the ordered-column presentation to the two-pole presentation. -/
def toNonUrysohn : Space → NonUrysohn
  | .inl i => .pole i
  | .inr (x, n) => match ofLex x with
    | .inl none => .mid n
    | .inl (some m) => .iso false n m
    | .inr m => .iso true n m

/-- The inverse reindexing, sending each pair of convergent sequences to its ordered column. -/
def fromNonUrysohn : NonUrysohn → Space
  | .pole i => .inl i
  | .mid n => .inr (center, n)
  | .iso i n m => .inr (side i m, n)

/-- The positive and negative poles map to the corresponding poles. -/
@[simp] theorem toNonUrysohn_pole (i : Bool) : toNonUrysohn (.inl i) = .pole i := rfl

/-- The central point of column `n` maps to its limit point. -/
@[simp] theorem toNonUrysohn_center (n : ℕ) :
    toNonUrysohn (.inr (center, n)) = .mid n := rfl

/-- The side points map to the corresponding isolated points. -/
@[simp] theorem toNonUrysohn_side (i : Bool) (n m : ℕ) :
    toNonUrysohn (.inr (side i m, n)) = .iso i n m := by cases i <;> rfl

/-- The two point correspondences are inverse. -/
theorem from_to (x : Space) : fromNonUrysohn (toNonUrysohn x) = x := by
  rcases x with i | ⟨x, n⟩
  · rfl
  · rcases column_cases x with rfl | ⟨m, rfl⟩ | ⟨m, rfl⟩ <;> rfl

/-- The two point correspondences are inverse. -/
theorem to_from (x : NonUrysohn) : toNonUrysohn (fromNonUrysohn x) = x := by
  cases x with
  | pole i => rfl
  | mid n => rfl
  | iso i n m => exact toNonUrysohn_side i n m

/-- The point correspondence is a bijection. -/
def equiv : Space ≃ NonUrysohn where
  toFun := toNonUrysohn
  invFun := fromNonUrysohn
  left_inv := from_to
  right_inv := to_from

/-- The reindexing preserves and reflects open sets. -/
theorem isOpen_preimage_iff {U : Set NonUrysohn} :
    IsOpen (toNonUrysohn ⁻¹' U) ↔ IsOpen U := by
  rw [isOpen_space_iff, isOpen_product_iff, NonUrysohn.isOpen_iff]
  constructor
  · rintro ⟨hcol, hpole⟩
    refine ⟨?_, fun n hn ↦ ?_⟩
    · intro i hi
      exact (hpole i hi).mono fun n hn m ↦ by
        have h := hn m
        change toNonUrysohn (.inr (side i m, n)) ∈ U at h
        simpa only [toNonUrysohn_side] using h
    · have h := isOpen_column_iff.1 (hcol n) hn
      exact (h.1.and h.2).mono fun m hm i ↦ by
        cases i
        · exact hm.1
        · exact hm.2
  · rintro ⟨hpole, hmid⟩
    refine ⟨fun n ↦ isOpen_column_iff.2 fun hn ↦ ?_, ?_⟩
    · exact ⟨(hmid n hn).mono fun m hm ↦ hm false,
        (hmid n hn).mono fun m hm ↦ hm true⟩
    · intro i hi
      exact (hpole i hi).mono fun n hn m ↦ by
        change toNonUrysohn (.inr (side i m, n)) ∈ U
        rw [toNonUrysohn_side]
        exact hn m

/-- The ordered-column presentation is homeomorphic to the countable non-Urysohn space. -/
def homeomorph : Space ≃ₜ NonUrysohn where
  toEquiv := equiv
  continuous_toFun := continuous_def.2 fun U hU ↦ isOpen_preimage_iff.2 hU
  continuous_invFun := continuous_def.2 fun U hU ↦ isOpen_preimage_iff.1 (by
    change IsOpen (toNonUrysohn ⁻¹' (fromNonUrysohn ⁻¹' U))
    simpa only [preimage_preimage, Function.comp_def, from_to, preimage_id'] using hU)

end TopologyByExample.MinimalHausdorff

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.MixedLimits
section _Consolidated_005

/-!
# A dispersion point and two kinds of limits

Mixing cofinite and cocountable limits forces certain self-maps to
be constant. The translation maps of an H-space would then give
two different absorbing elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- A point below a dense set of isolated points, with two distinct
limits for each of the two filters. -/
inductive MixedLimits
  | hub
  | dot (i : ℕ ⊕ ℝ)
  | tip (kind label : Bool)

namespace MixedLimits

instance : Nonempty MixedLimits := ⟨hub⟩

instance : Nontrivial MixedLimits := ⟨hub, dot (.inl 0), by simp⟩

instance : TopologicalSpace MixedLimits where
  IsOpen U := (hub ∈ U → ∀ i, dot i ∈ U) ∧
    (∀ b, tip false b ∈ U → {n : ℕ | dot (.inl n) ∉ U}.Finite) ∧
    (∀ b, tip true b ∈ U → {r : ℝ | dot (.inr r) ∉ U}.Countable)
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := by
    refine ⟨fun h i ↦ ⟨hu.1 h.1 i, hv.1 h.2 i⟩, fun b h ↦ ?_, fun b h ↦ ?_⟩
    · apply ((hu.2.1 b h.1).union (hv.2.1 b h.2)).subset
      intro n hn
      exact not_and_or.mp hn
    · apply ((hu.2.2 b h.1).union (hv.2.2 b h.2)).mono
      intro r hr
      exact not_and_or.mp hr
  isOpen_sUnion _ hs := by
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨U, hu, hh⟩ i
      exact ⟨U, hu, (hs U hu).1 hh i⟩
    · rintro b ⟨U, hu, hh⟩
      exact ((hs U hu).2.1 b hh).subset fun _ h hn ↦ h ⟨U, hu, hn⟩
    · rintro b ⟨U, hu, hh⟩
      refine Set.Countable.mono ?_ ((hs U hu).2.2 b hh)
      exact fun _ h hn ↦ h ⟨U, hu, hn⟩

private theorem closed_tip (a b : Bool) : IsClosed ({tip a b} : Set MixedLimits) := by
  apply isOpen_compl_iff.mp
  exact ⟨by simp, by simp, by simp⟩

private theorem open_dot (i : ℕ ⊕ ℝ) : IsOpen ({dot i} : Set MixedLimits) :=
  ⟨by simp, by simp, by simp⟩

private theorem open_without (i : ℕ ⊕ ℝ) :
    IsOpen ({hub, dot i}ᶜ : Set MixedLimits) := by
  cases i <;> exact ⟨by simp, by simp, by simp⟩

private theorem open_no_hub : IsOpen ({hub}ᶜ : Set MixedLimits) :=
  ⟨by simp, by simp, by simp⟩

private theorem open_tip (a b : Bool) : IsOpen (insert (tip a b) (range dot)) :=
  ⟨by simp, by simp, by simp⟩

private theorem dense_dots : DenseRange dot := by
  intro x
  apply mem_closure_iff.mpr
  intro U hu hx
  cases x with
  | hub => exact ⟨_, hu.1 hx (.inl 0), mem_range_self _⟩
  | dot i => exact ⟨_, hx, mem_range_self i⟩
  | tip a b =>
    cases a with
    | false =>
      obtain ⟨n, hn⟩ := (hu.2.1 b hx).exists_notMem
      exact ⟨_, not_not.mp hn, mem_range_self (Sum.inl n)⟩
    | true =>
      obtain ⟨r, hr⟩ : ∃ r : ℝ, dot (.inr r) ∈ U := by
        by_contra! h
        exact not_countable_univ ((hu.2.2 b hx).mono (fun r _ ↦ h r))
      exact ⟨_, hr, mem_range_self (Sum.inr r)⟩

private theorem all_of_closed {S : Set MixedLimits} (hs : IsClosed S)
    (h : ∀ i, dot i ∈ S) : S = univ :=
  eq_univ_of_forall fun x ↦ closure_minimal (range_subset_iff.mpr h) hs (dense_dots x)

private theorem connected : PreconnectedSpace MixedLimits := by
  apply preconnectedSpace_iff_clopen.mpr
  intro S hs
  by_cases h : hub ∈ S
  · exact Or.inr (all_of_closed hs.1 (hs.2.1 h))
  have hc := all_of_closed hs.2.isClosed_compl (hs.1.isOpen_compl.1 h)
  left
  simpa only [compl_compl, compl_univ] using congrArg (fun s : Set MixedLimits ↦ sᶜ) hc

private theorem deleted : IsTotallyDisconnected ({hub}ᶜ : Set MixedLimits) := by
  intro S hs hc
  by_cases hd : ∃ i, dot i ∈ S
  · obtain ⟨i, hi⟩ := hd
    have hh : S ⊆ {dot i} ∪ ({hub, dot i}ᶜ : Set MixedLimits) := by
      intro x hx
      by_cases he : x = dot i
      · exact .inl he
      exact .inr (fun h ↦ h.elim (hs hx) he)
    have hd : Disjoint ({dot i} : Set MixedLimits) {hub, dot i}ᶜ := by simp only [
        disjoint_singleton_left, mem_compl_iff, mem_insert_iff, reduceCtorEq, mem_singleton_iff,
        or_true, not_true_eq_false, not_false_eq_true]
    exact (subsingleton_singleton.anti (hc.subset_left_of_subset_union (open_dot i)
      (open_without i) hd hh ⟨_, hi, rfl⟩))
  push Not at hd
  rintro (_ | i | ⟨a,b⟩) hx y hy
  · exact (hs hx rfl).elim
  · exact (hd i hx).elim
  by_contra he
  have hu : S ⊆ insert (tip a b) (range dot) ∪ ({tip a b}ᶜ : Set MixedLimits) :=
    fun z _ ↦ (eq_or_ne z (tip a b)).imp (fun h ↦ Or.inl h) id
  obtain ⟨z, hz, hz', hn⟩ := hc _ _ (open_tip a b) (closed_tip a b).isOpen_compl hu
    ⟨_, hx, mem_insert _ _⟩ ⟨_, hy, Ne.symm he⟩
  rcases hz' with rfl | ⟨i, rfl⟩
  · exact hn rfl
  exact hd i hz

/-- The hub is a dispersion point. -/
theorem dispersion : HasDispersionPoint MixedLimits := by
  have := connected
  exact ⟨hub, deleted⟩

/-- A path ending at any of the four limit points is constant. -/
theorem isolated_path (a b : Bool) (f : I → MixedLimits) (hf : Continuous f)
    (he : f 1 = tip a b) : ∀ t, f t = tip a b := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let S := f ⁻¹' {tip a b}
  have hs : IsOpen S := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    have ht' : f t = tip a b := ht
    obtain ⟨V, hv, ho, hm, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace I) t _
      ((open_no_hub.preimage hf).mem_nhds (show f t ≠ hub by simp [ht']))
    have hsub := deleted (f '' V) (image_subset_iff.mpr hv)
      (hc.isPreconnected.image f hf.continuousOn)
    exact Filter.mem_of_superset (ho.mem_nhds hm) fun x hx ↦
      (hsub (mem_image_of_mem f hx) (mem_image_of_mem f hm)).trans ht'
  have hall : S = univ := IsClopen.eq_univ ⟨(closed_tip a b).preimage hf, hs⟩ ⟨1, he⟩
  intro t
  exact show t ∈ S from hall ▸ mem_univ t


private theorem const_of_hub {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {a b : Bool} (h : f hub = tip a b) : ∀ x, f x = tip a b := by
  have he (i) : f (dot i) = tip a b := by
    have hm (U : Set MixedLimits) (hu : IsOpen U) (ht : tip a b ∈ U) : f (dot i) ∈ U :=
      (hu.preimage hf).1 (show f hub ∈ U from h.symm ▸ ht) i
    rcases hm _ (open_tip a b) (mem_insert _ _) with he | ⟨j, hj⟩
    · exact he
    have hn := hm _ (open_without j) (by simp)
    exact (hn (Or.inr hj.symm)).elim
  have hs := all_of_closed ((closed_tip a b).preimage hf) he
  intro x
  exact (show x ∈ f ⁻¹' {tip a b} from hs ▸ mem_univ x)

private theorem const_of_dot {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {i : ℕ ⊕ ℝ} {a b : Bool} (h : f (dot i) = tip a b) : ∀ x, f x = tip a b := by
  apply const_of_hub hf
  by_contra hn
  exact (closed_tip a b).isOpen_compl.preimage hf |>.1 hn i <| h

private theorem large_patch (b : Bool) (B : Set ℝ) (hb : B.Countable) :
    IsOpen (insert (tip true b) ((fun r ↦ dot (.inr r)) '' Bᶜ)) := by
  refine ⟨by simp, by simp, fun _ _ ↦ ?_⟩
  refine Set.Countable.mono ?_ hb
  intro r hr
  exact by_contra fun hn ↦ hr (Or.inr ⟨r, hn, rfl⟩)

private theorem small_patch (b : Bool) (n : ℕ) :
    IsOpen (insert (tip false b) ((fun j ↦ dot (.inl j)) '' {n}ᶜ)) := by
  refine ⟨by simp, fun _ _ ↦ ?_, by simp⟩
  exact (finite_singleton n).subset fun j hj ↦
    by_contra fun hn ↦ hj (Or.inr ⟨j, hn, rfl⟩)

private theorem small_to_large {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {a b : Bool} (h : f (tip false a) = tip true b) : ∀ x, f x = tip true b := by
  let g (r : ℝ) := dot (.inr r)
  let B := g ⁻¹' range (fun n ↦ f (dot (.inl n)))
  have hb : B.Countable := (countable_range _).preimage (show Function.Injective g by
    intro x y he
    simpa only [dot.injEq, Sum.inr.injEq, g] using he)
  have ho := (large_patch b B hb).preimage hf
  obtain ⟨n, hn⟩ := (ho.2.1 a (Or.inl h)).exists_notMem
  rcases not_not.mp hn with he | ⟨r, hr, he⟩
  · exact const_of_dot hf he
  exact (hr ⟨n, he.symm⟩).elim

private theorem large_to_small {f : MixedLimits → MixedLimits} (hf : Continuous f)
    {a b : Bool} (h : f (tip true a) = tip false b) : ∀ x, f x = tip false b := by
  let U (n : ℕ) := insert (tip false b) ((fun j ↦ dot (.inl j)) '' {n}ᶜ)
  have hc (n : ℕ) : {r : ℝ | f (dot (.inr r)) ∉ U n}.Countable :=
    ((small_patch b n).preimage hf).2.2 a (Or.inl h)
  obtain ⟨r, hr⟩ : ∃ r : ℝ, ∀ n, f (dot (.inr r)) ∈ U n := by
    by_contra! hn
    apply not_countable_univ (α := ℝ)
    apply (countable_iUnion hc).mono
    intro r _
    obtain ⟨n, h⟩ := hn r
    exact mem_iUnion.mpr ⟨n, h⟩
  apply const_of_dot hf (i := .inr r)
  rcases hr 0 with he | ⟨n, _, hn⟩
  · exact he
  rcases hr n with he | ⟨k, hk, he⟩
  · exact he
  exact (hk (show k = n by simpa only [dot.injEq, Sum.inl.injEq] using he.trans hn.symm)).elim

/-- Maps between the two kinds of limits are constant. -/
theorem forced (e : MixedLimits) :
    ∃ a : Bool, ∀ b : Bool, ∀ f : MixedLimits → MixedLimits, Continuous f →
      f e = tip a b → ∀ x, f x = tip a b := by
  cases e with
  | hub => exact ⟨false, fun _ _ hf ↦ const_of_hub hf⟩
  | dot i => exact ⟨false, fun _ _ hf ↦ const_of_dot hf⟩
  | tip a b =>
    cases a with
    | false => exact ⟨true, fun _ _ hf ↦ small_to_large hf⟩
    | true => exact ⟨false, fun _ _ hf ↦ large_to_small hf⟩

/-- The two forced values of the multiplication at a single pair of limits disagree. -/
theorem not_hspace : ¬AdmitsHSpaceStructure MixedLimits := by
  rintro ⟨⟨H⟩⟩
  obtain ⟨a, ha⟩ := forced H.e
  let y := tip a false
  let z := tip a true
  have hy : H.hmul (H.e, y) = y :=
    (H.eHmul.map_zero_left y).symm.trans <| isolated_path a false (fun t ↦ H.eHmul (t,y))
      (H.eHmul.continuous.comp (continuous_id.prodMk continuous_const))
      (H.eHmul.map_one_left y) 0
  have hz : H.hmul (z, H.e) = z :=
    (H.hmulE.map_zero_left z).symm.trans <| isolated_path a true (fun t ↦ H.hmulE (t,z))
      (H.hmulE.continuous.comp (continuous_id.prodMk continuous_const))
      (H.hmulE.map_one_left z) 0
  have h1 := ha false (fun x ↦ H.hmul (x,y))
    (H.hmul.continuous.comp (continuous_id.prodMk continuous_const)) hy z
  have h2 := ha true (fun x ↦ H.hmul (z,x))
    (H.hmul.continuous.comp (continuous_const.prodMk continuous_id)) hz y
  exact Bool.false_ne_true (tip.inj (h1.symm.trans h2)).2

end MixedLimits

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.NonUrysohnMinimal
section _Consolidated_006

/-!
# Minimality of the countable non-Urysohn topology

Every Hausdorff topology coarser than the topology of `NonUrysohn` equals it.
Separation from the poles confines a neighbourhood of any other point to finitely
many compact columns. At a pole, separation from the other pole confines the part
outside a prescribed original neighbourhood to finitely many columns. Compact
subsets remain closed in the coarser Hausdorff topology, which recovers every
original open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NonUrysohn

/-- The union of the first `N` columns, including their limit points. -/
def initialColumns (N : ℕ) : Set NonUrysohn := ⋃ n < N, midNhd n 0

/-- Neither pole lies in a finite union of columns. -/
@[simp] theorem pole_notMem_initialColumns (i : Bool) (N : ℕ) :
    pole i ∉ initialColumns N := by simp [initialColumns]

/-- A column limit belongs to the initial columns exactly when its index is small. -/
@[simp] theorem mid_mem_initialColumns (n N : ℕ) : mid n ∈ initialColumns N ↔ n < N := by
  simp only [initialColumns, mem_iUnion, mid_mem_midNhd, exists_prop, exists_eq_right']

/-- An isolated point belongs to the initial columns exactly when its column index is small. -/
@[simp] theorem iso_mem_initialColumns (i : Bool) (n m N : ℕ) :
    iso i n m ∈ initialColumns N ↔ n < N := by simp only [initialColumns, mem_iUnion,
        iso_mem_midNhd, zero_le, and_true, exists_prop, exists_eq_right']

/-- A whole column is compact. -/
theorem isCompact_midNhd_zero (n : ℕ) : IsCompact (midNhd n 0) := by
  convert isCompact_column n using 1
  ext x
  rcases x with i | k | ⟨i, k, m⟩ <;> simp [midNhd]
  cases i <;> simp [eq_comm]

/-- Finitely many whole columns form a compact set. -/
theorem isCompact_initialColumns (N : ℕ) : IsCompact (initialColumns N) :=
  (finite_lt_nat N).isCompact_biUnion fun n _ ↦ isCompact_midNhd_zero n

/-- In a coarser Hausdorff topology, every original compact set is closed. -/
theorem isClosed_of_isCompact_coarser (t : TopologicalSpace NonUrysohn)
    (ht : instTopologicalSpace ≤ t) (h₂ : @T2Space NonUrysohn t)
    {K : Set NonUrysohn} (hK : @IsCompact NonUrysohn instTopologicalSpace K) : IsClosed[t] K := by
  have h : @Continuous NonUrysohn NonUrysohn instTopologicalSpace t id :=
    continuous_id_iff_le.2 ht
  have hK' := @IsCompact.image NonUrysohn NonUrysohn instTopologicalSpace t K id hK h
  simpa only [id_eq, image_id'] using hK'.isClosed

/-- A neighbourhood in a coarser Hausdorff topology can be confined to any prescribed
original open neighbourhood, apart from finitely many columns. -/
theorem exists_isOpen_subset_union_initialColumns (t : TopologicalSpace NonUrysohn)
    (ht : instTopologicalSpace ≤ t) (h₂ : @T2Space NonUrysohn t)
    {O : Set NonUrysohn} (hO : IsOpen[instTopologicalSpace] O) {x : NonUrysohn} (hx : x ∈ O) :
    ∃ U N, IsOpen[t] U ∧ x ∈ U ∧ U ⊆ O ∪ initialColumns N := by
  have hopen : ∀ {U : Set NonUrysohn}, IsOpen[t] U → IsOpen[instTopologicalSpace] U :=
    fun h ↦ ht _ h
  have hsep : ∀ i, x ≠ pole i → ∃ U V : Set NonUrysohn,
      IsOpen[t] U ∧ IsOpen[t] V ∧ x ∈ U ∧ pole i ∈ V ∧ Disjoint U V := by
    exact fun i hi ↦ t2_separation hi
  rcases x with i | k | ⟨i, k, m⟩
  · obtain ⟨U, V, hU, hV, hiU, hjV, hUV⟩ := hsep (!i) (by simp)
    obtain ⟨NO, hNO⟩ := eventually_atTop.1 (hO.1 i hx)
    obtain ⟨NV, hNV⟩ := eventually_atTop.1 ((hopen hV).1 (!i) hjV)
    refine ⟨U, max NO NV, hU, hiU, ?_⟩
    rintro (j | n | ⟨j, n, l⟩) hy
    · by_cases hji : j = i
      · exact .inl (hji ▸ hx)
      · have hj : j = !i := by cases i <;> cases j <;> simp_all
        exact False.elim (Set.disjoint_left.1 hUV hy (hj ▸ hjV))
    · by_cases hn : n < max NO NV
      · exact .inr (by simpa using hn)
      · obtain ⟨M, hM⟩ := eventually_atTop.1 ((hopen hU).2 n hy)
        exact False.elim (Set.disjoint_left.1 hUV (hM M le_rfl (!i))
          (hNV n ((le_max_right NO NV).trans (not_lt.1 hn)) M))
    · by_cases hn : n < max NO NV
      · exact .inr (by simpa using hn)
      · by_cases hji : j = i
        · exact .inl (hji ▸ hNO n ((le_max_left NO NV).trans (not_lt.1 hn)) l)
        · have hj : j = !i := by cases i <;> cases j <;> simp_all
          exact False.elim (Set.disjoint_left.1 hUV hy
            (hj ▸ hNV n ((le_max_right NO NV).trans (not_lt.1 hn)) l))
  all_goals
    obtain ⟨U₀, V₀, hU₀, hV₀, hxU₀, hpV₀, hd₀⟩ := hsep false (by simp)
    obtain ⟨U₁, V₁, hU₁, hV₁, hxU₁, hpV₁, hd₁⟩ := hsep true (by simp)
    obtain ⟨N₀, hN₀⟩ := eventually_atTop.1 ((hopen hV₀).1 false hpV₀)
    obtain ⟨N₁, hN₁⟩ := eventually_atTop.1 ((hopen hV₁).1 true hpV₁)
    refine ⟨U₀ ∩ U₁, max N₀ N₁, hU₀.inter hU₁, ⟨hxU₀, hxU₁⟩, ?_⟩
    rintro (j | n | ⟨j, n, l⟩) hy
    · cases j
      · exact False.elim (Set.disjoint_left.1 hd₀ hy.1 hpV₀)
      · exact False.elim (Set.disjoint_left.1 hd₁ hy.2 hpV₁)
    · by_cases hn : n < max N₀ N₁
      · exact .inr (by simpa using hn)
      · obtain ⟨M, hM⟩ := eventually_atTop.1 ((hopen hU₀).2 n hy.1)
        exact False.elim (Set.disjoint_left.1 hd₀ (hM M le_rfl false)
          (hN₀ n ((le_max_left N₀ N₁).trans (not_lt.1 hn)) M))
    · by_cases hn : n < max N₀ N₁
      · exact .inr (by simpa using hn)
      · cases j
        · exact False.elim (Set.disjoint_left.1 hd₀ hy.1
            (hN₀ n ((le_max_left N₀ N₁).trans (not_lt.1 hn)) l))
        · exact False.elim (Set.disjoint_left.1 hd₁ hy.2
            (hN₁ n ((le_max_right N₀ N₁).trans (not_lt.1 hn)) l))

/-- Every Hausdorff topology coarser than the countable non-Urysohn topology is equal to it. -/
theorem minimal_hausdorff (t : TopologicalSpace NonUrysohn)
    (ht : instTopologicalSpace ≤ t) (h₂ : @T2Space NonUrysohn t) :
    t = instTopologicalSpace := by
  apply le_antisymm _ ht
  intro O hO
  rw [isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨U, N, hU, hxU, hsub⟩ :=
    exists_isOpen_subset_union_initialColumns t ht h₂ hO hx
  have hK : @IsCompact NonUrysohn instTopologicalSpace (initialColumns N \ O) :=
    @IsCompact.diff NonUrysohn instTopologicalSpace _ _ (isCompact_initialColumns N) hO
  have hclosed := isClosed_of_isCompact_coarser t ht h₂ hK
  refine mem_of_superset ((hU.sdiff hclosed).mem_nhds ⟨hxU, fun h ↦ h.2 hx⟩) ?_
  intro y hy
  rcases hsub hy.1 with h | h
  · exact h
  · by_contra hnot
    exact hy.2 ⟨h, hnot⟩

end TopologyByExample.NonUrysohn

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.MarkedSupports
section _Consolidated_007

/-!
# The punctured Σ-product of real lines

In the Σ-product indexed by the reals, remove the origin. The closed sets
of points vanishing on successive left rays have empty intersection. A
Δ-system argument at single-coordinate spikes shows that open expansions
of these sets must always have a point in common.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MarkedSupports

/-- Select compatible spikes from finite coordinate tests at cofinally many levels. -/
theorem compatible (B : ℕ → ℝ → Finset ℝ) :
    ∃ f : ℕ → ℕ × ℝ, (∀ k, k ≤ (f k).1 ∧ ((f k).1 : ℝ) < (f k).2) ∧
      ∀ k j, k ≠ j → (f j).2 ∉ B (f k).1 (f k).2 := by
  classical
  have hu (n : ℕ) : ¬(Ioi (n : ℝ)).Countable := by
    intro h
    have hh := Cardinal.mk_le_aleph0_iff.mpr h
    rw [Cardinal.mk_Ioi_real] at hh
    exact Cardinal.aleph0_lt_continuum.not_ge hh
  choose A R ha hA hd using fun n ↦
    CompactHausdorff.delta_system_uncountable _ (hu n) (B n)
  let C := ⋃ n, (R n : Set ℝ)
  have hc : C.Countable := countable_iUnion fun n ↦ (R n).finite_toSet.countable
  let P (p : ℕ × ℝ) := p.2 ∈ A p.1 ∧ p.2 ∉ C
  let rel (p q : ℕ × ℝ) := p.1 < q.1 ∧ q.2 ∉ B p.1 p.2 ∧ p.2 ∉ B q.1 q.2
  have extend (S : Finset (ℕ × ℝ)) (hs : ∀ p ∈ S, P p) :
      ∃ q, P q ∧ ∀ p ∈ S, rel p q := by
    let n := S.sup Prod.fst + 1
    let bad (p : ℕ × ℝ) := {a ∈ A n | p.2 ∈ B n a}
    have small (p : ℕ × ℝ) (hp : p ∈ S) : (bad p).Countable := by
      apply Set.Subsingleton.countable
      rintro a ⟨ha, ha'⟩ b ⟨hb, hb'⟩
      by_contra hn
      apply (hs p hp).2
      exact mem_iUnion.mpr ⟨n, by rw [← hd n a ha b hb hn]; exact Finset.mem_inter.mpr ⟨ha', hb'⟩⟩
    let Z := C ∪ ⋃ p ∈ (S : Set (ℕ × ℝ)), (B p.1 p.2 : Set ℝ) ∪ bad p
    have hz : Z.Countable := hc.union (S.finite_toSet.countable.biUnion fun p hp ↦
      (B p.1 p.2).finite_toSet.countable.union (small p hp))
    obtain ⟨x, hx, hZ⟩ := not_subset.mp (show ¬A n ⊆ Z from fun h ↦ hA n (hz.mono h))
    refine ⟨(n, x), ⟨hx, fun h ↦ hZ (Or.inl h)⟩, fun p hp ↦ ?_⟩
    have h : x ∉ (B p.1 p.2 : Set ℝ) ∪ bad p :=
      fun h ↦ hZ (Or.inr (mem_iUnion₂.mpr ⟨p, hp, h⟩))
    exact ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hp), fun h' ↦ h (Or.inl h'),
      fun h' ↦ h (Or.inr ⟨hx, h'⟩)⟩
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P rel extend
  refine ⟨f, fun k ↦ ⟨?_, ha _ (hf k).1⟩, fun k j h ↦ ?_⟩
  · exact (show StrictMono (fun i ↦ (f i).1) from fun _ _ h ↦ (hr _ _ h).1).id_le k
  rcases lt_or_gt_of_ne h with h|h
  · exact (hr _ _ h).2.1
  exact (hr _ _ h).2.2

/-- The Σ-product of continuum many real lines, punctured at zero. -/
abbrev Space := {x : PointGames.sigmaGroup ℝ // x ≠ 0}

private def point (A : Set ℝ) (hc : A.Countable) (hn : A.Nonempty) : Space := by
  classical
  refine ⟨⟨fun i ↦ if i ∈ A then 1 else 0, by
    change {i | (if i ∈ A then (1 : ℝ) else 0) ≠ 0}.Countable
    exact hc.mono fun i hi ↦ by_contra fun h ↦
      hi (ite_eq_right h)⟩, fun he ↦ ?_⟩
  obtain ⟨a, ha⟩ := hn
  have h := congrArg (fun x : PointGames.sigmaGroup ℝ ↦ x.val a) he
  change (if a ∈ A then (1 : ℝ) else 0) = 0 at h
  simp only [ha, ↓reduceIte, one_ne_zero] at h

private def spike (i : ℝ) : Space := point {i} (countable_singleton _) (singleton_nonempty _)

instance : Nonempty Space := ⟨spike 0⟩

instance : Nontrivial Space := by
  refine ⟨spike 0, spike 1, fun h ↦ ?_⟩
  have he := congrArg (fun x : Space ↦ x.val.val 0) h
  simp only [ne_eq, spike, point, mem_singleton_iff, ↓reduceIte, zero_ne_one, one_ne_zero] at he

/-- The inclusion into the entire Σ-product gives the embedding. -/
theorem embed : EmbedsInWGroup Space := by
  have := PointGames.sigma_wgroup (Γ := ℝ)
  exact EmbedsInWGroup.of_embedding IsEmbedding.subtypeVal

private def value (x : Space) : ℝ → ℝ := x.val.val

private theorem emb : IsEmbedding value := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal

private theorem finite_test {U : Set Space} (h : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ B : Finset ℝ, ∀ y : Space, (∀ i ∈ B, value y i = value x i) → y ∈ U := by
  have hn := h.mem_nhds hx
  rw [emb.toIsInducing.nhds_eq_comap, mem_comap, nhds_pi] at hn
  obtain ⟨V, hV, hs⟩ := hn
  obtain ⟨B, t, ht, hb⟩ := Filter.mem_pi'.mp hV
  refine ⟨B, fun y hy ↦ hs (hb fun i hi ↦ ?_)⟩
  rw [hy i hi]
  exact mem_of_mem_nhds (ht i)

/-- Closed sets of vectors supported to the right of successive cutoffs. -/
private def tails (n : ℕ) := {x : Space | ∀ i : ℝ, i ≤ n → value x i = 0}

private theorem closed (n : ℕ) : IsClosed (tails n) := by
  simp only [tails, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply i).comp emb.continuous) continuous_const

private theorem dec : Antitone tails :=
  fun _ _ h _ hx i hi ↦ hx i (hi.trans (Nat.cast_le.mpr h))

private theorem empty : ⋂ n, tails n = ∅ := by
  apply eq_empty_of_forall_notMem
  intro x hx
  apply x.property
  apply Subtype.ext
  funext i
  obtain ⟨n, hn⟩ := exists_nat_gt i
  exact mem_iInter.mp hx n i hn.le

private theorem spike_mem {n : ℕ} {i : ℝ} (hi : (n : ℝ) < i) : spike i ∈ tails n := by
  intro j hj
  exact ite_eq_right (show j ∉ ({i} : Set ℝ) from (hj.trans_lt hi).ne)

/-- Deleting zero destroys countable metacompactness. -/
theorem fails : ¬ CountablyMetacompactSpace Space := by
  classical
  intro h
  obtain ⟨G, ho, hg, he⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace tails closed dec empty
  let H (n : ℕ) := ⋂ m ∈ Iic n, G m
  have hh (n) : IsOpen (H n) := (finite_Iic n).isOpen_biInter fun m _ ↦ ho m
  have ex (n : ℕ) (i : ℝ) :
      ∃ B : Finset ℝ, (n : ℝ) < i → ∀ y : Space,
        (∀ j ∈ B, value y j = value (spike i) j) → y ∈ H n := by
    by_cases hi : (n : ℝ) < i
    · obtain ⟨B, hB⟩ := finite_test (hh n) (x := spike i)
        (mem_iInter₂.mpr fun m hm ↦ hg m (dec hm (spike_mem hi)))
      exact ⟨B, fun _ ↦ hB⟩
    exact ⟨∅, fun hi' ↦ (hi hi').elim⟩
  choose B hb using ex
  obtain ⟨f, hf, hd⟩ := compatible B
  let A := range (fun k ↦ (f k).2)
  let x := point A (countable_range _) (range_nonempty _)
  have hx : x ∈ ⋂ n, G n := by
    refine mem_iInter.mpr fun k ↦ mem_iInter₂.mp
      (hb _ _ (hf k).2 x fun j hj ↦ ?_) k (hf k).1
    have he : j ∈ A ↔ j ∈ ({(f k).2} : Set ℝ) := by
      constructor
      · rintro ⟨m, rfl⟩
        obtain rfl : k = m := by_contra fun h ↦ hd _ _ h hj
        exact rfl
      · rintro rfl
        exact mem_range_self _
    by_cases hm : j ∈ A
    · simp only [value, ne_eq, point, mem_range, show j = (f k).2 from he.mp hm,
        exists_apply_eq_apply, ↓reduceIte, spike, mem_singleton_iff, x, A]
    have hn := mt he.mpr hm
    simp only [value, ne_eq, point, hm, ↓reduceIte, spike, mem_singleton_iff,
        show j ≠ (f k).2 from hn, x]
  exact (show x ∉ ⋂ n, G n by simp only [he, mem_empty_iff_false, not_false_eq_true]) hx

end TopologyByExample.MarkedSupports

end
end _Consolidated_007

-- Source: TopologyByExample.Spaces.PuncturedNormal
section _Consolidated_008

/-!
# The punctured Σ-product is not normal

The sets of vectors supported entirely on the natural numbers or entirely on
their complement cannot be separated. A single spike on the second side
avoids all tests around spikes on the first side.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MarkedSupports

private def side (A : Set ℝ) := {x : Space | ∀ j ∉ A, value x j = 0}

private theorem side_closed (A : Set ℝ) : IsClosed (side A) := by
  simp only [side, ofPred_forall]
  exact isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_eq ((continuous_apply j).comp emb.continuous) continuous_const

private theorem in_side (A : Set ℝ) {a : ℝ} (ha : a ∈ A) : spike a ∈ side A := by
  intro j hj
  have hne : j ≠ a := fun h ↦ hj (h.symm ▸ ha)
  simp only [value, ne_eq, spike, point, mem_singleton_iff, hne, ↓reduceIte]

/-- Supports in the natural numbers and their complement give two closed
sets which have no disjoint open neighbourhoods. -/
theorem not_normal : ¬ NormalSpace Space := by
  classical
  let A := range (Nat.cast : ℕ → ℝ)
  have hc : A.Countable := countable_range _
  have hi : A.Infinite := infinite_range_of_injective Nat.cast_injective
  have hd : Disjoint (side A) (side Aᶜ) := by
    apply disjoint_left.mpr
    intro x hx hy
    apply x.property
    apply Subtype.ext
    funext i
    by_cases h : i ∈ A
    · exact hy i (not_not.mpr h)
    exact hx i h
  intro h
  obtain ⟨U, V, hu, hv, hU, hV, hd'⟩ := normal_separation (side_closed A) (side_closed Aᶜ) hd
  choose B hb using fun a : A ↦ finite_test hu (hU (in_side A a.property))
  have : Countable A := hc.to_subtype
  have hs : (A ∪ ⋃ a, (B a : Set ℝ)).Countable :=
    hc.union (countable_iUnion fun a ↦ (B a).finite_toSet.countable)
  obtain ⟨b, hba, hbb⟩ : ∃ b : ℝ, b ∉ A ∧ ∀ a, b ∉ B a := by
    obtain ⟨b, _, hb⟩ := not_subset.mp (show ¬univ ⊆ A ∪ ⋃ a, (B a : Set ℝ) from
      fun h ↦ not_countable_univ (hs.mono h))
    exact ⟨b, fun h ↦ hb (Or.inl h), fun a h ↦ hb (Or.inr (mem_iUnion.mpr ⟨a, h⟩))⟩
  obtain ⟨C, hC⟩ := finite_test hv (hV (in_side Aᶜ hba))
  obtain ⟨a, ha, hac⟩ := not_subset.mp (show ¬A ⊆ C from fun h ↦ hi (C.finite_toSet.subset h))
  let x := point {a, b} (by simp only [countable_insert, countable_singleton]) (insert_nonempty _ _)
  refine disjoint_left.mp hd' (hb ⟨a, ha⟩ x ?_) (hC x ?_)
  · intro j hj
    have hne : j ≠ b := fun e ↦ hbb ⟨a, ha⟩ (e ▸ hj)
    simp only [value, ne_eq, point, mem_insert_iff, mem_singleton_iff, hne, or_false, spike, x]
  intro j hj
  have hne : j ≠ a := fun e ↦ hac (e ▸ hj)
  simp only [value, ne_eq, point, mem_insert_iff, mem_singleton_iff, hne, false_or, spike, x]

end TopologyByExample.MarkedSupports

end
end _Consolidated_008
