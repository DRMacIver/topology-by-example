/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Theorems.Paracompactness

/-!
# Locally compact topological groups

Every weakly locally compact topological group (without any separation assumption) is paracompact
and normal: a compact neighbourhood `K` of `1` generates an open σ-compact (hence regular Lindelöf,
hence paracompact) subgroup `H`, and `G` is the disjoint union of the open left cosets of `H`.

Moreover, every σ-compact weakly locally compact topological group satisfies the countable chain
condition (every pairwise disjoint family of nonempty open sets is countable), proved by passing to
the Hausdorff quotient `G ⧸ closure {1}` and applying a left Haar measure.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample

section LocallyCompactParacompact

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Inductive powers `S^n` of a subset `S` of a group, starting at `{1}`. -/
private def setPow (S : Set G) : ℕ → Set G
  | 0 => {1}
  | n + 1 => setPow S n * S

private theorem isCompact_setPow {S : Set G} (hS : IsCompact S) : ∀ n, IsCompact (setPow S n)
  | 0 => isCompact_singleton
  | n + 1 => (isCompact_setPow hS n).mul hS

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem one_mem_setPow {S : Set G} (h1 : (1 : G) ∈ S) : ∀ n, (1 : G) ∈ setPow S n
  | 0 => mem_singleton 1
  | n + 1 => by
      simpa [setPow] using Set.mul_mem_mul (one_mem_setPow h1 n) h1

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem mul_mem_setPow {S : Set G} :
    ∀ {m n : ℕ} {a b : G}, a ∈ setPow S m → b ∈ setPow S n → a * b ∈ setPow S (m + n)
  | m, 0, a, b, ha, hb => by
      rw [setPow, mem_singleton_iff] at hb
      simpa [hb] using ha
  | m, n + 1, a, b, ha, hb => by
      rw [setPow] at hb
      rcases Set.mem_mul.mp hb with ⟨x, hx, y, hy, rfl⟩
      rw [← mul_assoc]
      exact Set.mul_mem_mul (mul_mem_setPow ha hx) hy

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem inv_mem_setPow {S : Set G} (hsym : ∀ x ∈ S, x⁻¹ ∈ S) :
    ∀ {n : ℕ} {a : G}, a ∈ setPow S n → a⁻¹ ∈ setPow S n
  | 0, a, ha => by
      rw [setPow, mem_singleton_iff] at ha
      simp [setPow, ha]
  | n + 1, a, ha => by
      rw [setPow] at ha
      rcases Set.mem_mul.mp ha with ⟨x, hx, y, hy, rfl⟩
      rw [mul_inv_rev]
      have hy' : y⁻¹ ∈ setPow S 1 := by
        simpa [setPow] using Set.mul_mem_mul (mem_singleton (1 : G)) (hsym y hy)
      have hx' : x⁻¹ ∈ setPow S n := inv_mem_setPow hsym hx
      simpa [Nat.add_comm] using mul_mem_setPow hy' hx'

/-- Every weakly locally compact topological group contains an open σ-compact subgroup. -/
theorem exists_open_sigmaCompact_subgroup [WeaklyLocallyCompactSpace G] :
    ∃ H : Subgroup G, IsOpen (H : Set G) ∧ SigmaCompactSpace H := by
  obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds (1 : G)
  let S : Set G := K ∪ K⁻¹
  have hSc : IsCompact S := hKc.union hKc.inv
  have hSn : S ∈ 𝓝 (1 : G) := Filter.mem_of_superset hKn subset_union_left
  have h1S : (1 : G) ∈ S := mem_of_mem_nhds hSn
  have hSsym : ∀ x ∈ S, x⁻¹ ∈ S := by
    rintro x (hx | hx)
    · exact Or.inr (by simpa using hx)
    · exact Or.inl (by simpa using hx)
  let H : Subgroup G :=
    { carrier := ⋃ n : ℕ, setPow S n
      one_mem' := mem_iUnion.mpr ⟨0, one_mem_setPow h1S 0⟩
      mul_mem' := by
        rintro a b ha hb
        rcases mem_iUnion.mp ha with ⟨m, hm⟩
        rcases mem_iUnion.mp hb with ⟨n, hn⟩
        exact mem_iUnion.mpr ⟨m + n, mul_mem_setPow hm hn⟩
      inv_mem' := by
        rintro a ha
        rcases mem_iUnion.mp ha with ⟨n, hn⟩
        exact mem_iUnion.mpr ⟨n, inv_mem_setPow hSsym hn⟩ }
  have hHopen : IsOpen (H : Set G) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rcases mem_iUnion.mp hx with ⟨n, hn⟩
    have hxS : (fun y ↦ x * y) '' S ∈ 𝓝 x := by
      have h1 : (fun y ↦ x * y) 1 = x := mul_one x
      have hmap : Filter.map (fun y ↦ x * y) (𝓝 (1 : G)) = 𝓝 x := by
        simp [h1]
      rw [← hmap]
      exact Filter.image_mem_map hSn
    refine Filter.mem_of_superset hxS ?_
    rintro _ ⟨y, hy, rfl⟩
    exact mem_iUnion.mpr ⟨n + 1, Set.mul_mem_mul hn hy⟩
  have hHsigma : SigmaCompactSpace H := by
    refine ⟨⟨fun n ↦ (Subtype.val : H → G) ⁻¹' setPow S n, ?_, ?_⟩⟩
    · intro n
      rw [Topology.IsInducing.subtypeVal.isCompact_preimage_iff]
      · exact isCompact_setPow hSc n
      · intro x hx
        exact ⟨⟨x, mem_iUnion.mpr ⟨n, hx⟩⟩, rfl⟩
    · ext ⟨x, hx⟩
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.mp hx
  exact ⟨H, hHopen, hHsigma⟩

/-- Every weakly locally compact topological group is paracompact. -/
theorem paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
    [WeaklyLocallyCompactSpace G] : ParacompactSpace G := by
  have : RegularSpace G := @UniformSpace.to_regularSpace G (IsTopologicalGroup.rightUniformSpace G)
  obtain ⟨H, hHopen, hHsigma⟩ := exists_open_sigmaCompact_subgroup (G := G)
  have : SigmaCompactSpace H := hHsigma
  have : LindelofSpace H := inferInstance
  have : RegularSpace H := inferInstance
  have : ParacompactSpace H := ParacompactSpace.of_regularSpace_of_lindelofSpace
  rw [paracompactSpace_iff_sets]
  intro U hUo hUcov
  -- For each left coset `q : G ⧸ H`, pick a representative `g q` and refine `U` on the open coset
  -- `g q • H ≃ₜ H`.
  let rep : G ⧸ H → G := fun q ↦ Quotient.out q
  let e : (q : G ⧸ H) → H ≃ₜ ((fun h : G ↦ rep q * h) '' (H : Set G)) := fun q ↦
    { toFun := fun h ↦ ⟨rep q * h.val, ⟨h.val, h.property, rfl⟩⟩
      invFun := fun y ↦ ⟨(rep q)⁻¹ * y.val, by
        rcases y.property with ⟨h, hh, hy⟩
        simpa [← hy] using hh⟩
      left_inv := fun h ↦ by ext; simp
      right_inv := fun y ↦ by ext; simp
      continuous_toFun := (continuous_const.mul continuous_subtypeVal).subtype_mk
        (fun h ↦ ⟨h.val, h.property, rfl⟩)
      continuous_invFun := (continuous_const.mul continuous_subtypeVal).subtype_mk
        (fun y ↦ by rcases y.property with ⟨h, hh, hy⟩; simpa [← hy] using hh) }
  have hcoset_open : ∀ q : G ⧸ H, IsOpen ((fun h : G ↦ rep q * h) '' (H : Set G)) := fun q ↦
    (Homeomorph.mulLeft (rep q)).isOpenMap _ hHopen
  have hcoset_mem : ∀ x : G, x ∈ (fun h : G ↦ rep (QuotientGroup.mk x) * h) '' (H : Set G) := by
    intro x
    have hrel : QuotientGroup.leftRel H (rep (QuotientGroup.mk x)) x :=
      Quotient.exact (Quotient.out_eq (QuotientGroup.mk x))
    rw [QuotientGroup.leftRel_apply] at hrel
    exact ⟨(rep (QuotientGroup.mk x))⁻¹ * x, hrel, mul_inv_cancel_left _ _⟩
  have hcoset_disj : ∀ q₁ q₂ : G ⧸ H, q₁ ≠ q₂ →
      Disjoint ((fun h : G ↦ rep q₁ * h) '' (H : Set G))
        ((fun h : G ↦ rep q₂ * h) '' (H : Set G)) := by
    intro q₁ q₂ hne
    rw [Set.disjoint_left]
    rintro x ⟨h₁, hh₁, rfl⟩ ⟨h₂, hh₂, heq⟩
    dsimp only at heq
    apply hne
    have hq₁ : (QuotientGroup.mk (rep q₁ * h₁) : G ⧸ H) = q₁ := by
      rw [show (QuotientGroup.mk (rep q₁ * h₁) : G ⧸ H) = QuotientGroup.mk (rep q₁) from
        QuotientGroup.eq.mpr (by simpa [mul_assoc] using hh₁)]
      exact Quotient.out_eq q₁
    have hq₂ : (QuotientGroup.mk (rep q₂ * h₂) : G ⧸ H) = q₂ := by
      rw [show (QuotientGroup.mk (rep q₂ * h₂) : G ⧸ H) = QuotientGroup.mk (rep q₂) from
        QuotientGroup.eq.mpr (by simpa [mul_assoc] using hh₂)]
      exact Quotient.out_eq q₂
    rw [← hq₁, ← hq₂, heq]
  have href : ∀ q : G ⧸ H,
      ∃ V : Set (Set G),
        (∀ v ∈ V, IsOpen v ∧ v ⊆ (fun h : G ↦ rep q * h) '' (H : Set G)) ∧
        ((fun h : G ↦ rep q * h) '' (H : Set G) ⊆ ⋃₀ V) ∧
        LocallyFinite (fun v : V ↦ (v : Set G)) ∧
        (∀ v ∈ V, ∃ u ∈ U, v ⊆ u) := by
    intro q
    let f : H → G := fun h ↦ rep q * h.val
    have hf_cont : Continuous f := continuous_const.mul continuous_subtypeVal
    have hf_open : IsOpenMap f := by
      intro s hs
      have h1 : f '' s = Subtype.val '' (e q '' s) := by
        ext x
        constructor
        · rintro ⟨h, hhs, rfl⟩
          exact ⟨e q h, ⟨h, hhs, rfl⟩, rfl⟩
        · rintro ⟨_, ⟨h, hhs, rfl⟩, rfl⟩
          exact ⟨h, hhs, rfl⟩
      rw [h1]
      exact (hcoset_open q).isOpenMap_subtypeVal _ ((e q).isOpenMap s hs)
    let Uq : Set (Set H) := (fun u ↦ f ⁻¹' u) '' U
    have hUqo : ∀ w ∈ Uq, IsOpen w := by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage hf_cont
    have hUqcov : ⋃₀ Uq = univ := by
      ext h
      simp only [mem_sUnion, mem_univ, iff_true, Uq]
      have : f h ∈ ⋃₀ U := by rw [hUcov]; trivial
      rcases mem_sUnion.mp this with ⟨u, hu, hfu⟩
      exact ⟨f ⁻¹' u, ⟨u, hu, rfl⟩, hfu⟩
    obtain ⟨W, hWo, hWcov, hWlf, hWref⟩ := paracompactSpace_iff_sets.mp ‹ParacompactSpace H›
      Uq hUqo hUqcov
    let V : Set (Set G) := (fun w ↦ f '' w) '' W
    refine ⟨V, ?_, ?_, ?_, ?_⟩
    · rintro _ ⟨w, hw, rfl⟩
      refine ⟨hf_open w (hWo w hw), ?_⟩
      rintro _ ⟨h, -, rfl⟩
      exact ⟨h.val, h.property, rfl⟩
    · rintro _ ⟨h, hh, rfl⟩
      have hmem : (⟨h, hh⟩ : H) ∈ ⋃₀ W := by rw [hWcov]; trivial
      rcases mem_sUnion.mp hmem with ⟨w, hw, hhw⟩
      exact mem_sUnion.mpr ⟨f '' w, ⟨w, hw, rfl⟩, ⟨⟨h, hh⟩, hhw, rfl⟩⟩
    · intro x
      by_cases hx : x ∈ (fun h : G ↦ rep q * h) '' (H : Set G)
      · rcases hx with ⟨h, hh, rfl⟩
        obtain ⟨t, ht, htf⟩ := hWlf ⟨h, hh⟩
        refine ⟨f '' t, hf_open.image_mem_nhds ht, ?_⟩
        -- Map each `v ∈ V` meeting `f '' t` back to a witness `w ∈ W` meeting `t`.
        have hsub : {v : V | ((v : Set G) ∩ f '' t).Nonempty} ⊆
            (fun w : W ↦ (⟨f '' (w : Set H), ⟨w.val, w.property, rfl⟩⟩ : V)) ''
              {w : W | ((w : Set H) ∩ t).Nonempty} := by
          rintro ⟨v, hv⟩ ⟨y, hyv, ⟨h', hh't, rfl⟩⟩
          rcases hv with ⟨w, hw, rfl⟩
          refine ⟨⟨w, hw⟩, ?_, rfl⟩
          rcases hyv with ⟨h'', hh''w, hfeq⟩
          have heq : h'' = h' := by
            ext
            exact mul_left_cancel hfeq
          exact ⟨h', heq ▸ hh''w, hh't⟩
        exact (htf.image _).subset hsub
      · let qx : G ⧸ H := QuotientGroup.mk x
        have hqne : qx ≠ q := by
          intro heq
          apply hx
          rw [← heq]
          exact hcoset_mem x
        refine ⟨(fun h : G ↦ rep qx * h) '' (H : Set G),
          (hcoset_open qx).mem_nhds (hcoset_mem x), ?_⟩
        refine Set.finite_empty.subset ?_
        rintro ⟨v, hv⟩ ⟨y, hyv, hyx⟩
        rcases hv with ⟨w, hw, rfl⟩
        rcases hyv with ⟨h, -, rfl⟩
        exact Set.disjoint_left.mp (hcoset_disj qx q hqne) hyx ⟨h.val, h.property, rfl⟩
    · rintro _ ⟨w, hw, rfl⟩
      rcases hWref w hw with ⟨_, ⟨u, hu, rfl⟩, hwu⟩
      exact ⟨u, hu, image_subset_iff.mpr hwu⟩
  choose V hVo hVcov hVlf hVref using href
  let V_all : Set (Set G) := ⋃ q : G ⧸ H, V q
  refine ⟨V_all, ?_, ?_, ?_, ?_⟩
  · intro v hv
    rcases mem_iUnion.mp hv with ⟨q, hqv⟩
    exact (hVo q v hqv).1
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    have hx := hVcov (QuotientGroup.mk x) (hcoset_mem x)
    rcases mem_sUnion.mp hx with ⟨v, hv, hxv⟩
    exact ⟨v, mem_iUnion.mpr ⟨QuotientGroup.mk x, hv⟩, hxv⟩
  · intro x
    let qx : G ⧸ H := QuotientGroup.mk x
    obtain ⟨t, ht, htf⟩ := hVlf qx x
    let t' : Set G := t ∩ ((fun h : G ↦ rep qx * h) '' (H : Set G))
    have ht' : t' ∈ 𝓝 x := Filter.inter_mem ht ((hcoset_open qx).mem_nhds (hcoset_mem x))
    refine ⟨t', ht', ?_⟩
    have hsub : {v : V_all | ((v : Set G) ∩ t').Nonempty} ⊆
        (fun v : V qx ↦ (⟨v.val, mem_iUnion.mpr ⟨qx, v.property⟩⟩ : V_all)) ''
          {v : V qx | ((v : Set G) ∩ t).Nonempty} := by
      rintro ⟨v, hv⟩ ⟨y, hyv, hyt, hyc⟩
      rcases mem_iUnion.mp hv with ⟨q, hqv⟩
      have hqeq : q = qx := by
        by_contra hne
        exact Set.disjoint_left.mp (hcoset_disj q qx hne) ((hVo q v hqv).2 hyv) hyc
      subst hqeq
      exact ⟨⟨v, hqv⟩, ⟨y, hyv, hyt⟩, rfl⟩
    exact (htf.image _).subset hsub
  · intro v hv
    rcases mem_iUnion.mp hv with ⟨q, hqv⟩
    exact hVref q v hqv

/-- Every weakly locally compact topological group is normal. -/
theorem normalSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
    [WeaklyLocallyCompactSpace G] : NormalSpace G := by
  have : ParacompactSpace G :=
    paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  have : RegularSpace G := @UniformSpace.to_regularSpace G (IsTopologicalGroup.rightUniformSpace G)
  exact NormalSpace.of_paracompactSpace_r1Space

end LocallyCompactParacompact

section SigmaCompactLocallyCompactCCC

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- Every σ-compact weakly locally compact topological group satisfies the countable chain
condition: every pairwise disjoint family of nonempty open sets is countable. -/
theorem countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group
    [SigmaCompactSpace G] [WeaklyLocallyCompactSpace G]
    (S : Set (Set G)) (hSo : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hSdisj : S.PairwiseDisjoint id) : S.Countable := by
  have : RegularSpace G := @UniformSpace.to_regularSpace G (IsTopologicalGroup.rightUniformSpace G)
  -- Quotient by the closed normal subgroup `N = closure {1}` to obtain a Hausdorff σ-compact
  -- locally compact topological group `Q`.
  let N : Subgroup G := (⊥ : Subgroup G).topologicalClosure
  have : N.Normal := Subgroup.is_normal_topologicalClosure (⊥ : Subgroup G)
  have hNclosed : IsClosed (N : Set G) := Subgroup.isClosed_topologicalClosure (⊥ : Subgroup G)
  let Q := G ⧸ N
  let q : G →* Q := QuotientGroup.mk' N
  have hq_cont : Continuous q := QuotientGroup.continuous_mk
  have hq_surj : Function.Surjective q := QuotientGroup.mk'_surjective N
  have hq_open : IsOpenMap q := QuotientGroup.isOpenMap_coe
  have : T1Space Q := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hq_surj y
    rw [← isOpen_compl_iff]
    have hpre : q ⁻¹' ({q x}ᶜ) = ((fun z ↦ x * z) '' (N : Set G))ᶜ := by
      ext z
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, mem_image, SetLike.mem_coe, q]
      constructor
      · intro hne ⟨n, hn, hxz⟩
        apply hne
        rw [← hxz]
        exact (QuotientGroup.eq.mpr (by simpa [mul_assoc] using hn)).symm
      · intro h hx
        apply h
        have hmem : x⁻¹ * z ∈ N := QuotientGroup.eq.mp hx.symm
        exact ⟨x⁻¹ * z, hmem, mul_inv_cancel_left x z⟩
    have hpre_open : IsOpen (q ⁻¹' ({q x}ᶜ)) := by
      rw [hpre, isOpen_compl_iff]
      exact (Homeomorph.mulLeft x).isClosedMap _ hNclosed
    have hq_eq : {q x}ᶜ = q '' (q ⁻¹' ({q x}ᶜ)) := (hq_surj.image_preimage _).symm
    rw [hq_eq]
    exact hq_open _ hpre_open
  have : RegularSpace Q := @UniformSpace.to_regularSpace Q (IsTopologicalGroup.rightUniformSpace Q)
  have : T2Space Q := inferInstance
  have : SigmaCompactSpace Q :=
    ⟨⟨fun n ↦ q '' compactCovering G n,
      fun n ↦ (isCompact_compactCovering G n).image hq_cont, by
        rw [← image_iUnion, iUnion_compactCovering, image_univ, hq_surj.range_eq]⟩⟩
  have : WeaklyLocallyCompactSpace Q := by
    refine ⟨fun y ↦ ?_⟩
    obtain ⟨x, rfl⟩ := hq_surj y
    obtain ⟨K, hKc, hKn⟩ := exists_compact_mem_nhds x
    exact ⟨q '' K, hKc.image hq_cont, hq_open.image_mem_nhds hKn⟩
  -- Every open subset of `G` is saturated with respect to `q`.
  have hsat : ∀ {U : Set G}, IsOpen U → q ⁻¹' (q '' U) = U := by
    intro U hUo
    ext x
    constructor
    · rintro ⟨y, hyU, hxy⟩
      have hdiv : y⁻¹ * x ∈ closure ({1} : Set G) := by
        have hmem : y⁻¹ * x ∈ (N : Set G) := QuotientGroup.eq.mp hxy
        rw [show (N : Set G) = closure ({1} : Set G) by
          simp [N, Subgroup.topologicalClosure_coe, Subgroup.coe_bot]] at hmem
        exact hmem
      have hspec : (1 : G) ⤳ (y⁻¹ * x) := specializes_iff_mem_closure.mpr hdiv
      have hinsep : Inseparable (1 : G) (y⁻¹ * x) := hspec.inseparable
      have hinsep' : Inseparable y x := by
        simpa using hinsep.map (continuous_const.mul continuous_id : Continuous (fun z : G ↦ y * z))
      exact (hinsep'.mem_open_iff hUo).mp hyU
    · exact fun hx ↦ ⟨x, hx, rfl⟩
  -- Push the family `S` forward to a pairwise disjoint family of nonempty open sets in `Q`.
  let : MeasurableSpace Q := borel Q
  have : BorelSpace Q := ⟨rfl⟩
  let μ : MeasureTheory.Measure Q := MeasureTheory.Measure.haar
  have hchoose : ∀ s : S,
      ∃ p : ℕ × ℕ,
        (1 : ENNReal) / ((p.2 + 1 : ℕ) : ENNReal) ≤
          μ (q '' (s : Set G) ∩ compactCovering Q p.1) := by
    intro s
    have hs_open : IsOpen (q '' (s : Set G)) := hq_open _ (hSo s.val s.property).1
    have hs_ne : (q '' (s : Set G)).Nonempty := (hSo s.val s.property).2.image q
    have hpos : 0 < μ (q '' (s : Set G)) := hs_open.measure_pos μ hs_ne
    have hcov : q '' (s : Set G) ⊆ ⋃ n : ℕ, q '' (s : Set G) ∩ compactCovering Q n := by
      intro y hy
      have hy' : y ∈ ⋃ n : ℕ, compactCovering Q n := by rw [iUnion_compactCovering]; trivial
      rcases mem_iUnion.mp hy' with ⟨n, hn⟩
      exact mem_iUnion.mpr ⟨n, hy, hn⟩
    have hex_n : ∃ n : ℕ, 0 < μ (q '' (s : Set G) ∩ compactCovering Q n) := by
      by_contra hall
      push Not at hall
      have hzero : μ (q '' (s : Set G)) ≤ 0 := by
        calc μ (q '' (s : Set G))
            ≤ μ (⋃ n : ℕ, q '' (s : Set G) ∩ compactCovering Q n) :=
              MeasureTheory.measure_mono hcov
          _ ≤ ∑' n : ℕ, μ (q '' (s : Set G) ∩ compactCovering Q n) :=
              MeasureTheory.measure_iUnion_le _
          _ = 0 := by
              simp [fun n ↦ nonpos_iff_eq_zero.mp (hall n)]
      exact (not_le_of_gt hpos) hzero
    rcases hex_n with ⟨n, hn⟩
    obtain ⟨k, hk⟩ := ENNReal.exists_inv_nat_lt hn.ne'
    refine ⟨(n, k), ?_⟩
    have hk' : (1 : ENNReal) / ((k + 1 : ℕ) : ENNReal) ≤ (k : ENNReal)⁻¹ := by
      rw [one_div]
      exact ENNReal.inv_le_inv.mpr (by exact_mod_cast Nat.le_succ k)
    exact hk'.trans hk.le
  choose f hf using hchoose
  -- Each fiber `f ⁻¹' {(n, k)}` is finite because `μ (compactCovering Q n) < ⊤`.
  have hfib : ∀ p : ℕ × ℕ, (f ⁻¹' {p}).Finite := by
    intro ⟨n, k⟩
    by_contra hinf
    rw [Set.not_finite] at hinf
    have hKfin : μ (compactCovering Q n) < ⊤ :=
      (isCompact_compactCovering Q n).measure_lt_top
    obtain ⟨m, hm⟩ := ENNReal.exists_nat_gt
      (ENNReal.mul_ne_top hKfin.ne (by simp : ((k + 1 : ℕ) : ENNReal) ≠ ⊤))
    obtain ⟨T, hTsub, hTcard⟩ := hinf.exists_subset_card_eq m
    have hTdisj :
        (T : Set S).PairwiseDisjoint (fun s : S ↦ q '' (s : Set G) ∩ compactCovering Q n) := by
      intro s₁ _ s₂ _ hne
      rw [Function.onFun, Set.disjoint_left]
      rintro y ⟨⟨x₁, hx₁, rfl⟩, _⟩ ⟨⟨x₂, hx₂, heq⟩, _⟩
      have hx₁' : x₁ ∈ (s₂ : Set G) := by
        rw [← hsat (hSo s₂.val s₂.property).1]
        exact ⟨x₂, hx₂, heq⟩
      exact Set.disjoint_left.mp (hSdisj s₁.property s₂.property (Subtype.coe_ne_coe.mpr hne))
        hx₁ hx₁'
    have hTmeas : ∀ s ∈ T, MeasurableSet (q '' (s : Set G) ∩ compactCovering Q n) := fun s _ ↦
      (hq_open _ (hSo s.val s.property).1).measurableSet.inter
        (isCompact_compactCovering Q n).isClosed.measurableSet
    have hsum :
        (∑ s ∈ T, μ (q '' (s : Set G) ∩ compactCovering Q n)) ≤ μ (compactCovering Q n) := by
      rw [← MeasureTheory.measure_biUnion_finset hTdisj hTmeas]
      exact MeasureTheory.measure_mono (Set.iUnion₂_subset fun _ _ ↦ inter_subset_right)
    have hlb :
        ∀ s ∈ T, (1 : ENNReal) / ((k + 1 : ℕ) : ENNReal) ≤
          μ (q '' (s : Set G) ∩ compactCovering Q n) := by
      intro s hs
      have hfs : f s = (n, k) := hTsub hs
      have hspec := hf s
      rw [hfs] at hspec
      exact hspec
    have hcard_lb :
        (m : ENNReal) * ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal)) ≤ μ (compactCovering Q n) := by
      calc (m : ENNReal) * ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal))
          = ∑ _s ∈ T, ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal)) := by simp [hTcard]
        _ ≤ ∑ s ∈ T, μ (q '' (s : Set G) ∩ compactCovering Q n) := Finset.sum_le_sum hlb
        _ ≤ μ (compactCovering Q n) := hsum
    have hle : (m : ENNReal) ≤ μ (compactCovering Q n) * ((k + 1 : ℕ) : ENNReal) := by
      have hkpos : ((k + 1 : ℕ) : ENNReal) ≠ 0 := by positivity
      have hktop : ((k + 1 : ℕ) : ENNReal) ≠ ⊤ := by simp
      calc (m : ENNReal)
          = (m : ENNReal) * ((1 : ENNReal) / ((k + 1 : ℕ) : ENNReal)) *
              ((k + 1 : ℕ) : ENNReal) := by
            rw [mul_assoc, one_div, ENNReal.inv_mul_cancel hkpos hktop, mul_one]
        _ ≤ μ (compactCovering Q n) * ((k + 1 : ℕ) : ENNReal) := by
            gcongr
    exact (not_le_of_gt hm) hle
  have hS_countable : Countable S := by
    have hunion : (univ : Set S) = ⋃ p : ℕ × ℕ, f ⁻¹' {p} := by
      ext s; simp
    have hcu : (univ : Set S).Countable := by
      rw [hunion]
      exact Set.countable_iUnion fun p ↦ (hfib p).countable
    exact Set.countable_univ_iff.mp hcu
  exact Set.countable_coe_iff.mp hS_countable

end SigmaCompactLocallyCompactCCC

end TopologyByExample
