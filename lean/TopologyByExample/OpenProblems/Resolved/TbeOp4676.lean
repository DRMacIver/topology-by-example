/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
import TopologyByExample.Theorems.LeafBundle023
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Closed maps with `m-C` fibres onto weak `C`-spaces (TBE-OP-4676 and TBE-OP-4677)

Both statements are false. The space is a variant of Filippov's split interval construction
(see Engelking, *Theory of Dimensions, Finite and Infinite*, Problem 3.3.F).

Let `T = [0, ω₁]` and choose `r : ℝ → [0, ω₁)` with all fibres dense. Inside
`T × I^ℕ × 2^(ℕ × ℝ)`, take the closed set of points `(α, t, c)` where `c (i, d)` records on
which side of `d` the number `t i` lies, as long as `α ≤ r d`, and is `false` afterwards. This is
compact. Its part `X` below `ω₁` is countably compact and normal, and projects by a closed map
onto `[0, ω₁)` with compact zero-dimensional fibres. The fibre over `ω₁` is the Hilbert cube.
Disjoint closed subsets of `X` have disjoint closures in the compactification. With countable
compactness and the Brouwer fixed point theorem, this shows that disjoint open refinements of the
covers `{t n < 2/3}`, `{t n > 1/3}` never cover `X`. Hence `X` is not `m-C` for `m ≥ 2`. Disjoint
open expansions of the pairs of nonempty closed sets `{t n ≥ 2/3}`, `{t n ≤ 1/3}` would refine
these same covers, so `X` is not `w-m-C` either; no empty families are used.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Function Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Resolved.TbeOp4676

/-! ### The ordinals -/

/-- The countable ordinals. -/
abbrev W : Type := (ℵ_ 1).ord.ToType

/-- The closed ordinal interval `[0, ω₁]`. -/
abbrev T : Type := WithTop W

theorem mk_W : #W = ℵ_ 1 := Cardinal.mk_ord_toType _

instance : Nonempty W := by
  rw [← Cardinal.mk_ne_zero_iff, mk_W]
  exact (Cardinal.aleph_pos 1).ne'

noncomputable instance : OrderBot W := WellFoundedLT.toOrderBot W

noncomputable instance : ConditionallyCompleteLinearOrderBot W :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot W

noncomputable instance : TopologicalSpace T := Preorder.topology T

instance : OrderTopology T := ⟨rfl⟩

instance : CompactSpace T := by
  refine ⟨?_⟩
  have h : (Set.univ : Set T) = Icc ⊥ ⊤ := by
    ext x
    simp
  rw [h]
  exact isCompact_Icc

theorem countable_Iic (w : W) : (Iic w).Countable := by
  have h : (Iio w).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, ← Cardinal.lt_aleph_one_iff]
    exact (Cardinal.mk_Iio_lt w (by rw [mk_W, Ordinal.type_toType])).trans_eq mk_W
  rw [← insert_Iio]
  exact h.insert w

theorem bounded (g : ℕ → T) (hg : ∀ n, g n < ⊤) : ∃ b : T, b < ⊤ ∧ ∀ n, g n < b := by
  choose w hw using fun n ↦ WithTop.ne_top_iff_exists.mp (hg n).ne
  have h : ∃ b : W, ∀ n, w n < b := by
    by_contra hn
    push Not at hn
    have hc : (Set.univ : Set W).Countable :=
      (countable_iUnion fun n ↦ countable_Iic (w n)).mono fun x _ ↦
        mem_iUnion.mpr (hn x)
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_univ, mk_W] at hc
    exact hc.not_gt Cardinal.aleph0_lt_aleph_one
  obtain ⟨b, hb⟩ := h
  refine ⟨b, WithTop.coe_lt_top b, fun n ↦ ?_⟩
  rw [← hw n]
  exact WithTop.coe_lt_coe.mpr (hb n)

theorem isClopen_Iic {x : T} (hx : x < ⊤) : IsClopen (Iic x) := by
  refine ⟨isClosed_Iic, ?_⟩
  have hne : (Ioi x).Nonempty := ⟨⊤, hx⟩
  obtain ⟨c, hc, hmin⟩ := (wellFounded_lt (α := T)).has_min _ hne
  have h : Iic x = Iio c := by
    ext y
    refine ⟨fun hy ↦ show y < c from lt_of_le_of_lt (mem_Iic.mp hy) hc, fun hy ↦ ?_⟩
    exact le_of_not_gt fun h ↦ hmin y (mem_Ioi.mpr h) hy
  rw [h]
  exact isOpen_Iio

instance : TotallySeparatedSpace T := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  rcases lt_or_gt_of_ne hxy with h | h
  · exact ⟨Iic x, isClopen_Iic (h.trans_le le_top), mem_Iic.mpr le_rfl, not_le.mpr h⟩
  · exact ⟨(Iic y)ᶜ, (isClopen_Iic (h.trans_le le_top)).compl, not_le.mpr h,
      fun hy ↦ hy (mem_Iic.mpr le_rfl)⟩

/-! ### Zero-dimensional spaces -/

theorem ultra_of_td (Z : Type) [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    [TotallyDisconnectedSpace Z] : UltranormalSpace Z := by
  constructor
  intro A B ha hb hd
  apply ha.isCompact.induction_on
    (p := fun S ↦ ∃ U : Set Z, IsClopen U ∧ S ⊆ U ∧ B ⊆ Uᶜ)
  · exact ⟨∅, isClopen_empty, Subset.rfl, by simp⟩
  · rintro S S' hst ⟨U, hu, ht, he⟩
    exact ⟨U, hu, hst.trans ht, he⟩
  · rintro S S' ⟨U, hu, hs, ha⟩ ⟨V, hv, ht, hb⟩
    exact ⟨U ∪ V, hu.union hv, union_subset_union hs ht,
      fun x hx h ↦ h.elim (ha hx) (hb hx)⟩
  · intro x hx
    obtain ⟨U, hu, hU, he⟩ := exists_isClopen_mem_of_isOpen hb.isOpen_compl
      (show x ∈ Bᶜ from Set.disjoint_left.mp hd hx)
    exact ⟨U, mem_nhdsWithin_of_mem_nhds (hu.isOpen.mem_nhds hU), U, hu,
      Subset.rfl, fun _ hy h ↦ he h hy⟩

/-- A finite disjoint family of closed sets in an ultranormal space has a disjoint open
expansion, which covers the space if the family is nonempty. -/
theorem expand {Z : Type} [TopologicalSpace Z] [UltranormalSpace Z] (F : Set (Set Z))
    (hf : F.Finite) (hc : ∀ A ∈ F, IsClosed A) (hd : F.PairwiseDisjoint id) :
    ∃ O : Set Z → Set Z, (∀ A ∈ F, IsOpen (O A) ∧ A ⊆ O A) ∧ F.PairwiseDisjoint O ∧
      (F.Nonempty → ⋃ A ∈ F, O A = univ) := by
  classical
  have hsep : ∀ A ∈ F, ∃ C : Set Z, IsClopen C ∧ A ⊆ C ∧ ∀ B ∈ F, B ≠ A → Disjoint C B := by
    intro A hA
    have hcl : IsClosed (⋃₀ (F \ {A})) := (hf.subset sdiff_subset).isClosed_sUnion
      fun B hB ↦ hc B hB.1
    have hdis : Disjoint A (⋃₀ (F \ {A})) := disjoint_sUnion_right.mpr
      fun B hB ↦ hd hA hB.1 (Ne.symm hB.2)
    obtain ⟨C, hC, hAC, hCB⟩ := UltranormalSpace.out A _ (hc A hA) hcl hdis
    exact ⟨C, hC, hAC, fun B hB hne ↦ Set.disjoint_left.mpr fun x hx hxB ↦
      hCB (mem_sUnion_of_mem hxB ⟨hB, hne⟩) hx⟩
  choose! C hC hAC hCB using hsep
  obtain ⟨n, e, hinj, he⟩ := hf.fin_param
  have heF (i : Fin n) : e i ∈ F := he ▸ mem_range_self i
  let D (i : Fin n) : Set Z := C (e i) \ ⋃ j ∈ Iio i, C (e j)
  have hD (i : Fin n) : IsClopen (D i) :=
    (hC _ (heF i)).diff ((finite_Iio i).isClopen_biUnion fun j _ ↦ hC _ (heF j))
  let R : Set Z := (⋃ i, D i)ᶜ
  have hR : IsClopen R := (isClopen_iUnion_of_finite hD).compl
  let O (A : Set Z) : Set Z := ⋃ (i : Fin n) (_ : e i = A), D i ∪ {x | x ∈ R ∧ i.val = 0}
  have hopen (i : Fin n) : IsOpen {x | x ∈ R ∧ i.val = 0} := by
    by_cases h : i.val = 0
    · simpa [h] using hR.isOpen
    · simp [h]
  have hmemO (A : Set Z) (x : Z) :
      x ∈ O A ↔ ∃ i, e i = A ∧ (x ∈ D i ∨ x ∈ R ∧ i.val = 0) := by
    simp only [O, mem_iUnion, exists_prop, mem_union, mem_ofPred_eq]
  have huniq (x : Z) (i j : Fin n) (hi : x ∈ D i ∨ x ∈ R ∧ i.val = 0)
      (hj : x ∈ D j ∨ x ∈ R ∧ j.val = 0) : i = j := by
    have key (a b : Fin n) (ha : x ∈ D a) (hb : x ∈ D b) : ¬ a < b :=
      fun h ↦ hb.2 (mem_biUnion (show a ∈ Iio b from h) ha.1)
    rcases hi with hi | ⟨hi, hi0⟩ <;> rcases hj with hj | ⟨hj, hj0⟩
    · exact le_antisymm (not_lt.mp (key j i hj hi)) (not_lt.mp (key i j hi hj))
    · exact (hj (mem_iUnion_of_mem i hi)).elim
    · exact (hi (mem_iUnion_of_mem j hj)).elim
    · exact Fin.ext (hi0.trans hj0.symm)
  refine ⟨O, fun A hA ↦ ⟨?_, ?_⟩, ?_, ?_⟩
  · exact isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ (hD i).isOpen.union (hopen i)
  · intro x hx
    obtain ⟨i, hi⟩ : A ∈ range e := he.symm ▸ hA
    refine (hmemO A x).mpr ⟨i, hi, Or.inl ⟨hi ▸ hAC A hA hx, ?_⟩⟩
    rw [mem_iUnion₂]
    rintro ⟨j, hji, hj⟩
    have hjA : e j = A := by
      by_contra h
      exact Set.disjoint_left.mp (hCB _ (heF j) A hA (Ne.symm h)) hj hx
    exact (mem_Iio.mp hji).ne (hinj (hjA.trans hi.symm))
  · intro A _ B _ hAB
    refine Set.disjoint_left.mpr fun x hx hy ↦ ?_
    obtain ⟨i, hi, hxi⟩ := (hmemO A x).mp hx
    obtain ⟨j, hj, hxj⟩ := (hmemO B x).mp hy
    exact hAB (hi.symm.trans ((congrArg e (huniq x i j hxi hxj)).trans hj))
  · rintro ⟨A, hA⟩
    refine eq_univ_of_forall fun x ↦ mem_iUnion₂.mpr ?_
    by_cases hx : x ∈ ⋃ i, D i
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact ⟨e i, heF i, (hmemO _ x).mpr ⟨i, rfl, Or.inl hi⟩⟩
    · obtain ⟨i, -⟩ : A ∈ range e := he.symm ▸ hA
      have h0 : 0 < n := i.pos
      exact ⟨e ⟨0, h0⟩, heF _, (hmemO _ x).mpr ⟨⟨0, h0⟩, rfl, Or.inr ⟨hx, rfl⟩⟩⟩

/-! ### Sequences below `ω₁` -/

/-- A fixed free ultrafilter on `ℕ`. -/
noncomputable abbrev free : Ultrafilter ℕ := Ultrafilter.of atTop

section Compactum

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
variable {a : K → T} (ha : Continuous a)

/-- The part of a compactum lying below `ω₁`. -/
abbrev Below (a : K → T) : Type := {k : K // a k < ⊤}

include ha

omit [T2Space K]

/-- Every sequence below `ω₁` converges along the chosen ultrafilter. -/
theorem seq_limit (x : ℕ → Below a) :
    ∃ q : Below a, Tendsto x free (𝓝 q) := by
  obtain ⟨b, hb, hbx⟩ := bounded (fun n ↦ a (x n).val) fun n ↦ (x n).property
  have hc : IsCompact (a ⁻¹' Iic b) := (isClosed_Iic.preimage ha).isCompact
  obtain ⟨q, hq, hlim⟩ := hc.ultrafilter_le_nhds
    (free.map fun n ↦ (x n).val) (by
      rw [le_principal_iff]
      exact Eventually.of_forall (f := (free : Filter ℕ))
        fun n ↦ (hbx n).le)
  refine ⟨⟨q, lt_of_le_of_lt hq hb⟩, tendsto_subtype_rng.mpr hlim⟩

theorem finite_subcover (U : ℕ → Set (Below a)) (hU : ∀ n, IsOpen (U n))
    (hc : ∀ x, ∃ n, x ∈ U n) : ∃ N, ∀ x, ∃ n < N, x ∈ U n := by
  by_contra hn
  push Not at hn
  choose x hx using hn
  obtain ⟨q, hq⟩ := seq_limit ha x
  obtain ⟨m, hm⟩ := hc q
  have h1 : ∀ᶠ n in (free : Filter ℕ), x n ∈ U m :=
    hq.eventually ((hU m).mem_nhds hm)
  have h2 : ∀ᶠ n in (free : Filter ℕ), m < n :=
    Ultrafilter.of_le atTop (eventually_gt_atTop m)
  obtain ⟨n, h1, h2⟩ := (h1.and h2).exists
  exact hx n m h2 h1

theorem finite_of_discrete (F : Set (Set (Below a)))
    (hd : OpenProblems.IsDiscreteFamily (fun A : F ↦ A.val)) : F.Finite := by
  by_contra hinf
  have hinf' : (F \ {∅}).Infinite := Set.Infinite.sdiff hinf (finite_singleton _)
  let e := hinf'.natEmbedding
  have hne (n : ℕ) : (e n).val.Nonempty := Set.ne_empty_iff_nonempty.mp (e n).property.2
  choose x hx using hne
  obtain ⟨q, hq⟩ := seq_limit ha x
  obtain ⟨U, hU, hqU, huniq⟩ := hd q
  have h1 : ∀ᶠ n in (free : Filter ℕ), x n ∈ U :=
    hq.eventually (hU.mem_nhds hqU)
  obtain ⟨n, hn⟩ := h1.exists
  have h2 : ∀ᶠ m in (free : Filter ℕ), n < m :=
    Ultrafilter.of_le atTop (eventually_gt_atTop n)
  obtain ⟨m, hm, hnm⟩ := (h1.and h2).exists
  have h := huniq ⟨(e n).val, (e n).property.1⟩ ⟨(e m).val, (e m).property.1⟩
    ⟨x n, hn, hx n⟩ ⟨x m, hm, hx m⟩
  exact hnm.ne (e.injective (Subtype.ext (congrArg Subtype.val h :)))

theorem countablyParacompact : CountablyParacompactSpace (Below a) := by
  refine ⟨fun U hU ho hc ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with h | h
  · exact ⟨∅, by simp, by rw [← h]; exact hc, locallyFinite_of_finite _, by simp⟩
  obtain ⟨g, hg⟩ := hU.exists_eq_range h
  have hgU (n : ℕ) : g n ∈ U := hg ▸ mem_range_self n
  obtain ⟨N, hN⟩ := finite_subcover ha g (fun n ↦ ho _ (hgU n)) (fun x ↦ by
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x)
    obtain ⟨n, rfl⟩ := hg ▸ hu
    exact ⟨n, hxu⟩)
  have hfin : (g '' Iio N).Finite := (finite_Iio N).image g
  have : Finite ↥(g '' Iio N) := hfin.to_subtype
  refine ⟨g '' Iio N, ?_, ?_, locallyFinite_of_finite _, ?_⟩
  · rintro _ ⟨n, -, rfl⟩
    exact ho _ (hgU n)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, hn, hx⟩ := hN x
    exact mem_sUnion_of_mem hx (mem_image_of_mem g hn)
  · rintro _ ⟨n, -, rfl⟩
    exact ⟨g n, hgU n, Subset.rfl⟩

/-- Disjoint closed sets below `ω₁` have disjoint closures, provided the points of high level
are determined by their level and a first countable coordinate. -/
theorem disjoint_closure {P : Type} [TopologicalSpace P] [T2Space P]
    [FirstCountableTopology P] {t : K → P} (ht : Continuous t)
    (hdet : ∀ p : P, ∃ b : T, b < ⊤ ∧
      ∀ q q' : K, b < a q → a q = a q' → t q = p → t q' = p → q = q')
    {A B : Set (Below a)} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (Subtype.val '' A)) (closure (Subtype.val '' B)) := by
  have hmem (C : Set (Below a)) (hC : IsClosed C) (q : Below a)
      (hq : q.val ∈ closure (Subtype.val '' C)) : q ∈ C := by
    rw [← hC.closure_eq, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    exact hq
  refine Set.disjoint_left.mpr fun p hpA hpB ↦ ?_
  rcases (le_top : a p ≤ ⊤).lt_or_eq with hp | hp
  · exact Set.disjoint_left.mp hAB (hmem A hA ⟨p, hp⟩ hpA) (hmem B hB ⟨p, hp⟩ hpB)
  obtain ⟨V, hV⟩ := (𝓝 (t p)).exists_antitone_basis
  have pick (C : Set (Below a)) (hpC : p ∈ closure (Subtype.val '' C)) (n : ℕ)
      (β : {β : T // β < ⊤}) : ∃ x : Below a, x ∈ C ∧ β.val < a x.val ∧ t x.val ∈ V n := by
    have h : a ⁻¹' Ioi β.val ∩ t ⁻¹' V n ∈ 𝓝 p := by
      refine inter_mem ((isOpen_Ioi.preimage ha).mem_nhds ?_)
        (ht.continuousAt.preimage_mem_nhds (hV.toHasBasis.mem_of_mem trivial))
      rw [mem_preimage, hp]
      exact β.property
    obtain ⟨_, ⟨h1, h2⟩, x, hx, rfl⟩ := mem_closure_iff_nhds.mp hpC _ h
    exact ⟨x, hx, h1, h2⟩
  choose xA hxA hxa hxt using pick A hpA
  choose xB hxB hya hyt using pick B hpB
  obtain ⟨b, hb, hdetb⟩ := hdet (t p)
  let β : ℕ → {β : T // β < ⊤} := fun n ↦
    Nat.rec ⟨b, hb⟩ (fun n β ↦
      ⟨a (xB n ⟨_, (xA n β).property⟩).val, (xB n ⟨_, (xA n β).property⟩).property⟩) n
  let x (n : ℕ) : Below a := xA n (β n)
  let y (n : ℕ) : Below a := xB n ⟨_, (x n).property⟩
  have hβx (n : ℕ) : (β n).val < a (x n).val := hxa _ _
  have hxy (n : ℕ) : a (x n).val < a (y n).val := hya n ⟨_, (x n).property⟩
  have hβ (n : ℕ) : (β (n + 1)).val = a (y n).val := rfl
  have hmono : Monotone fun n ↦ (β n).val :=
    monotone_nat_of_le_succ fun n ↦ ((hβx n).trans (hxy n)).le
  let l : T := ⨆ n, (β n).val
  have hl : l < ⊤ := by
    obtain ⟨c, hc, h⟩ := bounded (fun n ↦ (β n).val) fun n ↦ (β n).property
    exact lt_of_le_of_lt (ciSup_le fun n ↦ (h n).le) hc
  have hβl : Tendsto (fun n ↦ (β n).val) atTop (𝓝 l) :=
    tendsto_atTop_ciSup hmono (OrderTop.bddAbove _)
  have hβl' : Tendsto (fun n ↦ (β (n + 1)).val) atTop (𝓝 l) :=
    hβl.comp (tendsto_add_atTop_nat 1)
  have hxl : Tendsto (fun n ↦ a (x n).val) atTop (𝓝 l) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hβl hβl' (fun n ↦ (hβx n).le)
      (fun n ↦ (hxy n).le)
  have hlim (z : ℕ → Below a) (hza : Tendsto (fun n ↦ a (z n).val) atTop (𝓝 l))
      (hzt : ∀ n, t (z n).val ∈ V n) :
      ∃ q : Below a, Tendsto z free (𝓝 q) ∧ a q.val = l ∧ t q.val = t p := by
    obtain ⟨q, hq⟩ := seq_limit ha z
    have hq' : Tendsto (fun n ↦ (z n).val) free (𝓝 q.val) :=
      (continuous_subtypeVal.tendsto q).comp hq
    refine ⟨q, hq, ?_, ?_⟩
    · exact tendsto_nhds_unique ((ha.tendsto _).comp hq') (hza.mono_left (Ultrafilter.of_le _))
    · exact tendsto_nhds_unique ((ht.tendsto _).comp hq')
        ((hV.tendsto hzt).mono_left (Ultrafilter.of_le _))
  obtain ⟨q, hq, hqa, hqt⟩ := hlim x hxl fun n ↦ hxt _ _
  obtain ⟨q', hq', hqa', hqt'⟩ := hlim y hβl' fun n ↦ hyt _ _
  have hbl : b < a q.val := by
    rw [hqa]
    exact lt_of_lt_of_le ((hβx 0).trans (hxy 0))
      (le_ciSup (f := fun n ↦ (β n).val) (OrderTop.bddAbove _) 1)
  have he : q = q' := Subtype.ext (hdetb q.val q'.val hbl (hqa.trans hqa'.symm) hqt hqt')
  have h1 : q ∈ A := hA.mem_of_tendsto hq (Eventually.of_forall fun n ↦ hxA _ _)
  have h2 : q' ∈ B := hB.mem_of_tendsto hq' (Eventually.of_forall fun n ↦ hxB _ _)
  exact Set.disjoint_left.mp hAB h1 (he ▸ h2)

end Compactum

/-! ### The base -/

/-- The countable ordinals `[0, ω₁)` as a subspace of `[0, ω₁]`. -/
abbrev Y : Type := Below (id : T → T)

theorem ultra_Y : UltranormalSpace Y := by
  have hT : UltranormalSpace T := ultra_of_td T
  constructor
  intro A B hA hB hAB
  have h := disjoint_closure (a := (id : T → T)) continuous_id (t := fun _ ↦ ())
    continuous_const (fun _ ↦ ⟨⊥, bot_lt_top, fun q q' _ h _ _ ↦ h⟩) hA hB hAB
  obtain ⟨U, hU, h1, h2⟩ := hT.out _ _ isClosed_closure isClosed_closure h
  refine ⟨Subtype.val ⁻¹' U, hU.preimage continuous_subtypeVal, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · exact h1 (subset_closure (mem_image_of_mem _ hx))
  · exact h2 (subset_closure (mem_image_of_mem _ hx))

theorem weakC_Y : IsWeakCSpace Y := by
  have : UltranormalSpace Y := ultra_Y
  have key (F : Set (Set Y)) (hc : ∀ A ∈ F, IsClosed A)
      (hd : OpenProblems.IsDiscreteFamily (fun A : F ↦ A.val)) :
      ∃ O : Set Y → Set Y, (∀ A ∈ F, IsOpen (O A) ∧ A ⊆ O A) ∧ F.PairwiseDisjoint O ∧
        (F.Nonempty → ⋃ A ∈ F, O A = univ) := by
    refine expand F (finite_of_discrete continuous_id F hd) hc fun A hA B hB hne ↦ ?_
    refine Set.disjoint_left.mpr fun x hx hy ↦ hne ?_
    obtain ⟨U, -, hxU, h⟩ := hd x
    exact congrArg Subtype.val (h ⟨A, hA⟩ ⟨B, hB⟩ ⟨x, hxU, hx⟩ ⟨x, hxU, hy⟩)
  refine ⟨?_, inferInstance, fun Φ hΦ ↦ ?_⟩
  · intro ι F hc hd
    have hd' : OpenProblems.IsDiscreteFamily (fun A : range F ↦ A.val) := by
      intro x
      obtain ⟨U, hU, hx, h⟩ := hd x
      refine ⟨U, hU, hx, ?_⟩
      rintro ⟨_, i, rfl⟩ ⟨_, j, rfl⟩ hi hj
      exact Subtype.ext (congrArg F (h i j hi hj))
    obtain ⟨O, ho, hdis, -⟩ := key (range F) (by rintro _ ⟨i, rfl⟩; exact hc i) hd'
    classical
    let U (i : ι) : Set Y := if F i = ∅ then ∅ else O (F i)
    refine ⟨U, fun i ↦ ?_, fun i j hij ↦ ?_⟩
    · by_cases h : F i = ∅
      · simp [U, h]
      · simpa [U, h] using ho (F i) (mem_range_self i)
    by_cases hi : F i = ∅
    · simp [U, hi]
    by_cases hj : F j = ∅
    · simp [U, hj]
    simp only [U, ite_eq_right hi, ite_eq_right hj]
    refine hdis (mem_range_self i) (mem_range_self j) fun h ↦ hij ?_
    obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hi
    obtain ⟨V, -, hxV, huniq⟩ := hd x
    exact huniq i j ⟨x, hxV, hx⟩ ⟨x, hxV, h ▸ hx⟩
  · choose O ho hdis hcov using fun n ↦ key (Φ n) (hΦ n).1 (hΦ n).2
    rintro ⟨⟨i, hi⟩, hn⟩
    exact hn ⟨O, fun n ↦ ⟨ho n, hdis n⟩,
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨i, by rw [hcov i hi]; trivial⟩⟩

/-! ### Fibres -/

/-- Compact totally separated spaces satisfy both finite-bound conditions. -/
theorem fibre_conditions (m : ℕ) (Z : Type) [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
    [TotallySeparatedSpace Z] : IsMCSpace m Z ∧ IsWeakMCSpace m Z := by
  have : UltranormalSpace Z := ultra_of_td Z
  have h : UltraparacompactSpace Z := ultraparacompact_of_ultranormal
  refine ⟨⟨inferInstance, inferInstance, fun U hU hneg ↦ ?_⟩,
    ⟨inferInstance, inferInstance, fun Φ hΦ ↦ ?_⟩⟩
  · choose V hv hd using fun n ↦ h.refineCover (U n) (hU n).1 (hU n).2.1
    apply hneg
    refine ⟨fun n ↦ V n 0, fun n ↦ ⟨fun W hw ↦ ⟨(hv n 0).isOpen W hw,
      (hv n 0).refines W hw⟩, ?_⟩, ?_⟩
    · intro A ha B hb hab
      exact Set.disjoint_left.mpr fun x hx hy ↦ hab (hd n x ⟨ha, hx⟩ ⟨hb, hy⟩)
    · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨0, by rw [(hv 0 0).cover]; trivial⟩
  · choose O ho hdis hcov using fun n ↦ expand (Φ n) (hΦ n).2.2.1 (hΦ n).1 (hΦ n).2.1
    rintro ⟨⟨i, hi⟩, hn⟩
    exact hn ⟨O, fun n ↦ ⟨ho n, hdis n⟩,
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨i, by rw [hcov i hi]; trivial⟩⟩

/-! ### The splitting levels -/

theorem exists_levels : ∃ r : ℝ → W, ∀ w : W, ∀ a b : ℝ, a < b →
    ∃ d, a < d ∧ d < b ∧ r d = w := by
  let H : AddSubgroup ℝ := (Rat.castHom ℝ).toAddMonoidHom.range
  have hH : Countable H :=
    (countable_range (Rat.castHom ℝ).toAddMonoidHom).to_subtype
  have hQ : Uncountable (ℝ ⧸ H) := by
    refine ⟨fun h ↦ ?_⟩
    have : Countable ℝ :=
      Countable.of_equiv _ (AddSubgroup.addGroupEquivQuotientProdAddSubgroup (s := H)).symm
    exact not_countable (α := ℝ) this
  have hle : #W ≤ #(ℝ ⧸ H) := by
    rw [mk_W, Cardinal.aleph_one_le_iff]
    exact Cardinal.aleph0_lt_mk
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.mp hle
  refine ⟨fun d ↦ invFun e (d : ℝ ⧸ H), fun w a b hab ↦ ?_⟩
  obtain ⟨x, hx⟩ := QuotientAddGroup.mk_surjective (e w)
  obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show a - x < b - x by linarith)
  refine ⟨x + q, by linarith, by linarith, ?_⟩
  have h : ((x + q : ℝ) : ℝ ⧸ H) = e w := by
    rw [QuotientAddGroup.mk_add_of_mem x (show (q : ℝ) ∈ H from ⟨q, rfl⟩), hx]
  simp only [h]
  exact leftInverse_invFun e.injective w

/-- The level at which the splitting of a real number disappears. -/
noncomputable def r (d : ℝ) : T := (Classical.choose exists_levels d : W)

theorem r_lt (d : ℝ) : r d < ⊤ := WithTop.coe_lt_top _

/-! ### The compactum -/

/-- The Hilbert cube. -/
abbrev C : Type := ℕ → unitInterval

/-- The closed set of consistent codes. -/
def Kset : Set (T × C × (ℕ × ℝ → Bool)) :=
  {k | ∀ i : ℕ, ∀ d : ℝ, (k.1 ≤ r d → (k.2.1 i : ℝ) < d → k.2.2 (i, d) = false) ∧
    (k.1 ≤ r d → d < (k.2.1 i : ℝ) → k.2.2 (i, d) = true) ∧
    (¬ k.1 ≤ r d → k.2.2 (i, d) = false)}

theorem isClosed_Kset : IsClosed Kset := by
  simp only [Kset, ofPred_forall, ofPred_and]
  refine isClosed_iInter fun i ↦ isClosed_iInter fun d ↦ ?_
  have h1 : IsClopen {k : T × C × (ℕ × ℝ → Bool) | k.1 ≤ r d} :=
    (isClopen_Iic (r_lt d)).preimage continuous_fst
  have ht : Continuous fun k : T × C × (ℕ × ℝ → Bool) ↦ (k.2.1 i : ℝ) :=
    continuous_subtypeVal.comp ((continuous_apply i).comp (continuous_fst.comp continuous_snd))
  have hc (b : Bool) : IsClosed {k : T × C × (ℕ × ℝ → Bool) | k.2.2 (i, d) = b} :=
    isClosed_eq ((continuous_apply (i, d)).comp (continuous_snd.comp continuous_snd))
      continuous_const
  exact (isClosed_imp h1.isOpen (isClosed_imp (isOpen_lt ht continuous_const) (hc false))).inter
    ((isClosed_imp h1.isOpen (isClosed_imp (isOpen_lt continuous_const ht) (hc true))).inter
      (isClosed_imp h1.compl.isOpen (hc false)))

/-- The compactification. -/
abbrev K : Type := Kset

instance : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_Kset.isCompact

/-- The level of a point. -/
abbrev lev (k : K) : T := k.val.1

/-- The cube coordinate of a point. -/
abbrev pos (k : K) : C := k.val.2.1

theorem continuous_lev : Continuous lev := continuous_fst.comp continuous_subtypeVal

theorem continuous_pos : Continuous pos :=
  continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)

/-- The canonical point of given level and position. -/
noncomputable def sec (α : T) (t : C) : K :=
  ⟨(α, t, fun p ↦ decide (α ≤ r p.2 ∧ p.2 < (t p.1 : ℝ))), fun _ _ ↦
    ⟨fun _ hd ↦ decide_eq_false fun h ↦ lt_asymm hd h.2,
      fun h hd ↦ decide_eq_true ⟨h, hd⟩, fun h ↦ decide_eq_false fun h' ↦ h h'.1⟩⟩

theorem continuous_sec_level (t : C) : Continuous fun α ↦ sec α t := by
  refine Continuous.subtype_mk (continuous_id.prodMk (continuous_const.prodMk
    (continuous_pi fun p ↦ (continuous_bool_rng true).mpr ?_))) _
  by_cases h : p.2 < (t p.1 : ℝ)
  · convert isClopen_Iic (r_lt p.2) using 1
    ext α
    simp [h]
  · convert isClopen_empty (X := T) using 1
    ext α
    simp [h]

theorem continuous_sec_top : Continuous (sec ⊤) := by
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_id.prodMk
    (continuous_pi fun p ↦ ?_))) _
  have h : ¬ (⊤ : T) ≤ r p.2 := not_le.mpr (r_lt _)
  simp only [h, false_and, decide_false]
  exact continuous_const

theorem determined (p : C) : ∃ b : T, b < ⊤ ∧
    ∀ q q' : K, b < lev q → lev q = lev q' → pos q = p → pos q' = p → q = q' := by
  obtain ⟨b, hb, h⟩ := bounded (fun i ↦ r (p i : ℝ)) fun i ↦ r_lt _
  refine ⟨b, hb, fun q q' hq hl hp hp' ↦ Subtype.ext (Prod.ext hl (Prod.ext
    (hp.trans hp'.symm) (funext fun ⟨i, d⟩ ↦ ?_)))⟩
  have h1 := q.property i d
  have h2 := q'.property i d
  change q.val.1 = q'.val.1 at hl
  change q.val.2.1 = p at hp
  change q'.val.2.1 = p at hp'
  rw [← hl, hp'] at h2
  rw [hp] at h1
  by_cases hd : q.val.1 ≤ r d
  · rcases lt_trichotomy (p i : ℝ) d with hlt | heq | hgt
    · rw [h1.1 hd hlt, h2.1 hd hlt]
    · exact ((hd.trans_lt ((heq ▸ h i).trans hq)).false).elim
    · rw [h1.2.1 hd hgt, h2.2.1 hd hgt]
  · rw [h1.2.2 hd, h2.2.2 hd]

/-! ### The space -/

/-- The counterexample. -/
abbrev X : Type := Below lev

/-- The projection to the countable ordinals. -/
def proj (x : X) : Y := ⟨lev x.val, x.property⟩

theorem continuous_proj : Continuous proj :=
  (continuous_lev.comp continuous_subtypeVal).subtype_mk _

theorem mem_of_mem_closure {A : Set X} (hA : IsClosed A) (x : X)
    (hx : x.val ∈ closure (Subtype.val '' A)) : x ∈ A := by
  rw [← hA.closure_eq, IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  exact hx

theorem isClosedMap_proj : IsClosedMap proj := by
  intro H hH
  have h : proj '' H = Subtype.val ⁻¹' (lev '' closure (Subtype.val '' H)) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.val, subset_closure (mem_image_of_mem _ hx), rfl⟩
    · rintro ⟨k, hk, he⟩
      have hk' : lev k < ⊤ := he ▸ y.property
      exact ⟨⟨k, hk'⟩, mem_of_mem_closure hH _ hk, Subtype.ext he⟩
  rw [h]
  exact (continuous_lev.isClosedMap _ isClosed_closure).preimage continuous_subtypeVal

theorem surjective_proj : Surjective proj := fun y ↦
  ⟨⟨sec y.val 0, y.property⟩, rfl⟩

theorem disjoint_X {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (h : Disjoint A B) :
    Disjoint (closure (Subtype.val '' A)) (closure (Subtype.val '' B)) :=
  disjoint_closure continuous_lev continuous_pos determined hA hB h

instance : NormalSpace X := by
  refine ⟨fun A B hA hB h ↦ ?_⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    normal_separation isClosed_closure isClosed_closure (disjoint_X hA hB h)
  exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
    hV.preimage continuous_subtypeVal,
    fun x hx ↦ hAU (subset_closure (mem_image_of_mem _ hx)),
    fun x hx ↦ hBV (subset_closure (mem_image_of_mem _ hx)), hUV.preimage _⟩

theorem fibre (m : ℕ) (y : Y) :
    IsMCSpace m (proj ⁻¹' {y}) ∧ IsWeakMCSpace m (proj ⁻¹' {y}) := by
  let g : proj ⁻¹' {y} → K := fun z ↦ z.val.val
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hr : range g = lev ⁻¹' {y.val} := by
    ext k
    constructor
    · rintro ⟨z, rfl⟩
      exact congrArg Subtype.val z.property
    · intro hk
      have hk' : lev k < ⊤ := (show lev k = y.val from hk) ▸ y.property
      exact ⟨⟨⟨k, hk'⟩, Subtype.ext hk⟩, rfl⟩
  have : CompactSpace (proj ⁻¹' {y}) :=
    (IsClosedEmbedding.mk hg (hr ▸ isClosed_singleton.preimage continuous_lev)).compactSpace
  have : TotallySeparatedSpace (proj ⁻¹' {y}) := by
    refine totallySeparatedSpace_iff_exists_isClopen.mpr fun z z' hne ↦ ?_
    have hcode : ∃ p, (g z).val.2.2 p ≠ (g z').val.2.2 p := by
      by_contra hn
      push Not at hn
      have hl : lev (g z) = y.val := congrArg Subtype.val z.property
      have hl' : lev (g z') = y.val := congrArg Subtype.val z'.property
      obtain ⟨w, hw⟩ := WithTop.ne_top_iff_exists.mp (show y.val < ⊤ from y.property).ne
      have key (u v : proj ⁻¹' {y}) (hu : lev (g u) = y.val) (hv : lev (g v) = y.val)
          (huv : ∀ p, (g u).val.2.2 p = (g v).val.2.2 p) (i : ℕ)
          (h : (pos (g u) i : ℝ) < (pos (g v) i : ℝ)) : False := by
        obtain ⟨d, h1, h2, h3⟩ := Classical.choose_spec exists_levels w _ _ h
        have hd : y.val = r d := by
          rw [← hw, r, h3]
        have e1 := ((g u).property i d).1 (hu.trans hd).le h1
        have e2 := ((g v).property i d).2.1 (hv.trans hd).le h2
        rw [huv, e2] at e1
        exact Bool.noConfusion e1
      have hpos : pos (g z) = pos (g z') := by
        funext i
        apply Subtype.ext
        rcases lt_trichotomy (pos (g z) i : ℝ) (pos (g z') i : ℝ) with h | h | h
        · exact (key z z' hl hl' hn i h).elim
        · exact h
        · exact (key z' z hl' hl (fun p ↦ (hn p).symm) i h).elim
      exact hne (hg.injective (Subtype.ext (Prod.ext (hl.trans hl'.symm)
        (Prod.ext hpos (funext hn)))))
    obtain ⟨p, hp⟩ := hcode
    have hc : Continuous fun u ↦ (g u).val.2.2 p :=
      (continuous_apply p).comp (continuous_snd.comp
        (continuous_snd.comp (continuous_subtypeVal.comp hg.continuous)))
    exact ⟨(fun u ↦ (g u).val.2.2 p) ⁻¹' {(g z).val.2.2 p},
      (isClopen_discrete _).preimage hc, rfl, Ne.symm hp⟩
  exact fibre_conditions m _

/-! ### The top fibre -/

theorem top_mem_closure : (⊤ : T) ∈ closure (Iio ⊤) := by
  have h : IsLUB (Iio (⊤ : T)) ⊤ := by
    refine ⟨fun _ _ ↦ le_top, fun b hb ↦ le_of_not_gt fun h ↦ ?_⟩
    obtain ⟨c, hc, hbc⟩ := bounded (fun _ ↦ b) fun _ ↦ h
    exact (hbc 0).not_ge (hb hc)
  obtain ⟨c, hc, -⟩ := bounded (fun _ ↦ ⊥) fun _ ↦ bot_lt_iff_ne_bot.mpr (by simp)
  exact h.mem_closure ⟨c, hc⟩

theorem face_mem (t : C) : sec ⊤ t ∈ closure (Subtype.val '' {x : X | pos x.val = t}) := by
  refine closure_mono ?_ (image_closure_subset_closure_image (continuous_sec_level t)
    (mem_image_of_mem (fun α ↦ sec α t) top_mem_closure))
  rintro _ ⟨α, hα, rfl⟩
  exact ⟨⟨sec α t, hα⟩, rfl, rfl⟩

/-- The points with `n`-th coordinate below `2 / 3`. -/
def lo (n : ℕ) : Set X := {x | (pos x.val n : ℝ) < 2 / 3}

/-- The points with `n`-th coordinate above `1 / 3`. -/
def hi (n : ℕ) : Set X := {x | 1 / 3 < (pos x.val n : ℝ)}

theorem continuous_coord (n : ℕ) : Continuous fun x : X ↦ (pos x.val n : ℝ) :=
  continuous_subtypeVal.comp
    ((continuous_apply n).comp (continuous_pos.comp continuous_subtypeVal))

theorem isOpen_lo (n : ℕ) : IsOpen (lo n) := isOpen_lt (continuous_coord n) continuous_const

theorem isOpen_hi (n : ℕ) : IsOpen (hi n) := isOpen_lt continuous_const (continuous_coord n)

/-- The core obstruction: no sequence of disjoint pairs of open sets, refining the pairs
`lo n`, `hi n`, covers the space. -/
theorem no_refinement (P Q : ℕ → Set X) (hP : ∀ n, IsOpen (P n)) (hQ : ∀ n, IsOpen (Q n))
    (hPlo : ∀ n, P n ⊆ lo n) (hQhi : ∀ n, Q n ⊆ hi n) (hPQ : ∀ n, Disjoint (P n) (Q n))
    (hcov : ∀ x, ∃ n, x ∈ P n ∪ Q n) : False := by
  obtain ⟨N, hN⟩ := finite_subcover continuous_lev (fun n ↦ P n ∪ Q n)
    (fun n ↦ (hP n).union (hQ n)) hcov
  let u (p : Fin N × Bool) : Set X := bif p.2 then Q p.1 else P p.1
  have hu : ⋃ p, u p = Set.univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    obtain ⟨n, hn, hx | hx⟩ := hN x
    · exact ⟨(⟨n, hn⟩, false), hx⟩
    · exact ⟨(⟨n, hn⟩, true), hx⟩
  obtain ⟨v, hvc, hv'⟩ := exists_iUnion_eq_closed_subset (u := u)
    (fun p ↦ by
      rcases p with ⟨n, b⟩
      cases b
      exacts [hP _, hQ _])
    (fun _ ↦ toFinite _) hu
  let F (n : Fin N) (b : Bool) : Set C := sec ⊤ ⁻¹' closure (Subtype.val '' v (n, b))
  have hF (n : Fin N) (b : Bool) : IsClosed (F n b) :=
    isClosed_closure.preimage continuous_sec_top
  have hFF (n : Fin N) : Disjoint (F n false) (F n true) :=
    (disjoint_X (hv'.1 _) (hv'.1 _)
      ((hPQ n).mono (hv'.2 (n, false)) (hv'.2 (n, true)))).preimage _
  have hcover (t : C) : ∃ n b, t ∈ F n b := by
    have h : sec ⊤ t ∈ closure (⋃ p, Subtype.val '' v p) := by
      refine closure_mono ?_ (face_mem t)
      rw [← image_iUnion, hvc]
      exact image_mono (subset_univ _)
    rw [closure_iUnion_of_finite] at h
    obtain ⟨⟨n, b⟩, hp⟩ := mem_iUnion.mp h
    exact ⟨n, b, hp⟩
  have hbound (n : Fin N) (b : Bool) (t : C) (ht : t ∈ F n b) (S : Set C) (hS : IsClosed S)
      (h : ∀ x ∈ u (n, b), pos x.val ∈ S) : t ∈ S := by
    have hs : closure (Subtype.val '' v (n, b)) ⊆ pos ⁻¹' S := by
      refine closure_minimal ?_ (hS.preimage continuous_pos)
      rintro _ ⟨x, hx, rfl⟩
      exact h x (hv'.2 _ hx)
    exact hs ht
  have hcoord (n : ℕ) : Continuous fun t : C ↦ (t n : ℝ) :=
    continuous_subtypeVal.comp (continuous_apply n)
  choose g hg0 hg1 hg using fun n ↦
    exists_continuous_zero_one_of_isClosed (hF n true) (hF n false) (hFF n).symm
  let f (t : C) (n : ℕ) : unitInterval := if hn : n < N then ⟨g ⟨n, hn⟩ t, hg _ t⟩ else 0
  have hf : Continuous f := by
    refine continuous_pi fun n ↦ ?_
    by_cases hn : n < N
    · simp only [f, dite_eq_left hn]
      exact (g ⟨n, hn⟩).continuous.subtype_mk _
    · simp only [f, dite_eq_right hn]
      exact continuous_const
  obtain ⟨t, ht⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out f hf
  obtain ⟨n, b, hn⟩ := hcover t
  have hval : (t n : ℝ) = g n t := by
    have h := congrArg Subtype.val (congrFun ht n.val)
    simp only [f, dite_eq_left n.isLt] at h
    exact h.symm
  cases b
  · have h1 : (t n : ℝ) ≤ 2 / 3 := hbound n false t hn {t | (t n : ℝ) ≤ 2 / 3}
      (isClosed_le (hcoord _) continuous_const) fun x hx ↦
        show (pos x.val n : ℝ) ≤ 2 / 3 from le_of_lt (hPlo n hx)
    rw [hval, hg1 n hn] at h1
    norm_num at h1
  · have h1 : 1 / 3 ≤ (t n : ℝ) := hbound n true t hn {t | 1 / 3 ≤ (t n : ℝ)}
      (isClosed_le continuous_const (hcoord _)) fun x hx ↦
        show 1 / 3 ≤ (pos x.val n : ℝ) from le_of_lt (hQhi n hx)
    rw [hval, hg0 n hn] at h1
    norm_num at h1

/-- At every index the complements of `lo n` and `hi n` are nonempty and disjoint. -/
theorem closed_pair (n : ℕ) :
    (lo n)ᶜ.Nonempty ∧ (hi n)ᶜ.Nonempty ∧ Disjoint (lo n)ᶜ (hi n)ᶜ := by
  have hbot : (⊥ : T) < ⊤ := bot_lt_iff_ne_bot.mpr (by simp)
  refine ⟨⟨⟨sec ⊥ fun _ ↦ 1, hbot⟩, show ¬ (1 : ℝ) < 2 / 3 by norm_num⟩,
    ⟨⟨sec ⊥ fun _ ↦ 0, hbot⟩, show ¬ 1 / 3 < (0 : ℝ) by norm_num⟩,
    Set.disjoint_left.mpr fun x ha hb ↦ ?_⟩
  have h1 : ¬ (pos x.val n : ℝ) < 2 / 3 := ha
  have h2 : ¬ 1 / 3 < (pos x.val n : ℝ) := hb
  linarith [not_lt.mp h1, not_lt.mp h2]

theorem not_weakM (m : ℕ) (hm : 2 ≤ m) : ¬ IsWeakMCSpace m X := by
  classical
  intro h
  -- The complements of `lo n` and `hi n`: two disjoint nonempty closed sets at every index.
  let A (n : ℕ) : Set X := (lo n)ᶜ
  let B (n : ℕ) : Set X := (hi n)ᶜ
  have hA (n : ℕ) : IsClosed (A n) := (isOpen_lo n).isClosed_compl
  have hB (n : ℕ) : IsClosed (B n) := (isOpen_hi n).isClosed_compl
  have hAB (n : ℕ) : Disjoint (A n) (B n) := (closed_pair n).2.2
  have hne (n : ℕ) : A n ≠ B n := fun he ↦ by
    obtain ⟨x, hx⟩ : (A n).Nonempty := (closed_pair n).1
    exact Set.disjoint_left.mp (hAB n) hx (he ▸ hx)
  let Φ (n : ℕ) : Set (Set X) := {A n, B n}
  have hv (i : ℕ) : (∀ F ∈ Φ i, IsClosed F) ∧ (Φ i).PairwiseDisjoint id ∧
      (Φ i).Finite ∧ (Φ i).ncard ≤ m := by
    refine ⟨by simp [Φ, hA, hB], ?_, (finite_singleton _).insert _, ?_⟩
    · intro U hu V hv huv
      simp only [Φ, mem_insert_iff, mem_singleton_iff] at hu hv
      rcases hu with rfl | rfl <;> rcases hv with rfl | rfl
      · exact (huv rfl).elim
      · exact hAB i
      · exact (hAB i).symm
      · exact (huv rfl).elim
    · simpa [Φ, ncard_pair (hne i)] using hm
  have ha (n : ℕ) : A n ∈ Φ n := Or.inl rfl
  have hb (n : ℕ) : B n ∈ Φ n := Or.inr rfl
  obtain ⟨O, ho, hcov⟩ := Classical.byContradiction fun hn ↦ h.2.2 Φ hv ⟨⟨0, _, ha 0⟩, hn⟩
  have hd (n : ℕ) : Disjoint (O n (A n)) (O n (B n)) := (ho n).2 (ha n) (hb n) (hne n)
  refine no_refinement (fun n ↦ O n (B n)) (fun n ↦ O n (A n))
    (fun n ↦ ((ho n).1 _ (hb n)).1) (fun n ↦ ((ho n).1 _ (ha n)).1)
    (fun n x hx ↦ ?_) (fun n x hx ↦ ?_) (fun n ↦ (hd n).symm) fun x ↦ ?_
  · by_contra hn
    exact Set.disjoint_left.mp (hd n) (((ho n).1 _ (ha n)).2 hn) hx
  · by_contra hn
    exact Set.disjoint_left.mp (hd n) hx (((ho n).1 _ (hb n)).2 hn)
  · have hx : x ∈ ⋃ n, ⋃ F ∈ Φ n, O n F := hcov.symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨F, hF, hxF⟩ := mem_iUnion₂.mp hn
    rcases hF with rfl | rfl
    · exact ⟨n, Or.inr hxF⟩
    · exact ⟨n, Or.inl hxF⟩

theorem not_MC (m : ℕ) (hm : 2 ≤ m) : ¬ IsMCSpace m X := by
  classical
  intro h
  have hv (n : ℕ) : (∀ U ∈ ({lo n, hi n} : Set (Set X)), IsOpen U) ∧
      ⋃₀ {lo n, hi n} = Set.univ ∧ ({lo n, hi n} : Set (Set X)).Finite ∧
      ({lo n, hi n} : Set (Set X)).ncard ≤ m := by
    refine ⟨by simp [isOpen_lo, isOpen_hi], ?_, (finite_singleton _).insert _, ?_⟩
    · rw [sUnion_pair]
      refine eq_univ_of_forall fun x ↦ ?_
      rcases lt_or_ge (pos x.val n : ℝ) (2 / 3) with h | h
      · exact Or.inl h
      · exact Or.inr (show (1 : ℝ) / 3 < pos x.val n by linarith)
    · exact (ncard_insert_le _ _).trans (by rw [ncard_singleton]; exact hm)
  obtain ⟨𝒱, h𝒱, hcov⟩ := Classical.not_not.mp (h.2.2 (fun n ↦ {lo n, hi n}) hv)
  let P (n : ℕ) : Set X := ⋃₀ {W | W ∈ 𝒱 n ∧ W ⊆ lo n}
  let Q (n : ℕ) : Set X := ⋃₀ {W | W ∈ 𝒱 n ∧ ¬ W ⊆ lo n}
  have hP (n : ℕ) : IsOpen (P n) := isOpen_sUnion fun W hW ↦ ((h𝒱 n).1 W hW.1).1
  have hQ (n : ℕ) : IsOpen (Q n) := isOpen_sUnion fun W hW ↦ ((h𝒱 n).1 W hW.1).1
  have hPlo (n : ℕ) : P n ⊆ lo n := sUnion_subset fun W hW ↦ hW.2
  have hQhi (n : ℕ) : Q n ⊆ hi n := by
    refine sUnion_subset fun W hW ↦ ?_
    obtain ⟨U, hU, hs⟩ := ((h𝒱 n).1 W hW.1).2
    rcases hU with rfl | rfl
    · exact (hW.2 hs).elim
    · exact hs
  have hPQ (n : ℕ) : Disjoint (P n) (Q n) := by
    refine disjoint_sUnion_left.mpr fun W hW ↦ disjoint_sUnion_right.mpr fun W' hW' ↦ ?_
    exact (h𝒱 n).2 hW.1 hW'.1 fun he ↦ hW'.2 (he ▸ hW.2)
  refine no_refinement P Q hP hQ hPlo hQhi hPQ fun x ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ x : x ∈ ⋃ i, ⋃₀ 𝒱 i)
  obtain ⟨W, hW, hx⟩ := hn
  refine ⟨n, ?_⟩
  by_cases h : W ⊆ lo n
  · exact Or.inl ⟨W, ⟨hW, h⟩, hx⟩
  · exact Or.inr ⟨W, ⟨hW, h⟩, hx⟩

/-! ### The two statements -/

/-- TBE-OP-4676 has a negative answer. -/
public theorem disproved4676 : ¬ FedorchukClosedMCMapOntoWeakC := by
  intro h
  have : CountablyParacompactSpace X := countablyParacompact continuous_lev
  exact not_MC 2 le_rfl (h 2 le_rfl X Y inferInstance inferInstance inferInstance weakC_Y proj
    continuous_proj isClosedMap_proj surjective_proj fun y ↦ (fibre 2 y).1)

/-- TBE-OP-4677 has a negative answer. -/
public theorem disproved4677 : ¬ FedorchukClosedWeakMCMapOntoWeakC := by
  intro h
  have : CountablyParacompactSpace X := countablyParacompact continuous_lev
  exact not_weakM 2 le_rfl (h 2 le_rfl X Y inferInstance inferInstance inferInstance weakC_Y proj
    continuous_proj isClosedMap_proj surjective_proj fun y ↦ (fibre 2 y).2)

end TopologyByExample.OpenProblems.Resolved.TbeOp4676
