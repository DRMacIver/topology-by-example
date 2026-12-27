/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Attach
public import TopologyByExample.OpenProblems.Resolved.Splits
public import Mathlib.Topology.UnitInterval
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.TrLDim
import Mathlib.Tactic

/-!
# An arc approximated by graphs with two parallel arcs and a bridge

Let `t j` be points of the unit interval `I`. The block consists of a copy of `I` and of the graphs
`{0} × I ∪ {1} × I ∪ I × {t j}`, which converge to `I`. For sequences `a j < d < b j`
converging to `d` we map the block to `I` such that the copy of `I` is mapped to `d`, the arcs of
the `j`-th graph to `a j` and to `b j`, and the bridge to the interval between these points. We
show that partitions of the unit interval extend to certain subsets of the block.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Grid

open Attach ClosedUnions

/-- The graph with two parallel arcs and a bridge. -/
def Tee (t : I) : Set (I × I) := {p | p.1 = 0 ∨ p.1 = 1 ∨ p.2 = t}

theorem isClosed_tee (t : I) : IsClosed (Tee t) :=
  (isClosed_eq continuous_fst continuous_const).union
    ((isClosed_eq continuous_fst continuous_const).union (isClosed_eq continuous_snd
      continuous_const))

instance (t : I) : CompactSpace (Tee t) := isCompact_iff_compactSpace.1 (isClosed_tee t).isCompact

/-- The projection of the graphs to the interval. -/
def side (t : ℕ → I) (j : ℕ) (p : Tee (t j)) : I := p.val.2

theorem continuous_side (t : ℕ → I) (j : ℕ) : Continuous (side t j) :=
  continuous_subtypeVal.snd

/-- The block. -/
abbrev Blk (t : ℕ → I) : Type := Space (side t)

instance (t : ℕ → I) : CompactSpace (Blk t) := Attach.compactSpace (continuous_side t)

/-- Continuity of maps defined on a space with attached blocks. -/
theorem continuous_of {B Z ι : Type} {P : ι → Type} [TopologicalSpace B] [T2Space B]
    [TopologicalSpace Z] [∀ i, TopologicalSpace (P i)]
    [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)] {g : ∀ i, P i → B}
    (hg : ∀ i, Continuous (g i))
    {f : Space g → Z} (h : ∀ i, Continuous fun p ↦ f (block g i p))
    (h0 : ∀ (b : B) (U : Set Z), IsOpen U → f (base g b) ∈ U → ∃ (O : Set B) (E : Finset ι),
      IsOpen O ∧ b ∈ O ∧ (∀ c ∈ O, f (base g c) ∈ U) ∧ ∀ i ∉ E, ∀ p, g i p ∈ O →
        f (block g i p) ∈ U) : Continuous f :=
  continuous_def.2 fun U hU ↦ (isOpen_iff hg).2 ⟨fun i ↦ hU.preimage (h i), fun b hb ↦ h0 b U hU hb⟩

/-- A point between two points of the interval. -/
def mix (a b x : I) : I := ⟨a + (b - a) * x, by
  have ha := a.property
  have hb := b.property
  have hx := x.property
  constructor
  · nlinarith [mul_nonneg ha.1 (sub_nonneg.2 hx.2), mul_nonneg hb.1 hx.1]
  · nlinarith [mul_nonneg (sub_nonneg.2 ha.2) (sub_nonneg.2 hx.2),
      mul_nonneg (sub_nonneg.2 hb.2) hx.1]⟩

theorem mix_zero (a b : I) : mix a b 0 = a := Subtype.ext (by simp [mix])

theorem mix_one (a b : I) : mix a b 1 = b := Subtype.ext (by simp [mix])

theorem continuous_mix (a b : I) : Continuous (mix a b) := by
  unfold mix
  fun_prop

theorem mix_injective {a b : I} (h : a < b) : Function.Injective (mix a b) := by
  intro x y hxy
  have h1 : (a : ℝ) + (b - a) * x = a + (b - a) * y := congrArg Subtype.val hxy
  have h2 : (0 : ℝ) < b - a := sub_pos.2 h
  exact Subtype.ext (mul_left_cancel₀ h2.ne' (add_left_cancel h1))

theorem mix_mem {a b : I} (h : a ≤ b) (x : I) : mix a b x ∈ Icc a b := by
  have h2 : (0 : ℝ) ≤ b - a := sub_nonneg.2 h
  have hx := x.property
  constructor
  · change (a : ℝ) ≤ a + (b - a) * x
    nlinarith [mul_nonneg h2 hx.1]
  · change (a : ℝ) + (b - a) * x ≤ b
    nlinarith [mul_nonneg h2 (sub_nonneg.2 hx.2)]

/-- A point of the interval and two sequences converging to it from both sides. -/
structure Data where
  /-- The limit. -/
  d : I
  /-- The sequence from below. -/
  a : ℕ → I
  /-- The sequence from above. -/
  b : ℕ → I
  a_lt : ∀ j, a j < d
  lt_b : ∀ j, d < b j
  tendsto_a : Filter.Tendsto a Filter.atTop (𝓝 d)
  tendsto_b : Filter.Tendsto b Filter.atTop (𝓝 d)

variable {t : ℕ → I}

open Classical in
/-- The map of the block to the interval. -/
noncomputable def lay (t : ℕ → I) (τ : Data) (x : Blk t) : I :=
  if h : ∃ j p, x = block (side t) j p then
    mix (τ.a h.choose) (τ.b h.choose) h.choose_spec.choose.val.1 else τ.d

theorem lay_base (τ : Data) (s : I) : lay t τ (base _ s) = τ.d :=
  dite_eq_right (fun ⟨_, _, h⟩ ↦ block_ne_base _ _ _ _ h.symm)

theorem lay_block (τ : Data) (j : ℕ) (p : Tee (t j)) :
    lay t τ (block _ j p) = mix (τ.a j) (τ.b j) p.val.1 := by
  have h : ∃ j' p', block (side t) j p = block (side t) j' p' := ⟨j, p, rfl⟩
  have h1 := h.choose_spec.choose_spec
  rw [lay, dite_eq_left h]
  generalize h.choose_spec.choose = p' at h1 ⊢
  generalize h.choose = j' at p' h1 ⊢
  obtain rfl := block_index _ h1
  rw [block_injective _ _ h1]

theorem continuous_lay (τ : Data) : Continuous (lay t τ) := by
  refine continuous_of (continuous_side t) (fun j ↦ ?_) fun s U hU hs ↦ ?_
  · simp only [lay_block]
    exact (continuous_mix _ _).comp (by fun_prop)
  · rw [lay_base] at hs
    obtain ⟨V, hV, hVc, hVU⟩ : ∃ V ∈ 𝓝 τ.d, OrdConnected V ∧ V ⊆ U := by
      obtain ⟨l, u, h1, h2, h3⟩ := exists_Icc_mem_subset_of_mem_nhds (hU.mem_nhds hs)
      exact ⟨_, h2, ordConnected_Icc, h3⟩
    obtain ⟨n, hn⟩ := Filter.eventually_atTop.1
      ((τ.tendsto_a.eventually_mem hV).and (τ.tendsto_b.eventually_mem hV))
    refine ⟨univ, Finset.range n, isOpen_univ, mem_univ _, fun c _ ↦ by rwa [lay_base], ?_⟩
    intro j hj p _
    rw [lay_block]
    have h1 := hn j (by simpa using hj)
    exact hVU (hVc.out h1.1 h1.2 (mix_mem ((τ.a_lt j).trans (τ.lt_b j)).le _))

/-- The points to be identified with points of the interval. -/
def ends (t : ℕ → I) : Set (Blk t) :=
  {x | proj (side t) x = 0 ∧ ∀ j p, x = block (side t) j p → p.val.1 = 0 ∨ p.val.1 = 1}

theorem isClosed_ends : IsClosed (ends t) := by
  rw [← isOpen_compl_iff, isOpen_iff (continuous_side t)]
  refine ⟨fun j ↦ ?_, fun s hs ↦ ?_⟩
  · have h : block (side t) j ⁻¹' (ends t)ᶜ =
        {p | p.val.2 = 0 ∧ (p.val.1 = 0 ∨ p.val.1 = 1)}ᶜ := by
      ext p
      refine not_congr ⟨fun h ↦ ⟨h.1, h.2 j p rfl⟩, fun h ↦ ⟨h.1, fun j' p' hp ↦ ?_⟩⟩
      obtain rfl := block_index _ hp
      rw [← block_injective _ _ hp]
      exact h.2
    rw [h]
    refine IsClosed.isOpen_compl (self := ?_)
    exact (isClosed_eq (by fun_prop) continuous_const).inter
      ((isClosed_eq (by fun_prop) continuous_const).union
        (isClosed_eq (by fun_prop) continuous_const))
  · have h0 : s ≠ 0 := by
      rintro rfl
      exact hs ⟨rfl, fun j p h ↦ (block_ne_base _ _ _ _ h.symm).elim⟩
    exact ⟨{0}ᶜ, ∅, isOpen_compl_singleton, h0, fun c hc h ↦ hc h.1, fun j _ p hp h ↦ hp h.1⟩

theorem countable_ends : (ends t).Countable := by
  have h1 : (⋃ j, block (side t) j ''
      {p | p.val ∈ ({(0, 0), (1, 0)} : Set (I × I))}).Countable := by
    refine countable_iUnion fun j ↦ (Set.Finite.image _ ?_).countable
    exact (toFinite _).preimage Subtype.val_injective.injOn
  refine (h1.insert (base (side t) 0)).mono ?_
  rintro x ⟨hx, hx'⟩
  rcases Attach.cases _ x with ⟨s, rfl⟩ | ⟨j, p, rfl⟩
  · exact .inl (congrArg _ hx)
  · refine .inr (mem_iUnion.2 ⟨j, p, ?_, rfl⟩)
    exact (hx' j p rfl).imp (fun h ↦ Prod.ext h hx) fun h ↦ Prod.ext h hx

theorem not_countable_of_preconnected {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {S T : Set X} (hS : S.Countable) (hT : IsPreconnected T) (hTS : T ⊆ S) : T.Subsingleton := by
  intro x hx y hy
  by_contra hxy
  obtain ⟨f, h0, h1, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := x))
    (isClosed_singleton (x := y)) (disjoint_singleton.2 hxy)
  have h2 := (hT.image f f.continuous.continuousOn).Icc_subset ⟨x, hx, h0 rfl⟩ ⟨y, hy, h1 rfl⟩
  have h3 : (Icc (0 : ℝ) 1).Countable := ((hS.mono hTS).image f).mono h2
  exact (Cardinal.Real.Icc_countable_iff.1 h3).not_gt one_pos

theorem cut_one_of_countable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {S : Set X} (hS : S.Countable) (hSc : IsClosed S) : Cut 1 S :=
  (Splits.cut_one_iff hSc).2 fun _ hT h ↦ not_countable_of_preconnected hS h hT

/-- Partitions of the interval extend to certain subsets of the block. -/
theorem exists_extension_aux (τ : Data) {R R' : Set I} (hR : IsClosed R) (hR' : IsClosed R')
    (hRR : R ∪ R' = univ) (hfin : (R ∩ R').Finite) {H : Set (Blk t)} (hH : IsClosed H) (c : ℕ → I)
    (hc : ∀ j p, block _ j p ∈ H → p.val.2 ≠ t j → lay t τ (block _ j p) = c j) (n : ℕ)
    (hn : ∀ j ≥ n, ∀ p, block _ j p ∈ H → lay t τ (block _ j p) ∈ R) (hd : τ.d ∈ R) :
    ∃ Q Q' : Set (Blk t), IsClosed Q ∧ IsClosed Q' ∧ Q ⊆ lay t τ ⁻¹' R ∧ Q' ⊆ lay t τ ⁻¹' R' ∧
      H ⊆ Q ∪ Q' ∧ ends t ∩ lay t τ ⁻¹' R ⊆ Q ∧ ends t ∩ lay t τ ⁻¹' R' ⊆ Q' ∧
        Cut 1 (H ∩ (Q ∩ Q')) := by
  classical
  have hl := continuous_lay (t := t) τ
  have hE := isClosed_ends (t := t)
  let br (j : ℕ) : Set (Blk t) := block (side t) j '' {p | p.val.2 = t j}
  have hbr (j) : IsClosed (br j) := (isClosedEmbedding_block (continuous_side t) j).isClosedMap _
    (isClosed_eq (by fun_prop) continuous_const)
  have hrg (j) := isClopen_range_block (continuous_side t) j
  let V : Set (Blk t) := ⋃ j ∈ (Finset.range n).filter (fun j ↦ c j ∉ R), range (block (side t) j)
  have hVo : IsOpen V := isOpen_biUnion fun j _ ↦ (hrg j).2
  let Q : Set (Blk t) := H ∩ lay t τ ⁻¹' R ∩ (Vᶜ ∪ ⋃ j ∈ Finset.range n, br j)
  let Q' : Set (Blk t) := lay t τ ⁻¹' R' ∩ ((⋃ j ∈ Finset.range n, br j) ∪
    ⋃ j ∈ (Finset.range n).filter (fun j ↦ c j ∉ R), range (block (side t) j))
  have hb : IsClosed (⋃ j ∈ Finset.range n, br j) := isClosed_biUnion_finset fun j _ ↦ hbr j
  have hQ : IsClosed Q := (hH.inter (hR.preimage hl)).inter (hVo.isClosed_compl.union hb)
  have hQ' : IsClosed Q' := (hR'.preimage hl).inter
    (hb.union (isClosed_biUnion_finset fun j _ ↦ (hrg j).1))
  have hER := hE.inter (hR.preimage hl)
  have hER' := hE.inter (hR'.preimage hl)
  refine ⟨Q ∪ ends t ∩ lay t τ ⁻¹' R, Q' ∪ ends t ∩ lay t τ ⁻¹' R', hQ.union hER, hQ'.union hER',
    union_subset (fun x hx ↦ hx.1.2) inter_subset_right,
    union_subset inter_subset_left inter_subset_right, fun x hx ↦ ?_, subset_union_right,
    subset_union_right, ?_⟩
  · rcases Attach.cases _ x with ⟨s, rfl⟩ | ⟨j, p, rfl⟩
    · refine .inl (.inl ⟨⟨hx, by rwa [mem_preimage, lay_base]⟩, .inl fun h ↦ ?_⟩)
      obtain ⟨j, -, p, hp⟩ := mem_iUnion₂.1 h
      exact block_ne_base _ _ _ _ hp
    · have hV {j'} (hj : block (side t) j p ∈ range (block (side t) j')) : j' = j := by
        obtain ⟨p', hp⟩ := hj
        exact block_index _ hp
      have hV' (h : j ∉ Finset.range n ∨ c j ∈ R) : block (side t) j p ∉ V := by
        intro h1
        obtain ⟨j', hj', hp⟩ := mem_iUnion₂.1 h1
        obtain rfl := hV hp
        rw [Finset.mem_filter] at hj'
        exact h.elim (fun h ↦ h hj'.1) hj'.2
      by_cases hj : j ∈ Finset.range n
      · by_cases hp : p.val.2 = t j
        · have h1 : block (side t) j p ∈ ⋃ j ∈ Finset.range n, br j :=
            mem_biUnion (Finset.mem_coe.2 hj) ⟨p, hp, rfl⟩
          rcases hRR.ge (mem_univ (lay t τ (block _ j p))) with h | h
          · exact .inl (.inl ⟨⟨hx, h⟩, .inr h1⟩)
          · exact .inr (.inl ⟨h, .inl h1⟩)
        · have h1 := hc j p hx hp
          by_cases h2 : c j ∈ R
          · exact .inl (.inl ⟨⟨hx, by rwa [mem_preimage, h1]⟩, .inl (hV' (.inr h2))⟩)
          · refine .inr (.inl ⟨?_, .inr (mem_biUnion (Finset.mem_coe.2
              (Finset.mem_filter.2 ⟨hj, h2⟩)) ⟨p, rfl⟩)⟩)
            rw [mem_preimage, h1]
            exact (hRR.ge (mem_univ _)).resolve_left h2
      · exact .inl (.inl ⟨⟨hx, hn j (by simpa using hj) p hx⟩, .inl (hV' (.inl hj))⟩)
  · refine cut_one_of_countable (S := _) ?_
      (hH.inter ((hQ.union hER).inter (hQ'.union hER')))
    have h1 (j) : (br j ∩ lay t τ ⁻¹' (R ∩ R')).Finite := by
      refine Finite.of_finite_image (f := lay t τ) (hfin.subset ?_) ?_
      · rintro _ ⟨x, hx, rfl⟩
        exact hx.2
      · rintro _ ⟨⟨p, hp, rfl⟩, -⟩ _ ⟨⟨p', hp', rfl⟩, -⟩ h
        rw [lay_block, lay_block] at h
        have h2 := mix_injective ((τ.a_lt j).trans (τ.lt_b j)) h
        exact congrArg _ (Subtype.ext (Prod.ext h2 (Eq.trans hp (Eq.symm hp'))))
    refine ((countable_ends (t := t)).union (countable_iUnion fun j ↦ (h1 j).countable)).mono ?_
    rintro x ⟨hxH, (hx | hx), (hx' | hx')⟩
    · refine .inr ?_
      have h2 : x ∈ ⋃ j ∈ Finset.range n, br j := by
        rcases hx'.2 with h | h
        · exact h
        · exact hx.2.resolve_left fun h3 ↦ h3 h
      obtain ⟨j, -, hj⟩ := mem_iUnion₂.1 h2
      exact mem_iUnion.2 ⟨j, hj, hx.1.2, hx'.1⟩
    · exact .inl hx'.1
    · exact .inl hx.1
    · exact .inl hx.1

theorem exists_extension (τ : Data) {R R' : Set I} (hR : IsClosed R) (hR' : IsClosed R')
    (hRR : R ∪ R' = univ) (hfin : (R ∩ R').Finite) {H : Set (Blk t)} (hH : IsClosed H) (c : ℕ → I)
    (hc : ∀ j p, block _ j p ∈ H → p.val.2 ≠ t j → lay t τ (block _ j p) = c j) (n : ℕ)
    (hn : (τ.d ∈ R ∧ ∀ j ≥ n, ∀ p, block _ j p ∈ H → lay t τ (block _ j p) ∈ R) ∨
      τ.d ∈ R' ∧ ∀ j ≥ n, ∀ p, block _ j p ∈ H → lay t τ (block _ j p) ∈ R') :
    ∃ Q Q' : Set (Blk t), IsClosed Q ∧ IsClosed Q' ∧ Q ⊆ lay t τ ⁻¹' R ∧ Q' ⊆ lay t τ ⁻¹' R' ∧
      H ⊆ Q ∪ Q' ∧ ends t ∩ lay t τ ⁻¹' R ⊆ Q ∧ ends t ∩ lay t τ ⁻¹' R' ⊆ Q' ∧
        Cut 1 (H ∩ (Q ∩ Q')) := by
  rcases hn with ⟨hd, hn⟩ | ⟨hd, hn⟩
  · exact exists_extension_aux τ hR hR' hRR hfin hH c hc n hn hd
  · obtain ⟨Q, Q', h1, h2, h3, h4, h5, h6, h7, h8⟩ := exists_extension_aux τ hR' hR
      (by rwa [union_comm]) (by rwa [inter_comm]) hH c hc n hn hd
    exact ⟨Q', Q, h2, h1, h4, h3, by rwa [union_comm], h7, h6, by rwa [inter_comm Q' Q]⟩

end TopologyByExample.OpenProblems.Resolved.Grid
