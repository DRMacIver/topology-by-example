/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Metrizable.Basic
import Mathlib.NumberTheory.Real.Irrational

/-!
# A partition of the unit interval into two Menger sets

Under the continuum hypothesis the real line is the union of two disjoint sets which contain dense
sets, and such that the traces of both on the unit interval are Menger spaces. The sum of the two
traces is a zero-dimensional separable metrizable space with the Menger property, and its topology
refines that of the unit interval. So a zero-dimensional normal space which refines a compact
Hausdorff space of positive dimension can be a Menger space, which refutes, under the continuum
hypothesis, the statement asked for by Lelek (Houston Problem Book, Problem 98).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MengerPartition

/-! ### Recursion of length `ω₁` -/

/-- Let each countable chain of a preorder have an upper bound. Then `ℵ₁` many dense sets are met
by a chain. -/
theorem exists_chain {P T : Type} [Preorder P] (hT : #T ≤ ℵ₁) (p₀ : P)
    (hP : ∀ C : Set P, C.Countable → IsChain (· ≤ ·) C → ∃ p, ∀ q ∈ C, q ≤ p)
    (D : T → Set P) (hD : ∀ t p, ∃ q ∈ D t, p ≤ q) :
    ∃ s : T → P, (∀ t, s t ∈ D t ∧ p₀ ≤ s t) ∧ ∀ t t', s t ≤ s t' ∨ s t' ≤ s t := by
  classical
  have hord : #T ≤ (Ordinal.omega 1).card := by simpa using hT
  obtain ⟨φ⟩ : Nonempty (T ↪ (Ordinal.omega.{0} 1).ToType) := by
    rw [← Cardinal.le_def, Cardinal.mk_toType]
    exact hord
  let _ : LinearOrder T := LinearOrder.lift' φ φ.injective
  have hwf : WellFoundedLT T := StrictMono.wellFoundedLT (f := φ) fun _ _ h ↦ h
  have : Nonempty P := ⟨p₀⟩
  have hct : ∀ t : T, (Iio t).Countable := fun t ↦ by
    let o : T → Ordinal.{0} := fun t ↦ (Ordinal.ToType.toOrd (φ t)).val
    have ho : StrictMono o := fun a b h ↦ Ordinal.ToType.mk.symm.strictMono (h : φ a < φ b)
    exact MapsTo.countable_of_injOn (t := Iio (o t)) (f := o) (fun a ha ↦ ho ha)
      ho.injective.injOn
      (Cardinal.countable_Iio_of_lt_omega_one (Ordinal.ToType.toOrd (φ t)).property)
  choose! ub hub using hP
  choose e heD he using hD
  let C : (t : T) → ((t' : T) → t' < t → P) → Set P := fun t f ↦
    insert p₀ {p | ∃ t', ∃ h : t' < t, f t' h = p}
  let s : T → P := (wellFounded_lt (α := T)).fix fun t f ↦ e t (ub (C t f))
  have hs : ∀ t, s t = e t (ub (insert p₀ (s '' Iio t))) := fun t ↦ by
    rw [show s t = _ from (wellFounded_lt (α := T)).fix_eq _ t]
    congr 2
    ext p
    simp only [C, mem_insert_iff, mem_image, mem_Iio, exists_prop, mem_ofPred_eq]
    rfl
  have key : ∀ t, p₀ ≤ s t ∧ ∀ t' < t, s t' ≤ s t := by
    intro t
    induction t using WellFoundedLT.induction with
    | ind t ih =>
      have hch : IsChain (· ≤ ·) (insert p₀ (s '' Iio t)) := by
        rintro _ (rfl | ⟨a, ha, rfl⟩) _ (rfl | ⟨b, hb, rfl⟩) hne
        · exact (hne rfl).elim
        · exact .inl (ih b hb).1
        · exact .inr (ih a ha).1
        · rcases lt_trichotomy a b with h | rfl | h
          · exact .inl ((ih b hb).2 a h)
          · exact (hne rfl).elim
          · exact .inr ((ih a ha).2 b h)
      have h1 := hub _ (((hct t).image s).insert p₀) hch
      have h2 : ∀ q ∈ insert p₀ (s '' Iio t), q ≤ s t := fun q hq ↦ by
        rw [hs t]
        exact (h1 q hq).trans (he _ _)
      exact ⟨h2 _ (mem_insert _ _), fun t' ht' ↦ h2 _ (mem_insert_of_mem _ ⟨t', ht', rfl⟩)⟩
  refine ⟨s, fun t ↦ ⟨?_, (key t).1⟩, fun t t' ↦ ?_⟩
  · rw [hs t]
    exact heD _ _
  · rcases lt_trichotomy t t' with h | rfl | h
    · exact .inl ((key t').2 t h)
    · exact .inl le_rfl
    · exact .inr ((key t).2 t' h)

/-! ### The partition -/

/-- Two disjoint `σ`-compact sets. -/
structure State where
  /-- The two sets. -/
  S : Bool → Set ℝ
  /-- They are `σ`-compact. -/
  compact : ∀ b, IsSigmaCompact (S b)
  /-- They are disjoint. -/
  disj : ∀ b, Disjoint (S b) (S !b)

instance : Preorder State := Preorder.lift State.S

theorem State.le_def {p q : State} : p ≤ q ↔ ∀ b, p.S b ⊆ q.S b := Iff.rfl

theorem exists_bound (C : Set State) (hC : C.Countable) (h : IsChain (· ≤ ·) C) :
    ∃ p, ∀ q ∈ C, q ≤ p := by
  refine ⟨⟨fun b ↦ ⋃ q ∈ C, q.S b, fun b ↦ isSigmaCompact_biUnion hC fun q _ ↦ q.compact b,
    fun b ↦ ?_⟩, fun q hq b x hx ↦ mem_iUnion₂.2 ⟨q, hq, hx⟩⟩
  rw [Set.disjoint_left]
  intro x hx hx'
  obtain ⟨q, hq, hx⟩ := mem_iUnion₂.1 hx
  obtain ⟨r, hr, hx'⟩ := mem_iUnion₂.1 hx'
  rcases h.total hq hr with h' | h'
  · exact Set.disjoint_left.1 (r.disj b) (h' b hx) hx'
  · exact Set.disjoint_left.1 (q.disj b) hx (h' _ hx')

/-- Add a `σ`-compact set to one of the two sets. -/
theorem exists_add (p : State) (b : Bool) {E : Set ℝ} (hE : IsSigmaCompact E)
    (h : Disjoint E (p.S !b)) : ∃ q : State, p ≤ q ∧ E ⊆ q.S b := by
  have hu : IsSigmaCompact (p.S b ∪ E) := by
    rw [union_eq_iUnion]
    exact isSigmaCompact_iUnion _ fun c ↦ by cases c <;> [exact hE; exact p.compact b]
  have hd : Disjoint (p.S b ∪ E) (p.S !b) := disjoint_union_left.2 ⟨p.disj b, h⟩
  refine ⟨⟨fun c ↦ if c = b then p.S b ∪ E else p.S c, fun c ↦ ?_, fun c ↦ ?_⟩, fun c ↦ ?_, ?_⟩
  · by_cases hc : c = b
    · simpa only [hc, ite_true] using hu
    · simpa only [hc, ite_false] using p.compact c
  · cases c <;> cases b
    · simpa using hd
    · simpa using hd.symm
    · simpa using hd.symm
    · simpa using hd
  · by_cases hc : c = b
    · subst hc
      simp
    · simp [hc]
  · simp

/-- The tasks for the covers. -/
def Task (u : ℕ → ℕ → Set ℝ) (b : Bool) : Set State :=
  {p | (∃ x ∈ Icc (0 : ℝ) 1, x ∈ p.S b ∧ x ∉ ⋂ n, ⋃ k, u n k) ∨
    ∃ g : ℕ → ℕ, Icc 0 1 \ ⋃ n, ⋃ k ∈ Iic (g n), u n k ⊆ p.S !b}

theorem task_dense {u : ℕ → ℕ → Set ℝ} (hu : ∀ n k, IsOpen (u n k)) (b : Bool) (p : State) :
    ∃ q ∈ Task u b, p ≤ q := by
  by_cases h : ∃ x ∈ Icc (0 : ℝ) 1, x ∉ p.S !b ∧ x ∉ ⋂ n, ⋃ k, u n k
  · obtain ⟨x, hx, h1, h2⟩ := h
    obtain ⟨q, hpq, hq⟩ := exists_add p b (E := {x}) isCompact_singleton.isSigmaCompact
      (disjoint_singleton_left.2 h1)
    exact ⟨q, .inl ⟨x, hx, hq rfl, h2⟩, hpq⟩
  · push Not at h
    obtain ⟨K, hK, hKu⟩ := p.compact b
    have h1 : ∀ n, ∃ g : ℕ, K n ∩ Icc 0 1 ⊆ ⋃ k ∈ Iic g, u n k := fun n ↦ by
      have hsub : K n ∩ Icc 0 1 ⊆ ⋃ k, u n k := fun x hx ↦ by
        have hxb : x ∈ p.S b := hKu ▸ mem_iUnion.2 ⟨n, hx.1⟩
        exact mem_iInter.1 (h x hx.2 (Set.disjoint_left.1 (p.disj b) hxb)) n
      obtain ⟨F, hF⟩ := ((hK n).inter_right isClosed_Icc).elim_finite_subcover _ (hu n) hsub
      refine ⟨F.sup id, hF.trans (iUnion₂_subset fun k hk ↦ ?_)⟩
      exact subset_biUnion_of_mem (u := fun k ↦ u n k) (mem_Iic.2 (Finset.le_sup (f := id) hk))
    choose g hg using h1
    have hE : IsCompact (Icc 0 1 \ ⋃ n, ⋃ k ∈ Iic (g n), u n k) :=
      isCompact_Icc.diff (isOpen_iUnion fun n ↦ isOpen_biUnion fun k _ ↦ hu n k)
    obtain ⟨q, hpq, hq⟩ := exists_add p (!b) hE.isSigmaCompact (by
      rw [Bool.not_not, Set.disjoint_left]
      rintro x ⟨hx, hxn⟩ hxb
      obtain ⟨n, hn⟩ := mem_iUnion.1 (hKu ▸ hxb : x ∈ ⋃ n, K n)
      exact hxn (mem_iUnion.2 ⟨n, hg n ⟨hn, hx⟩⟩))
    exact ⟨q, .inr ⟨g, hq⟩, hpq⟩

/-- Under the continuum hypothesis there is a set which, together with its complement, satisfies all
conditions given by sequences of members of a countable base. -/
theorem exists_partition (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (B : ℕ → Set ℝ) (hB : ∀ k, IsOpen (B k)) :
    ∃ A : Bool → Set ℝ, (∀ b x, x ∈ A b ↔ x ∉ A !b) ∧
      (∀ b, ∀ x y : ℝ, x < y → ∃ z ∈ A b, x < z ∧ z < y) ∧
      ∀ (b : Bool) (c : Set (ℕ × ℕ)),
        (∀ x ∈ Icc (0 : ℝ) 1, x ∈ A b → ∀ n, ∃ k, (n, k) ∈ c ∧ x ∈ B k) →
        ∃ g : ℕ → ℕ, ∀ x ∈ Icc (0 : ℝ) 1, x ∈ A b → ∃ n, ∃ k ≤ g n, (n, k) ∈ c ∧ x ∈ B k := by
  let u : Set (ℕ × ℕ) → ℕ → ℕ → Set ℝ := fun c n k ↦ {x | (n, k) ∈ c ∧ x ∈ B k}
  have hu : ∀ c n k, IsOpen (u c n k) := fun c n k ↦ isOpen_const.inter (hB k)
  let D : ℝ ⊕ (Bool × Set (ℕ × ℕ)) → Set State := Sum.elim (fun x ↦ {p | ∃ b, x ∈ p.S b})
    fun t ↦ Task (u t.2) t.1
  have hD : ∀ t p, ∃ q ∈ D t, p ≤ q := by
    rintro (x | ⟨b, c⟩) p
    · by_cases h : x ∈ p.S false
      · exact ⟨p, ⟨_, h⟩, le_rfl⟩
      · obtain ⟨q, hpq, hq⟩ := exists_add p true (E := {x}) isCompact_singleton.isSigmaCompact
          (disjoint_singleton_left.2 h)
        exact ⟨q, ⟨true, hq rfl⟩, hpq⟩
    · exact task_dense (hu c) b p
  have hcard : #(ℝ ⊕ (Bool × Set (ℕ × ℕ))) ≤ ℵ₁ := by
    rw [← hCH, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_set, Cardinal.mk_real]
    simp
  let p₀ : State := ⟨fun b ↦ range fun q : ℚ ↦ (q : ℝ) + if b then 0 else √2, fun b ↦ by
      rw [← iUnion_singleton_eq_range]
      exact isSigmaCompact_iUnion_of_isCompact _ fun _ ↦ isCompact_singleton, fun b ↦ by
      have key : ∀ p q : ℚ, (p : ℝ) + 0 ≠ q + √2 := fun p q h ↦
        irrational_sqrt_two ⟨p - q, by push_cast; linarith⟩
      rw [Set.disjoint_left]
      rintro _ ⟨p, rfl⟩ ⟨q, hq⟩
      cases b
      · exact key q p (by simpa using hq)
      · exact key p q (by simpa using hq.symm)⟩
  obtain ⟨s, hs, hch⟩ := exists_chain hcard p₀ exists_bound D hD
  let A : Bool → Set ℝ := fun b ↦ ⋃ t, (s t).S b
  have hdis : ∀ b x, x ∈ A b → x ∉ A !b := fun b x hx hx' ↦ by
    obtain ⟨t, ht⟩ := mem_iUnion.1 hx
    obtain ⟨t', ht'⟩ := mem_iUnion.1 hx'
    rcases hch t t' with h | h
    · exact Set.disjoint_left.1 ((s t').disj b) (h b ht) ht'
    · exact Set.disjoint_left.1 ((s t).disj b) ht (h _ ht')
  refine ⟨A, fun b x ↦ ⟨hdis b x, fun hx ↦ ?_⟩, fun b x y hxy ↦ ?_, fun b c hc ↦ ?_⟩
  · obtain ⟨b', hb'⟩ := (hs (.inl x)).1
    have hx' : x ∈ A b' := mem_iUnion.2 ⟨_, hb'⟩
    by_cases h : b' = b
    · exact h ▸ hx'
    · rw [Bool.eq_not_of_ne h] at hx'
      exact (hx hx').elim
  · obtain ⟨q, h1, h2⟩ := exists_rat_btwn (sub_lt_sub_right hxy (if b then 0 else √2))
    refine ⟨q + if b then 0 else √2, mem_iUnion.2 ⟨.inl 0, (hs (.inl 0)).2 b ⟨q, rfl⟩⟩, ?_, ?_⟩ <;>
      linarith
  · rcases (hs (.inr (b, c))).1 with ⟨x, hx, hxS, hxn⟩ | ⟨g, hg⟩
    · refine (hxn (mem_iInter.2 fun n ↦ mem_iUnion.2 ?_)).elim
      exact hc x hx (mem_iUnion.2 ⟨_, hxS⟩) n
    · refine ⟨g, fun x hx hxA ↦ ?_⟩
      by_contra hcon
      refine hdis b x hxA (mem_iUnion.2 ⟨.inr (b, c), hg ⟨hx, fun h ↦ hcon ?_⟩⟩)
      obtain ⟨n, hn⟩ := mem_iUnion.1 h
      obtain ⟨k, hk, hkx⟩ := mem_iUnion₂.1 hn
      exact ⟨n, k, hk, hkx⟩

/-! ### The example -/

/-- TBE-OP-3612: under the continuum hypothesis there is a zero-dimensional normal space with the
Menger property which refines a compact Hausdorff space of positive dimension. -/
theorem op3612 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ HoustonAndNadlerContinua.LelekNormalZeroDimRefiningCompactPosDimNotMenger := by
  classical
  intro H
  obtain ⟨B, hBne, hBb⟩ : ∃ B : ℕ → Set ℝ, (∀ k, IsOpen (B k)) ∧
      ∀ x U, IsOpen U → x ∈ U → ∃ k, x ∈ B k ∧ B k ⊆ U := by
    have hne : (countableBasis ℝ).Nonempty := by
      obtain ⟨V, hV, -⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
        (mem_univ (0 : ℝ)) isOpen_univ
      exact ⟨V, hV⟩
    obtain ⟨B, hB⟩ := (countable_countableBasis ℝ).exists_eq_range hne
    refine ⟨B, fun k ↦ isOpen_of_mem_countableBasis (hB ▸ mem_range_self k), fun x U hU hx ↦ ?_⟩
    obtain ⟨V, hV, h1, h2⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hx hU
    obtain ⟨k, rfl⟩ := hB ▸ hV
    exact ⟨k, h1, h2⟩
  obtain ⟨A, hA, hAd, hAm⟩ := exists_partition hCH B hBne
  let X := Icc (0 : ℝ) 1
  have hcomp : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_Icc
  have hT2 : T2Space X := inferInstance
  have hind0 : ¬ SmallInductiveDimLe 0 X := by
    intro h
    obtain ⟨V, hV, h0, hV1, hf⟩ := h ⟨0, left_mem_Icc.2 zero_le_one⟩ {x | x.val < 1}
      (isOpen_lt continuous_subtypeVal continuous_const) (zero_lt_one (α := ℝ))
    have hconn : PreconnectedSpace X := isPreconnected_iff_preconnectedSpace.1 isPreconnected_Icc
    have hu := (isClopen_iff_frontier_eq_empty.2 hf).eq_univ ⟨_, h0⟩
    have : (⟨1, right_mem_Icc.2 zero_le_one⟩ : X) ∈ V := hu ▸ mem_univ _
    exact lt_irrefl (1 : ℝ) (hV1 this)
  let t₂ : TopologicalSpace X := inferInstance
  let φ : X → ℝ × Bool := fun x ↦ (x, decide (x.val ∈ A true))
  have hφ : ∀ (x : X) b, (φ x).2 = b ↔ x.val ∈ A b := fun x b ↦ by
    cases b
    · rw [hA false x]
      simp [φ]
    · simp [φ]
  let t₁ : TopologicalSpace X := .induced φ inferInstance
  have hind : @IsInducing _ _ t₁ _ φ := @IsInducing.mk _ _ t₁ _ φ rfl
  have hemb : @IsEmbedding _ _ t₁ _ φ :=
    @IsEmbedding.mk _ _ t₁ _ φ hind fun x y h ↦ Subtype.ext (congrArg Prod.fst h)
  have hle : t₁ ≤ t₂ := by
    have h1 : @Continuous X ℝ t₁ _ fun x ↦ (φ x).1 :=
      @Continuous.comp _ _ _ t₁ _ _ _ _ continuous_fst
        (@IsInducing.continuous _ _ φ _ t₁ hind)
    exact continuous_iff_le_induced.1 h1
  have hopen : ∀ (U : Set ℝ) b, IsOpen U → IsOpen[t₁] {x : X | x.val ∈ U ∧ x.val ∈ A b} := by
    intro U b hU
    refine isOpen_induced_iff.2 ⟨U ×ˢ {b}, hU.prod (isOpen_discrete _), ?_⟩
    ext x
    exact and_congr_right fun _ ↦ hφ x b
  have hbase : ∀ (x : X) (W : Set X), IsOpen[t₁] W → x ∈ W → ∀ b, x.val ∈ A b →
      ∃ U, IsOpen U ∧ x.val ∈ U ∧ ∀ y : X, y.val ∈ U → y.val ∈ A b → y ∈ W := by
    intro x W hW hx b hb
    obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
    refine ⟨{z | (z, b) ∈ W'}, hW'.preimage (by fun_prop), ?_, fun y hy hyb ↦ ?_⟩
    · rw [mem_ofPred_eq, ← (hφ x b).2 hb]
      exact hx
    · rw [mem_ofPred_eq, ← (hφ y b).2 hyb] at hy
      exact hy
  refine H X t₁ t₂ hle ?_ ?_ ?_ hcomp hT2 hind0 ?_
  · have := @IsEmbedding.metrizableSpace _ _ t₁ _ _ _ hemb
    exact @T4Space.toNormalSpace _ t₁ (@T5Space.toT4Space _ t₁ inferInstance)
  · exact @IsEmbedding.t1Space _ _ t₁ _ _ φ hemb
  · intro x W hW hx
    obtain ⟨b, hb⟩ : ∃ b, x.val ∈ A b := ⟨_, (hφ x _).1 rfl⟩
    obtain ⟨U, hU, hxU, h⟩ := hbase x W hW hx b hb
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU _ hxU
    obtain ⟨c, hc, hc1, hc2⟩ := hAd (!b) (x - ε) x (by linarith)
    obtain ⟨d, hd, hd1, hd2⟩ := hAd (!b) x (x + ε) (by linarith)
    have hV : {y : X | y.val ∈ Ioo c d ∧ y.val ∈ A b} =
        {y : X | y.val ∈ Icc c d ∧ y.val ∈ A b} := by
      ext y
      refine and_congr_left fun hy ↦ ⟨fun h ↦ Ioo_subset_Icc_self h, fun h ↦ ⟨?_, ?_⟩⟩
      · exact lt_of_le_of_ne h.1 fun h' ↦ (hA b _).1 hy (h' ▸ hc)
      · exact lt_of_le_of_ne h.2 fun h' ↦ (hA b _).1 hy (h' ▸ hd)
    have ho := hopen (Ioo c d) b isOpen_Ioo
    have hcl : IsClosed[t₁] {y : X | y.val ∈ Ioo c d ∧ y.val ∈ A b} := by
      rw [← @isOpen_compl_iff _ _ t₁, hV]
      convert @IsOpen.union _ _ _ t₁ (hopen (Icc c d)ᶜ b isClosed_Icc.isOpen_compl)
        (hopen univ (!b) isOpen_univ) using 1
      ext y
      have := hA b y
      simp only [mem_compl_iff, mem_ofPred_eq, mem_union, mem_univ, true_and]
      tauto
    refine ⟨_, ho, ⟨⟨hc2, hd1⟩, hb⟩, fun y hy ↦ h y (hball ?_) hy.2, ?_⟩
    · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hy.1.1, hy.1.2]
    · exact @IsClopen.frontier_eq _ t₁ _ ⟨hcl, ho⟩
  · intro 𝒰 h𝒰
    let c : Bool → Set (ℕ × ℕ) := fun b ↦
      {p | ∃ W ∈ 𝒰 p.1, ∀ y : X, y.val ∈ B p.2 → y.val ∈ A b → y ∈ W}
    have hc : ∀ b, ∃ g : ℕ → ℕ, ∀ x ∈ Icc (0 : ℝ) 1, x ∈ A b →
        ∃ n, ∃ k ≤ g n, (n, k) ∈ c b ∧ x ∈ B k := fun b ↦ by
      refine hAm b (c b) fun x hx hxA n ↦ ?_
      obtain ⟨W, hW, hxW⟩ := (h𝒰 n).covers ⟨x, hx⟩
      obtain ⟨U, hU, hxU, h⟩ := hbase _ W ((h𝒰 n).isOpen W hW) hxW b hxA
      obtain ⟨k, h1, h2⟩ := hBb x U hU hxU
      exact ⟨k, ⟨W, hW, fun y hy ↦ h y (h2 hy)⟩, h1⟩
    choose g hg using hc
    have hch : ∀ b (p : ℕ × ℕ), ∃ W, p ∈ c b → W ∈ 𝒰 p.1 ∧
        ∀ y : X, y.val ∈ B p.2 → y.val ∈ A b → y ∈ W := fun b p ↦ by
      by_cases h : p ∈ c b
      · obtain ⟨W, hW⟩ := h
        exact ⟨W, fun _ ↦ hW⟩
      · exact ⟨∅, fun h' ↦ (h h').elim⟩
    choose W hW using hch
    let F : ℕ → Set (Set X) := fun n ↦ ⋃ b, (fun k ↦ W b (n, k)) '' {k | k ≤ g b n ∧ (n, k) ∈ c b}
    have hF : ∀ n, F n ⊆ 𝒰 n := fun n ↦ iUnion_subset fun b ↦ by
      rintro _ ⟨k, hk, rfl⟩
      exact (hW b _ hk.2).1
    have hcov : ∀ x : X, ∃ V ∈ ⋃ n, F n, x ∈ V := fun x ↦ by
      obtain ⟨b, hb⟩ : ∃ b, x.val ∈ A b := ⟨_, (hφ x _).1 rfl⟩
      obtain ⟨n, k, hk, hkc, hx⟩ := hg b x x.property hb
      exact ⟨_, mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨b, k, ⟨hk, hkc⟩, rfl⟩⟩, (hW b _ hkc).2 x hx hb⟩
    refine ⟨F, fun n ↦ ⟨finite_iUnion fun b ↦ ((finite_Iic (g b n)).subset ?_).image _, hF n⟩,
      ⟨⟨?_, hcov, ?_⟩, ?_⟩⟩
    · exact fun k (hk : k ≤ g b n ∧ _) ↦ hk.1
    · obtain ⟨V, hV, -⟩ := hcov ⟨0, left_mem_Icc.2 zero_le_one⟩
      exact ⟨V, hV⟩
    · intro h
      obtain ⟨n, hn⟩ := mem_iUnion.1 h
      exact (h𝒰 n).not_univ (hF n hn)
    · intro V hV
      obtain ⟨n, hn⟩ := mem_iUnion.1 hV
      exact (h𝒰 n).isOpen V (hF n hn)

end TopologyByExample.OpenProblems.Resolved.MengerPartition
