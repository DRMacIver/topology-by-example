/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.AddBlocks

/-!
# Continuity and category facts for continuous approximate homomorphisms

This file contains the topological half of the proof that a continuous lifting of a lifted
endomorphism of `P(ℕ)/Fin` on `P(A)` can be replaced by a completely additive one
(`Jcont Φ ⊆ Jca Φ`, proved in `TopologyByExample.OpenProblems.Solutions.OcaTrivial.Add`).
Here `P(ℕ) = Set ℕ` carries the Cantor topology.

* `AgreeOn d X Y`: `X` and `Y` contain the same points of `d`.
* `exists_agreeOn_Iio_subset`: every open set contains, around each of its points, the set of
  all `Y` agreeing with that point below some bound.
* `exists_uniform`: a continuous `f : Set ℕ → Set ℕ` is uniformly continuous: `f X` below `k` is
  determined by `X` below some `c`.
* `exists_stab`: for a continuous approximate homomorphism `Ψ` and each `n` there are `n' > n`, a
  pattern `u ⊆ [n, n')` and a bound `k` such that for every `X` following the pattern on
  `[n, n')`, changing `X` arbitrarily below `n` changes `Ψ X` only below `k`. This is proved by
  the Baire category theorem.

The surrounding argument (continuous liftings are completely additive) is the result that
B. De Bondt, I. Farah and A. Vignati, *Trivial isomorphisms between reduced products*,
arXiv:2307.06731 (preprint), and I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), quote from the literature (Veličković; Farah). The proof given here is our own
elementary argument, written without consulting those sources; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

/-! ### Agreement on a window -/

/-- `X` and `Y` contain the same points of `d`. -/
def AgreeOn (d X Y : Set ℕ) : Prop := ∀ p ∈ d, (p ∈ X ↔ p ∈ Y)

namespace AgreeOn

variable {d d' X Y Z : Set ℕ}

/-- Agreement is reflexive. -/
lemma refl (d X : Set ℕ) : AgreeOn d X X := fun _ _ => Iff.rfl

/-- Agreement is symmetric. -/
lemma symm (h : AgreeOn d X Y) : AgreeOn d Y X := fun p hp => (h p hp).symm

/-- Agreement is transitive. -/
lemma trans (h₁ : AgreeOn d X Y) (h₂ : AgreeOn d Y Z) : AgreeOn d X Z :=
  fun p hp => (h₁ p hp).trans (h₂ p hp)

/-- Agreement on a window implies agreement on a smaller window. -/
lemma mono (h : AgreeOn d X Y) (hd : d' ⊆ d) : AgreeOn d' X Y := fun p hp => h p (hd hp)

/-- Agreement on `d` is equality of the traces on `d`. -/
lemma iff_inter_eq : AgreeOn d X Y ↔ X ∩ d = Y ∩ d := by
  constructor
  · intro h
    ext p
    simp only [mem_inter_iff]
    constructor
    · exact fun ⟨hX, hd⟩ => ⟨(h p hd).1 hX, hd⟩
    · exact fun ⟨hY, hd⟩ => ⟨(h p hd).2 hY, hd⟩
  · intro h p hp
    have := congrArg (p ∈ ·) h
    simpa [hp] using this

end AgreeOn

/-! ### Neighbourhoods and uniform continuity -/

/-- Characteristic functions agree at a point where the sets agree. -/
lemma chi_eq_chi {X Y : Set ℕ} {p : ℕ} (h : p ∈ X ↔ p ∈ Y) : chi X p = chi Y p := by
  rw [Bool.eq_iff_iff, chi_eq_true, chi_eq_true]
  exact h

/-- Every open subset of `Set ℕ` contains, around each of its points `X`, all sets agreeing with
`X` below some bound. -/
lemma exists_agreeOn_Iio_subset {U : Set (Set ℕ)} (hU : IsOpen U) {X : Set ℕ} (hX : X ∈ U) :
    ∃ c, ∀ Y, AgreeOn (Iio c) Y X → Y ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hV (chi X) hX
  refine ⟨I.sup id + 1, fun Y hY => hsub fun a ha => ?_⟩
  have ha' : a < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) ha)
  rw [chi_eq_chi (hY a ha')]
  exact (hu a ha).2

/-- The sets agreeing with `X` on a finite window form an open set. -/
lemma isOpen_agreeOn (d : Set ℕ) (hd : d.Finite) (X : Set ℕ) :
    IsOpen {Y | AgreeOn d Y X} := by
  have : {Y | AgreeOn d Y X} = cyl d X := by
    ext Y
    exact AgreeOn.iff_inter_eq
  rw [this]
  exact (isClopen_cyl hd X).isOpen

/-- **Uniform continuity.** For continuous `f : Set ℕ → Set ℕ`, the part of `f X` below `k`
depends only on the part of `X` below some `c`. -/
lemma exists_uniform {f : Set ℕ → Set ℕ} (hf : Continuous f) (k : ℕ) :
    ∃ c, ∀ X Y, AgreeOn (Iio c) X Y → AgreeOn (Iio k) (f X) (f Y) := by
  classical
  have hc : ∀ X : Set ℕ, ∃ c, ∀ Y, AgreeOn (Iio c) Y X → AgreeOn (Iio k) (f Y) (f X) :=
    fun X => exists_agreeOn_Iio_subset (U := f ⁻¹' {Z | AgreeOn (Iio k) Z (f X)})
      ((isOpen_agreeOn _ (finite_Iio k) _).preimage hf) (AgreeOn.refl _ _)
  choose c hc using hc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun X => {Y | AgreeOn (Iio (c X)) Y X})
    (fun X => isOpen_agreeOn _ (finite_Iio _) X) fun Y _ => mem_iUnion.2 ⟨Y, AgreeOn.refl _ _⟩
  refine ⟨t.sup c, fun X Y hXY => ?_⟩
  obtain ⟨X₀, hX₀t, hYX₀⟩ := mem_iUnion₂.mp (ht (mem_univ Y))
  have hle : Iio (c X₀) ⊆ Iio (t.sup c) :=
    Iio_subset_Iio (Finset.le_sup (f := c) hX₀t)
  have hYX₀' : AgreeOn (Iio (c X₀)) Y X₀ := hYX₀
  have hXX₀ : AgreeOn (Iio (c X₀)) X X₀ := (hXY.mono hle).trans hYX₀'
  exact (hc X₀ X hXX₀).trans (hc X₀ Y hYX₀').symm

/-! ### The Baire category step -/

section Stab

variable {Ψ : Set ℕ → Set ℕ}

/-- The total change of `Ψ` caused by changes of the argument below `n`. -/
def changeSet (Ψ : Set ℕ → Set ℕ) (n : ℕ) (X : Set ℕ) : Set ℕ :=
  ⋃ w ∈ {w : Set ℕ | w ⊆ Iio n}, ⋃ w' ∈ {w : Set ℕ | w ⊆ Iio n},
    symmDiff (Ψ ((X \ Iio n) ∪ w)) (Ψ ((X \ Iio n) ∪ w'))

/-- The change set of an approximate homomorphism is finite. -/
lemma changeSet_finite (hΨ : ApproxHom Ψ) (n : ℕ) (X : Set ℕ) : (changeSet Ψ n X).Finite := by
  have hfs : {w : Set ℕ | w ⊆ Iio n}.Finite := (finite_Iio n).finite_subsets
  refine hfs.biUnion fun w hw => hfs.biUnion fun w' hw' => ?_
  exact (hΨ.union_finite _ ((finite_Iio n).subset hw)).trans
    (hΨ.union_finite _ ((finite_Iio n).subset hw')).symm

/-- The change set below `n` depends only on the part of the argument from `n` on. -/
lemma changeSet_congr (n : ℕ) {X Y : Set ℕ} (h : X \ Iio n = Y \ Iio n) :
    changeSet Ψ n X = changeSet Ψ n Y := by
  simp only [changeSet, h]

/-- Membership of a point in the symmetric difference of two continuous maps is clopen. -/
lemma isClopen_mem_symmDiff {f g : Set ℕ → Set ℕ} (hf : Continuous f) (hg : Continuous g)
    (p : ℕ) : IsClopen {X | p ∈ symmDiff (f X) (g X)} := by
  have h : {X | p ∈ symmDiff (f X) (g X)} =
      ({X | p ∈ f X} ∩ {X | p ∈ g X}ᶜ) ∪ ({X | p ∈ g X} ∩ {X | p ∈ f X}ᶜ) := by
    ext X
    simp [mem_symmDiff]
  rw [h]
  exact ((isClopen_preimage_mem hf p).inter (isClopen_preimage_mem hg p).compl).union
    ((isClopen_preimage_mem hg p).inter (isClopen_preimage_mem hf p).compl)

/-- The sets whose change set lies below `k` form a closed set. -/
lemma isClosed_changeSet_subset (hc : Continuous Ψ) (n k : ℕ) :
    IsClosed {X | changeSet Ψ n X ⊆ Iio k} := by
  have hcont : ∀ w : Set ℕ, Continuous fun X => Ψ ((X \ Iio n) ∪ w) := fun w =>
    hc.comp ((continuous_union_const w).comp (continuous_diff_const _))
  have h : {X | changeSet Ψ n X ⊆ Iio k} = ⋂ p ∈ Ici k, ⋂ w ∈ {w : Set ℕ | w ⊆ Iio n},
      ⋂ w' ∈ {w : Set ℕ | w ⊆ Iio n},
        {X | p ∈ symmDiff (Ψ ((X \ Iio n) ∪ w)) (Ψ ((X \ Iio n) ∪ w'))}ᶜ := by
    ext X
    simp only [changeSet, subset_def, mem_iUnion, exists_prop, mem_Iio, mem_ofPred_eq,
      mem_iInter, mem_Ici, mem_compl_iff]
    constructor
    · intro hX p hp w hw w' hw' hpm
      exact absurd (hX p ⟨w, hw, w', hw', hpm⟩) (not_lt.mpr hp)
    · rintro hX p ⟨w, hw, w', hw', hpm⟩
      by_contra hpk
      exact hX p (not_lt.mp hpk) w hw w' hw' hpm
  rw [h]
  exact isClosed_biInter fun p _ => isClosed_biInter fun w _ => isClosed_biInter fun w' _ =>
    (isClopen_mem_symmDiff (hcont w) (hcont w') p).compl.isClosed

/-- **Stabilisation (Baire category).** For a continuous approximate homomorphism `Ψ` and each
`n` there are `n' > n`, a pattern `u ⊆ [n, n')` and a bound `k` such that, whenever `X` follows
the pattern on `[n, n')`, replacing the part of `X` below `n` by any `w` changes `Ψ X` only
below `k`. -/
theorem exists_stab (hc : Continuous Ψ) (hΨ : ApproxHom Ψ) (n : ℕ) :
    ∃ n', n < n' ∧ ∃ u ⊆ Ico n n', ∃ k, ∀ X, AgreeOn (Ico n n') X u →
      ∀ w ⊆ Iio n, symmDiff (Ψ X) (Ψ ((X \ Iio n) ∪ w)) ⊆ Iio k := by
  have hcover : ⋃ k, {X | changeSet Ψ n X ⊆ Iio k} = univ := by
    refine eq_univ_of_forall fun X => mem_iUnion.2 ?_
    obtain ⟨k, hk⟩ := (changeSet_finite hΨ n X).bddAbove
    exact ⟨k + 1, fun p hp => Nat.lt_succ_of_le (hk hp)⟩
  obtain ⟨k, X₀, hX₀⟩ :=
    nonempty_interior_of_iUnion_of_closed (isClosed_changeSet_subset hc n) hcover
  obtain ⟨c, hcX₀⟩ := exists_agreeOn_Iio_subset isOpen_interior hX₀
  refine ⟨max c (n + 1), by omega, X₀ ∩ Ico n (max c (n + 1)), inter_subset_right, k,
    fun X hX w hw => ?_⟩
  set X' := (X \ Iio n) ∪ (X₀ ∩ Iio n) with hX'
  have hX'X₀ : AgreeOn (Iio c) X' X₀ := by
    intro p hp
    by_cases hpn : p < n
    · simp [hX', hpn]
    · have hpw : p ∈ Ico n (max c (n + 1)) := ⟨not_lt.mp hpn, lt_max_of_lt_left hp⟩
      have := hX p hpw
      simp only [hX', mem_union, Set.mem_sdiff, mem_Iio, hpn, not_false_eq_true, and_true,
        mem_inter_iff, and_false, or_false]
      simpa [hpw] using this
  have hD : changeSet Ψ n X ⊆ Iio k := by
    have h1 := interior_subset (hcX₀ X' hX'X₀)
    have h2 : X' \ Iio n = X \ Iio n := by
      ext p
      by_cases hpn : p < n <;> simp [hX', hpn]
    rwa [mem_ofPred_eq, changeSet_congr n h2] at h1
  refine Subset.trans ?_ hD
  have hXeq : X = (X \ Iio n) ∪ (X ∩ Iio n) := (sdiff_union_inter X _).symm
  intro p hp
  refine mem_biUnion (x := X ∩ Iio n) inter_subset_right (mem_biUnion (x := w) hw ?_)
  rwa [← hXeq]

end Stab

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
