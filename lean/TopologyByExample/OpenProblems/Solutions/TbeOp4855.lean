/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Spaces.OmegaOne

/-!
# TBE-OP-4855: a hereditarily paracompact linearly ordered space need not be first countable

We disprove `SharpnessLinearlyOrderableHparFirstCountable`. The counterexample is the linear
order `ω₁ ×ₗ ℤ` (lexicographic) with a top element `⊤` adjoined, carrying its order topology.

* Every point `(α, n)` other than `⊤` has an immediate predecessor `(α, n - 1)` and an immediate
  successor `(α, n + 1)`, so it is the open interval between them and hence isolated.
* A space with at most one non-isolated point is paracompact: keep one member of the cover
  containing that point and refine the rest of the space into singletons. Every subspace again
  has at most one non-isolated point, so the space is hereditarily paracompact.
* The neighbourhoods `(x, ⊤]` form a base at `⊤`. A countable base would yield countably many
  `x < ⊤`, all bounded by some `y < ⊤` because every countable set of countable ordinals is
  bounded, and then `(y, ⊤]` would contain no member of the base.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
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

/-- **TBE-OP-4855** is false: `ω₁ ×ₗ ℤ` with a top point adjoined is a linearly ordered,
hereditarily paracompact space that is not first countable. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessLinearlyOrderableHparFirstCountable :=
  fun h ↦ not_firstCountableTopology
    (h Space ⟨inferInstance, inferInstance⟩ hereditarilyParacompactSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4855
