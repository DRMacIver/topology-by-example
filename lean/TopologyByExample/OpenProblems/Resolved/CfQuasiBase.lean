/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.Sequences

/-!
# Regular `k`-spaces with a `σ`-CF quasi-base are metrizable

A family of sets is CF if it has only finitely many traces on each compact set. We show that a
regular Hausdorff `k`-space with a quasi-base that is a countable union of CF families is
metrizable. This answers Question 13 of Chapter 68 (S. Lin) of *Open Problems in Topology II*.

Such a space is sequential. For the family `P n` and a point `x` let `B` be the intersection of all
members of `P n` that are neighbourhoods of `x`. Then `B` is a neighbourhood of `x`, because the set
of all points `z` such that `B` contains almost all terms of each sequence converging to `z` is
open. This gives a neighbourhood base `V n x` with `V n y ⊆ V n x` for `y ∈ V n x`, and since the
families `P n` are closure-preserving, it can be reduced to a base satisfying the condition in
Frink's metrization theorem. Frink's theorem is proved here from the metrizability of uniform
spaces with a countable base.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Uniformity

namespace TopologyByExample.OpenProblems.Resolved.CfQuasiBase

open Opit2Ch57To70

variable {X : Type} [TopologicalSpace X]

/-! ### Frink's metrization theorem -/

/-- **Frink's metrization theorem.** A `T₁` space is metrizable if its points have decreasing
neighbourhood bases `W n x` such that for all `x` and `n` there is `m` for which `W m y ⊆ W n x`
whenever `W m x` meets `W m y`. -/
private theorem frink [T1Space X] (W : ℕ → X → Set X) (hanti : ∀ x, Antitone fun n ↦ W n x)
    (hself : ∀ n x, x ∈ W n x) (hnhds : ∀ n x, W n x ∈ 𝓝 x)
    (hbase : ∀ x, ∀ U ∈ 𝓝 x, ∃ n, W n x ⊆ U)
    (hW : ∀ x n, ∃ m, ∀ y, (W m x ∩ W m y).Nonempty → W m y ⊆ W n x) : MetrizableSpace X := by
  choose m hm using hW
  -- the index of the set chosen at `x` at stage `i`
  let k : ℕ → X → ℕ := fun i x ↦ Nat.rec 0 (fun i r ↦ max (m x r) (max r (i + 1))) i
  have hk (i : ℕ) (x : X) : k (i + 1) x = max (m x (k i x)) (max (k i x) (i + 1)) := rfl
  have hki (i : ℕ) (x : X) : i ≤ k i x := by
    rcases i with _ | i
    · exact Nat.zero_le _
    · rw [hk]
      exact (le_max_right _ _).trans (le_max_right _ _)
  let G : ℕ → Set (X × X) := fun i ↦ {p | ∃ x, p.1 ∈ W (k i x) x ∧ p.2 ∈ W (k i x) x}
  -- two sets of one stage that meet lie in one set of the previous stage
  have key (i : ℕ) (x y : X) (h : (W (k (i + 1) x) x ∩ W (k (i + 1) y) y).Nonempty)
      (hle : k (i + 1) x ≤ k (i + 1) y) : W (k (i + 1) y) y ⊆ W (k i x) x := by
    have h1 : W (k (i + 1) y) y ⊆ W (m x (k i x)) y :=
      hanti y ((le_max_left _ _).trans ((hk i x).ge.trans hle))
    refine h1.trans (hm x (k i x) y ?_)
    obtain ⟨z, hz, hz'⟩ := h
    exact ⟨z, hanti x ((le_max_left _ _).trans (hk i x).ge) hz, h1 hz'⟩
  have hmono (i : ℕ) (x : X) : W (k (i + 1) x) x ⊆ W (k i x) x :=
    hanti x (((le_max_left _ _).trans (le_max_right _ _)).trans (hk i x).ge)
  have hG (i : ℕ) : G (i + 1) ⊆ G i := fun p ⟨x, h1, h2⟩ ↦ ⟨x, hmono i x h1, hmono i x h2⟩
  have hGanti : Antitone G := antitone_nat_of_succ_le hG
  have hcomp (i : ℕ) (a b c : X) (h1 : (a, b) ∈ G (i + 1)) (h2 : (b, c) ∈ G (i + 1)) :
      (a, c) ∈ G i := by
    obtain ⟨x, ha, hb⟩ := h1
    obtain ⟨y, hb', hc⟩ := h2
    rcases le_total (k (i + 1) x) (k (i + 1) y) with hle | hle
    · exact ⟨x, hmono i x ha, key i x y ⟨b, hb, hb'⟩ hle hc⟩
    · exact ⟨y, key i y x ⟨b, hb', hb⟩ hle ha, hmono i y hc⟩
  have hball (x : X) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) fun i ↦ {y | (x, y) ∈ G i} := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩
    · obtain ⟨n, hn⟩ := hbase x U hU
      refine ⟨m x n, trivial, ?_⟩
      rintro y ⟨z, hx, hy⟩
      have h1 := hanti z (hki (m x n) z)
      exact hn (hm x n z ⟨x, hself _ x, h1 hx⟩ (h1 hy))
    · rintro ⟨i, -, hi⟩
      exact mem_of_superset (hnhds (k i x) x) fun y hy ↦ hi ⟨x, hself _ x, hy⟩
  let F : Filter (X × X) := ⨅ i, 𝓟 (G i)
  have hF : F.HasBasis (fun _ : ℕ ↦ True) G := hasBasis_iInf_principal hGanti.directed_ge
  let C : UniformSpace.Core X := UniformSpace.Core.mkOfBasis
    { sets := range G
      nonempty := range_nonempty G
      inter_sets := by
        rintro _ _ ⟨i, rfl⟩ ⟨j, rfl⟩
        exact ⟨_, ⟨max i j, rfl⟩, subset_inter (hGanti (le_max_left i j))
          (hGanti (le_max_right i j))⟩ }
    (by
      rintro _ ⟨i, rfl⟩ x
      exact ⟨x, hself _ x, hself _ x⟩)
    (by
      rintro _ ⟨i, rfl⟩
      exact ⟨_, ⟨i, rfl⟩, fun p ⟨x, h1, h2⟩ ↦ ⟨x, h2, h1⟩⟩)
    (by
      rintro _ ⟨i, rfl⟩
      refine ⟨_, ⟨i + 1, rfl⟩, ?_⟩
      rintro ⟨a, c⟩ ⟨b, h1, h2⟩
      exact hcomp i a b c h1 h2)
  have hC : C.uniformity.HasBasis (fun _ : ℕ ↦ True) G := by
    refine ⟨fun S ↦ ⟨?_, ?_⟩⟩
    · rintro ⟨_, ⟨i, rfl⟩, h⟩
      exact ⟨i, trivial, h⟩
    · rintro ⟨i, -, h⟩
      exact ⟨_, ⟨i, rfl⟩, h⟩
  let u : UniformSpace X := UniformSpace.ofCoreEq C inferInstance (by
    refine TopologicalSpace.ext_nhds fun x ↦ ?_
    rw [UniformSpace.Core.nhds_toTopologicalSpace]
    exact (hball x).eq_of_same_basis (hC.comap (Prod.mk x)))
  have hu : (𝓤 X).IsCountablyGenerated := hC.isCountablyGenerated
  have : T0Space X := inferInstance
  exact UniformSpace.metrizableSpace

/-! ### Sequences and CF families -/

private theorem countable_traces {P : ℕ → Set (Set X)} (hP : ∀ n, IsCfFamily (P n)) {K : Set X}
    (hK : IsCompact K) : {T | ∃ A ∈ ⋃ n, P n, T = A ∩ K}.Countable := by
  refine (countable_iUnion fun n ↦ ((hP n) K hK).countable).mono ?_
  rintro _ ⟨A, hA, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hA
  exact mem_iUnion.mpr ⟨n, A, hn, rfl⟩

private theorem isClosed_of_seq (hk : IsKSpace X) {P : ℕ → Set (Set X)}
    (hP : ∀ n, IsCfFamily (P n)) (hq : IsQuasiBase (⋃ n, P n)) {F : Set X}
    (hF : IsSeqClosed F) : IsClosed F := by
  refine hk F fun K hK ↦ ?_
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have hbasis : IsTopologicalBasis
      ((fun T ↦ interior ((↑) ⁻¹' T : Set K)) '' {T | ∃ A ∈ ⋃ n, P n, T = A ∩ K}) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨T, -, rfl⟩
      exact isOpen_interior
    · rintro x U hx hU
      obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
      obtain ⟨A, hA, hxA, hAV⟩ := hq x V hV hx
      refine ⟨_, ⟨A ∩ K, ⟨A, hA, rfl⟩, rfl⟩, ?_, ?_⟩
      · refine mem_interior_iff_mem_nhds.mpr ?_
        exact mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds
          (mem_interior_iff_mem_nhds.mp hxA)) fun y hy ↦ And.intro hy y.property
      · exact interior_subset.trans fun y hy ↦ hAV hy.1
  have : SecondCountableTopology K :=
    hbasis.secondCountableTopology ((countable_traces hP hK).image _)
  refine IsSeqClosed.isClosed fun y a hy ha ↦ ?_
  exact hF hy ((continuous_subtypeVal.tendsto a).comp ha)

/-- Almost all terms of a convergent sequence lie in all members of a CF family that are
neighbourhoods of the limit. -/
private theorem eventually_mem {P : Set (Set X)} (hP : IsCfFamily P) {y : ℕ → X} {x : X}
    (hy : Tendsto y atTop (𝓝 x)) : ∀ᶠ i in atTop, ∀ A ∈ P, x ∈ interior A → y i ∈ A := by
  let K : Set X := insert x (range y)
  have hK : IsCompact K := hy.isCompact_insert_range
  have hfin : {T | ∃ A ∈ P, x ∈ interior A ∧ T = A ∩ K}.Finite :=
    (hP K hK).subset fun T ⟨A, hA, _, hT⟩ ↦ ⟨A, hA, hT⟩
  have h : ∀ᶠ i in atTop, ∀ T ∈ {T | ∃ A ∈ P, x ∈ interior A ∧ T = A ∩ K}, y i ∈ T := by
    refine (eventually_all_finite hfin).mpr ?_
    rintro _ ⟨A, -, hx, rfl⟩
    exact (hy.eventually_mem (mem_interior_iff_mem_nhds.mp hx)).mono fun i hi ↦
      And.intro hi (Or.inr (mem_range_self i))
  exact h.mono fun i hi A hA hx ↦ (hi _ ⟨A, hA, hx, rfl⟩).1

/-- The intersection of the members of a family that are neighbourhoods of `x`. -/
private def core (P : Set (Set X)) (x : X) : Set X := {y | ∀ A ∈ P, x ∈ interior A → y ∈ A}

private theorem core_mem_nhds (hk : IsKSpace X) {P : ℕ → Set (Set X)}
    (hP : ∀ n, IsCfFamily (P n)) (hq : IsQuasiBase (⋃ n, P n)) (n : ℕ) (x : X) :
    core (P n) x ∈ 𝓝 x := by
  let C : Set X := {z | ∀ y : ℕ → X, Tendsto y atTop (𝓝 z) → ∀ᶠ i in atTop, y i ∈ core (P n) x}
  have hx : x ∈ C := fun y hy ↦ eventually_mem (hP n) hy
  have hC : C ⊆ core (P n) x := fun z hz ↦
    (hz (fun _ ↦ z) tendsto_const_nhds).exists.choose_spec
  suffices h : IsClosed Cᶜ from mem_of_superset ((isOpen_compl_iff.mpr h).mem_nhds
    (show x ∈ Cᶜᶜ from fun h ↦ h hx)) fun z hz ↦ hC (not_not.mp hz)
  refine isClosed_of_seq hk hP hq fun z z₀ hz hz₀ hz₀C ↦ ?_
  have h1 (i : ℕ) : ∃ y : ℕ → X, Tendsto y atTop (𝓝 (z i)) ∧ ∀ j, y j ∉ core (P n) x := by
    obtain ⟨y, hy, hno⟩ : ∃ y : ℕ → X, Tendsto y atTop (𝓝 (z i)) ∧
        ¬ ∀ᶠ i in atTop, y i ∈ core (P n) x := by
      by_contra! hall
      exact hz i hall
    obtain ⟨φ, hφ, hbad⟩ := extraction_of_frequently_atTop (not_eventually.mp hno)
    exact ⟨y ∘ φ, hy.comp hφ.tendsto_atTop, hbad⟩
  choose y hy hyC using h1
  have h2 (i : ℕ) : ∃ j, ∀ k ∈ Iic i, ∀ A ∈ P k, z i ∈ interior A → y i j ∈ A :=
    ((eventually_all_finite (finite_Iic i)).mpr fun k _ ↦ eventually_mem (hP k) (hy i)).exists
  choose h hh using h2
  have h3 : Tendsto (fun i ↦ y i (h i)) atTop (𝓝 z₀) := by
    refine tendsto_nhds.mpr fun U hU hzU ↦ ?_
    obtain ⟨A, hA, hzA, hAU⟩ := hq z₀ U hU hzU
    obtain ⟨k, hk⟩ := mem_iUnion.mp hA
    filter_upwards [hz₀.eventually_mem (isOpen_interior.mem_nhds hzA), eventually_ge_atTop k]
      with i hi hki
    exact hAU (hh i k hki A hk hi)
  obtain ⟨i, hi⟩ := (hz₀C _ h3).exists
  exact hyC i (h i) hi

/-! ### Metrizability -/

private theorem metrizable [RegularSpace X] [T2Space X] (hk : IsKSpace X) {P : ℕ → Set (Set X)}
    (hP : ∀ n, IsCfFamily (P n)) (hq : IsQuasiBase (⋃ n, P n)) : MetrizableSpace X := by
  let V (n : ℕ) (x : X) : Set X := interior (⋂ j ∈ Iic n, core (P j) x)
  have hVx (n : ℕ) (x : X) : x ∈ V n x := mem_interior_iff_mem_nhds.mpr
    ((biInter_mem (finite_Iic n)).mpr fun j _ ↦ core_mem_nhds hk hP hq j x)
  have hVanti (x : X) : Antitone fun n ↦ V n x := fun m n hmn ↦
    interior_mono (biInter_mono (Iic_subset_Iic.mpr hmn) fun _ _ ↦ Subset.rfl)
  have hVA {n j : ℕ} (hj : j ≤ n) {x : X} {A : Set X} (hA : A ∈ P j) (hx : x ∈ interior A) :
      V n x ⊆ A := fun y hy ↦ mem_iInter₂.mp (interior_subset hy) j hj A hA hx
  have hVtrans (n : ℕ) (x y : X) (hy : y ∈ V n x) : V n y ⊆ V n x := by
    refine interior_mono fun w hw ↦ mem_iInter₂.mpr fun j hj A hA hx ↦ ?_
    exact mem_iInter₂.mp hw j hj A hA (interior_maximal (hVA hj hA hx) isOpen_interior hy)
  have hVbase (x : X) (U : Set X) (hU : IsOpen U) (hx : x ∈ U) :
      ∃ n A, A ∈ P n ∧ x ∈ interior A ∧ A ⊆ U ∧ V n x ⊆ A := by
    obtain ⟨A, hA, hxA, hAU⟩ := hq x U hU hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hA
    exact ⟨n, A, hn, hxA, hAU, hVA le_rfl hn hxA⟩
  have hfc : FirstCountableTopology X := by
    refine ⟨fun x ↦ HasBasis.isCountablyGenerated (p := fun _ : ℕ ↦ True) (s := fun n ↦ V n x) ?_⟩
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦
      mem_of_superset (isOpen_interior.mem_nhds (hVx n x)) hn⟩⟩
    obtain ⟨n, A, -, -, hAU, hVA'⟩ := hVbase x (interior U) isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hU)
    exact ⟨n, trivial, hVA'.trans (hAU.trans interior_subset)⟩
  -- the families are closure-preserving
  have hcp (n : ℕ) (x : X) : x ∉ closure (⋃₀ {A ∈ P n | x ∉ closure A}) := by
    intro hx
    obtain ⟨y, hy, hlim⟩ := mem_closure_iff_seq_limit.mp hx
    choose A hA hyA using hy
    let K : Set X := insert x (range y)
    have hK : IsCompact K := hlim.isCompact_insert_range
    have hfin : (range fun i ↦ A i ∩ K).Finite :=
      (hP n K hK).subset (range_subset_iff.mpr fun i ↦ ⟨A i, (hA i).1, rfl⟩)
    have h1 : ∃ᶠ i in atTop, ∃ T : range fun i ↦ A i ∩ K, A i ∩ K = T :=
      (Eventually.of_forall fun i ↦ (⟨⟨_, i, rfl⟩, rfl⟩ :
        ∃ T : range fun i ↦ A i ∩ K, A i ∩ K = T)).frequently
    have := hfin.to_subtype
    obtain ⟨⟨_, i₀, rfl⟩, h2⟩ := frequently_exists.mp h1
    refine (hA i₀).2 (mem_closure_iff_frequently.mpr (hlim.frequently (h2.mono fun i hi ↦ ?_)))
    have h3 : y i ∈ A i ∩ K := ⟨hyA i, Or.inr (mem_range_self i)⟩
    rw [hi] at h3
    exact h3.1
  let W (n : ℕ) (x : X) : Set X := V n x \ ⋃ j ∈ Iic n, closure (⋃₀ {A ∈ P j | x ∉ closure A})
  have hWV (n : ℕ) (x : X) : W n x ⊆ V n x := sdiff_subset
  have hWself (n : ℕ) (x : X) : x ∈ W n x := by
    refine ⟨hVx n x, fun h ↦ ?_⟩
    obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp h
    exact hcp j x hj
  have hWopen (n : ℕ) (x : X) : IsOpen (W n x) :=
    isOpen_interior.sdiff ((finite_Iic n).isClosed_biUnion fun j _ ↦ isClosed_closure)
  have hWA {n j : ℕ} (hj : j ≤ n) {y z : X} {A : Set X} (hA : A ∈ P j) (hy : y ∉ closure A)
      (hz : z ∈ W n y) : z ∉ A := fun h ↦
    hz.2 (mem_iUnion₂.mpr ⟨j, hj, subset_closure ⟨A, ⟨hA, hy⟩, h⟩⟩)
  have hnear (x : X) (U : Set X) (hU : IsOpen U) (hx : x ∈ U) :
      ∃ n₀, ∀ n, n₀ ≤ n → ∀ y, (W n x ∩ W n y).Nonempty → y ∈ U := by
    obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    obtain ⟨j, A, hA, hxA, hAt, hVA'⟩ := hVbase x (interior t) isOpen_interior
      (mem_interior_iff_mem_nhds.mpr ht)
    refine ⟨j, fun n hn y ⟨z, hz, hz'⟩ ↦ ?_⟩
    have hzA : z ∈ A := hVA' (hVanti x hn (hWV n x hz))
    by_cases hy : y ∈ closure A
    · exact htU (closure_minimal (hAt.trans interior_subset) htc hy)
    · exact absurd hzA (hWA hn hA hy hz')
  refine frink W ?_ hWself (fun n x ↦ (hWopen n x).mem_nhds (hWself n x)) ?_ ?_
  · intro x m n hmn y hy
    refine ⟨hVanti x hmn hy.1, fun h ↦ hy.2 ?_⟩
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨j, le_trans hj hmn, h⟩
  · intro x U hU
    obtain ⟨n, A, -, -, hAU, h⟩ := hVbase x (interior U) isOpen_interior
      (mem_interior_iff_mem_nhds.mpr hU)
    exact ⟨n, (hWV n x).trans (h.trans (hAU.trans interior_subset))⟩
  · intro x n
    obtain ⟨l, A, -, -, hAU, h⟩ := hVbase x (W n x) (hWopen n x) (hWself n x)
    obtain ⟨n₀, hn₀⟩ := hnear x (V l x) isOpen_interior (hVx l x)
    refine ⟨max l n₀, fun y hy ↦ ?_⟩
    have h1 : y ∈ V l x := hn₀ _ (le_max_right _ _) y hy
    exact (hWV _ y).trans ((hVanti y (le_max_left l n₀)).trans
      ((hVtrans l x y h1).trans (h.trans hAU)))

/-- **TBE-OP-3472**: every regular Hausdorff `k`-space with a `σ`-CF quasi-base is metrizable. -/
public theorem op3472 : LinRegularKSpaceSigmaCfQuasiBaseMetrizable := by
  rintro X _ _ _ hk ⟨P, hP, hq⟩
  exact metrizable hk hP hq

end TopologyByExample.OpenProblems.Resolved.CfQuasiBase
