/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GenericPoints
public import Mathlib.Topology.NoetherianSpace

/-!
# A Noetherian space with more branches than points

Use the least height of a full binary tree with more than continuum many
branches. At most continuum many nodes suffice. Adjoin an isolated generic
point and a point whose basic neighbourhoods omit finitely many branches.
Every subset is compact, but a neighbourhood base at the second point must
account for all the branches.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal Set Filter TopologicalSpace

namespace TopologyByExample.WideBranchTree

/-! ### The height and the cardinality of the tree -/

private def large : Set Cardinal.{0} := {c | 𝔠 < 2 ^ c}

/-- The least cardinal whose power set has size strictly above the continuum. -/
def height : Cardinal.{0} :=
  wellFounded_lt.min {c | 𝔠 < 2 ^ c} ⟨𝔠, cantor _⟩

/-- The well-order indexing the levels of the tree. -/
abbrev I := height.ord.ToType

/-- A node at level `i` records the bits at indices at most `i`. -/
abbrev Node := Σ i : I, Set (Iic i)

/-- There are more branches than continuum. -/
theorem branches_large : 𝔠 < #(Set I) := by
  rw [mk_set, mk_ord_toType]
  exact wellFounded_lt.min_mem large ⟨𝔠, cantor _⟩

/-- There are at most continuum many levels. -/
theorem levels_small : #I ≤ 𝔠 := by
  rw [mk_ord_toType]
  exact le_of_not_gt (wellFounded_lt.not_lt_min large (show 𝔠 ∈ large from cantor _))

private theorem levels_infinite : ℵ₀ ≤ #I := by
  by_contra! h
  apply branches_large.not_ge
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero h.le

/-- Every level has size at most the continuum. -/
theorem level_small (i : I) : #(Set (Iic i)) ≤ 𝔠 := by
  have hi := mk_Iic_lt i (by rw [mk_ord_toType, Ordinal.type_toType]) levels_infinite
  rw [mk_ord_toType] at hi
  rw [mk_set]
  exact le_of_not_gt fun h ↦ wellFounded_lt.not_lt_min large h hi

/-- The union of the levels has size at most the continuum. -/
theorem nodes_small : #Node ≤ 𝔠 := by
  rw [Node, mk_sigma]
  exact (sum_le_mk_mul_iSup _).trans
    (mul_le_of_le aleph0_le_continuum levels_small (ciSup_le' level_small))

/-! ### The branch complements -/

/-- The nodes, a point testing the branch complements and an isolated generic point. -/
inductive Space
  /-- The point with a large neighbourhood base. -/
  | p
  /-- The isolated generic point. -/
  | q
  /-- A node of the tree. -/
  | pt (v : Node)

open Space

instance : Nontrivial Space := ⟨p, q, by simp⟩

/-- Adding two points preserves the cardinal bound. -/
theorem cardinality : #Space ≤ 𝔠 := by
  let f : Node ⊕ Bool → Space
    | .inl v => pt v
    | .inr false => p
    | .inr true => q
  have hf : Function.Surjective f := by
    rintro (_ | _ | v)
    · exact ⟨.inr false, rfl⟩
    · exact ⟨.inr true, rfl⟩
    exact ⟨.inl v, rfl⟩
  refine (mk_le_of_surjective hf).trans ?_
  rw [mk_sum, lift_id, lift_id]
  exact add_le_of_le aleph0_le_continuum nodes_small (mk_le_aleph0.trans aleph0_le_continuum)

/-- The node at level `i` on the branch with support `b`. -/
def branch (b : Set I) (i : I) : Space := pt ⟨i, Subtype.val ⁻¹' b⟩

private theorem on_branch {b c : Set I} {i : I} :
    branch b i ∈ range (branch c) ↔ ∀ j ≤ i, j ∈ b ↔ j ∈ c := by
  constructor
  · rintro ⟨k, hk⟩
    have hki : k = i := congrArg Sigma.fst (pt.inj hk)
    subst k
    have he : (Subtype.val : Iic i → I) ⁻¹' c = Subtype.val ⁻¹' b :=
      eq_of_heq (Sigma.mk.inj (pt.inj hk)).2
    intro j hj
    exact Set.ext_iff.mp he.symm ⟨j, hj⟩
  intro h
  refine ⟨i, congrArg (fun s : Set (Iic i) ↦ pt ⟨i, s⟩) ?_⟩
  exact Set.ext fun j ↦ (h j.val j.property).symm

/-- The complement of the union of the branches in a given family. -/
def basic (F : Set (Set I)) : Set Space :=
  {x | ∀ b ∈ F, x ∉ range (branch b)}

private theorem p_mem (F) : p ∈ basic F := by simp [basic, branch]
private theorem q_mem (F) : q ∈ basic F := by simp [basic, branch]

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, x ≠ q → ∃ F : Set (Set I), F.Finite ∧ x ∈ basic F ∧ basic F ⊆ U
  isOpen_univ := fun x _ _ ↦ ⟨∅, finite_empty, by simp [basic], subset_univ _⟩
  isOpen_inter U V hu hv x hx h := by
    obtain ⟨F, hf, hxF, hs⟩ := hu x hx.1 h
    obtain ⟨G, hg, hxG, ht⟩ := hv x hx.2 h
    refine ⟨F ∪ G, hf.union hg, fun b hb ↦ hb.elim (hxF b) (hxG b), fun y hy ↦ ?_⟩
    exact ⟨hs fun b hb ↦ hy b (Or.inl hb), ht fun b hb ↦ hy b (Or.inr hb)⟩
  isOpen_sUnion S hs := by
    rintro x ⟨U, hu, hx⟩ h
    obtain ⟨F, hf, hm, hsub⟩ := hs U hu x hx h
    exact ⟨F, hf, hm, hsub.trans (subset_sUnion_of_mem hu)⟩

private theorem basic_open {F : Set (Set I)} (hf : F.Finite) : IsOpen (basic F) :=
  fun _ hx _ ↦ ⟨F, hf, hx, Subset.rfl⟩

instance : HasIsolatedPoint Space := ⟨q, fun _ hx h ↦ (h hx).elim⟩

instance : HasGenericPoint Space := by
  refine ⟨q, fun x ↦ specializes_iff_forall_open.mpr fun U hu hx ↦ ?_⟩
  by_cases h : x = q
  · exact h ▸ hx
  obtain ⟨F, _, _, hs⟩ := hu x hx h
  exact hs (q_mem F)

/-! ### Compactness of every subset -/

private theorem upward {U : Set Space} (hu : IsOpen U) {b : Set I} {i j : I}
    (hi : branch b i ∈ U) (hij : i ≤ j) : branch b j ∈ U := by
  obtain ⟨F, _, hF, hs⟩ := hu _ hi (by simp [branch])
  refine hs fun c hc hj ↦ hF c hc (on_branch.mpr fun k hk ↦ ?_)
  exact on_branch.mp hj k (hk.trans hij)

private theorem cover_branch {K : Set Space} {ι : Type} {U : ι → Set Space}
    (ho : ∀ a, IsOpen (U a)) (hc : K ⊆ ⋃ a, U a) (a : ι) (b : Set I) :
    ∃ t, K ∩ range (branch b) ⊆ U t := by
  let s := branch b ⁻¹' K
  by_cases h : s.Nonempty
  · obtain ⟨t, ht⟩ := mem_iUnion.mp (hc (wellFounded_lt.min_mem s h))
    refine ⟨t, ?_⟩
    rintro _ ⟨hx, j, rfl⟩
    exact upward (ho t) ht (le_of_not_gt (wellFounded_lt.not_lt_min s hx))
  refine ⟨a, ?_⟩
  rintro _ ⟨hx, j, rfl⟩
  exact (h ⟨j, hx⟩).elim

/-- After one basic open set, finitely many branches remain, and each needs at most
one more cover member. -/
theorem noetherian : NoetherianSpace Space := by
  classical
  refine noetherianSpace_iff_isCompact.mpr fun K ↦ ?_
  by_cases h : K ⊆ {q}
  · exact ((finite_singleton q).subset h).isCompact
  obtain ⟨x, hx, hq⟩ := not_subset.mp h
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hc hx)
  obtain ⟨F, hf, _, hs⟩ := ho a x ha hq
  choose g hg using cover_branch ho hc a
  refine ⟨insert a (hf.image g).toFinset, fun y hy ↦ ?_⟩
  by_cases hm : y ∈ basic F
  · exact mem_iUnion₂.mpr ⟨a, Finset.mem_insert_self _ _, hs hm⟩
  simp only [basic, mem_ofPred_eq, not_forall, not_not] at hm
  obtain ⟨b, hb, hby⟩ := hm
  exact mem_iUnion₂.mpr ⟨g b, Finset.mem_insert_of_mem
    ((hf.image g).mem_toFinset.mpr (mem_image_of_mem _ hb)), hg b ⟨hy, hby⟩⟩

/-! ### A lower bound on the size of any base -/

private def missed (U : Set Space) : Set (Set I) :=
  {b | p ∈ U ∧ ∀ i, branch b i ∉ U}

private theorem finite_missed {U : Set Space} (hu : IsOpen U) : (missed U).Finite := by
  by_cases hp : p ∈ U
  · obtain ⟨F, hf, _, hs⟩ := hu p hp (by simp)
    refine hf.subset fun b hb ↦ ?_
    by_contra h
    have hlate (c : Set I) (hc : c ∈ F) : ∀ᶠ i in atTop, branch b i ∉ range (branch c) := by
      have hne : ¬∀ j, j ∈ b ↔ j ∈ c := fun he ↦ h ((Set.ext he).symm ▸ hc)
      obtain ⟨j, hj⟩ := not_forall.mp hne
      exact (eventually_ge_atTop j).mono fun _ hij he ↦ hj (on_branch.mp he j hij)
    have : Infinite I := aleph0_le_mk_iff.mp levels_infinite
    obtain ⟨i, hi⟩ := ((eventually_all_finite hf).mpr hlate).exists
    exact hb.2 i (hs hi)
  exact finite_empty.subset fun _ h ↦ (hp h.1).elim

/-- The neighbourhoods of `p` in a basis must between them miss each entire branch. -/
theorem not_weight : ¬ WeightAtMostContinuum Space := by
  rintro ⟨B, hb, hcard⟩
  let M (U : B) := missed U.val
  have hall : (⋃ U, M U) = Set.univ := by
    refine eq_univ_of_forall fun b ↦ ?_
    obtain ⟨U, hu, hp, hs⟩ := hb.exists_subset_of_mem_open (p_mem {b})
      (basic_open (finite_singleton _))
    exact mem_iUnion.mpr ⟨⟨U, hu⟩, hp, fun i hi ↦ hs hi b rfl (mem_range_self i)⟩
  have h := (mk_iUnion_le M).trans <| mul_le_of_le aleph0_le_continuum hcard
    (ciSup_le' fun U ↦ (finite_missed (hb.isOpen U.property)).countable.le_aleph0.trans
      aleph0_le_continuum)
  rw [hall, mk_univ] at h
  exact branches_large.not_ge h

end TopologyByExample.WideBranchTree
