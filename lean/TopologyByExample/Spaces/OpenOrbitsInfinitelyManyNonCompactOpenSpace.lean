/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Spaces.BoxComposition
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Hausdorff space with infinitely many open orbits and non-compact-open homeomorphism group

The disjoint union of the countable box power of `ℝ` (`BoxRealPower.Space`) with the countable
disjoint union $\bigsqcup_{n \in \mathbb{N}} \mathbb{R}^{\mathrm{IterSet}(n + 2)}$, where
$\mathrm{IterSet}(0) = \mathbb{N}$ and
$\mathrm{IterSet}(k + 1) = \mathrm{Set}(\mathrm{IterSet}(k))$.

Each summand $\mathbb{R}^{\mathrm{IterSet}(n + 2)}$ is a connected Hausdorff topological additive
group of cardinality $\beth_{n + 3}$, while `BoxRealPower.Space` is a homogeneous Hausdorff space
of cardinality $\beth_1 < \beth_3$. Hence every homeomorphism preserves `BoxRealPower.Space` and
each connected component $\mathbb{R}^{\mathrm{IterSet}(n + 2)}$ setwise, so the homeomorphism
orbits are precisely the clopen summands (infinitely many open orbits). Because the homeomorphism
group of `BoxRealPower.Space` embeds into that of the disjoint union in the compact-open topology,
the compact-open topology fails to make the homeomorphism group a topological group.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace

/-- Iterated power set of `ℕ`: `IterSet 0 = ℕ`, `IterSet (k + 1) = Set (IterSet k)`. -/
def IterSet : ℕ → Type
  | 0 => ℕ
  | k + 1 => Set (IterSet k)

private theorem mk_iterSet_lt_succ (k : ℕ) : #(IterSet k) < #(IterSet (k + 1)) := by
  change #(IterSet k) < #(Set (IterSet k))
  rw [Cardinal.mk_set]
  exact Cardinal.cantor _

private theorem mk_iterSet_strictMono : StrictMono (fun k ↦ #(IterSet k)) :=
  strictMono_nat_of_lt_succ mk_iterSet_lt_succ

private theorem aleph0_le_mk_iterSet (k : ℕ) : ℵ₀ ≤ #(IterSet k) := by
  have h0 : #(IterSet 0) = ℵ₀ := Cardinal.mk_nat
  rw [← h0]
  exact mk_iterSet_strictMono.monotone (Nat.zero_le k)

private theorem mk_iterSet_real_arrow (k : ℕ) : #(IterSet k → ℝ) = #(IterSet (k + 1)) := by
  rw [Cardinal.mk_arrow, Cardinal.mk_real, ← Cardinal.two_power_aleph0]
  simp only [Cardinal.lift_id]
  rw [← Cardinal.power_mul,
    Cardinal.mul_eq_right (aleph0_le_mk_iterSet k) (aleph0_le_mk_iterSet k)
      Cardinal.aleph0_ne_zero]
  change (2 : Cardinal) ^ #(IterSet k) = #(Set (IterSet k))
  rw [Cardinal.mk_set]

/-- The `n`-th connected homogeneous summand `IterSet (n + 2) → ℝ`. -/
abbrev RealPow (n : ℕ) : Type := IterSet (n + 2) → ℝ

/-- Carrier of the space: `BoxRealPower.Space ⊕ Σ n : ℕ, RealPow n`. -/
abbrev Point : Type := BoxRealPower.Space ⊕ (Σ n : ℕ, RealPow n)

instance : Nonempty Point := ⟨Sum.inl ⟨0⟩⟩

instance : Nontrivial Point := ⟨⟨Sum.inl ⟨0⟩, Sum.inr ⟨0, 0⟩, by intro h; cases h⟩⟩

/-- `Point` is Hausdorff. -/
theorem t2Space : T2Space Point := by
  have : T2Space BoxRealPower.Space :=
    T2Space.of_injective_continuous (fun _ _ h ↦ BoxRealPower.Space.ext h)
      BoxRealPower.continuous_toProduct
  exact inferInstance

private theorem mk_boxRealPower : #(BoxRealPower.Space) = #(IterSet 1) := by
  have e : BoxRealPower.Space ≃ (ℕ → ℝ) :=
    { toFun := BoxRealPower.Space.coord
      invFun := BoxRealPower.Space.mk
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e]
  exact mk_iterSet_real_arrow 0

private theorem connectedComponent_inr (n : ℕ) (f : RealPow n) :
    connectedComponent (Sum.inr ⟨n, f⟩ : Point) =
      Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n))) := by
  let S : Set Point := Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n)))
  have hSconn : IsPreconnected S :=
    (isPreconnected_univ.image _ continuous_sigmaMk.continuousOn).image _
      continuous_inr.continuousOn
  have hSopen : IsOpen S := by
    rw [isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : Sum.inl ⁻¹' S = ∅ := by ext x; simp [S]
      rw [this]; exact isOpen_empty
    · have : Sum.inr ⁻¹' S = Sigma.mk n '' (univ : Set (RealPow n)) := by
        ext ⟨k, g⟩; simp [S]
      rw [this]
      exact isOpen_sigma_iff.2 fun k ↦ by
        by_cases hk : k = n
        · subst hk; convert isOpen_univ; ext g; simp
        · convert isOpen_empty; ext g; simp [hk]
  have hSclosed : IsClosed S := by
    rw [← isOpen_compl_iff, isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : Sum.inl ⁻¹' Sᶜ = univ := by ext x; simp [S]
      rw [this]; exact isOpen_univ
    · have : Sum.inr ⁻¹' Sᶜ = (Sigma.mk n '' (univ : Set (RealPow n)))ᶜ := by
        ext ⟨k, g⟩; simp [S]
      rw [this]
      exact isOpen_sigma_iff.2 fun k ↦ by
        by_cases hk : k = n
        · subst hk; convert isOpen_empty; ext g; simp
        · convert isOpen_univ; ext g; simp [hk]
  have hmem : (Sum.inr ⟨n, f⟩ : Point) ∈ S := ⟨⟨n, f⟩, ⟨f, mem_univ _, rfl⟩, rfl⟩
  apply Subset.antisymm
  · exact isPreconnected_connectedComponent.subset_left_of_subset_union hSopen
      hSclosed.isOpen_compl disjoint_compl_right (union_compl_self S ▸ subset_univ _)
      ⟨_, mem_connectedComponent, hmem⟩
  · exact hSconn.subset_connectedComponent hmem

private theorem mk_connectedComponent_inr (n : ℕ) (f : RealPow n) :
    #(connectedComponent (Sum.inr ⟨n, f⟩ : Point)) = #(IterSet (n + 3)) := by
  rw [connectedComponent_inr n f]
  have hinj : Injective (fun g : RealPow n ↦ (Sum.inr ⟨n, g⟩ : Point)) :=
    fun _ _ h ↦ by cases h; rfl
  have heq : Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n))) =
      range (fun g : RealPow n ↦ (Sum.inr ⟨n, g⟩ : Point)) := by
    ext p; simp [range]
  rw [heq, Cardinal.mk_range_eq _ hinj]
  exact mk_iterSet_real_arrow (n + 2)

private theorem mk_connectedComponent_inl_le (x : BoxRealPower.Space) :
    #(connectedComponent (Sum.inl x : Point)) ≤ #(IterSet 1) := by
  have hsub : connectedComponent (Sum.inl x : Point) ⊆
      range (Sum.inl : BoxRealPower.Space → Point) :=
    isPreconnected_connectedComponent.subset_left_of_subset_union isOpen_range_inl
      isClosed_range_inl.isOpen_compl disjoint_compl_right
      (union_compl_self _ ▸ subset_univ _)
      ⟨_, mem_connectedComponent, ⟨x, rfl⟩⟩
  calc #(connectedComponent (Sum.inl x : Point))
      ≤ #(range (Sum.inl : BoxRealPower.Space → Point)) := Cardinal.mk_le_mk_of_subset hsub
    _ = #(BoxRealPower.Space) := Cardinal.mk_range_eq Sum.inl Sum.inl_injective
    _ = #(IterSet 1) := mk_boxRealPower

private theorem homeomorph_image_connectedComponent (h : Point ≃ₜ Point) (p : Point) :
    h '' connectedComponent p = connectedComponent (h p) := by
  apply Subset.antisymm
  · exact (isPreconnected_connectedComponent.image _
      h.continuous.continuousOn).subset_connectedComponent ⟨p, mem_connectedComponent, rfl⟩
  · intro y hy
    refine ⟨h.symm y, ?_, h.apply_symm_apply y⟩
    have := (isPreconnected_connectedComponent.image _
      h.symm.continuous.continuousOn).subset_connectedComponent
      ⟨h p, mem_connectedComponent, h.symm_apply_apply p⟩
    exact this ⟨y, hy, rfl⟩

private theorem mk_connectedComponent_homeomorph (h : Point ≃ₜ Point) (p : Point) :
    #(connectedComponent (h p)) = #(connectedComponent p) := by
  rw [← homeomorph_image_connectedComponent h p]
  exact Cardinal.mk_image_eq h.injective

private theorem homeomorph_inr_same_index (h : Point ≃ₜ Point) (n : ℕ) (f : RealPow n) :
    ∃ g : RealPow n, h (Sum.inr ⟨n, f⟩) = Sum.inr ⟨n, g⟩ := by
  have hmk := mk_connectedComponent_homeomorph h (Sum.inr ⟨n, f⟩)
  rw [mk_connectedComponent_inr] at hmk
  cases hval : h (Sum.inr ⟨n, f⟩) with
  | inl y =>
    rw [hval] at hmk
    have hle := mk_connectedComponent_inl_le y
    rw [hmk] at hle
    exact (not_lt_of_ge hle (mk_iterSet_strictMono (by omega : 1 < n + 3))).elim
  | inr p =>
    rcases p with ⟨m, g⟩
    rw [hval, mk_connectedComponent_inr] at hmk
    have hmn : m + 3 = n + 3 := mk_iterSet_strictMono.injective hmk
    have : m = n := by omega
    subst this
    exact ⟨g, rfl⟩

private theorem homeomorph_inl_inl (h : Point ≃ₜ Point) (x : BoxRealPower.Space) :
    ∃ y : BoxRealPower.Space, h (Sum.inl x) = Sum.inl y := by
  cases hval : h (Sum.inl x) with
  | inl y => exact ⟨y, rfl⟩
  | inr p =>
    rcases p with ⟨n, g⟩
    obtain ⟨f, hf⟩ := homeomorph_inr_same_index h.symm n g
    have : (Sum.inl x : Point) = Sum.inr ⟨n, f⟩ := by
      have := congrArg h.symm hval
      rw [h.symm_apply_apply, hf] at this
      exact this
    cases this

/-- Every `Homeo(Point)`-orbit is open (precisely the clopen summands). -/
theorem openOrbitsSpace : OpenOrbitsSpace Point := by
  refine ⟨fun p ↦ ?_⟩
  cases p with
  | inl x =>
    have horb : {q : Point | ∃ h : Point ≃ₜ Point, h (Sum.inl x) = q} =
        range (Sum.inl : BoxRealPower.Space → Point) := by
      ext q
      simp only [mem_ofPred_eq, mem_range]
      constructor
      · rintro ⟨h, rfl⟩
        obtain ⟨y, hy⟩ := homeomorph_inl_inl h x
        exact ⟨y, hy.symm⟩
      · rintro ⟨y, rfl⟩
        refine ⟨Homeomorph.sumCongr (Homeomorph.addRight (y - x)) (Homeomorph.refl _), ?_⟩
        simp [Homeomorph.sumCongr]
    rw [horb]
    exact isOpen_range_inl
  | inr q =>
    rcases q with ⟨n, f⟩
    have horb : {r : Point | ∃ h : Point ≃ₜ Point, h (Sum.inr ⟨n, f⟩) = r} =
        Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n))) := by
      ext r
      simp only [mem_ofPred_eq, mem_image, mem_univ, true_and]
      constructor
      · rintro ⟨h, rfl⟩
        obtain ⟨g, hg⟩ := homeomorph_inr_same_index h n f
        exact ⟨⟨n, g⟩, ⟨g, rfl⟩, hg.symm⟩
      · rintro ⟨_, ⟨g, rfl⟩, rfl⟩
        let e : (Σ k : ℕ, RealPow k) ≃ₜ (Σ k : ℕ, RealPow k) :=
          { toFun := fun ⟨k, u⟩ ↦ ⟨k, if hk : k = n then u + (hk ▸ (g - f)) else u⟩
            invFun := fun ⟨k, u⟩ ↦ ⟨k, if hk : k = n then u - (hk ▸ (g - f)) else u⟩
            left_inv := fun ⟨k, u⟩ ↦ by
              by_cases hk : k = n
              · subst hk; simp
              · simp [hk]
            right_inv := fun ⟨k, u⟩ ↦ by
              by_cases hk : k = n
              · subst hk; simp
              · simp [hk]
            continuous_toFun := continuous_sigma fun k ↦ by
              by_cases hk : k = n
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk.comp (continuous_id.add continuous_const)
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk
            continuous_invFun := continuous_sigma fun k ↦ by
              by_cases hk : k = n
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk.comp (continuous_id.sub continuous_const)
              · simp only [hk, ↓reduceDIte]
                exact continuous_sigmaMk }
        refine ⟨Homeomorph.sumCongr (Homeomorph.refl _) e, ?_⟩
        simp [e, Homeomorph.sumCongr]
    rw [horb, isOpen_sum_iff]
    refine ⟨?_, ?_⟩
    · have : (Sum.inl : BoxRealPower.Space → Point) ⁻¹'
          (Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n)))) = ∅ := by
        ext x; simp
      rw [this]; exact isOpen_empty
    have : (Sum.inr : (Σ k, RealPow k) → Point) ⁻¹'
        (Sum.inr '' (Sigma.mk n '' (univ : Set (RealPow n)))) =
        Sigma.mk n '' (univ : Set (RealPow n)) := by ext ⟨k, g⟩; simp
    rw [this]
    exact isOpen_sigma_iff.2 fun k ↦ by
      by_cases hk : k = n
      · subst hk; convert isOpen_univ; ext g; simp
      · convert isOpen_empty; ext g; simp [hk]

/-- `Point` has infinitely many `Homeo(Point)`-orbits. -/
theorem not_finitelyManyOrbitsSpace : ¬FinitelyManyOrbitsSpace Point := by
  intro h
  have : Finite (Quotient (homeoOrbitSetoid Point)) := h.out
  have hinj : Injective (fun n : ℕ ↦ Quotient.mk (homeoOrbitSetoid Point) (Sum.inr ⟨n, 0⟩)) := by
    intro m n hmn
    obtain ⟨e, he⟩ := Quotient.exact hmn
    obtain ⟨g, hg⟩ := homeomorph_inr_same_index e m 0
    have h1 : (Sum.inr ⟨m, g⟩ : Point) = Sum.inr ⟨n, 0⟩ := hg.symm.trans he
    injection h1 with h2
    injection h2
  have : Finite ℕ := Finite.of_injective _ hinj
  exact _root_.not_finite ℕ

/-- The compact-open topology on `Homeo(Point)` fails to make it a topological group,
inheriting the failure from the clopen summand `BoxRealPower.Space`. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup Point := by
  intro h
  apply BoxRealPower.not_compactOpenHomeoGroup
  let : TopologicalSpace (BoxRealPower.Space ≃ₜ BoxRealPower.Space) :=
    compactOpenHomeoTopology BoxRealPower.Space
  let : TopologicalSpace (Point ≃ₜ Point) := compactOpenHomeoTopology Point
  let lift : (BoxRealPower.Space ≃ₜ BoxRealPower.Space) → (Point ≃ₜ Point) :=
    fun f ↦ Homeomorph.sumCongr f (Homeomorph.refl _)
  have hAind : IsInducing (fun f : BoxRealPower.Space ≃ₜ BoxRealPower.Space ↦ f.toContinuousMap) :=
    .induced _
  have hPind : IsInducing (fun f : Point ≃ₜ Point ↦ f.toContinuousMap) := .induced _
  have hlift_cont : Continuous lift := by
    rw [continuous_iff_continuousAt]
    intro f
    rw [hPind.continuousAt_iff, ContinuousAt, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK U hU hKU
    let KA : Set BoxRealPower.Space := Sum.inl ⁻¹' K
    let UA : Set BoxRealPower.Space := Sum.inl ⁻¹' U
    have hKA : IsCompact KA := Topology.IsClosedEmbedding.inl.isCompact_preimage hK
    have hUA : IsOpen UA := hU.preimage continuous_inl
    have hKUA : MapsTo f KA UA := fun x hx ↦ hKU (by exact hx)
    have hnhds : {g : BoxRealPower.Space ≃ₜ BoxRealPower.Space | MapsTo g KA UA} ∈ 𝓝 f := by
      have hopen : IsOpen {g : C(BoxRealPower.Space, BoxRealPower.Space) | MapsTo g KA UA} :=
        ContinuousMap.isOpen_setOfPred_mapsTo hKA hUA
      exact (hopen.preimage hAind.continuous).mem_nhds hKUA
    filter_upwards [hnhds] with g hg p hp
    cases p with
    | inl x => exact hg hp
    | inr y =>
      have := hKU hp
      simpa [lift, Homeomorph.sumCongr] using this
  have hlift_ind : IsInducing lift := by
    rw [isInducing_iff_nhds]
    intro f
    apply le_antisymm (Filter.tendsto_iff_comap.1 hlift_cont.continuousAt)
    intro S hS
    rw [hAind.nhds_eq_comap, Filter.mem_comap] at hS
    obtain ⟨T, hT, hTS⟩ := hS
    have hT' : ∀ᶠ g : BoxRealPower.Space ≃ₜ BoxRealPower.Space in
        Filter.comap lift (𝓝 (lift f)), g.toContinuousMap ∈ T := by
      have hconv : Filter.Tendsto
          (fun g : BoxRealPower.Space ≃ₜ BoxRealPower.Space ↦ g.toContinuousMap)
          (Filter.comap lift (𝓝 (lift f))) (𝓝 f.toContinuousMap) := by
        rw [ContinuousMap.tendsto_nhds_compactOpen]
        intro K hK U hU hKU
        have hK' : IsCompact (Sum.inl '' K : Set Point) := hK.image continuous_inl
        have hU' : IsOpen (Sum.inl '' U : Set Point) := Topology.IsOpenEmbedding.inl.isOpenMap U hU
        have hKU' : MapsTo (lift f) (Sum.inl '' K) (Sum.inl '' U) := by
          rintro _ ⟨x, hx, rfl⟩
          exact ⟨f x, hKU hx, rfl⟩
        have hmem : {e : Point ≃ₜ Point | MapsTo e (Sum.inl '' K) (Sum.inl '' U)} ∈ 𝓝 (lift f) :=
          ((ContinuousMap.isOpen_setOfPred_mapsTo hK' hU').preimage hPind.continuous).mem_nhds hKU'
        refine Filter.mem_comap.2 ⟨_, hmem, fun g hg x hx ↦ ?_⟩
        obtain ⟨y, hy, heq⟩ := hg ⟨x, hx, rfl⟩
        have : y = g x := Sum.inl_injective heq
        exact this ▸ hy
      exact hconv hT
    exact Filter.mem_of_superset hT' (fun g hg ↦ hTS hg)
  refine ⟨?_, ?_⟩
  · -- `continuous_comp`
    rw [hlift_ind.continuous_iff]
    have hcomp : lift ∘ (fun p : (BoxRealPower.Space ≃ₜ BoxRealPower.Space) ×
        (BoxRealPower.Space ≃ₜ BoxRealPower.Space) ↦ p.1.trans p.2) =
        (fun p : (Point ≃ₜ Point) × (Point ≃ₜ Point) ↦ p.1.trans p.2) ∘
          Prod.map lift lift := by
      funext ⟨f, g⟩
      apply Homeomorph.ext
      intro p
      cases p <;> rfl
    rw [hcomp]
    exact h.continuous_comp.comp (hlift_cont.prodMap hlift_cont)
  · -- `continuous_symm`
    rw [hlift_ind.continuous_iff]
    have hinv : lift ∘ (fun f : BoxRealPower.Space ≃ₜ BoxRealPower.Space ↦ f.symm) =
        (fun e : Point ≃ₜ Point ↦ e.symm) ∘ lift := by
      funext f
      apply Homeomorph.ext
      intro p
      cases p <;> rfl
    rw [hinv]
    exact h.continuous_symm.comp hlift_cont

end TopologyByExample.Spaces.OpenOrbitsInfinitelyManyNonCompactOpenSpace
