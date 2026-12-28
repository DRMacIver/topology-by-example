/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StationaryPsi
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace

/-!
# Rows with ladder height thresholds

Each countable limit ordinal determines a closed set along its own ladder.
The closed set only starts at the height of its index. Distinct ladders
meet in finitely many rows, so discrete subspaces are finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.LadderHeights

open StationaryPsi

/-- Select one infinite ladder where possible. -/
def ladder (δ : OmegaOne) : Set OmegaOne := by
  classical
  exact if h : ∃ L : Set OmegaOne, IsLadder δ L ∧ L.Infinite then h.choose else ∅

theorem isLadder (δ : OmegaOne) : IsLadder δ (ladder δ) := by
  unfold ladder
  split
  · next h => exact h.choose_spec.1
  exact ⟨empty_subset _, fun _ _ ↦ finite_empty.subset inter_subset_left⟩

theorem ladder_infinite {δ : OmegaOne} (h : ∃ L : Set OmegaOne, IsLadder δ L ∧ L.Infinite) :
    (ladder δ).Infinite := by
  rw [ladder, dite_eq_left h]
  exact h.choose_spec.2

/-- A pair of countable ordinals. -/
structure Point where
  /-- The row index. -/
  row : OmegaOne
  /-- The height on that row. -/
  ht : OmegaOne

instance : Nontrivial Point := by
  obtain ⟨a, ha⟩ := exists_gt (⊥ : OmegaOne)
  exact ⟨⟨⊥, ⊥⟩, ⟨a, ⊥⟩, fun h ↦ ha.ne (congrArg Point.row h)⟩

/-- Points above the threshold along a ladder. -/
def tail (δ : OmegaOne) : Set Point := {x | x.row ∈ ladder δ ∧ δ ≤ x.ht}

instance : TopologicalSpace Point where
  IsOpen U := (∀ x y : Point, x ∈ U → y.row = x.row → y.ht ≤ x.ht → y ∈ U) ∧
    ∀ x ∈ U, ∃ R B : Set OmegaOne, R.Finite ∧ B.Finite ∧
      (∀ b ∈ B, x ∉ tail b) ∧ ∀ y ∉ U, y.row ∈ R ∨ ∃ b ∈ B, y ∈ tail b
  isOpen_univ := ⟨fun _ _ _ _ _ ↦ trivial, fun _ _ ↦
    ⟨∅, ∅, finite_empty, finite_empty, by simp, by simp⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun x y h he hl ↦ ⟨hu.1 x y h.1 he hl, hv.1 x y h.2 he hl⟩, fun x hx ↦ ?_⟩
    obtain ⟨R, B, hr, hb, hm, hu'⟩ := hu.2 x hx.1
    obtain ⟨S, C, hs, hc, hn, hv'⟩ := hv.2 x hx.2
    refine ⟨R ∪ S, B ∪ C, hr.union hs, hb.union hc,
      fun b h ↦ h.elim (hm b) (hn b), fun y hy ↦ ?_⟩
    by_cases h : y ∈ U
    · rcases hv' y (fun hv ↦ hy ⟨h, hv⟩) with hs | ⟨c, hc, ht⟩
      · exact .inl (.inr hs)
      exact .inr ⟨c, .inr hc, ht⟩
    rcases hu' y h with hr | ⟨b, hb, ht⟩
    · exact .inl (.inl hr)
    exact .inr ⟨b, .inl hb, ht⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro x y ⟨U, hU, hx⟩ he hl
      exact ⟨U, hU, (hs U hU).1 x y hx he hl⟩
    rintro x ⟨U, hU, hx⟩
    obtain ⟨R, B, hr, hb, hm, hu⟩ := (hs U hU).2 x hx
    exact ⟨R, B, hr, hb, hm, fun y hy ↦ hu y (fun h ↦ hy ⟨U, hU, h⟩)⟩

/-- Every tail is closed. -/
theorem isClosed_tail (δ : OmegaOne) : IsClosed (tail δ) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun _ _ hx he hl hy ↦ hx ⟨he ▸ hy.1, hy.2.trans hl⟩,
    fun x hx ↦ ⟨∅, {δ}, finite_empty, finite_singleton _, forall_mem_singleton.mpr hx,
      fun y hy ↦ .inr ⟨δ, rfl, not_not.mp hy⟩⟩⟩

/-- The portion of a tail missed by an open set lies on finitely many
rows unless that tail itself is an exceptional set. -/
theorem finite_missed {U : Set Point} {R B : Set OmegaOne}
    (hr : R.Finite) (hb : B.Finite)
    (hu : ∀ y ∉ U, y.row ∈ R ∨ ∃ c ∈ B, y ∈ tail c)
    {b : OmegaOne} (h : b ∉ B) : (Point.row '' (tail b \ U)).Finite := by
  refine (hr.union (hb.biUnion (t := fun c ↦ ladder b ∩ ladder c)
    fun c hc ↦ finiteInterOfLadder (isLadder b) (isLadder c)
      (fun e ↦ h (e.symm ▸ hc)))).subset ?_
  rintro _ ⟨x, ⟨hx, hx'⟩, rfl⟩
  rcases hu x hx' with he | ⟨c, hc, he⟩
  · exact .inl he
  exact .inr (mem_iUnion₂.mpr ⟨c, hc, hx.1, he.1⟩)

/-- A discrete subspace meets each row at most once. -/
private theorem inj_row {D : Set Point} (hd : IsDiscrete D) : InjOn Point.row D := by
  have he (x : Point) (hx : x ∈ D) (y : Point) (hy : y ∈ D) (hr : y.row = x.row)
      (hl : y.ht ≤ x.ht) : y = x := by
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
    exact he.le ⟨hu.1 _ _ (he.ge (mem_singleton x)).1 hr hl, hy⟩
  intro x hx y hy hr
  exact (le_total x.ht y.ht).elim (he y hy x hx hr) fun hl ↦ (he x hx y hy hr.symm hl).symm

/-- Each discrete subspace first has finite traces on all the tails and
then is itself finite. -/
theorem noInfiniteDiscrete : NoInfiniteDiscreteSubspace Point := by
  constructor
  intro D hd
  have hi := inj_row hd
  have ho (x) (hx : x ∈ D) := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hf (b : OmegaOne) : (D ∩ tail b).Finite := by
    rcases (D ∩ tail b).eq_empty_or_nonempty with he | ⟨x, hx, hm⟩
    · rw [he]; exact finite_empty
    obtain ⟨U, hu, he⟩ := ho x hx
    obtain ⟨R, B, hr, hb, hn, hv⟩ := hu.2 x (he.ge (mem_singleton _)).1
    have h := finite_missed hr hb hv (show b ∉ B from fun h ↦ hn b h hm)
    apply (finite_image_iff (hi.mono inter_subset_left)).mp
    refine (h.insert x.row).subset ?_
    rintro _ ⟨y, ⟨hy, ht⟩, rfl⟩
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨y,
      ⟨ht, fun h ↦ hn (congrArg Point.row (he.le ⟨h, hy⟩))⟩, rfl⟩
  rcases D.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact finite_empty
  obtain ⟨U, hu, he⟩ := ho x hx
  obtain ⟨R, B, hr, hb, _, hv⟩ := hu.2 x (he.ge (mem_singleton _)).1
  have hs : (D ∩ Point.row ⁻¹' R).Finite := (finite_image_iff (hi.mono inter_subset_left)).mp
    (hr.subset (image_subset_iff.mpr inter_subset_right))
  refine ((hs.union (hb.biUnion fun b _ ↦ hf b)).insert x).subset fun y hy ↦ ?_
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  rcases hv y (fun h ↦ hn (he.le ⟨h, hy⟩)) with h | ⟨b, h, ht⟩
  · exact .inl ⟨hy, h⟩
  exact .inr (mem_iUnion₂.mpr ⟨b, h, hy, ht⟩)

end TopologyByExample.LadderHeights
