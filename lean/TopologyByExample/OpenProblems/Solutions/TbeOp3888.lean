/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Solutions.SakaiRetract

/-!
# A monotonically retractable realcompact space which is not Lindelöf

Tkachuk's Problem 45 (*Questions and Answers in General Topology* 35 (2017), p. 28), originally
asked by Rojas-Hernández, is whether every realcompact monotonically retractable space is
Lindelöf. The answer is no, by M. Sakai, *A monotonically retractable realcompact space which
is not Lindelöf*, Topology Proceedings 52 (2018), 95–99, Proposition 2.2 (read). For a second
countable space `Y` of size `ω₁` and a map `φ : Y → ω₁` onto, Sakai shows that the subspace
`X = {(y, α) ∈ Y × ω₁ : α ≤ φ y}` is monotonically retractable, hereditarily realcompact and not
Lindelöf, using the retractions that truncate the ordinal coordinate.

Here `Y = ℝ`; a height function onto `ω₁` exists in ZFC
(`TopologyByExample.OpenProblems.Solutions.SakaiOrdinal.exists_height`). Realcompactness and
the failure of the Lindelöf property are the library results
`TopologyByExample.OpenProblems.Solutions.SakaiOrdinal.realcompact` and
`TopologyByExample.OpenProblems.Solutions.SakaiOrdinal.not_lindelof`. The part not already in the
library is monotone retractability: the retraction attached to a countable set `A` truncates at
the supremum of the heights of the points of `A`, and its countable network consists of the traces
of products of basic open sets of `ℝ` with ordinal intervals. These families are a variant of
Sakai's: they also include pieces around the least ordinal, and they are indexed through the set
of ordinals below the heights of the points of `A`, which makes monotonicity and continuity along
increasing chains hold exactly.

The formal proof has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3888

open SakaiOrdinal

variable {φ : ℝ → OmegaOne}

/-- The ordinals below the height of some point of `A`. -/
noncomputable def below (A : Set (X φ)) : Set OmegaOne := ⋃ a ∈ A, Iio a.val.2

/-- The truncation height of `A`: the supremum of the heights of its points. -/
noncomputable def height (A : Set (X φ)) : OmegaOne := sSup ((fun a : X φ ↦ a.val.2) '' A)

/-- The retraction attached to `A`. -/
noncomputable def retr (φ : ℝ → OmegaOne) (A : Set (X φ)) : X φ → X φ := retract φ (height A)

/-- Index pairs of ordinal intervals whose finite endpoints lie in `below A`. -/
noncomputable def index (A : Set (X φ)) : Set (WithBot OmegaOne × WithTop OmegaOne) :=
  {p | (∀ β : OmegaOne, p.1 = β → β ∈ below A) ∧ ∀ γ : OmegaOne, p.2 = γ → γ ∈ below A}

/-- The trace on `X φ` of the product of `I` with the ordinal interval with ends `p`. -/
def box (φ : ℝ → OmegaOne) (I : Set ℝ) (p : WithBot OmegaOne × WithTop OmegaOne) :
    Set (X φ) :=
  {x | x.val.1 ∈ I ∧ p.1 < (x.val.2 : WithBot OmegaOne) ∧ (x.val.2 : WithTop OmegaOne) ≤ p.2}

/-- The network attached to `A`. -/
noncomputable def net (φ : ℝ → OmegaOne) (A : Set (X φ)) : Set (Set (X φ)) :=
  image2 (box φ) (countableBasis ℝ) (index A)

/-- The set `below A` is monotone in `A`. -/
theorem below_mono {A B : Set (X φ)} (h : A ⊆ B) : below A ⊆ below B :=
  biUnion_subset_biUnion_left h

/-- The index set is monotone in `A`. -/
theorem index_mono {A B : Set (X φ)} (h : A ⊆ B) : index A ⊆ index B :=
  fun _ hp ↦ ⟨fun β hβ ↦ below_mono h (hp.1 β hβ), fun γ hγ ↦ below_mono h (hp.2 γ hγ)⟩

/-- The set `below A` is countable for countable `A`. -/
theorem below_countable {A : Set (X φ)} (hA : A.Countable) : (below A).Countable :=
  hA.biUnion fun _ _ ↦ OmegaOne.countable_Iio _

/-- The index set is countable for countable `A`. -/
theorem index_countable {A : Set (X φ)} (hA : A.Countable) : (index A).Countable := by
  refine ((((below_countable hA).image ((↑) : OmegaOne → WithBot OmegaOne)).insert ⊥).prod
    (((below_countable hA).image ((↑) : OmegaOne → WithTop OmegaOne)).insert ⊤)).mono ?_
  rintro ⟨l, h⟩ ⟨hl, hh⟩
  refine ⟨?_, ?_⟩
  · induction l using WithBot.recBotCoe with
    | bot => exact mem_insert _ _
    | coe β => exact mem_insert_of_mem _ ⟨β, hl β rfl, rfl⟩
  · induction h using WithTop.recTopCoe with
    | top => exact mem_insert _ _
    | coe γ => exact mem_insert_of_mem _ ⟨γ, hh γ rfl, rfl⟩

/-- Each point of a countable set has height at most the truncation height. -/
theorem le_height {A : Set (X φ)} (hA : A.Countable) {a : X φ} (ha : a ∈ A) :
    a.val.2 ≤ height A :=
  le_csSup (OmegaOne.bddAbove_of_countable (hA.image _)) ⟨a, ha, rfl⟩

/-- An ordinal below the truncation height lies below the height of some point of `A`. -/
theorem mem_below_of_lt {A : Set (X φ)} {γ : OmegaOne} (h : γ < height A) : γ ∈ below A := by
  rcases ((fun a : X φ ↦ a.val.2) '' A).eq_empty_or_nonempty with he | hne
  · simp [height, he] at h
  · obtain ⟨_, ⟨a, ha, rfl⟩, hγ⟩ := exists_lt_of_lt_csSup hne h
    exact mem_biUnion ha hγ

/-- The set `below` of a union is the union of the sets `below`. -/
theorem mem_below_iUnion {A : ℕ → Set (X φ)} {γ : OmegaOne} (h : γ ∈ below (⋃ n, A n)) :
    ∃ n, γ ∈ below (A n) := by
  obtain ⟨a, ha, hγ⟩ := mem_iUnion₂.1 h
  obtain ⟨n, ha⟩ := mem_iUnion.1 ha
  exact ⟨n, mem_biUnion ha hγ⟩

/-- A neighbourhood of `ζ` contains every ordinal in some interval `(l, ζ]` with `l < ζ`. -/
theorem exists_low {ζ : OmegaOne} {v : Set OmegaOne} (hv : v ∈ 𝓝 ζ) :
    ∃ l : WithBot OmegaOne, l < ζ ∧ (∀ β : OmegaOne, l = β → β < ζ) ∧
      ∀ y : OmegaOne, l < y → y ≤ ζ → y ∈ v := by
  by_cases hζ : ζ = ⊥
  · refine ⟨⊥, WithBot.bot_lt_coe ζ, fun β hβ ↦ (WithBot.bot_ne_coe hβ).elim, fun y _ hy ↦ ?_⟩
    rw [le_antisymm hy (hζ ▸ bot_le)]
    exact mem_of_mem_nhds hv
  · obtain ⟨β, hβ, hsub⟩ := exists_Ioc_subset_of_mem_nhds hv ⟨⊥, bot_lt_iff_ne_bot.2 hζ⟩
    refine ⟨β, WithBot.coe_lt_coe.2 hβ, fun γ hγ ↦ WithBot.coe_injective hγ ▸ hβ,
      fun y hy hyζ ↦ hsub ⟨WithBot.coe_lt_coe.1 hy, hyζ⟩⟩

/-- The family `net φ A` is a network of the map `retr φ A`. -/
theorem exists_mem_net {A : Set (X φ)} (x : X φ) (W : Set (X φ)) (hW : IsOpen W)
    (hx : retr φ A x ∈ W) : ∃ M ∈ net φ A, x ∈ M ∧ retr φ A '' M ⊆ W := by
  obtain ⟨U, hU, rfl⟩ := isOpen_induced_iff.1 hW
  set α := height A
  set ζ := min x.val.2 α with hζdef
  have hxU : (x.val.1, ζ) ∈ U := hx
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 (hU.mem_nhds hxU)
  obtain ⟨I, hI, htI, hIu⟩ := (isBasis_countableBasis ℝ).mem_nhds_iff.1 hu
  obtain ⟨l, hlζ, hl, hlv⟩ := exists_low hv
  have hlα : ∀ β : OmegaOne, l = β → β ∈ below A :=
    fun β hβ ↦ mem_below_of_lt ((hl β hβ).trans_le (min_le_right _ _))
  -- the upper end: `ζ` itself below the truncation height, no bound at the truncation height
  obtain ⟨h, hh, hxh, hyh⟩ : ∃ h : WithTop OmegaOne, (∀ γ : OmegaOne, h = γ → γ ∈ below A) ∧
      (x.val.2 : WithTop OmegaOne) ≤ h ∧
      ∀ η : OmegaOne, (η : WithTop OmegaOne) ≤ h → min η α ≤ ζ := by
    by_cases hξ : x.val.2 < α
    · have hζ : ζ = x.val.2 := min_eq_left hξ.le
      refine ⟨x.val.2, fun γ hγ ↦ WithTop.coe_injective hγ ▸ mem_below_of_lt hξ, le_rfl,
        fun η hη ↦ (min_le_left _ _).trans (hζ ▸ WithTop.coe_le_coe.1 hη)⟩
    · have hζ : ζ = α := min_eq_right (not_lt.1 hξ)
      exact ⟨⊤, fun γ hγ ↦ (WithTop.top_ne_coe hγ).elim, le_top,
        fun η _ ↦ hζ ▸ min_le_right _ _⟩
  refine ⟨box φ I (l, h), mem_image2_of_mem hI ⟨hlα, hh⟩, ⟨htI, ?_, hxh⟩, ?_⟩
  · exact hlζ.trans_le (WithBot.coe_le_coe.2 (min_le_left _ _))
  · rintro _ ⟨y, ⟨hyI, hyl, hyh'⟩, rfl⟩
    refine huv ⟨hIu hyI, hlv _ ?_ (hyh _ hyh')⟩
    change l < ((min y.val.2 α : OmegaOne) : WithBot OmegaOne)
    rw [WithBot.coe_min]
    exact lt_min hyl (hlζ.trans_le (WithBot.coe_le_coe.2 (min_le_right _ _)))

/-- Sakai's ordinal space is monotonically retractable. -/
theorem monotonicallyRetractable (φ : ℝ → OmegaOne) :
    QagtPartQ2.IsMonotonicallyRetractable (X φ) := by
  refine ⟨inferInstance, retr φ, net φ, fun A hA ↦ ⟨continuous_retract φ _,
    retract_idem φ _, fun a ha ↦ ⟨a, retract_eq_of_le (le_height hA ha)⟩,
    (countable_countableBasis ℝ).image2 (index_countable hA) _,
    fun x W hW hx ↦ exists_mem_net x W hW hx⟩, fun A B _ _ h ↦
    image2_subset_left (index_mono h), fun A hA _ ↦ ?_⟩
  refine Subset.antisymm ?_ (iUnion_subset fun n ↦
    image2_subset_left (index_mono (subset_iUnion A n)))
  rintro _ ⟨I, hI, ⟨l, h⟩, ⟨hl, hh⟩, rfl⟩
  -- each finite endpoint lies below a height of some `A n`; take the later stage
  obtain ⟨i, hi⟩ : ∃ i, ∀ β : OmegaOne, l = β → β ∈ below (A i) := by
    induction l using WithBot.recBotCoe with
    | bot => exact ⟨0, fun β hβ ↦ (WithBot.bot_ne_coe hβ).elim⟩
    | coe β =>
      obtain ⟨i, hi⟩ := mem_below_iUnion (hl β rfl)
      exact ⟨i, fun γ hγ ↦ WithBot.coe_injective hγ ▸ hi⟩
  obtain ⟨j, hj⟩ : ∃ j, ∀ γ : OmegaOne, h = γ → γ ∈ below (A j) := by
    induction h using WithTop.recTopCoe with
    | top => exact ⟨0, fun γ hγ ↦ (WithTop.top_ne_coe hγ).elim⟩
    | coe γ =>
      obtain ⟨j, hj⟩ := mem_below_iUnion (hh γ rfl)
      exact ⟨j, fun δ hδ ↦ WithTop.coe_injective hδ ▸ hj⟩
  exact mem_iUnion.2 ⟨max i j, mem_image2_of_mem hI
    ⟨fun β hβ ↦ below_mono (hA (le_max_left i j)) (hi β hβ),
      fun γ hγ ↦ below_mono (hA (le_max_right i j)) (hj γ hγ)⟩⟩

open QagtPartQ2 in
/-- A realcompact monotonically retractable space need not be Lindelöf. -/
theorem disproved : ¬ TkachukMonotonicallyRetractableRealcompactIsLindelof := by
  obtain ⟨φ, hφ⟩ := exists_height
  have hr := realcompact φ
  exact fun h ↦ not_lindelof φ hφ (h _ (monotonicallyRetractable φ)
    ⟨inferInstance, C(X φ, ℝ), realEvaluation, hr.isClosedEmbedding_realEvaluation⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp3888
