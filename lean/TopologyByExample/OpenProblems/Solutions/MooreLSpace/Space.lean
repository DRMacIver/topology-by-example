/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.AddCircle.Real
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.HereditarilyLindelof
public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Interface
import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Moore's L-space from a colouring

Given a family `z : Ω → UnitAddCircle` and a colouring `c : Ω → Ω → ℕ`, the space
`MooreSpace z c` is the set of countable ordinals with the topology induced by the map sending
`β` to the point `α ↦ (c α β + 1) • z α` (for `α < β`, and `0` otherwise) of the circle power
`Ω → UnitAddCircle`. It is regular, as a subspace of a regular space. If no `z α` has finite
order it is not separable: a countable set lies below some `δ`, and the open set of points with
nonzero coordinate `δ` misses it but contains `δ + 1`. If `z` is `ℤ`-independent, `c` satisfies
`OscHypothesis` and the uniform Kronecker theorem holds, it is hereditarily Lindelöf.

## Main results

* `not_separableSpace`: the space is not separable.
* `hereditarilyLindelofSpace`: the space is hereditarily Lindelöf.
* `perfectlyNormal_not_separable_lindelof`: the space is perfectly normal, not separable and
  Lindelöf.

## Proof of hereditary Lindelöfness

Suppose there is an uncountable right-separated sequence `β ξ ∈ U ξ`. Shrink each `U ξ` to a
basic neighbourhood depending on finitely many coordinates, apply the Δ-system lemma and
pigeonhole arguments to make the patterns uniform, and let `a ξ` enumerate the coordinates
outside the root. Kronecker's theorem for `z ∘ a ξ` gives a bound `N ξ`, made constant by a
further pigeonhole. Thinning makes `β η < min (a ξ)` for `η < ξ`. `OscHypothesis` then gives
`a ξ` and `n + 1` points `β η_m` above it along which the coordinates `(c (a ξ i) (β η_m) + 1) •
z (a ξ i)` move along an orbit of `z ∘ a ξ`, so one of them lies in `U ξ` with `ξ < η_m`,
contradicting right-separation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

/-- Each member of a `ℤ`-independent family in the circle has infinite order. -/
theorem nsmul_ne_zero_of_linearIndependent {ι : Type*} {z : ι → UnitAddCircle}
    (hz : LinearIndependent ℤ z) (α : ι) {n : ℕ} (hn : n ≠ 0) : n • z α ≠ 0 := by
  intro h
  have := linearIndependent_iff'.mp hz {α} (fun _ ↦ (n : ℤ)) (by simpa [natCast_zsmul] using h)
    α (Finset.mem_singleton_self α)
  exact hn (by exact_mod_cast this)

/-- In `Ω`, being unbounded is the same as being uncountable. -/
theorem not_bddAbove_iff_not_countable {S : Set Ω} : ¬BddAbove S ↔ ¬S.Countable := by
  refine not_congr ⟨fun ⟨b, hb⟩ ↦ (OmegaOne.countable_Iic b).mono hb,
    OmegaOne.bddAbove_of_countable⟩

/-- Removing a countable set from an unbounded set leaves an unbounded set. -/
theorem not_bddAbove_diff {S T : Set Ω} (hS : ¬BddAbove S) (hT : T.Countable) :
    ¬BddAbove (S \ T) := fun h ↦
  not_bddAbove_iff_not_countable.mp hS
    (((not_not.mp (mt not_bddAbove_iff_not_countable.mpr (not_not.mpr h))).union hT).mono
      fun ξ hξ ↦ by by_cases h : ξ ∈ T <;> simp [hξ, h])

/-- Pigeonhole for unbounded sets, for a map into a countable set. -/
theorem exists_not_bddAbove_fiber_of_mapsTo {ι : Type*} {S : Set Ω} (hS : ¬BddAbove S)
    {f : Ω → ι} {T : Set ι} (hT : T.Countable) (hf : MapsTo f S T) :
    ∃ i ∈ T, ¬BddAbove (S ∩ f ⁻¹' {i}) := by
  by_contra! h
  refine not_bddAbove_iff_not_countable.mp hS ?_
  have : S ⊆ ⋃ i ∈ T, S ∩ f ⁻¹' {i} := fun ξ hξ ↦
    mem_biUnion (hf hξ) ⟨hξ, rfl⟩
  exact (hT.biUnion fun i hi ↦ by
    by_contra hc; exact not_bddAbove_iff_not_countable.mpr hc (h i hi)).mono this

/-- Pigeonhole for unbounded sets. -/
theorem exists_not_bddAbove_fiber {ι : Type*} [Countable ι] {S : Set Ω} (hS : ¬BddAbove S)
    (f : Ω → ι) : ∃ i, ¬BddAbove (S ∩ f ⁻¹' {i}) :=
  let ⟨i, _, hi⟩ := exists_not_bddAbove_fiber_of_mapsTo hS countable_univ (mapsTo_univ f S)
  ⟨i, hi⟩

/-- A map with uncountable image on `S` is injective on some unbounded subset of `S`. -/
theorem exists_injOn_not_bddAbove {α : Type*} {S : Set Ω} (f : Ω → α)
    (hf : ¬(f '' S).Countable) : ∃ S' ⊆ S, ¬BddAbove S' ∧ InjOn f S' := by
  obtain ⟨S', hS', hbij⟩ := exists_subset_bijOn S f
  refine ⟨S', hS', fun hb ↦ hf ?_, hbij.injOn⟩
  rw [← hbij.image_eq]
  exact (not_not.mp (mt not_bddAbove_iff_not_countable.mpr (not_not.mpr hb))).image f

/-- Indexed Δ-system lemma, for an injectively indexed unbounded family of finite sets. -/
theorem exists_indexed_deltaSystem {S : Set Ω} (hS : ¬BddAbove S) (f : Ω → Finset Ω)
    (hf : InjOn f S) :
    ∃ S' ⊆ S, ¬BddAbove S' ∧ ∃ R : Finset Ω, ∀ ξ ∈ S', ∀ η ∈ S', ξ ≠ η → f ξ ∩ f η = R := by
  set g : Ω → Set Ω := fun ξ ↦ (f ξ : Set Ω)
  have hg : InjOn g S := fun ξ hξ η hη h ↦ hf hξ hη (Finset.coe_injective h)
  obtain ⟨C, hCE, hC, Δ, hΔ, hCΔ⟩ := SetTheory.exists_uncountable_delta_system (g '' S)
    (by rintro _ ⟨ξ, -, rfl⟩; exact (f ξ).finite_toSet)
    (fun h ↦ not_bddAbove_iff_not_countable.mp hS (countable_of_injective_of_countable_image hg h))
  refine ⟨S ∩ g ⁻¹' C, inter_subset_left, fun hb ↦ hC ?_, hΔ.toFinset, ?_⟩
  · have := (not_not.mp (mt not_bddAbove_iff_not_countable.mpr (not_not.mpr hb))).image g
    refine this.mono fun t ht ↦ ?_
    obtain ⟨ξ, hξ, rfl⟩ := hCE ht
    exact ⟨ξ, ⟨hξ, ht⟩, rfl⟩
  · rintro ξ ⟨hξ, hξC⟩ η ⟨hη, hηC⟩ hne
    rw [← Finset.coe_inj, Finset.coe_inter, Finite.coe_toFinset]
    exact hCΔ _ hξC _ hηC (fun h ↦ hne (hg hξ hη h))

/-- An unbounded set splits into two disjoint unbounded sets. -/
theorem exists_split {S : Set Ω} (hS : ¬BddAbove S) :
    ∃ S₁ ⊆ S, ∃ S₂ ⊆ S, Disjoint S₁ S₂ ∧ ¬BddAbove S₁ ∧ ¬BddAbove S₂ := by
  have hS' := not_bddAbove_iff_not_countable.mp hS
  have : Infinite S := (Set.infinite_coe_iff.mpr fun h ↦ hS' h.countable)
  obtain ⟨e⟩ : Nonempty (S ⊕ S ≃ S) := Cardinal.eq.mp (by
    rw [Cardinal.mk_sum, Cardinal.lift_id, Cardinal.add_eq_self (Cardinal.aleph0_le_mk S)])
  have key : ∀ j : S → S ⊕ S, Function.Injective j →
      ¬BddAbove (range fun x ↦ (e (j x) : Ω)) := fun j hj hb ↦ by
    have hc := not_not.mp (mt not_bddAbove_iff_not_countable.mpr (not_not.mpr hb))
    refine hS' ?_
    have hinj : Function.Injective fun x ↦ (e (j x) : Ω) :=
      Subtype.val_injective.comp (e.injective.comp hj)
    have : Countable (range fun x ↦ (e (j x) : Ω)) := hc.to_subtype
    exact countable_coe_iff.mp (hinj.codRestrict (fun x ↦ mem_range_self x) |>.countable)
  refine ⟨range fun x ↦ (e (Sum.inl x) : Ω), ?_, range fun x ↦ (e (Sum.inr x) : Ω), ?_, ?_,
    key _ Sum.inl_injective, key _ Sum.inr_injective⟩
  · rintro _ ⟨x, rfl⟩; exact (e _).property
  · rintro _ ⟨x, rfl⟩; exact (e _).property
  · refine disjoint_left.mpr ?_
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    exact Sum.inr_ne_inl (e.injective (Subtype.val_injective hy))

/-- Thinning, for a monotone family of conditions: `η < ξ` in the result implies `P (g η) ξ`,
when each `P γ` fails only countably often on `S`. -/
theorem exists_thin' {S : Set Ω} (hS : ¬BddAbove S) (g : Ω → Ω) (P : Ω → Ω → Prop)
    (hP : ∀ γ, (S ∩ {ξ | ¬P γ ξ}).Countable) (hmono : ∀ γ γ' ξ, γ ≤ γ' → P γ' ξ → P γ ξ) :
    ∃ S' ⊆ S, ¬BddAbove S' ∧ ∀ η ∈ S', ∀ ξ ∈ S', η < ξ → P (g η) ξ := by
  have step : ∀ b, ∃ ξ ∈ S, b < ξ ∧ P b ξ := by
    intro b
    by_contra! h
    refine not_bddAbove_iff_not_countable.mp hS (((OmegaOne.countable_Iic b).union (hP b)).mono ?_)
    intro ξ hξ
    by_cases hb : ξ ≤ b
    · exact Or.inl hb
    · exact Or.inr ⟨hξ, h ξ hξ (not_le.mp hb)⟩
  choose next hnextS hnextlt hnextP using step
  let e : Ω → Ω := wellFounded_lt.fix fun α rec ↦
    next (sSup {x | ∃ β, ∃ hβ : β < α, x = max (rec β hβ) (g (rec β hβ))})
  have he : ∀ α, e α = next (sSup {x | ∃ β, ∃ _ : β < α, x = max (e β) (g (e β))}) :=
    fun α ↦ WellFounded.fix_eq _ _ _
  set T : Ω → Set Ω := fun α ↦ {x | ∃ β, ∃ _ : β < α, x = max (e β) (g (e β))}
  have hTb : ∀ α, BddAbove (T α) := fun α ↦ by
    refine OmegaOne.bddAbove_of_countable (((OmegaOne.countable_Iio α).image
      fun β ↦ max (e β) (g (e β))).mono ?_)
    rintro _ ⟨β, hβ, rfl⟩
    exact ⟨β, hβ, rfl⟩
  have hTm : ∀ β α, β < α → max (e β) (g (e β)) ≤ sSup (T α) := fun β α h ↦
    le_csSup (hTb α) ⟨β, h, rfl⟩
  have hlt : ∀ β α, β < α → max (e β) (g (e β)) < e α := by
    intro β α hβα
    rw [he α]
    exact lt_of_le_of_lt (hTm β α hβα) (hnextlt _)
  have hmonoE : StrictMono e := fun β α h ↦ lt_of_le_of_lt (le_max_left _ _) (hlt β α h)
  refine ⟨range e, ?_, ?_, ?_⟩
  · rintro _ ⟨α, rfl⟩
    rw [he α]
    exact hnextS _
  · intro hb
    have : Countable (range e) :=
      (not_not.mp (mt not_bddAbove_iff_not_countable.mpr (not_not.mpr hb))).to_subtype
    exact not_countable (α := Ω) (hmonoE.injective.codRestrict mem_range_self).countable
  · rintro _ ⟨β, rfl⟩ _ ⟨α, rfl⟩ h
    have hβα := hmonoE.lt_iff_lt.mp h
    refine hmono _ _ _ ((le_max_right _ _).trans (hTm β α hβα)) ?_
    rw [he α]
    exact hnextP _

/-- Thinning: `η < ξ` in the result implies `g η < h ξ`, when `h` has countable sublevels. -/
theorem exists_thin {S : Set Ω} (hS : ¬BddAbove S) (g h : Ω → Ω)
    (hh : ∀ γ, {ξ | h ξ < γ}.Countable) :
    ∃ S' ⊆ S, ¬BddAbove S' ∧ ∀ η ∈ S', ∀ ξ ∈ S', η < ξ → g η < h ξ :=
  exists_thin' hS g (fun γ ξ ↦ γ < h ξ)
    (fun γ ↦ (hh (succ γ)).mono fun _ hξ ↦ lt_succ_iff.mpr (not_lt.mp hξ.2))
    fun _ _ _ hle h ↦ hle.trans_lt h

/-- Basic neighbourhoods in the circle power: finitely many coordinates, each in a member of a
fixed countable basis of the circle. -/
theorem exists_basic_nhds {x : Ω → UnitAddCircle} {U : Set (Ω → UnitAddCircle)} (hU : IsOpen U)
    (hx : x ∈ U) :
    ∃ (F : Finset Ω) (V : Ω → Set UnitAddCircle),
      (∀ α ∈ F, V α ∈ countableBasis UnitAddCircle ∧ x α ∈ V α) ∧
      {y | ∀ α ∈ F, y α ∈ V α} ⊆ U := by
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hU x hx
  have : ∀ α, ∃ V, α ∈ F → V ∈ countableBasis UnitAddCircle ∧ x α ∈ V ∧ V ⊆ u α := fun α ↦ by
    by_cases hα : α ∈ F
    · obtain ⟨V, hV, hxV, hVu⟩ :=
        (isBasis_countableBasis UnitAddCircle).exists_subset_of_mem_open (hu α hα).2 (hu α hα).1
      exact ⟨V, fun _ ↦ ⟨hV, hxV, hVu⟩⟩
    · exact ⟨∅, fun h ↦ absurd h hα⟩
  choose V hV using this
  exact ⟨F, V, fun α hα ↦ ⟨(hV α hα).1, (hV α hα).2.1⟩,
    fun y hy ↦ hsub fun α hα ↦ (hV α hα).2.2 (hy α hα)⟩

variable (z : Ω → UnitAddCircle) (c : Ω → Ω → ℕ)

/-- The point of the circle power attached to `β`: `(c α β + 1) • z α` below `β`, `0` above. -/
noncomputable def point (β : Ω) : Ω → UnitAddCircle :=
  fun α ↦ if α < β then (c α β + 1) • z α else 0

/-- Moore's L-space: the countable ordinals with the topology pulled back from `point`
(a one-field structure, so that the order topology of `Ω` does not leak through). -/
structure MooreSpace (_z : Ω → UnitAddCircle) (_c : Ω → Ω → ℕ) : Type where
  /-- The underlying countable ordinal. -/
  toΩ : Ω

/-- The embedding into the circle power. -/
noncomputable def embed : MooreSpace z c → Ω → UnitAddCircle := fun x ↦ point z c x.toΩ

/-- The topology induced from the circle power. -/
noncomputable instance : TopologicalSpace (MooreSpace z c) :=
  TopologicalSpace.induced (embed z c) inferInstance

/-- The embedding into the circle power is inducing. -/
theorem isInducing_embed : IsInducing (embed z c) := ⟨rfl⟩

/-- The space is regular, as a subspace of a regular space. -/
instance : RegularSpace (MooreSpace z c) := (isInducing_embed z c).regularSpace

/-- Non-separability: a countable set lies below some `δ`, and `{x | x δ ≠ 0}` misses it. -/
theorem not_separableSpace (hz : ∀ α, ∀ n : ℕ, n ≠ 0 → n • z α ≠ 0) :
    ¬SeparableSpace (MooreSpace z c) := by
  refine not_separableSpace_of_surjective (x := MooreSpace.mk) (fun y ↦ ⟨y.toΩ, rfl⟩)
    fun α hd ↦ ?_
  have hO : IsOpen {y : MooreSpace z c | embed z c y α ≠ 0} :=
    isOpen_ne_fun ((continuous_apply α).comp (isInducing_embed z c).continuous)
      continuous_const
  obtain ⟨_, hy, ⟨γ, hγ, rfl⟩⟩ := hd.inter_open_nonempty _ hO ⟨⟨succ α⟩, by
    simpa [embed, point, lt_succ α] using hz α _ (Nat.succ_ne_zero _)⟩
  exact hy (by simp [embed, point, not_lt.mpr (mem_Iic.mp hγ)])

/-- Hereditary Lindelöfness from the oscillation hypothesis and the uniform Kronecker theorem. -/
theorem hereditarilyLindelofSpace (hz : LinearIndependent ℤ z) (hc : OscHypothesis c)
    (hK : UniformKronecker) : HereditarilyLindelofSpace (MooreSpace z c) := by
  by_contra hHL
  obtain ⟨x, U, hUo, hxU, hsep⟩ := exists_rightSeparated_of_not_hereditarilyLindelofSpace' hHL
  set β : Ω → Ω := fun ξ ↦ (x ξ).toΩ with hβdef
  have hβ : Function.Injective β := fun ξ η h ↦ by
    refine injective_of_rightSeparated hxU hsep ?_
    cases hx : x ξ; cases hy : x η
    simp only [hβdef, hx, hy] at h
    rw [h]
  -- Step 1: basic neighbourhoods.
  have hbasic : ∀ ξ, ∃ (F : Finset Ω) (V : Ω → Set UnitAddCircle),
      (∀ α ∈ F, V α ∈ countableBasis UnitAddCircle ∧ point z c (β ξ) α ∈ V α) ∧
      ∀ y : MooreSpace z c, (∀ α ∈ F, point z c y.toΩ α ∈ V α) → y ∈ U ξ := fun ξ ↦ by
    obtain ⟨U', hU'o, hU'⟩ := isOpen_induced_iff.mp (hUo ξ)
    have hx' : point z c (β ξ) ∈ U' := by
      have := hxU ξ
      rw [← hU'] at this
      exact this
    obtain ⟨F, V, hFV, hsub⟩ := exists_basic_nhds hU'o hx'
    refine ⟨F, V, hFV, fun y hy ↦ ?_⟩
    rw [← hU']
    exact hsub hy
  choose F V hFV hFU using hbasic
  -- Step 2: the Δ-system.
  set G : Ω → Finset Ω := fun ξ ↦ insert (β ξ) (F ξ)
  have hβG : ∀ ξ, β ξ ∈ G ξ := fun ξ ↦ Finset.mem_insert_self _ _
  have hGunc : ¬(G '' univ).Countable := fun hcount ↦ by
    have : (range β).Countable := (hcount.biUnion fun t _ ↦ t.finite_toSet.countable).mono
      (by rintro _ ⟨ξ, rfl⟩; exact mem_biUnion ⟨ξ, mem_univ _, rfl⟩ (hβG ξ))
    have : Countable (range β) := this.to_subtype
    exact not_countable (α := Ω) (hβ.codRestrict mem_range_self).countable
  obtain ⟨S₀, -, hS₀, hG₀⟩ := exists_injOn_not_bddAbove G hGunc
  obtain ⟨S₁, hS₁₀, hS₁, R, hR⟩ := exists_indexed_deltaSystem hS₀ G hG₀
  set S₁' := S₁ \ β ⁻¹' R
  have hS₁' : ¬BddAbove S₁' :=
    not_bddAbove_diff hS₁ (R.finite_toSet.preimage hβ.injOn).countable
  have hβR : ∀ ξ ∈ S₁', β ξ ∉ R := fun ξ hξ ↦ hξ.2
  have hRF : ∀ ξ ∈ S₁', R ⊆ F ξ := fun ξ hξ r hr ↦ by
    obtain ⟨η, hη, hne⟩ : ∃ η ∈ S₁', η ≠ ξ := by
      by_contra! h
      exact hS₁' ⟨ξ, fun η hη ↦ (h η hη).le⟩
    have hrG : r ∈ G ξ := by
      rw [← hR ξ hξ.1 η hη.1 hne.symm] at hr
      exact (Finset.mem_inter.mp hr).1
    rcases Finset.mem_insert.mp hrG with h | h
    · exact absurd (h ▸ hr) (hβR ξ hξ)
    · exact h
  have hdisj : ∀ ξ ∈ S₁', ∀ η ∈ S₁', ∀ y, y ∈ G ξ \ R → y ∈ G η \ R → ξ = η := by
    intro ξ hξ η hη y hyξ hyη
    by_contra hne
    have : y ∈ G ξ ∩ G η := Finset.mem_inter.mpr ⟨(Finset.mem_sdiff.mp hyξ).1,
      (Finset.mem_sdiff.mp hyη).1⟩
    rw [hR ξ hξ.1 η hη.1 hne] at this
    exact (Finset.mem_sdiff.mp hyξ).2 this
  -- Step 3: pigeonholes on the size and the root basis sets.
  obtain ⟨k, hS₂⟩ := exists_not_bddAbove_fiber hS₁' fun ξ ↦ (G ξ \ R).card
  set S₂ := S₁' ∩ (fun ξ ↦ (G ξ \ R).card) ⁻¹' {k}
  obtain ⟨Vr, -, hS₃⟩ := exists_not_bddAbove_fiber_of_mapsTo hS₂ (f := fun ξ (r : R) ↦ V ξ r)
    (countable_pi fun _ ↦ countable_countableBasis UnitAddCircle)
    (fun ξ hξ r ↦ (hFV ξ r (hRF ξ hξ.1 r.property)).1)
  set S₃ := S₂ ∩ (fun ξ (r : R) ↦ V ξ r) ⁻¹' {Vr}
  have hVr : ∀ ξ ∈ S₃, ∀ r (hr : r ∈ R), V ξ r = Vr ⟨r, hr⟩ := fun ξ hξ r hr ↦
    congrFun hξ.2 ⟨r, hr⟩
  -- The enumeration of the non-root coordinates.
  set a : Ω → Fin k → Ω := fun ξ i ↦
    if h : (G ξ \ R).card = k then (G ξ \ R).orderEmbOfFin h i else ⊥
  have ha : ∀ ξ ∈ S₂, Function.Injective (a ξ) ∧ ∀ y, y ∈ G ξ \ R ↔ ∃ i, a ξ i = y := by
    intro ξ hξ
    have h : (G ξ \ R).card = k := hξ.2
    have : a ξ = (G ξ \ R).orderEmbOfFin h := funext fun i ↦ dite_eq_left h
    rw [this]
    refine ⟨(G ξ \ R).orderEmbOfFin h |>.injective, fun y ↦ ?_⟩
    rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin _ h]
    rfl
  -- Step 4: Kronecker bounds.
  have hkr : ∀ ξ ∈ S₃, ∃ N : ℕ, ∀ u : Fin k → UnitAddCircle, ∃ m ≤ N,
      u + m • (z ∘ a ξ) ∈ Set.pi {i | a ξ i ∈ F ξ} fun i ↦ V ξ (a ξ i) := by
    intro ξ hξ
    refine hK k (z ∘ a ξ) (hz.comp _ (ha ξ hξ.1).1) _
      (isOpen_set_pi (Set.toFinite _) fun i hi ↦ isOpen_of_mem_countableBasis (hFV ξ _ hi).1)
      ⟨fun i ↦ point z c (β ξ) (a ξ i), fun i hi ↦ (hFV ξ _ hi).2⟩
  choose! N hN using hkr
  obtain ⟨N₀, hS₄⟩ := exists_not_bddAbove_fiber hS₃ N
  set S₄ := S₃ ∩ N ⁻¹' {N₀}
  -- Step 5: thinning.
  have hfail : ∀ γ, (S₄ ∩ {ξ | ¬∀ y ∈ G ξ \ R, γ < y}).Countable := by
    intro γ
    refine ((OmegaOne.countable_Iic γ).biUnion fun y _ ↦
      (show {ξ | ξ ∈ S₁' ∧ y ∈ G ξ \ R}.Subsingleton from
        fun ξ hξ η hη ↦ hdisj ξ hξ.1 η hη.1 y hξ.2 hη.2).countable).mono ?_
    rintro ξ ⟨hξ, hfa⟩
    push Not at hfa
    obtain ⟨y, hy, hyγ⟩ := hfa
    exact mem_biUnion (x := y) hyγ ⟨hξ.1.1.1, hy⟩
  obtain ⟨S₅, hS₅₄, hS₅, hthin⟩ := exists_thin' hS₄ β (fun γ ξ ↦ ∀ y ∈ G ξ \ R, γ < y) hfail
    fun _ _ _ hle h y hy ↦ hle.trans_lt (h y hy)
  -- Step 6: the oscillation hypothesis.
  have hA : ∀ γ, ∃ a' ∈ a '' S₅, ∀ i, γ < a' i := by
    intro γ
    obtain ⟨ξ, hξ, hξ'⟩ := nonempty_of_not_bddAbove (not_bddAbove_diff hS₅ (hfail γ))
    have hP : ∀ y ∈ G ξ \ R, γ < y := by
      by_contra h
      exact hξ' ⟨hS₅₄ hξ, h⟩
    refine ⟨a ξ, ⟨ξ, hξ, rfl⟩, fun i ↦ hP _ ?_⟩
    exact ((ha ξ (hS₅₄ hξ).1.1).2 _).mpr ⟨i, rfl⟩
  have hB : ∀ γ, ∃ b ∈ β '' S₅, γ < b := by
    intro γ
    obtain ⟨ξ, hξ, hξ'⟩ := nonempty_of_not_bddAbove
      (not_bddAbove_diff hS₅ ((OmegaOne.countable_Iic γ).preimage hβ))
    exact ⟨β ξ, ⟨ξ, hξ, rfl⟩, not_le.mp hξ'⟩
  obtain ⟨_, ⟨ξ, hξ, rfl⟩, b, hbB, hab, hcb⟩ := hc k (a '' S₅) (β '' S₅) hA hB N₀
  choose η hη hηb using hbB
  have hξ₄ : ξ ∈ S₄ := hS₅₄ hξ
  obtain ⟨m, hm, hmW⟩ := hN ξ hξ₄.1 fun i ↦ (c (a ξ i) (b 0) + 1) • z (a ξ i)
  rw [hξ₄.2] at hm
  set m' : Fin (N₀ + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  set η' := η m'
  have hη'₄ : η' ∈ S₄ := hS₅₄ (hη m')
  have hmem : x η' ∈ U ξ := by
    refine hFU ξ (x η') fun α hα ↦ ?_
    change point z c (β η') α ∈ V ξ α
    by_cases hαR : α ∈ R
    · rw [hVr ξ hξ₄.1 α hαR, ← hVr η' hη'₄.1 α hαR]
      exact (hFV η' α (hRF η' hη'₄.1.1.1 hαR)).2
    · obtain ⟨i, rfl⟩ := ((ha ξ hξ₄.1.1).2 α).mp
        (Finset.mem_sdiff.mpr ⟨Finset.mem_insert_of_mem hα, hαR⟩)
      have hi := hmW i hα
      rw [hηb m']
      simp only [Pi.add_apply, Pi.smul_apply, Function.comp_apply] at hi
      simp only [point, ite_eq_left (hab i m'), hcb i m']
      rwa [add_right_comm, add_nsmul]
  obtain ⟨j, hj⟩ := ((ha ξ hξ₄.1.1).2 (β ξ)).mp
    (Finset.mem_sdiff.mpr ⟨hβG ξ, hβR ξ hξ₄.1.1.1⟩)
  have hlt : β ξ < β η' := by
    rw [← hj, hηb m']
    exact hab j m'
  rcases lt_trichotomy ξ η' with h | h | h
  · exact hsep ξ η' h hmem
  · rw [h] at hlt
    exact lt_irrefl _ hlt
  · exact lt_asymm hlt (hthin η' (hη m') ξ hξ h (β ξ)
      (Finset.mem_sdiff.mpr ⟨hβG ξ, hβR ξ hξ₄.1.1.1⟩))

/-- The space is perfectly normal, not separable and Lindelöf. -/
theorem perfectlyNormal_not_separable_lindelof (hz : LinearIndependent ℤ z)
    (hc : OscHypothesis c) (hK : UniformKronecker) :
    PerfectlyNormalSpace (MooreSpace z c) ∧ ¬SeparableSpace (MooreSpace z c) ∧
      LindelofSpace (MooreSpace z c) :=
  have := hereditarilyLindelofSpace z c hz hc hK
  perfectlyNormalSpace_and_not_separableSpace_and_lindelofSpace
    (not_separableSpace z c fun α _ hn ↦ nsmul_ne_zero_of_linearIndependent hz α hn)

/-- Existence of a perfectly normal, non-separable Lindelöf space, from the hypotheses. -/
theorem exists_perfectlyNormalSpace_not_separableSpace_lindelofSpace_of
    (hz : LinearIndependent ℤ z) (hc : OscHypothesis c) (hK : UniformKronecker) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PerfectlyNormalSpace X ∧ ¬SeparableSpace X ∧ LindelofSpace X :=
  ⟨MooreSpace z c, inferInstance, perfectlyNormal_not_separable_lindelof z c hz hc hK⟩

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
