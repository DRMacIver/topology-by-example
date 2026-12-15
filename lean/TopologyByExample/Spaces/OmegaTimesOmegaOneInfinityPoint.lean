/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# The space `ω × ω₁` with a point at infinity

For a discrete space `ι`, the space `SatSD.Y ι` is the subspace of `(ω + 1) × A(ι)` (the product of
the one-point compactifications of the discrete spaces `ℕ` and `ι`) consisting of the points
`(n, a)` with `n ∈ ℕ`, `a ∈ ι`, together with the point `(∞, ∞)`. All the points `(n, a)` are
isolated, and a basic neighbourhood of the remaining point `∞` consists of `∞` and the points
`(n, a)` with `n ∉ F`, `a ∉ G`, for finite sets `F ⊆ ℕ`, `G ⊆ ι`. For `ι = ω₁` (with the discrete
topology) this is the space `OmegaTimesOmegaOneInfinityPoint`.

## Main statements

* `TopologyByExample.SatSD.Y.mem_nhds_inf_iff`: the neighbourhoods of `∞`.
* `.embedsInWGroup`: it embeds in a W-group (it is a subspace of a product of Corson compacta).
* `.not_firstCountableTopology`, `.not_separableSpace`, `.not_locallyCompactSpace`.
* `.isGδ_diagonal`: the diagonal is a `G_δ` (given an injection `ι → ℝ`).
* `.monotonicallyNormalSpace`, `.hereditarilyParacompactSpace`.

## Tags

one-point compactification, W-space, almost discrete

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace SatSD

/-- A space in which every point but one is isolated is paracompact. -/
theorem paracompactSpace_of_isOpen_singleton {X : Type*} [TopologicalSpace X] (p : X)
    (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : ParacompactSpace X := by
  classical
  refine ⟨fun α s ho hc ↦ ?_⟩
  obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hc.ge (mem_univ p))
  let v : X → Set X := fun x ↦ if x = p then s a₀ else if x ∈ s a₀ then ∅ else {x}
  refine ⟨X, v, fun x ↦ ?_, ?_, ?_, fun x ↦ ?_⟩
  · by_cases hxp : x = p
    · simp [v, hxp, ho a₀]
    · by_cases hm : x ∈ s a₀ <;> simp [v, hxp, hm, h x hxp]
  · refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
    by_cases hxp : x = p
    · exact ⟨p, by simpa [v, hxp] using ha₀⟩
    · by_cases hm : x ∈ s a₀
      · exact ⟨p, by simpa [v] using hm⟩
      · exact ⟨x, by simp [v, hxp, hm]⟩
  · have hvne : ∀ i, i ≠ p → v i = if i ∈ s a₀ then ∅ else {i} := fun i hi ↦ by simp [v, hi]
    intro x
    by_cases hxp : x = p
    · refine ⟨s a₀, (ho a₀).mem_nhds (hxp ▸ ha₀), (finite_singleton p).subset fun i hi ↦ ?_⟩
      by_contra hip
      obtain ⟨z, hz1, hz2⟩ := hi
      rw [hvne i hip] at hz1
      by_cases hm : i ∈ s a₀
      · simp [hm] at hz1
      · simp only [hm, ite_false, mem_singleton_iff] at hz1
        exact hm (hz1 ▸ hz2)
    · refine ⟨{x}, (h x hxp).mem_nhds rfl, (Set.toFinite {x, p}).subset fun i hi ↦ ?_⟩
      by_contra hip
      simp only [mem_insert_iff, mem_singleton_iff, not_or] at hip
      obtain ⟨z, hz1, hz2⟩ := hi
      rw [mem_singleton_iff] at hz2
      subst hz2
      rw [hvne i hip.2] at hz1
      by_cases hm : i ∈ s a₀
      · simp [hm] at hz1
      · simp only [hm, ite_false, mem_singleton_iff] at hz1
        exact hip.1 hz1.symm
  · by_cases hxp : x = p
    · exact ⟨a₀, by simp [v, hxp]⟩
    · by_cases hm : x ∈ s a₀
      · exact ⟨a₀, by simp [v, hxp, hm]⟩
      · obtain ⟨b, hb⟩ := mem_iUnion.1 (hc.ge (mem_univ x))
        exact ⟨b, by simpa [v, hxp, hm] using hb⟩

/-- A `T₁` space in which every point but one is isolated is monotonically normal. -/
theorem monotonicallyNormalSpace_of_isOpen_singleton {X : Type*} [TopologicalSpace X] [T1Space X]
    (p : X) (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : MonotonicallyNormalSpace X := by
  classical
  refine ⟨⟨fun x U ↦ if x = p then U else {x}, ?_, ?_⟩⟩
  · intro x U hU hx
    by_cases hxp : x = p
    · simp only [hxp, ↓reduceIte]; exact ⟨hU, hxp ▸ hx⟩
    · simp only [hxp, ↓reduceIte]; exact ⟨h x hxp, rfl⟩
  · intro x U hU hx y V hV hy ⟨z, hz1, hz2⟩
    by_cases hxp : x = p <;> by_cases hyp : y = p <;>
      simp only [hxp, hyp, ite_true, ite_false] at hz1 hz2
    · exact Or.inl (hxp ▸ hyp ▸ hy)
    · rw [mem_singleton_iff] at hz2
      exact Or.inr (hz2 ▸ hz1)
    · rw [mem_singleton_iff] at hz1
      exact Or.inl (hz1 ▸ hz2)
    · rw [mem_singleton_iff] at hz1 hz2
      exact Or.inl (hz1 ▸ hz2 ▸ hy)

/-- A space in which every point but one is isolated is hereditarily paracompact: so is every
subspace. -/
theorem hereditarilyParacompactSpace_of_isOpen_singleton {X : Type*} [TopologicalSpace X] (p : X)
    (h : ∀ x, x ≠ p → IsOpen ({x} : Set X)) : HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨q, hq⟩
  · infer_instance
  · let p' : S := if hp : p ∈ S then ⟨p, hp⟩ else ⟨q, hq⟩
    refine paracompactSpace_of_isOpen_singleton p' fun x hx ↦ ?_
    have hne : x.val ≠ p := by
      intro hxp
      by_cases hp : p ∈ S
      · exact hx (Subtype.ext (by simp [p', hp, hxp]))
      · exact hp (hxp ▸ x.property)
    have : ({x} : Set S) = Subtype.val ⁻¹' {x.val} := by
      ext y; simp [Subtype.ext_iff]
    rw [this]
    exact (h x.val hne).preimage continuous_subtypeVal

/-- `ω × ι` with one point at infinity, as a subspace of `(ω + 1) × A(ι)`: the points `(n, a)`
and the point `(∞, ∞)`. -/
abbrev Y (ι : Type) : Type :=
  {p : OnePoint ℕ × OnePoint ι // p.1 = ∞ ↔ p.2 = ∞}

namespace Y

variable {ι : Type} [TopologicalSpace ι] [DiscreteTopology ι]

/-- The point `(n, a)`. -/
def pt (n : ℕ) (a : ι) : Y ι := ⟨((n : OnePoint ℕ), (a : OnePoint ι)), by simp⟩

/-- The point at infinity. -/
def inf : Y ι := ⟨(∞, ∞), by simp⟩

instance : Nonempty (Y ι) := ⟨inf⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem ext_val {y z : Y ι} (h : y.val = z.val) : y = z := Subtype.ext h

omit [DiscreteTopology ι] in
theorem nhds_eq (y : Y ι) : 𝓝 y = comap Subtype.val (𝓝 y.val) :=
  nhds_induced Subtype.val y

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem val_pt (n : ℕ) (a : ι) : (pt n a).val = ((n : OnePoint ℕ), (a : OnePoint ι)) := rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem val_inf : (inf : Y ι).val = (∞, ∞) := rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_injective : Function.Injective (fun p : ℕ × ι ↦ (pt p.1 p.2 : Y ι)) := by
  rintro ⟨n, a⟩ ⟨m, b⟩ h
  have := congrArg Subtype.val h
  simp only [val_pt, Prod.mk.injEq, OnePoint.coe_eq_coe] at this
  simp [this.1, this.2]

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_ne_inf (n : ℕ) (a : ι) : (pt n a : Y ι) ≠ inf := by
  intro h
  have := congrArg Subtype.val h
  simp [val_pt, val_inf] at this

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_inj {n m : ℕ} {a b : ι} : (pt n a : Y ι) = pt m b ↔ n = m ∧ a = b :=
  ⟨fun h ↦ by simpa [val_pt] using congrArg Subtype.val h,
    fun ⟨h1, h2⟩ ↦ by subst h1; subst h2; rfl⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem eq_inf_or_pt (y : Y ι) : y = inf ∨ ∃ n a, y = pt n a := by
  obtain ⟨⟨a, b⟩, h⟩ := y
  induction a using OnePoint.rec with
  | infty =>
    left
    have : b = ∞ := h.1 rfl
    subst this; rfl
  | coe n =>
    induction b using OnePoint.rec with
    | infty => exact absurd (h.2 rfl) (by simp)
    | coe a => right; exact ⟨n, a, rfl⟩

theorem isOpen_singleton_pt (n : ℕ) (a : ι) : IsOpen ({pt n a} : Set (Y ι)) := by
  have : ({pt n a} : Set (Y ι)) = Subtype.val ⁻¹'
      (({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) ×ˢ ({(a : OnePoint ι)} : Set (OnePoint ι))) := by
    ext y
    simp only [mem_singleton_iff, mem_preimage, mem_prod]
    constructor
    · rintro rfl; simp [val_pt]
    · rintro ⟨h1, h2⟩
      exact ext_val (Prod.ext h1 h2)
  rw [this]
  exact ((FortSpaces.isOpen_singleton_coe n).prod (FortSpaces.isOpen_singleton_coe a)).preimage
    continuous_subtypeVal

theorem isOpen_singleton_of_ne {y : Y ι} (h : y ≠ inf) : IsOpen ({y} : Set (Y ι)) := by
  rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩
  · exact absurd rfl h
  · exact isOpen_singleton_pt n a

/-- The neighbourhoods of `∞`. -/
theorem mem_nhds_inf_iff {s : Set (Y ι)} :
    s ∈ 𝓝 (inf : Y ι) ↔
      inf ∈ s ∧ ∃ (F : Finset ℕ) (G : Finset ι), ∀ n, n ∉ F → ∀ a, a ∉ G → pt n a ∈ s := by
  rw [nhds_eq, val_inf, mem_comap, nhds_prod_eq, FortSpaces.nhds_infty_eq_cofinite,
    FortSpaces.nhds_infty_eq_cofinite]
  constructor
  · rintro ⟨t, ht, hts⟩
    obtain ⟨A, hA, B, hB, hAB⟩ := mem_prod_iff.1 ht
    rw [mem_sup, mem_map] at hA hB
    refine ⟨hts (show (inf : Y ι).val ∈ t from hAB ⟨hA.2, hB.2⟩), ?_⟩
    have hFA := mem_cofinite.1 hA.1
    have hGB := mem_cofinite.1 hB.1
    refine ⟨hFA.toFinset, hGB.toFinset, fun n hn a ha ↦ hts ?_⟩
    refine hAB ⟨?_, ?_⟩
    · by_contra h
      exact hn (hFA.mem_toFinset.2 h)
    · by_contra h
      exact ha (hGB.mem_toFinset.2 h)
  · rintro ⟨hinf, F, G, hFG⟩
    refine ⟨(((↑) : ℕ → OnePoint ℕ) '' (F : Set ℕ))ᶜ ×ˢ (((↑) : ι → OnePoint ι) '' (G : Set ι))ᶜ,
      prod_mem_prod ?_ ?_, ?_⟩
    · refine mem_sup.2 ⟨mem_map.2 (mem_cofinite.2 ?_), ?_⟩
      · rw [preimage_compl, compl_compl, OnePoint.coe_injective.preimage_image]
        exact F.finite_toSet
      · simp
    · refine mem_sup.2 ⟨mem_map.2 (mem_cofinite.2 ?_), ?_⟩
      · rw [preimage_compl, compl_compl, OnePoint.coe_injective.preimage_image]
        exact G.finite_toSet
      · simp
    · intro y hy
      rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩
      · exact hinf
      · refine hFG n ?_ a ?_
        · intro hn
          exact hy.1 ⟨n, hn, rfl⟩
        · intro ha
          exact hy.2 ⟨a, ha, rfl⟩


theorem embedsInWGroup : EmbedsInWGroup (Y ι) := by
  have hn : EmbedsInWGroup (OnePoint ℕ) := PointGames.corson_group (h := PointGames.fort)
  have hi : EmbedsInWGroup (OnePoint ι) := PointGames.corson_group (h := PointGames.fort)
  exact EmbedsInWGroup.of_embedding (f := Subtype.val)
    (Topology.IsEmbedding.subtypeVal) (h := EmbedsInWGroup.prod hn hi)

theorem not_firstCountableTopology [Uncountable ι] : ¬ FirstCountableTopology (Y ι) := by
  intro hfc
  obtain ⟨u, hu⟩ := (𝓝 (inf : Y ι)).exists_antitone_basis
  have hG : ∀ k, ∃ (F : Finset ℕ) (G : Finset ι), ∀ n, n ∉ F → ∀ a, a ∉ G → pt n a ∈ u k :=
    fun k ↦ (mem_nhds_inf_iff.1 (hu.mem k)).2
  choose F G hFG using hG
  obtain ⟨β, hβ⟩ : ∃ β : ι, ∀ k, β ∉ G k := by
    by_contra h
    push Not at h
    have hc : (⋃ k, (G k : Set ι)).Countable := countable_iUnion fun k ↦ (G k).countable_toSet
    exact not_countable (α := ι) (countable_univ_iff.1
      (hc.mono fun a _ ↦ by
        obtain ⟨k, hk⟩ := h a
        exact mem_iUnion.2 ⟨k, hk⟩))
  have hs : {y : Y ι | ∀ n, y ≠ pt n β} ∈ 𝓝 (inf : Y ι) := by
    refine mem_nhds_inf_iff.2 ⟨fun n ↦ (pt_ne_inf n β).symm, ∅, {β}, fun n _ a ha m h ↦ ?_⟩
    exact ha (by simpa using (pt_inj.1 h).2)
  obtain ⟨k, hk⟩ := hu.mem_iff.1 hs
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (F k)
  exact hk (hFG k n hn β (hβ k)) n rfl

theorem not_separableSpace [Uncountable ι] : ¬ SeparableSpace (Y ι) := by
  intro hs
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (Y ι)
  have hmem : ∀ p : ℕ × ι, pt p.1 p.2 ∈ D := fun p ↦ by
    obtain ⟨z, hz, hzD⟩ := hDd.inter_open_nonempty _ (isOpen_singleton_pt p.1 p.2) ⟨_, rfl⟩
    rwa [mem_singleton_iff.1 hz] at hzD
  have : Countable D := hDc.to_subtype
  have hc : Countable (ℕ × ι) :=
    Function.Injective.countable (f := fun p ↦ (⟨pt p.1 p.2, hmem p⟩ : D)) fun p q h ↦
      pt_injective (congrArg Subtype.val h)
  exact not_countable (α := ι) (Function.Injective.countable (f := fun a ↦ ((0 : ℕ), a))
    fun a b h ↦ (Prod.ext_iff.1 h).2)

theorem not_locallyCompactSpace [Infinite ι] : ¬ LocallyCompactSpace (Y ι) := by
  classical
  intro h
  obtain ⟨K, hKc, hK⟩ := exists_compact_mem_nhds (inf : Y ι)
  obtain ⟨-, F, G, hFG⟩ := mem_nhds_inf_iff.1 hK
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset F
  let S : Set (Y ι) := {y | ∃ a, a ∉ G ∧ y = pt n a}
  have hSclosed : IsClosed S := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    rcases eq_inf_or_pt y with rfl | ⟨m, b, rfl⟩
    · refine mem_nhds_inf_iff.2 ⟨fun ⟨a, _, h⟩ ↦ pt_ne_inf n a h.symm, {n}, ∅,
        fun m hm a _ ⟨b, _, hb⟩ ↦ hm ?_⟩
      simp only [Finset.mem_singleton]
      exact (pt_inj.1 hb).1
    · exact mem_of_superset ((isOpen_singleton_pt m b).mem_nhds rfl) (by
        rintro _ rfl; exact hy)
  have hSc : IsCompact S := hKc.of_isClosed_subset hSclosed fun y ⟨a, ha, hy⟩ ↦
    hy ▸ hFG n hn a ha
  obtain ⟨t, ht⟩ := hSc.elim_finite_subcover (fun a : ι ↦ ({pt n a} : Set (Y ι)))
    (fun a ↦ isOpen_singleton_pt n a) fun y ⟨a, _, hy⟩ ↦ mem_iUnion.2 ⟨a, by simp [hy]⟩
  obtain ⟨a, ha⟩ := Infinite.exists_notMem_finset (G ∪ t)
  have := ht (show pt n a ∈ S from ⟨a, fun h ↦ ha (Finset.mem_union_left _ h), rfl⟩)
  simp only [mem_iUnion, mem_singleton_iff] at this
  obtain ⟨b, hb, hab⟩ := this
  exact ha (Finset.mem_union_right _ ((pt_inj.1 hab).2 ▸ hb))

theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace (Y ι) :=
  hereditarilyParacompactSpace_of_isOpen_singleton inf fun _ h ↦ isOpen_singleton_of_ne h

theorem monotonicallyNormalSpace : MonotonicallyNormalSpace (Y ι) :=
  monotonicallyNormalSpace_of_isOpen_singleton inf fun _ h ↦ isOpen_singleton_of_ne h

/-- The map `n ↦ 1 / (n + 1)`, with `∞ ↦ 0`. -/
noncomputable def phi (x : OnePoint ℕ) : ℝ := x.elim 0 fun n ↦ 1 / ((n : ℝ) + 1)

theorem phi_nonneg (x : OnePoint ℕ) : 0 ≤ phi x := by
  induction x using OnePoint.rec with
  | infty => simp [phi]
  | coe n => simp only [phi, OnePoint.elim_some]; positivity

theorem phi_coe_pos (n : ℕ) : 0 < phi n := by simp only [phi, OnePoint.elim_some]; positivity

theorem phi_injective : Function.Injective phi := by
  intro x y h
  induction x using OnePoint.rec with
  | infty =>
    induction y using OnePoint.rec with
    | infty => rfl
    | coe m => exact absurd h.symm (phi_coe_pos m).ne'
  | coe n =>
    induction y using OnePoint.rec with
    | infty => exact absurd h (phi_coe_pos n).ne'
    | coe m =>
      simp only [phi, OnePoint.elim_some, one_div, inv_inj] at h
      have : n = m := by exact_mod_cast add_right_cancel h
      rw [this]

theorem continuous_phi : Continuous phi := by
  rw [OnePoint.continuous_iff]
  refine ⟨?_, continuous_of_discreteTopology⟩
  rw [coclosedCompact_eq_cocompact, cocompact_eq_atTop]
  simpa [phi] using tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

/-- The map `a ↦ g a`, with `∞ ↦ 0`. -/
def psi (g : ι → ℝ) (x : OnePoint ι) : ℝ := x.elim 0 g

/-- The continuous injection `Y ι → ℝ × ℝ`, `(n, a) ↦ (1 / (n + 1), g a / (n + 1))`,
`∞ ↦ (0, 0)`. -/
noncomputable def emb (g : ι → ℝ) (y : Y ι) : ℝ × ℝ :=
  (phi y.val.1, phi y.val.1 * psi g y.val.2)

theorem continuous_emb (g : ι → ℝ) (hb : ∀ a, |g a| ≤ 1) : Continuous (emb g) := by
  rw [continuous_iff_continuousAt]
  intro y
  rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩
  · have h1 : Tendsto (fun y : Y ι ↦ phi y.val.1) (𝓝 inf) (𝓝 0) := by
      have hc : ContinuousAt (fun y : Y ι ↦ phi y.val.1) inf :=
        (continuous_phi.comp (continuous_fst.comp continuous_subtypeVal)).continuousAt
      have h0 : phi (inf : Y ι).val.1 = 0 := by simp [val_inf, phi]
      rwa [ContinuousAt, h0] at hc
    have h2 : Tendsto (fun y : Y ι ↦ phi y.val.1 * psi g y.val.2) (𝓝 inf) (𝓝 0) := by
      refine squeeze_zero_norm (fun y ↦ ?_) h1
      rw [norm_mul, Real.norm_of_nonneg (phi_nonneg _)]
      have : ‖psi g y.val.2‖ ≤ 1 := by
        obtain ⟨⟨x, b⟩, hy⟩ := y
        induction b using OnePoint.rec with
        | infty => simp [psi]
        | coe b => simpa [psi] using hb b
      nlinarith [phi_nonneg y.val.1]
    have h0 : emb g (inf : Y ι) = (0, 0) := by simp [emb, val_inf, phi, psi]
    rw [ContinuousAt, h0]
    exact h1.prodMk_nhds h2
  · rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).1 (isOpen_singleton_pt n a)]
    exact tendsto_pure_nhds _ _

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem emb_injective (g : ι → ℝ) (hg : Function.Injective g) : Function.Injective (emb g) := by
  intro y z h
  have h1 : phi y.val.1 = phi z.val.1 := congrArg Prod.fst h
  have h2 : phi y.val.1 * psi g y.val.2 = phi z.val.1 * psi g z.val.2 := congrArg Prod.snd h
  have h3 := phi_injective h1
  rcases eq_inf_or_pt y with rfl | ⟨n, a, rfl⟩ <;> rcases eq_inf_or_pt z with rfl | ⟨m, b, rfl⟩
  · rfl
  · simp [val_inf, val_pt] at h3
  · simp [val_inf, val_pt] at h3
  · simp only [val_pt, OnePoint.coe_eq_coe] at h3
    subst h3
    have hp := phi_coe_pos n
    simp only [val_pt, psi, OnePoint.elim_some] at h2
    have := hg (mul_left_cancel₀ hp.ne' h2)
    rw [this]

/-- The diagonal is a `G_δ` provided `ι` injects into the line (so that the space is
submetrizable). -/
theorem isGδ_diagonal (g : ι → ℝ) (hg : Function.Injective g) (hb : ∀ a, |g a| ≤ 1) :
    IsGδ (Set.diagonal (Y ι)) := by
  have : Set.diagonal (Y ι) =
      Prod.map (emb g) (emb g) ⁻¹' Set.diagonal (ℝ × ℝ) := by
    ext ⟨y, z⟩
    simp [(emb_injective g hg).eq_iff]
  rw [this]
  exact (isClosed_diagonal.isGδ).preimage
    ((continuous_emb g hb).prodMap (continuous_emb g hb))

/-- The basic neighbourhood `N_{F,G}` of `∞`. -/
def nbhd (F : Finset ℕ) (G : Finset ι) : Set (Y ι) :=
  {y | y = inf ∨ ∃ n a, n ∉ F ∧ a ∉ G ∧ y = pt n a}

/-- The entourage `Δ ∪ N_{F,G}²`. -/
def ent (F : Finset ℕ) (G : Finset ι) : Set (Y ι × Y ι) :=
  {p | p.1 = p.2 ∨ (p.1 ∈ nbhd F G ∧ p.2 ∈ nbhd F G)}

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem inf_mem_nbhd (F : Finset ℕ) (G : Finset ι) : (inf : Y ι) ∈ nbhd F G := Or.inl rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem pt_mem_nbhd {F : Finset ℕ} {G : Finset ι} {n : ℕ} {a : ι} :
    (pt n a : Y ι) ∈ nbhd F G ↔ n ∉ F ∧ a ∉ G := by
  constructor
  · rintro (h | ⟨m, b, hm, hb, h⟩)
    · exact absurd h (pt_ne_inf n a)
    · obtain ⟨rfl, rfl⟩ := pt_inj.1 h
      exact ⟨hm, hb⟩
  · rintro ⟨h1, h2⟩
    exact Or.inr ⟨n, a, h1, h2, rfl⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem nbhd_anti {F F' : Finset ℕ} {G G' : Finset ι} (hF : F ⊆ F') (hG : G ⊆ G') :
    nbhd F' G' ⊆ (nbhd F G : Set (Y ι)) := by
  rintro y (h | ⟨n, a, hn, ha, rfl⟩)
  · exact Or.inl h
  · exact Or.inr ⟨n, a, fun h ↦ hn (hF h), fun h ↦ ha (hG h), rfl⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem ent_anti {F F' : Finset ℕ} {G G' : Finset ι} (hF : F ⊆ F') (hG : G ⊆ G') :
    ent F' G' ⊆ (ent F G : Set (Y ι × Y ι)) := by
  rintro p (h | ⟨h1, h2⟩)
  · exact Or.inl h
  · exact Or.inr ⟨nbhd_anti hF hG h1, nbhd_anti hF hG h2⟩

theorem mem_nhds_inf_iff' {s : Set (Y ι)} :
    s ∈ 𝓝 (inf : Y ι) ↔ ∃ (F : Finset ℕ) (G : Finset ι), nbhd F G ⊆ s := by
  rw [mem_nhds_inf_iff]
  constructor
  · rintro ⟨hinf, F, G, h⟩
    refine ⟨F, G, ?_⟩
    rintro y (rfl | ⟨n, a, hn, ha, rfl⟩)
    · exact hinf
    · exact h n hn a ha
  · rintro ⟨F, G, h⟩
    exact ⟨h (inf_mem_nbhd F G), F, G, fun n hn a ha ↦ h (pt_mem_nbhd.2 ⟨hn, ha⟩)⟩

/-- The uniformity of the space, with base the entourages `Δ ∪ N_{F,G}²`. -/
@[instance_reducible]
noncomputable def uniformSpace : UniformSpace (Y ι) where
  toTopologicalSpace := inferInstance
  uniformity := ⨅ p : Finset ℕ × Finset ι, 𝓟 (ent p.1 p.2)
  symm := by
    refine tendsto_iInf.2 fun p ↦ tendsto_principal.2 ?_
    refine mem_iInf_of_mem p (mem_principal.2 ?_)
    rintro ⟨x, y⟩ (h | ⟨h1, h2⟩)
    · exact Or.inl h.symm
    · exact Or.inr ⟨h2, h1⟩
  comp := by
    refine le_iInf fun p ↦ le_principal_iff.2 ?_
    refine mem_of_superset (mem_lift' (mem_iInf_of_mem p (mem_principal_self _))) ?_
    rintro ⟨x, z⟩ ⟨y, (h1 | ⟨h1, h2⟩), (h3 | ⟨h3, h4⟩)⟩
    · exact Or.inl (h1.trans h3)
    · exact Or.inr ⟨h1 ▸ h3, h4⟩
    · exact Or.inr ⟨h1, h3 ▸ h2⟩
    · exact Or.inr ⟨h1, h4⟩
  nhds_eq_comap_uniformity x := by
    classical
    ext s
    have hdir : Directed (· ≥ ·) fun p : Finset ℕ × Finset ι ↦ 𝓟 (ent p.1 p.2) :=
      fun p q ↦ ⟨(p.1 ∪ q.1, p.2 ∪ q.2), principal_mono.2 (ent_anti Finset.subset_union_left
        Finset.subset_union_left), principal_mono.2 (ent_anti Finset.subset_union_right
        Finset.subset_union_right)⟩
    have key : s ∈ 𝓝 x ↔ ∃ p : Finset ℕ × Finset ι, Prod.mk x ⁻¹' ent p.1 p.2 ⊆ s := by
      rcases eq_inf_or_pt x with rfl | ⟨n, a, rfl⟩
      · have : ∀ F G, (Prod.mk (inf : Y ι) ⁻¹' ent F G) = nbhd F G := fun F G ↦ by
          ext y
          constructor
          · rintro (h | ⟨-, h⟩)
            · have h' : (inf : Y ι) = y := h
              exact h' ▸ inf_mem_nbhd F G
            · exact h
          · intro h
            exact Or.inr ⟨inf_mem_nbhd F G, h⟩
        simp only [this]
        rw [mem_nhds_inf_iff']
        exact ⟨fun ⟨F, G, h⟩ ↦ ⟨(F, G), h⟩, fun ⟨p, h⟩ ↦ ⟨p.1, p.2, h⟩⟩
      · constructor
        · intro hs
          refine ⟨({n}, ∅), fun y hy ↦ ?_⟩
          rcases hy with h | ⟨h1, -⟩
          · have h' : (pt n a : Y ι) = y := h
            exact h' ▸ mem_of_mem_nhds hs
          · exact absurd (pt_mem_nbhd.1 h1).1 (by simp)
        · rintro ⟨p, hp⟩
          exact mem_of_superset ((isOpen_singleton_pt n a).mem_nhds rfl) fun y hy ↦
            hp (Or.inl hy.symm)
    rw [key, mem_comap]
    constructor
    · rintro ⟨p, hp⟩
      exact ⟨ent p.1 p.2, mem_iInf_of_mem p (mem_principal_self _), hp⟩
    · rintro ⟨t, ht, hts⟩
      obtain ⟨p, hp⟩ := (mem_iInf_of_directed hdir t).1 ht
      exact ⟨p, fun y hy ↦ hts (hp hy)⟩

open Classical in
/-- The first coordinate of a point, as a finite set. -/
noncomputable def fc (y : Y ι) : Finset ℕ := y.val.1.elim ∅ fun n ↦ {n}

open Classical in
/-- The second coordinate of a point, as a finite set. -/
noncomputable def sc (y : Y ι) : Finset ι := y.val.2.elim ∅ fun a ↦ {a}

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem fc_pt (n : ℕ) (a : ι) : fc (pt n a) = {n} := rfl

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem sc_pt (n : ℕ) (a : ι) : sc (pt n a) = {a} := rfl

open Classical in
/-- The first-coordinate set chosen by the neighbourhood player in round `n`. -/
noncomputable def F₀ (n : ℕ) (h : Fin n → Y ι) : Finset ℕ :=
  Finset.range (n + 1) ∪ Finset.univ.biUnion fun i ↦ fc (h i)

open Classical in
/-- The second-coordinate set chosen by the neighbourhood player in round `n`. -/
noncomputable def G₀ (n : ℕ) (h : Fin n → Y ι) : Finset ι :=
  Finset.univ.biUnion fun i ↦ sc (h i)

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem F₀_succ_subset (s : ℕ → Y ι) (n : ℕ) :
    F₀ n (past s n) ⊆ F₀ (n + 1) (past s (n + 1)) := by
  classical
  intro x hx
  simp only [F₀, Finset.mem_union, Finset.mem_biUnion, Finset.mem_range, Finset.mem_univ,
    true_and, past] at hx ⊢
  rcases hx with hx | ⟨i, hi⟩
  · exact Or.inl (by omega)
  · exact Or.inr ⟨i.castSucc, hi⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem G₀_succ_subset (s : ℕ → Y ι) (n : ℕ) :
    G₀ n (past s n) ⊆ G₀ (n + 1) (past s (n + 1)) := by
  classical
  intro x hx
  simp only [G₀, Finset.mem_biUnion, Finset.mem_univ, true_and, past] at hx ⊢
  obtain ⟨i, hi⟩ := hx
  exact ⟨i.castSucc, hi⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem F₀_mono (s : ℕ → Y ι) : Monotone fun n ↦ F₀ n (past s n) :=
  monotone_nat_of_le_succ (F₀_succ_subset s)

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem G₀_mono (s : ℕ → Y ι) : Monotone fun n ↦ G₀ n (past s n) :=
  monotone_nat_of_le_succ (G₀_succ_subset s)

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem range_subset_F₀ (s : ℕ → Y ι) (n : ℕ) : Finset.range (n + 1) ⊆ F₀ n (past s n) := by
  classical
  exact Finset.subset_union_left

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem fc_subset_F₀ (s : ℕ → Y ι) (k : ℕ) : fc (s k) ⊆ F₀ (k + 1) (past s (k + 1)) := by
  classical
  intro x hx
  simp only [F₀, Finset.mem_union, Finset.mem_biUnion, Finset.mem_univ, true_and, past]
  exact Or.inr ⟨⟨k, Nat.lt_succ_self k⟩, hx⟩

omit [TopologicalSpace ι] [DiscreteTopology ι] in
theorem sc_subset_G₀ (s : ℕ → Y ι) (k : ℕ) : sc (s k) ⊆ G₀ (k + 1) (past s (k + 1)) := by
  classical
  intro x hx
  simp only [G₀, Finset.mem_biUnion, Finset.mem_univ, true_and, past]
  exact ⟨⟨k, Nat.lt_succ_self k⟩, hx⟩

/-- A sequence on which the neighbourhood player's strategy is followed converges. -/
theorem game_win (s : ℕ → Y ι)
    (hs : ∀ n, (s n, s (n + 1)) ∈ ent (F₀ n (past s n)) (G₀ n (past s n))) :
    ∃ x, Tendsto s atTop (𝓝 x) := by
  classical
  by_cases hall : ∀ n, s n ∈ nbhd (F₀ n (past s n)) (G₀ n (past s n))
  · refine ⟨inf, ?_⟩
    rw [tendsto_def]
    intro t ht
    obtain ⟨F, G, hFG⟩ := mem_nhds_inf_iff'.1 ht
    -- the first coordinates
    obtain ⟨K1, hK1⟩ : ∃ K1 : ℕ, ∀ m ∈ F, m < K1 :=
      ⟨F.sup id + 1, fun m hm ↦ Nat.lt_succ_of_le (Finset.le_sup (f := id) hm)⟩
    -- the second coordinates
    have hsub : ∀ β : ι, {k | ∃ m, s k = pt m β}.Subsingleton := by
      intro β k ⟨m, hk⟩ l ⟨m', hl⟩
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · have h1 : β ∈ G₀ (k + 1) (past s (k + 1)) := sc_subset_G₀ s k (by simp [hk, sc_pt])
        have h2 := G₀_mono s (show k + 1 ≤ l by omega) h1
        have := hall l
        rw [hl, pt_mem_nbhd] at this
        exact this.2 h2
      · have h1 : β ∈ G₀ (l + 1) (past s (l + 1)) := sc_subset_G₀ s l (by simp [hl, sc_pt])
        have h2 := G₀_mono s (show l + 1 ≤ k by omega) h1
        have := hall k
        rw [hk, pt_mem_nbhd] at this
        exact this.2 h2
    have hbad : (⋃ β ∈ G, {k | ∃ m, s k = pt m β}).Finite :=
      Set.Finite.biUnion G.finite_toSet fun β _ ↦ (hsub β).finite
    obtain ⟨K2, hK2⟩ := hbad.bddAbove
    refine mem_atTop_sets.2 ⟨max K1 (K2 + 1), fun k hk ↦ hFG ?_⟩
    rcases eq_inf_or_pt (s k) with h | ⟨m, b, h⟩
    · rw [h]; exact inf_mem_nbhd F G
    · rw [h, pt_mem_nbhd]
      have hk' := hall k
      rw [h, pt_mem_nbhd] at hk'
      refine ⟨fun hm ↦ ?_, fun hb ↦ ?_⟩
      · exact hk'.1 (range_subset_F₀ s k (Finset.mem_range.2 (by have := hK1 m hm; omega)))
      · have : k ∈ ⋃ β ∈ G, {k | ∃ m, s k = pt m β} :=
          mem_biUnion hb ⟨m, h⟩
        have := hK2 this
        omega
  · push Not at hall
    obtain ⟨n, hn⟩ := hall
    have hconst : ∀ k, s (n + k) = s n ∧
        s n ∉ nbhd (F₀ (n + k) (past s (n + k))) (G₀ (n + k) (past s (n + k))) := by
      intro k
      induction k with
      | zero => exact ⟨rfl, hn⟩
      | succ k ih =>
        obtain ⟨h1, h2⟩ := ih
        have h3 := hs (n + k)
        rcases h3 with h3 | ⟨h3, -⟩
        · have h3' : s (n + k) = s (n + k + 1) := h3
          refine ⟨?_, fun h ↦ h2 (nbhd_anti (F₀_mono s (Nat.le_succ (n + k)))
            (G₀_mono s (Nat.le_succ (n + k))) h)⟩
          change s (n + k + 1) = s n
          rw [← h3']; exact h1
        · exact absurd (h1 ▸ h3) h2
    refine ⟨s n, tendsto_atTop_of_eventually_const (i₀ := n) fun i hi ↦ ?_⟩
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
    exact (hconst k).1

theorem proximalSpace : ProximalSpace (Y ι) := by
  refine ⟨⟨uniformSpace, rfl, fun n h ↦ ent (F₀ n h) (G₀ n h), fun n h ↦ ?_,
    fun s hs _ _ ↦ game_win s hs⟩⟩
  exact mem_iInf_of_mem (F₀ n h, G₀ n h) (mem_principal_self _)

end Y

/-- `ω₁` with the discrete topology. -/
def DiscreteOmegaOne : Type := OmegaOne

instance : TopologicalSpace DiscreteOmegaOne := ⊥

instance : DiscreteTopology DiscreteOmegaOne := ⟨rfl⟩

instance : Uncountable DiscreteOmegaOne := inferInstanceAs (Uncountable OmegaOne)

/-- The space `(ω × ω₁) ∪ {∞}`: the subspace of `(ω + 1) × A(ω₁)` consisting of the points
`(n, α)` and the point `(∞, ∞)`. -/
abbrev OmegaTimesOmegaOneInfinityPoint : Type := Y DiscreteOmegaOne

namespace OmegaTimesOmegaOneInfinityPoint

theorem exists_injection :
    ∃ g : DiscreteOmegaOne → ℝ, Function.Injective g ∧ ∀ a, |g a| ≤ 1 := by
  have h1 : Cardinal.mk OmegaOne ≤ Cardinal.mk ℝ := by
    rw [Cardinal.mk_real, TopologyByExample.OrdinalCardinalities.omegaOne]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne ℝ).1 h1
  refine ⟨fun a ↦ Real.arctan (e a) / 2, fun a b h ↦ ?_, fun a ↦ ?_⟩
  · exact e.injective (Real.arctan_injective (by simpa using h))
  · have h1 := Real.arctan_lt_pi_div_two (e a)
    have h2 := Real.neg_pi_div_two_lt_arctan (e a)
    have h3 := Real.pi_le_four
    rw [abs_le]
    constructor <;> linarith

/-- The space is Hausdorff. -/
theorem t2Space : T2Space OmegaTimesOmegaOneInfinityPoint := inferInstance

/-- The space embeds in a topological group that is a W-space. -/
theorem embedsInWGroup : EmbedsInWGroup OmegaTimesOmegaOneInfinityPoint :=
  Y.embedsInWGroup

/-- The space is not first countable. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology OmegaTimesOmegaOneInfinityPoint :=
  Y.not_firstCountableTopology

/-- The space is not separable. -/
theorem not_separableSpace : ¬ SeparableSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.not_separableSpace

/-- The space is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace OmegaTimesOmegaOneInfinityPoint :=
  have : Infinite DiscreteOmegaOne := inferInstanceAs (Infinite OmegaOne)
  Y.not_locallyCompactSpace

/-- The diagonal is a `G_δ`. -/
theorem isGδ_diagonal : IsGδ (Set.diagonal OmegaTimesOmegaOneInfinityPoint) := by
  obtain ⟨g, hg, hb⟩ := exists_injection
  exact Y.isGδ_diagonal g hg hb

/-- The space is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace :
    HereditarilyParacompactSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.hereditarilyParacompactSpace

/-- The space is monotonically normal. -/
theorem monotonicallyNormalSpace : MonotonicallyNormalSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.monotonicallyNormalSpace

/-- The space is proximal. -/
theorem proximalSpace : ProximalSpace OmegaTimesOmegaOneInfinityPoint :=
  Y.proximalSpace

end OmegaTimesOmegaOneInfinityPoint

end SatSD

end TopologyByExample
