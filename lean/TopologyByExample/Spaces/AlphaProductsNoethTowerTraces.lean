/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaProductsNoethTowerStages
public import TopologyByExample.Theorems.AlphaCrossedRows

/-!
# Coding shells by a labelled almost disjoint family

At each stage code the shells by the reserved integer matrix. The
unreserved members of the family give almost disjoint traces. Enlarge
each trace by the ordinal anchor, a named point and the possible node
bearing the stage's Cantor coordinates. An infinite collection of
infinite traces gives positivity at a single stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.NoethTower

open MADSlicing Crossed.Labels

/-- Each unreserved member is available at every stage. -/
def Test := {a : Set ℕ // a ∈ labelledFamily.family ∧ a ∉ range block}

/-- Number all the nodes up to and including the given row injectively. -/
def number (a : OmegaOne) : Node → ℕ :=
  (countable_iff_exists_injOn.mp (segment_countable a)).choose

theorem number_inj (a : OmegaOne) : InjOn (number a) (segment a) :=
  (countable_iff_exists_injOn.mp (segment_countable a)).choose_spec

/-- Place each node on its assigned matrix row. -/
def entry (p : Stage) (x : Node) : ℕ := code (shell p x, number p.1 x)

theorem entry_inj (p : Stage) : InjOn (entry p) (segment p.1) :=
  fun _ hx _ hy h ↦ number_inj _ hx hy (Prod.mk.inj (code_inj h)).2

/-- The trace of a member on the initial segment. -/
def trace (p : Stage) (a : Set ℕ) : Set Node :=
  {x ∈ segment p.1 | entry p x ∈ a}

/-- The trace of an unreserved member converges to the stage in the graph. -/
theorem trace_limit (p : Stage) (a : Test) (U : Set Stage) (hu : U ∈ 𝓝 p) :
    (trace p a.val \ site ⁻¹' U).Finite := by
  obtain ⟨n, hn⟩ := (basis p).mem_iff.mp hu
  have hf := (finite_Iic n).biUnion (t := fun j ↦ a.val ∩ block j) fun j _ ↦
    labelledFamily.maximal.finite_inter a.property.1 (block_mem j)
      (fun he ↦ a.property.2 ⟨j, he.symm⟩)
  refine Finite.of_finite_image (f := entry p) (hf.subset ?_)
    ((entry_inj p).mono fun _ hx ↦ hx.1.1)
  rintro _ ⟨x, hx, rfl⟩
  exact mem_iUnion₂.mpr ⟨shell p x, shell_le (p := p) (x := x) (n := n)
    (fun h ↦ hx.2 (hn h)), hx.1.2, code_mem (shell p x, number p.1 x)⟩

/-- Infinitely many infinite traces at one stage. -/
def PositiveAt (p : Stage) (S : Set Node) : Prop :=
  {a ∈ labelledFamily.family | (S ∩ trace p a).Infinite}.Infinite

theorem positive_of_rich {T : Set Stage} {S : Set Node} {p : Stage}
    (ht : Thick id T p) (hs : ∀ q ∈ T, Thick site S q) : PositiveAt p S := by
  apply ((rich_layers ht hs).image block_inj.injOn).mono
  rintro _ ⟨n, hn, rfl⟩
  refine ⟨block_mem n, (show (S ∩ layer p n).Infinite from hn).mono ?_⟩
  rintro x ⟨hx, hs', h⟩
  change shell p x = n at h
  exact ⟨hx, hs', h ▸ code_mem (shell p x, number p.1 x)⟩

private theorem image_trace (p : Stage) (S : Set Node) (a : Set ℕ) :
    (a ∩ entry p '' (S ∩ segment p.1)).Infinite ↔ (S ∩ trace p a).Infinite := by
  have he : a ∩ entry p '' (S ∩ segment p.1) = entry p '' (S ∩ trace p a) := by
    ext y
    constructor
    · rintro ⟨ha, x, ⟨hx, hs⟩, rfl⟩
      exact ⟨x, ⟨hx, hs, ha⟩, rfl⟩
    rintro ⟨x, ⟨hx, hs, ha⟩, rfl⟩
    exact ⟨ha, x, ⟨hx, hs⟩, rfl⟩
  rw [he]
  exact ⟨Infinite.of_image _, fun h ↦ h.image ((entry_inj p).mono fun _ hx ↦ hx.2.1)⟩

/-- At any positive stage we can impose any label other than 2. -/
theorem captures {p : Stage} {S : Set Node} (h : PositiveAt p S) (m : ℕ) (hm : m ≠ 2) :
    {a : Test | labelledFamily.label a.val = m ∧ (S ∩ trace p a.val).Infinite}.Infinite := by
  let U := entry p '' (S ∩ segment p.1)
  have hp : Positive labelledFamily.family U := by
    apply h.mono
    exact fun a ha ↦ ⟨ha.1, (image_trace p S a).mpr ha.2⟩
  apply Infinite.of_image (fun a : Test ↦ a.val)
  apply (labelledFamily.captures m U (subset_univ _) hp).mono
  rintro a ⟨⟨ha, he⟩, hi⟩
  have hn : a ∉ range block := by
    rintro ⟨n, rfl⟩
    exact hm (he.symm.trans (blocks n).property.2)
  exact ⟨⟨a, ha, hn⟩, ⟨he, (image_trace p S a).mp hi⟩, rfl⟩

open MADSlicing Crossed.Labels

/-- An infinite trace supplies a graph accumulation point. -/
theorem thick_trace {S : Set Node} {p : Stage} {a : Test}
    (h : (S ∩ trace p a.val).Infinite) : Thick site S p := by
  intro U hu
  refine (h.sdiff (trace_limit p a U hu)).mono ?_
  intro x hx
  exact ⟨hx.1.1, by_contra fun hn ↦ hx.2 ⟨hx.1.2, hn⟩⟩

/-- Every infinite set meets some unreserved trace infinitely. -/
theorem meets_trace {S : Set Node} (h : S.Infinite) :
    ∃ (p : Stage) (a : Test), (S ∩ trace p a.val).Infinite := by
  obtain ⟨p, hp⟩ := thick_exists site h
  have pick (n : ℕ) : ∃ x ∈ S ∩ segment p.1, n < shell p x := by
    obtain ⟨x, ⟨hx, hu, hs⟩, he⟩ :=
      (hp _ (inter_mem ((basis p).mem n) (segment_nhds p))).exists_notMem_finite
        ((finite_singleton p).preimage site_inj.injOn)
    exact ⟨x, ⟨hx, hs⟩, shell_gt (show site x ≠ p from he) hu⟩
  choose u hu hn using pick
  have hi : (range u).Infinite := by
    intro hf
    obtain ⟨m, hm⟩ := (hf.image (shell p)).bddAbove
    exact (hn m).not_ge (hm (mem_image_of_mem _ (mem_range_self m)))
  have hi' : (entry p '' range u).Infinite :=
    hi.image ((entry_inj p).mono (range_subset_iff.mpr fun n ↦ (hu n).2))
  obtain ⟨a, ha, ha'⟩ := labelledFamily.maximal.meets_infinite _ hi'
  have hres : a ∉ range block := by
    rintro ⟨m, rfl⟩
    refine ha' (((finite_Iio m).image (entry p ∘ u)).subset ?_)
    rintro _ ⟨hm, x, ⟨n, rfl⟩, rfl⟩
    exact ⟨n, (hn n).trans_le (first_le (z := (shell p (u n), number p.1 (u n))) hm), rfl⟩
  refine ⟨p, ⟨a, ha, hres⟩, Infinite.of_image (entry p) (ha'.mono ?_)⟩
  rintro _ ⟨hm, x, ⟨n, rfl⟩, rfl⟩
  exact ⟨u n, ⟨(hu n).1, (hu n).2, hm⟩, rfl⟩

/-- Each unreserved member has an index at every stage. -/
abbrev Key := Stage × Test

/-- The unaugmented part of a block. -/
def part (i : Key) := trace i.1 i.2.val

/-- The label of the chosen member of the family. -/
def colour (i : Key) := labelledFamily.label i.2.val

/-- The finite set of added points. -/
def added (i : Key) : Set Node :=
  insert (anchor i.1.1) (insert (named i.1 (colour i)) (paint ⁻¹' {i.1.2}))

/-- A block, still on the set of nodes. -/
def body (i : Key) := part i ∪ added i

theorem added_finite (i : Key) : (added i).Finite :=
  (((finite_singleton i.1.2).preimage paint_inj.injOn).insert _).insert _

theorem body_allowed (i : Key) : body i ⊆ allowed i.1 := by
  rintro x (hx | rfl | rfl | hx)
  · exact allowed_of_le hx.1
  · exact allowed_of_le (le_refl _)
  · exact named_mem _ _
  exact .inr hx

theorem mem_body {i : Key} {x : Node} {b : Bool} (hx : x ∈ allowed i.1)
    (h : colour i = name i.1 x b) : x ∈ body i :=
  .inr (.inr (.inl (by rw [h, named_name hx])))

theorem infinite_part {i : Key} {S : Set Node} (h : (S ∩ body i).Infinite) :
    (S ∩ part i).Infinite := by
  refine (h.sdiff (added_finite i)).mono ?_
  intro x hx
  exact ⟨hx.1.1, Or.resolve_right hx.1.2 hx.2⟩

private theorem part_ad {i j : Key} (hne : i ≠ j) : (part i ∩ part j).Finite := by
  obtain ⟨p, a⟩ := i
  obtain ⟨q, b⟩ := j
  by_cases he : p = q
  · subst q
    have hne' : a.val ≠ b.val := fun h ↦ hne (by rw [Subtype.ext h])
    have hf := labelledFamily.maximal.finite_inter a.property.1 b.property.1 hne'
    refine Finite.of_finite_image (f := entry p) (hf.subset ?_)
      ((entry_inj p).mono fun _ hx ↦ hx.1.1)
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx.1.2, hx.2.2⟩
  obtain ⟨U, V, hu, hv, hpu, hqv, hd⟩ := t2_separation he
  refine ((trace_limit p a U (hu.mem_nhds hpu)).union
    (trace_limit q b V (hv.mem_nhds hqv))).subset ?_
  intro x hx
  by_cases hm : site x ∈ U
  · exact .inr ⟨hx.2, disjoint_left.mp hd hm⟩
  exact .inl ⟨hx.1, hm⟩

theorem body_ad {i j : Key} (hne : i ≠ j) : (body i ∩ body j).Finite := by
  refine ((part_ad hne).union ((added_finite i).union (added_finite j))).subset ?_
  rintro x ⟨(hi | hi), (hj | hj)⟩
  · exact .inl ⟨hi, hj⟩
  · exact .inr (.inr hj)
  · exact .inr (.inl hi)
  exact .inr (.inl hi)

/-- Every graph neighbourhood of the stage misses only finitely many
of the nodes of its block. -/
theorem body_limit (i : Key) (U : Set Stage) (hu : U ∈ 𝓝 i.1) :
    (body i \ site ⁻¹' U).Finite := by
  refine ((trace_limit i.1 i.2 U hu).union (added_finite i)).subset ?_
  rintro x ⟨(hx | hx), hn⟩
  · exact .inl ⟨hx, hn⟩
  exact .inr hx

/-- Infinite support gives positivity at a stage. -/
theorem concentrate {S : Set Node} {L : Set Key}
    (hi : L.Infinite) (ht : ∀ i ∈ L, (S ∩ body i).Infinite) :
    ∃ p, PositiveAt p S ∧ ∀ x, (∀ i ∈ L, x ∈ body i) → x ∈ allowed p := by
  by_cases h : ∃ p : Stage, {a : Test | (p, a) ∈ L}.Infinite
  · obtain ⟨p, hp⟩ := h
    obtain ⟨b, hb⟩ := hp.nonempty
    refine ⟨p, ?_, fun x hx ↦ body_allowed (p, b) (hx (p, b) hb)⟩
    apply (hp.image (f := fun a : Test ↦ a.val) Subtype.val_injective.injOn).mono
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨a.property.1, infinite_part (ht (p, a) ha)⟩
  have hf (p : Stage) : {a : Test | (p, a) ∈ L}.Finite :=
    not_infinite.mp fun hh ↦ h ⟨p, hh⟩
  have hi' : (Prod.fst '' L).Infinite := by
    intro fin
    refine hi ((fin.biUnion fun p _ ↦ (hf p).image (Prod.mk p)).subset ?_)
    rintro ⟨p, a⟩ ha
    exact mem_iUnion₂.mpr ⟨p, ⟨(p, a), ha, rfl⟩, a, ha, rfl⟩
  obtain ⟨p, hp⟩ := thick_exists id hi'
  refine ⟨p, positive_of_rich hp ?_, fun x hx ↦ allowed_limit hp ?_⟩
  · rintro _ ⟨i, hi, rfl⟩
    exact thick_trace (a := i.2) (infinite_part (ht i hi))
  rintro _ ⟨i, hi, rfl⟩
  exact body_allowed i (hx i hi)

/-- A positive stage supplies a block through any permitted node,
with the requested one of its two names. -/
theorem named_hit {p : Stage} {S : Set Node} {x : Node}
    (hs : PositiveAt p S) (hx : x ∈ allowed p) (b : Bool) :
    ∃ i : Key, colour i = name i.1 x b ∧ x ∈ body i ∧ (S ∩ body i).Infinite := by
  obtain ⟨a, he, hi⟩ := (captures hs _ (name_ne p x b)).nonempty
  exact ⟨(p, a), he, mem_body hx (b := b) he, hi.mono (inter_subset_inter
    Subset.rfl (subset_union_left (t := added (p, a))))⟩

/-- Any full row supplies positivity at a stage of its own rank. -/
theorem positive_row {S : Set Node} {a : OmegaOne} (ha : row a ⊆ S) :
    ∃ p : Stage, p.1 = a ∧ PositiveAt p S := by
  let f := site ∘ (Prod.mk a : Finset ℕ → Node)
  have hi : Injective f := site_inj.comp (Prod.mk_right_injective a)
  obtain ⟨p, hp⟩ := thick_exists id (infinite_range_of_injective hi)
  refine ⟨p, ?_, positive_of_rich hp ?_⟩
  · by_contra hn
    have hu : Prod.fst ⁻¹' ({a} : Set OmegaOne)ᶜ ∈ 𝓝 p :=
      (isClosed_singleton.isOpen_compl.preimage continuous_fst).mem_nhds hn
    obtain ⟨_, ⟨t, rfl⟩, ht⟩ := (hp _ hu).nonempty
    exact ht rfl
  rintro _ ⟨t, rfl⟩
  exact thick_row ha t

end TopologyByExample.Alpha.NoethTower
