/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.FirstCountableGroup
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Orderable topological groups are hereditarily paracompact

Let `G` be a topological group whose topology is the order topology of a linear order. We show that
every subspace of `G` is paracompact.

* If the neighbourhood filter of `1` is countably generated, then `G` is first countable, hence
  pseudometrizable, and so is every subspace.
* Suppose some neighbourhoods `W i` of `1` have an intersection contained in a subgroup `K` that is
  not open. If an interval `[1, b)` with `(1, b)` nonempty lay in every `W i`, then `K` would
  contain a nonempty open set and would be open. So the right "radii" of the `W i` tend to `1`,
  and likewise the left ones: the filter `𝓝[≥] 1` has a basis indexed by the `i`, and so has
  `𝓝[≤] 1` (`exists_nhds_basis_prod`).
* Applied to a sequence of neighbourhoods `T n` with `T (n + 1) * T (n + 1) ⊆ T n`, this shows that
  when `𝓝 1` is not countably generated, every countable intersection of neighbourhoods of `1` is a
  neighbourhood of `1`. Then every neighbourhood of `1` contains an open subgroup.
* Let `κ` be the least cardinality of a family of neighbourhoods of `1` whose intersection is not a
  neighbourhood. Applied to open subgroups inside a family of size `κ`, the second step gives a
  basis at `1` indexed by a set of size `κ`, hence by the initial ordinal of `κ`. Intersecting
  open subgroups along initial segments gives a decreasing well-ordered basis of open subgroups.
* Given such a basis, each point `y` of a subspace `Y` and an open cover of `Y`, take the first
  index `α y` whose coset `y H_{α y}` lies (within `Y`) in a member of the cover. These cosets are
  pairwise disjoint or equal, so they form a disjoint open refinement.

## Main results

* `TopologyByExample.OrderableGroup.hereditarilyParacompactSpace`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal
open scoped Pointwise

universe u

namespace TopologyByExample

namespace OrderableGroup

section Group

variable {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Below any sequence of neighbourhoods of `1` there is a sequence of neighbourhoods of `1` whose
intersection is a subgroup. -/
theorem exists_subgroup_eq_iInter (V : ℕ → Set G) (hV : ∀ n, V n ∈ 𝓝 (1 : G)) :
    ∃ W : ℕ → Set G, (∀ n, W n ∈ 𝓝 (1 : G)) ∧ (∀ n, W n ⊆ V n) ∧
      ∃ K : Subgroup G, (K : Set G) = ⋂ n, W n := by
  have split : ∀ U ∈ 𝓝 (1 : G), ∃ T ∈ 𝓝 (1 : G), T * T ⊆ U := fun U hU ↦ by
    obtain ⟨T, hT, hTU⟩ := exists_nhds_one_split hU
    exact ⟨T, hT, by rintro _ ⟨a, ha, b, hb, rfl⟩; exact hTU a ha b hb⟩
  choose! sp hsp hspU using split
  let T : ℕ → Set G := fun n ↦ Nat.rec (V 0) (fun k Tk ↦ sp (Tk ∩ V (k + 1))) n
  have hT : ∀ n, T n ∈ 𝓝 (1 : G) := by
    intro n
    induction n with
    | zero => exact hV 0
    | succ k ih => exact hsp _ (inter_mem ih (hV (k + 1)))
  have hTT : ∀ n, T (n + 1) * T (n + 1) ⊆ T n ∩ V (n + 1) := fun n ↦
    hspU _ (inter_mem (hT n) (hV (n + 1)))
  have h1 : ∀ n, (1 : G) ∈ T n := fun n ↦ mem_of_mem_nhds (hT n)
  have hsub : ∀ n, T (n + 1) ⊆ T n ∩ V (n + 1) := fun n x hx ↦
    hTT n ⟨x, hx, 1, h1 (n + 1), mul_one x⟩
  have hTV : ∀ n, T n ⊆ V n := by
    intro n
    cases n with
    | zero => exact subset_rfl
    | succ k => exact (hsub k).trans inter_subset_right
  refine ⟨fun n ↦ T n ∩ (T n)⁻¹, fun n ↦ inter_mem (hT n) (inv_mem_nhds_one G (hT n)),
    fun n ↦ inter_subset_left.trans (hTV n), ?_⟩
  refine ⟨{ carrier := ⋂ n, T n ∩ (T n)⁻¹
            mul_mem' := ?_
            one_mem' := ?_
            inv_mem' := ?_ }, rfl⟩
  · intro a b ha hb
    simp only [mem_iInter, mem_inter_iff, Set.mem_inv] at ha hb ⊢
    intro n
    refine ⟨(hTT n ⟨a, (ha (n + 1)).1, b, (hb (n + 1)).1, rfl⟩).1, ?_⟩
    rw [mul_inv_rev]
    exact (hTT n ⟨b⁻¹, (hb (n + 1)).2, a⁻¹, (ha (n + 1)).2, rfl⟩).1
  · simp only [mem_iInter, mem_inter_iff, Set.mem_inv, inv_one]
    exact fun n ↦ ⟨h1 n, h1 n⟩
  · intro a ha
    simp only [mem_iInter, mem_inter_iff, Set.mem_inv, inv_inv] at ha ⊢
    exact fun n ↦ (ha n).symm

/-- If the open subgroups `H i` form a decreasing basis at `1` indexed by a well-order, then every
subspace is ultraparacompact: the first cosets that fit inside members of a cover are pairwise
disjoint or equal. -/
theorem ultraparacompactSpace_of_antitone_basis {ι : Type*} [LinearOrder ι] [WellFoundedLT ι]
    {H : ι → Subgroup G} (hHa : Antitone H) (hHo : ∀ i, IsOpen (H i : Set G))
    (hHb : ∀ s ∈ 𝓝 (1 : G), ∃ i, (H i : Set G) ⊆ s) (S : Set G) : UltraparacompactSpace S := by
  constructor
  intro U hUo hUc
  let I : S → Set ι := fun y ↦ {i | ∃ u ∈ U, ∀ z : S, (y : G)⁻¹ * z ∈ H i → z ∈ u}
  have hI : ∀ y, (I y).Nonempty := by
    intro y
    obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hUc.symm ▸ mem_univ y)
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 (hUo u hu)
    have hmem : (fun g ↦ (y : G) * g) ⁻¹' O ∈ 𝓝 (1 : G) :=
      (continuous_id.const_mul (y : G)).continuousAt.preimage_mem_nhds
        (by simpa using hO.mem_nhds hyu)
    obtain ⟨i, hi⟩ := hHb _ hmem
    exact ⟨i, _, hu, fun z hz ↦ by simpa using hi hz⟩
  let α : S → ι := fun y ↦ wellFounded_lt.min (I y) (hI y)
  have hα : ∀ y, α y ∈ I y := fun y ↦ wellFounded_lt.min_mem _ _
  have hαle : ∀ y i, i ∈ I y → α y ≤ i := fun y i hi ↦
    not_lt.1 (wellFounded_lt.not_lt_min _ hi)
  let block : S → Set S := fun y ↦ {z | (y : G)⁻¹ * z ∈ H (α y)}
  have hcoset : ∀ (x y : S) (i : ι), (y : G)⁻¹ * x ∈ H i →
      ∀ z : S, ((x : G)⁻¹ * z ∈ H i ↔ (y : G)⁻¹ * z ∈ H i) := by
    intro x y i hxy z
    constructor
    · intro h
      simpa [mul_assoc] using (H i).mul_mem hxy h
    · intro h
      simpa [mul_assoc] using (H i).mul_mem ((H i).inv_mem hxy) h
  have hI_iff : ∀ (x y : S) (i : ι), (y : G)⁻¹ * x ∈ H i → (i ∈ I x ↔ i ∈ I y) := by
    intro x y i hxy
    simp only [I, mem_ofPred_eq, hcoset x y i hxy]
  have hblock : ∀ x y : S, x ∈ block y → block x = block y := by
    intro x y hx
    have h1 : α x ≤ α y := hαle x _ ((hI_iff x y _ hx).2 (hα y))
    have h2 : α y ≤ α x := hαle y _ ((hI_iff x y _ (hHa h1 hx)).1 (hα x))
    have he : α x = α y := le_antisymm h1 h2
    ext z
    simp only [block, mem_ofPred_eq, he]
    exact hcoset x y _ hx z
  refine ⟨fun _ ↦ range block, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨y, rfl⟩
    exact (hHo (α y)).preimage (continuous_const.mul continuous_subtypeVal)
  · refine eq_univ_of_forall fun y ↦ mem_sUnion.2 ⟨block y, mem_range_self y, ?_⟩
    change (y : G)⁻¹ * y ∈ H (α y)
    rw [inv_mul_cancel]
    exact one_mem _
  · rintro _ ⟨y, rfl⟩
    obtain ⟨u, hu, hsub⟩ := hα y
    exact ⟨u, hu, fun z hz ↦ hsub z hz⟩
  · intro x
    rintro _ ⟨⟨y, rfl⟩, hxy⟩ _ ⟨⟨y', rfl⟩, hxy'⟩
    rw [← hblock x y hxy, hblock x y' hxy']

end Group

section Order

variable {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LinearOrder G]
  [OrderTopology G]

/-- If the intersection of neighbourhoods `W i` of `1` lies in a subgroup that is not open, then
`𝓝[≥] 1` has a basis indexed by the `i`. -/
theorem exists_nhdsGE_basis {ι : Type*} [Nonempty ι] {W : ι → Set G}
    (hW : ∀ i, W i ∈ 𝓝 (1 : G)) {K : Subgroup G} (hK : ⋂ i, W i ⊆ K)
    (hKo : ¬IsOpen (K : Set G)) :
    ∃ R : ι → Set G, (∀ i, R i ∈ 𝓝[≥] (1 : G)) ∧ ∀ s ∈ 𝓝[≥] (1 : G), ∃ i, R i ⊆ s := by
  by_cases hp : ∀ b, (1 : G) < b → (Ioo 1 b).Nonempty
  · refine ⟨fun i ↦ {x | 1 ≤ x ∧ Icc 1 x ⊆ W i}, fun i ↦ ?_, fun s hs ↦ ?_⟩
    · by_cases hb : ∃ b, (1 : G) < b
      · obtain ⟨b, hb⟩ := hb
        obtain ⟨c, hc, hcW⟩ :=
          (mem_nhdsGE_iff_exists_Ico_subset' hb).1 (mem_nhdsWithin_of_mem_nhds (hW i))
        exact mem_of_superset (Ico_mem_nhdsGE hc) fun x hx ↦
          ⟨hx.1, fun y hy ↦ hcW ⟨hy.1, hy.2.trans_lt hx.2⟩⟩
      · simp only [not_exists, not_lt] at hb
        refine mem_of_superset self_mem_nhdsWithin fun x (hx : 1 ≤ x) ↦ ?_
        obtain rfl := le_antisymm (hb x) hx
        exact ⟨le_rfl, by rw [Icc_self]; exact singleton_subset_iff.2 (mem_of_mem_nhds (hW i))⟩
    · by_cases hb : ∃ b, (1 : G) < b
      · obtain ⟨b', hb'⟩ := hb
        obtain ⟨b, hb1, hbs⟩ := (mem_nhdsGE_iff_exists_Ico_subset' hb').1 hs
        by_contra hcon
        simp only [not_exists] at hcon
        obtain ⟨y, hy⟩ := hp b hb1
        refine hKo (K.isOpen_of_mem_nhds (g := y) (mem_of_superset (isOpen_Ioo.mem_nhds hy)
          fun z hz ↦ hK (mem_iInter.2 fun i ↦ ?_)))
        obtain ⟨x, ⟨hx1, hxW⟩, hxs⟩ := not_subset.1 (hcon i)
        have hbx : b ≤ x := not_lt.1 fun h ↦ hxs (hbs ⟨hx1, h⟩)
        exact hxW ⟨hz.1.le, hz.2.le.trans hbx⟩
      · simp only [not_exists, not_lt] at hb
        refine ⟨Classical.arbitrary ι, fun x hx ↦ ?_⟩
        obtain rfl := le_antisymm (hb x) hx.1
        exact mem_of_mem_nhdsWithin self_mem_Ici hs
  · simp only [not_forall] at hp
    obtain ⟨b, hb, hbe⟩ := hp
    have hsing : Ico (1 : G) b ⊆ {1} := fun x hx ↦ by
      by_contra hx1
      exact hbe ⟨x, lt_of_le_of_ne hx.1 (Ne.symm hx1), hx.2⟩
    exact ⟨fun _ ↦ {1}, fun _ ↦ mem_of_superset (Ico_mem_nhdsGE hb) hsing, fun s hs ↦
      ⟨Classical.arbitrary ι, singleton_subset_iff.2 (mem_of_mem_nhdsWithin self_mem_Ici hs)⟩⟩

/-- If the intersection of neighbourhoods `W i` of `1` lies in a subgroup that is not open, then
`𝓝[≤] 1` has a basis indexed by the `i`. -/
theorem exists_nhdsLE_basis {ι : Type*} [Nonempty ι] {W : ι → Set G}
    (hW : ∀ i, W i ∈ 𝓝 (1 : G)) {K : Subgroup G} (hK : ⋂ i, W i ⊆ K)
    (hKo : ¬IsOpen (K : Set G)) :
    ∃ L : ι → Set G, (∀ i, L i ∈ 𝓝[≤] (1 : G)) ∧ ∀ s ∈ 𝓝[≤] (1 : G), ∃ i, L i ⊆ s := by
  by_cases hp : ∀ a, a < (1 : G) → (Ioo a 1).Nonempty
  · refine ⟨fun i ↦ {x | x ≤ 1 ∧ Icc x 1 ⊆ W i}, fun i ↦ ?_, fun s hs ↦ ?_⟩
    · by_cases hb : ∃ a, a < (1 : G)
      · obtain ⟨a, ha⟩ := hb
        obtain ⟨c, hc, hcW⟩ :=
          (mem_nhdsLE_iff_exists_Ioc_subset' ha).1 (mem_nhdsWithin_of_mem_nhds (hW i))
        exact mem_of_superset (Ioc_mem_nhdsLE hc) fun x hx ↦
          ⟨hx.2, fun y hy ↦ hcW ⟨hx.1.trans_le hy.1, hy.2⟩⟩
      · simp only [not_exists, not_lt] at hb
        refine mem_of_superset self_mem_nhdsWithin fun x (hx : x ≤ 1) ↦ ?_
        obtain rfl := le_antisymm hx (hb x)
        exact ⟨le_rfl, by rw [Icc_self]; exact singleton_subset_iff.2 (mem_of_mem_nhds (hW i))⟩
    · by_cases hb : ∃ a, a < (1 : G)
      · obtain ⟨a', ha'⟩ := hb
        obtain ⟨a, ha1, has⟩ := (mem_nhdsLE_iff_exists_Ioc_subset' ha').1 hs
        by_contra hcon
        simp only [not_exists] at hcon
        obtain ⟨y, hy⟩ := hp a ha1
        refine hKo (K.isOpen_of_mem_nhds (g := y) (mem_of_superset (isOpen_Ioo.mem_nhds hy)
          fun z hz ↦ hK (mem_iInter.2 fun i ↦ ?_)))
        obtain ⟨x, ⟨hx1, hxW⟩, hxs⟩ := not_subset.1 (hcon i)
        have hax : x ≤ a := not_lt.1 fun h ↦ hxs (has ⟨h, hx1⟩)
        exact hxW ⟨hax.trans hz.1.le, hz.2.le⟩
      · simp only [not_exists, not_lt] at hb
        refine ⟨Classical.arbitrary ι, fun x hx ↦ ?_⟩
        obtain rfl := le_antisymm hx.1 (hb x)
        exact mem_of_mem_nhdsWithin self_mem_Iic hs
  · simp only [not_forall] at hp
    obtain ⟨a, ha, hae⟩ := hp
    have hsing : Ioc a (1 : G) ⊆ {1} := fun x hx ↦ by
      by_contra hx1
      exact hae ⟨x, hx.1, lt_of_le_of_ne hx.2 hx1⟩
    exact ⟨fun _ ↦ {1}, fun _ ↦ mem_of_superset (Ioc_mem_nhdsLE ha) hsing, fun s hs ↦
      ⟨Classical.arbitrary ι, singleton_subset_iff.2 (mem_of_mem_nhdsWithin self_mem_Iic hs)⟩⟩

/-- If the intersection of neighbourhoods `W i` of `1` lies in a subgroup that is not open, then
`𝓝 1` has a basis indexed by pairs of indices. -/
theorem exists_nhds_basis_prod {ι : Type*} [Nonempty ι] {W : ι → Set G}
    (hW : ∀ i, W i ∈ 𝓝 (1 : G)) {K : Subgroup G} (hK : ⋂ i, W i ⊆ K)
    (hKo : ¬IsOpen (K : Set G)) :
    ∃ B : ι × ι → Set G, (∀ p, B p ∈ 𝓝 (1 : G)) ∧ ∀ s ∈ 𝓝 (1 : G), ∃ p, B p ⊆ s := by
  obtain ⟨L, hL, hLb⟩ := exists_nhdsLE_basis hW hK hKo
  obtain ⟨R, hR, hRb⟩ := exists_nhdsGE_basis hW hK hKo
  refine ⟨fun p ↦ L p.1 ∪ R p.2, fun p ↦ ?_, fun s hs ↦ ?_⟩
  · rw [← nhdsLE_sup_nhdsGE]
    exact ⟨mem_of_superset (hL p.1) subset_union_left,
      mem_of_superset (hR p.2) subset_union_right⟩
  · rw [← nhdsLE_sup_nhdsGE] at hs
    obtain ⟨i, hi⟩ := hLb s hs.1
    obtain ⟨j, hj⟩ := hRb s hs.2
    exact ⟨(i, j), union_subset hi hj⟩

/-- A family of sets in a filter that is cofinal in it is a basis. -/
theorem hasBasis_of_forall {α ι : Type*} {f : Filter α} {B : ι → Set α} (hB : ∀ p, B p ∈ f)
    (hBb : ∀ s ∈ f, ∃ p, B p ⊆ s) : f.HasBasis (fun _ ↦ True) B :=
  ⟨fun t ↦ ⟨fun ht ↦ let ⟨p, hp⟩ := hBb t ht; ⟨p, trivial, hp⟩,
    fun ⟨p, _, hp⟩ ↦ mem_of_superset (hB p) hp⟩⟩

/-- If `𝓝 1` is not countably generated, countable intersections of neighbourhoods of `1` are
neighbourhoods of `1`. -/
theorem iInter_mem_nhds_one (hc : ¬(𝓝 (1 : G)).IsCountablyGenerated) (V : ℕ → Set G)
    (hV : ∀ n, V n ∈ 𝓝 (1 : G)) : ⋂ n, V n ∈ 𝓝 (1 : G) := by
  by_contra hVn
  obtain ⟨W, hW, hWV, K, hKW⟩ := exists_subgroup_eq_iInter V hV
  have hKo : ¬IsOpen (K : Set G) := fun hKo ↦
    hVn (mem_of_superset (hKo.mem_nhds K.one_mem) (hKW.le.trans (iInter_mono hWV)))
  obtain ⟨B, hB, hBb⟩ := exists_nhds_basis_prod hW hKW.ge hKo
  exact hc (hasBasis_of_forall hB hBb).isCountablyGenerated

/-- If `𝓝 1` is not countably generated, every neighbourhood of `1` contains an open subgroup. -/
theorem exists_isOpen_subgroup_subset (hc : ¬(𝓝 (1 : G)).IsCountablyGenerated) {U : Set G}
    (hU : U ∈ 𝓝 (1 : G)) : ∃ H : Subgroup G, IsOpen (H : Set G) ∧ (H : Set G) ⊆ U := by
  obtain ⟨W, hW, hWU, K, hKW⟩ := exists_subgroup_eq_iInter (fun _ ↦ U) fun _ ↦ hU
  have hK : (K : Set G) ∈ 𝓝 (1 : G) := hKW ▸ iInter_mem_nhds_one hc W hW
  exact ⟨K, K.isOpen_of_mem_nhds hK, hKW.le.trans ((iInter_subset _ 0).trans (hWU 0))⟩

/-- If `𝓝 1` is not countably generated, there is a cardinal `κ ≥ ℵ₀` such that fewer than `κ`
neighbourhoods of `1` always meet in a neighbourhood of `1`, and a basis of `𝓝 1` indexed by a
type of cardinality `κ`. -/
theorem exists_card_basis (hc : ¬(𝓝 (1 : G)).IsCountablyGenerated) :
    ∃ κ : Cardinal.{u}, ℵ₀ ≤ κ ∧
      (∀ F : Set (Set G), (∀ V ∈ F, V ∈ 𝓝 (1 : G)) → #F < κ → ⋂₀ F ∈ 𝓝 (1 : G)) ∧
      ∃ (β : Type u) (B : β → Set G), #β = κ ∧ (∀ p, B p ∈ 𝓝 (1 : G)) ∧
        ∀ s ∈ 𝓝 (1 : G), ∃ p, B p ⊆ s := by
  choose Hs hHso hHsU using fun U (hU : U ∈ 𝓝 (1 : G)) ↦ exists_isOpen_subgroup_subset hc hU
  let S : Set Cardinal.{u} := {c | ∃ F : Set (Set G), (∀ V ∈ F, V ∈ 𝓝 (1 : G)) ∧
    ⋂₀ F ∉ 𝓝 (1 : G) ∧ #F = c}
  have hSne : S.Nonempty := by
    refine ⟨_, (𝓝 (1 : G)).sets, fun V hV ↦ hV, fun hmem ↦ hc ?_, rfl⟩
    have : 𝓝 (1 : G) = 𝓟 (⋂₀ (𝓝 (1 : G)).sets) :=
      le_antisymm (le_principal_iff.2 hmem) fun s hs ↦ mem_principal.2 (sInter_subset_of_mem hs)
    rw [this]
    infer_instance
  obtain ⟨F₀, hF₀, hF₀n, hF₀κ⟩ := csInf_mem hSne
  have hsmall : ∀ F : Set (Set G), (∀ V ∈ F, V ∈ 𝓝 (1 : G)) → #F < sInf S →
      ⋂₀ F ∈ 𝓝 (1 : G) := fun F hF hlt ↦ by
    by_contra h
    exact hlt.not_ge (csInf_le' ⟨F, hF, h, rfl⟩)
  have hinf : ℵ₀ ≤ sInf S := by
    rw [← hF₀κ]
    by_contra h
    exact hF₀n ((sInter_mem (lt_aleph0_iff_set_finite.1 (not_le.1 h))).2 hF₀)
  obtain ⟨V₀, hV₀⟩ : F₀.Nonempty := Set.ne_empty_iff_nonempty.1 fun h ↦ hF₀n (by simp [h])
  have : Nonempty F₀ := ⟨⟨V₀, hV₀⟩⟩
  obtain ⟨B, hB, hBb⟩ := exists_nhds_basis_prod (ι := F₀)
    (W := fun V ↦ (Hs V.val (hF₀ V.val V.property) : Set G))
    (fun V ↦ (hHso _ _).mem_nhds (Hs _ _).one_mem)
    (K := ⨅ V : F₀, Hs V.val (hF₀ V.val V.property)) (by rw [Subgroup.coe_iInf])
    (fun hKo ↦ hF₀n (mem_of_superset (hKo.mem_nhds (one_mem _)) fun x hx ↦
      mem_sInter.2 fun V hV ↦ hHsU V (hF₀ V hV) ((Subgroup.mem_iInf.1 hx) ⟨V, hV⟩)))
  refine ⟨sInf S, hinf, hsmall, F₀ × F₀, B, ?_, hB, hBb⟩
  rw [mk_prod, lift_id, hF₀κ, mul_eq_self hinf]

/-- If `𝓝 1` is not countably generated, `𝓝 1` has a decreasing well-ordered basis of open
subgroups. -/
theorem exists_antitone_basis (hc : ¬(𝓝 (1 : G)).IsCountablyGenerated) :
    ∃ (ι : Type u) (_ : LinearOrder ι) (_ : WellFoundedLT ι) (H : ι → Subgroup G),
      Antitone H ∧ (∀ i, IsOpen (H i : Set G)) ∧ ∀ s ∈ 𝓝 (1 : G), ∃ i, (H i : Set G) ⊆ s := by
  obtain ⟨κ, hinf, hsmall, β, B, hβ, hB, hBb⟩ := exists_card_basis hc
  let ι := κ.ord.ToType
  obtain ⟨e⟩ := Cardinal.eq.1 ((mk_ord_toType κ).trans hβ.symm : #ι = #β)
  choose Hs hHso hHsU using fun U (hU : U ∈ 𝓝 (1 : G)) ↦ exists_isOpen_subgroup_subset hc hU
  let Gi : ι → Subgroup G := fun i ↦ Hs (B (e i)) (hB (e i))
  have hGi : ∀ i, (Gi i : Set G) ⊆ B (e i) := fun i ↦ hHsU _ _
  have hGio : ∀ i, IsOpen (Gi i : Set G) := fun i ↦ hHso _ _
  let H : ι → Subgroup G := fun j ↦ ⨅ (i : ι) (_ : i ≤ j), Gi i
  have hmemH : ∀ j x, x ∈ H j ↔ ∀ i ≤ j, x ∈ Gi i := fun j x ↦ by
    simp only [H, Subgroup.mem_iInf]
  have hIic : ∀ j : ι, #(Iic j) < κ := fun j ↦ by
    rw [← insert_Iio]
    refine mk_insert_le.trans_lt (add_lt_of_lt hinf ?_ (one_lt_aleph0.trans_le hinf))
    have := mk_Iio_lt (α := ι) j (by rw [mk_ord_toType, Ordinal.type_toType])
    rwa [mk_ord_toType] at this
  refine ⟨ι, inferInstance, inferInstance, H, ?_, fun j ↦ ?_, fun s hs ↦ ?_⟩
  · intro j j' h x hx
    exact (hmemH j x).2 fun i hi ↦ (hmemH j' x).1 hx i (hi.trans h)
  · refine (H j).isOpen_of_mem_nhds (g := 1) ?_
    have : (H j : Set G) = ⋂₀ ((fun i ↦ (Gi i : Set G)) '' Iic j) := by
      ext x
      simp only [SetLike.mem_coe, hmemH, sInter_image, mem_iInter, mem_Iic]
    rw [this]
    refine hsmall _ ?_ (mk_image_le.trans_lt (hIic j))
    rintro _ ⟨i, -, rfl⟩
    exact (hGio i).mem_nhds (one_mem _)
  · obtain ⟨p, hp⟩ := hBb s hs
    refine ⟨e.symm p, fun x hx ↦ hp ?_⟩
    have := hGi _ ((hmemH _ x).1 hx _ le_rfl)
    rwa [Equiv.apply_symm_apply] at this

/-- **Orderable topological groups are hereditarily paracompact.** A topological group whose
topology is the order topology of a linear order has every subspace paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace G := by
  by_cases hc : (𝓝 (1 : G)).IsCountablyGenerated
  · have : FirstCountableTopology G :=
      ⟨fun x ↦ by rw [← map_mul_left_nhds_one x]; infer_instance⟩
    have := pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable (G := G)
    refine ⟨fun S ↦ ?_⟩
    let := TopologicalSpace.pseudoMetrizableSpacePseudoMetric S
    infer_instance
  obtain ⟨ι, _, _, H, hHa, hHo, hHb⟩ := exists_antitone_basis hc
  refine ⟨fun S ↦ ?_⟩
  have := ultraparacompactSpace_of_antitone_basis hHa hHo hHb S
  have := strong_of_ultra (X := S)
  exact paracompact_of_strong

end Order

end OrderableGroup

end TopologyByExample
