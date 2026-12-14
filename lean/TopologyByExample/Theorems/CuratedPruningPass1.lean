/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import Mathlib.Topology.Order.Basic
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SizeThreeGapResolutions
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy

/-!
# Pruning Pass 1: elementary resolutions for the curated 100-property frontier

Elementary implication theorems resolving high-leverage size-2 and size-3 gaps in the
curated 100-property frontier:

* `TopologyByExample.regular_wellFilteredSpace`: every regular space (not necessarily $T_0$)
  is well-filtered.
* `TopologyByExample.anticompact_wellFilteredSpace`: every anticompact space is well-filtered.
* `TopologyByExample.fixedPointProperty_t0Space`: every space with the fixed-point property
  is $T_0$.
* `TopologyByExample.admitsTopologicalGroupStructure_abelianFundamentalGroup`: every space
  admitting a topological group structure has abelian fundamental groups (at all basepoints,
  without assuming path-connectedness).
* `TopologyByExample.linearlyOrderable_abelianFundamentalGroup`,
  `TopologyByExample.linearlyOrderable_torsionFreeFundamentalGroup`,
  `TopologyByExample.linearlyOrderable_aspherical`: every linearly orderable topological space
  has trivial homotopy groups $\pi_n(X, x)$ for all $n \ge 1$ and all $x \in X$.
* `TopologyByExample.containsBetaNat_not_pSpace`: a space containing $\beta\mathbb{N}$ is not
  a $P$-space.
* `TopologyByExample.containsBetaNat_not_hereditarilyParacompact`: a space containing
  $\beta\mathbb{N}$ is not hereditarily paracompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample

universe u

/-! ### 1. Well-filteredness from regularity and anticompactness -/

/-- In any regular space (not necessarily $T_0$), every compact saturated set is closed. -/
private theorem isClosed_of_isCompact_of_isSaturated {X : Type u} [TopologicalSpace X]
    [RegularSpace X] {K : Set X} (hK : IsCompact K) (hKsat : IsSaturated K) : IsClosed K := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  have hnot : x ∉ saturation K := by rwa [hKsat]
  simp only [saturation, mem_sInter, not_forall] at hnot
  obtain ⟨V, ⟨hVo, hKV⟩, hxV⟩ := hnot
  have hcov : ∀ y ∈ K, ∃ W : Set X, IsOpen W ∧ y ∈ W ∧ closure W ⊆ V := fun y hy ↦ by
    obtain ⟨W, hWy, hWc, hWV⟩ := exists_mem_nhds_isClosed_subset (hVo.mem_nhds (hKV hy))
    obtain ⟨U, hUW, hUo, hyU⟩ := mem_nhds_iff.mp hWy
    exact ⟨U, hUo, hyU, (closure_minimal hUW hWc).trans hWV⟩
  choose W hWo hWmem hWcl using hcov
  classical
  let W' : X → Set X := fun y ↦ if h : y ∈ K then W y h else ∅
  obtain ⟨t, htK, htfin, ht⟩ := hK.elim_finite_subcover_image (c := W')
    (fun y (hy : y ∈ K) ↦ by simpa [W', hy] using hWo y hy)
    (fun y hy ↦ mem_iUnion₂.mpr ⟨y, hy, by simpa [W', hy] using hWmem y hy⟩)
  let F : Set X := ⋃ y ∈ t, closure (W' y)
  have hFcl : IsClosed F := by
    dsimp only [F]
    exact htfin.isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hKF : K ⊆ F := fun z hz ↦ by
    obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.mp (ht hz)
    exact mem_iUnion₂.mpr ⟨y, hyt, subset_closure hzy⟩
  have hFV : F ⊆ V := iUnion₂_subset fun y hyt ↦ by
    have hyK : y ∈ K := htK hyt
    simpa [W', hyK] using hWcl y hyK
  exact Filter.mem_of_superset (hFcl.isOpen_compl.mem_nhds fun hxF ↦ hxV (hFV hxF))
    (compl_subset_compl.mpr hKF)

/-- Every regular topological space (not necessarily $T_0$) is well-filtered. -/
theorem regular_wellFilteredSpace {X : Type u} [TopologicalSpace X] [RegularSpace X] :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hdir hK U hUo hsub ↦ ?_⟩
  by_contra hnone
  push Not at hnone
  obtain ⟨K₀, hK₀⟩ := hne
  have hcl : ∀ K ∈ 𝒦, IsClosed (K ∩ Uᶜ) := fun K hKm ↦
    (isClosed_of_isCompact_of_isSaturated (hK K hKm).1 (hK K hKm).2).inter hUo.isClosed_compl
  have hne_inter : ∀ t : Finset (Set X), (↑t : Set (Set X)) ⊆ 𝒦 →
      (K₀ ∩ ⋂ K ∈ t, (K ∩ Uᶜ)).Nonempty := by
    intro t ht
    obtain ⟨K₁, hK₁, hK₁_sub⟩ : ∃ K₁ ∈ 𝒦, K₁ ⊆ K₀ ∧ ∀ K ∈ t, K₁ ⊆ K := by
      revert ht
      refine Finset.induction_on t
        (fun _ ↦ ⟨K₀, hK₀, Subset.rfl, fun _ h ↦ absurd h (Finset.notMem_empty _)⟩) ?_
      intro a s _ ih hsub_as
      obtain ⟨K₁, hK₁, hK₁0, hK₁s⟩ := ih (fun K hK ↦ hsub_as (Finset.mem_insert_of_mem hK))
      have ha : a ∈ 𝒦 := hsub_as (Finset.mem_insert_self a s)
      obtain ⟨K₂, hK₂, hK₂a, hK₂1⟩ := hdir a ha K₁ hK₁
      refine ⟨K₂, hK₂, hK₂1.trans hK₁0, fun K hK ↦ ?_⟩
      rcases Finset.mem_insert.mp hK with rfl | hKs
      · exact hK₂a
      · exact hK₂1.trans (hK₁s K hKs)
    obtain ⟨x, hxK₁, hxU⟩ := Set.not_subset.mp (hnone K₁ hK₁)
    refine ⟨x, hK₁_sub.1 hxK₁, mem_iInter₂.mpr fun K hK ↦ ⟨hK₁_sub.2 K hK hxK₁, hxU⟩⟩
  have hfin_ip : ∀ t : Finset 𝒦, (K₀ ∩ ⋂ i ∈ t, ((i : Set X) ∩ Uᶜ)).Nonempty := by
    intro t
    classical
    obtain ⟨x, hx0, hx⟩ := hne_inter (t.image Subtype.val) (by
      intro K hK
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hK
      exact i.property)
    exact ⟨x, hx0, mem_iInter₂.mpr fun i hi ↦
      mem_iInter₂.mp hx i.val (Finset.mem_image_of_mem _ hi)⟩
  obtain ⟨x, -, hx_all⟩ := (hK K₀ hK₀).1.inter_iInter_nonempty
    (fun i : 𝒦 ↦ (i : Set X) ∩ Uᶜ) (fun i ↦ hcl i.val i.property) hfin_ip
  have hx_sInter : x ∈ ⋂₀ 𝒦 := mem_sInter.mpr fun K hKm ↦ (mem_iInter.mp hx_all ⟨K, hKm⟩).1
  have hx_notU : x ∉ U := (mem_iInter.mp hx_all ⟨K₀, hK₀⟩).2
  exact hx_notU (hsub hx_sInter)

/-- Every anticompact space is well-filtered. -/
theorem anticompact_wellFilteredSpace {X : Type u} [TopologicalSpace X] [AnticompactSpace X] :
    WellFilteredSpace X := by
  refine ⟨fun 𝒦 hne hdir hK U _ hsub ↦ ?_⟩
  obtain ⟨K₀, hK₀⟩ := hne
  have hK₀_fin : K₀.Finite := AnticompactSpace.finite_of_isCompact K₀ (hK K₀ hK₀).1
  have hsub_fin : {S : Set X | ∃ K ∈ 𝒦, S = K ∩ K₀}.Finite :=
    (hK₀_fin.powerset).subset fun S ⟨_, _, hS⟩ ↦ by rw [hS]; exact inter_subset_right
  classical
  let s : Finset (Set X) := hsub_fin.toFinset
  have hs_ne : s.Nonempty := ⟨K₀ ∩ K₀, hsub_fin.mem_toFinset.mpr ⟨K₀, hK₀, rfl⟩⟩
  have hs_mem : ∀ S ∈ s, ∃ K ∈ 𝒦, S = K ∩ K₀ := fun S hS ↦ hsub_fin.mem_toFinset.mp hS
  obtain ⟨K₁, hK₁, hK₁_min⟩ : ∃ K₁ ∈ 𝒦, ∀ S ∈ s, K₁ ⊆ S := by
    revert hs_ne hs_mem
    refine Finset.induction_on s (fun h _ ↦ absurd h Finset.not_nonempty_empty) ?_
    intro a t _ ih _ hmem_at
    obtain ⟨Ka, hKa, ha_eq⟩ := hmem_at a (Finset.mem_insert_self a t)
    obtain ⟨Ka', hKa', hKa'_a, hKa'_0⟩ := hdir Ka hKa K₀ hK₀
    by_cases ht : t.Nonempty
    · obtain ⟨K₁, hK₁, hK₁_t⟩ := ih ht (fun S hS ↦ hmem_at S (Finset.mem_insert_of_mem hS))
      obtain ⟨K₂, hK₂, hK₂_a, hK₂_1⟩ := hdir Ka' hKa' K₁ hK₁
      refine ⟨K₂, hK₂, fun S hS ↦ ?_⟩
      rcases Finset.mem_insert.mp hS with rfl | hSt
      · rw [ha_eq]
        exact subset_inter (hK₂_a.trans hKa'_a) (hK₂_a.trans hKa'_0)
      · exact hK₂_1.trans (hK₁_t S hSt)
    · refine ⟨Ka', hKa', fun S hS ↦ ?_⟩
      rcases Finset.mem_insert.mp hS with rfl | hSt
      · rw [ha_eq]; exact subset_inter hKa'_a hKa'_0
      · exact absurd ⟨S, hSt⟩ ht
  refine ⟨K₁, hK₁, Subset.trans (fun x hx ↦ mem_sInter.mpr fun K hKm ↦ ?_) hsub⟩
  exact (hK₁_min (K ∩ K₀) (hsub_fin.mem_toFinset.mpr ⟨K, hKm, rfl⟩) hx).1

/-! ### 2. Fixed-point property implies $T_0$ -/

/-- Every topological space with the fixed-point property is $T_0$. -/
theorem fixedPointProperty_t0Space {X : Type u} [TopologicalSpace X] [hFPP : FixedPointProperty X] :
    T0Space X := by
  by_contra hnot
  rw [t0Space_iff_inseparable] at hnot
  push Not at hnot
  obtain ⟨x, y, hinsep, hxy⟩ := hnot
  classical
  let f : X → X := fun z ↦ if z = x then y else x
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro U hUo
    by_cases hxU : x ∈ U
    · have hyU : y ∈ U := (hinsep.mem_open_iff hUo).mp hxU
      have hpre : f ⁻¹' U = univ := by
        ext z; simp only [mem_preimage, mem_univ, iff_true, f]
        split_ifs <;> assumption
      rw [hpre]; exact isOpen_univ
    · have hyU : y ∉ U := fun h ↦ hxU ((hinsep.mem_open_iff hUo).mpr h)
      have hpre : f ⁻¹' U = ∅ := by
        ext z; simp only [mem_preimage, mem_empty_iff_false, iff_false, f]
        split_ifs <;> assumption
      rw [hpre]; exact isOpen_empty
  obtain ⟨z, hz⟩ := hFPP.out f hf_cont
  by_cases hzx : z = x
  · subst hzx; simp [f] at hz; exact hxy hz.symm
  · simp [f, hzx] at hz; exact hzx hz.symm

/-! ### 3. Topological groups have abelian fundamental groups (without path-connectedness) -/

/-- Every topological space admitting a topological group structure has abelian fundamental
groups at all basepoints. -/
theorem admitsTopologicalGroupStructure_abelianFundamentalGroup {X : Type u} [TopologicalSpace X]
    [hG : AdmitsTopologicalGroupStructure X] : AbelianFundamentalGroupSpace X := by
  obtain ⟨_, _⟩ := hG.out
  refine ⟨fun x a b ↦ ?_⟩
  -- Conjugate loops at `x` to loops at `1` via left multiplication by `x⁻¹`
  have hmul : ∀ (p q : Path x x), Path.Homotopic (p.trans q) (q.trans p) := by
    intro p q
    let shift (r : Path x x) : Path (1 : X) 1 :=
      ⟨⟨fun t ↦ x⁻¹ * r t, continuous_const.mul r.continuous⟩,
        by simp, by simp⟩
    let mulLoop (r s : Path (1 : X) 1) : Path (1 : X) 1 :=
      ⟨⟨fun t ↦ r t * s t, r.continuous.mul s.continuous⟩, by simp, by simp⟩
    have h_trans_eq_mul : ∀ (r s : Path (1 : X) 1),
        Path.Homotopic (r.trans s) (mulLoop r s) := fun r s ↦ by
      have heq : r.trans s = mulLoop (r.trans (Path.refl 1)) ((Path.refl 1).trans s) := by
        ext t
        simp only [Path.trans_apply, Path.refl_apply, mulLoop, ContinuousMap.coe_mk, Path.coe_mk']
        split_ifs <;> simp
      rw [heq]
      obtain ⟨Hr⟩ := Path.Homotopic.trans_refl r
      obtain ⟨Hs⟩ := Path.Homotopic.refl_trans s
      refine ⟨{
        toFun := fun z ↦ Hr z * Hs z
        continuous_toFun := Hr.continuous.mul Hs.continuous
        map_zero_left := fun t ↦ by simp [mulLoop]
        map_one_left := fun t ↦ by simp [mulLoop]
        prop' := fun t u hu ↦ by rcases hu with rfl | rfl <;> simp [mulLoop]
      }⟩
    have h_trans_eq_mul' : ∀ (r s : Path (1 : X) 1),
        Path.Homotopic (s.trans r) (mulLoop r s) := fun r s ↦ by
      have heq : s.trans r = mulLoop ((Path.refl 1).trans r) (s.trans (Path.refl 1)) := by
        ext t
        simp only [Path.trans_apply, Path.refl_apply, mulLoop, ContinuousMap.coe_mk, Path.coe_mk']
        split_ifs <;> simp
      rw [heq]
      obtain ⟨Hr⟩ := Path.Homotopic.refl_trans r
      obtain ⟨Hs⟩ := Path.Homotopic.trans_refl s
      refine ⟨{
        toFun := fun z ↦ Hr z * Hs z
        continuous_toFun := Hr.continuous.mul Hs.continuous
        map_zero_left := fun t ↦ by simp [mulLoop]
        map_one_left := fun t ↦ by simp [mulLoop]
        prop' := fun t u hu ↦ by rcases hu with rfl | rfl <;> simp [mulLoop]
      }⟩
    obtain ⟨H⟩ := (h_trans_eq_mul (shift p) (shift q)).trans
      (h_trans_eq_mul' (shift p) (shift q)).symm
    refine ⟨{
      toFun := fun z ↦ x * H z
      continuous_toFun := continuous_const.mul H.continuous
      map_zero_left := fun t ↦ by
        change x * H (0, t) = (p.trans q) t
        have h0 : H (0, t) = ((shift p).trans (shift q)) t := H.apply_zero t
        rw [h0, Path.trans_apply, Path.trans_apply]
        split_ifs <;> simp [shift]
      map_one_left := fun t ↦ by
        change x * H (1, t) = (q.trans p) t
        have h1 : H (1, t) = ((shift q).trans (shift p)) t := H.apply_one t
        rw [h1, Path.trans_apply, Path.trans_apply]
        split_ifs <;> simp [shift]
      prop' := fun t u hu ↦ by
        rcases hu with rfl | rfl <;> simp
    }⟩
  change FundamentalGroup.fromPath (Path.Homotopic.Quotient.trans b.toPath a.toPath) =
    FundamentalGroup.fromPath (Path.Homotopic.Quotient.trans a.toPath b.toPath)
  apply congrArg FundamentalGroup.fromPath
  exact Quot.inductionOn a.toPath fun p ↦
    Quot.inductionOn b.toPath fun q ↦
      Quotient.sound (hmul q p)

/-! ### 4. Linearly orderable spaces have trivial homotopy groups $\pi_n$ ($n \ge 1$) -/

/-- Every linearly orderable topological space has trivial homotopy group `π_n(X, x)` for every
`n ≥ 1` and every basepoint `x : X`. -/
theorem linearlyOrderable_subsingleton_homotopyGroup {X : Type u} [TopologicalSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (x : X) (n : ℕ) [NeZero n] :
    Subsingleton (HomotopyGroup (Fin n) X x) := by
  obtain ⟨o, ho⟩ := hlo
  let _ : LinearOrder X := o
  have : OrderTopology X := ho
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun f g ↦ ?_⟩
  have hconst : ∀ h : GenLoop (Fin n) X x,
      GenLoop.Homotopic h (GenLoop.const : GenLoop (Fin n) X x) := by
    intro h
    have hcomp : IsCompact (univ : Set (Fin n → I)) := isCompact_univ
    have hne : (univ : Set (Fin n → I)).Nonempty := ⟨fun _ ↦ 0, trivial⟩
    obtain ⟨z_m, -, hz_m⟩ := hcomp.exists_isMinOn hne h.val.continuous.continuousOn
    obtain ⟨z_M, -, hz_M⟩ := hcomp.exists_isMaxOn hne h.val.continuous.continuousOn
    let b₀ : Fin n → I := fun _ ↦ 0
    have hb₀_mem : b₀ ∈ Cube.boundary (Fin n) := ⟨⟨0, NeZero.pos n⟩, Or.inl rfl⟩
    have hb₀_val : h b₀ = x := h.property b₀ hb₀_mem
    let seg (p q : Fin n → I) : Path p q :=
      ⟨⟨fun t i ↦ ⟨(1 - (t : ℝ)) * (p i : ℝ) + (t : ℝ) * (q i : ℝ),
          by nlinarith [t.property.1, t.property.2, (p i).property.1, (q i).property.1],
          by nlinarith [t.property.1, t.property.2, (p i).property.2, (q i).property.2]⟩,
        continuous_pi fun i ↦ Continuous.subtype_mk
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)) _⟩,
        by ext i; simp, by ext i; simp⟩
    let α : Path z_m b₀ := seg z_m b₀
    let β : Path b₀ z_M := seg b₀ z_M
    let h_pos : GenLoop (Fin n) X x :=
      ⟨⟨fun y ↦ max (h y) x, h.val.continuous.max continuous_const⟩,
        fun y hy ↦ by
          have hyx : h y = x := h.property y hy
          change max (h y) x = x
          rw [hyx, max_self]⟩
    have h1 : GenLoop.Homotopic h h_pos := by
      refine ⟨{
        toFun := fun p ↦ max (h p.2) (min (h (α p.1)) x)
        continuous_toFun :=
          (h.val.continuous.comp continuous_snd).max
            ((h.val.continuous.comp (α.continuous.comp continuous_fst)).min continuous_const)
        map_zero_left := fun y ↦ by
          change max (h y) (min (h (α 0)) x) = h y
          rw [α.source]
          have hle : h z_m ≤ h y := hz_m trivial
          exact max_eq_left ((min_le_left _ _).trans hle)
        map_one_left := fun y ↦ by
          change max (h y) (min (h (α 1)) x) = max (h y) x
          rw [α.target, hb₀_val, min_self]
        prop' := fun t y hy ↦ by
          have hyx : h y = x := h.property y hy
          change max (h y) (min (h (α t)) x) = h y
          rw [hyx]
          exact max_eq_left (min_le_right _ _)
      }⟩
    have h2 : GenLoop.Homotopic h_pos (GenLoop.const : GenLoop (Fin n) X x) := by
      refine ⟨{
        toFun := fun p ↦ min (h_pos p.2) (max (h (β (σ p.1))) x)
        continuous_toFun :=
          (h_pos.val.continuous.comp continuous_snd).min
            ((h.val.continuous.comp
              (β.continuous.comp (unitInterval.continuous_symm.comp continuous_fst))).max
              continuous_const)
        map_zero_left := fun y ↦ by
          change min (max (h y) x) (max (h (β (σ 0))) x) = max (h y) x
          rw [unitInterval.symm_zero, β.target]
          have hle : h y ≤ h z_M := hz_M trivial
          exact min_eq_left (max_le_max_right x hle)
        map_one_left := fun y ↦ by
          change min (max (h y) x) (max (h (β (σ 1))) x) = x
          rw [unitInterval.symm_one, β.source, hb₀_val, max_self]
          exact min_eq_right (le_max_right _ _)
        prop' := fun t y hy ↦ by
          have hyx : h_pos y = x := h_pos.property y hy
          change min (h_pos y) (max (h (β (σ t))) x) = h_pos y
          rw [hyx]
          exact min_eq_left (le_max_right _ _)
      }⟩
    exact h1.trans h2
  exact Quotient.sound ((hconst f).trans (hconst g).symm)

/-- Every linearly orderable space has abelian fundamental groups. -/
theorem linearlyOrderable_abelianFundamentalGroup {X : Type u} [TopologicalSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    AbelianFundamentalGroupSpace X := by
  refine ⟨fun x _ _ ↦ ?_⟩
  have := linearlyOrderable_subsingleton_homotopyGroup hlo x 1
  have : Subsingleton (FundamentalGroup X x) :=
    (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton
  exact Subsingleton.elim _ _

/-- Every linearly orderable space has torsion-free fundamental groups. -/
theorem linearlyOrderable_torsionFreeFundamentalGroup {X : Type u} [TopologicalSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x _ _ _ _ ↦ ?_⟩
  have := linearlyOrderable_subsingleton_homotopyGroup hlo x 1
  have : Subsingleton (FundamentalGroup X x) :=
    (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton
  exact Subsingleton.elim _ _

/-- Every linearly orderable space is aspherical. -/
theorem linearlyOrderable_aspherical {X : Type u} [TopologicalSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have : NeZero n := ⟨by omega⟩
  exact linearlyOrderable_subsingleton_homotopyGroup hlo x n

/-! ### 5. Spaces containing `βℕ` are not P-spaces or hereditarily paracompact -/

/-- A space containing a topological copy of `βℕ` is not a P-space. -/
theorem containsBetaNat_not_pSpace {X : Type u} [TopologicalSpace X]
    [hB : ContainsBetaNat X] : ¬ PSpace X := by
  intro hP
  obtain ⟨f, hf⟩ := hB.out
  have hP_beta : PSpace (Ultrafilter ℕ) := by
    refine ⟨fun s hs ↦ ?_⟩
    obtain ⟨U, hUo, hUc, rfl⟩ := hs
    have hV : ∀ u ∈ U, ∃ V : Set X, IsOpen V ∧ f ⁻¹' V = u := fun u hu ↦
      hf.isOpen_iff.mp (hUo u hu)
    choose V hVo hVpre using hV
    let W : Set (Set X) := {w | ∃ u, ∃ hu : u ∈ U, w = V u hu}
    have hW_gdelta : IsGδ (⋂₀ W) := by
      refine ⟨W, fun w ⟨u, hu, hw⟩ ↦ hw ▸ hVo u hu, ?_, rfl⟩
      have hsub : W ⊆ (fun u : U ↦ V u.val u.property) '' univ := fun w ⟨u, hu, hw⟩ ↦
        ⟨⟨u, hu⟩, trivial, hw.symm⟩
      have : Countable U := hUc.to_subtype
      exact (countable_univ.image _).mono hsub
    have hW_open : IsOpen (⋂₀ W) := hP.isOpen_of_isGδ (⋂₀ W) hW_gdelta
    have hpre_eq : f ⁻¹' (⋂₀ W) = ⋂₀ U := by
      ext u
      simp only [mem_preimage, mem_sInter, W, mem_ofPred_eq]
      constructor
      · intro h s hs
        rw [← hVpre s hs]
        exact h (V s hs) ⟨s, hs, rfl⟩
      · rintro h w ⟨s, hs, rfl⟩
        have hm := h s hs
        rwa [← hVpre s hs] at hm
    rw [← hpre_eq]
    exact hW_open.preimage hf.continuous
  let S : Set (Ultrafilter ℕ) := ⋂ n : ℕ, ({(pure n : Ultrafilter ℕ)}ᶜ)
  have hS_gdelta : IsGδ S :=
    IsGδ.iInter_of_isOpen fun n ↦ (isClosed_singleton (x := (pure n : Ultrafilter ℕ))).isOpen_compl
  have hS_open : IsOpen S := hP_beta.isOpen_of_isGδ S hS_gdelta
  obtain ⟨u, hu_free⟩ : ∃ u : Ultrafilter ℕ, ∀ n : ℕ, u ≠ pure n := by
    let u : Ultrafilter ℕ := Ultrafilter.of (Filter.cofinite : Filter ℕ)
    refine ⟨u, fun n h ↦ ?_⟩
    have h1 : ({n}ᶜ : Set ℕ) ∈ (Filter.cofinite : Filter ℕ) :=
      (Set.finite_singleton n).compl_mem_cofinite
    have h2 : ({n}ᶜ : Set ℕ) ∈ u := Ultrafilter.of_le _ h1
    rw [h] at h2
    exact h2 rfl
  have huS : u ∈ S := mem_iInter.mpr fun n ↦ hu_free n
  obtain ⟨v, hvS, m, rfl⟩ :=
    Dense.inter_open_nonempty denseRange_pure S hS_open ⟨u, huS⟩
  exact (mem_iInter.mp hvS m) rfl

/-- A space containing a topological copy of `βℕ` is not hereditarily paracompact. -/
theorem containsBetaNat_not_hereditarilyParacompact {X : Type u} [TopologicalSpace X]
    [hB : ContainsBetaNat X] : ¬ HereditarilyParacompactSpace X := by
  intro hHP
  obtain ⟨f, hf⟩ := hB.out
  apply StoneCechNaturals.not_completelyNormalSpace
  rw [completelyNormalSpace_iff_forall_normalSpace]
  intro s
  have hP : ParacompactSpace (f '' s) := hHP.out (f '' s)
  let g : s → f '' s := fun x ↦ ⟨f x.val, mem_image_of_mem f x.property⟩
  let ginv : f '' s → s := fun y ↦
    ⟨Classical.choose y.property, (Classical.choose_spec y.property).1⟩
  have hginv_val : ∀ y : f '' s, f (ginv y).val = y.val :=
    fun y ↦ (Classical.choose_spec y.property).2
  have hleft : Function.LeftInverse ginv g := fun x ↦
    Subtype.ext (hf.injective (hginv_val (g x)))
  have hright : Function.RightInverse ginv g := fun y ↦
    Subtype.ext (hginv_val y)
  have hg_cont : Continuous g := (hf.continuous.comp continuous_subtypeVal).subtype_mk _
  have hginv_cont : Continuous ginv := by
    rw [continuous_induced_rng, hf.continuous_iff]
    have hfg : f ∘ Subtype.val ∘ ginv = Subtype.val := by
      ext y; exact hginv_val y
    rw [hfg]
    exact continuous_subtypeVal
  let e : s ≃ₜ f '' s :=
    { toFun := g, invFun := ginv, left_inv := hleft, right_inv := hright,
      continuous_toFun := hg_cont, continuous_invFun := hginv_cont }
  have : ParacompactSpace s := e.isClosedEmbedding.paracompactSpace
  infer_instance

end TopologyByExample
