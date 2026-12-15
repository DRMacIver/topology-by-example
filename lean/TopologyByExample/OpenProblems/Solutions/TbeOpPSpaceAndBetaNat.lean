/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.PSpaceAnticompact
import TopologyByExample.Theorems.StoneCechClosedCopies
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# Proofs of 9 frontier open problems on P-spaces, `βℕ`, and sequentially discrete spaces

Three are recorded from this module (`TBE-OP-10458`, `10470` and `10702`). The theorems for
`TBE-OP-10678`, `10208`, `10462`, `6816`, `7193` and `7896` are alternative proofs of problems
that are recorded from other proofs or elsewhere.

1. Via `PSpaceAnticompact` (3 refutations: `TBE-OP-10458`, `10470`, `10678`): every P-space without
   nontrivial convergent sequences is anticompact, hence coherent and well-filtered.
2. Via `Ultrafilter ℕ` (`βℕ`, 3 proofs: `TBE-OP-10208`, `10462`, `10702`): compact (hence countably
   compact and weakly locally compact), sequentially discrete, and not countable dense homogeneous.
3. Via `DoubledPointBetaNat × CountableSupportFinsupp` (3 proofs: `TBE-OP-6816`, `7193`, `7896`):
   splitting a free ultrafilter `p ∈ βℕ \ ℕ` into two points yields a compact T₁ sequentially
   discrete non-KC, non-coherent space; taking its product with the countable-support P-space
   `ℝ →₀ ℕ` makes the space meagre (not second category) while preserving sequential discreteness
   and failure of KC / coherence.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

/-! ### Part 1: P-spaces without nontrivial convergent sequences (3 refutations) -/

/-- `TBE-OP-10458` is FALSE: every P-space without nontrivial convergent sequences is anticompact,
hence coherent. -/
theorem tbe_op_10458 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10458 := by
  rintro ⟨X, _, hP, hncoh, hno⟩
  have := anticompactSpace_of_pSpace_of_not_hasNontrivialConvergentSequence hno
  exact hncoh coherentSpace_of_anticompactSpace

/-- `TBE-OP-10470` is FALSE: every P-space without nontrivial convergent sequences is anticompact,
hence well-filtered. -/
theorem tbe_op_10470 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10470 := by
  rintro ⟨X, _, hP, hno, hnwf⟩
  have := anticompactSpace_of_pSpace_of_not_hasNontrivialConvergentSequence hno
  exact hnwf wellFilteredSpace_of_anticompactSpace

/-- `TBE-OP-10678` is FALSE: every P-space without nontrivial convergent sequences is
anticompact. -/
theorem tbe_op_10678 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10678 := by
  rintro ⟨X, _, hP, hnanti, hno⟩
  exact hnanti (anticompactSpace_of_pSpace_of_not_hasNontrivialConvergentSequence hno)

/-! ### Part 2: `Ultrafilter ℕ` (`βℕ`, 3 proofs) -/

private noncomputable def freeUltrafilterNat : Ultrafilter ℕ :=
  Ultrafilter.of cofinite

private theorem freeUltrafilterNat_le_cofinite :
    (freeUltrafilterNat : Filter ℕ) ≤ cofinite :=
  Ultrafilter.of_le cofinite

private theorem freeUltrafilterNat_ne_pure (n : ℕ) : freeUltrafilterNat ≠ pure n := by
  intro h
  have h1 : ({n}ᶜ : Set ℕ) ∈ freeUltrafilterNat :=
    freeUltrafilterNat_le_cofinite (by simp)
  rw [h] at h1
  exact h1 rfl

private theorem not_isOpen_singleton_freeUltrafilterNat :
    ¬ IsOpen ({freeUltrafilterNat} : Set (Ultrafilter ℕ)) := by
  intro hopen
  obtain ⟨_, ⟨A, rfl⟩, hA_mem, hA_sub⟩ := ultrafilterBasis_is_basis.isOpen_iff.1 hopen
    freeUltrafilterNat rfl
  have hA_inf : A.Infinite := by
    intro hfin
    have hcompl : Aᶜ ∈ freeUltrafilterNat :=
      freeUltrafilterNat_le_cofinite (by simpa using hfin)
    exact (Ultrafilter.compl_mem_iff_notMem.1 hcompl) hA_mem
  obtain ⟨n, hnA⟩ := hA_inf.nonempty
  have hpure : (pure n : Ultrafilter ℕ) ∈ {u : Ultrafilter ℕ | A ∈ u} := hnA
  exact freeUltrafilterNat_ne_pure n (hA_sub hpure).symm

private theorem isOpen_singleton_pure (n : ℕ) :
    IsOpen ({(pure n : Ultrafilter ℕ)} : Set (Ultrafilter ℕ)) := by
  have heq : ({(pure n : Ultrafilter ℕ)} : Set (Ultrafilter ℕ)) =
      {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
    ext u
    simp only [mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro rfl; simp
    · intro h
      ext s
      constructor
      · intro hs
        have : ({n} ∩ s).Nonempty := Ultrafilter.nonempty_of_mem (u.inter_sets h hs)
        obtain ⟨k, hk1, hk2⟩ := this
        rwa [mem_singleton_iff.1 hk1] at hk2
      · intro hs
        exact u.sets_of_superset h fun k hk ↦ by rwa [mem_singleton_iff.1 hk]
  rw [heq]
  exact ultrafilter_isOpen_basic {n}

private theorem betaNat_not_countableDenseHomogeneous :
    ¬ CountableDenseHomogeneousSpace (Ultrafilter ℕ) := by
  intro hcdh
  let D₁ : Set (Ultrafilter ℕ) := range (pure : ℕ → Ultrafilter ℕ)
  let D₂ : Set (Ultrafilter ℕ) := insert freeUltrafilterNat D₁
  have hD₁_count : D₁.Countable := countable_range _
  have hD₂_count : D₂.Countable := hD₁_count.insert _
  have hD₁_dense : Dense D₁ := denseRange_pure
  have hD₂_dense : Dense D₂ := hD₁_dense.mono (subset_insert _ _)
  obtain ⟨e, he⟩ := hcdh.out D₁ D₂ hD₁_count hD₁_dense hD₂_count hD₂_dense
  have hmem : freeUltrafilterNat ∈ e '' D₁ := by rw [he]; exact mem_insert _ _
  obtain ⟨_, ⟨n, rfl⟩, hn_eq⟩ := hmem
  have hopen : IsOpen ({freeUltrafilterNat} : Set (Ultrafilter ℕ)) := by
    rw [← hn_eq, ← Set.image_singleton]
    exact e.isOpenMap _ (isOpen_singleton_pure n)
  exact not_isOpen_singleton_freeUltrafilterNat hopen

private theorem betaNat_sequentiallyDiscrete : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
  have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  exact SequentiallyDiscreteSpace.of_extremallyDisconnected

/-- `TBE-OP-10208`: `Ultrafilter ℕ` is compact, sequentially discrete, and not countable dense
homogeneous. -/
theorem tbe_op_10208 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10208 :=
  ⟨Ultrafilter ℕ, inferInstance, inferInstance,
    betaNat_sequentiallyDiscrete,
    betaNat_not_countableDenseHomogeneous⟩

/-- `TBE-OP-10462`: `Ultrafilter ℕ` is sequentially discrete, weakly locally compact, and not
countable dense homogeneous. -/
theorem tbe_op_10462 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10462 :=
  ⟨Ultrafilter ℕ, inferInstance,
    betaNat_sequentiallyDiscrete,
    inferInstance,
    betaNat_not_countableDenseHomogeneous⟩

/-- `TBE-OP-10702`: `Ultrafilter ℕ` is countably compact, sequentially discrete, and not
countable dense homogeneous. -/
theorem tbe_op_10702 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10702 :=
  ⟨Ultrafilter ℕ, inferInstance,
    inferInstance,
    betaNat_sequentiallyDiscrete,
    betaNat_not_countableDenseHomogeneous⟩

/-! ### Part 3: `DoubledPointBetaNat × CountableSupportFinsupp` (3 proofs) -/

namespace DoubledPointBetaNatSpace

/-- `βℕ` with the free ultrafilter `p = freeUltrafilterNat` split into two points `pt0` and
`pt1`. -/
private inductive DoubledBetaNat : Type
  | regular (u : {u : Ultrafilter ℕ // u ≠ freeUltrafilterNat})
  | pt0
  | pt1

private noncomputable def proj : DoubledBetaNat → Ultrafilter ℕ
  | .regular u => u.val
  | .pt0 => freeUltrafilterNat
  | .pt1 => freeUltrafilterNat

/-- Open sets in `DoubledBetaNat`: sets `U` such that for each `x ∈ U`, there is an open
neighbourhood `V` of `proj x` in `βℕ` with `proj ⁻¹' V \ {other} ⊆ U` (where `other` is the twin
of `x` when `x ∈ {pt0, pt1}`). -/
private instance : TopologicalSpace DoubledBetaNat where
  IsOpen U :=
    (∀ u : {u : Ultrafilter ℕ // u ≠ freeUltrafilterNat},
      .regular u ∈ U → ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ u.val ∈ V ∧
        ∀ w : {w : Ultrafilter ℕ // w ≠ freeUltrafilterNat}, w.val ∈ V → .regular w ∈ U) ∧
    (.pt0 ∈ U → ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ freeUltrafilterNat ∈ V ∧
        ∀ w : {w : Ultrafilter ℕ // w ≠ freeUltrafilterNat}, w.val ∈ V → .regular w ∈ U) ∧
    (.pt1 ∈ U → ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ freeUltrafilterNat ∈ V ∧
        ∀ w : {w : Ultrafilter ℕ // w ≠ freeUltrafilterNat}, w.val ∈ V → .regular w ∈ U)
  isOpen_univ :=
    ⟨fun _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩,
     fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩,
     fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun u hu ↦ ?_, fun h0 ↦ ?_, fun h1 ↦ ?_⟩
    · obtain ⟨V₁, hV₁o, huV₁, hV₁s⟩ := hs.1 u hu.1
      obtain ⟨V₂, hV₂o, huV₂, hV₂t⟩ := ht.1 u hu.2
      exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨huV₁, huV₂⟩, fun w hw ↦ ⟨hV₁s w hw.1, hV₂t w hw.2⟩⟩
    · obtain ⟨V₁, hV₁o, hpV₁, hV₁s⟩ := hs.2.1 h0.1
      obtain ⟨V₂, hV₂o, hpV₂, hV₂t⟩ := ht.2.1 h0.2
      exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hpV₁, hpV₂⟩, fun w hw ↦ ⟨hV₁s w hw.1, hV₂t w hw.2⟩⟩
    · obtain ⟨V₁, hV₁o, hpV₁, hV₁s⟩ := hs.2.2 h1.1
      obtain ⟨V₂, hV₂o, hpV₂, hV₂t⟩ := ht.2.2 h1.2
      exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hpV₁, hpV₂⟩, fun w hw ↦ ⟨hV₁s w hw.1, hV₂t w hw.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun u hu ↦ ?_, fun h0 ↦ ?_, fun h1 ↦ ?_⟩
    · obtain ⟨U, hUS, huU⟩ := mem_sUnion.1 hu
      obtain ⟨V, hVo, huV, hVU⟩ := (hS U hUS).1 u huU
      exact ⟨V, hVo, huV, fun w hw ↦ mem_sUnion.2 ⟨U, hUS, hVU w hw⟩⟩
    · obtain ⟨U, hUS, h0U⟩ := mem_sUnion.1 h0
      obtain ⟨V, hVo, hpV, hVU⟩ := (hS U hUS).2.1 h0U
      exact ⟨V, hVo, hpV, fun w hw ↦ mem_sUnion.2 ⟨U, hUS, hVU w hw⟩⟩
    · obtain ⟨U, hUS, h1U⟩ := mem_sUnion.1 h1
      obtain ⟨V, hVo, hpV, hVU⟩ := (hS U hUS).2.2 h1U
      exact ⟨V, hVo, hpV, fun w hw ↦ mem_sUnion.2 ⟨U, hUS, hVU w hw⟩⟩

private theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro V hVo
  exact ⟨fun u hu ↦ ⟨V, hVo, hu, fun _ hw ↦ hw⟩,
    fun h0 ↦ ⟨V, hVo, h0, fun _ hw ↦ hw⟩,
    fun h1 ↦ ⟨V, hVo, h1, fun _ hw ↦ hw⟩⟩

private theorem isOpen_compl_pt0 : IsOpen ({DoubledBetaNat.pt0}ᶜ : Set DoubledBetaNat) := by
  refine ⟨fun u _ ↦ ⟨{freeUltrafilterNat}ᶜ, isClosed_singleton.isOpen_compl, u.property,
      fun _ _ h ↦ by cases h⟩,
    fun h ↦ (h rfl).elim,
    fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ h ↦ by cases h⟩⟩

private theorem isOpen_compl_pt1 : IsOpen ({DoubledBetaNat.pt1}ᶜ : Set DoubledBetaNat) := by
  refine ⟨fun u _ ↦ ⟨{freeUltrafilterNat}ᶜ, isClosed_singleton.isOpen_compl, u.property,
      fun _ _ h ↦ by cases h⟩,
    fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ h ↦ by cases h⟩,
    fun h ↦ (h rfl).elim⟩

private instance : T1Space DoubledBetaNat where
  t1 x := by
    rw [← isOpen_compl_iff]
    cases x with
    | pt0 => exact isOpen_compl_pt0
    | pt1 => exact isOpen_compl_pt1
    | regular u =>
      refine ⟨fun w hw ↦ ⟨{u.val}ᶜ, isClosed_singleton.isOpen_compl,
          fun h ↦ hw (congrArg DoubledBetaNat.regular (Subtype.ext h)),
          fun v hv h ↦ hv (congrArg Subtype.val (DoubledBetaNat.regular.inj h))⟩,
        fun _ ↦ ⟨{u.val}ᶜ, isClosed_singleton.isOpen_compl, u.property.symm,
          fun v hv h ↦ hv (congrArg Subtype.val (DoubledBetaNat.regular.inj h))⟩,
        fun _ ↦ ⟨{u.val}ᶜ, isClosed_singleton.isOpen_compl, u.property.symm,
          fun v hv h ↦ hv (congrArg Subtype.val (DoubledBetaNat.regular.inj h))⟩⟩

private instance : SequentiallyDiscreteSpace DoubledBetaNat where
  eventually_eq_of_tendsto f x hf := by
    have hproj : Tendsto (proj ∘ f) atTop (𝓝 (proj x)) :=
      continuous_proj.continuousAt.tendsto.comp hf
    have := betaNat_sequentiallyDiscrete
    have hev_proj := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (proj ∘ f) (proj x) hproj
    cases x with
    | regular u =>
      filter_upwards [hev_proj] with n hn
      cases hfn : f n with
      | regular w =>
        have hval : w.val = u.val := by simpa [proj, hfn] using hn
        exact congrArg DoubledBetaNat.regular (Subtype.ext hval)
      | pt0 =>
        have hval : freeUltrafilterNat = u.val := by simpa [proj, hfn] using hn
        exact (u.property hval.symm).elim
      | pt1 =>
        have hval : freeUltrafilterNat = u.val := by simpa [proj, hfn] using hn
        exact (u.property hval.symm).elim
    | pt0 =>
      have hne1 : ∀ᶠ n in atTop, f n ≠ .pt1 :=
        hf.eventually (isOpen_compl_pt1.mem_nhds (fun h ↦ by cases h))
      filter_upwards [hev_proj, hne1] with n hn h1
      cases hfn : f n with
      | regular w =>
        have hval : w.val = freeUltrafilterNat := by simpa [proj, hfn] using hn
        exact (w.property hval).elim
      | pt0 => rfl
      | pt1 => exact (h1 hfn).elim
    | pt1 =>
      have hne0 : ∀ᶠ n in atTop, f n ≠ .pt0 :=
        hf.eventually (isOpen_compl_pt0.mem_nhds (fun h ↦ by cases h))
      filter_upwards [hev_proj, hne0] with n hn h0
      cases hfn : f n with
      | regular w =>
        have hval : w.val = freeUltrafilterNat := by simpa [proj, hfn] using hn
        exact (w.property hval).elim
      | pt0 => exact (h0 hfn).elim
      | pt1 => rfl

private noncomputable def sec0 (u : Ultrafilter ℕ) : DoubledBetaNat :=
  open Classical in
  if h : u = freeUltrafilterNat then .pt0 else .regular ⟨u, h⟩

private noncomputable def sec1 (u : Ultrafilter ℕ) : DoubledBetaNat :=
  open Classical in
  if h : u = freeUltrafilterNat then .pt1 else .regular ⟨u, h⟩

private theorem continuous_sec0 : Continuous sec0 := by
  classical
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_forall_mem_open]
  intro u hu
  by_cases hup : u = freeUltrafilterNat
  · subst hup
    have h0U : DoubledBetaNat.pt0 ∈ U := by simpa [sec0] using hu
    obtain ⟨V, hVo, hpV, hVU⟩ := hUo.2.1 h0U
    refine ⟨V, fun w hw ↦ ?_, hVo, hpV⟩
    by_cases hwp : w = freeUltrafilterNat
    · subst hwp; simpa [sec0] using h0U
    · simp only [mem_preimage, sec0, hwp, ↓reduceDIte]
      exact hVU ⟨w, hwp⟩ hw
  · have huU : DoubledBetaNat.regular ⟨u, hup⟩ ∈ U := by simpa [sec0, hup] using hu
    obtain ⟨V, hVo, huV, hVU⟩ := hUo.1 ⟨u, hup⟩ huU
    refine ⟨V ∩ {freeUltrafilterNat}ᶜ, fun w hw ↦ ?_, hVo.inter isClosed_singleton.isOpen_compl,
      ⟨huV, hup⟩⟩
    have hwp : w ≠ freeUltrafilterNat := hw.2
    simp only [mem_preimage, sec0, hwp, ↓reduceDIte]
    exact hVU ⟨w, hwp⟩ hw.1

private theorem continuous_sec1 : Continuous sec1 := by
  classical
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_forall_mem_open]
  intro u hu
  by_cases hup : u = freeUltrafilterNat
  · subst hup
    have h1U : DoubledBetaNat.pt1 ∈ U := by simpa [sec1] using hu
    obtain ⟨V, hVo, hpV, hVU⟩ := hUo.2.2 h1U
    refine ⟨V, fun w hw ↦ ?_, hVo, hpV⟩
    by_cases hwp : w = freeUltrafilterNat
    · subst hwp; simpa [sec1] using h1U
    · simp only [mem_preimage, sec1, hwp, ↓reduceDIte]
      exact hVU ⟨w, hwp⟩ hw
  · have huU : DoubledBetaNat.regular ⟨u, hup⟩ ∈ U := by simpa [sec1, hup] using hu
    obtain ⟨V, hVo, huV, hVU⟩ := hUo.1 ⟨u, hup⟩ huU
    refine ⟨V ∩ {freeUltrafilterNat}ᶜ, fun w hw ↦ ?_, hVo.inter isClosed_singleton.isOpen_compl,
      ⟨huV, hup⟩⟩
    have hwp : w ≠ freeUltrafilterNat := hw.2
    simp only [mem_preimage, sec1, hwp, ↓reduceDIte]
    exact hVU ⟨w, hwp⟩ hw.1

private theorem isCompact_range_sec0 : IsCompact (range sec0) :=
  isCompact_range continuous_sec0

private theorem isCompact_range_sec1 : IsCompact (range sec1) :=
  isCompact_range continuous_sec1

private theorem inter_sec0_sec1_eq :
    range sec0 ∩ range sec1 = range DoubledBetaNat.regular := by
  classical
  ext x
  cases x with
  | regular u =>
    simp only [mem_inter_iff, mem_range]
    exact ⟨fun _ ↦ ⟨u, rfl⟩, fun _ ↦ ⟨⟨u.val, by simp [sec0, u.property]⟩,
      ⟨u.val, by simp [sec1, u.property]⟩⟩⟩
  | pt0 =>
    refine ⟨?_, fun ⟨_, h⟩ ↦ by cases h⟩
    rintro ⟨_, ⟨u, hu⟩⟩
    by_cases h : u = freeUltrafilterNat <;> simp [sec1, h] at hu
  | pt1 =>
    refine ⟨?_, fun ⟨_, h⟩ ↦ by cases h⟩
    rintro ⟨⟨u, hu⟩, _⟩
    by_cases h : u = freeUltrafilterNat <;> simp [sec0, h] at hu

private theorem not_isCompact_range_regular :
    ¬ IsCompact (range DoubledBetaNat.regular) := by
  intro hc
  have hImg : IsCompact (proj '' range DoubledBetaNat.regular) := hc.image continuous_proj
  have heq : proj '' range DoubledBetaNat.regular =
      ({freeUltrafilterNat}ᶜ : Set (Ultrafilter ℕ)) := by
    ext u
    simp only [mem_image, mem_range, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨_, ⟨w, rfl⟩, rfl⟩; exact w.property
    · intro h; exact ⟨.regular ⟨u, h⟩, ⟨⟨u, h⟩, rfl⟩, rfl⟩
  rw [heq] at hImg
  exact not_isOpen_singleton_freeUltrafilterNat (by simpa using hImg.isClosed.isOpen_compl)

private theorem not_isClosed_range_sec0 : ¬ IsClosed (range sec0) := by
  classical
  intro hcl
  have hopen : IsOpen (range sec0)ᶜ := hcl.isOpen_compl
  have h1mem : DoubledBetaNat.pt1 ∈ (range sec0)ᶜ := by
    rintro ⟨u, hu⟩
    by_cases h : u = freeUltrafilterNat <;> simp [sec0, h] at hu
  obtain ⟨V, hVo, hpV, hVU⟩ := hopen.2.2 h1mem
  have hV_ne : (V \ {freeUltrafilterNat}).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    have hsub : V ⊆ {freeUltrafilterNat} := fun x hx ↦ by
      by_contra hx'
      have : x ∈ V \ {freeUltrafilterNat} := ⟨hx, hx'⟩
      rw [h] at this
      exact this
    have hVeq : V = {freeUltrafilterNat} :=
      Subset.antisymm hsub (singleton_subset_iff.2 hpV)
    rw [hVeq] at hVo
    exact not_isOpen_singleton_freeUltrafilterNat hVo
  obtain ⟨w, hwV, hwp⟩ := hV_ne
  have hwp' : w ≠ freeUltrafilterNat := hwp
  exact hVU ⟨w, hwp'⟩ hwV ⟨w, by simp [sec0, hwp']⟩

/-- Countable-support P-space on `ℝ →₀ ℕ`: basic open sets fix countably many coordinates.
This space is T₁, a P-space (hence sequentially discrete), and meagre (`IsMeagre univ`). -/
private structure CountableSupportFinsupp : Type where
  toFinsupp : ℝ →₀ ℕ

private def zeroCSF : CountableSupportFinsupp := ⟨0⟩

private instance : TopologicalSpace CountableSupportFinsupp where
  IsOpen U := ∀ f ∈ U, ∃ C : Set ℝ, C.Countable ∧
    ∀ g : CountableSupportFinsupp, (∀ r ∈ C, g.toFinsupp r = f.toFinsupp r) → g ∈ U
  isOpen_univ _ _ := ⟨∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter s t hs ht f hf := by
    obtain ⟨C₁, hC₁, hs₁⟩ := hs f hf.1
    obtain ⟨C₂, hC₂, ht₂⟩ := ht f hf.2
    exact ⟨C₁ ∪ C₂, hC₁.union hC₂, fun g hg ↦
      ⟨hs₁ g fun r hr ↦ hg r (Or.inl hr), ht₂ g fun r hr ↦ hg r (Or.inr hr)⟩⟩
  isOpen_sUnion S hS f hf := by
    obtain ⟨U, hUS, hfU⟩ := mem_sUnion.1 hf
    obtain ⟨C, hC, hCU⟩ := hS U hUS f hfU
    exact ⟨C, hC, fun g hg ↦ mem_sUnion.2 ⟨U, hUS, hCU g hg⟩⟩

private instance : SequentiallyDiscreteSpace CountableSupportFinsupp where
  eventually_eq_of_tendsto u f hu := by
    let C : Set ℝ := (f.toFinsupp.support : Set ℝ) ∪ ⋃ n : ℕ, ((u n).toFinsupp.support : Set ℝ)
    have hC : C.Countable :=
      (f.toFinsupp.support.countable_toSet).union
        (countable_iUnion fun n ↦ (u n).toFinsupp.support.countable_toSet)
    let U : Set CountableSupportFinsupp := {g | ∀ r ∈ C, g.toFinsupp r = f.toFinsupp r}
    have hUo : IsOpen U := fun g hg ↦ ⟨C, hC, fun h hh r hr ↦ (hh r hr).trans (hg r hr)⟩
    have hfU : f ∈ U := fun _ _ ↦ rfl
    filter_upwards [hu.eventually (hUo.mem_nhds hfU)] with n hn
    cases h1 : u n
    cases f
    congr 1
    ext r
    by_cases hr : r ∈ C
    · simpa [h1] using hn r hr
    · have hu0 : r ∉ (u n).toFinsupp.support := fun h ↦ hr (Or.inr (mem_iUnion.2 ⟨n, h⟩))
      have hf0 : r ∉ (CountableSupportFinsupp.mk _).toFinsupp.support := fun h ↦ hr (Or.inl h)
      simp only [h1, Finsupp.mem_support_iff, not_not] at hu0 hf0
      rw [hu0, hf0]

/-- Product of `DoubledBetaNat` and `CountableSupportFinsupp`: sequentially discrete, meagre,
non-KC, and non-coherent. -/
private abbrev MeagreNonCoherentBetaNat : Type :=
  DoubledBetaNat × CountableSupportFinsupp

private instance : SequentiallyDiscreteSpace MeagreNonCoherentBetaNat where
  eventually_eq_of_tendsto u x hu := by
    have h1 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      (Prod.fst ∘ u) x.1 (continuous_fst.continuousAt.tendsto.comp hu)
    have h2 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      (Prod.snd ∘ u) x.2 (continuous_snd.continuousAt.tendsto.comp hu)
    filter_upwards [h1, h2] with n hn1 hn2
    exact Prod.ext hn1 hn2

private theorem not_hasNontrivialConvergentSequence_meagre :
    ¬ HasNontrivialConvergentSequence MeagreNonCoherentBetaNat := by
  rintro ⟨f, x, hinj, hlim⟩
  have hev := SequentiallyDiscreteSpace.eventually_eq_of_tendsto f x hlim
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  have hEq : f N = f (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hinj hEq)

private theorem isMeagre_univ_meagre : IsMeagre (Set.univ : Set MeagreNonCoherentBetaNat) := by
  let F : ℕ → Set MeagreNonCoherentBetaNat := fun n ↦ {p | p.2.toFinsupp.support.card ≤ n}
  have hcov : (Set.univ : Set MeagreNonCoherentBetaNat) = ⋃ n : ℕ, F n := by
    ext p
    simp only [mem_univ, mem_iUnion, true_iff]
    exact ⟨p.2.toFinsupp.support.card, show p.2.toFinsupp.support.card ≤ _ from le_rfl⟩
  rw [hcov]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hF_closed : IsClosed (F n) := by
    rw [← isOpen_compl_iff]
    have heq : (F n)ᶜ =
        Prod.snd ⁻¹' {f : CountableSupportFinsupp | ¬ f.toFinsupp.support.card ≤ n} := rfl
    rw [heq]
    refine IsOpen.preimage continuous_snd ?_
    intro f hf
    refine ⟨(f.toFinsupp.support : Set ℝ), f.toFinsupp.support.countable_toSet,
      fun g hg hgn ↦ hf ?_⟩
    have hsub : f.toFinsupp.support ⊆ g.toFinsupp.support := fun r hr ↦ by
      have hrg := hg r hr
      rw [Finsupp.mem_support_iff] at hr ⊢
      rwa [hrg]
    exact (Finset.card_le_card hsub).trans hgn
  rw [IsNowhereDense, hF_closed.closure_eq]
  ext p
  simp only [mem_empty_iff_false, iff_false]
  intro hp_int
  obtain ⟨U, hUsub, hUo, hpU⟩ := mem_interior.1 hp_int
  rw [isOpen_prod_iff] at hUo
  obtain ⟨U₁, U₂, _, hU₂o, hp1, hp2, hUprod⟩ := hUo p.1 p.2 hpU
  obtain ⟨C, hC, hCU₂⟩ := hU₂o p.2 hp2
  have hcompl_uncount : ¬ Cᶜ.Countable := fun hc ↦
    Cardinal.not_countable_real (by simpa using hC.union hc)
  have hcompl_inf : Cᶜ.Infinite := fun hfin ↦ hcompl_uncount hfin.countable
  obtain ⟨S, hSsub, hScard⟩ := hcompl_inf.exists_subset_card_eq (n + 1)
  let g : CountableSupportFinsupp := ⟨p.2.toFinsupp + ∑ r ∈ S, Finsupp.single r 1⟩
  have hgU₂ : g ∈ U₂ := by
    apply hCU₂
    intro r hrC
    have hrS : r ∉ S := fun hrS ↦ hSsub hrS hrC
    have h0 : ∀ i ∈ S, (Finsupp.single i (1 : ℕ)) r = 0 := fun i hi ↦
      Finsupp.single_eq_of_ne (fun h ↦ hrS (h ▸ hi))
    simpa [g] using h0
  have hcard : n + 1 ≤ g.toFinsupp.support.card := by
    rw [← hScard]
    refine Finset.card_le_card fun r hrS ↦ ?_
    rw [Finsupp.mem_support_iff]
    have h1 : ∃ x ∈ S, (Finsupp.single x (1 : ℕ)) r ≠ 0 := ⟨r, hrS, by simp⟩
    simpa [g] using fun _ ↦ h1
  have hgn : g.toFinsupp.support.card ≤ n :=
    hUsub (hUprod (show (p.1, g) ∈ U₁ ×ˢ U₂ from ⟨hp1, hgU₂⟩))
  omega

private theorem not_kcSpace_meagre : ¬ KCSpace MeagreNonCoherentBetaNat := by
  intro hkc
  let K : Set MeagreNonCoherentBetaNat := range sec0 ×ˢ ({zeroCSF} : Set _)
  have hKc : IsCompact K := isCompact_range_sec0.prod isCompact_singleton
  have hKcl : IsClosed K := hkc.isClosed_of_isCompact K hKc
  have hsec0_cl : IsClosed (range sec0) := by
    have heq : range sec0 = (fun x : DoubledBetaNat ↦ (x, zeroCSF)) ⁻¹' K := by
      ext x; simp [K]
    rw [heq]
    exact hKcl.preimage (continuous_id.prodMk continuous_const)
  exact not_isClosed_range_sec0 hsec0_cl

private theorem not_coherentSpace_meagre : ¬ CoherentSpace MeagreNonCoherentBetaNat := by
  intro hcoh
  have hT1_csf : T1Space CountableSupportFinsupp := ⟨fun f ↦ by
    rw [← isOpen_compl_iff]
    intro g hg
    have hne : ∃ r : ℝ, g.toFinsupp r ≠ f.toFinsupp r := by
      by_contra h
      push Not at h
      exact hg (by cases g; cases f; congr 1; exact Finsupp.ext h)
    obtain ⟨r, hr⟩ := hne
    exact ⟨{r}, countable_singleton r, fun h hh heq ↦
      hr (by rw [← hh r rfl, heq])⟩⟩
  have : T1Space MeagreNonCoherentBetaNat := inferInstance
  let K₀ : Set MeagreNonCoherentBetaNat := range sec0 ×ˢ ({zeroCSF} : Set _)
  let K₁ : Set MeagreNonCoherentBetaNat := range sec1 ×ˢ ({zeroCSF} : Set _)
  have hsat : ∀ S : Set MeagreNonCoherentBetaNat, IsSaturated S := fun S ↦
    isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ by
      have : x = y := by
        have hmem : x ∈ closure ({y} : Set _) := hxy
        rw [isClosed_singleton.closure_eq] at hmem
        exact hmem
      rwa [← this]
  have hinter_c : IsCompact (K₀ ∩ K₁) :=
    hcoh.isCompact_inter K₀ K₁ (isCompact_range_sec0.prod isCompact_singleton) (hsat K₀)
      (isCompact_range_sec1.prod isCompact_singleton) (hsat K₁)
  have hproj_c : IsCompact (Prod.fst '' (K₀ ∩ K₁)) := hinter_c.image continuous_fst
  have heq : Prod.fst '' (K₀ ∩ K₁) = range DoubledBetaNat.regular := by
    rw [← inter_sec0_sec1_eq]
    ext x
    simp only [mem_image, mem_inter_iff, K₀, K₁, mem_prod, mem_singleton_iff]
    constructor
    · rintro ⟨⟨a, b⟩, ⟨⟨ha0, _⟩, ⟨ha1, _⟩⟩, rfl⟩; exact ⟨ha0, ha1⟩
    · rintro ⟨hx0, hx1⟩; exact ⟨(x, zeroCSF), ⟨⟨hx0, rfl⟩, ⟨hx1, rfl⟩⟩, rfl⟩
  rw [heq] at hproj_c
  exact not_isCompact_range_regular hproj_c

end DoubledPointBetaNatSpace

open DoubledPointBetaNatSpace in
/-- `TBE-OP-6816`: `MeagreNonCoherentBetaNat` is sequentially discrete, not KC, and meagre. -/
theorem tbe_op_6816 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6816 :=
  ⟨MeagreNonCoherentBetaNat, inferInstance,
    inferInstance, not_kcSpace_meagre, fun h ↦ h isMeagre_univ_meagre⟩

open DoubledPointBetaNatSpace in
/-- `TBE-OP-7193`: `MeagreNonCoherentBetaNat` is sequentially discrete, not coherent, and
meagre. -/
theorem tbe_op_7193 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7193 :=
  ⟨MeagreNonCoherentBetaNat, inferInstance,
    inferInstance, not_coherentSpace_meagre, fun h ↦ h isMeagre_univ_meagre⟩

open DoubledPointBetaNatSpace in
/-- `TBE-OP-7896`: `MeagreNonCoherentBetaNat` is not coherent, has no nontrivial convergent
sequence, and is meagre. -/
theorem tbe_op_7896 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7896 :=
  ⟨MeagreNonCoherentBetaNat, inferInstance,
    not_coherentSpace_meagre, not_hasNontrivialConvergentSequence_meagre,
    fun h ↦ h isMeagre_univ_meagre⟩

end TopologyByExample.OpenProblems.Solutions
