/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SigmaProduct.LargeIndex
public import TopologyByExample.Spaces.SigmaProduct.FiniteDiscrete
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05

/-!
# A non-normal topological group of countable tightness (TBE-OP-9145)

Let `S = {⋆} ⊔ ℕ ⊔ ℝ` and let `G` be the subgroup of the power `S → ℤ/2` (product topology) of
the finitely supported elements with an even number of nonzero coordinates. It is a topological
group, and a subspace of the Σ-product of copies of `ℤ/2` over `S`, which has countable tightness,
so it has countable tightness too.

The sets `A = {e⋆ + eᵢ : i ∈ ℕ}` and `B = {e⋆ + eⱼ : j ∈ ℝ}` are disjoint and closed in `G`: a
point in the closure of `A` has coordinate `1` at `⋆`, vanishes on `ℝ` and has at most one
nonzero coordinate in `ℕ`, and parity forces exactly one. They cannot be separated: if `U ⊇ A`
and `V ⊇ B` are open, each `e⋆ + eᵢ` has a cylinder neighbourhood in `U` over a finite set
`Fᵢ` of coordinates, so some `j ∈ ℝ` lies outside every `Fᵢ`; then some `i` lies outside the
finite set `Gⱼ` for `e⋆ + eⱼ`, and `e⋆ + eᵢ + eⱼ + e_{i'}`, with a fresh `i' ∈ ℕ`, lies in both
cylinders, hence in `U ∩ V`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9145

open TopologyByExample.SigmaProduct LargeIndex

/-- The index set `{⋆} ⊔ ℕ ⊔ ℝ`. -/
abbrev S : Type := Option (ℕ ⊕ ℝ)

/-- The generator of the two-element group. -/
def g : Two := Multiplicative.ofAdd 1

/-- The generator is not the identity. -/
theorem g_ne_one : g ≠ 1 := by decide

/-- The generator has order two. -/
theorem g_mul_g : g * g = 1 := by decide

/-- Every element other than the identity is the generator. -/
theorem eq_g {x : Two} (h : x ≠ 1) : x = g := by
  revert x h; decide

/-- The finitely supported elements of `S → ℤ/2` with an even number of nonzero coordinates. -/
def evenGroup : Subgroup (S → Two) where
  carrier := {x | (mulSupport x).Finite ∧ ∏ᶠ s, x s = 1}
  one_mem' := ⟨by simp, by simp⟩
  mul_mem' := fun {x y} hx hy => ⟨(hx.1.union hy.1).subset (mulSupport_mul _ _), by
    change ∏ᶠ s, x s * y s = 1
    rw [finprod_mul_distrib hx.1 hy.1, hx.2, hy.2, one_mul]⟩
  inv_mem' := fun {x} hx => ⟨by
    change (mulSupport x⁻¹).Finite
    rw [mulSupport_inv]; exact hx.1, by
    change ∏ᶠ s, (x s)⁻¹ = 1
    rw [finprod_inv_distrib, hx.2, inv_one]⟩

/-- The witness: the group `evenGroup` with the subspace topology. -/
abbrev Space : Type := evenGroup

/-- The indicator of a finite set of coordinates. -/
def ind (T : Finset S) : S → Two := fun s => if s ∈ T then g else 1

/-- The indicator of an even set of coordinates lies in `evenGroup`. -/
theorem ind_mem {T : Finset S} (hT : Even T.card) : ind T ∈ evenGroup := by
  have hsub : mulSupport (ind T) ⊆ (T : Set S) := fun s hs => by
    by_contra h
    exact hs (ite_eq_right h)
  refine ⟨T.finite_toSet.subset hsub, ?_⟩
  rw [finprod_eq_prod_of_mulSupport_subset _ hsub,
    Finset.prod_congr rfl fun s hs => (show ind T s = g from ite_eq_left hs), Finset.prod_const]
  obtain ⟨k, hk⟩ := hT
  rw [hk, ← two_mul, pow_mul, pow_two, g_mul_g, one_pow]

/-- The point `e⋆ + e_{φ k}` of the witness. -/
def pt {κ : Type*} (φ : κ → S) (hφ : ∀ k, φ k ≠ none) (k : κ) : Space :=
  ⟨ind {none, φ k}, ind_mem (by rw [Finset.card_pair (hφ k).symm]; exact even_two)⟩

/-- The points `e⋆ + e_{φ k}` form a closed set, for `φ` injective avoiding `⋆`. -/
theorem isClosed_range_pt {κ : Type*} {φ : κ → S} (hφ : ∀ k, φ k ≠ none) (hinj : Injective φ) :
    IsClosed (range (pt φ hφ)) := by
  refine isClosed_of_closure_subset fun x hx => ?_
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
    mem_closure_iff_cylinder] at hx
  have h1 : x.val none = g := by
    obtain ⟨_, ⟨_, ⟨k, rfl⟩, rfl⟩, ht⟩ := hx {none}
    rw [← ht none (Finset.mem_singleton_self _)]
    simp [pt, ind]
  have h2 : ∀ s, s ≠ none → s ∉ range φ → x.val s = 1 := by
    intro s hs hsr
    obtain ⟨_, ⟨_, ⟨k, rfl⟩, rfl⟩, ht⟩ := hx {s}
    rw [← ht s (Finset.mem_singleton_self _)]
    have : s ≠ φ k := fun h => hsr ⟨k, h.symm⟩
    simp [pt, ind, hs, this]
  have h3 : ∀ k k', k ≠ k' → x.val (φ k) = 1 ∨ x.val (φ k') = 1 := by
    intro k k' hkk
    obtain ⟨_, ⟨_, ⟨m, rfl⟩, rfl⟩, ht⟩ := hx {φ k, φ k'}
    rw [← ht (φ k) (by simp), ← ht (φ k') (by simp)]
    by_cases hm : k = m
    · subst hm
      right
      simp [pt, ind, hφ k', hinj.ne hkk.symm]
    · left
      simp [pt, ind, hφ k, hinj.ne hm]
  obtain ⟨k, hk⟩ : ∃ k, x.val (φ k) ≠ 1 := by
    by_contra! hall
    have hpar := x.property.2
    rw [finprod_eq_single _ none fun s hs => ?_, h1] at hpar
    · exact g_ne_one hpar
    · by_cases hsr : s ∈ range φ
      · obtain ⟨k, rfl⟩ := hsr
        exact hall k
      · exact h2 s hs hsr
  refine ⟨k, Subtype.ext (funext fun s => ?_)⟩
  change ind {none, φ k} s = x.val s
  by_cases hs : s = none
  · subst hs; simp [ind, h1]
  by_cases hsk : s = φ k
  · subst hsk; simp [ind, eq_g hk]
  have : x.val s = 1 := by
    by_cases hsr : s ∈ range φ
    · obtain ⟨k', rfl⟩ := hsr
      exact (h3 k k' fun h => hsk (h ▸ rfl)).resolve_left hk
    · exact h2 s hs hsr
  simp [ind, hs, hsk, this]


/-- A point of an open set of the witness has a cylinder neighbourhood inside it. -/
theorem exists_cylinder {U : Set Space} (hU : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ F : Finset S, ∀ y : Space, (∀ s ∈ F, y.val s = x.val s) → y ∈ U := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, hFW⟩ := isOpen_pi_iff.1 hW x.val hx
  exact ⟨F, fun y hy => hFW fun s hs => (hy s hs) ▸ (hu s hs).2⟩

/-- The first block of points `e⋆ + eᵢ`, `i ∈ ℕ`. -/
abbrev ptA : ℕ → Space := pt (fun i => some (Sum.inl i)) fun _ => Option.some_ne_none _

/-- The second block of points `e⋆ + eⱼ`, `j ∈ ℝ`. -/
abbrev ptB : ℝ → Space := pt (fun j => some (Sum.inr j)) fun _ => Option.some_ne_none _

/-- The witness is not normal. -/
theorem not_normalSpace : ¬ NormalSpace Space := by
  intro hN
  have hA := isClosed_range_pt (φ := fun i : ℕ => some (Sum.inl i)) (fun _ => Option.some_ne_none _)
    fun _ _ h => Sum.inl_injective (Option.some_injective _ h)
  have hB := isClosed_range_pt (φ := fun j : ℝ => some (Sum.inr j)) (fun _ => Option.some_ne_none _)
    fun _ _ h => Sum.inr_injective (Option.some_injective _ h)
  have hdisj : Disjoint (range ptA) (range ptB) := by
    rw [disjoint_iff_forall_ne]
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    have := congrFun (congrArg Subtype.val h) (some (Sum.inl i))
    simp only [pt, ind, Finset.mem_insert, reduceCtorEq, Finset.mem_singleton, or_true,
      ↓reduceIte, Option.some.injEq, or_self] at this
    exact g_ne_one this
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hdisj
  choose F hF using fun i => exists_cylinder hU (hAU ⟨i, rfl⟩)
  choose G hG using fun j => exists_cylinder hV (hBV ⟨j, rfl⟩)
  have hJ : {j : ℝ | ∃ i, some (Sum.inr j) ∈ F i}.Countable := by
    have : {j : ℝ | ∃ i, some (Sum.inr j) ∈ F i} =
        (fun j : ℝ => (some (Sum.inr j) : S)) ⁻¹' ⋃ i, (F i : Set S) := by
      ext j; simp
    rw [this]
    exact (countable_iUnion fun i => (F i).countable_toSet).preimage
      fun _ _ h => Sum.inr_injective (Option.some_injective _ h)
  obtain ⟨j, hj⟩ : ∃ j, j ∉ {j : ℝ | ∃ i, some (Sum.inr j) ∈ F i} := by
    by_contra! h
    exact Cardinal.not_countable_real (hJ.mono fun j _ => h j)
  simp only [mem_ofPred_eq, not_exists] at hj
  have hfin : ∀ T : Finset S, {i : ℕ | some (Sum.inl i) ∈ T}.Finite := fun T =>
    T.finite_toSet.preimage fun _ _ _ _ h => Sum.inl_injective (Option.some_injective _ h)
  obtain ⟨i, hi⟩ := (hfin (G j)).exists_notMem
  obtain ⟨i', hi'⟩ := ((hfin (G j ∪ F i)).union (finite_singleton i)).exists_notMem
  simp only [mem_union, mem_ofPred_eq, Finset.mem_union, mem_singleton_iff, not_or] at hi hi'
  obtain ⟨⟨hi'G, hi'F⟩, hii'⟩ := hi'
  let T : Finset S := {none, some (Sum.inl i), some (Sum.inr j), some (Sum.inl i')}
  have hT : Even T.card := by
    have : T.card = 4 := by
      simp [T, Finset.card_insert_of_notMem, Ne.symm hii']
    rw [this]; exact ⟨2, rfl⟩
  let z : Space := ⟨ind T, ind_mem hT⟩
  have hzU : z ∈ U := hF i z fun s hs => by
    have h1 : s ≠ some (Sum.inr j) := fun h => hj i (h ▸ hs)
    have h2 : s ≠ some (Sum.inl i') := fun h => hi'F (h ▸ hs)
    simp [z, T, pt, ind, h1, h2]
  have hzV : z ∈ V := hG j z fun s hs => by
    have h1 : s ≠ some (Sum.inl i) := fun h => hi (h ▸ hs)
    have h2 : s ≠ some (Sum.inl i') := fun h => hi'G (h ▸ hs)
    simp [z, T, pt, ind, h1, h2]
  exact hUV.le_bot ⟨hzU, hzV⟩

/-- The witness, seen inside the Σ-product. -/
def toSigma (x : Space) : sigmaProduct S Two := ⟨x.val, x.property.1.countable⟩

/-- The inclusion into the Σ-product is inducing. -/
theorem isInducing_toSigma : IsInducing toSigma :=
  IsInducing.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
    IsInducing.subtypeVal

/-- The witness has countable tightness, as a subspace of the Σ-product. -/
theorem countablyTightSpace : CountablyTightSpace Space := by
  refine ⟨fun A x hx => ?_⟩
  have hfx : toSigma x ∈ closure (toSigma '' A) := by
    rw [isInducing_toSigma.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C', hC'sub, hC'cnt, hfxC'⟩ := CountablyTightSpace.out _ _ hfx
  refine ⟨A ∩ toSigma ⁻¹' C', inter_subset_left, ?_, ?_⟩
  · exact (hC'cnt.preimage (f := toSigma)
      fun a b h => Subtype.ext (congrArg (fun y : sigmaProduct S Two => y.val) h)).mono
        inter_subset_right
  · rw [isInducing_toSigma.closure_eq_preimage_closure_image, mem_preimage]
    have himg : toSigma '' (A ∩ toSigma ⁻¹' C') = C' := by
      refine Subset.antisymm (image_subset_iff.2 inter_subset_right) fun y hy => ?_
      obtain ⟨a, ha, rfl⟩ := hC'sub hy
      exact ⟨a, ⟨ha, hy⟩, rfl⟩
    rwa [himg]

/-- TBE-OP-9145 holds. -/
theorem curated100Frontier9145 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9145 :=
  ⟨Space, inferInstance, ⟨⟨inferInstance, inferInstance⟩⟩, countablyTightSpace, not_normalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9145
