/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import TopologyByExample.OpenProblems.Resolved.ContinuumSizes
import all TopologyByExample.OpenProblems.Resolved.Hyperspaces
import TopologyByExample.Theorems.Consolidated.TbeOp0932
import Mathlib.Tactic

/-!
# Whitney levels

A size on the hyperspace of a compact space is a continuous function which is strictly increasing
for inclusion. We show the classical fact that the subcontinua of a given size in a continuum form
a connected set (`isConnected_level`), and that the union of a closed connected set of subcontinua
is a continuum (`isConnected_sUnion`). A continuum with a proper subcontinuum which has interior
points is decomposable (`isDecomposableContinuum`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.WhitneyLevels

open OpenProblems OpenProblems.Resolved ContinuumSizes

variable {X : Type*} [TopologicalSpace X]

/-- A size which is zero at the points. -/
theorem exists_whitney (X : Type*) [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace.MetrizableSpace X] [Nonempty X] : ∃ w : VietorisHyperspace X → ℝ,
      Continuous w ∧ (∀ K, 0 ≤ w K) ∧ (∀ (x : X) K, K.val = {x} → w K = 0) ∧
        ∀ K L, K.val ⊂ L.val → w K < w L := by
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨w, h1, h2, h3, h4⟩ := Solutions.TbeOp0932.exists_whitney_size X
  let c (K : VietorisHyperspace X) : TopologicalSpace.NonemptyCompacts X :=
    ⟨Hyperspaces.toCompacts K, K.property.2⟩
  have hc : Continuous c :=
    TopologicalSpace.NonemptyCompacts.isEmbedding_toCompacts.continuous_iff.mpr
      Hyperspaces.isClosedEmbedding_toCompacts.continuous
  refine ⟨fun K ↦ w (c K), h1.comp hc, fun K ↦ h3 _,
    fun x K hK ↦ ?_, fun K L hKL ↦ h4 (SetLike.coe_ssubset_coe.mp hKL)⟩
  rw [← h2 x]
  exact congrArg w (SetLike.coe_injective hK)

/-- The points as subcontinua. -/
@[expose] def pt [T1Space X] (x : X) : SubcontinuumHyperspace X :=
  ⟨⟨{x}, isClosed_singleton, singleton_nonempty x⟩, isConnected_singleton⟩

variable [CompactSpace X] [T2Space X]

/-- The inclusion relation is closed. -/
theorem isClosed_le : IsClosed {q : SubcontinuumHyperspace X × SubcontinuumHyperspace X |
    q.1.val.val ⊆ q.2.val.val} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨K, L⟩ h
  obtain ⟨x, hx, hxL⟩ := not_subset.mp h
  obtain ⟨U, V, hU, hV, hxU, hLV, hUV⟩ := SeparatedNhds.of_isCompact_isCompact
    (isCompact_singleton (x := x)) L.val.property.1.isCompact (disjoint_singleton_left.2 hxL)
  have h1 : ∀ᶠ M : SubcontinuumHyperspace X in 𝓝 K, (M.val.val ∩ U).Nonempty :=
    ((Hyperspaces.isOpen_meets hU).preimage continuous_subtypeVal).mem_nhds ⟨x, hx, hxU rfl⟩
  have h2 : ∀ᶠ M : SubcontinuumHyperspace X in 𝓝 L, M.val.val ⊆ V :=
    ((Hyperspaces.isOpen_subset hV).preimage continuous_subtypeVal).mem_nhds hLV
  filter_upwards [h1.prod_nhds h2] with q hq hq'
  obtain ⟨z, hz, hzU⟩ := hq.1
  exact disjoint_left.mp hUV hzU (hq.2 (hq' hz))

/-- The union of a closed set of subcontinua is closed. -/
theorem isClosed_sUnion {𝒞 : Set (SubcontinuumHyperspace X)} (h : IsClosed 𝒞) :
    IsClosed {x | ∃ K ∈ 𝒞, x ∈ K.val.val} := by
  have h1 : IsClosed {q : SubcontinuumHyperspace X × X | q.1 ∈ 𝒞 ∧ q.2 ∈ q.1.val.val} :=
    (h.preimage continuous_fst).inter (Hyperspaces.isClosed_mem.preimage
      (continuous_snd.prodMk (continuous_subtypeVal.comp continuous_fst)))
  convert! (h1.isCompact.image continuous_snd).isClosed using 1
  ext x
  exact ⟨fun ⟨K, hK, hx⟩ ↦ ⟨(K, x), ⟨hK, hx⟩, rfl⟩, fun ⟨q, hq, hqx⟩ ↦ ⟨q.1, hq.1, hqx ▸ hq.2⟩⟩

/-- The union of a closed connected set of subcontinua is connected. -/
theorem isConnected_sUnion {𝒞 : Set (SubcontinuumHyperspace X)} (h : IsClosed 𝒞)
    (hc : IsConnected 𝒞) : IsConnected {x | ∃ K ∈ 𝒞, x ∈ K.val.val} := by
  obtain ⟨K₀, hK₀⟩ := hc.nonempty
  obtain ⟨x₀, hx₀⟩ := K₀.val.property.2
  refine ⟨⟨x₀, K₀, hK₀, hx₀⟩, ?_⟩
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_sUnion h)]
  intro u v hu hv huv hd
  have hcl {u : Set X} (hu : IsClosed u) :
      IsClosed {K : SubcontinuumHyperspace X | K.val.val ⊆ u} :=
    (Hyperspaces.isClosed_subset hu).preimage continuous_subtypeVal
  have h1 : 𝒞 ⊆ {K | K.val.val ⊆ u} ∪ {K | K.val.val ⊆ v} := fun K hK ↦
    (isPreconnected_iff_subset_of_fully_disjoint_closed K.val.property.1).mp
      K.property.isPreconnected u v hu hv (fun x hx ↦ huv ⟨K, hK, hx⟩) hd
  have h2 : Disjoint {K : SubcontinuumHyperspace X | K.val.val ⊆ u} {K | K.val.val ⊆ v} := by
    refine disjoint_left.mpr fun K hK hK' ↦ ?_
    obtain ⟨x, hx⟩ := K.val.property.2
    exact disjoint_left.mp hd (hK hx) (hK' hx)
  refine ((isPreconnected_iff_subset_of_fully_disjoint_closed h).mp hc.isPreconnected _ _
    (hcl hu) (hcl hv) h1 h2).imp ?_ ?_ <;>
  · rintro h3 x ⟨K, hK, hx⟩
    exact h3 hK hx

variable {w : VietorisHyperspace X → ℝ}

/-- Between two nested subcontinua there are subcontinua of all sizes between their sizes. -/
theorem exists_level (hw : Continuous w) {K D : SubcontinuumHyperspace X}
    (h : K.val.val ⊆ D.val.val) {s : ℝ} (h1 : w K.val ≤ s) (h2 : s ≤ w D.val) :
    ∃ M : SubcontinuumHyperspace X, K.val.val ⊆ M.val.val ∧ M.val.val ⊆ D.val.val ∧
      w M.val = s := by
  obtain ⟨M, ⟨hM1, hM2⟩, hM⟩ := (Hyperspaces.isConnected_between h).isPreconnected
    |>.intermediate_value (a := K) (b := D) ⟨subset_rfl, h⟩ ⟨h, subset_rfl⟩
    (hw.comp continuous_subtypeVal).continuousOn ⟨h1, h2⟩
  exact ⟨M, hM1, hM2, hM⟩

/-- Between two different nested subcontinua there are further ones near the smaller one. -/
private theorem exists_near {K D : SubcontinuumHyperspace X} (h : K.val.val ⊂ D.val.val)
    {𝒱 : Set (VietorisHyperspace X)} (h𝒱 : 𝒱 ∈ 𝓝 K.val) :
    ∃ M : SubcontinuumHyperspace X, M.val ∈ 𝒱 ∧ K.val.val ⊂ M.val.val ∧ M.val.val ⊆ D.val.val := by
  have hne : {M : SubcontinuumHyperspace X | K.val.val ⊆ M.val.val ∧
      M.val.val ⊆ D.val.val}.Nontrivial := ⟨K, ⟨subset_rfl, h.subset⟩, D,
    ⟨h.subset, subset_rfl⟩, fun h' ↦ h.ne (congrArg (fun M ↦ M.val.val) h')⟩
  have hacc := (Hyperspaces.isConnected_between h.subset).isPreconnected.preperfect_of_nontrivial
    hne K ⟨subset_rfl, h.subset⟩
  obtain ⟨M, ⟨hM1, hM2⟩, hM3⟩ := accPt_iff_nhds.mp hacc _
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds h𝒱)
  exact ⟨M, hM1, hM2.1.ssubset_of_ne fun h' ↦ hM3 (Subtype.ext (Subtype.ext h'.symm)), hM2.2⟩

omit [CompactSpace X] [T2Space X] in
theorem isClosed_level (hw : Continuous w) (T : SubcontinuumHyperspace X) (s : ℝ) :
    IsClosed {K : SubcontinuumHyperspace X | K.val.val ⊆ T.val.val ∧ w K.val = s} :=
  ((Hyperspaces.isClosed_subset T.val.property.1).preimage continuous_subtypeVal).inter
    (isClosed_eq (hw.comp continuous_subtypeVal) continuous_const)

/-- The subcontinua of a given size in a continuum form a connected set. -/
theorem isConnected_level (hw : Continuous w) (hm : ∀ K L, K.val ⊂ L.val → w K < w L)
    (T : SubcontinuumHyperspace X) {s : ℝ} (h0 : ∀ x, w (pt x).val ≤ s) (h1 : s ≤ w T.val) :
    IsConnected {K : SubcontinuumHyperspace X | K.val.val ⊆ T.val.val ∧ w K.val = s} := by
  have hex (x : X) (hx : x ∈ T.val.val) : ∃ K : SubcontinuumHyperspace X, x ∈ K.val.val ∧
      K.val.val ⊆ T.val.val ∧ w K.val = s := by
    obtain ⟨M, h2, h3, h4⟩ := exists_level hw (K := pt x) (singleton_subset_iff.mpr hx) (h0 x) h1
    exact ⟨M, h2 rfl, h3, h4⟩
  obtain ⟨x₀, hx₀⟩ := T.val.property.2
  refine ⟨(hex x₀ hx₀).imp fun K hK ↦ hK.2, ?_⟩
  set S := {K : SubcontinuumHyperspace X | K.val.val ⊆ T.val.val ∧ w K.val = s} with hS
  have hSc : IsClosed S := isClosed_level hw T s
  rw [isPreconnected_closed_iff]
  intro 𝒜 ℬ h𝒜 hℬ hcov ⟨A, hAS, hA⟩ ⟨B, hBS, hB⟩
  -- the subcontinua which are contained in members of both parts
  have hdown (𝒞 : Set (SubcontinuumHyperspace X)) (h : IsClosed 𝒞) :
      IsClosed {M : SubcontinuumHyperspace X | ∃ D ∈ 𝒞, M.val.val ⊆ D.val.val} := by
    convert! ((isClosed_le.inter (h.preimage continuous_snd)).isCompact.image
      continuous_fst).isClosed using 1
    ext M
    exact ⟨fun ⟨D, hD, hMD⟩ ↦ ⟨(M, D), ⟨hMD, hD⟩, rfl⟩,
      fun ⟨q, hq, hqM⟩ ↦ ⟨q.2, hq.2, hqM ▸ hq.1⟩⟩
  let ℰ := {M : SubcontinuumHyperspace X | ∃ D ∈ S ∩ 𝒜, M.val.val ⊆ D.val.val} ∩
    {M | ∃ D ∈ S ∩ ℬ, M.val.val ⊆ D.val.val}
  have hℰ : IsClosed ℰ := (hdown _ (hSc.inter h𝒜)).inter (hdown _ (hSc.inter hℬ))
  have hℰn : ℰ.Nonempty := by
    obtain ⟨x, hxT, ⟨K, hK, hxK⟩, L, hL, hxL⟩ := isPreconnected_closed_iff.mp
      T.property.isPreconnected _ _ (isClosed_sUnion (hSc.inter h𝒜))
      (isClosed_sUnion (hSc.inter hℬ)) (fun x hx ↦ by
        obtain ⟨K, hxK, hK⟩ := hex x hx
        exact (hcov hK).imp (fun h ↦ ⟨K, ⟨hK, h⟩, hxK⟩) fun h ↦ ⟨K, ⟨hK, h⟩, hxK⟩)
      (A.val.property.2.imp fun x hx ↦ ⟨hAS.1 hx, A, ⟨hAS, hA⟩, hx⟩)
      (B.val.property.2.imp fun x hx ↦ ⟨hBS.1 hx, B, ⟨hBS, hB⟩, hx⟩)
    exact ⟨pt x, ⟨K, hK, singleton_subset_iff.mpr hxK⟩, L, hL, singleton_subset_iff.mpr hxL⟩
  obtain ⟨M, hM, hmax⟩ := hℰ.isCompact.exists_isMaxOn hℰn
    (hw.comp continuous_subtypeVal).continuousOn
  obtain ⟨⟨D, hD, hMD⟩, D', hD', hMD'⟩ := hM
  rcases hMD.eq_or_ssubset with h2 | h2
  · have h3 : M = D := Subtype.ext (Subtype.ext h2)
    subst h3
    rcases hMD'.eq_or_ssubset with h4 | h4
    · have h3 : M = D' := Subtype.ext (Subtype.ext h4)
      subst h3
      exact ⟨M, hD.1, hD.2, hD'.2⟩
    · exact absurd (hm _ _ h4) (by rw [hD.1.2, hD'.1.2]; exact lt_irrefl _)
  rcases hMD'.eq_or_ssubset with h3 | h3
  · have h4 : M = D' := Subtype.ext (Subtype.ext h3)
    subst h4
    exact absurd (hm _ _ h2) (by rw [hD.1.2, hD'.1.2]; exact lt_irrefl _)
  exfalso
  -- a slightly larger subcontinuum in both parts
  let U (q : VietorisHyperspace X × VietorisHyperspace X) : VietorisHyperspace X :=
    ⟨q.1.val ∪ q.2.val, q.1.property.1.union q.2.property.1, q.1.property.2.inl⟩
  have hU : Continuous U := continuous_union continuous_fst continuous_snd fun q ↦ rfl
  have h4 : w (U (M.val, M.val)) < s := by
    have h5 : U (M.val, M.val) = M.val := Subtype.ext (union_self _)
    rw [h5, ← hD.1.2]
    exact hm _ _ h2
  have h5 : ∀ᶠ q in 𝓝 (M.val, M.val), w (U q) < s :=
    (isOpen_lt (hw.comp hU) continuous_const).mem_nhds h4
  rw [nhds_prod_eq] at h5
  obtain ⟨𝒱, h𝒱, h6⟩ := eventually_prod_self_iff (r := fun K L ↦ w (U (K, L)) < s) |>.mp h5
  obtain ⟨E, hE, hME, hED⟩ := exists_near h2 h𝒱
  obtain ⟨E', hE', hME', hED'⟩ := exists_near h3 h𝒱
  obtain ⟨m, hmM⟩ := M.val.property.2
  let N : SubcontinuumHyperspace X := ⟨U (E.val, E'.val), E.val.property.2.inl,
    E.property.isPreconnected.union m (hME.subset hmM) (hME'.subset hmM)
      E'.property.isPreconnected⟩
  obtain ⟨G, hNG, hGT, hG⟩ := exists_level hw (K := N) (D := T)
    (union_subset (hED.trans hD.1.1) (hED'.trans hD'.1.1)) (h6 _ hE _ hE').le h1
  rcases hcov ⟨hGT, hG⟩ with h7 | h7
  · exact absurd (hm _ _ hME') (not_lt.mpr
      (hmax ⟨⟨G, ⟨⟨hGT, hG⟩, h7⟩, subset_union_right.trans hNG⟩, D', hD', hED'⟩))
  · exact absurd (hm _ _ hME) (not_lt.mpr
      (hmax ⟨⟨D, hD, hED⟩, G, ⟨⟨hGT, hG⟩, h7⟩, subset_union_left.trans hNG⟩))

end TopologyByExample.WhitneyLevels

namespace TopologyByExample.WhitneyLevels

open OpenProblems

/-- A continuum is decomposable if it has a proper subcontinuum with interior points. -/
theorem isDecomposableContinuum {Y : Type*} [TopologicalSpace Y] (hY : IsContinuum Y) {A : Set Y}
    (hA : IsClosed A) (hAc : IsConnected A) (hne : A ≠ univ) (hi : (interior A).Nonempty) :
    IsDecomposableContinuum Y := by
  have := hY.2.1
  have := hY.2.2.1
  refine ⟨hY, ?_⟩
  by_cases h : IsPreconnected Aᶜ
  · refine ⟨A, closure Aᶜ, hA.isCompact, hAc, hne, isClosed_closure.isCompact,
      ⟨(nonempty_compl.mpr hne).closure, h.closure⟩, ?_, ?_⟩
    · rw [closure_compl]
      exact fun h' ↦ hi.ne_empty (compl_univ_iff.mp h')
    · exact univ_subset_iff.mp fun y _ ↦ (em (y ∈ A)).imp id fun h' ↦ subset_closure h'
  · simp only [IsPreconnected, not_forall, not_nonempty_iff_eq_empty] at h
    obtain ⟨U, V, hU, hV, hUV, hUn, hVn, hd⟩ := h
    -- adding one of the two parts gives a continuum
    have key {P Q : Set Y} (hP : IsOpen P) (hQ : IsOpen Q) (hPQ : P ∪ Q = Aᶜ) (hd : Disjoint P Q)
        (hQn : Q.Nonempty) : IsCompact Qᶜ ∧ IsConnected Qᶜ ∧ Qᶜ ≠ univ := by
      have hAQ : A ⊆ Qᶜ := fun y hy hyQ ↦ (hPQ ▸ Or.inr hyQ : y ∈ Aᶜ) hy
      have hAP {y : Y} (hy : y ∈ Qᶜ) (hyA : y ∉ A) : y ∈ P :=
        (hPQ.symm ▸ hyA : y ∈ P ∪ Q).resolve_right hy
      refine ⟨hQ.isClosed_compl.isCompact, ⟨hAc.nonempty.mono hAQ, ?_⟩,
        fun h ↦ hQn.ne_empty (compl_univ_iff.mp h)⟩
      have h2 {u v : Set Y} (hu : IsClosed u) (hv : IsClosed v) (huv : Qᶜ ⊆ u ∪ v)
          (hd' : Disjoint u v) (hAu : A ⊆ u) : Qᶜ ⊆ u := by
        have h3 : Qᶜ ∩ v = P ∩ uᶜ := by
          ext y
          constructor
          · rintro ⟨hy, hyv⟩
            have h4 : y ∉ u := fun h ↦ disjoint_left.mp hd' h hyv
            exact ⟨hAP hy fun h ↦ h4 (hAu h), h4⟩
          · rintro ⟨hy, hyu⟩
            have h4 : y ∈ Qᶜ := disjoint_left.mp hd hy
            exact ⟨h4, (huv h4).resolve_left hyu⟩
        have h4 : IsClopen (Qᶜ ∩ v) :=
          ⟨hQ.isClosed_compl.inter hv, h3 ▸ hP.inter hu.isOpen_compl⟩
        rcases isClopen_iff.mp h4 with h5 | h5
        · exact fun y hy ↦ (huv hy).resolve_right fun hyv ↦ (h5 ▸ ⟨hy, hyv⟩ : y ∈ (∅ : Set Y))
        · obtain ⟨a, ha⟩ := hAc.nonempty
          exact absurd (h5.symm ▸ mem_univ a : a ∈ Qᶜ ∩ v).2 (disjoint_left.mp hd' (hAu ha))
      rw [isPreconnected_iff_subset_of_fully_disjoint_closed hQ.isClosed_compl]
      intro u v hu hv huv hd'
      rcases (isPreconnected_iff_subset_of_fully_disjoint_closed hA).mp hAc.isPreconnected u v hu hv
        (hAQ.trans huv) hd' with h3 | h3
      · exact .inl (h2 hu hv huv hd' h3)
      · exact .inr (h2 hv hu (union_comm u v ▸ huv) hd'.symm h3)
    have hP : IsOpen (Aᶜ ∩ U) := hA.isOpen_compl.inter hU
    have hQ : IsOpen (Aᶜ ∩ V) := hA.isOpen_compl.inter hV
    have hu : (Aᶜ ∩ U) ∪ (Aᶜ ∩ V) = Aᶜ := by
      rw [← inter_union_distrib_left]
      exact inter_eq_left.mpr hUV
    have hdd : Disjoint (Aᶜ ∩ U) (Aᶜ ∩ V) := by
      rw [disjoint_iff_inter_eq_empty, ← inter_inter_distrib_left]
      exact hd
    obtain ⟨h1, h2, h3⟩ := key hP hQ hu hdd hVn
    obtain ⟨h4, h5, h6⟩ := key hQ hP (by rw [union_comm]; exact hu) hdd.symm hUn
    refine ⟨_, _, h1, h2, h3, h4, h5, h6, ?_⟩
    rw [← compl_inter, inter_comm, disjoint_iff_inter_eq_empty.mp hdd, compl_empty]

end TopologyByExample.WhitneyLevels
