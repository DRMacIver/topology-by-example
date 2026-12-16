/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# `TopologyByExample.Spaces.SparseTwin045`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.LexOmegaOneIntTop
section _Consolidated_001

/-!
# The lexicographic order on ω₁ × ℤ with a greatest element adjoined

The resulting space is hereditarily paracompact. Its greatest element has
no countable neighbourhood basis.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4855

universe u

/-- A space in which every point other than `p` is isolated is paracompact. -/
theorem paracompactSpace_of_isOpen_singleton {Y : Type u} [TopologicalSpace Y] (p : Y)
    (h : ∀ y, y ≠ p → IsOpen ({y} : Set Y)) : ParacompactSpace Y := by
  classical
  refine ⟨fun α s hso hsu ↦ ?_⟩
  have hcov : ∀ y : Y, ∃ a, y ∈ s a := fun y ↦ mem_iUnion.1 (hsu.symm ▸ mem_univ y)
  obtain ⟨a, ha⟩ := hcov p
  let t : Y → Set Y := fun y ↦ if y = p then s a else if y ∈ s a then ∅ else {y}
  refine ⟨Y, t, fun y ↦ ?_, ?_, fun z ↦ ?_, fun y ↦ ?_⟩
  · by_cases hy : y = p
    · simpa [t, hy] using hso a
    · by_cases hya : y ∈ s a
      · simp [t, hy, hya]
      · simpa [t, hy, hya] using h y hy
  · refine eq_univ_of_forall fun y ↦ mem_iUnion.2 ?_
    by_cases hy : y = p
    · exact ⟨p, by simpa [t, hy] using ha⟩
    · by_cases hya : y ∈ s a
      · exact ⟨p, by simpa [t] using hya⟩
      · exact ⟨y, by simp [t, hy, hya]⟩
  · by_cases hz : z = p
    · refine ⟨s a, (hso a).mem_nhds (hz ▸ ha), (finite_singleton p).subset fun b hb ↦ ?_⟩
      obtain ⟨w, hwt, hwa⟩ := hb
      by_contra hbp
      replace hbp : b ≠ p := hbp
      by_cases hba : b ∈ s a
      · simp [t, hbp, hba] at hwt
      · simp only [t, hbp, hba, ite_false, mem_singleton_iff] at hwt
        exact hba (hwt ▸ hwa)
    · refine ⟨{z}, (h z hz).mem_nhds rfl, ((finite_singleton z).insert p).subset fun b hb ↦ ?_⟩
      obtain ⟨w, hwt, hwz⟩ := hb
      rw [mem_singleton_iff] at hwz
      subst hwz
      by_cases hbp : b = p
      · exact Or.inl hbp
      · by_cases hba : b ∈ s a
        · simp [t, hbp, hba] at hwt
        · simp only [t, hbp, hba, ite_false, mem_singleton_iff] at hwt
          exact Or.inr hwt.symm
  · by_cases hy : y = p
    · exact ⟨a, by simp [t, hy]⟩
    · by_cases hya : y ∈ s a
      · exact ⟨a, by simp [t, hy, hya]⟩
      · obtain ⟨b, hb⟩ := hcov y
        exact ⟨b, by simpa [t, hy, hya] using hb⟩

/-- A space with at most one non-isolated point `p` is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace_of_isOpen_singleton {Y : Type u} [TopologicalSpace Y]
    (p : Y) (h : ∀ y, y ≠ p → IsOpen ({y} : Set Y)) : HereditarilyParacompactSpace Y := by
  refine ⟨fun S ↦ ?_⟩
  have hS : ∀ y : S, y.val ≠ p → IsOpen ({y} : Set S) := fun y hy ↦ by
    have := (h y.val hy).preimage (continuous_subtypeVal : Continuous (Subtype.val : S → Y))
    rwa [← image_singleton, Subtype.val_injective.preimage_image] at this
  by_cases hp : p ∈ S
  · exact paracompactSpace_of_isOpen_singleton ⟨p, hp⟩ fun y hy ↦
      hS y fun h' ↦ hy (Subtype.ext h')
  · rcases isEmpty_or_nonempty S with hE | ⟨y₀⟩
    · infer_instance
    · exact paracompactSpace_of_isOpen_singleton y₀.some fun y _ ↦
        hS y fun h' ↦ hp (h' ▸ y.property)

/-- The counterexample: `ω₁ ×ₗ ℤ` with a top element adjoined. -/
def Space : Type := WithTop (Lex (OmegaOne × ℤ))

/-- The linear order of `Space`. -/
instance : LinearOrder Space := inferInstanceAs (LinearOrder (WithTop (Lex (OmegaOne × ℤ))))

/-- The top element of `Space`. -/
instance : OrderTop Space := inferInstanceAs (OrderTop (WithTop (Lex (OmegaOne × ℤ))))

/-- `Space` carries the order topology. -/
instance : TopologicalSpace Space := Preorder.topology Space

/-- The topology of `Space` is its order topology. -/
instance : OrderTopology Space := ⟨rfl⟩

/-- `Space` has at least two points. -/
instance : Nontrivial Space :=
  inferInstanceAs (Nontrivial (WithTop (Lex (OmegaOne × ℤ))))

/-- The embedding of `ω₁ ×ₗ ℤ` into `Space`. -/
def emb (x : Lex (OmegaOne × ℤ)) : Space := (x : WithTop (Lex (OmegaOne × ℤ)))

/-- The embedding is strictly monotone and reflects the order. -/
theorem emb_lt_emb {x y : Lex (OmegaOne × ℤ)} : emb x < emb y ↔ x < y := WithTop.coe_lt_coe

/-- Every embedded point lies below `⊤`. -/
theorem emb_lt_top (x : Lex (OmegaOne × ℤ)) : emb x < ⊤ := WithTop.coe_lt_top x

/-- Every point of `Space` other than `⊤` is the image of a point of `ω₁ ×ₗ ℤ`. -/
theorem exists_emb_of_ne_top {y : Space} (hy : y ≠ ⊤) : ∃ x, emb x = y :=
  WithTop.ne_top_iff_exists.1 hy |>.imp fun _ h ↦ h

/-- In `ω₁ ×ₗ ℤ` every point is the open interval between its neighbours. -/
theorem Ioo_eq_singleton (a : OmegaOne) (n : ℤ) :
    Ioo (toLex (a, n - 1)) (toLex (a, n + 1)) = {toLex (a, n)} := by
  ext z
  obtain ⟨⟨b, m⟩, rfl⟩ := toLex.surjective z
  simp only [mem_Ioo, mem_singleton_iff, Prod.Lex.toLex_lt_toLex, EmbeddingLike.apply_eq_iff_eq,
    Prod.mk.injEq]
  constructor
  · rintro ⟨h₁ | ⟨rfl, h₁⟩, h₂ | ⟨h₂, h₃⟩⟩
    · exact absurd (h₁.trans h₂) (lt_irrefl _)
    · exact absurd h₁ (h₂ ▸ lt_irrefl _)
    · exact absurd h₂ (lt_irrefl _)
    · exact ⟨rfl, by omega⟩
  · rintro ⟨rfl, rfl⟩
    exact ⟨Or.inr ⟨rfl, by omega⟩, Or.inr ⟨rfl, by omega⟩⟩

/-- Every point of `Space` other than `⊤` is isolated. -/
theorem isOpen_singleton_of_ne_top {y : Space} (hy : y ≠ ⊤) : IsOpen ({y} : Set Space) := by
  obtain ⟨x, rfl⟩ := exists_emb_of_ne_top hy
  obtain ⟨⟨a, n⟩, rfl⟩ := toLex.surjective x
  have : ({emb (toLex (a, n))} : Set Space) = Ioo (emb (toLex (a, n - 1)))
      (emb (toLex (a, n + 1))) := by
    ext z
    rcases eq_or_ne z ⊤ with rfl | hz
    · rw [mem_singleton_iff, mem_Ioo]
      exact iff_of_false (emb_lt_top _).ne' fun h ↦ (emb_lt_top _).asymm h.2
    · obtain ⟨w, rfl⟩ := exists_emb_of_ne_top hz
      rw [mem_Ioo, emb_lt_emb, emb_lt_emb, ← mem_Ioo, Ioo_eq_singleton, mem_singleton_iff,
        mem_singleton_iff]
      exact ⟨fun h ↦ WithTop.coe_injective h, fun h ↦ h ▸ rfl⟩
  rw [this]
  exact isOpen_Ioo

/-- `Space` is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace Space :=
  hereditarilyParacompactSpace_of_isOpen_singleton ⊤ fun _ ↦ isOpen_singleton_of_ne_top

/-- `Space` is not first countable: there is no countable neighbourhood base at `⊤`. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := by
  intro _
  have hb : (𝓝 (⊤ : Space)).HasBasis (fun a : Space ↦ a < ⊤) Ioi := nhds_top_basis
  obtain ⟨x, hx, hxb⟩ := hb.exists_antitone_subbasis
  have hx' : ∀ n, ∃ w, emb w = x n := fun n ↦ exists_emb_of_ne_top (hx n).ne
  choose w hw using hx'
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (ofLex (w n)).1)
  obtain ⟨γ, hγ⟩ := exists_gt β
  let c : Lex (OmegaOne × ℤ) := toLex (γ, 0)
  obtain ⟨n, hn⟩ := hxb.mem_iff.1 (Ioi_mem_nhds (emb_lt_top c))
  have hcn : emb c ∈ Ioi (x n) := by
    rw [mem_Ioi, ← hw n, emb_lt_emb]
    obtain ⟨⟨a, k⟩, hwn⟩ := toLex.surjective (w n)
    have hle : a ≤ β := hβ ⟨n, by simp [← hwn]⟩
    rw [← hwn, Prod.Lex.toLex_lt_toLex]
    exact Or.inl (hle.trans_lt hγ)
  exact lt_irrefl (emb c) (hn hcn)

end TopologyByExample.OpenProblems.Solutions.TbeOp4855

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.OmegaOneSuccUpperSets
section _Consolidated_002

/-!
# `ω₁ + 1` with the upper sets containing a countable ordinal open

The space `TopologyByExample.OmegaOneSuccUpperSets`.

Let `X = ω₁ ∪ {⊤}`, ordered with `⊤` on top, and let the open sets be the upper sets that are
empty or contain a countable ordinal. Every open set is an upper set of a well-order, so it
contains everything above any of its points. Consequently:

* every subset is compact, its least element lying in any open set of a cover which then contains
  the whole subset; so `X` is Noetherian;
* a point in the closure of a set `A` is the limit of `A` itself, indexed by its own well-order:
  any open set around the point meets `A`, and then contains every later element of `A`. So `X` is
  radial;
* the set `ω₁` is not closed, since `{⊤}` is not open, yet it is sequentially closed: a sequence of
  countable ordinals is bounded by some countable ordinal `c`, so it never enters the open set
  `[c, ⊤]` around `⊤`. So `X` is not sequential.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The order `ω₁ + 1`: the countable ordinals with a top element added. -/
def OmegaOneSuccUpperSets : Type := WithTop OmegaOne

namespace OmegaOneSuccUpperSets

/-- The order of `ω₁ + 1`. -/
noncomputable instance : LinearOrder OmegaOneSuccUpperSets :=
    inferInstanceAs (LinearOrder (WithTop OmegaOne))

/-- The top element `ω₁` of `ω₁ + 1`. -/
instance : OrderTop OmegaOneSuccUpperSets := inferInstanceAs (OrderTop (WithTop OmegaOne))

/-- `ω₁ + 1` is well-ordered. -/
instance : WellFoundedLT OmegaOneSuccUpperSets := inferInstanceAs (WellFoundedLT (WithTop OmegaOne))

/-- A countable ordinal as a point of `ω₁ + 1`. -/
def embed (b : OmegaOne) : OmegaOneSuccUpperSets := (b : WithTop OmegaOne)

/-- The embedding of the countable ordinals is an order embedding. -/
theorem embed_le_embed {b c : OmegaOne} : embed b ≤ embed c ↔ b ≤ c := WithTop.coe_le_coe

/-- A countable ordinal is not the top point. -/
theorem embed_ne_top (b : OmegaOne) : embed b ≠ ⊤ := WithTop.coe_ne_top

/-- Every point other than the top is a countable ordinal. -/
theorem exists_embed_eq_of_ne_top {x : OmegaOneSuccUpperSets} (hx : x ≠ ⊤) : ∃ b, embed b = x :=
  WithTop.ne_top_iff_exists.mp hx

/-- The topology whose open sets are the upper sets that are empty or contain a countable
ordinal. -/
instance : TopologicalSpace OmegaOneSuccUpperSets where
  IsOpen s := IsUpperSet s ∧ (s.Nonempty → ∃ b, embed b ∈ s)
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨⊥, mem_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun hst ↦ ?_⟩
    obtain ⟨b, hb⟩ := hs.2 (hst.mono inter_subset_left)
    obtain ⟨c, hc⟩ := ht.2 (hst.mono inter_subset_right)
    exact ⟨max b c, hs.1 (embed_le_embed.mpr (le_max_left b c)) hb,
      ht.1 (embed_le_embed.mpr (le_max_right b c)) hc⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion fun s hs ↦ (hS s hs).1, fun hne ↦ ?_⟩
    obtain ⟨x, s, hs, hx⟩ := hne
    obtain ⟨b, hb⟩ := (hS s hs).2 ⟨x, hx⟩
    exact ⟨b, s, hs, hb⟩

/-- The open sets of `ω₁ + 1`. -/
theorem isOpen_iff {s : Set OmegaOneSuccUpperSets} :
    IsOpen s ↔ IsUpperSet s ∧ (s.Nonempty → ∃ b, embed b ∈ s) :=
  Iff.rfl

/-- Every subset of `ω₁ + 1` is compact. -/
theorem isCompact (s : Set OmegaOneSuccUpperSets) : IsCompact s := by
  rcases s.eq_empty_or_nonempty with rfl | hne
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hsU (WellFounded.min_mem wellFounded_lt s hne))
  refine ⟨{i}, fun y hy ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  exact (isOpen_iff.mp (hUo i)).1 (WellFoundedLT.min_le hy) hi

/-- `ω₁ + 1` is Noetherian. -/
instance : NoetherianSpace OmegaOneSuccUpperSets := noetherianSpace_iff_isCompact.mpr isCompact

/-- `ω₁ + 1` is radial: a point of the closure of `A` is the limit of `A` in its own order. -/
theorem radialSpace : RadialSpace OmegaOneSuccUpperSets := by
  refine ⟨fun A x hx ↦ ?_⟩
  have hA : A.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty.mp h, closure_empty] at hx
    exact hx
  have := hA.to_subtype
  refine ⟨A, inferInstance, inferInstance, inferInstance, subset_rfl, ?_⟩
  refine tendsto_nhds.mpr fun U hU hxU ↦ ?_
  obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx U hU hxU
  exact mem_atTop_sets.mpr ⟨⟨y, hyA⟩, fun z hz ↦ (isOpen_iff.mp hU).1 hz hyU⟩

/-- `ω₁ + 1` is not sequential: the countable ordinals form a sequentially closed set that is
not closed. -/
theorem not_sequentialSpace : ¬SequentialSpace OmegaOneSuccUpperSets := by
  intro hseq
  have hseqcl : IsSeqClosed (range embed) := by
    intro u p hu hup
    by_contra hp
    choose v hv using hu
    obtain ⟨c, -, hc⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ v
    have hN : IsOpen {a : OmegaOneSuccUpperSets | embed c ≤ a} :=
      isOpen_iff.mpr ⟨fun _ _ h h' ↦ h'.trans h, fun _ ↦ ⟨c, show embed c ≤ embed c from le_rfl⟩⟩
    have hpN : embed c ≤ p := by
      by_contra hlt
      obtain ⟨b, rfl⟩ := exists_embed_eq_of_ne_top (ne_top_of_lt (not_le.mp hlt))
      exact hp ⟨b, rfl⟩
    obtain ⟨n, hn⟩ := (hup.eventually (hN.mem_nhds hpN)).exists
    rw [← hv n, embed_le_embed] at hn
    exact (hc n).not_ge hn
  have hcl := hseqcl.isClosed
  have hopen := isOpen_compl_iff.mpr hcl
  obtain ⟨b, hb⟩ := (isOpen_iff.mp hopen).2 ⟨⊤, fun ⟨b, hb⟩ ↦ embed_ne_top b hb⟩
  exact hb ⟨b, rfl⟩

end OmegaOneSuccUpperSets

end TopologyByExample

end
end _Consolidated_002
