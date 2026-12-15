/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Algebra.Group.End

/-!
# A separable, countable dense homogeneous space that is not countably metacompact

On the plane `ℝ × ℝ`, call a set *small* if only finitely many of its vertical sections are
infinite, and take as closed sets the small sets and the whole plane.

* A set is dense exactly when it is not small; `ℕ × ℕ` is a countable dense set.
* The complements of the tails `{0} × {k, k + 1, …}` form a countable open cover. A member of an
  open refinement contains only finitely many of the points `(0, k)`, so infinitely many members
  are needed. Each nonempty open set contains all but finitely many points of all but finitely
  many vertical lines, so countably many of them share a point: no open refinement is point-finite.
* A permutation of the plane that carries small sets to small sets in both directions is a
  homeomorphism. This applies to permutations moving vertical lines onto vertical lines, and to
  permutations supported on a small set. With these, every countable dense set `D` is carried onto
  `ℕ × ℕ`: first move the countably many lines carrying infinite sections of `D` onto the lines
  over `ℕ`, and each of these sections onto `ℕ`; the rest of `D` becomes a countable small set `R`
  disjoint from `ℕ × ℕ`, which is then absorbed by a permutation supported on the small set
  `ℕ × {0} ∪ R ∪ ℕ × {c}`, for a suitable `c`.

The space is `TopologyByExample.SectionIdeal.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.SectionIdeal

/-- Two sets with equinumerous complements and equinumerous selves are related by a
permutation. -/
theorem exists_perm_image_eq {α : Type*} {P Q : Set α} (h1 : #P = #Q)
    (h2 : #(Pᶜ : Set α) = #(Qᶜ : Set α)) : ∃ e : Equiv.Perm α, e '' P = Q := by
  classical
  obtain ⟨e⟩ := Cardinal.eq.1 h1
  obtain ⟨f⟩ := Cardinal.eq.1 h2
  refine ⟨Equiv.subtypeCongr e f, ?_⟩
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    simp [Equiv.subtypeCongr, Equiv.sumCompl, hx]
  · intro hy
    refine ⟨e.symm ⟨y, hy⟩, (e.symm ⟨y, hy⟩).property, ?_⟩
    simp [Equiv.subtypeCongr, Equiv.sumCompl, (e.symm ⟨y, hy⟩).property]

/-- A countably infinite set has cardinality `ℵ₀`. -/
theorem mk_eq_aleph0_of {α : Type*} {S : Set α} (hc : S.Countable) (hi : S.Infinite) :
    #S = ℵ₀ := by
  have := hc.to_subtype
  have := hi.to_subtype
  exact Cardinal.mk_eq_aleph0 _

/-- The complement of a countable set of reals has the cardinality of `ℝ`. -/
theorem mk_compl_real {S : Set ℝ} (hS : S.Countable) : #(Sᶜ : Set ℝ) = #ℝ := by
  refine Cardinal.mk_compl_of_infinite S ?_
  have := hS.to_subtype
  rw [Cardinal.mk_real]
  exact (Cardinal.mk_le_aleph0_iff.2 inferInstance).trans_lt Cardinal.aleph0_lt_continuum

/-- Any two countably infinite sets of reals are related by a permutation of `ℝ`. -/
theorem exists_perm_real {A B : Set ℝ} (hA : A.Countable) (hAi : A.Infinite) (hB : B.Countable)
    (hBi : B.Infinite) : ∃ e : Equiv.Perm ℝ, e '' A = B :=
  exists_perm_image_eq ((mk_eq_aleph0_of hA hAi).trans (mk_eq_aleph0_of hB hBi).symm)
    ((mk_compl_real hA).trans (mk_compl_real hB).symm)

/-- Every countable set of reals misses some real. -/
theorem exists_notMem_of_countable {S : Set ℝ} (hS : S.Countable) : ∃ x, x ∉ S := by
  by_contra! h
  exact Cardinal.not_countable_real (hS.mono fun x _ ↦ h x)

/-- The points: the plane. -/
def Space : Type := ℝ × ℝ

/-- The point with coordinates `x` and `y`. -/
def mk (x y : ℝ) : Space := (x, y)

/-- The first coordinate. -/
def fst (p : Space) : ℝ := Prod.fst (α := ℝ) (β := ℝ) p

/-- The second coordinate. -/
def snd (p : Space) : ℝ := Prod.snd (α := ℝ) (β := ℝ) p

/-- The first coordinate of `mk x y` is `x`. -/
@[simp] theorem fst_mk (x y : ℝ) : fst (mk x y) = x := rfl

/-- The second coordinate of `mk x y` is `y`. -/
@[simp] theorem snd_mk (x y : ℝ) : snd (mk x y) = y := rfl

/-- Every point is determined by its coordinates. -/
theorem mk_fst_snd (p : Space) : mk (fst p) (snd p) = p := rfl

/-- Points with the same coordinates are equal. -/
theorem mk_inj {x y x' y' : ℝ} : mk x y = mk x' y' ↔ x = x' ∧ y = y' := Prod.mk_inj

/-- The vertical section of `C` at `x`. -/
def sec (C : Set Space) (x : ℝ) : Set ℝ := {y | mk x y ∈ C}

/-- Small sets: only finitely many vertical sections are infinite. -/
def Small (C : Set Space) : Prop := {x | (sec C x).Infinite}.Finite

/-- Subsets of small sets are small. -/
theorem Small.mono {C D : Set Space} (hD : Small D) (h : C ⊆ D) : Small C :=
  hD.subset fun _ hx ↦ hx.mono fun _ hy ↦ h hy

/-- Unions of two small sets are small. -/
theorem Small.union {C D : Set Space} (hC : Small C) (hD : Small D) : Small (C ∪ D) := by
  refine (Set.Finite.union hC hD).subset fun x hx ↦ ?_
  by_contra h
  rw [mem_union, not_or] at h
  exact hx ((Set.not_infinite.1 h.1).union (Set.not_infinite.1 h.2))

/-- A set with all vertical sections finite is small. -/
theorem small_of_finite_sec {C : Set Space} (h : ∀ x, (sec C x).Finite) : Small C :=
  finite_empty.subset fun x hx ↦ hx (h x)

/-- The plane is not small. -/
theorem not_small_univ : ¬Small univ := fun h ↦
  (Set.infinite_univ (α := ℝ)) (h.subset fun _ _ ↦ Set.infinite_univ)

/-- A set meeting each vertical line in at most one point is small. -/
theorem small_range (f : ℕ → ℝ) (c : ℝ) :
    Small (range fun n : ℕ ↦ mk (f n) c) := by
  refine small_of_finite_sec fun x ↦ (finite_singleton c).subset ?_
  rintro y ⟨n, hn⟩
  exact (mk_inj.1 hn).2.symm

/-- The closed sets. -/
def closedSets : Set (Set Space) := {C | C = univ ∨ Small C}

/-- The topology whose proper closed sets are the small sets. -/
instance : TopologicalSpace Space :=
  TopologicalSpace.ofClosed closedSets (Or.inr (small_of_finite_sec fun _ ↦ finite_empty))
    (fun 𝒞 h𝒞 ↦ by
      by_cases hall : ∀ C ∈ 𝒞, C = univ
      · exact Or.inl (sInter_eq_univ.2 hall)
      push Not at hall
      obtain ⟨C₀, hC₀, hC₀u⟩ := hall
      exact Or.inr (((h𝒞 hC₀).resolve_left hC₀u).mono (sInter_subset_of_mem hC₀)))
    (fun C hC D hD ↦ by
      rcases hC with rfl | hC
      · exact Or.inl (univ_union _)
      rcases hD with rfl | hD
      · exact Or.inl (union_univ _)
      exact Or.inr (hC.union hD))

/-- The closed sets are the whole plane and the small sets. -/
theorem isClosed_iff {C : Set Space} : IsClosed C ↔ C = univ ∨ Small C := by
  rw [← isOpen_compl_iff]
  change Cᶜᶜ ∈ closedSets ↔ _
  rw [compl_compl]
  rfl

/-- Dense sets are exactly the sets that are not small. -/
theorem dense_iff {D : Set Space} : Dense D ↔ ¬Small D := by
  refine ⟨fun hD hs ↦ not_small_univ ?_, fun hs ↦ ?_⟩
  · rw [← hD.closure_eq, (isClosed_iff.2 (Or.inr hs)).closure_eq]
    exact hs
  · rcases isClosed_iff.1 (isClosed_closure (s := D)) with h | h
    · exact dense_iff_closure_eq.2 h
    · exact absurd (h.mono subset_closure) hs

/-- The canonical countable dense set `ℕ × ℕ`. -/
def grid : Set Space := range fun p : ℕ × ℕ ↦ mk p.1 p.2

/-- The canonical set is countable. -/
theorem countable_grid : grid.Countable := countable_range _

/-- The canonical set is not small. -/
theorem not_small_grid : ¬Small grid := by
  refine fun h ↦ (infinite_range_of_injective Nat.cast_injective (β := ℝ)) (h.subset ?_)
  rintro _ ⟨n, rfl⟩
  refine (infinite_range_of_injective Nat.cast_injective (β := ℝ)).mono ?_
  rintro _ ⟨m, rfl⟩
  exact ⟨(n, m), rfl⟩

/-- The plane is separable. -/
theorem separableSpace : SeparableSpace Space :=
  ⟨⟨grid, countable_grid, dense_iff.2 not_small_grid⟩⟩

/-! ### Failure of countable metacompactness -/

/-- The tail `{0} × {n, n + 1, …}`. -/
def tail (n : ℕ) : Set Space := (fun k : ℕ ↦ mk 0 k) '' Ici n

/-- The tails are small. -/
theorem small_tail (n : ℕ) : Small (tail n) := by
  refine (finite_singleton (0 : ℝ)).subset fun x hx ↦ ?_
  obtain ⟨y, ⟨k, -, hk⟩⟩ := hx.nonempty
  exact (mk_inj.1 hk).1.symm

/-- The plane is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space := by
  rintro ⟨h⟩
  obtain ⟨V, hVo, hVc, hVf, hVr⟩ := h (range fun n ↦ (tail n)ᶜ) (countable_range _)
    (by
      rintro _ ⟨n, rfl⟩
      exact (isClosed_iff.2 (Or.inr (small_tail n))).isOpen_compl)
    (by
      refine eq_univ_of_forall fun p ↦ ?_
      by_cases hp : p ∈ tail 0
      · obtain ⟨k, -, rfl⟩ := hp
        refine ⟨_, ⟨k + 1, rfl⟩, ?_⟩
        rintro ⟨j, hj, hjk⟩
        have := Nat.cast_injective (mk_inj.1 hjk).2
        exact absurd hj (by simp only [mem_Ici, not_le, this]; omega)
      · exact ⟨_, ⟨0, rfl⟩, hp⟩)
  -- Each point `(0, k)` lies in some member `v k` of the refinement.
  have hcov : ∀ k : ℕ, ∃ v ∈ V, mk 0 k ∈ v := fun k ↦ by
    have : mk 0 k ∈ ⋃₀ V := hVc ▸ mem_univ _
    simpa using this
  choose v hvV hv using hcov
  -- Each member of the refinement contains only finitely many points `(0, k)`.
  have hfin : ∀ w ∈ V, {k : ℕ | mk 0 k ∈ w}.Finite := fun w hw ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hwn⟩ := hVr w hw
    refine (finite_Iio n).subset fun k hk ↦ ?_
    by_contra hkn
    exact hwn hk ⟨k, mem_Ici.2 (not_lt.1 hkn), rfl⟩
  have hinf : (range v).Infinite := by
    intro hr
    refine Set.infinite_univ (α := ℕ) ((hr.biUnion fun w hw ↦ hfin w ?_).subset fun k _ ↦ ?_)
    · obtain ⟨k, rfl⟩ := hw
      exact hvV k
    · exact mem_biUnion (mem_range_self k) (hv k)
  -- The complement of each `v k` is small.
  have hsmall : ∀ k, Small (v k)ᶜ := fun k ↦ by
    rcases isClosed_iff.1 (hVo _ (hvV k)).isClosed_compl with h | h
    · exact absurd (hv k) (by rw [← compl_compl (v k), h, compl_univ]; exact notMem_empty _)
    · exact h
  obtain ⟨x, hx⟩ := exists_notMem_of_countable
    (countable_iUnion fun k ↦ (hsmall k).countable)
  have hxk : ∀ k, (sec (v k)ᶜ x).Finite := fun k ↦ by
    by_contra h
    exact hx (mem_iUnion.2 ⟨k, h⟩)
  obtain ⟨y, hy⟩ := exists_notMem_of_countable
    (countable_iUnion fun k ↦ (hxk k).countable)
  have hxy : ∀ k, mk x y ∈ v k := fun k ↦ by
    by_contra h
    exact hy (mem_iUnion.2 ⟨k, h⟩)
  refine hinf (((hVf (mk x y)).image Subtype.val).subset ?_)
  rintro _ ⟨k, rfl⟩
  exact ⟨⟨v k, hvV k⟩, hxy k, rfl⟩

/-! ### Countable dense homogeneity -/

/-- Permutations carrying small sets to small sets in both directions are homeomorphisms. -/
def toHomeomorph (h : Equiv.Perm Space) (h1 : ∀ C, Small C → Small (h '' C))
    (h2 : ∀ C, Small C → Small (h.symm '' C)) : Space ≃ₜ Space where
  toEquiv := h
  continuous_toFun := continuous_iff_isClosed.2 fun C hC ↦ by
    change IsClosed (h ⁻¹' C)
    rw [show h ⁻¹' C = h.symm '' C from (h.symm.image_eq_preimage_symm C).symm]
    rcases isClosed_iff.1 hC with rfl | hC
    · rw [image_univ, h.symm.range_eq_univ]
      exact isClosed_univ
    · exact isClosed_iff.2 (Or.inr (h2 C hC))
  continuous_invFun := continuous_iff_isClosed.2 fun C hC ↦ by
    change IsClosed (h.symm ⁻¹' C)
    rw [show h.symm ⁻¹' C = h '' C from (h.image_eq_preimage_symm C).symm]
    rcases isClosed_iff.1 hC with rfl | hC
    · rw [image_univ, h.range_eq_univ]
      exact isClosed_univ
    · exact isClosed_iff.2 (Or.inr (h1 C hC))

/-- The homeomorphism built from a permutation has that permutation as underlying map. -/
theorem coe_toHomeomorph (h : Equiv.Perm Space) (h1 : ∀ C, Small C → Small (h '' C))
    (h2 : ∀ C, Small C → Small (h.symm '' C)) : ⇑(toHomeomorph h h1 h2) = h := rfl

/-- A permutation moving vertical lines onto vertical lines preserves small sets. -/
theorem small_image_of_fibred {h : Equiv.Perm Space} {σ : Equiv.Perm ℝ}
    (hσ : ∀ p, fst (h p) = σ (fst p)) {C : Set Space} (hC : Small C) : Small (h '' C) := by
  refine (hC.image σ).subset fun x' hx' ↦ ⟨σ.symm x', ?_, σ.apply_symm_apply x'⟩
  by_contra hfin
  refine hx' ((Set.not_infinite.1 hfin).image (fun y ↦ snd (h (mk (σ.symm x') y))) |>.subset ?_)
  rintro y' ⟨p, hp, hpy⟩
  have hp1 : fst p = σ.symm x' := by
    rw [σ.eq_symm_apply, ← hσ, hpy, fst_mk]
  refine ⟨snd p, ?_, ?_⟩
  · change mk (σ.symm x') (snd p) ∈ C
    rw [← hp1, mk_fst_snd]
    exact hp
  · change snd (h (mk (σ.symm x') (snd p))) = y'
    rw [← hp1, mk_fst_snd, hpy, snd_mk]

/-- The inverse of a line-preserving permutation preserves lines. -/
theorem fibred_symm {h : Equiv.Perm Space} {σ : Equiv.Perm ℝ}
    (hσ : ∀ p, fst (h p) = σ (fst p)) (q : Space) : fst (h.symm q) = σ.symm (fst q) := by
  rw [σ.eq_symm_apply, ← hσ, h.apply_symm_apply]

/-- A permutation fixing every point outside a small set preserves small sets. -/
theorem small_image_of_support {h : Equiv.Perm Space} {Z : Set Space} (hZ : Small Z)
    (hfix : ∀ p ∉ Z, h p = p) {C : Set Space} (hC : Small C) : Small (h '' C) := by
  refine (hC.union hZ).mono ?_
  rintro _ ⟨p, hp, rfl⟩
  by_cases hpZ : p ∈ Z
  · refine Or.inr ?_
    by_contra hq
    have := h.injective (hfix _ hq)
    rw [this] at hq
    exact hq hpZ
  · exact Or.inl ((hfix p hpZ).symm ▸ hp)

/-- The inverse of a permutation fixing every point outside `Z` fixes them too. -/
theorem symm_fix {h : Equiv.Perm Space} {Z : Set Space} (hfix : ∀ p ∉ Z, h p = p) :
    ∀ p ∉ Z, h.symm p = p := fun p hp ↦ by
  rw [Equiv.symm_apply_eq, hfix p hp]

/-- The preimage in `Z` of a countably infinite subset of `Z` has cardinality `ℵ₀`. -/
theorem mk_preimage_val {Z S : Set Space} (hSZ : S ⊆ Z) (hc : S.Countable) (hi : S.Infinite) :
    #(Subtype.val ⁻¹' S : Set Z) = ℵ₀ := by
  refine mk_eq_aleph0_of (hc.preimage Subtype.val_injective) fun hf ↦ hi ?_
  have := hf.image Subtype.val
  rwa [Subtype.image_preimage_coe, inter_eq_right.2 hSZ] at this

/-- A countable small set disjoint from the grid can be absorbed into it. -/
theorem exists_homeomorph_absorb {R : Set Space} (hRc : R.Countable) (hRs : Small R)
    (hRg : Disjoint R grid) : ∃ H : Space ≃ₜ Space, H '' (grid ∪ R) = grid := by
  classical
  set N : Set ℝ := range (Nat.cast : ℕ → ℝ)
  set E : Set Space := range fun n : ℕ ↦ mk n 0
  obtain ⟨c, hc⟩ := exists_notMem_of_countable ((countable_range (Nat.cast : ℕ → ℝ)).union
    (hRc.image snd))
  set F : Set Space := range fun n : ℕ ↦ mk n c
  have hEg : E ⊆ grid := by
    rintro _ ⟨n, rfl⟩
    exact ⟨(n, 0), by change mk (n : ℝ) ((0 : ℕ) : ℝ) = mk n 0; rw [Nat.cast_zero]⟩
  have hEi : E.Infinite := infinite_range_of_injective fun m n h ↦
    Nat.cast_injective (mk_inj.1 h).1
  have hFi : F.Infinite := infinite_range_of_injective fun m n h ↦
    Nat.cast_injective (mk_inj.1 h).1
  have hFg : Disjoint F grid := by
    rw [disjoint_left]
    rintro _ ⟨n, rfl⟩ ⟨p, hp⟩
    exact hc (Or.inl ⟨p.2, (mk_inj.1 hp).2⟩)
  have hFR : Disjoint F R := by
    rw [disjoint_left]
    rintro _ ⟨n, rfl⟩ hR
    exact hc (Or.inr ⟨_, hR, rfl⟩)
  set Z := E ∪ R ∪ F
  have hZs : Small Z := ((small_range Nat.cast 0).union hRs).union
    (small_range Nat.cast c)
  set P : Set Z := Subtype.val ⁻¹' (E ∪ R)
  set Q : Set Z := Subtype.val ⁻¹' E
  have hP : #P = ℵ₀ := mk_preimage_val subset_union_left ((countable_range _).union hRc)
    (hEi.mono subset_union_left)
  have hQ : #Q = ℵ₀ := mk_preimage_val (subset_union_left.trans subset_union_left)
    (countable_range _) hEi
  have hFEU : Disjoint F (E ∪ R) := disjoint_union_right.2 ⟨hFg.mono_right hEg, hFR⟩
  have hER : Disjoint E R := (hRg.mono_right hEg).symm
  have hPc : Pᶜ = Subtype.val ⁻¹' F := by
    ext ⟨p, hp⟩
    simp only [P, mem_compl_iff, mem_preimage]
    rcases hp with hp | hp
    · exact ⟨fun h ↦ absurd hp h, fun h ↦ (disjoint_left.1 hFEU h hp).elim⟩
    · exact ⟨fun _ ↦ hp, fun _ ↦ disjoint_left.1 hFEU hp⟩
  have hQc : Qᶜ = Subtype.val ⁻¹' (R ∪ F) := by
    ext ⟨p, hp⟩
    simp only [Q, mem_compl_iff, mem_preimage]
    rcases hp with (hp | hp) | hp
    · exact ⟨fun h ↦ absurd hp h, fun h ↦ h.elim (fun h ↦ (disjoint_left.1 hER hp h).elim)
        fun h ↦ (disjoint_left.1 hFEU h (Or.inl hp)).elim⟩
    · exact ⟨fun _ ↦ Or.inl hp, fun _ ↦ disjoint_left.1 hER.symm hp⟩
    · exact ⟨fun _ ↦ Or.inr hp, fun _ h ↦ disjoint_left.1 hFEU hp (Or.inl h)⟩
  have hPc' : #(Pᶜ : Set Z) = ℵ₀ := by
    rw [hPc]
    exact mk_preimage_val subset_union_right (countable_range _) hFi
  have hQc' : #(Qᶜ : Set Z) = ℵ₀ := by
    rw [hQc]
    exact mk_preimage_val (union_subset (subset_union_right.trans subset_union_left)
      subset_union_right) (hRc.union (countable_range _)) (hFi.mono subset_union_right)
  obtain ⟨e, he⟩ := exists_perm_image_eq (hP.trans hQ.symm) (hPc'.trans hQc'.symm)
  set ψ : Equiv.Perm Space := Equiv.Perm.ofSubtype e
  have hfix : ∀ p ∉ Z, ψ p = p := fun p hp ↦ Equiv.Perm.ofSubtype_apply_of_not_mem e hp
  refine ⟨toHomeomorph ψ (fun C hC ↦ small_image_of_support hZs hfix hC)
    (fun C hC ↦ small_image_of_support hZs (symm_fix hfix) hC), ?_⟩
  rw [coe_toHomeomorph]
  ext q
  constructor
  · rintro ⟨p, hp, rfl⟩
    by_cases hpER : p ∈ E ∪ R
    · have hpZ : p ∈ Z := Or.inl hpER
      have : e ⟨p, hpZ⟩ ∈ Q := he ▸ mem_image_of_mem e (show (⟨p, hpZ⟩ : Z) ∈ P from hpER)
      rw [Equiv.Perm.ofSubtype_apply_of_mem e hpZ]
      exact hEg this
    · have hpg : p ∈ grid := hp.resolve_right fun h ↦ hpER (Or.inr h)
      have hpZ : p ∉ Z := by
        rintro (h | h)
        · exact hpER h
        · exact disjoint_left.1 hFg h hpg
      rw [hfix p hpZ]
      exact hpg
  · intro hq
    by_cases hqE : q ∈ E
    · have hqZ : q ∈ Z := Or.inl (Or.inl hqE)
      obtain ⟨w, hw, hwq⟩ : (⟨q, hqZ⟩ : Z) ∈ e '' P := he.symm ▸ hqE
      refine ⟨w, ?_, ?_⟩
      · rcases hw with h | h
        exacts [Or.inl (hEg h), Or.inr h]
      · rw [Equiv.Perm.ofSubtype_apply_coe, hwq]
    · have hqZ : q ∉ Z := by
        rintro ((h | h) | h)
        · exact hqE h
        · exact disjoint_left.1 hRg h hq
        · exact disjoint_left.1 hFg h hq
      exact ⟨q, Or.inl hq, hfix q hqZ⟩

/-- Every countable dense set is carried onto the grid by a homeomorphism. -/
theorem exists_homeomorph_grid {D : Set Space} (hDc : D.Countable) (hD : ¬Small D) :
    ∃ H : Space ≃ₜ Space, H '' D = grid := by
  set I : Set ℝ := {x | (sec D x).Infinite}
  set N : Set ℝ := range (Nat.cast : ℕ → ℝ)
  have hNi : N.Infinite := infinite_range_of_injective Nat.cast_injective
  have hIc : I.Countable := (hDc.image fst).mono fun x hx ↦ by
    obtain ⟨y, hy⟩ := hx.nonempty
    exact ⟨mk x y, hy, rfl⟩
  have hsecc : ∀ x, (sec D x).Countable := fun x ↦
    (hDc.image snd).mono fun y (hy : y ∈ sec D x) ↦ (⟨mk x y, hy, rfl⟩ : y ∈ snd '' D)
  obtain ⟨σ, hσ⟩ := exists_perm_real hIc hD (countable_range _) hNi
  have hτ : ∀ x, ∃ τ : Equiv.Perm ℝ, x ∈ I → τ '' sec D x = N := fun x ↦ by
    by_cases hx : x ∈ I
    · obtain ⟨τ, hτ⟩ := exists_perm_real (hsecc x) hx (countable_range _) hNi
      exact ⟨τ, fun _ ↦ hτ⟩
    · exact ⟨1, fun h ↦ absurd h hx⟩
  choose τ hτ using hτ
  set φ : Equiv.Perm Space := Equiv.prodShear σ τ
  have hφ : ∀ p, fst (φ p) = σ (fst p) := fun _ ↦ rfl
  have hφmk : ∀ x y, φ (mk x y) = mk (σ x) (τ x y) := fun _ _ ↦ rfl
  set Φ := toHomeomorph φ (fun C hC ↦ small_image_of_fibred hφ hC)
    (fun C hC ↦ small_image_of_fibred (fibred_symm hφ) hC)
  set R : Set Space := φ '' {p ∈ D | fst p ∉ I}
  have hRs : Small R := small_image_of_fibred hφ (small_of_finite_sec fun x ↦ by
    by_cases hx : x ∈ I
    · exact finite_empty.subset fun y hy ↦ hy.2 hx
    · exact (Set.not_infinite.1 hx).subset fun y hy ↦ hy.1)
  have hRg : Disjoint R grid := by
    rw [disjoint_left]
    rintro _ ⟨p, ⟨-, hpI⟩, rfl⟩ ⟨⟨m, n⟩, hmn⟩
    have h1 : σ (fst p) ∈ σ '' I := by
      rw [hσ]
      exact ⟨m, by rw [← hφ, ← hmn]; rfl⟩
    obtain ⟨x, hx, hxp⟩ := h1
    exact hpI (σ.injective hxp ▸ hx)
  have hΦD : Φ '' D = grid ∪ R := by
    rw [coe_toHomeomorph]
    ext q
    constructor
    · rintro ⟨p, hp, rfl⟩
      by_cases hpI : fst p ∈ I
      · refine Or.inl ?_
        have hm : σ (fst p) ∈ σ '' I := mem_image_of_mem σ hpI
        rw [hσ] at hm
        obtain ⟨m, hm⟩ := hm
        have hn : τ (fst p) (snd p) ∈ τ (fst p) '' sec D (fst p) :=
          mem_image_of_mem _ (show snd p ∈ sec D (fst p) from hp)
        rw [hτ _ hpI] at hn
        obtain ⟨n, hn⟩ := hn
        exact ⟨(m, n), by rw [← mk_fst_snd p, hφmk, ← hm, ← hn]⟩
      · exact Or.inr ⟨p, ⟨hp, hpI⟩, rfl⟩
    · rintro (⟨⟨m, n⟩, rfl⟩ | ⟨p, ⟨hp, -⟩, rfl⟩)
      · have hm : (m : ℝ) ∈ σ '' I := by
          rw [hσ]
          exact ⟨m, rfl⟩
        obtain ⟨x, hx, hxm⟩ := hm
        have hn : (n : ℝ) ∈ τ x '' sec D x := by
          rw [hτ x hx]
          exact ⟨n, rfl⟩
        obtain ⟨y, hy, hyn⟩ := hn
        exact ⟨mk x y, hy, by rw [hφmk, hxm, hyn]⟩
      · exact ⟨p, hp, rfl⟩
  obtain ⟨Ψ, hΨ⟩ := exists_homeomorph_absorb ((hDc.mono (sep_subset D _)).image φ) hRs hRg
  exact ⟨Φ.trans Ψ, by rw [show ⇑(Φ.trans Ψ) = Ψ ∘ Φ from rfl, image_comp, hΦD, hΨ]⟩

/-- The plane is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace Space := by
  refine ⟨fun D₁ D₂ h1c h1d h2c h2d ↦ ?_⟩
  obtain ⟨H₁, hH₁⟩ := exists_homeomorph_grid h1c (dense_iff.1 h1d)
  obtain ⟨H₂, hH₂⟩ := exists_homeomorph_grid h2c (dense_iff.1 h2d)
  refine ⟨H₁.trans H₂.symm, ?_⟩
  rw [show ⇑(H₁.trans H₂.symm) = H₂.symm ∘ H₁ from rfl, image_comp, hH₁, ← hH₂]
  exact H₂.toEquiv.symm_image_image D₂

end SectionIdeal

end TopologyByExample
