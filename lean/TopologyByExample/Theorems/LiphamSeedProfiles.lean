/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.CompleteMetricBiconnectedProfile
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Seed profile completions for Lipham spaces

Completes the 19-property Lipham-space profiles of `UltrafilterTopology (Filter.hyperfilter ℕ)`
(homogeneous) and `CompactUltrafilterTopology` (not first countable, not homogeneous).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Having no dispersion point is invariant under homeomorphism. -/
theorem Homeomorph.not_hasDispersionPoint_iff {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) :
    ¬ HasDispersionPoint X ↔ ¬ HasDispersionPoint Y :=
  not_congr (Homeomorph.hasDispersionPoint_iff e)

end TopologyByExample

namespace TopologyByExample.LiphamSpaces

/-- Any transposition of two points in the free ultrafilter topology preserves the ultrafilter
and is therefore an autohomeomorphism. Hence the space is homogeneous. -/
theorem freeUltrafilter_homogeneous :
    HomogeneousSpace (UltrafilterTopology (Filter.hyperfilter ℕ)) := by
  classical
  refine ⟨fun x y ↦ ?_⟩
  let e : UltrafilterTopology (Filter.hyperfilter ℕ) ≃
      UltrafilterTopology (Filter.hyperfilter ℕ) := Equiv.swap x y
  have hmem : ∀ s : Set (UltrafilterTopology (Filter.hyperfilter ℕ)),
      s ∈ UltrafilterTopology.filter (Filter.hyperfilter ℕ) →
        e ⁻¹' s ∈ UltrafilterTopology.filter (Filter.hyperfilter ℕ) := by
    intro s hs
    have hcof : ({x, y}ᶜ : Set (UltrafilterTopology (Filter.hyperfilter ℕ))) ∈
        UltrafilterTopology.filter (Filter.hyperfilter ℕ) := by
      have hfin : ({x, y} : Set (UltrafilterTopology (Filter.hyperfilter ℕ))).Finite :=
        (finite_singleton x).union (finite_singleton y)
      exact (UltrafilterTopology.filter (Filter.hyperfilter ℕ)).compl_mem_iff_notMem.mpr
        (UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite hfin)
    refine Filter.mem_of_superset (Filter.inter_mem hs hcof) fun z ⟨hzs, hzc⟩ ↦ ?_
    have hzx : z ≠ x := fun h ↦ hzc (by simp [h])
    have hzy : z ≠ y := fun h ↦ hzc (by simp [h])
    change e z ∈ s
    simpa [e, Equiv.swap_apply_of_ne_of_ne hzx hzy] using hzs
  have hcont : Continuous e := by
    rw [continuous_def]
    rintro s (hs | rfl)
    · exact Or.inl (hmem s hs)
    · exact Or.inr rfl
  refine ⟨{ e with
    continuous_toFun := hcont
    continuous_invFun := by simpa [e, Equiv.symm_swap] using hcont }, Equiv.swap_apply_left x y⟩

/-- The compactified free ultrafilter topology on `ℕ` is not homogeneous: every open neighbourhood
of `∞` has finite complement, whereas `0` admits an open neighbourhood with infinite complement. -/
theorem compactUltrafilter_not_homogeneous :
    ¬ HomogeneousSpace CompactUltrafilterTopology := by
  intro hhom
  obtain ⟨h, h0⟩ := hhom.out CompactUltrafilterTopology.infty (CompactUltrafilterTopology.nat 0)
  -- Split ℕ into even and odd; one of them lies in hyperfilter ℕ, so its complement is infinite.
  let evens : Set ℕ := {n | Even n}
  have hev_inf : evens.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ 2 * k)
      (fun a b hab ↦ by dsimp at hab; omega) (fun k ↦ ⟨k, by omega⟩)
  have hodd_inf : evensᶜ.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ 2 * k + 1)
      (fun a b hab ↦ by dsimp at hab; omega) (fun k ⟨m, hm⟩ ↦ by omega)
  have hA : ∃ A : Set ℕ, A ∈ (hyperfilter ℕ : Filter ℕ) ∧ (A ∪ {0})ᶜ.Infinite := by
    rcases (hyperfilter ℕ).mem_or_compl_mem evens with hmem | hmem
    · refine ⟨evens, hmem, hodd_inf.sdiff (finite_singleton 0) |>.mono fun n hn h ↦ ?_⟩
      rcases h with he | rfl
      · exact hn.1 he
      · exact hn.2 rfl
    · refine ⟨evensᶜ, hmem, hev_inf.sdiff (finite_singleton 0) |>.mono fun n hn h ↦ ?_⟩
      rcases h with ho | rfl
      · exact ho hn.1
      · exact hn.2 rfl
  obtain ⟨A, hA_mem, hA_compl_inf⟩ := hA
  let U : Set CompactUltrafilterTopology := CompactUltrafilterTopology.nat '' (A ∪ {0})
  have hU_open : IsOpen U := by
    right
    refine ⟨Filter.mem_of_superset hA_mem fun n hn ↦ ⟨n, Or.inl hn, rfl⟩, fun hinf ↦ ?_⟩
    obtain ⟨n, _, hn⟩ := hinf
    exact (CompactUltrafilterTopology.nat_ne_infty n hn).elim
  have h0U : CompactUltrafilterTopology.nat 0 ∈ U := ⟨0, Or.inr rfl, rfl⟩
  have hpre_open : IsOpen (h ⁻¹' U) := hU_open.preimage h.continuous
  have hinf_pre : CompactUltrafilterTopology.infty ∈ h ⁻¹' U := by
    change h CompactUltrafilterTopology.infty ∈ U
    rw [h0]
    exact h0U
  rcases hpre_open with hemp | ⟨_, hfin_nat⟩
  · exact (Set.eq_empty_iff_forall_notMem.mp hemp _ hinf_pre).elim
  · have hfin_pre : (h ⁻¹' U)ᶜ.Finite := by
      have hsub : (h ⁻¹' U)ᶜ ⊆
          CompactUltrafilterTopology.nat ''
            {n | CompactUltrafilterTopology.nat n ∉ h ⁻¹' U} := by
        intro x hx
        rcases x with ⟨_ | n⟩
        · exact (hx hinf_pre).elim
        · exact ⟨n, hx, rfl⟩
      exact ((hfin_nat hinf_pre).image CompactUltrafilterTopology.nat).subset hsub
    have hfin_U : Uᶜ.Finite := by
      have heq : Uᶜ = h '' (h ⁻¹' U)ᶜ := by
        ext z
        constructor
        · intro hz
          exact ⟨h.symm z, by simpa using hz, h.apply_symm_apply z⟩
        · rintro ⟨w, hw, rfl⟩
          exact hw
      rw [heq]
      exact hfin_pre.image h
    have hnat_inf : (CompactUltrafilterTopology.nat '' (A ∪ {0})ᶜ).Infinite :=
      hA_compl_inf.image CompactUltrafilterTopology.nat_injective.injOn
    have hsub2 : CompactUltrafilterTopology.nat '' (A ∪ {0})ᶜ ⊆ Uᶜ := by
      rintro _ ⟨n, hn, rfl⟩ ⟨m, hm, hnm⟩
      exact hn (CompactUltrafilterTopology.nat_injective hnm ▸ hm)
    exact hnat_inf (hfin_U.subset hsub2)

/-- The free ultrafilter topology on `ℕ` does not have a countably generated neighbourhood filter
at `0`. -/
private theorem freeUltrafilter_not_nhds_countablyGenerated :
    ¬ (𝓝 ((UltrafilterTopology.equivNat (Filter.hyperfilter ℕ)).symm 0)).IsCountablyGenerated := by
  intro hcg
  let e := UltrafilterTopology.equivNat (Filter.hyperfilter ℕ)
  obtain ⟨u, hu_basis, hu_anti⟩ := Filter.exists_antitone_basis (𝓝 (e.symm 0))
  have hex : ∀ k : ℕ, ∃ m : ℕ, k < m ∧ e.symm m ∈ u k := by
    intro k
    have huk : u k ∈ UltrafilterTopology.filter (Filter.hyperfilter ℕ) := by
      obtain ⟨V, hVu, hVopen, h0V⟩ := mem_nhds_iff.mp (hu_basis.mem_of_mem trivial)
      exact Filter.mem_of_superset (UltrafilterTopology.mem_filter_of_isOpen hVopen ⟨_, h0V⟩) hVu
    have hfin : (e.symm '' Set.Iic k).Finite := (Set.finite_Iic k).image e.symm
    have hne : (u k \ e.symm '' Set.Iic k).Nonempty := by
      by_contra hempty
      rw [Set.not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hempty
      exact UltrafilterTopology.notMem_filter_of_finite hyperfilter_le_cofinite
        (hfin.subset hempty) huk
    obtain ⟨x, hxu, hxnot⟩ := hne
    refine ⟨e x, ?_, by simpa using hxu⟩
    by_contra hle
    exact hxnot ⟨e x, Nat.le_of_not_lt hle, by simp⟩
  choose seq hseq_gt hseq_mem using hex
  have hrange_inf : (Set.range seq).Infinite := by
    apply Set.infinite_of_not_bddAbove
    rintro ⟨B, hB⟩
    have h1 := hB ⟨B, rfl⟩
    exact not_lt_of_ge h1 (hseq_gt B)
  have htend : Tendsto (fun k ↦ e.symm (seq k)) atTop (𝓝 (e.symm 0)) := by
    rw [hu_basis.tendsto_right_iff]
    intro k _
    filter_upwards [Filter.eventually_ge_atTop k] with j hj
    exact hu_anti hj (hseq_mem j)
  have hcomp : IsCompact (insert (e.symm 0) (Set.range (fun k ↦ e.symm (seq k)))) :=
    htend.isCompact_insert_range
  have hfin : (insert (e.symm 0) (Set.range (fun k ↦ e.symm (seq k)))).Finite :=
    UltrafilterTopology.anticompactSpace_hyperfilter.finite_of_isCompact _ hcomp
  have hfin_range : (Set.range seq).Finite := by
    have hsub : Set.range seq ⊆ e '' insert (e.symm 0) (Set.range (fun k ↦ e.symm (seq k))) := by
      rintro _ ⟨k, rfl⟩
      exact ⟨e.symm (seq k), Or.inr ⟨k, rfl⟩, by simp⟩
    exact (hfin.image e).subset hsub
  exact hrange_inf hfin_range

/-- The compactified free ultrafilter topology on `ℕ` is not first countable: the open subspace
`ℕ` is homeomorphic to the free ultrafilter topology, which is not first countable. -/
theorem compactUltrafilter_not_firstCountable :
    ¬ FirstCountableTopology CompactUltrafilterTopology := by
  intro hfc
  let f : UltrafilterTopology (Filter.hyperfilter ℕ) → CompactUltrafilterTopology :=
    fun n ↦ CompactUltrafilterTopology.nat ((UltrafilterTopology.equivNat _) n)
  have hf_ind : Topology.IsInducing f := by
    rw [Topology.isInducing_iff]
    ext s
    constructor
    · rintro (hs | rfl)
      · refine ⟨CompactUltrafilterTopology.nat '' ((UltrafilterTopology.equivNat _) '' s), ?_, ?_⟩
        · right
          refine ⟨Filter.mem_of_superset (UltrafilterTopology.mem_filter.mp hs) fun n hn ↦
            ⟨n, ⟨(UltrafilterTopology.equivNat _).symm n, hn, by simp⟩, rfl⟩, fun hinf ↦ ?_⟩
          obtain ⟨n, _, hn⟩ := hinf
          exact (CompactUltrafilterTopology.nat_ne_infty n hn).elim
        · ext x
          simp only [mem_preimage, f]
          constructor
          · rintro ⟨n, ⟨y, hy, rfl⟩, hEq⟩
            have hyx := CompactUltrafilterTopology.nat_injective hEq
            exact ((UltrafilterTopology.equivNat _).injective hyx) ▸ hy
          · intro hx
            exact ⟨_, ⟨x, hx, rfl⟩, rfl⟩
      · exact ⟨∅, isOpen_empty, rfl⟩
    · rintro ⟨U, hU, rfl⟩
      rcases hU with rfl | ⟨hU_mem, _⟩
      · exact Or.inr rfl
      · exact Or.inl (UltrafilterTopology.mem_filter.mpr hU_mem)
  have : FirstCountableTopology (UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    hf_ind.firstCountableTopology
  exact freeUltrafilter_not_nhds_countablyGenerated
    (FirstCountableTopology.nhds_generated_countable _)

open T1NonLocallyConnectedBiconnected in
/-- The `nat` inclusion of the free ultrafilter topology into `UltrafilterDoubledRationals` is
inducing. -/
private theorem isInducing_ultrafilterDoubledRationals_nat :
    Topology.IsInducing
      (fun x : UltrafilterTopology (Filter.hyperfilter ℕ) ↦
        (UltrafilterDoubleSpace.nat ((UltrafilterTopology.equivNat _) x) :
          UltrafilterDoubledRationals)) := by
  rw [Topology.isInducing_iff]
  ext s
  constructor
  · rintro (hs | rfl)
    · refine ⟨UltrafilterDoubleSpace.nat '' ((UltrafilterTopology.equivNat _) '' s), ?_, ?_⟩
      · refine ⟨Or.inl ?_, ?_, fun q hq ↦ ?_⟩
        · have heq : UltrafilterDoubleSpace.nat ⁻¹'
              (UltrafilterDoubleSpace.nat '' ((UltrafilterTopology.equivNat _) '' s) :
                Set UltrafilterDoubledRationals) = (UltrafilterTopology.equivNat _) '' s := by
            ext n
            simp
          rw [heq]
          exact Filter.mem_of_superset (UltrafilterTopology.mem_filter.mp hs) fun n hn ↦
            ⟨(UltrafilterTopology.equivNat _).symm n, hn, by simp⟩
        · have heq : UltrafilterDoubleSpace.base ⁻¹'
              (UltrafilterDoubleSpace.nat '' ((UltrafilterTopology.equivNat _) '' s) :
                Set UltrafilterDoubledRationals) = ∅ := by
            ext q
            simp
          rw [heq]
          exact isOpen_empty
        · simp at hq
      · ext x
        simp only [mem_preimage]
        constructor
        · rintro ⟨n, ⟨y, hy, rfl⟩, hEq⟩
          have hyx : y = x := (UltrafilterTopology.equivNat _).injective (by cases hEq; rfl)
          exact hyx ▸ hy
        · intro hx
          exact ⟨_, ⟨x, hx, rfl⟩, rfl⟩
    · exact ⟨∅, isOpen_empty, rfl⟩
  · rintro ⟨U, hU, rfl⟩
    rcases hU.1 with hmem | hemp
    · exact Or.inl (UltrafilterTopology.mem_filter.mpr hmem)
    · exact Or.inr (by
        ext x
        change UltrafilterDoubleSpace.nat ((UltrafilterTopology.equivNat _) x) ∈ U ↔ False
        have : (UltrafilterTopology.equivNat _) x ∈
            (UltrafilterDoubleSpace.nat (U := ℚ)) ⁻¹' U ↔ False := by
          rw [hemp]
          simp
        exact this)

open T1NonLocallyConnectedBiconnected in
/-- The ultrafilter-attached doubled rationals is not first countable: the open subspace `ℕ`
carries the free ultrafilter topology. -/
theorem ultrafilterDoubledRationals_not_firstCountable :
    ¬ FirstCountableTopology UltrafilterDoubledRationals := by
  intro hfc
  have : FirstCountableTopology (UltrafilterTopology (Filter.hyperfilter ℕ)) :=
    isInducing_ultrafilterDoubledRationals_nat.firstCountableTopology
  exact freeUltrafilter_not_nhds_countablyGenerated
    (FirstCountableTopology.nhds_generated_countable _)

open T1NonLocallyConnectedBiconnected in
/-- The ultrafilter-attached doubled rationals is not homogeneous: `base 0` has a countably
generated neighbourhood filter (via the open copy of `ℚ`), whereas `nat 0` does not. -/
theorem ultrafilterDoubledRationals_not_homogeneous :
    ¬ HomogeneousSpace UltrafilterDoubledRationals := by
  intro hhom
  obtain ⟨h, h0⟩ := hhom.out
    (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubledRationals)
    (UltrafilterDoubleSpace.base 0 : UltrafilterDoubledRationals)
  have hbase_emb : Topology.IsOpenEmbedding (UltrafilterDoubleSpace.base (U := ℚ)) := by
    refine Topology.IsOpenEmbedding.of_continuous_injective_isOpenMap ?_
      (fun _ _ h ↦ by cases h; rfl) ?_
    · rw [continuous_def]
      exact fun O hO ↦ hO.2.1
    · intro W hW
      refine ⟨Or.inr (by ext n; simp), ?_, fun q hq ↦ by simp at hq⟩
      have : UltrafilterDoubleSpace.base ⁻¹' (UltrafilterDoubleSpace.base '' W) = W := by
        ext q; simp
      rw [this]
      exact hW
  have :
      (𝓝 (UltrafilterDoubleSpace.base 0 : UltrafilterDoubledRationals)).IsCountablyGenerated := by
    rw [← hbase_emb.map_nhds_eq 0]
    infer_instance
  have : (𝓝 (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubledRationals)).IsCountablyGenerated := by
    have hmap : Filter.map h.symm
        (𝓝 (UltrafilterDoubleSpace.base 0 : UltrafilterDoubledRationals)) =
        𝓝 (UltrafilterDoubleSpace.nat 0 : UltrafilterDoubledRationals) := by
      rw [← h0, h.symm.map_nhds_eq, h.symm_apply_apply]
    rw [← hmap]
    infer_instance
  have hcg_uf :
      (𝓝 ((UltrafilterTopology.equivNat (Filter.hyperfilter ℕ)).symm 0)).IsCountablyGenerated := by
    rw [isInducing_ultrafilterDoubledRationals_nat.nhds_eq_comap]
    simp only [Equiv.apply_symm_apply]
    infer_instance
  exact freeUltrafilter_not_nhds_countablyGenerated hcg_uf

/-- Under CH, the complete metric dispersion-free biconnected space is not homogeneous: non-core
points in a piece admit separable open neighbourhoods (inside the Polish seed), whereas any
obstructing core point meets uncountably many disjoint open piece bulks in every neighbourhood. -/
theorem completeMetricBiconnected_not_homogeneous
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ HomogeneousSpace (CompleteMetricBiconnected.Space hCH) := by
  classical
  intro hhom
  open Conj5Complete MetricAmalgam Conj5ThinSeed in
  -- Pick a non-constant colouring χ of Core to obtain an obstructing parametrization Q.
  have hinfCore : Infinite (Conj5Complete.Core) := inferInstance
  obtain ⟨k₀, k₁, hk01⟩ := exists_pair_ne Conj5Complete.Core
  let χ : Conj5Complete.Core → Bool := fun k ↦ decide (k = k₀)
  have hχ : ∃ k ∉ (∅ : Set Conj5Complete.Core), ∃ l ∉ (∅ : Set Conj5Complete.Core), χ k ≠ χ l :=
    ⟨k₀, id, k₁, id, by simp [χ, Ne.symm hk01]⟩
  obtain ⟨Q, hQ⟩ :=
    exists_obstructing_piece hCH actualStripData (∅ : Set Conj5Complete.Core) finite_empty χ hχ
  -- At least one core port k of piece (Q, 0) lies in the closure of the non-port bulk of (Q, 0).
  let i₀ : Conj5Complete.Copies hCH := (Q, (0 : ℝ))
  have hlim : ∃ k : Conj5Complete.Core,
      ∀ ε : ℝ, 0 < ε → ∃ x : Conj5Complete.Piece hCH i₀,
        x ∉ Set.range (Conj5Complete.port hCH i₀) ∧
          dist x (Conj5Complete.port hCH i₀ k) < ε := by
    by_contra! hall
    -- If every port of i₀ had a ball disjoint from non-ports, each port would be isolated in Piece.
    let f : ↥((Conj5Complete.port hCH i₀ '' (∅ : Set Conj5Complete.Core))ᶜ) → Bool :=
      fun x ↦ if h : ∃ k, Conj5Complete.port hCH i₀ k = x.val then χ h.choose else false
    have hf_cont : Continuous f := by
      rw [continuous_iff_continuousAt]
      intro x
      by_cases hx : ∃ k, Conj5Complete.port hCH i₀ k = x.val
      · obtain ⟨k, hk⟩ := hx
        obtain ⟨ε, hε, hball⟩ := hall k
        have hmin : 0 < min ε 1 := lt_min hε zero_lt_one
        have hev : ∀ᶠ y in 𝓝 x, y = x := by
          have hball_open :
              IsOpen ((Subtype.val : ↥((Conj5Complete.port hCH i₀ '' (∅ : Set Conj5Complete.Core))ᶜ)
                → Conj5Complete.Piece hCH i₀) ⁻¹' Metric.ball x.val (min ε 1)) :=
            Metric.isOpen_ball.preimage continuous_subtypeVal
          filter_upwards [hball_open.mem_nhds (Metric.mem_ball_self hmin)] with y hy
          have hy_lt : dist y.val (Conj5Complete.port hCH i₀ k) < ε := by
            rw [hk]
            exact lt_of_lt_of_le (Metric.mem_ball.mp hy) (min_le_left _ _)
          have hy_mem : y.val ∈ Set.range (Conj5Complete.port hCH i₀) := by
            by_contra hnot
            exact not_lt_of_ge (hball y.val hnot) hy_lt
          obtain ⟨l, hl⟩ := hy_mem
          have hkl : l = k := by
            by_contra hne
            have hd1 : dist (Conj5Complete.port hCH i₀ l) (Conj5Complete.port hCH i₀ k) = 1 := by
              rw [(Conj5Complete.isometry_port hCH i₀).dist_eq]
              change (if l = k then (0 : ℝ) else 1) = 1
              simp [hne]
            have hd_lt1 : dist y.val (Conj5Complete.port hCH i₀ k) < 1 := by
              rw [hk]
              exact lt_of_lt_of_le (Metric.mem_ball.mp hy) (min_le_right _ _)
            rw [← hl, hd1] at hd_lt1
            exact lt_irrefl _ hd_lt1
          exact Subtype.ext (hl.symm.trans (hkl ▸ hk))
        exact (continuousAt_const (y := f x)).congr (hev.mono fun y hy ↦ by simp [hy])
      · -- x is outside range (port hCH i₀), which is closed (isometric image of complete Core).
        have hclosed : IsClosed (Set.range (Conj5Complete.port hCH i₀)) :=
          (Conj5Complete.isometry_port hCH i₀).isClosedEmbedding.isClosed_range
        have hopen : IsOpen
            ((Subtype.val : ↥((Conj5Complete.port hCH i₀ '' (∅ : Set Conj5Complete.Core))ᶜ) →
              Conj5Complete.Piece hCH i₀) ⁻¹'
            (Set.range (Conj5Complete.port hCH i₀))ᶜ) :=
          hclosed.isOpen_compl.preimage continuous_subtypeVal
        have hev : ∀ᶠ y in 𝓝 x, f y = false := by
          filter_upwards [hopen.mem_nhds hx] with y hy
          exact dite_eq_right fun h ↦ hy h
        exact continuousAt_const.congr (hev.mono fun y hy ↦ hy.symm)
    have hf_agree : ∀ k : ↥((∅ : Set Conj5Complete.Core)ᶜ),
        f (MetricAmalgam.puncturedPort (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH)
          i₀ ∅ k) = χ k := by
      intro k
      have hex : ∃ l, Conj5Complete.port hCH i₀ l = Conj5Complete.port hCH i₀ k.val := ⟨k.val, rfl⟩
      change (if h : ∃ l, Conj5Complete.port hCH i₀ l = Conj5Complete.port hCH i₀ k.val then
        χ h.choose else false) = χ k.val
      rw [dite_eq_left hex]
      exact congrArg χ ((Conj5Complete.isometry_port hCH i₀).injective hex.choose_spec)
    exact hQ f hf_cont hf_agree
  obtain ⟨k, hk_lim⟩ := hlim
  -- Pick a non-port point x₀ in the Polish seed of piece i₀.
  obtain ⟨y₀, hy₀⟩ := actualStripData.exists_nonport
  let x₀ : Conj5Complete.Piece hCH i₀ := Conj5CompletePieces.inclusion Q y₀
  have hx₀ : x₀ ∉ Set.range (Conj5Complete.port hCH i₀) :=
    Conj5CompletePieces.inclusion_notMem_range_port Q hy₀
  let c : CompleteMetricBiconnected.Space hCH :=
    MetricAmalgam.core (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) k
  let z₀ : CompleteMetricBiconnected.Space hCH :=
    MetricAmalgam.ofPiece (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) i₀ x₀
  -- Homogeneity gives an autohomeomorphism sending c to z₀.
  obtain ⟨h, hc⟩ := hhom.out c z₀
  -- The open neighbourhood V = bulk i₀ ∩ ofPiece i₀ '' range UnitSum.inl of z₀ is separable!
  let V₀ : Set (Conj5Complete.Piece hCH i₀) :=
    Set.range (UnitSum.inl : Conj5CompletePieces.Normalized Q → Conj5Complete.Piece hCH i₀) \
      Set.range (Conj5Complete.port hCH i₀)
  let V : Set (CompleteMetricBiconnected.Space hCH) :=
    MetricAmalgam.ofPiece (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) i₀ '' V₀
  have hV_open : IsOpen V := by
    have hbulk_open : IsOpen (Set.range (MetricAmalgam.ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) i₀) \
        Set.range (MetricAmalgam.core (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH))) :=
      MetricAmalgam.isOpen_bulk (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) i₀
    rw [Metric.isOpen_iff]
    rintro _ ⟨x, ⟨⟨u, rfl⟩, hxnot⟩, rfl⟩
    have hmem_bulk : MetricAmalgam.ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) i₀ (UnitSum.inl u) ∈
        Set.range (MetricAmalgam.ofPiece (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH) i₀) \
        Set.range (MetricAmalgam.core (Conj5Complete.port hCH)
          (Conj5Complete.isometry_port hCH)) := by
      refine ⟨⟨_, rfl⟩, ?_⟩
      rintro ⟨l, hl⟩
      rw [MetricAmalgam.core_eq_ofPiece _ _ i₀ l] at hl
      exact hxnot ⟨l, (MetricAmalgam.isometry_ofPiece _ _ i₀).injective hl⟩
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hbulk_open _ hmem_bulk
    refine ⟨min r 1, lt_min hr zero_lt_one, fun w hw ↦ ?_⟩
    have hw_bulk := hball (lt_of_lt_of_le (Metric.mem_ball.mp hw) (min_le_left _ _))
    obtain ⟨⟨x', rfl⟩, hx'nc⟩ := hw_bulk
    have hd1 : dist x' (UnitSum.inl u) < 1 := by
      have := lt_of_lt_of_le (Metric.mem_ball.mp hw) (min_le_right _ _)
      rwa [(MetricAmalgam.isometry_ofPiece _ _ i₀).dist_eq] at this
    rcases x' with ⟨v | d⟩
    · refine ⟨UnitSum.inl v, ⟨⟨v, rfl⟩, ?_⟩, rfl⟩
      rintro ⟨l, hl⟩
      exact hx'nc ⟨l, by rw [MetricAmalgam.core_eq_ofPiece _ _ i₀ l, hl]; rfl⟩
    · have hd_eq :
          dist ({ val := Sum.inr d } : Conj5Complete.Piece hCH i₀) (UnitSum.inl u) = 1 := by
        rw [dist_comm]
        exact UnitSum.dist_inl_inr (X := Conj5CompletePieces.Normalized Q) u d
      rw [hd_eq] at hd1
      exact (lt_irrefl _ hd1).elim
  have hz₀V : z₀ ∈ V :=
    ⟨x₀, ⟨⟨(Conj5CompletePieces.normalizedHomeomorph Q).symm y₀, rfl⟩, hx₀⟩, rfl⟩
  -- V embeds isometrically into `Normalized Q`, which is second countable (Polish).
  have hV_sep : SeparableSpace V := by
    have hpol : PolishSpace actualStripData.Space := inferInstance
    have hnorm_sc : SecondCountableTopology (Conj5CompletePieces.Normalized Q) :=
      (Conj5CompletePieces.normalizedHomeomorph Q).isInducing.secondCountableTopology
    let g : Conj5CompletePieces.Normalized Q → CompleteMetricBiconnected.Space hCH :=
      fun u ↦ MetricAmalgam.ofPiece (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH)
        i₀ (UnitSum.inl u)
    have hg_iso : Isometry g :=
      (MetricAmalgam.isometry_ofPiece _ _ i₀).comp
        (UnitSum.isometry_inl (fun _ _ ↦ BoundedMetric.dist_le_one _ _))
    have hsub : ∀ w : V, ∃ u : Conj5CompletePieces.Normalized Q, g u = w.val := by
      rintro ⟨_, _, ⟨⟨u, rfl⟩, _⟩, rfl⟩
      exact ⟨u, rfl⟩
    let emb : V → Conj5CompletePieces.Normalized Q := fun w ↦ (hsub w).choose
    have hemb_iso : Isometry emb := by
      rw [isometry_iff_dist_eq]
      intro a b
      rw [← hg_iso.dist_eq, (hsub a).choose_spec, (hsub b).choose_spec]
      rfl
    have : SecondCountableTopology V :=
      @Topology.IsInducing.secondCountableTopology _ _ _ _ _ hnorm_sc
        hemb_iso.isUniformInducing.isInducing
    infer_instance
  -- Pull back V along h to get a separable open neighbourhood U = h ⁻¹' V of c.
  let U : Set (CompleteMetricBiconnected.Space hCH) := h ⁻¹' V
  have hU_open : IsOpen U := hV_open.preimage h.continuous
  have hcU : c ∈ U := by change h c ∈ V; rw [hc]; exact hz₀V
  have : SeparableSpace U := by
    let eU : U ≃ₜ V :=
      { toFun := fun w ↦ ⟨h w.val, w.property⟩
        invFun := fun w ↦ ⟨h.symm w.val, by change h (h.symm w.val) ∈ V; simp [w.property]⟩
        left_inv := fun w ↦ Subtype.ext (h.symm_apply_apply w.val)
        right_inv := fun w ↦ Subtype.ext (h.apply_symm_apply w.val)
        continuous_toFun := (h.continuous.comp continuous_subtypeVal).subtype_mk fun w ↦ w.property
        continuous_invFun := (h.symm.continuous.comp continuous_subtypeVal).subtype_mk fun w ↦ by
          change h (h.symm w.val) ∈ V
          simp [w.property] }
    exact eU.symm.surjective.denseRange.separableSpace eU.symm.continuous
  -- Yet U contains an open ball B(c, ε) that meets bulk (Q, r) for every r : ℝ!
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU_open c hcU
  obtain ⟨x_near, hx_near_not, hx_near_dist⟩ := hk_lim ε hε
  let W (r : ℝ) : Set U :=
    (Subtype.val : U → CompleteMetricBiconnected.Space hCH) ⁻¹'
      (Set.range (MetricAmalgam.ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) (Q, r)) \
      Set.range (MetricAmalgam.core (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH)))
  have hW_open : ∀ r : ℝ, IsOpen (W r) := fun r ↦
    (MetricAmalgam.isOpen_bulk (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH)
      (Q, r)).preimage continuous_subtypeVal
  have hW_ne : ∀ r : ℝ, (W r).Nonempty := by
    intro r
    let w : CompleteMetricBiconnected.Space hCH :=
      MetricAmalgam.ofPiece (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) (Q, r) x_near
    have hw_in_ball : w ∈ Metric.ball c ε := by
      rw [Metric.mem_ball]
      change dist (MetricAmalgam.ofPiece (Conj5Complete.port hCH)
        (Conj5Complete.isometry_port hCH) (Q, r) x_near)
        (MetricAmalgam.core (Conj5Complete.port hCH) (Conj5Complete.isometry_port hCH) k) < ε
      rw [MetricAmalgam.core_eq_ofPiece _ _ (Q, r) k,
        (MetricAmalgam.isometry_ofPiece _ _ (Q, r)).dist_eq]
      exact hx_near_dist
    refine ⟨⟨w, hball hw_in_ball⟩, ⟨⟨x_near, rfl⟩, ?_⟩⟩
    rintro ⟨l, hl⟩
    rw [MetricAmalgam.core_eq_ofPiece _ _ (Q, r) l] at hl
    exact hx_near_not ⟨l, (MetricAmalgam.isometry_ofPiece _ _ (Q, r)).injective hl⟩
  have hW_disj : Pairwise (fun r₁ r₂ : ℝ ↦ Disjoint (W r₁) (W r₂)) := by
    intro r₁ r₂ hne
    have hcop : ((Q, r₁) : Conj5Complete.Copies hCH) ≠ (Q, r₂) := fun h ↦ hne (congrArg Prod.snd h)
    exact (MetricAmalgam.pairwise_disjoint_bulk (Conj5Complete.port hCH)
      (Conj5Complete.isometry_port hCH) hcop).preimage Subtype.val
  have hR_cnt : Countable ℝ := hW_disj.countable_of_isOpen_disjoint hW_open hW_ne
  exact not_countable hR_cnt

end TopologyByExample.LiphamSpaces
