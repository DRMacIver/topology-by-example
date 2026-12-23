/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.BoundedLocalization.CoherentPermutations
import TopologyByExample.Theorems.SparseTwin006
import TopologyByExample.Theorems.TinyBundle022

/-!
# Slaloms and autohomeomorphisms of `ℕ*`

If `ℵ₁` slaloms of small width catch all functions with a suitable bound, then some
autohomeomorphism of `ℕ* = βℕ \ ℕ` is not induced by any self-map of `ℕ`. This is Corollary 4.2 of
S. Shelah and J. Steprāns, *Non-trivial automorphisms of `𝒫(ℕ)/[ℕ]^{<ℵ₀}` from variants of small
dominating number* (2015).

Divide `ℕ` into finite blocks and take a coherent `ω₁`-sequence of permutations which preserve the
blocks, as in `CoherentPermutations.exists_coherent_permutations`. The images of an ultrafilter
converge along `ω₁`, which defines an autohomeomorphism. If a map `g` induced it, then `g` would
preserve almost all points of almost all blocks, by Katětov's theorem on maps fixing an ultrafilter,
contrary to the choice of the permutations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample

/-- *Bounded localisation by `ℵ₁` slaloms*: for some width `w` and every bound `b` there are `ℵ₁`
slaloms of width `w` such that every function below `b` is captured everywhere by one of them. -/
@[expose] def SetTheory.BoundedLocalization : Prop :=
  ∃ w : ℕ → ℕ, ∀ b : ℕ → ℕ, ∃ S : OmegaOne → ℕ → Finset ℕ, (∀ ξ n, (S ξ n).card ≤ w n) ∧
    ∀ h : ℕ → ℕ, (∀ n, h n ≤ b n) → ∃ ξ, ∀ n, h n ∈ S ξ n

namespace StoneCechRemainder

/-! ### Limits of coherent sequences of permutations -/

/-- The preimages of a set under the members of the sequence are eventually constant modulo
finite. -/
@[expose] def Coherent (π : OmegaOne → Equiv.Perm ℕ) : Prop :=
  ∀ X : Set ℕ, ∃ ξ, ∀ η ≥ ξ, ∀ᶠ x in cofinite, (π η x ∈ X ↔ π ξ x ∈ X)

/-- The members of the remainder are finer than the cofinite filter. -/
theorem le_cofinite (u : StoneCechRemainder) : (u.val : Filter ℕ) ≤ cofinite :=
  (not_mem_range_pure_iff_le_cofinite u.val).mp u.property

/-- Each infinite set belongs to a member of the remainder. -/
theorem exists_free {D : Set ℕ} (hD : D.Infinite) :
    ∃ u : StoneCechRemainder, D ∈ u.val := by
  have := hD.cofinite_inf_principal_neBot
  have hu : (Ultrafilter.of (cofinite ⊓ 𝓟 D) : Filter ℕ) ≤ cofinite ⊓ 𝓟 D := Ultrafilter.of_le _
  exact ⟨⟨_, (not_mem_range_pure_iff_le_cofinite _).mpr (hu.trans inf_le_left)⟩,
    hu (mem_inf_of_right (mem_principal_self D))⟩

/-- The limit of the images of an ultrafilter. -/
private theorem exists_limit {π : OmegaOne → Equiv.Perm ℕ} (hπ : Coherent π)
    (u : StoneCechRemainder) : ∃ v : StoneCechRemainder, ∀ X : Set ℕ, ∀ ξ,
      (∀ η ≥ ξ, ∀ᶠ x in cofinite, (π η x ∈ X ↔ π ξ x ∈ X)) → (X ∈ v.val ↔ π ξ ⁻¹' X ∈ u.val) := by
  let L : Filter ℕ := (atTop : Filter OmegaOne).bind fun ξ ↦ (u.val : Filter ℕ).map (π ξ)
  have hL (X : Set ℕ) : X ∈ L ↔ ∀ᶠ ξ in atTop, π ξ ⁻¹' X ∈ u.val := Iff.rfl
  have hLX (X : Set ℕ) (ξ) (h : ∀ η ≥ ξ, ∀ᶠ x in cofinite, (π η x ∈ X ↔ π ξ x ∈ X)) :
      X ∈ L ↔ π ξ ⁻¹' X ∈ u.val := by
    have (η) (hη : η ≥ ξ) : π η ⁻¹' X ∈ u.val ↔ π ξ ⁻¹' X ∈ u.val :=
      Filter.congr_sets (le_cofinite u (h η hη))
    rw [hL]
    constructor
    · intro hX
      obtain ⟨η, hη, hη'⟩ := (hX.and (eventually_ge_atTop ξ)).exists
      exact (this η hη').mp hη
    · exact fun hX ↦ (eventually_ge_atTop ξ).mono fun η hη ↦ (this η hη).mpr hX
  refine ⟨⟨Ultrafilter.ofComplNotMemIff L fun X ↦ ?_, ?_⟩, hLX⟩
  · obtain ⟨ξ, hξ⟩ := hπ X
    rw [hLX X ξ hξ, hLX Xᶜ ξ fun η hη ↦ (hξ η hη).mono fun x hx ↦ not_congr hx,
      preimage_compl, Ultrafilter.compl_notMem_iff]
  · refine (not_mem_range_pure_iff_le_cofinite _).mpr fun X hX ↦ (hL X).mpr (.of_forall fun ξ ↦ ?_)
    exact le_cofinite u ((π ξ).injective.tendsto_cofinite hX)

/-- A coherent sequence of permutations whose inverses are coherent converges to an
autohomeomorphism of `ℕ*`. -/
theorem exists_homeomorph {π : OmegaOne → Equiv.Perm ℕ} (hπ : Coherent π)
    (hπ' : Coherent fun ξ ↦ (π ξ).symm) : ∃ h : StoneCechRemainder ≃ₜ StoneCechRemainder,
      ∀ X : Set ℕ, ∃ ξ, ∀ η ≥ ξ, ∀ u, X ∈ (h u).val ↔ π η ⁻¹' X ∈ u.val := by
  have key {π : OmegaOne → Equiv.Perm ℕ} (hπ : Coherent π) :
      ∃ F : StoneCechRemainder → StoneCechRemainder, Continuous F ∧
        ∀ X : Set ℕ, ∃ ξ, ∀ η ≥ ξ, ∀ u, X ∈ (F u).val ↔ π η ⁻¹' X ∈ u.val := by
    choose F hF using exists_limit hπ
    have hF' (X : Set ℕ) : ∃ ξ, ∀ η ≥ ξ, ∀ u, X ∈ (F u).val ↔ π η ⁻¹' X ∈ u.val := by
      obtain ⟨ξ, hξ⟩ := hπ X
      exact ⟨ξ, fun η hη u ↦ hF u X η fun ζ hζ ↦ by
        filter_upwards [hξ ζ (hη.trans hζ), hξ η hη] with x h₁ h₂ using h₁.trans h₂.symm⟩
    refine ⟨F, ?_, hF'⟩
    refine Continuous.subtype_mk (f := fun u ↦ (F u).val) ?_ _
    refine ultrafilterBasis_is_basis.continuous_iff.mpr ?_
    rintro _ ⟨X, rfl⟩
    obtain ⟨ξ, hξ⟩ := hF' X
    have : (fun u ↦ (F u).val) ⁻¹' {u | X ∈ u} = Subtype.val ⁻¹' {u | π ξ ⁻¹' X ∈ u} :=
      Set.ext fun u ↦ hξ ξ le_rfl u
    rw [this]
    exact (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal
  have inv {π π' : OmegaOne → Equiv.Perm ℕ} (hπ' : Coherent π') (hi : ∀ ξ x, π' ξ (π ξ x) = x)
      {F F' : StoneCechRemainder → StoneCechRemainder}
      (hF : ∀ X : Set ℕ, ∃ ξ, ∀ η ≥ ξ, ∀ u, X ∈ (F u).val ↔ π η ⁻¹' X ∈ u.val)
      (hF' : ∀ X : Set ℕ, ∃ ξ, ∀ η ≥ ξ, ∀ u, X ∈ (F' u).val ↔ π' η ⁻¹' X ∈ u.val) (u) :
      F' (F u) = u := by
    refine Subtype.ext (Ultrafilter.ext fun X ↦ ?_)
    obtain ⟨ξ₁, h₁⟩ := hF' X
    obtain ⟨ξ₂, h₂⟩ := hπ' X
    let ξ := max ξ₁ ξ₂
    obtain ⟨ξ₃, h₃⟩ := hF (π' ξ ⁻¹' X)
    let η := max ξ ξ₃
    rw [h₁ ξ (le_max_left _ _), h₃ η (le_max_right _ _)]
    refine Filter.congr_sets (le_cofinite u ?_)
    have h₄ : ∀ᶠ y in cofinite, (π' η y ∈ X ↔ π' ξ y ∈ X) := by
      filter_upwards [h₂ η ((le_max_right _ _).trans (le_max_left _ _)),
        h₂ ξ (le_max_right _ _)] with y a b using a.trans b.symm
    filter_upwards [(π η).injective.tendsto_cofinite.eventually h₄] with x hx
    rw [hi] at hx
    exact hx.symm
  obtain ⟨F, hFc, hF⟩ := key hπ
  obtain ⟨F', hFc', hF'⟩ := key hπ'
  exact ⟨⟨⟨F, F', inv hπ' (fun ξ x ↦ (π ξ).symm_apply_apply x) hF hF',
    inv hπ (fun ξ x ↦ (π ξ).apply_symm_apply x) hF' hF⟩, hFc, hFc'⟩, hF⟩

/-! ### Blocks -/

variable {f : ℕ → ℕ}

private theorem eventually_block (e : (Σ n, Fin (f n)) ≃ ℕ) {P : ℕ → Prop} :
    (∀ᶠ x in cofinite, P x) ↔ ∀ᶠ n in atTop, ∀ i, P (e ⟨n, i⟩) := by
  constructor
  · intro h
    have hfin : ((fun x ↦ (e.symm x).1) '' {x | ¬P x}).Finite := (eventually_cofinite.mp h).image _
    obtain ⟨N, hN⟩ := hfin.bddAbove
    filter_upwards [eventually_gt_atTop N] with n hn i
    by_contra hc
    exact hn.not_ge (hN ⟨_, hc, by simp⟩)
  · intro h
    obtain ⟨N, hN⟩ := eventually_atTop.mp h
    refine eventually_cofinite.mpr (((finite_Iio N).biUnion fun n _ ↦
      finite_range fun i ↦ e ⟨n, i⟩).subset fun x hx ↦ ?_)
    have hxN : (e.symm x).1 < N := by
      by_contra! hc
      exact hx (by simpa using hN _ hc (e.symm x).2)
    exact mem_iUnion₂.mpr ⟨_, hxN, (e.symm x).2, by simp⟩

/-- A map whose preimages of saturated sets are the same sets modulo finite preserves the blocks,
apart from finitely many points. -/
private theorem eventually_same_block {β : ℕ → ℕ} (hβ : ∀ n, (β ⁻¹' {n}).Finite) {g : ℕ → ℕ}
    (h : ∀ T : Set ℕ, ∀ᶠ x in cofinite, (β x ∈ T ↔ β (g x) ∈ T)) :
    ∀ᶠ x in cofinite, β (g x) = β x := by
  classical
  rw [eventually_cofinite]
  by_contra hB
  have hB' : (β '' {x | ¬β (g x) = β x}).Infinite := fun hf ↦
    hB ((hf.preimage' fun n _ ↦ hβ n).subset (subset_preimage_image _ _))
  obtain ⟨B, hBs, hBb⟩ := exists_subset_bijOn {x | ¬β (g x) = β x} β
  obtain ⟨u, hu⟩ := exists_free (D := B) fun hf ↦ hB' (hBb.image_eq ▸ hf.image β)
  let k (n : ℕ) : ℕ := β (g (Function.invFunOn β B n))
  have hk (x) (hx : x ∈ B) : k (β x) = β (g x) :=
    congrArg (fun y ↦ β (g y)) (hBb.injOn.leftInvOn_invFunOn hx)
  have hfix : (u.val.map β).map k = u.val.map β := by
    refine Ultrafilter.ext fun T ↦ ?_
    change β ⁻¹' (k ⁻¹' T) ∈ (u.val : Filter ℕ) ↔ β ⁻¹' T ∈ (u.val : Filter ℕ)
    refine Filter.congr_sets ?_
    filter_upwards [le_cofinite u (h T), hu] with x hx hxB
    rw [mem_preimage, mem_preimage, hk x hxB]
    exact hx.symm
  obtain ⟨x, hx, hxB⟩ := u.val.nonempty_of_mem
    (inter_mem (Ultrafilter.mem_map.mp (KatetovUltrafilter.fixed_mem hfix)) hu)
  exact hBs hxB ((hk x hxB).symm.trans hx)

/-- **Slaloms and `ℕ*`.** If `ℵ₁` slaloms of width `g` catch all functions below `b`, where `b` is
large compared with `f` and `f` with `g`, then some autohomeomorphism of `ℕ*` is not induced by any
self-map of `ℕ`. -/
theorem exists_homeomorph_not_map_of_slaloms {g b : ℕ → ℕ}
    (hf : ∀ k, ∀ᶠ n in atTop, 2 ^ (k * (g n + 1)) ≤ f n) (hb : ∀ᶠ n in atTop, 2 ^ f n ≤ b n)
    (hb' : ∀ᶠ n in atTop, f n ^ f n ≤ b n) {S : OmegaOne → ℕ → Finset ℕ}
    (hS : ∀ ξ n, (S ξ n).card ≤ g n)
    (hcatch : ∀ h : ℕ → ℕ, (∀ᶠ n in atTop, h n < b n) → ∃ ξ, ∀ᶠ n in atTop, h n ∈ S ξ n) :
    ∃ h : StoneCechRemainder ≃ₜ StoneCechRemainder,
      ∀ g : ℕ → ℕ, ∃ u : StoneCechRemainder, (h u).val ≠ u.val.map g := by
  obtain ⟨p, hp, hpq⟩ := CoherentPermutations.exists_coherent_permutations hf hb hb' hS hcatch
  have hinf : Infinite (Σ n, Fin (f n)) := by
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hf 0)
    have hN' (n : ℕ) : 0 < f (N + n) := by
      have := hN (N + n) (Nat.le_add_right _ _)
      rwa [Nat.zero_mul, pow_zero] at this
    exact Infinite.of_injective (fun n ↦ (⟨N + n, 0, hN' n⟩ : Σ n, Fin (f n))) fun a b hab ↦ by
      simpa using congrArg Sigma.fst hab
  obtain ⟨e⟩ : Nonempty ((Σ n, Fin (f n)) ≃ ℕ) := nonempty_equiv_of_countable
  let π (ξ : OmegaOne) : Equiv.Perm ℕ := e.symm.trans ((Equiv.sigmaCongrRight (p ξ)).trans e)
  have hπe (ξ n i) : π ξ (e ⟨n, i⟩) = e ⟨n, p ξ n i⟩ := by simp [π]
  have hπe' (ξ n i) : (π ξ).symm (e ⟨n, i⟩) = e ⟨n, (p ξ n).symm i⟩ := by
    rw [Equiv.symm_apply_eq, hπe, Equiv.apply_symm_apply]
  have hπ : Coherent π := fun X ↦ by
    obtain ⟨ξ, hξ⟩ := hp fun n ↦ {i | e ⟨n, i⟩ ∈ X}
    refine ⟨ξ, fun η hη ↦ (eventually_block e).mpr ((hξ η hη).mono fun n hn i ↦ ?_)⟩
    rw [hπe, hπe]
    exact Set.ext_iff.mp hn.2 i
  have hπ' : Coherent fun ξ ↦ (π ξ).symm := fun X ↦ by
    obtain ⟨ξ, hξ⟩ := hp fun n ↦ {i | e ⟨n, i⟩ ∈ X}
    refine ⟨ξ, fun η hη ↦ (eventually_block e).mpr ((hξ η hη).mono fun n hn i ↦ ?_)⟩
    rw [hπe', hπe']
    have := Set.ext_iff.mp hn.1 i
    rwa [Equiv.image_eq_preimage_symm, Equiv.image_eq_preimage_symm] at this
  obtain ⟨h, hh⟩ := exists_homeomorph hπ hπ'
  refine ⟨h, fun g ↦ ?_⟩
  by_contra! hg
  -- The map `g` agrees with the permutations on sets.
  have hset (X : Set ℕ) : ∃ ξ, ∀ η ≥ ξ, ∀ᶠ x in cofinite, (π η x ∈ X ↔ g x ∈ X) := by
    obtain ⟨ξ, hξ⟩ := hh X
    refine ⟨ξ, fun η hη ↦ eventually_cofinite.mpr ?_⟩
    by_contra hD
    obtain ⟨u, hu⟩ := exists_free hD
    have h₁ := hξ η hη u
    rw [hg u, Ultrafilter.mem_map] at h₁
    by_cases hX : g ⁻¹' X ∈ u.val
    · obtain ⟨x, ⟨hx, hx'⟩, hx''⟩ := u.val.nonempty_of_mem (inter_mem (inter_mem hX (h₁.mp hX)) hu)
      exact hx'' (iff_of_true hx' hx)
    · obtain ⟨x, ⟨hx, hx'⟩, hx''⟩ := u.val.nonempty_of_mem (inter_mem (inter_mem
        (Ultrafilter.compl_mem_iff_notMem.mpr hX)
        (Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hX (h₁.mpr h))) hu)
      exact hx'' (iff_of_false hx' hx)
  let β (x : ℕ) : ℕ := (e.symm x).1
  have hβe (n i) : β (e ⟨n, i⟩) = n := by simp [β]
  have hblock : ∀ᶠ x in cofinite, β (g x) = β x := by
    refine eventually_same_block (fun n ↦ (finite_range fun i ↦ e ⟨n, i⟩).subset ?_) fun T ↦ ?_
    · rintro x rfl
      exact ⟨(e.symm x).2, by simp [β]⟩
    · obtain ⟨ξ, hξ⟩ := hset (β ⁻¹' T)
      refine (hξ ξ le_rfl).mono fun x hx ↦ ?_
      obtain ⟨⟨n, i⟩, rfl⟩ := e.surjective x
      rw [hπe, mem_preimage, hβe] at hx
      rwa [hβe]
  have hq (n) (i : Fin (f n)) : ∃ j : Fin (f n),
      β (g (e ⟨n, i⟩)) = n → g (e ⟨n, i⟩) = e ⟨n, j⟩ := by
    by_cases hc : β (g (e ⟨n, i⟩)) = n
    · obtain ⟨⟨m, j⟩, hj⟩ := e.surjective (g (e ⟨n, i⟩))
      rw [← hj, hβe] at hc
      subst hc
      exact ⟨j, fun _ ↦ hj.symm⟩
    · exact ⟨i, fun h ↦ (hc h).elim⟩
  choose q hq using hq
  obtain ⟨ξ, Y, hY⟩ := hpq q
  obtain ⟨ζ, hζ⟩ := hset {x | ∃ n, ∃ i ∈ Y n, x = e ⟨n, p ξ n i⟩}
  obtain ⟨n, ⟨x, hx, hx₁, hx₂⟩, h₂, h₃⟩ := ((hY (max ξ ζ) (le_max_left _ _)).and
    (((eventually_block e).mp (hζ (max ξ ζ) (le_max_right _ _))).and
      ((eventually_block e).mp hblock))).exists
  have h₄ := (h₂ x).mp ⟨n, x, hx ▸ rfl, by rw [hπe, hx₁]⟩
  rw [hq n x ((h₃ x).trans (hβe n x))] at h₄
  obtain ⟨n', i, hi, he⟩ := h₄
  obtain ⟨rfl, he⟩ := Sigma.mk.inj (e.injective he)
  rw [hx, mem_singleton_iff] at hi
  exact hx₂ (hi ▸ (eq_of_heq he).symm)

/-- Bounded localisation by `ℵ₁` slaloms gives an autohomeomorphism of `ℕ*` which is not induced
by any self-map of `ℕ`. -/
theorem exists_homeomorph_not_map_of_boundedLocalization (h : SetTheory.BoundedLocalization) :
    ∃ h : StoneCechRemainder ≃ₜ StoneCechRemainder,
      ∀ g : ℕ → ℕ, ∃ u : StoneCechRemainder, (h u).val ≠ u.val.map g := by
  obtain ⟨w, hw⟩ := h
  let f (n : ℕ) : ℕ := 2 ^ (n * (w n + 1))
  let b (n : ℕ) : ℕ := 2 ^ f n + f n ^ f n
  obtain ⟨S, hS, hcatch⟩ := hw b
  refine exists_homeomorph_not_map_of_slaloms (f := f) (b := b) (fun k ↦ ?_)
    (.of_forall fun n ↦ Nat.le_add_right _ _) (.of_forall fun n ↦ Nat.le_add_left _ _) hS
    fun h hh ↦ ?_
  · filter_upwards [eventually_ge_atTop k] with n hn
    exact Nat.pow_le_pow_right two_pos (Nat.mul_le_mul_right _ hn)
  · obtain ⟨ξ, hξ⟩ := hcatch (fun n ↦ min (h n) (b n)) fun n ↦ min_le_right _ _
    refine ⟨ξ, hh.mono fun n hn ↦ ?_⟩
    simpa [min_eq_left hn.le] using hξ n

end StoneCechRemainder

end TopologyByExample
