/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeFaceSpaces
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.FinerHausdorffTopology

/-!
# The Cantor cube with limit points for faces

Let `C` be the power of the two-point space indexed by the functions `a : ℕ → ℕ`, and let
`cen n` be a dense sequence in `C`. The face `face n m` consists of all points agreeing with
`cen n` at the coordinates `a` with `a n ≤ m`. For fixed `n` these faces shrink to `cen n`. We add
points `top n m` converging to `cen n` as `m → ∞`, where a neighbourhood of `top n m` contains a
dense relatively open part of the face.

The general facts are in `TopologyByExample.Spaces.CubeFaceSpaces`. Here we show that the space is
coherent and well-filtered and that its retracts are closed. It is not a KC space and not
compactly generated.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CubeFaces

/-- The large sets are those that are dense in the face. -/
def dense : Rule where
  big n m T := Thick T n m
  thick h := h
  mono h hs := h.mono hs
  inter ho _ hS hT := hS.inter ho hT
  of_subset h := thick_of_subset h
  compl_finite h n m := thick_compl_finite h n m
  compl_face _ _ := thick_compl_face _ _ _ _ fun _ ↦ by omega
  exists_seq {n m O} hO hOt := by
    refine ⟨fun l ↦ proj n m (cen l), fun _ ↦ proj_mem_face _ _ _, fun T _ _ hpT ↦
      thick_iff.mpr fun W hW hne ↦ ?_⟩
    obtain ⟨y, hy, hyO, hyf⟩ := thick_iff.mp hOt W hW hne
    obtain ⟨l, hl⟩ := denseRange_cen.exists_mem_open ((hW.inter hO).preimage (continuous_proj n m))
      ⟨y, by rw [mem_preimage, proj_eq_self hyf]; exact ⟨hy, hyO⟩⟩
    exact ⟨_, hl.1, hpT l hl.2, proj_mem_face _ _ _⟩

/-- The cube with limit points whose neighbourhoods are dense in the faces. -/
abbrev Space : Type := Points dense

open Points

/-- The trace of a compact set on the cube is closed. -/
theorem isClosed_trace {K : Set Space} (hK : IsCompact K) : IsClosed (pt ⁻¹' K) := by
  classical
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hxK
  -- The points agreeing with `x` at all constant coordinates.
  let N : Set Cube := {y | ∀ l, y (con l) = x (con l)}
  have hNc : IsClosed N := by
    have : N = ⋂ l, {y : Cube | y (con l) = x (con l)} := by ext; simp [N]
    rw [this]
    exact isClosed_iInter fun l ↦ (isClopen_coord _ _).isClosed
  have hN {W : Set Cube} (hW : IsOpen W) {n m : ℕ} (h : (W ∩ face n m).Nonempty) :
      ∃ y ∈ W ∩ face n m, y ∉ N := by
    obtain ⟨y, hy, hf⟩ := h
    obtain ⟨F, hF⟩ := exists_cyl hW hy
    obtain ⟨l, hl, hlF⟩ := exists_large con_injective F (m + 1)
    refine ⟨put y (con l) (!x (con l)), ⟨hF (put_mem_cyl (mem_cyl_self y F) hlF _),
      put_mem_face hf hl _⟩, fun h ↦ ?_⟩
    simpa using h l
  -- A cylinder around `x` misses the trace on `N`.
  obtain ⟨F, hF⟩ : ∃ F, ∀ y ∈ cyl x F, y ∈ N → pt y ∉ K := by
    have hcl (F : Finset (ℕ → ℕ)) : IsClosed (pt '' (N ∩ cyl x F) : Set Space) :=
      isClosed_image (hNc.inter (isClopen_cyl x F).isClosed) fun n m ↦
        show Thick _ n m from thick_iff.mpr fun W hW h ↦ by
          obtain ⟨y, hy, hyN⟩ := hN hW h
          exact ⟨y, hy.1, fun h ↦ hyN h.1, hy.2⟩
    obtain ⟨F, hF⟩ := hK.elim_directed_cover (fun F ↦ (pt '' (N ∩ cyl x F))ᶜ)
      (fun F ↦ (hcl F).isOpen_compl) (fun z hz ↦ by
        cases z with
        | top n m => exact mem_iUnion.mpr ⟨∅, by simp⟩
        | pt y =>
          have hne : y ≠ x := by rintro rfl; exact hxK hz
          obtain ⟨a, ha⟩ := Function.ne_iff.mp hne
          refine mem_iUnion.mpr ⟨{a}, ?_⟩
          rintro ⟨w, hw, h⟩
          obtain rfl := pt_injective h
          exact ha (hw.2 a (Finset.mem_singleton_self a)))
      (Monotone.directed_le fun F G h ↦ compl_subset_compl.mpr
        (image_mono (inter_subset_inter_right _ (cyl_anti x h))))
    exact ⟨F, fun y hy hyN hyK ↦ hF hyK ⟨y, ⟨hyN, hy⟩, rfl⟩⟩
  -- Points of the trace agreeing with `x` at more and more constant coordinates.
  have hs (M : ℕ) : ∃ y ∈ cyl x F, pt y ∈ K ∧ ∀ l < M, y (con l) = x (con l) := by
    obtain ⟨y, hy, hyK⟩ := mem_closure_iff.mp hx _
      (isClopen_cyl x (F ∪ (Finset.range M).image con)).isOpen (mem_cyl_self _ _)
    exact ⟨y, cyl_anti x Finset.subset_union_left hy, hyK, fun l hl ↦
      hy _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hl)))⟩
  choose s hsF hsK hsl using hs
  have hloc {y : Cube} (hy : y ∉ N) : ∃ O, IsOpen O ∧ y ∈ O ∧ {M | s M ∈ O}.Finite := by
    obtain ⟨l, hl⟩ := not_forall.mp hy
    refine ⟨{z | z (con l) = y (con l)}, (isClopen_coord _ _).isOpen, rfl,
      (finite_Iic l).subset fun M hM ↦ ?_⟩
    by_contra h
    exact hl (hM.symm.trans (hsl M l (not_le.mp h)))
  let D (M : ℕ) : Set Cube := closure (s '' Ici M)
  have hDN {M : ℕ} {y : Cube} (hy : y ∈ D M) (hyN : y ∉ N) : y ∈ s '' Ici M := by
    obtain ⟨O, hO, hyO, hfin⟩ := hloc hyN
    have h1 : y ∈ closure (O ∩ s '' Ici M) := (hO.inter_closure) ⟨hyO, hy⟩
    have h2 : (O ∩ s '' Ici M).Finite := (hfin.image s).subset (by
      rintro _ ⟨h, k, -, rfl⟩
      exact ⟨k, h, rfl⟩)
    rw [h2.isClosed.closure_eq] at h1
    exact h1.2
  have hDc (M : ℕ) : IsClosed (pt '' D M : Set Space) :=
    isClosed_image isClosed_closure fun n m ↦ show Thick _ n m from thick_iff.mpr fun W hW h ↦ by
      obtain ⟨y, hy, hyN⟩ := hN hW h
      obtain ⟨O, hO, hyO, hfin⟩ := hloc hyN
      obtain ⟨z, hz, hz'⟩ := (infinite_inter_face ((hW.inter hO).inter hNc.isOpen_compl)
        ⟨y, ⟨⟨hy.1, hyO⟩, hyN⟩, hy.2⟩).exists_notMem_finite (hfin.image s)
      refine ⟨z, hz.1.1.1, fun hzD ↦ hz' ?_, hz.2⟩
      obtain ⟨k, -, rfl⟩ := hDN hzD hz.1.2
      exact ⟨k, hz.1.1.2, rfl⟩
  obtain ⟨M, hM⟩ := hK.elim_directed_cover (fun M ↦ (pt '' D M)ᶜ)
    (fun M ↦ (hDc M).isOpen_compl) (fun z hz ↦ by
      cases z with
      | top n m => exact mem_iUnion.mpr ⟨0, by simp⟩
      | pt y =>
        by_contra h
        have hD (M : ℕ) : y ∈ D M := by
          by_contra hM
          refine h (mem_iUnion.mpr ⟨M, ?_⟩)
          rintro ⟨w, hw, hwy⟩
          exact hM (pt_injective hwy ▸ hw)
        have hyF : y ∈ cyl x F := closure_minimal (by rintro _ ⟨k, -, rfl⟩; exact hsF k)
          (isClopen_cyl x F).isClosed (hD 0)
        have hyN : y ∉ N := fun h ↦ hF y hyF h hz
        refine hyN fun l ↦ ?_
        obtain ⟨k, hk, rfl⟩ := hDN (hD (l + 1)) hyN
        exact hsl k l hk)
    (Monotone.directed_le fun M N h ↦ compl_subset_compl.mpr
      (image_mono (closure_mono (image_mono (Ici_subset_Ici.mpr h)))))
  exact hM (hsK M) ⟨s M, subset_closure ⟨M, mem_Ici.mpr le_rfl, rfl⟩, rfl⟩

theorem eventually_notMem {K : Set Space} (hK : IsCompact K) {n : ℕ} (h : pt (cen n) ∉ K) :
    ∀ᶠ m in atTop, top n m ∉ K := by
  let D (M : ℕ) : Set Space := cut {cen n} fun k m ↦ k = n ∧ M ≤ m
  have hD (M : ℕ) : IsClosed (D M) := by
    refine isClosed_iff.mpr ⟨isClosed_singleton, fun k hk ↦ Eventually.of_forall fun m hm ↦ ?_,
      fun k m _ ↦ thick_compl_finite (finite_singleton _) k m⟩
    obtain rfl := hm.1
    exact hk rfl
  obtain ⟨M, hM⟩ := hK.elim_directed_cover (fun M ↦ (D M)ᶜ) (fun M ↦ (hD M).isOpen_compl)
    (fun z hz ↦ by
      cases z with
      | pt y => exact mem_iUnion.mpr ⟨0, fun hy ↦ h (by rwa [show y = cen n from hy] at hz)⟩
      | top k m => exact mem_iUnion.mpr ⟨m + 1, fun hm ↦ absurd hm.2 (by omega)⟩)
    (Monotone.directed_le fun M N h ↦ compl_subset_compl.mpr fun z ↦ by
      cases z with
      | pt y => exact id
      | top k m => exact fun hz ↦ ⟨hz.1, h.trans hz.2⟩)
  filter_upwards [eventually_ge_atTop M] with m hm hmK
  exact hM hmK ⟨rfl, hm⟩

/-! ### The finer Hausdorff topology -/

/-- The same set with the topology in which the limit points are isolated and converge to the
centres. -/
def Fine : Type := Space

/-- The identity map from the finer space. -/
def coarsen : Fine ≃ Space := Equiv.refl _

/-- Only the trace on the cube and the convergence to the centres are tested. -/
instance : TopologicalSpace Fine where
  IsOpen U := IsOpen (pt ⁻¹' (coarsen '' U)) ∧
    ∀ n, pt (cen n) ∈ coarsen '' U → ∀ᶠ m in atTop, top n m ∈ coarsen '' U
  isOpen_univ := by
    rw [image_univ_of_surjective coarsen.surjective]
    simp
  isOpen_inter U V hU hV := by
    rw [image_inter coarsen.injective]
    exact ⟨hU.1.inter hV.1, fun n h ↦ (hU.2 n h.1).and (hV.2 n h.2)⟩
  isOpen_sUnion S hS := by
    rw [image_sUnion, preimage_sUnion]
    refine ⟨isOpen_biUnion ?_, fun n ↦ ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hS U hU).1
    · rintro ⟨_, ⟨U, hU, rfl⟩, h⟩
      exact ((hS U hU).2 n h).mono fun m hm ↦ ⟨_, ⟨U, hU, rfl⟩, hm⟩

theorem isOpen_fine_iff {U : Set Space} : IsOpen (coarsen ⁻¹' U) ↔ IsOpen (pt ⁻¹' U) ∧
    ∀ n, pt (cen n) ∈ U → ∀ᶠ m in atTop, top n m ∈ U := by
  have h : IsOpen (coarsen ⁻¹' U) ↔ IsOpen (pt ⁻¹' (coarsen '' (coarsen ⁻¹' U))) ∧
    ∀ n, pt (cen n) ∈ coarsen '' (coarsen ⁻¹' U) → ∀ᶠ m in atTop,
      top n m ∈ coarsen '' (coarsen ⁻¹' U) := Iff.rfl
  rwa [coarsen.image_preimage] at h

theorem isClosed_fine_iff {A : Set Space} : IsClosed (coarsen ⁻¹' A) ↔ IsClosed (pt ⁻¹' A) ∧
    ∀ n, pt (cen n) ∉ A → ∀ᶠ m in atTop, top n m ∉ A := by
  rw [← isOpen_compl_iff, ← preimage_compl, isOpen_fine_iff, preimage_compl, isOpen_compl_iff]
  rfl

theorem continuous_coarsen : Continuous coarsen :=
  continuous_def.mpr fun _ h ↦ isOpen_fine_iff.mpr ⟨h.1, h.2.1⟩

theorem isClopen_fine_top (n m : ℕ) : IsClopen (coarsen ⁻¹' {top n m}) := by
  have h (k : ℕ) : ∀ᶠ j in atTop, top k j ∉ ({top n m} : Set Space) := by
    filter_upwards [eventually_gt_atTop m] with j hj hk
    simp only [mem_singleton_iff, top.injEq] at hk
    omega
  have he : pt ⁻¹' {(top n m : Space)} = ∅ := eq_empty_of_forall_notMem (by simp)
  exact ⟨isClosed_fine_iff.mpr ⟨by simp [he], fun k _ ↦ h k⟩,
    isOpen_fine_iff.mpr ⟨by simp [he], by simp⟩⟩

theorem isClopen_fine_cut {O : Set Cube} (hO : IsClopen O) :
    IsClopen (coarsen ⁻¹' cut O fun n _ ↦ cen n ∈ O) :=
  ⟨isClosed_fine_iff.mpr ⟨hO.isClosed, fun _ h ↦ Eventually.of_forall fun _ ↦ h⟩,
    isOpen_fine_iff.mpr ⟨hO.isOpen, fun _ h ↦ Eventually.of_forall fun _ ↦ h⟩⟩

instance : T2Space Fine := by
  have key (x y : Fine) (h : x ≠ y) : ∃ U : Set Fine, IsClopen U ∧ (x ∈ U ↔ y ∉ U) := by
    obtain ⟨x, rfl⟩ := coarsen.symm.surjective x
    obtain ⟨y, rfl⟩ := coarsen.symm.surjective y
    have hne : x ≠ y := fun h' ↦ h (congrArg _ h')
    rcases x with x | ⟨n, m⟩
    · rcases y with y | ⟨n, m⟩
      · obtain ⟨a, ha⟩ := Function.ne_iff.mp fun h : x = y ↦ hne (congrArg pt h)
        exact ⟨_, isClopen_fine_cut (isClopen_coord a (x a)), by
          simpa using Ne.symm ha⟩
      · exact ⟨_, isClopen_fine_top n m, by simp⟩
    · exact ⟨_, isClopen_fine_top n m, by simpa using Ne.symm hne⟩
  refine ⟨fun x y h ↦ ?_⟩
  obtain ⟨U, hU, hxy⟩ := key x y h
  by_cases hx : x ∈ U
  · exact ⟨U, Uᶜ, hU.isOpen, hU.compl.isOpen, hx, hxy.mp hx, disjoint_compl_right⟩
  · exact ⟨Uᶜ, U, hU.compl.isOpen, hU.isOpen, hx, not_not.mp (mt hxy.mpr hx),
      disjoint_compl_left⟩

theorem isCompact_fine_stage (N : ℕ) : IsCompact (coarsen ⁻¹' stage N) := by
  have hp : Continuous fun y ↦ coarsen.symm (pt y) :=
    continuous_def.mpr fun U hU ↦ by
      rw [← coarsen.preimage_image U] at hU ⊢
      exact (isOpen_fine_iff.mp hU).1
  have ht (n : ℕ) : Tendsto (fun m ↦ coarsen.symm (top n m)) atTop
      (𝓝 (coarsen.symm (pt (cen n)))) :=
    tendsto_nhds.mpr fun U hU h ↦ by
      rw [← coarsen.preimage_image U] at hU h ⊢
      exact (isOpen_fine_iff.mp hU).2 n h
  have : coarsen ⁻¹' stage N = range (fun y ↦ coarsen.symm (pt y)) ∪
      ⋃ n < N, insert (coarsen.symm (pt (cen n))) (range fun m ↦ coarsen.symm (top n m)) := by
    ext x
    obtain ⟨x, rfl⟩ := coarsen.symm.surjective x
    cases x <;> simp [stage]
  rw [this]
  exact (isCompact_range hp).union
    ((finite_Iio N).isCompact_biUnion fun n _ ↦ (ht n).isCompact_insert_range)

/-- Both topologies have the same compact sets. -/
theorem isCompact_fine {K : Set Space} (hK : IsCompact K) : IsCompact (coarsen ⁻¹' K) := by
  obtain ⟨N, hN⟩ := exists_stage hK
  exact (isCompact_fine_stage N).of_isClosed_subset
    (isClosed_fine_iff.mpr ⟨isClosed_trace hK, fun _ h ↦ eventually_notMem hK h⟩)
    (preimage_mono hN)

instance : CompactlyCoherentSpace Fine := by
  refine CompactlyCoherentSpace.of_isClosed fun A h ↦ ?_
  have h' (N : ℕ) : IsClosed (coarsen ⁻¹' stage N ∩ A) := by
    have := (isCompact_fine_stage N).isClosed.isClosedEmbedding_subtypeVal.isClosedMap _
      (h _ (isCompact_fine_stage N))
    rwa [Subtype.image_preimage_coe] at this
  rw [← coarsen.preimage_image A] at h' ⊢
  refine isClosed_fine_iff.mpr ⟨?_, fun n hn ↦ ?_⟩
  · have := (isClosed_fine_iff (A := stage 0 ∩ coarsen '' A)).mp (h' 0)
    have he : pt ⁻¹' (stage 0 ∩ coarsen '' A) = pt ⁻¹' (coarsen '' A) :=
      ext fun y ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨trivial, h⟩⟩
    exact he ▸ this.1
  · have := (isClosed_fine_iff (A := stage (n + 1) ∩ coarsen '' A)).mp (h' (n + 1))
    exact (this.2 n fun h ↦ hn h.2).mono fun m hm h ↦ hm ⟨Nat.lt_succ_self n, h⟩

/-- The finer space is a Hausdorff k₁-space with the same compact sets, and each compact set lies in
a stage. -/
theorem compact_sets : T2Space Fine ∧ CompactlyCoherentSpace Fine ∧
    ∀ K : Set Space, (IsCompact K → ∃ N, K ⊆ stage N) ∧
      (IsCompact (coarsen ⁻¹' K) ↔ IsCompact K) :=
  ⟨inferInstance, inferInstance, fun K ↦ ⟨exists_stage, fun h ↦ by
    simpa [coarsen.image_preimage] using h.image continuous_coarsen, isCompact_fine⟩⟩

instance : CoherentSpace Space :=
  FinerHausdorff.coherentSpace continuous_coarsen fun _ ↦ isCompact_fine

instance : WellFilteredSpace Space :=
  FinerHausdorff.wellFilteredSpace continuous_coarsen fun _ ↦ isCompact_fine

theorem not_isClosed_range_pt : ¬IsClosed (range pt : Set Space) := fun h ↦ by
  obtain ⟨y, hy, -⟩ := (dense.thick ((isClosed_iff.mp h).2.2 0 0 (by simp))).nonempty
  exact hy ⟨y, rfl⟩

theorem not_kcSpace : ¬KCSpace Space := fun h ↦
  not_isClosed_range_pt (h.isClosed_of_isCompact _ (isCompact_range continuous_pt))

theorem not_compactlyGeneratedSpace : ¬CompactlyGeneratedSpace Space := fun _ ↦ by
  have h : IsClosed (coarsen ⁻¹' range pt) := by
    have he : pt ⁻¹' (range pt : Set Space) = univ := preimage_range pt
    exact isClosed_fine_iff.mpr ⟨by rw [he]; exact isClosed_univ,
      fun n hn ↦ absurd ⟨_, rfl⟩ hn⟩
  have := FinerHausdorff.isClosedMap (e := coarsen) (fun _ ↦ isCompact_fine) _ h
  rw [coarsen.image_preimage] at this
  exact not_isClosed_range_pt this

/-! ### Retracts -/

instance : ClosedRetracts Space where
  out L r hr hL hid := by
    have hfine : IsClosed (coarsen ⁻¹' L) := by
      have hc := FinerHausdorff.continuous_conj continuous_coarsen (fun _ ↦ isCompact_fine) hr
      have he : coarsen ⁻¹' L = {x | (coarsen.symm ∘ r ∘ coarsen) x = x} := by
        ext x
        refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
        · change coarsen.symm (r (coarsen x)) = x
          have h' : r (coarsen x) = coarsen x := hid h
          rw [h', coarsen.symm_apply_apply]
        · have h' : r (coarsen x) = coarsen x := coarsen.symm_apply_eq.mp h
          have := hL (coarsen x)
          rwa [h'] at this
      rw [he]
      exact isClosed_eq hc continuous_id
    obtain ⟨h1, h2⟩ := isClosed_fine_iff.mp hfine
    refine isClosed_iff.mpr ⟨h1, h2, fun n m hn ↦ ?_⟩
    by_contra ht
    obtain ⟨x, hx, hxc⟩ := not_subset.mp ht
    obtain ⟨W, hWc, hW, hxW⟩ := mem_interior.mp
      (show x ∈ interior ((pt ⁻¹' L)ᶜ ∩ face n m)ᶜ by rwa [interior_compl])
    have hWL {y : Cube} (hy : y ∈ W) (hf : y ∈ face n m) : pt y ∈ L := by
      by_contra h
      exact hWc hy ⟨h, hf⟩
    have key {V : Set Space} (hV : IsOpen V) (hrV : r (top n m) ∈ V) {W' : Set Cube}
        (hW' : IsOpen W') (hs : W' ⊆ W) (hne : (W' ∩ face n m).Nonempty) :
        ∃ y ∈ W' ∩ face n m, pt y ∈ V := by
      obtain ⟨y, hy, hyV, hyf⟩ := thick_iff.mp ((isOpen_iff.mp (hV.preimage hr)).2.2 n m hrV)
        W' hW' hne
      refine ⟨y, ⟨hy, hyf⟩, ?_⟩
      have h : r (pt y) ∈ V := hyV
      rwa [hid (hWL (hs hy) hyf)] at h
    rcases hl : r (top n m) with c | ⟨k, j⟩
    · obtain ⟨y, hy, hyc⟩ := (infinite_inter_face hW ⟨x, hxW, hx⟩).exists_notMem_finite
        (finite_singleton c)
      obtain ⟨a, ha⟩ := Function.ne_iff.mp hyc
      have hO := isClopen_coord a (c a)
      obtain ⟨z, hz, hzV⟩ := key (V := cut {y | y a = c a} fun n m ↦
          face n m ⊆ {y | y a = c a} ∧ top n m ∈ univ)
        (isOpen_cut hO.isOpen isOpen_univ (subset_univ _)) (by rw [hl]; rfl)
        (hW.sdiff hO.isClosed) sdiff_subset ⟨y, ⟨hy.1, ha⟩, hy.2⟩
      exact hz.1.2 hzV
    · have hne : k = n → j ≠ m := by
        rintro rfl rfl
        exact hn (hl ▸ hL _)
      -- A closed part of the face with nonempty relative interior and thick complement.
      obtain ⟨y, F, hy, hF, hT⟩ : ∃ y F, y ∈ face n m ∧ cyl y F ⊆ W ∧
          Thick (cyl y F ∩ face n m)ᶜ k j := by
        by_cases h : k = n → j < m
        · obtain ⟨F, hF⟩ := exists_cyl hW hxW
          exact ⟨x, F, hx, hF, (thick_compl_face n m k j h).mono
            (compl_subset_compl.mpr inter_subset_right)⟩
        · push Not at h
          obtain ⟨rfl, hj⟩ := h
          have hj' : m < j := lt_of_le_of_ne hj (hne rfl).symm
          obtain ⟨F, hF⟩ := exists_cyl hW hxW
          obtain ⟨t, -, ht⟩ := exists_large (coord_injective k j) F 0
          have hy := put_mem_cyl (mem_cyl_self x F) ht (!cen k (coord k j t))
          have ho := hW.inter (isClopen_coord (coord k j t) (!cen k (coord k j t))).isOpen
          obtain ⟨G, hG⟩ := exists_cyl ho ⟨hF hy, put_same ..⟩
          refine ⟨_, G, put_mem_face hx (by rwa [coord_same]) _,
            hG.trans inter_subset_left, thick_of_subset fun z hz hzG ↦ ?_⟩
          have h1 := (hG hzG.1).2
          rw [mem_ofPred_eq, hz _ (coord_same ..).le] at h1
          simp at h1
      obtain ⟨z, hz, hzV⟩ := key (isOpen_cut_insert
          ((isClopen_cyl y F).isClosed.inter (isClosed_face n m)).isOpen_compl isOpen_univ
          (subset_univ _) hT) (by rw [hl]; exact .inl ⟨rfl, rfl⟩)
        (isClopen_cyl y F).isOpen hF ⟨y, mem_cyl_self y F, hy⟩
      exact hzV hz

end TopologyByExample.CubeFaces
