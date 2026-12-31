/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.Axioms.Diamond
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart02
import all TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart04
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.UrysohnsLemma

/-!
# A separable locally compact Dowker space under diamond

Use Evgenii Pavlov's diamond Dowker space and his version of Parovičenko's
Boolean algebra theorem. The extension by isolated points, its separation
properties and the proof of normality are adapted from Deklan Webster's
`TopologyByExample.SeparableDowker` in `Resolved.SetTheoreticFlagship`, also
written by Codex. Here the traces on the isolated points respect Boolean
operations modulo finite sets. This lets us lift compact clopen sets of the
old space to compact clopen sets of the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter Topology TopologicalSpace Cardinal
open TopologyByExample.OrdinalCombinatorics
open TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave12D1
open TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave8CDowker
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SeparableCompactDowker

variable {X : Type} [TopologicalSpace X]

/-- Representatives of a faithful homomorphism into the quotient by finite sets. -/
private structure Code (X : Type) [TopologicalSpace X] where
  f : Clopens X → Set ℕ
  bot : (f ⊥).Finite
  compl (a : Clopens X) : AlmostEq (f aᶜ) (f a)ᶜ
  inf (a b : Clopens X) : AlmostEq (f (a ⊓ b)) (f a ∩ f b)
  large (a : Clopens X) : a ≠ ⊥ → (f a).Infinite

variable (p : Code X)

private lemma Code.sup (a b : Clopens X) : AlmostEq (p.f (a ⊔ b)) (p.f a ∪ p.f b) := by
  have h := almostEq_trans (p.compl (aᶜ ⊓ bᶜ))
    (almostEq_compl (almostEq_trans (p.inf _ _) (almostEq_inter (p.compl _) (p.compl _))))
  simpa only [compl_inf, compl_compl, compl_inter] using h

private lemma Code.mono {a b : Clopens X} (h : a ≤ b) : AlmostSub (p.f a) (p.f b) := by
  have h' := (p.inf a b).1
  rw [inf_eq_left.mpr h] at h'
  exact almostSub_trans h' (almostSub_of_subset inter_subset_right)

private def Extension (_p : Code X) := X ⊕ ℕ

private def old (x : X) : Extension p := Sum.inl x
private def fresh (n : ℕ) : Extension p := Sum.inr n

private instance : TopologicalSpace (Extension p) where
  IsOpen U := IsOpen (old p ⁻¹' U) ∧ ∀ x, old p x ∈ U →
    ∃ a : Clopens X, x ∈ a ∧ AlmostSub (p.f a) (fresh p ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨⊤, trivial, almostSub_of_subset (subset_univ _)⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun x hx ↦ ?_⟩
    obtain ⟨a, ha, ha'⟩ := hU.2 x hx.1
    obtain ⟨b, hb, hb'⟩ := hV.2 x hx.2
    exact ⟨a ⊓ b, ⟨ha, hb⟩, almostSub_trans (p.inf a b).1 (almostSub_inter ha' hb')⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨a, ha, ha'⟩ := (hS U hU).2 x hxU
    exact ⟨a, ha, almostSub_trans ha' (almostSub_of_subset
      (preimage_mono (subset_sUnion_of_mem hU)))⟩

private lemma old_closed : IsClosedEmbedding (old p) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨⟨fun _ h ↦ h.1⟩, Sum.inl_injective, fun A hA ↦ ?_⟩
  refine isOpen_compl_iff.mp ⟨?_, fun _ _ ↦ ⟨⊤, trivial, almostSub_of_subset ?_⟩⟩
  · rw [preimage_compl, preimage_image_eq _ (show Injective (old p) from Sum.inl_injective)]
    exact hA.isOpen_compl
  · rintro n _ ⟨_, _, h⟩
    cases h

private lemma isolated {A : Set (Extension p)} (h : ∀ x, old p x ∉ A) : IsOpen A := by
  refine ⟨?_, fun x hx ↦ (h x hx).elim⟩
  rw [show old p ⁻¹' A = ∅ from eq_empty_iff_forall_notMem.mpr h]
  exact isOpen_empty

private instance [T1Space X] : T1Space (Extension p) where
  t1 z := by
    cases z with
    | inl x =>
      change IsClosed ({old p x} : Set (Extension p))
      simpa only [image_singleton] using
        (old_closed p).isClosedMap _ (isClosed_singleton (x := x))
    | inr n =>
      refine isOpen_compl_iff.mp ⟨?_, fun _ _ ↦ ⟨⊤, trivial, ?_⟩⟩
      · convert isOpen_univ using 1
        ext x
        exact iff_of_true (fun h ↦ by cases h) trivial
      · refine (finite_singleton n).subset ?_
        intro m hm
        exact Sum.inr.inj (by_contra fun h ↦ hm.2 h)

private instance : SeparableSpace (Extension p) := by
  refine ⟨range (fresh p), countable_range _, dense_iff_inter_open.mpr ?_⟩
  rintro U hU ⟨z, hz⟩
  cases z with
  | inr n => exact ⟨_, hz, n, rfl⟩
  | inl x =>
    obtain ⟨a, ha, ha'⟩ := hU.2 x hz
    have hn : a ≠ ⊥ := fun h ↦ by subst a; exact ha
    obtain ⟨n, hn⟩ := (infinite_of_almostSub (p.large a hn) ha').nonempty
    exact ⟨_, hn, n, rfl⟩

private def extend (a : Clopens X) : Set (Extension p) :=
  {z | Sum.elim (fun x ↦ x ∈ a) (fun n ↦ n ∈ p.f a) z}

private lemma clopen_extend (a : Clopens X) : IsClopen (extend p a) :=
  ⟨isOpen_compl_iff.mp ⟨a.isClosed.isOpen_compl,
    fun _ h ↦ ⟨aᶜ, h, (p.compl a).1⟩⟩,
    a.isOpen, fun _ h ↦ ⟨a, h, almostSub_refl _⟩⟩

private lemma almost_cover {U : Set (Extension p)} (hU : IsOpen U) (a : Clopens X)
    (ha : IsCompact (a : Set X)) (h : (a : Set X) ⊆ old p ⁻¹' U) :
    AlmostSub (p.f a) (fresh p ⁻¹' U) := by
  have hc : ∃ b : Clopens X, (a : Set X) ⊆ b ∧ AlmostSub (p.f b) (fresh p ⁻¹' U) := by
    refine ha.induction_on (p := fun s ↦ ∃ b : Clopens X, s ⊆ b ∧
      AlmostSub (p.f b) (fresh p ⁻¹' U)) ?_ ?_ ?_ ?_
    · exact ⟨⊥, empty_subset _, p.bot.subset sdiff_subset⟩
    · rintro _ _ hst ⟨b, hb, hb'⟩
      exact ⟨b, hst.trans hb, hb'⟩
    · rintro _ _ ⟨b, hb, hb'⟩ ⟨c, hc, hc'⟩
      exact ⟨b ⊔ c, union_subset_union hb hc, almostSub_trans (p.sup b c).1
        (by simpa only [union_self] using almostSub_union hb' hc')⟩
    · intro x hx
      obtain ⟨b, hb, hb'⟩ := hU.2 x (h hx)
      exact ⟨b, mem_nhdsWithin_of_mem_nhds (b.isOpen.mem_nhds hb), b, Subset.rfl, hb'⟩
  obtain ⟨b, hb, hb'⟩ := hc
  exact almostSub_trans (p.mono hb) hb'

private lemma compact_extend (a : Clopens X) (ha : IsCompact (a : Set X)) :
    IsCompact (extend p a) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hU hc ↦ ?_
  have hsub : old p '' a ⊆ extend p a := by rintro _ ⟨x, hx, rfl⟩; exact hx
  obtain ⟨s, hs⟩ := (ha.image (old_closed p).continuous).elim_finite_subcover U hU (hsub.trans hc)
  let V := ⋃ i ∈ s, U i
  have hV : IsOpen V := isOpen_biUnion fun i _ ↦ hU i
  have ht : (p.f a \ fresh p ⁻¹' V).Finite :=
    almost_cover p hV a ha (image_subset_iff.mp hs)
  have hfin : (extend p a \ V).Finite := by
    refine (ht.image (fresh p)).subset ?_
    rintro (x | n) h
    · exact (h.2 (hs ⟨x, h.1, rfl⟩)).elim
    · exact ⟨n, h, rfl⟩
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hc)
  refine ⟨s ∪ t, fun z hz ↦ ?_⟩
  by_cases h : z ∈ V
  · obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hzi⟩
  · obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (ht ⟨hz, h⟩)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hzi⟩

private lemma patch
    (h : ∀ x : X, ∃ a : Clopens X, x ∈ a ∧ IsCompact (a : Set X) ∧ (a : Set X).Countable)
    (z : Extension p) :
    ∃ U : Set (Extension p), IsOpen U ∧ z ∈ U ∧ IsCompact U ∧ U.Countable := by
  cases z with
  | inr n =>
    exact ⟨{fresh p n}, isolated p (fun _ h ↦ by cases h), rfl, isCompact_singleton,
      countable_singleton _⟩
  | inl x =>
    obtain ⟨a, hx, ha, hc⟩ := h x
    refine ⟨extend p a, (clopen_extend p a).isOpen, hx, compact_extend p a ha,
      ((hc.image (old p)).union (countable_range (fresh p))).mono ?_⟩
    rintro (y | n) h
    · exact Or.inl ⟨y, h, rfl⟩
    · exact Or.inr ⟨n, rfl⟩

private lemma normal
    (sep : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ a : Clopens X, A ⊆ a ∧ Disjoint (a : Set X) B) :
    NormalSpace (Extension p) := by
  refine ⟨fun A B hA hB hd ↦ ?_⟩
  obtain ⟨a, ha, hb⟩ := sep _ _ (hA.preimage (old_closed p).continuous)
    (hB.preimage (old_closed p).continuous) (hd.preimage (old p))
  let Q := extend p a
  let D := (range (old p))ᶜ
  have hi (S : Set (Extension p)) : IsOpen (S ∩ D) :=
    isolated p fun x h ↦ h.2 ⟨x, rfl⟩
  have hQ : IsClopen Q := clopen_extend p a
  refine ⟨(Q \ B) ∪ (A ∩ D), (Qᶜ \ A) ∪ (B ∩ D),
    (hQ.isOpen.sdiff hB).union (hi A), (hQ.compl.isOpen.sdiff hA).union (hi B), ?_, ?_, ?_⟩
  · intro z hz
    by_cases h : z ∈ range (old p)
    · obtain ⟨x, rfl⟩ := h
      exact Or.inl ⟨ha hz, disjoint_left.mp hd hz⟩
    exact Or.inr ⟨hz, h⟩
  · intro z hz
    by_cases h : z ∈ range (old p)
    · obtain ⟨x, rfl⟩ := h
      exact Or.inl ⟨disjoint_right.mp hb hz, disjoint_right.mp hd hz⟩
    exact Or.inr ⟨hz, h⟩
  · exact disjoint_left.mpr fun _ h k ↦ h.elim
      (fun a ↦ k.elim (fun b ↦ b.1 a.1) (fun b ↦ a.2 b.1))
      (fun a ↦ k.elim (fun b ↦ b.2 a.1) (fun b ↦ disjoint_left.mp hd a.1 b.1))

private lemma clopens_le (hX : #X ≤ 𝔠)
    (h : ∀ a : Clopens X, (a : Set X).Countable ∨ (a : Set X)ᶜ.Countable) :
    #(Clopens X) ≤ 𝔠 := by
  let S := {s : Set X | s.Countable}
  have hc : #S ≤ 𝔠 := by
    calc
      _ ≤ #{s : Set X // #s ≤ ℵ₀} :=
        mk_subtype_le_of_subset fun _ hs ↦ le_aleph0_iff_set_countable.mpr hs
      _ ≤ max #X ℵ₀ ^ ℵ₀ := mk_bounded_set_le X ℵ₀
      _ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (max_le hX aleph0_le_continuum)
      _ = 𝔠 := continuum_power_aleph0
  let T := S ∪ (fun s : Set X ↦ sᶜ) '' S
  have ht : #T ≤ 𝔠 := (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum hc
    ((mk_image_le).trans hc))
  have hm (a : Clopens X) : (a : Set X) ∈ T :=
    (h a).imp_right fun ha ↦ ⟨(a : Set X)ᶜ, ha, compl_compl _⟩
  let e : Clopens X → T := fun a ↦ ⟨a, hm a⟩
  have hi : Injective e := fun _ _ he ↦ SetLike.coe_injective (congrArg Subtype.val he)
  exact (mk_le_of_injective hi).trans ht

section DiamondSpace

variable (d : PairDiamond)

private lemma uncountable_row {A : Set DowkerPt} (h : ¬ A.Countable) :
    ∃ n : ℕ, ¬ ({x ∈ A | x.row = n}).Countable := by
  by_contra! hn
  apply h
  refine (countable_iUnion hn).mono ?_
  exact fun x hx ↦ mem_iUnion.mpr ⟨x.row, hx, rfl⟩

private lemma small_side {A B : Set DowkerPt} (hA : @IsClosed _ (dowkerTop d) A)
    (hB : @IsClosed _ (dowkerTop d) B) (hd : Disjoint A B) :
    A.Countable ∨ B.Countable := by
  let := dowkerTop d
  by_contra! h
  obtain ⟨m, hm⟩ := uncountable_row h.1
  obtain ⟨n, hn⟩ := uncountable_row h.2
  obtain ⟨δ, ha, hb⟩ := exists_common_limit_of_uncountable_rows d
    (H := {x ∈ A | x.row = m}) (K := {x ∈ B | x.row = n})
    (n₁ := m) (n₂ := n) (fun _ hx ↦ hx.2) (fun _ hx ↦ hx.2) hm hn
  exact disjoint_left.mp hd
    (hA.closure_subset (closure_mono (s := {x ∈ A | x.row = m}) (fun _ hx ↦ hx.1) ha))
    (hB.closure_subset (closure_mono (s := {x ∈ B | x.row = n}) (fun _ hx ↦ hx.1) hb))

private lemma separate_small {A B : Set DowkerPt} (hA : @IsClosed _ (dowkerTop d) A)
    (hB : @IsClosed _ (dowkerTop d) B) (hd : Disjoint A B) (hc : A.Countable) :
    ∃ C : Set DowkerPt, @IsClopen _ (dowkerTop d) C ∧ A ⊆ C ∧ Disjoint C B := by
  let := dowkerTop d
  have := normalSpace_dowkerTop d
  obtain ⟨γ, hγ⟩ := exists_IicStrip_of_countable hc
  obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed hA hB hd
  have hn : ¬ Ioo (0 : ℝ) 1 ⊆ f '' IicStrip γ := fun h ↦
    not_le_of_gt zero_lt_one (Real.Ioo_countable_iff.mp (((countable_IicStrip γ).image f).mono h))
  obtain ⟨t, ht, ht'⟩ := not_subset.mp hn
  have he : IicStrip γ ∩ f ⁻¹' Iio t = IicStrip γ ∩ f ⁻¹' Iic t := by
    ext x
    exact ⟨fun h ↦ ⟨h.1, le_of_lt h.2⟩,
      fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 (fun e ↦ ht' ⟨x, h.1, e⟩)⟩⟩
  have hs := isClopen_IicStrip d γ
  refine ⟨IicStrip γ ∩ f ⁻¹' Iio t, ⟨?_, hs.isOpen.inter
    (isOpen_Iio.preimage f.continuous)⟩, ?_, ?_⟩
  · rw [he]
    exact hs.isClosed.inter (isClosed_Iic.preimage f.continuous)
  · exact fun x hx ↦ ⟨hγ hx, show f x < t by rw [h0 hx]; exact ht.1⟩
  · refine disjoint_left.mpr fun x hx hy ↦ ?_
    have hh : f x < t := hx.2
    rw [h1 hy] at hh
    exact ht.2.not_ge hh.le

end DiamondSpace

/-- Under diamond, a locally compact, locally countable, separable Dowker space
of size `ℵ₁` exists. This proves the positive consistency half of TBE-OP-1270. -/
public theorem op1270 (h : Diamond) :
    Opit2Ch18To37.SzeptyckiLcLocallyCountableSeparableAlephOneDowkerZfc := by
  obtain ⟨d⟩ := exists_pairDiamond h.some
  let := dowkerTop d
  have := t2Space_dowkerTop d
  let x₀ : DowkerPt := ⟨Classical.arbitrary W1, 0⟩
  have : Nontrivial (Clopens DowkerPt) :=
    ⟨⊥, ⊤, fun e ↦ by
      have he := congrArg (fun C : Clopens DowkerPt ↦ x₀ ∈ (C : Set DowkerPt)) e
      simp at he⟩
  have hcard : #(Clopens DowkerPt) ≤ ℵ₁ := by
    refine (clopens_le (mk_dowkerPt.le.trans aleph_one_le_continuum)
      (fun a ↦ ?_)).trans_eq h.continuum_hypothesis
    exact small_side d a.isClosed a.isOpen.isClosed_compl disjoint_compl_right
  obtain ⟨f, hb, hc, hi, hl⟩ := parovicenko_ba_embed_of_aleph1 hcard
  let p : Code DowkerPt := ⟨f, hb, hc, hi, hl⟩
  have hn : NormalSpace (Extension p) := by
    refine normal p fun A B hA hB hd ↦ ?_
    rcases small_side d hA hB hd with ha | hb
    · obtain ⟨C, hC, h1, h2⟩ := separate_small d hA hB hd ha
      exact ⟨⟨C, hC⟩, h1, h2⟩
    · obtain ⟨C, hC, h1, h2⟩ := separate_small d hB hA hd.symm hb
      exact ⟨⟨Cᶜ, hC.compl⟩, fun _ hx ↦ disjoint_right.mp h2 hx,
        disjoint_left.mpr fun _ hx hy ↦ hx (h1 hy)⟩
  have hpatch := patch p fun x ↦ ⟨⟨basic d x 0, isClopen_basic d x 0⟩, mem_basic_self d x 0,
    isCompact_basic d x 0, (countable_IicStrip x.col).mono fun y hy ↦
      (basic_subset_below d x 0 y hy).1⟩
  have : WeaklyLocallyCompactSpace (Extension p) := ⟨fun z ↦ by
    obtain ⟨U, ho, hz, hU, -⟩ := hpatch z
    exact ⟨U, hU, ho.mem_nhds hz⟩⟩
  refine ⟨Extension p, inferInstance, ⟨hn, inferInstance, fun _ ↦
    not_countablyParacompact_dowkerTop d (old_closed p).countablyParacompactSpace⟩,
    inferInstance, inferInstance, ?_, fun z ↦ ?_⟩
  · change #(DowkerPt ⊕ ℕ) = ℵ₁
    rw [mk_sum, lift_id, lift_id, mk_dowkerPt, mk_nat,
      add_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le]
  · obtain ⟨U, ho, hz, -, hc⟩ := hpatch z
    exact ⟨U, ho, hz, hc⟩

end TopologyByExample.OpenProblems.Resolved.SeparableCompactDowker
