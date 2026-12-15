/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Theorems.BingSupport
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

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
    refine ⟨?_, by simp [trN]⟩
    have : trZ (univ : Set (CountableDenseExtension Z)) = univ := by ext; simp
    rw [this]; exact isOpen_univ
  isOpen_inter s t hs ht := by
    have e1 : trZ (s ∩ t) = trZ s ∩ trZ t := by ext; simp
    have e2 : trN (s ∩ t) = trN s ∩ trN t := by ext; simp
    refine ⟨by rw [e1]; exact hs.1.inter ht.1, fun h ↦ ?_⟩
    rw [e1] at h
    have h1 : (trZ s).Nonempty := h.mono inter_subset_left
    have h2 : (trZ t).Nonempty := h.mono inter_subset_right
    rw [e2, compl_inter]
    exact (hs.2 h1).union (ht.2 h2)
  isOpen_sUnion S hS := by
    have e1 : trZ (⋃₀ S) = ⋃ t ∈ S, trZ t := by ext; simp [trZ]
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
      ext z; simp [ofZ_ne_ofNat]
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
    · simpa using hU
    · simp
    · ext z
      have : z ∈ trZ (mk U univ) ↔ z ∈ U := by rw [trZ_mk]
      exact this

lemma isOpen_compl_singleton_ofNat (n : ℕ) :
    IsOpen ({ofNat n} : Set (CountableDenseExtension Z))ᶜ := by
  refine isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
  · have : trZ ({ofNat n} : Set (CountableDenseExtension Z))ᶜ = univ := by
      ext z; simp [ofZ_ne_ofNat]
    rw [this]; exact isOpen_univ
  · have : (trN ({ofNat n} : Set (CountableDenseExtension Z))ᶜ)ᶜ = {n} := by
      ext m; simp [ofNat_injective.eq_iff]
    rw [this]; exact finite_singleton n

instance t1Space [T1Space Z] : T1Space (CountableDenseExtension Z) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  induction x using ind with
  | hn n => exact isOpen_compl_singleton_ofNat n
  | hz z =>
  refine isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩
  · have : trZ ({ofZ z} : Set (CountableDenseExtension Z))ᶜ = {z}ᶜ := by
      ext w; simp [ofZ_injective.eq_iff]
    rw [this]; exact isOpen_compl_singleton
  · have : (trN ({ofZ z} : Set (CountableDenseExtension Z))ᶜ)ᶜ = ∅ := by
      ext m; simp [trN]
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
    | hn n => exact ⟨_, ⟨n, rfl⟩, by simpa using hx⟩
    | hz z =>
      obtain ⟨N, hN⟩ := exists_mem_ofNat hU hx
      exact ⟨_, ⟨N, rfl⟩, by simpa using hN N le_rfl⟩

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
    ext m; simp [trN]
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
        simpa using this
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
