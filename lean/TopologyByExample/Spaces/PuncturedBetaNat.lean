/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.WeakPPoints
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.KatetovUltrafilter
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `βℕ` minus a weak P-point, with the compact sets as closed sets

Let `p` be a free ultrafilter on `ℕ` that is a weak P-point of the remainder `ℕ*`, and let `Y`
be `βℕ` with `p` removed. Topologize `Y` so that the proper closed sets are the subsets of `Y`
that are closed in `βℕ` (equivalently, compact).

* The space is `T₁`, and any two nonempty open sets meet, because `p` is not isolated in `βℕ`.
* It is not well-filtered: the traces on `Y` of the basic clopen neighbourhoods of `p` are compact,
  form a filtered family, and have empty intersection.
* It is sequentially discrete: a sequence converging to `x` splits, along a set `C ∈ x` with
  `Cᶜ ∈ p`, into a part converging in `βℕ` to `x` and a part converging in `βℕ` to `p`; since
  `βℕ` has no nontrivial convergent sequences and `p ∉ Y`, the sequence is eventually `x`.
* It has the fixed-point property. If the image of a continuous self-map `f` lies in a proper
  closed set, then `f` is constant, since that set carries the Hausdorff topology of `βℕ` and any
  two nonempty open sets meet. Otherwise preimages of proper closed sets are proper closed sets,
  and it follows that `f (n) → p` along `p`. Since `p` is a weak P-point, `f (n)` is a natural
  number `h n` for `p`-almost all `n`, and `h` fixes the ultrafilter `p`. By Katětov's theorem
  (`TopologyByExample.KatetovUltrafilter.fixed_mem`), `h n = n` for `p`-almost all `n`, which
  gives a fixed point.

The declarations are in the namespace `TopologyByExample.PuncturedBetaNat`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.PuncturedBetaNat

open SpecialPoints

/-- The removed point: a free ultrafilter that is a weak P-point of the remainder. -/
def p : Ultrafilter ℕ := weakNonPPoint.val

/-- The removed point `p` is not principal. -/
theorem p_ne_pure (n : ℕ) : pure n ≠ p := fun h ↦ weakNonPPoint.property ⟨n, h⟩

/-- `βℕ` with the point `p` removed. -/
@[ext]
structure Pt : Type where
  /-- The underlying ultrafilter. -/
  val : Ultrafilter ℕ
  /-- It is not `p`. -/
  ne : val ≠ p

/-- The closed sets: the whole space, and traces of closed subsets of `βℕ` missing `p`. -/
def closedSets : Set (Set Pt) :=
  {K | K = univ ∨ ∃ C : Set (Ultrafilter ℕ), IsClosed C ∧ p ∉ C ∧ K = Pt.val ⁻¹' C}

/-- The topology whose proper closed sets are the closed subsets of `βℕ` missing `p`. -/
instance : TopologicalSpace Pt :=
  TopologicalSpace.ofClosed closedSets (Or.inr ⟨∅, isClosed_empty, fun h ↦ h, rfl⟩)
    (fun A hA ↦ by
      let 𝒞 := {C : Set (Ultrafilter ℕ) | IsClosed C ∧ p ∉ C ∧ Pt.val ⁻¹' C ∈ A}
      have heq : ⋂₀ A = Pt.val ⁻¹' ⋂₀ 𝒞 := by
        ext x
        simp only [mem_sInter, mem_preimage]
        constructor
        · intro hx C hC
          exact hx _ hC.2.2
        · intro hx K hK
          rcases hA hK with rfl | ⟨C, hC, hpC, rfl⟩
          · trivial
          · exact hx C ⟨hC, hpC, hK⟩
      rcases 𝒞.eq_empty_or_nonempty with h | ⟨C, hC⟩
      · left
        rw [heq, h, sInter_empty, preimage_univ]
      · exact Or.inr ⟨⋂₀ 𝒞, isClosed_sInter fun C hC ↦ hC.1,
          fun hp ↦ hC.2.1 (hp C hC), heq⟩)
    (fun A hA B hB ↦ by
      rcases hA with rfl | ⟨C, hC, hpC, rfl⟩
      · exact Or.inl (univ_union _)
      rcases hB with rfl | ⟨D, hD, hpD, rfl⟩
      · exact Or.inl (union_univ _)
      exact Or.inr ⟨C ∪ D, hC.union hD, fun h ↦ h.elim hpC hpD, rfl⟩)

/-- The closed sets are exactly the members of `closedSets`. -/
theorem isClosed_iff {K : Set Pt} : IsClosed K ↔ K ∈ closedSets := by
  rw [← isOpen_compl_iff]
  change Kᶜᶜ ∈ closedSets ↔ _
  rw [compl_compl]

/-- The trace of a closed subset of `βℕ` missing `p` is closed. -/
theorem isClosed_preimage {C : Set (Ultrafilter ℕ)} (hC : IsClosed C) (hp : p ∉ C) :
    IsClosed (Pt.val ⁻¹' C) :=
  isClosed_iff.2 (Or.inr ⟨C, hC, hp, rfl⟩)

/-- The principal point `n`. -/
def e (n : ℕ) : Pt := ⟨pure n, p_ne_pure n⟩

/-- Every neighbourhood of a point of `βℕ` contains a basic clopen neighbourhood. -/
theorem exists_basic {O : Set (Ultrafilter ℕ)} (hO : IsOpen O) {q : Ultrafilter ℕ} (hq : q ∈ O) :
    ∃ A ∈ q, {u : Ultrafilter ℕ | A ∈ u} ⊆ O := by
  obtain ⟨_, ⟨A, rfl⟩, hqA, hAO⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hq hO
  exact ⟨A, hqA, hAO⟩

/-- A closed subset of `βℕ` missing `p` misses a principal point of every member of `p`. -/
theorem exists_e_notMem {C : Set (Ultrafilter ℕ)} (hC : IsClosed C) (hp : p ∉ C) :
    ∃ A ∈ p, ∀ n ∈ A, e n ∉ Pt.val ⁻¹' C := by
  obtain ⟨A, hA, hAC⟩ := exists_basic hC.isOpen_compl hp
  exact ⟨A, hA, fun n hn h ↦ hAC (show A ∈ (pure n : Ultrafilter ℕ) from hn) h⟩

/-- The trace of a closed subset of `βℕ` missing `p` is not the whole space. -/
theorem preimage_ne_univ {C : Set (Ultrafilter ℕ)} (hC : IsClosed C) (hp : p ∉ C) :
    Pt.val ⁻¹' C ≠ univ := by
  obtain ⟨A, hA, hAC⟩ := exists_e_notMem hC hp
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem hA
  exact fun h ↦ hAC n hn (h ▸ mem_univ _)

/-- A proper closed set is the trace of a closed subset of `βℕ` missing `p`. -/
theorem exists_of_isClosed {K : Set Pt} (hK : IsClosed K) (hne : K ≠ univ) :
    ∃ C : Set (Ultrafilter ℕ), IsClosed C ∧ p ∉ C ∧ K = Pt.val ⁻¹' C :=
  (isClosed_iff.1 hK).resolve_left hne

/-- The union of two proper closed sets is proper. -/
theorem union_ne_univ {K L : Set Pt} (hK : IsClosed K) (hKu : K ≠ univ) (hL : IsClosed L)
    (hLu : L ≠ univ) : K ∪ L ≠ univ := by
  obtain ⟨C, hC, hpC, rfl⟩ := exists_of_isClosed hK hKu
  obtain ⟨D, hD, hpD, rfl⟩ := exists_of_isClosed hL hLu
  rw [← preimage_union]
  exact preimage_ne_univ (hC.union hD) fun h ↦ h.elim hpC hpD

/-- Every open set is the trace of an open subset of `βℕ`. -/
theorem exists_of_isOpen {O : Set Pt} (hO : IsOpen O) :
    ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ O = Pt.val ⁻¹' V := by
  rcases eq_or_ne Oᶜ univ with h | h
  · exact ⟨∅, isOpen_empty, by rw [preimage_empty, ← compl_univ, ← h, compl_compl]⟩
  · obtain ⟨C, hC, -, hCe⟩ := exists_of_isClosed hO.isClosed_compl h
    exact ⟨Cᶜ, hC.isOpen_compl, by rw [preimage_compl, ← hCe, compl_compl]⟩

instance : T1Space Pt :=
  ⟨fun x ↦ by
    have : ({x} : Set Pt) = Pt.val ⁻¹' {x.val} := by
      ext y
      simp only [mem_singleton_iff, mem_preimage]
      exact ⟨fun h ↦ h ▸ rfl, fun h ↦ Pt.ext h⟩
    rw [this]
    exact isClosed_preimage isClosed_singleton fun h ↦ x.ne h.symm⟩

/-- The trace of the basic clopen set of `A`. -/
def basic (A : Set ℕ) : Set Pt := Pt.val ⁻¹' {u : Ultrafilter ℕ | A ∈ u}

/-- The trace of the basic clopen set of a set `A ∉ p` is closed. -/
theorem isClosed_basic {A : Set ℕ} (hA : A ∉ p) : IsClosed (basic A) :=
  isClosed_preimage (ultrafilter_isClosed_basic A) hA

/-! ### Not well-filtered -/

/-- The trace of every basic clopen set is compact. -/
theorem isCompact_basic (A : Set ℕ) : IsCompact (basic A) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} O hO hcov ↦ ?_
  rcases (basic A).eq_empty_or_nonempty with h | ⟨y, hy⟩
  · exact ⟨∅, by simp [h]⟩
  obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov hy)
  have hne : (O i0)ᶜ ≠ univ := fun h ↦ (h ▸ mem_univ y : y ∈ (O i0)ᶜ) hi0
  obtain ⟨D, hD, hpD, hDe⟩ := exists_of_isClosed (hO i0).isClosed_compl hne
  choose V hV hVe using fun i ↦ exists_of_isOpen (hO i)
  let L := D ∩ {u : Ultrafilter ℕ | A ∈ u}
  have hL : IsCompact L := (hD.inter (ultrafilter_isClosed_basic A)).isCompact
  have hLcov : L ⊆ ⋃ i, V i := fun q hq ↦ by
    have hqp : q ≠ p := fun h ↦ hpD (h ▸ hq.1)
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (show (⟨q, hqp⟩ : Pt) ∈ basic A from hq.2))
    rw [hVe i] at hi
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨t, ht⟩ := hL.elim_finite_subcover V hV hLcov
  refine ⟨insert i0 t, fun x hx ↦ ?_⟩
  by_cases hx0 : x ∈ O i0
  · exact mem_biUnion (Finset.mem_insert_self _ _) hx0
  · have hxD : x.val ∈ D := by
      have : x ∈ (O i0)ᶜ := hx0
      rw [hDe] at this
      exact this
    obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht ⟨hxD, hx⟩)
    refine mem_biUnion (Finset.mem_insert_of_mem hit) ?_
    rw [hVe i]
    exact hi

/-- Every subset is saturated, since the space is `T₁`. -/
theorem isSaturated (K : Set Pt) : IsSaturated K := by
  refine Subset.antisymm (fun y hy ↦ ?_) (subset_saturation K)
  obtain ⟨x, hx, hxy⟩ := mem_saturation_iff.1 hy
  have : x = y := by
    have h : x ∈ closure ({y} : Set Pt) := hxy
    rwa [closure_singleton, mem_singleton_iff] at h
  exact this ▸ hx

/-- The space is not well-filtered: the traces of the basic clopen neighbourhoods of `p`
are compact and saturated, form a filtered family, and have empty intersection. -/
theorem not_wellFilteredSpace : ¬ WellFilteredSpace Pt := by
  intro hwf
  let 𝒦 := basic '' {A : Set ℕ | A ∈ p}
  obtain ⟨K, ⟨A, hA, rfl⟩, hK⟩ := hwf.exists_subset_of_sInter_subset 𝒦
    ⟨basic univ, univ, univ_mem, rfl⟩
    (by
      rintro _ ⟨A, hA, rfl⟩ _ ⟨B, hB, rfl⟩
      exact ⟨basic (A ∩ B), ⟨A ∩ B, inter_mem hA hB, rfl⟩,
        fun x hx ↦ mem_of_superset hx inter_subset_left,
        fun x hx ↦ mem_of_superset hx inter_subset_right⟩)
    (by
      rintro _ ⟨A, -, rfl⟩
      exact ⟨isCompact_basic A, isSaturated _⟩)
    ∅ isOpen_empty
    (fun x hx ↦ x.ne (Ultrafilter.eq_of_le fun A hA ↦ hx _ ⟨A, hA, rfl⟩))
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem hA
  exact hK (show e n ∈ basic A from hn)

/-! ### Sequential discreteness -/

/-- A sequence of ultrafilters converges to `q` when every member of `q` eventually
belongs to its terms. -/
theorem tendsto_of_forall {w : ℕ → Ultrafilter ℕ} {q : Ultrafilter ℕ}
    (h : ∀ A ∈ q, ∀ᶠ n in atTop, A ∈ w n) : Tendsto w atTop (𝓝 q) := by
  rw [(ultrafilterBasis_is_basis.nhds_hasBasis).tendsto_right_iff]
  rintro _ ⟨⟨A, rfl⟩, hqA⟩
  exact h A hqA

/-- Every convergent sequence is eventually equal to its limit. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Pt := by
  have hβ : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
    have := StoneCechNaturals.extremallyDisconnected
    exact SequentiallyDiscreteSpace.of_extremallyDisconnected
  refine ⟨fun u x hux ↦ ?_⟩
  obtain ⟨C, hCx, hCp⟩ : ∃ C ∈ x.val, C ∉ p := by
    by_contra h
    push Not at h
    exact x.ne (Ultrafilter.eq_of_le (show (p : Filter ℕ) ≤ x.val from h)).symm
  have hCcp : Cᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.2 hCp
  have key : ∀ E ∈ x.val, ∀ D ∈ p, ∀ᶠ n in atTop, E ∪ D ∈ (u n).val := fun E hE D hD ↦ by
    have hcl : IsClosed (basic (E ∪ D)ᶜ) :=
      isClosed_basic (Ultrafilter.compl_notMem_iff.2 (mem_of_superset hD subset_union_right))
    have hx : x ∈ (basic (E ∪ D)ᶜ)ᶜ := fun h ↦
      Ultrafilter.compl_notMem_iff.2 (mem_of_superset hE subset_union_left) h
    filter_upwards [hux.eventually (hcl.isOpen_compl.mem_nhds hx)] with n hn
    exact Ultrafilter.compl_notMem_iff.1 hn
  classical
  let w : ℕ → Ultrafilter ℕ := fun n ↦ if C ∈ (u n).val then (u n).val else x.val
  let w' : ℕ → Ultrafilter ℕ := fun n ↦ if Cᶜ ∈ (u n).val then (u n).val else p
  have hw : Tendsto w atTop (𝓝 x.val) := tendsto_of_forall fun A hA ↦ by
    filter_upwards [key (A ∩ C) (inter_mem hA hCx) Cᶜ hCcp] with n hn
    simp only [w]
    split_ifs with h
    · exact mem_of_superset (inter_mem hn h) fun m ⟨hm1, hm2⟩ ↦
        hm1.elim (fun h' ↦ h'.1) fun h' ↦ absurd hm2 h'
    · exact hA
  have hw' : Tendsto w' atTop (𝓝 p) := tendsto_of_forall fun A hA ↦ by
    filter_upwards [key C hCx (A ∩ Cᶜ) (inter_mem hA hCcp)] with n hn
    simp only [w']
    split_ifs with h
    · exact mem_of_superset (inter_mem hn h) fun m ⟨hm1, hm2⟩ ↦
        hm1.elim (fun h' ↦ absurd h' hm2) fun h' ↦ h'.1
    · exact hA
  filter_upwards [hβ.eventually_eq_of_tendsto w x.val hw,
    hβ.eventually_eq_of_tendsto w' p hw'] with n hn hn'
  have hC : C ∈ (u n).val := by
    by_contra h
    have h' : Cᶜ ∈ (u n).val := Ultrafilter.compl_mem_iff_notMem.2 h
    simp only [w', h', ↓reduceIte] at hn'
    exact (u n).ne hn'
  simp only [w, hC, ↓reduceIte] at hn
  exact Pt.ext hn

/-! ### The fixed-point property -/

/-- The space has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty Pt := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases hcase : ∃ K : Set Pt, IsClosed K ∧ K ≠ univ ∧ range f ⊆ K
  · obtain ⟨K, hK, hKu, hfK⟩ := hcase
    obtain ⟨C, hC, hpC, rfl⟩ := exists_of_isClosed hK hKu
    have hconst : ∀ a b, f a = f b := fun a b ↦ by
      by_contra hab
      obtain ⟨Va, Vb, hVa, hVb, haV, hbV, hdisj⟩ :=
        t2_separation (fun h ↦ hab (Pt.ext h) : (f a).val ≠ (f b).val)
      have hFa : IsClosed (f ⁻¹' (Pt.val ⁻¹' (C ∩ Vaᶜ))) :=
        (isClosed_preimage (hC.inter hVa.isClosed_compl) fun h ↦ hpC h.1).preimage hf
      have hFb : IsClosed (f ⁻¹' (Pt.val ⁻¹' (C ∩ Vbᶜ))) :=
        (isClosed_preimage (hC.inter hVb.isClosed_compl) fun h ↦ hpC h.1).preimage hf
      refine union_ne_univ hFa (fun h ↦ ?_) hFb (fun h ↦ ?_) ?_
      · exact (h ▸ mem_univ a : a ∈ f ⁻¹' (Pt.val ⁻¹' (C ∩ Vaᶜ))).2 haV
      · exact (h ▸ mem_univ b : b ∈ f ⁻¹' (Pt.val ⁻¹' (C ∩ Vbᶜ))).2 hbV
      · refine eq_univ_of_forall fun x ↦ ?_
        have hxC : (f x).val ∈ C := hfK ⟨x, rfl⟩
        by_cases hx : (f x).val ∈ Va
        · exact Or.inr ⟨hxC, fun h ↦ hdisj.le_bot ⟨hx, h⟩⟩
        · exact Or.inl ⟨hxC, hx⟩
    exact ⟨f (e 0), hconst _ _⟩
  push Not at hcase
  have hpre : ∀ {C : Set (Ultrafilter ℕ)}, IsClosed C → p ∉ C →
      ∃ D : Set (Ultrafilter ℕ), IsClosed D ∧ p ∉ D ∧ f ⁻¹' (Pt.val ⁻¹' C) = Pt.val ⁻¹' D :=
    fun {C} hC hpC ↦ by
      refine exists_of_isClosed ((isClosed_preimage hC hpC).preimage hf) fun h ↦ ?_
      refine hcase _ (isClosed_preimage hC hpC) (preimage_ne_univ hC hpC) ?_
      rintro _ ⟨x, rfl⟩
      exact (h ▸ mem_univ x : x ∈ f ⁻¹' (Pt.val ⁻¹' C))
  let g : ℕ → Ultrafilter ℕ := fun n ↦ (f (e n)).val
  -- `g n → p` along `p`
  have hlim : ∀ A ∈ p, {n | A ∈ g n} ∈ p := fun A hA ↦ by
    have hAc : Aᶜ ∉ p := Ultrafilter.compl_notMem_iff.2 hA
    obtain ⟨D, hD, hpD, hDe⟩ := hpre (ultrafilter_isClosed_basic Aᶜ) hAc
    obtain ⟨B, hB, hBD⟩ := exists_e_notMem hD hpD
    refine mem_of_superset hB fun n hn ↦ ?_
    have h1 : e n ∉ f ⁻¹' (Pt.val ⁻¹' {u : Ultrafilter ℕ | Aᶜ ∈ u}) := hDe ▸ hBD n hn
    exact Ultrafilter.compl_notMem_iff.1 h1
  -- the weak P-point property
  obtain ⟨A, hA, hAg⟩ : ∃ A ∈ p, ∀ n, A ∈ g n → ∃ m, g n = pure m := by
    let S : Set StoneCechRemainder := Subtype.val ⁻¹' range g
    have hS : S.Countable := (countable_range g).preimage Subtype.val_injective
    have hpS : weakNonPPoint ∉ S := by
      rintro ⟨n, hn⟩
      exact (f (e n)).ne hn
    have hcl := weakNonPPoint_isWeakPPoint S hS hpS
    rw [mem_closure_iff] at hcl
    push Not at hcl
    obtain ⟨O, hO, hpO, hOS⟩ := hcl
    obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
    obtain ⟨A, hA, hAO⟩ := exists_basic hO' hpO
    refine ⟨A, hA, fun n hn ↦ ?_⟩
    by_contra hfree
    push Not at hfree
    have hmem : (⟨g n, fun ⟨m, hm⟩ ↦ hfree m hm.symm⟩ : StoneCechRemainder) ∈
        Subtype.val ⁻¹' O' ∩ S := ⟨hAO hn, n, rfl⟩
    exact eq_empty_iff_forall_notMem.1 hOS _ hmem
  classical
  let h : ℕ → ℕ := fun n ↦ if hn : ∃ m, g n = pure m then hn.choose else n
  have hh : ∀ n, A ∈ g n → g n = pure (h n) := fun n hn ↦ by
    have hex := hAg n hn
    simp only [h, hex, ↓reduceDIte]
    exact hex.choose_spec
  have hmap : p.map h = p := by
    refine Ultrafilter.eq_of_le fun D hD ↦ ?_
    rw [Ultrafilter.mem_coe, Ultrafilter.mem_map]
    refine mem_of_superset (inter_mem (hlim A hA) (hlim D hD)) fun n ⟨hn1, hn2⟩ ↦ ?_
    have : D ∈ (pure (h n) : Ultrafilter ℕ) := hh n hn1 ▸ hn2
    exact this
  obtain ⟨n, hn1, hn2⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem (hlim A hA) (KatetovUltrafilter.fixed_mem hmap))
  refine ⟨e n, Pt.ext ?_⟩
  have := hh n hn1
  rw [show h n = n from hn2] at this
  exact this

end TopologyByExample.PuncturedBetaNat
