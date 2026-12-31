/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.CantorCopies
public import Mathlib.Algebra.Order.Field.Rat
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Rat.Encodable
import Mathlib.Topology.Compactness.Lindelof

/-!
# Rational intervals over Cantor space

A basic neighbourhood controls the right endpoint on nearby fibres,
but controls the left endpoint only on its own fibre. Sections of
constant right endpoint are continuous, regardless of the left endpoint.
They give compact neighbourhoods and a compact section with no compact
enlargement of countable character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CantorIntervals

/-- The Cantor base. -/
abbrev C := ℕ → Bool

/-- An interval with rational endpoints in the fibre over a Cantor point. -/
structure Space where
  /-- The point of Cantor space indexing this fibre. -/
  point : C
  /-- The lower endpoint. -/
  left : ℚ
  /-- The upper endpoint. -/
  right : ℚ
  /-- The interval is nonempty. -/
  lt : left < right

/-- Only the central fibre has a restriction on the left endpoint. -/
def block (x : C) (r t : ℚ) (U : Set C) : Set Space :=
  {z | z.point ∈ U ∧ z.right < t ∧ (z.point = x → z.left ≤ r)}

instance : TopologicalSpace Space where
  IsOpen W := ∀ z ∈ W, ∃ (U : Set C) (t : ℚ), IsOpen U ∧ z.point ∈ U ∧
    z.right < t ∧ block z.point z.left t U ⊆ W
  isOpen_univ z _ :=
    ⟨univ, z.right + 1, isOpen_univ, trivial, lt_add_one _, subset_univ _⟩
  isOpen_inter _ _ ha hb z hz := by
    obtain ⟨U, t, hu, hx, ht, hs⟩ := ha z hz.1
    obtain ⟨V, u, hv, hy, hu', hs'⟩ := hb z hz.2
    refine ⟨U ∩ V, min t u, hu.inter hv, ⟨hx, hy⟩, lt_min ht hu', ?_⟩
    rintro y ⟨⟨h₁, h₂⟩, h₃, h₄⟩
    exact ⟨hs ⟨h₁, lt_of_lt_of_le h₃ (min_le_left _ _), h₄⟩,
      hs' ⟨h₂, lt_of_lt_of_le h₃ (min_le_right _ _), h₄⟩⟩
  isOpen_sUnion _ h z hz := by
    obtain ⟨V, hv, hV⟩ := mem_sUnion.mp hz
    obtain ⟨U, t, hu, hx, ht, hs⟩ := h V hv z hV
    exact ⟨U, t, hu, hx, ht, hs.trans (subset_sUnion_of_mem hv)⟩

theorem isOpen_block (x : C) (r t : ℚ) {U : Set C} (hu : IsOpen U) :
    IsOpen (block x r t U) := by
  rintro z ⟨hz, ht, h⟩
  by_cases he : z.point = x
  · refine ⟨U, t, hu, hz, ht, ?_⟩
    rintro w ⟨hw, hw', hle⟩
    exact ⟨hw, hw', fun e ↦ (hle (e.trans he.symm)).trans (h he)⟩
  refine ⟨U \ {x}, t, hu.sdiff isClosed_singleton, ⟨hz, he⟩, ht, ?_⟩
  rintro w ⟨⟨hw, hn⟩, hw', -⟩
  exact ⟨hw, hw', fun e ↦ (hn e).elim⟩

theorem mem_block {z : Space} {U : Set C} {t : ℚ} (hx : z.point ∈ U) (ht : z.right < t) :
    z ∈ block z.point z.left t U :=
  ⟨hx, ht, fun _ ↦ le_rfl⟩

instance : FirstCountableTopology Space where
  nhds_generated_countable z := by
    obtain ⟨U, ho, hb⟩ := (nhds_basis_opens z.point).exists_antitone_subbasis
    suffices (𝓝 z).HasBasis (fun p : ℕ × ℚ ↦ z.right < p.2)
        (fun p ↦ block z.point z.left p.2 (U p.1)) from this.isCountablyGenerated
    refine (nhds_basis_opens z).to_hasBasis' ?_ ?_
    · rintro W ⟨hz, hw⟩
      obtain ⟨V, t, hv, hx, ht, hs⟩ := hw z hz
      obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp (hv.mem_nhds hx)
      exact ⟨(n, t), ht, fun y hy ↦ hs ⟨hn hy.1, hy.2⟩⟩
    exact fun p hp ↦ (isOpen_block _ _ _ (ho p.1).2).mem_nhds (mem_block (ho p.1).1 hp)

/-- The interval from zero to one in each fibre. -/
def core (x : C) : Space := ⟨x, 0, 1, zero_lt_one⟩

instance : Nontrivial Space :=
  ⟨core (fun _ ↦ true), core (fun _ ↦ false), fun h ↦
    (by decide : true ≠ false) (congrFun (congrArg Space.point h) 0)⟩

/-- A section with constant right endpoint is continuous. -/
theorem continuous_section {f : C → Space} (hp : ∀ x, (f x).point = x) {w : ℚ}
    (hw : ∀ x, (f x).right = w) : Continuous f := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_forall_mem_open.mpr ?_
  intro x hx
  obtain ⟨U, t, hu, hm, ht, hs⟩ := hW (f x) hx
  rw [hp] at hm hs
  rw [hw] at ht
  refine ⟨U, ?_, hu, hm⟩
  intro y hy
  apply hs
  refine ⟨(hp y).symm ▸ hy, (hw y).symm ▸ ht, fun h ↦ ?_⟩
  rw [(hp y).symm.trans h]

theorem compact_core : IsCompact (range core) :=
  isCompact_range (continuous_section (fun _ ↦ rfl) (w := 1) (fun _ ↦ rfl))

theorem continuous_point : Continuous Space.point := by
  refine continuous_def.mpr fun V hv z hz ↦ ?_
  exact ⟨V, z.right + 1, hv, hz, lt_add_one _, fun _ h ↦ h.1⟩

/-- The compact section is a copy of Cantor space. -/
theorem containsCantorSet : ContainsCantorSet Space := by
  have hc : Continuous core :=
    continuous_section (fun _ ↦ rfl) (w := 1) (fun _ ↦ rfl)
  exact ⟨core, IsEmbedding.of_comp hc continuous_point IsEmbedding.id⟩

instance : SeparableSpace Space where
  exists_countable_dense := by
    obtain ⟨D, hd, hd'⟩ := exists_countable_dense C
    let f (p : C × ℚ) : Space := ⟨p.1, p.2 - 1, p.2, sub_one_lt _⟩
    refine ⟨f '' (D ×ˢ univ), (hd.prod (countable_univ : (univ : Set ℚ).Countable)).image _,
      dense_iff_inter_open.mpr ?_⟩
    rintro W hw ⟨z, hz⟩
    obtain ⟨V, t, hv, hm, ht, hs⟩ := hw z hz
    obtain ⟨x, hx, hx'⟩ := hd'.inter_open_nonempty V hv ⟨_, hm⟩
    exact ⟨f (x, z.left), hs ⟨hx, z.lt.trans ht, fun _ ↦ (sub_one_lt _).le⟩,
      (x, z.left), ⟨hx', trivial⟩, rfl⟩

/-- Every open set containing an interval also contains the intervals
in the same fibre with both endpoints no greater. -/
theorem mem_of_le {U : Set Space} (hu : IsOpen U) {y z : Space} (hz : z ∈ U)
    (hp : y.point = z.point) (hl : y.left ≤ z.left) (hr : y.right ≤ z.right) : y ∈ U := by
  obtain ⟨V, t, -, hx, ht, hs⟩ := hu z hz
  exact hs ⟨hp.symm ▸ hx, lt_of_le_of_lt hr ht, fun _ ↦ hl⟩

/-- The fibrewise downwards closure of a compact set is compact. -/
theorem compact_down {K : Set Space} (hk : IsCompact K) :
    IsCompact {y : Space | ∃ z ∈ K,
      y.point = z.point ∧ y.left ≤ z.left ∧ y.right ≤ z.right} := by
  apply isCompact_of_finite_subcover
  intro ι U ho hs
  obtain ⟨s, h⟩ := hk.elim_finite_subcover U ho
    (fun z hz ↦ hs ⟨z, hz, rfl, le_rfl, le_rfl⟩)
  refine ⟨s, ?_⟩
  rintro y ⟨z, hz, hp, hl, hr⟩
  exact mem_of_le (isOpen_biUnion fun i _ ↦ ho i) (h hz) hp hl hr

instance : LocallyCompactSpace Space where
  local_compact_nhds z S hS := by
    classical
    obtain ⟨W, hWS, hW, hz⟩ := mem_nhds_iff.mp hS
    obtain ⟨U, t, hu, hx, ht, hs⟩ := hW z hz
    obtain ⟨L, hL, hxl, hlu⟩ := exists_compact_subset hu hx
    obtain ⟨w, hw, hwt⟩ := exists_between ht
    obtain ⟨v, hv, hvw⟩ := exists_between hw
    let f (x : C) : Space :=
      ⟨x, if x = z.point then z.left else v, w, by
        split
        · exact z.lt.trans hw
        exact hvw⟩
    have hf : Continuous f :=
      continuous_section (fun _ ↦ rfl) (w := w) (fun _ ↦ rfl)
    refine ⟨_, ?_, ?_, compact_down (hL.image hf)⟩
    · refine mem_of_superset ((isOpen_block _ _ _ isOpen_interior).mem_nhds
        (mem_block hxl hv)) ?_
      rintro y ⟨hy, hyt, hym⟩
      refine ⟨f y.point, ⟨y.point, interior_subset hy, rfl⟩, rfl, ?_, (hyt.trans hvw).le⟩
      change y.left ≤ if y.point = z.point then z.left else v
      split
      · exact hym ‹_›
      exact (y.lt.trans hyt).le
    rintro y ⟨_, ⟨x, hx', rfl⟩, hp, hl, hr⟩
    change y.point = x at hp
    apply hWS
    apply hs
    refine ⟨hp.symm ▸ hlu hx', lt_of_le_of_lt hr hwt, fun h ↦ ?_⟩
    simpa only [f, ite_eq_left (hp.symm.trans h)] using hl

/-- Cut the left endpoints only over x. -/
def cut (x : C) (r : ℚ) : Set Space :=
  {z | z.point = x → z.left ≤ r}

theorem isOpen_cut (x : C) (r : ℚ) : IsOpen (cut x r) := by
  intro z hz
  by_cases he : z.point = x
  · refine ⟨univ, z.right + 1, isOpen_univ, trivial, lt_add_one _, ?_⟩
    exact fun y hy h ↦ (hy.2.2 (h.trans he.symm)).trans (hz he)
  exact ⟨{x}ᶜ, z.right + 1, isOpen_compl_singleton, he, lt_add_one _,
    fun y hy h ↦ (hy.1 h).elim⟩

/-- Specialization compares endpoints within one fibre. -/
theorem specializes_iff {a b : Space} :
    a ⤳ b ↔ a.point = b.point ∧ a.left ≤ b.left ∧ a.right ≤ b.right := by
  constructor
  · intro h
    have he := (h.map continuous_point).eq
    refine ⟨he, h.mem_open (isOpen_cut b.point b.left) (fun _ ↦ le_rfl) he, le_of_not_gt ?_⟩
    intro hlt
    have hm := h.mem_open (isOpen_block b.point b.left a.right isOpen_univ)
      (mem_block (mem_univ _) hlt)
    exact (lt_irrefl _) hm.2.1
  rintro ⟨hp, hl, hr⟩
  exact specializes_iff_forall_open.mpr fun _ hu hz ↦ mem_of_le hu hz hp hl hr

instance : T0Space Space := by
  refine (t0Space_iff_inseparable _).mpr fun a b h ↦ ?_
  obtain ⟨hp, hl, hr⟩ := specializes_iff.mp h.specializes
  obtain ⟨-, hl', hr'⟩ := specializes_iff.mp h.specializes'
  cases a
  cases b
  simp only [Space.mk.injEq]
  exact ⟨hp, le_antisymm hl hl', le_antisymm hr hr'⟩

/-- Compactness forces a maximum left endpoint on each fibre meeting the section in K. -/
theorem exists_maximal {K : Set Space} (hk : IsCompact K) (x : C) (hx : core x ∈ K) :
    ∃ z ∈ K, z.point = x ∧ K ⊆ cut x z.left := by
  let A := {z ∈ K | z.point = x}
  have : Nonempty A := ⟨core x, hx, rfl⟩
  obtain ⟨a, ha⟩ := hk.elim_directed_cover (fun a : A ↦ cut x a.val.left)
    (fun _ ↦ isOpen_cut _ _) (by
      intro z hz
      by_cases hp : z.point = x
      · exact mem_iUnion.mpr ⟨⟨z, hz, hp⟩, fun _ ↦ le_rfl⟩
      exact mem_iUnion.mpr ⟨⟨core x, hx, rfl⟩, fun h ↦ (hp h).elim⟩) (by
      intro a b
      rcases le_total a.val.left b.val.left with h | h
      · exact ⟨b, fun _ hz he ↦ (hz he).trans h, Subset.rfl⟩
      exact ⟨a, Subset.rfl, fun _ hz he ↦ (hz he).trans h⟩)
  exact ⟨a.val, a.property.1, a.property.2, ha⟩

/-- A single open set can impose a sharp left cut at a given height
only over a discrete set of base points. -/
theorem discrete_cuts {W : Set Space} (ho : IsOpen W) (r : ℚ) :
    IsDiscrete {x : C | W ⊆ cut x r ∧ ∃ z ∈ W, z.point = x ∧ z.left = r} := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨h, z, hz, rfl, he⟩
  obtain ⟨U, t, hu, hx, ht, hs⟩ := ho z hz
  refine ⟨U, hu, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨hx, h, z, hz, rfl, he⟩)⟩
  rintro y ⟨hy, hw, -⟩
  by_contra hn
  obtain ⟨p, hp, hp'⟩ := exists_between z.lt
  let b : Space := ⟨y, p, z.right, hp'⟩
  have hb : b ∈ W := hs ⟨hy, ht, fun e ↦ (hn e).elim⟩
  exact hp.not_ge (he.symm ▸ (hw hb rfl : p ≤ r))

/-- No compact enlargement of the constant section has countable character. -/
theorem not_countableType : ¬ CountableTypeSpace Space := by
  intro h
  obtain ⟨K, hs, hk, hb⟩ := h _ compact_core
  obtain ⟨W, ho, hw⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  let D (n : ℕ) (r : ℚ) :=
    {x : C | W n ⊆ cut x r ∧ ∃ z ∈ W n, z.point = x ∧ z.left = r}
  have hd (n : ℕ) (r : ℚ) : (D n r).Countable :=
    (HereditarilyLindelofSpace.isLindelof _).countable_of_isDiscrete
      (discrete_cuts (ho n).1 r)
  have hs' : (univ : Set C) ⊆ ⋃ n, ⋃ r, D n r := by
    intro x _
    obtain ⟨z, hz, hx, he⟩ := exists_maximal hk x (hs (mem_range_self x))
    obtain ⟨n, -, hn⟩ := hw.toHasBasis.mem_iff.mp ((isOpen_cut _ _).mem_nhdsSet.mpr he)
    exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨z.left, hn, z, (ho n).2 hz, hx, rfl⟩⟩
  have hc := (countable_iUnion fun n ↦ countable_iUnion (hd n)).mono hs'
  obtain ⟨f, hf⟩ := hc.exists_eq_range univ_nonempty
  obtain ⟨i, he⟩ := (show (fun n ↦ !(f n n)) ∈ range f from hf ▸ mem_univ _)
  have := congrFun he i
  simp at this

end TopologyByExample.CantorIntervals
