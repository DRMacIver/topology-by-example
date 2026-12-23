/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IdealRefinementCovers
import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.UnitInterval

/-!
# Ideals of sets with countable traces

Let `π : B → Z` and `ℓ : B → ℕ` be maps. The sets `E ⊆ B` for which `π '' (E ∩ {ℓ ≥ n})` is
countable for some `n` form an ideal, and so do those for which this holds with `n = 0`. We
collect the consequences for the refinement of a topology of `B` by these ideals.

The Cantor set and the unit square have level functions for which every level meets every nonempty
open set in an uncountable set (`LayeredFactor`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-! ### Level functions -/

/-- A space with a function to the natural numbers all of whose fibres have uncountable
intersection with every nonempty open set. -/
class LayeredFactor (P : Type*) [TopologicalSpace P] where
  /-- The level of a point. -/
  level : P → ℕ
  uncountable_level : ∀ U : Set P, IsOpen U → U.Nonempty → ∀ n, ¬(U ∩ level ⁻¹' {n}).Countable

/-- An uncountable space that is partitioned into countable dense sets has a level function. -/
theorem LayeredFactor.exists_of_setoid {P : Type*} [TopologicalSpace P] [Uncountable P]
    (r : Setoid P) (hd : ∀ x, Dense {y | r y x}) (hc : ∀ x, {y | r y x}.Countable) :
    Nonempty (LayeredFactor P) := by
  have hu : Uncountable (Quotient r) := by
    by_contra h
    rw [not_uncountable_iff] at h
    refine not_countable (α := P) (countable_univ_iff.1 ?_)
    refine (countable_iUnion fun q : Quotient r ↦ hc q.out).mono fun x _ ↦
      mem_iUnion.2 ⟨⟦x⟧, Setoid.symm' _ (Quotient.mk_out x)⟩
  obtain ⟨e⟩ : Nonempty (Quotient r ≃ Quotient r × ℕ) := by
    rw [← Cardinal.eq, Cardinal.mk_prod, Cardinal.lift_id', Cardinal.mk_nat, Cardinal.lift_aleph0,
      Cardinal.mul_aleph0_eq (Cardinal.aleph0_le_mk _)]
  refine ⟨⟨fun x ↦ (e ⟦x⟧).2, fun U hU hne n h ↦ ?_⟩⟩
  have : (e.symm '' (univ ×ˢ {n})).Countable := by
    refine (h.image (Quotient.mk r)).mono ?_
    rintro _ ⟨⟨q, m⟩, ⟨-, rfl⟩, rfl⟩
    obtain ⟨y, hyU, hy⟩ := (hd (e.symm (q, m)).out).inter_open_nonempty U hU hne
    have h1 : (⟦y⟧ : Quotient r) = e.symm (q, m) := (Quotient.sound hy).trans (Quotient.out_eq _)
    exact ⟨y, ⟨hyU, by simp [h1]⟩, h1⟩
  have h2 := (countable_of_injective_of_countable_image e.symm.injective.injOn this).mono
    (range_subset_iff.2 fun q : Quotient r ↦ (⟨mem_univ _, rfl⟩ : (q, n) ∈ univ ×ˢ ({n} : Set ℕ)))
  exact not_countable (α := Quotient r) (countable_univ_iff.1 (by
    simpa [← range_comp, Function.comp_def] using h2.image Prod.fst))

noncomputable instance : LayeredFactor (ℕ → Bool) := by
  have : Uncountable (ℕ → Bool) := by
    rw [← Cardinal.aleph0_lt_mk_iff]
    simpa using Cardinal.cantor Cardinal.aleph0
  refine (LayeredFactor.exists_of_setoid (P := ℕ → Bool)
    ⟨fun x y ↦ x =ᶠ[cofinite] y, fun x ↦ .rfl, .symm, .trans⟩ (fun x ↦ ?_) fun x ↦ ?_).some
  · refine dense_iff_inter_open.2 fun U hU ⟨y, hy⟩ ↦ ?_
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU y hy
    classical
    refine ⟨fun n ↦ if n ∈ I then y n else x n, hsub fun i hi ↦ ?_, ?_⟩
    · simpa [Finset.mem_coe.1 hi] using (hu i hi).2
    · exact (I.finite_toSet.subset fun n hn ↦ by_contra fun h ↦ hn (by simp at h; simp [h]))
  · refine (countable_range fun I : Finset ℕ ↦ fun n ↦ if n ∈ I then !x n else x n).mono ?_
    intro y hy
    have hf : {n | y n ≠ x n}.Finite := hy
    refine ⟨hf.toFinset, funext fun n ↦ ?_⟩
    by_cases h : y n = x n
    · simp [h]
    · simpa [h] using (Bool.eq_not.2 h).symm

noncomputable instance : LayeredFactor unitInterval := by
  have hun : Uncountable unitInterval := by
    rw [← Cardinal.aleph0_lt_mk_iff, unitInterval, Cardinal.mk_Icc_real zero_lt_one]
    exact Cardinal.aleph0_lt_continuum
  refine (LayeredFactor.exists_of_setoid (P := unitInterval)
    ⟨fun x y ↦ ∃ q : ℚ, (x : ℝ) - y = q, fun x ↦ ⟨0, by simp⟩, fun ⟨q, h⟩ ↦ ⟨-q, by
      push_cast; linarith⟩, fun ⟨q, h⟩ ⟨r, k⟩ ↦ ⟨q + r, by push_cast; linarith⟩⟩
    (fun x ↦ ?_) fun x ↦ ?_).some
  · refine dense_iff_inter_open.2 fun U hU ⟨y, hy⟩ ↦ ?_
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    have h1 : (y : ℝ) ∈ closure (Ioo (0 : ℝ) 1) := by
      rw [closure_Ioo (by norm_num)]; exact y.property
    obtain ⟨z, hzV, hz⟩ := mem_closure_iff.1 h1 V hV hy
    obtain ⟨q, hq⟩ := Rat.denseRange_cast.exists_mem_open
      ((hV.inter (isOpen_Ioo (a := (0 : ℝ)) (b := 1))).preimage
        (by fun_prop : Continuous fun t : ℝ ↦ t + x))
      ⟨z - x, by
        have : z - x + (x : ℝ) = z := by ring
        rw [mem_preimage, this]
        exact ⟨hzV, hz⟩⟩
    exact ⟨⟨q + x, Ioo_subset_Icc_self hq.2⟩, hq.1, q, by simp⟩
  · refine (countable_range fun q : ℚ ↦ if h : (q + x : ℝ) ∈ unitInterval then
      (⟨_, h⟩ : unitInterval) else x).mono ?_
    rintro y ⟨q, hq⟩
    have : (q + x : ℝ) = y := by linarith
    exact ⟨q, by simp [this, y.property]⟩

noncomputable instance {P Q : Type*} [TopologicalSpace P] [TopologicalSpace Q] [LayeredFactor P]
    [LayeredFactor Q] : LayeredFactor (P × Q) where
  level z := max (LayeredFactor.level z.1) (LayeredFactor.level z.2)
  uncountable_level U hU := by
    rintro ⟨⟨a, b⟩, hab⟩ n h
    obtain ⟨V, W, hV, hW, ha, hb, hVW⟩ := isOpen_prod_iff.1 hU a b hab
    obtain ⟨y, hy, hy0⟩ : (W ∩ LayeredFactor.level ⁻¹' {0}).Nonempty := by
      by_contra hn
      exact LayeredFactor.uncountable_level W hW ⟨b, hb⟩ 0 (not_nonempty_iff_eq_empty.1 hn ▸
        countable_empty)
    refine LayeredFactor.uncountable_level V hV ⟨a, ha⟩ n ((h.image Prod.fst).mono ?_)
    rintro x ⟨hx, hxn⟩
    refine ⟨(x, y), ⟨hVW ⟨hx, hy⟩, ?_⟩, rfl⟩
    simp only [mem_preimage, mem_singleton_iff] at hy0 hxn ⊢
    omega

/-- A space with a level function has no isolated points. -/
instance (priority := 100) {P : Type*} [TopologicalSpace P] [LayeredFactor P] :
    PerfectSpace P := by
  refine perfectSpace_iff_forall_not_isolated.2 fun x ↦ ⟨fun h ↦ ?_⟩
  have hx : IsOpen {x} := (isOpen_singleton_iff_punctured_nhds x).2 h
  exact LayeredFactor.uncountable_level {x} hx ⟨x, rfl⟩ 0 ((countable_singleton x).mono
    inter_subset_left)

/-! ### Countable traces -/

section

variable {B Z : Type*}

/-- The ideal of all sets `E` for which the image of `E ∩ {ℓ ≥ n}` under `π` is countable for some
`n`, or for `n = 0` if `b` is false. -/
def traceIdeal (π : B → Z) (ℓ : B → ℕ) (b : Bool) : Order.Ideal (Set B) :=
  Order.IsIdeal.toIdeal (I := {E | ∃ n,
    (b = false → n = 0) ∧ (π '' (E ∩ {z | n ≤ ℓ z})).Countable})
    { IsLowerSet := fun E F hFE ⟨n, hn, h⟩ ↦
        ⟨n, hn, h.mono (image_mono (inter_subset_inter_left _ hFE))⟩
      Nonempty := ⟨∅, 0, fun _ ↦ rfl, by simp⟩
      Directed := by
        rintro E ⟨m, hm, hE⟩ F ⟨n, hn, hF⟩
        refine ⟨E ∪ F, ⟨max m n, fun hb ↦ by simp [hm hb, hn hb], ?_⟩, subset_union_left,
          subset_union_right⟩
        refine (hE.union hF).mono ?_
        rintro _ ⟨z, ⟨hz | hz, hl⟩, rfl⟩
        · exact .inl ⟨z, ⟨hz, (le_max_left m n).trans (show _ ≤ ℓ z from hl)⟩, rfl⟩
        · exact .inr ⟨z, ⟨hz, (le_max_right m n).trans (show _ ≤ ℓ z from hl)⟩, rfl⟩ }

variable {π : B → Z} {ℓ : B → ℕ} {b : Bool}

/-- Membership in the trace ideal, unfolded. -/
theorem mem_traceIdeal {E : Set B} : E ∈ traceIdeal π ℓ b ↔
    ∃ n, (b = false → n = 0) ∧ (π '' (E ∩ {z | n ≤ ℓ z})).Countable := Iff.rfl

/-- Sets with a countable image are in the trace ideal. -/
theorem mem_traceIdeal_of_countable {E : Set B} (h : (π '' E).Countable) : E ∈ traceIdeal π ℓ b :=
  ⟨0, fun _ ↦ rfl, h.mono (image_mono inter_subset_left)⟩

/-- Members of the trace ideal without levels have a countable image. -/
theorem countable_of_mem_traceIdeal {E : Set B} (h : E ∈ traceIdeal π ℓ false) :
    (π '' E).Countable := by
  obtain ⟨n, hn, h⟩ := h
  obtain rfl := hn rfl
  simpa using h

/-- The set of all points of level less than `n` is in the layered trace ideal. -/
theorem lt_mem_traceIdeal (n : ℕ) : {z | ℓ z < n} ∈ traceIdeal π ℓ true := by
  refine ⟨n, by simp, ?_⟩
  rw [show {z | ℓ z < n} ∩ {z | n ≤ ℓ z} = ∅ by ext; simp]
  simp

/-- The members of the ideal of a given index. -/
theorem exists_traceIdeal (π : B → Z) (ℓ : B → ℕ) (b : Bool) : ∃ I : ℕ → Order.Ideal (Set B),
    (∀ E, E ∈ traceIdeal π ℓ b ↔ ∃ n, E ∈ I n) ∧
      ∀ n, ∀ E : ℕ → Set B, (∀ k, E k ∈ I n) → ⋃ k, E k ∈ I n := by
  classical
  let c : ℕ → ℕ := fun n ↦ if b then n else 0
  have hmem : ∀ n E, E ∈ traceIdeal (fun z ↦ if c n ≤ ℓ z then some (π z) else none)
      ℓ false ↔ (π '' (E ∩ {z | c n ≤ ℓ z})).Countable := by
    intro n E
    refine ⟨fun h ↦ ?_, fun h ↦ mem_traceIdeal_of_countable ?_⟩
    · refine ((countable_of_mem_traceIdeal h).preimage (Option.some_injective _)).mono ?_
      rintro _ ⟨z, ⟨hz, hl⟩, rfl⟩
      exact ⟨z, hz, ite_eq_left hl⟩
    · refine ((h.image some).union (countable_singleton none)).mono ?_
      rintro _ ⟨z, hz, rfl⟩
      dsimp only
      split_ifs with hl
      · exact .inl ⟨_, ⟨z, ⟨hz, hl⟩, rfl⟩, rfl⟩
      · exact .inr rfl
  refine ⟨_, fun E ↦ ⟨fun ⟨n, hn, h⟩ ↦ ⟨n, (hmem n E).2 ?_⟩, fun ⟨n, h⟩ ↦
    ⟨c n, by simp +contextual [c], (hmem n E).1 h⟩⟩, fun n E h ↦ (hmem n _).2 ?_⟩
  · cases b
    · simpa [hn rfl, c] using h
    · simpa [c] using h
  · rw [iUnion_inter, image_iUnion]
    exact countable_iUnion fun k ↦ (hmem n _).1 (h k)

namespace IdealRefinement

variable [TopologicalSpace B]

/-- The trace ideal is codense on a set whose open parts have uncountable layers. -/
theorem codenseOn_traceIdeal {A : Set B} (h : ∀ U, IsOpen U → (U ∩ A).Nonempty → ∀ n,
    (b = false → n = 0) → ¬(π '' (U ∩ A ∩ {z | n ≤ ℓ z})).Countable) :
    CodenseOn (traceIdeal π ℓ b) A := by
  rintro E ⟨n, hn, hE⟩ U hU hne
  rw [sdiff_nonempty]
  exact fun hs ↦ h U hU hne n hn (hE.mono (image_mono (inter_subset_inter_left _ hs)))

/-- The trace ideal is codense if every open set has uncountable layers. -/
theorem codense_traceIdeal (h : ∀ U : Set B, IsOpen U → U.Nonempty → ∀ n,
    ¬(π '' (U ∩ {z | n ≤ ℓ z})).Countable) : Codense (traceIdeal π ℓ b) := by
  rintro E ⟨n, hn, hE⟩ U hU hne
  rw [sdiff_nonempty]
  exact fun hs ↦ h U hU hne n (hE.mono (image_mono (inter_subset_inter_left _ hs)))

/-- With all levels in the ideal the refinement is countably metacompact. -/
theorem countablyMetacompactSpace_traceIdeal :
    CountablyMetacompactSpace (IdealRefinement (traceIdeal π ℓ true)) :=
  countablyMetacompactSpace_of_cover (fun n ↦ lt_mem_traceIdeal n)
    (eq_univ_of_forall fun z ↦ mem_iUnion.2 ⟨ℓ z + 1, Nat.lt_succ_self _⟩)

/-- The refinement by a codense layered trace ideal is meagre in itself. -/
theorem Codense.isMeagre_traceIdeal (h : Codense (traceIdeal π ℓ true)) :
    IsMeagre (univ : Set (IdealRefinement (traceIdeal π ℓ true))) :=
  h.isMeagre_univ_of_cover (fun n ↦ lt_mem_traceIdeal n)
    (eq_univ_of_forall fun z ↦ mem_iUnion.2 ⟨ℓ z + 1, Nat.lt_succ_self _⟩)

/-- The refinement by a layered trace ideal is not metacompact. -/
theorem Codense.not_metacompactSpace_traceIdeal [SecondCountableTopology B]
    (h : Codense (traceIdeal π ℓ b)) {D : Set B} (hD : D ∈ traceIdeal π ℓ b)
    (hu : ¬D.Countable) : ¬MetacompactSpace (IdealRefinement (traceIdeal π ℓ b)) := by
  obtain ⟨I, h1, h2⟩ := exists_traceIdeal π ℓ b
  exact h.not_metacompactSpace h1 h2 hD hu

end IdealRefinement

/-- A second countable `T₁` space without isolated points has an injective sequence all of whose
tails are dense. -/
theorem exists_seq_dense_tails (P : Type*) [TopologicalSpace P] [T1Space P] [PerfectSpace P]
    [SecondCountableTopology P] [Nonempty P] :
    ∃ q : ℕ → P, Function.Injective q ∧ ∀ n, Dense (q '' Ici n) := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense P
  have hinf : D.Infinite := fun hf ↦ by
    have := hD.sdiff_finite hf
    rw [sdiff_self] at this
    exact (this.nonempty).ne_empty rfl
  have := hDc.to_subtype
  have := hinf.to_subtype
  obtain ⟨e⟩ := nonempty_denumerable D
  let q : ℕ → P := fun n ↦ (Denumerable.eqv D).symm n
  refine ⟨q, Subtype.val_injective.comp (Denumerable.eqv D).symm.injective, fun n ↦ ?_⟩
  refine (hD.sdiff_finite ((finite_Iio n).image q)).mono fun x hx ↦ ?_
  refine ⟨Denumerable.eqv D ⟨x, hx.1⟩, mem_Ici.2 (not_lt.1 fun h ↦ hx.2 ⟨_, h, ?_⟩), ?_⟩ <;>
    simp [q]

end

end TopologyByExample
