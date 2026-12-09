/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.OkunevTamano
public import Mathlib.SetTheory.Ordinal.Basic

/-!
# Continuum many disjoint sets meeting every fat closed set

This file proves, in ZFC, that there are pairwise disjoint sets `M r ⊆ ℝ` (`r : ℝ`), each of which
meets every fat closed set (`exists_pairwiseDisjoint_meetsFat`). By
`IsolatedOutside.lindelofSpace_pi`, every finite power of each `IsolatedOutside (M r)` is then
Lindelöf. This is the finite-powers form of Theorem 1.5 of Okunev and Tamano.

The proof is a recursion of length `𝔠`. There are at most `𝔠` tasks `(r, n, F)` with `F ⊆ ℝⁿ`
closed and fat (a closed set is determined by the members of a countable base that miss it). Index
the stages by the well-order `𝔠.ord.ToType`, all of whose initial segments have fewer than `𝔠`
elements, and let every task occur at some stage. At a stage handling `(r, n, F)` fewer than `𝔠`
reals have been used, each earlier stage having used finitely many; as `F` is fat, it has a point
none of whose coordinates has been used, and its coordinates are put into `M r`. Different stages
use disjoint sets of reals, so the sets `M r` are pairwise disjoint.

Okunev and Tamano enumerate instead the countable families of finite-to-one continuous maps from
the Cantor set, which gives Lindelöf countable powers as well; only finite powers are needed here.

We also record that a set meeting every fat closed set is dense (`MeetsFat.dense`), and package the
partition used by Reznichenko (`exists_okunevTamano_partition`): disjoint sets `A` and `B`, each
meeting every fat closed set, whose complement `C = (A ∪ B)ᶜ` is dense and uncountable.

## References

* O. Okunev and K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916 (Theorem 1.5).
* E. Reznichenko, *The product of Lindelöf groups and `ℝ`-factorizability*, arXiv:2303.06369
  (Section 3).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.FreeBoolean

/-- A superset of a set meeting every fat closed set meets every fat closed set. -/
theorem MeetsFat.mono {M M' : Set ℝ} (hM : MeetsFat M) (h : M ⊆ M') : MeetsFat M' :=
  fun n F hF hfat => (hM n F hF hfat).imp fun _ hp => ⟨hp.1, fun i => h (hp.2 i)⟩

/-- A set meeting every fat closed set meets every nondegenerate closed interval. -/
theorem MeetsFat.exists_mem_Icc {M : Set ℝ} (hM : MeetsFat M) {a b : ℝ} (hab : a < b) :
    ∃ x ∈ M, x ∈ Icc a b := by
  have hfat : IsFat {p : Fin 1 → ℝ | p 0 ∈ Icc a b} := by
    intro U hU
    have : ¬ Icc a b ⊆ U := fun h => (mk_le_mk_of_subset h).not_gt (by rwa [mk_Icc_real hab])
    obtain ⟨x, hx, hxU⟩ := not_subset.1 this
    exact ⟨fun _ => x, hx, fun _ => hxU⟩
  have hclosed : IsClosed {p : Fin 1 → ℝ | p 0 ∈ Icc a b} :=
    isClosed_Icc.preimage (continuous_apply 0)
  obtain ⟨p, hp, hpM⟩ := hM 1 _ hclosed hfat
  exact ⟨p 0, hpM 0, hp⟩

/-- A set meeting every fat closed set is dense. -/
theorem MeetsFat.dense {M : Set ℝ} (hM : MeetsFat M) : Dense M := by
  refine Metric.dense_iff.2 fun x r hr => ?_
  obtain ⟨y, hyM, hy⟩ := hM.exists_mem_Icc (by linarith : x - r / 2 < x + r / 2)
  refine ⟨y, ?_, hyM⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith [hy.1, hy.2]

/-- There are at most continuum many closed subsets of `ℝⁿ`. -/
theorem mk_isClosed_le (n : ℕ) : #{F : Set (Fin n → ℝ) // IsClosed F} ≤ 𝔠 := by
  let B := countableBasis (Fin n → ℝ)
  let Φ : {F : Set (Fin n → ℝ) // IsClosed F} → Set B := fun F => {b | Disjoint b.val F.val}
  have hΦ : Function.Injective Φ := by
    intro F G h
    have key : ∀ H : {F : Set (Fin n → ℝ) // IsClosed F},
        H.valᶜ = ⋃₀ (Subtype.val '' Φ H) := by
      intro H
      rw [(isBasis_countableBasis _).open_eq_sUnion' H.property.isOpen_compl]
      congr 1
      ext s
      simp only [mem_ofPred_eq, mem_image, Φ, Subtype.exists, exists_and_right, exists_eq_right]
      exact ⟨fun ⟨hs, hsub⟩ => ⟨hs, subset_compl_iff_disjoint_right.1 hsub⟩,
        fun ⟨hs, hd⟩ => ⟨hs, subset_compl_iff_disjoint_right.2 hd⟩⟩
    have := key F
    rw [h, ← key G] at this
    exact Subtype.ext (compl_injective this)
  refine (mk_le_of_injective hΦ).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (countable_countableBasis _).le_aleph0

/-- **Okunev–Tamano (finite powers).** There are pairwise disjoint sets `M r` of reals (`r : ℝ`),
each meeting every fat closed set. -/
theorem exists_pairwiseDisjoint_meetsFat :
    ∃ M : ℝ → Set ℝ, Pairwise (fun r r' => Disjoint (M r) (M r')) ∧ ∀ r, MeetsFat (M r) := by
  classical
  let Task := ℝ × Σ n : ℕ, {F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F}
  have hTask : #Task ≤ 𝔠 := by
    simp only [Task, mk_prod, lift_id, mk_real, mk_sigma]
    have h1 : ∀ n : ℕ, #{F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F} ≤ 𝔠 := fun n =>
      (mk_le_of_injective (f := fun F : {F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F} =>
        (⟨F.val, F.property.1⟩ : {F : Set (Fin n → ℝ) // IsClosed F}))
        fun a b h => by
          simp only [Subtype.mk.injEq] at h
          exact Subtype.ext h).trans (mk_isClosed_le n)
    have h2 : sum (fun n : ℕ => #{F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F}) ≤ 𝔠 := by
      refine (sum_le_mk_mul_iSup _).trans ?_
      rw [mk_nat]
      calc ℵ₀ * ⨆ n : ℕ, #{F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F} ≤ ℵ₀ * 𝔠 :=
            by gcongr; exact ciSup_le' h1
        _ = 𝔠 := aleph0_mul_continuum
    calc 𝔠 * sum (fun n : ℕ => #{F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F}) ≤ 𝔠 * 𝔠 :=
          by gcongr
      _ = 𝔠 := continuum_mul_self
  let T := (𝔠).ord.ToType
  have hT : #T = 𝔠 := mk_ord_toType _
  have hIio : ∀ t : T, #(Iio t) < 𝔠 := fun t => by
    have := mk_Iio_lt t (by rw [hT, Ordinal.type_toType])
    rwa [hT] at this
  have : Nonempty Task := ⟨(0, ⟨0, ⟨univ, isClosed_univ,
    fun _ _ => ⟨Fin.elim0, trivial, fun i => i.elim0⟩⟩⟩)⟩
  obtain ⟨task, htask⟩ : ∃ task : T → Task, Function.Surjective task := by
    have hle : #Task ≤ #T := hT ▸ hTask
    obtain ⟨emb⟩ := Cardinal.le_def _ _ |>.1 hle
    exact ⟨Function.invFun emb, Function.invFun_surjective emb.injective⟩
  let step : (t : T) → ((s : T) → s < t → Set ℝ) → Set ℝ := fun t rec =>
    if h : #(⋃ (s : T) (hs : s < t), rec s hs) < 𝔠 then
      range (Classical.choose ((task t).2.2.property.2 _ h)) else ∅
  let pt : T → Set ℝ := wellFounded_lt.fix (C := fun _ => Set ℝ) step
  have hpt : ∀ t, pt t = step t (fun s _ => pt s) := fun t => wellFounded_lt.fix_eq step t
  have hfin : ∀ t, (pt t).Finite := by
    intro t
    rw [hpt]
    simp only [step]
    split_ifs
    · exact finite_range _
    · exact finite_empty
  have hused : ∀ t, #(⋃ (s : T) (_ : s < t), pt s) < 𝔠 := by
    intro t
    have heq : (⋃ (s : T) (_ : s < t), pt s) = ⋃ s : Iio t, pt s := by
      ext x
      simp only [mem_iUnion, exists_prop, Subtype.exists, mem_Iio]
    rw [heq]
    refine (mk_iUnion_le _).trans_lt ?_
    have hsup : ⨆ s : Iio t, #(pt s) ≤ ℵ₀ :=
      ciSup_le' fun s => (lt_aleph0_iff_set_finite.2 (hfin s)).le
    exact (by gcongr : #(Iio t) * ⨆ s : Iio t, #(pt s) ≤ #(Iio t) * ℵ₀).trans_lt
      (mul_lt_of_lt aleph0_le_continuum (hIio t) aleph0_lt_continuum)
  have hspec : ∀ t, ∃ p : Fin (task t).2.1 → ℝ, p ∈ (task t).2.2.val ∧
      (∀ i, p i ∉ ⋃ (s : T) (_ : s < t), pt s) ∧ pt t = range p := by
    intro t
    have h := hused t
    rw [hpt]
    simp only [step, h, ↓reduceDIte]
    obtain ⟨h1, h2⟩ := Classical.choose_spec ((task t).2.2.property.2 _ h)
    exact ⟨_, h1, h2, rfl⟩
  have hdisj : ∀ s t, s < t → Disjoint (pt s) (pt t) := by
    intro s t hst
    obtain ⟨p, -, hp, hpt'⟩ := hspec t
    rw [Set.disjoint_left]
    intro x hxs hxt
    rw [hpt'] at hxt
    obtain ⟨i, rfl⟩ := hxt
    exact hp i (mem_iUnion₂.2 ⟨s, hst, hxs⟩)
  have hdisj' : ∀ s t, s ≠ t → Disjoint (pt s) (pt t) := by
    intro s t hst
    rcases lt_or_gt_of_ne hst with h | h
    · exact hdisj s t h
    · exact (hdisj t s h).symm
  refine ⟨fun r => ⋃ (t : T) (_ : (task t).1 = r), pt t, ?_, ?_⟩
  · intro r r' hrr'
    rw [Set.disjoint_left]
    intro x hx hx'
    obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.1 hx
    obtain ⟨t', ht', hxt'⟩ := mem_iUnion₂.1 hx'
    have hne : t ≠ t' := by
      rintro rfl
      exact hrr' (ht.symm.trans ht')
    exact Set.disjoint_left.1 (hdisj' t t' hne) hxt hxt'
  · intro r n F hFc hfat
    obtain ⟨t, ht⟩ := htask (r, ⟨n, ⟨F, hFc, hfat⟩⟩)
    have hsp := hspec t
    revert hsp
    rw [ht]
    rintro ⟨p, hpF, -, hpt'⟩
    refine ⟨p, hpF, fun i => mem_iUnion₂.2 ⟨t, by rw [ht], ?_⟩⟩
    rw [hpt']
    exact mem_range_self i

/-- **The partition used by Reznichenko.** There are disjoint sets `A` and `B` of reals, each
meeting every fat closed set, whose complement `(A ∪ B)ᶜ` is dense and uncountable. -/
theorem exists_okunevTamano_partition :
    ∃ A B : Set ℝ, Disjoint A B ∧ MeetsFat A ∧ MeetsFat B ∧ Dense (A ∪ B)ᶜ ∧
      ¬ ((A ∪ B)ᶜ).Countable := by
  obtain ⟨M, hdisj, hM⟩ := exists_pairwiseDisjoint_meetsFat
  refine ⟨M 0, M 1, hdisj zero_ne_one, hM 0, hM 1, ?_, ?_⟩
  · refine (hM 2).dense.mono fun x hx hx01 => ?_
    rcases hx01 with h | h
    · exact Set.disjoint_left.1 (hdisj (by norm_num : (2 : ℝ) ≠ 0)) hx h
    · exact Set.disjoint_left.1 (hdisj (by norm_num : (2 : ℝ) ≠ 1)) hx h
  · intro hC
    have hpt : ∀ r : ({0, 1}ᶜ : Set ℝ), ∃ x, x ∈ M r := fun r =>
      let ⟨x, hx, _⟩ := (hM r).exists_mem_Icc zero_lt_one
      ⟨x, hx⟩
    choose g hg using hpt
    have hgC : ∀ r, g r ∈ (M 0 ∪ M 1)ᶜ := by
      intro r hr
      have hr' := r.property
      simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hr'
      rcases hr with h | h
      · exact Set.disjoint_left.1 (hdisj hr'.1) (hg r) h
      · exact Set.disjoint_left.1 (hdisj hr'.2) (hg r) h
    have hinj : Function.Injective fun r => (⟨g r, hgC r⟩ : ↥((M 0 ∪ M 1)ᶜ)) := by
      intro r r' h
      by_contra hne
      have hne' : (r : ℝ) ≠ r' := fun h' => hne (Subtype.ext h')
      simp only [Subtype.mk.injEq] at h
      exact Set.disjoint_left.1 (hdisj hne') (hg r) (by rw [h]; exact hg r')
    have : ({0, 1}ᶜ : Set ℝ).Countable := by
      have := hC.to_subtype
      exact countable_coe_iff.1 (Function.Injective.countable hinj)
    exact not_countable_univ (by
      simpa using this.union ((countable_singleton 1).insert 0))

end TopologyByExample.FreeBoolean
