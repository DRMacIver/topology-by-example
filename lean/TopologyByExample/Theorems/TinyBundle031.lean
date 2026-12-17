/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.CountableComplementExtension
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.SparseTwin027
public import TopologyByExample.Spaces.StrongUltrafilter
public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.TinyBundle011

/-!
# `TopologyByExample.Theorems.TinyBundle031`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableComplementMetacompact
section _Consolidated_001

/-!
# Countable metacompactness fails for the countable complement extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.CountableComplementExtension

/-- A rational tail after removing finitely many encoded rationals. -/
def rationalTail (n : ℕ) : Set CountableComplementExtension :=
  (fun q : ℚ ↦ toReal.symm (q : ℝ)) '' {q | n ≤ Encodable.encode q}

/-- Every tail is closed in the countable complement extension. -/
theorem isClosed_rationalTail (n : ℕ) : IsClosed (rationalTail n) := by
  have he : rationalTail n = toReal ⁻¹' (((↑) : ℚ → ℝ) ''
      {q | n ≤ Encodable.encode q}) := by
    ext x
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact ⟨q, hq, by simp⟩
    · rintro ⟨q, hq, hx⟩
      exact ⟨q, hq, toReal.injective (by simpa using hx)⟩
  rw [he]
  exact isClosed_preimage_of_countable ((Set.to_countable _).image _)

/-- The rational tails decrease. -/
theorem antitone_rationalTail : Antitone rationalTail := by
  intro m n hmn
  exact image_mono fun q hq ↦ hmn.trans hq

/-- The rational tails have empty intersection. -/
theorem iInter_rationalTail : ⋂ n, rationalTail n = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨q, _, hqx⟩ := mem_iInter.mp hx 0
  obtain ⟨r, hr, hrx⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have he : r = q := Rat.cast_injective (toReal.symm.injective (hrx.trans hqx.symm))
  subst r
  change Encodable.encode q + 1 ≤ Encodable.encode q at hr
  omega

/-- Each rational tail is dense in the ordinary real line. -/
theorem dense_image_rationalTail (n : ℕ) : Dense (toReal '' rationalTail n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨toReal.symm (q : ℝ), ⟨q, ?_, rfl⟩, by simp⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The countable complement extension is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace CountableComplementExtension := by
  let : BaireSpace CountableComplementExtension := baireSpace
  apply not_countablyMetacompactSpace_of_dense_traces id continuous_id rationalTail
    isClosed_rationalTail antitone_rationalTail iInter_rationalTail
  intro n W hW hFW
  change Dense W
  obtain ⟨U, hU, C, hC, rfl⟩ := isOpen_iff.mp hW
  have hUd : Dense U := (dense_image_rationalTail n).mono (by
    rintro y ⟨x, hx, rfl⟩
    exact (hFW hx).1)
  refine dense_iff_inter_open.mpr fun V hV ⟨x, hx⟩ ↦ ?_
  obtain ⟨Z, hZ, D, hD, rfl⟩ := isOpen_iff.mp hV
  obtain ⟨y, hyZ, hyU⟩ := hUd.inter_open_nonempty Z hZ ⟨toReal x, hx.1⟩
  obtain ⟨z, ⟨hzU, hzZ⟩, hzCD⟩ := ((hC.union hD).dense_compl ℝ).inter_open_nonempty
    (U ∩ Z) (hU.inter hZ) ⟨y, hyU, hyZ⟩
  refine ⟨toReal.symm z, ?_, ?_⟩ <;> simp only [mem_preimage, Equiv.apply_symm_apply]
  · exact ⟨hzZ, fun h ↦ hzCD (.inr h)⟩
  · exact ⟨hzU, fun h ↦ hzCD (.inl h)⟩

end TopologyByExample.CountableComplementExtension
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DeletedDiscArcs
section _Consolidated_002

/-!
# Local arcs in the deleted diameter and deleted radius topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

namespace DeletedDiscPlane

private theorem convex_disc (p : ℝ × ℝ) (r : ℝ) : Convex ℝ (disc p r) := by
  intro x hx y hy a b ha hb hab
  obtain rfl : a = 1 - b := by linarith
  change (x.1 - p.1) ^ 2 + (x.2 - p.2) ^ 2 < r ^ 2 at hx
  change (y.1 - p.1) ^ 2 + (y.2 - p.2) ^ 2 < r ^ 2 at hy
  change ((1 - b) * x.1 + b * y.1 - p.1) ^ 2 + ((1 - b) * x.2 + b * y.2 - p.2) ^ 2 < r ^ 2
  rcases ha.eq_or_lt with h | h
  · have : b = 1 := by linarith
    simpa [this] using hy
  nlinarith [mul_pos h (sub_pos.mpr hx), mul_nonneg hb (sub_nonneg.mpr hy.le),
    mul_nonneg (mul_nonneg ha hb) (sq_nonneg (x.1 - y.1)),
    mul_nonneg (mul_nonneg ha hb) (sq_nonneg (x.2 - y.2))]

variable {S : Set ℝ} (hS0 : (0 : ℝ) ∉ S)
  (hS : ∀ a b : ℝ, a ∉ S → b ∉ S → a + b ∉ S)

include hS0 hS

/-- A basic deleted disc of positive radius is arc connected. -/
theorem injectivelyPathConnectedSpace_nbhd (p : ℝ × ℝ) {r : ℝ} (hr : 0 < r) :
    InjectivelyPathConnectedSpace (ofPlane '' nbhd S p r : Set (DeletedDiscPlane S)) := by
  let F : Set (DeletedDiscPlane S) := ofPlane '' nbhd S p r
  let liftPoint (x : ℝ × ℝ) (hx : x ∈ nbhd S p r) : F := ⟨ofPlane x, x, hx, rfl⟩
  have join (x y : ℝ × ℝ) (hx : x ∈ nbhd S p r) (hy : y ∈ nbhd S p r)
      (hx₂ : x.2 = p.2) (hy₂ : y.2 ≠ p.2) : ArcJoined (liftPoint x hx) (liftPoint y hy) := by
    have hd : y.2 - x.2 ≠ 0 := sub_ne_zero.mpr (hx₂ ▸ hy₂)
    let f := line (S := S) x (y - x)
    have hf : Continuous f := continuous_line hS0 hS x hd
    have hm (t : unitInterval) : f t ∈ F := by
      refine ⟨x + (t : ℝ) • (y - x), ⟨?_, ?_⟩, rfl⟩
      · apply (convex_disc p r).segment_subset hx.1 hy.1
        rw [segment_eq_image']
        exact ⟨t, t.property, rfl⟩
      · rintro ⟨he, hdel⟩
        change x.2 + (t : ℝ) * (y.2 - x.2) = p.2 at he
        have ht : (t : ℝ) = 0 := (mul_eq_zero.mp (by linarith only [he, hx₂])).resolve_right hd
        exact hx.2 ⟨hx₂, by simpa [ht] using hdel⟩
    let γ : Path (liftPoint x hx) (liftPoint y hy) :=
      { toFun := fun t ↦ ⟨f t, hm t⟩
        continuous_toFun := (hf.comp continuous_subtypeVal).subtype_mk _
        source' := Subtype.ext (by simp [f, line, liftPoint])
        target' := Subtype.ext (by simp [f, line, liftPoint]) }
    intro _
    refine ⟨γ, fun s t hst ↦ Subtype.ext ?_⟩
    have he := congrArg (fun w : F ↦ (toPlane w.val).2) hst
    change x.2 + (s : ℝ) * (y.2 - x.2) = x.2 + (t : ℝ) * (y.2 - x.2) at he
    exact (mul_right_cancel₀ hd) (add_left_cancel he)
  have hp := mem_nbhd_self hS0 p hr
  let w : ℝ × ℝ := (p.1, p.2 + r / 2)
  have hw₂ : w.2 ≠ p.2 := by dsimp [w]; linarith
  have hw : w ∈ nbhd S p r := by
    refine ⟨?_, notMem_deleted_of_ne hw₂⟩
    change (p.1 - p.1) ^ 2 + (p.2 + r / 2 - p.2) ^ 2 < r ^ 2
    nlinarith [sq_pos_of_pos hr]
  have hub (z : F) : ArcJoined (liftPoint p hp) z := by
    obtain ⟨_, q, hq, rfl⟩ := z
    by_cases hq₂ : q.2 = p.2
    · exact (join p w hp hw rfl hw₂).trans (join q w hq hw hq₂ hw₂).symm
    · exact join p q hp hq rfl hq₂
  exact ⟨fun x y ↦ (hub x).symm.trans (hub y)⟩

/-- Basic deleted discs supply a neighbourhood basis of arc-connected open sets. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    (DeletedDiscPlane S) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨r, hr, hrU⟩ := (hasBasis_nhds hS0 hS x).mem_iff.mp (hU.mem_nhds hx)
  exact ⟨_, isOpen_nbhd hS _ r, ⟨toPlane x, mem_nbhd_self hS0 _ hr, rfl⟩, hrU,
    injectivelyPathConnectedSpace_nbhd hS0 hS _ hr⟩

end DeletedDiscPlane

/-- The deleted radius topology is locally arc connected. -/
theorem DeletedRadius.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    DeletedRadius :=
  DeletedDiscPlane.locallyInjectivelyPathConnectedSpace zero_notMem add_notMem

/-- The deleted diameter topology is locally arc connected. -/
theorem DeletedDiameter.locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    DeletedDiameter :=
  DeletedDiscPlane.locallyInjectivelyPathConnectedSpace zero_notMem add_notMem

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.MrowkaBoundingNonEmbedding
section _Consolidated_003

/-!
# A Mrówka space of weight `𝔟` that embeds in no first-countable countably compact space

Bardyla, Nyikos and Zdomskyy observed that there is an almost disjoint family of size `𝔟` whose
Mrówka space `ψ(𝒜)` embeds in no first-countable, countably compact Hausdorff space. This file
proves it. An unbounded family `H ⊆ ℕ → ℕ` of size `𝔟` is replaced by a family `B` of strictly
increasing functions that pairwise agree on finite sets only (via a prefix code, so no recursion of
length `𝔟` is needed). The family `𝒜` consists of the columns `{(i, m) | m ∈ ℕ}` and the graphs of
the members of `B`.

If `e : ψ(𝒜) → Y` were an embedding, the column points would have a convergent subsequence with
limit `y`. The columns along the subsequence converge to `y` uniformly in no bounded way, so a
function of `B` escapes the bound infinitely often; the graph point of that function then lies in
the closure of the preimage of every member of a neighbourhood basis of `y`, so it is mapped to `y`,
and a basic neighbourhood of the graph point contradicts the convergence of the columns.

## Main results

* `TopologyByExample.MrowkaBounding.not_isEmbedding`: for an unbounded family `B` of monotone
  functions with finite pairwise agreement sets, `ψ(𝒜)` embeds in no Hausdorff, first-countable,
  countably compact space.
* `TopologyByExample.MrowkaBounding.exists_mrowka_weight_le_boundingNumber`: such a family exists
  with `ψ(𝒜)` having a basis of cardinality at most `𝔟`.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MrowkaBounding

open CardinalCharacteristics PsiSpace

/-! ### The prefix code -/

/-- The prefix code of a function: `code h k` determines `h 0, …, h k`, and `code h` is strictly
increasing and bounds `h` pointwise. -/
def code (h : ℕ → ℕ) : ℕ → ℕ
  | 0 => h 0 + 1
  | k + 1 => Nat.pair (code h k) (h (k + 1)) + 1

theorem le_code (h : ℕ → ℕ) (k : ℕ) : h k ≤ code h k := by
  cases k with
  | zero => exact Nat.le_succ _
  | succ k => exact (Nat.right_le_pair _ _).trans (Nat.le_succ _)

theorem code_lt_succ (h : ℕ → ℕ) (k : ℕ) : code h k < code h (k + 1) :=
  Nat.lt_succ_of_le (Nat.left_le_pair _ _)

theorem strictMono_code (h : ℕ → ℕ) : StrictMono (code h) :=
  strictMono_nat_of_lt_succ (code_lt_succ h)

theorem eq_of_code_eq {h h' : ℕ → ℕ} :
    ∀ k, code h k = code h' k → ∀ i ≤ k, h i = h' i
  | 0, hk, i, hi => by
    obtain rfl : i = 0 := Nat.le_zero.mp hi
    simpa [code] using hk
  | k + 1, hk, i, hi => by
    have hk' : Nat.pair (code h k) (h (k + 1)) = Nat.pair (code h' k) (h' (k + 1)) :=
      Nat.succ_injective hk
    obtain ⟨h1, h2⟩ := Nat.pair_eq_pair.mp hk'
    rcases Nat.lt_or_ge i (k + 1) with hlt | hge
    · exact eq_of_code_eq k h1 i (Nat.le_of_lt_succ hlt)
    · obtain rfl : i = k + 1 := le_antisymm hi hge
      exact h2

/-- Two distinct functions have codes that agree at only finitely many places. -/
theorem finite_agree_code {h h' : ℕ → ℕ} (hne : h ≠ h') :
    {k | code h k = code h' k}.Finite := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  refine (Set.finite_lt_nat i).subset fun k hk => ?_
  by_contra hki
  exact hi (eq_of_code_eq k hk i (not_lt.mp hki))

/-! ### The almost disjoint family -/

/-- The `i`-th column of `ℕ × ℕ`, coded in `ℕ`. -/
def col (i : ℕ) : Set ℕ := range (Nat.pair i)

/-- The graph of a function, coded in `ℕ`. -/
def graph (b : ℕ → ℕ) : Set ℕ := range fun k => Nat.pair k (b k)

/-- The family of all columns and of the graphs of members of `B`. -/
def fam (B : Set (ℕ → ℕ)) : Set (Set ℕ) := range col ∪ graph '' B

theorem col_mem_fam (B : Set (ℕ → ℕ)) (i : ℕ) : col i ∈ fam B := Or.inl ⟨i, rfl⟩

theorem graph_mem_fam {B : Set (ℕ → ℕ)} {b : ℕ → ℕ} (hb : b ∈ B) : graph b ∈ fam B :=
  Or.inr ⟨b, hb, rfl⟩

theorem col_injective : Function.Injective col := by
  intro i j hij
  have : Nat.pair i 0 ∈ col j := hij ▸ ⟨0, rfl⟩
  obtain ⟨m, hm⟩ := this
  exact (Nat.pair_eq_pair.mp hm).1.symm

theorem col_ne_graph (i : ℕ) (b : ℕ → ℕ) : col i ≠ graph b := by
  intro h
  have : Nat.pair i (b i + 1) ∈ graph b := h ▸ ⟨b i + 1, rfl⟩
  obtain ⟨k, hk⟩ := this
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk
  omega

theorem graph_injective_of {b b' : ℕ → ℕ} (h : graph b = graph b') : b = b' := by
  funext k
  have : Nat.pair k (b k) ∈ graph b' := h ▸ ⟨k, rfl⟩
  obtain ⟨k', hk'⟩ := this
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk'
  exact h2.symm

theorem infinite_col (i : ℕ) : (col i).Infinite :=
  Set.infinite_range_of_injective fun _ _ h => (Nat.pair_eq_pair.mp h).2

theorem infinite_graph (b : ℕ → ℕ) : (graph b).Infinite :=
  Set.infinite_range_of_injective fun _ _ h => (Nat.pair_eq_pair.mp h).1

theorem finite_inter_col_graph (i : ℕ) (b : ℕ → ℕ) : (col i ∩ graph b).Finite := by
  refine (Set.finite_singleton (Nat.pair i (b i))).subset ?_
  rintro x ⟨⟨m, rfl⟩, k, hk⟩
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk
  simp [h2]

theorem finite_inter_col_col {i j : ℕ} (hij : i ≠ j) : (col i ∩ col j).Finite := by
  refine (Set.finite_empty).subset ?_
  rintro x ⟨⟨m, rfl⟩, m', hm'⟩
  exact hij (Nat.pair_eq_pair.mp hm').1.symm

theorem finite_inter_graph_graph {b b' : ℕ → ℕ} (h : {k | b k = b' k}.Finite) :
    (graph b ∩ graph b').Finite := by
  refine (h.image fun k => Nat.pair k (b k)).subset ?_
  rintro x ⟨⟨k, rfl⟩, k', hk'⟩
  obtain ⟨rfl, h2⟩ := Nat.pair_eq_pair.mp hk'
  exact ⟨_, h2.symm, rfl⟩

/-- Under finite pairwise agreement, the family is almost disjoint. -/
theorem fam_pairwise {B : Set (ℕ → ℕ)}
    (hB : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → {k | b k = b' k}.Finite) :
    (fam B).Pairwise fun A A' => (A ∩ A').Finite := by
  rintro A (⟨i, rfl⟩ | ⟨b, hb, rfl⟩) A' (⟨j, rfl⟩ | ⟨b', hb', rfl⟩) hne
  · exact finite_inter_col_col fun h => hne (h ▸ rfl)
  · exact finite_inter_col_graph i b'
  · rw [inter_comm]; exact finite_inter_col_graph j b
  · exact finite_inter_graph_graph (hB b hb b' hb' fun h => hne (h ▸ rfl))

/-! ### Non-embeddability -/

/-- The point of `ψ(fam B)` attached to the `i`-th column. -/
def colPt (B : Set (ℕ → ℕ)) (i : ℕ) : PsiSpace (fam B) :=
  PsiSpace.point ⟨col i, col_mem_fam B i⟩

/-- **Non-embedding.** If `B` is an unbounded family of monotone functions, then `ψ(fam B)`
embeds in no Hausdorff, first-countable, countably compact space. -/
theorem not_isEmbedding {B : Set (ℕ → ℕ)} (hmono : ∀ b ∈ B, Monotone b) (hunb : IsUnbounded B)
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] [FirstCountableTopology Y]
    [CountablyCompactSpace Y] (e : PsiSpace (fam B) → Y) : ¬ IsEmbedding e := by
  intro he
  -- a convergent subsequence of the column points
  obtain ⟨y, φ, hφ, hlim⟩ := SeqCompactSpace.tendsto_subseq fun i => e (colPt B i)
  obtain ⟨W, hW⟩ := (𝓝 y).exists_antitone_basis
  -- the open sets `O n`
  set O : ℕ → Set Y := fun n => interior (W n) with hO
  have hOopen : ∀ n, IsOpen (O n) := fun n => isOpen_interior
  have hOmem : ∀ n, O n ∈ 𝓝 y := fun n =>
    interior_mem_nhds.mpr (hW.toHasBasis.mem_of_mem trivial)
  -- step 7: tails of the columns along `φ` lie in `O n`
  have key : ∀ n, ∃ N, ∀ k, N ≤ k → ∃ M, ∀ m, M ≤ m →
      e (PsiSpace.nat (Nat.pair (φ k) m)) ∈ O n := by
    intro n
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually (hOmem n))
    refine ⟨N, fun k hk => ?_⟩
    have hopen : IsOpen (e ⁻¹' O n) := (hOopen n).preimage he.continuous
    have hfin := (PsiSpace.isOpen_iff.mp hopen) ⟨col (φ k), col_mem_fam B _⟩ (hN k hk)
    obtain ⟨M, hM⟩ := hfin.bddAbove
    refine ⟨M + 1, fun m hm => ?_⟩
    by_contra hnot
    have hmem : Nat.pair (φ k) m ∈ (col (φ k) \ PsiSpace.nat ⁻¹' (e ⁻¹' O n)) :=
      ⟨⟨m, rfl⟩, hnot⟩
    have := hM hmem
    have h2 := Nat.right_le_pair (φ k) m
    omega
  choose N hN using key
  have key2 : ∀ n k, ∃ M, N n ≤ k → ∀ m, M ≤ m →
      e (PsiSpace.nat (Nat.pair (φ k) m)) ∈ O n := by
    intro n k
    by_cases hk : N n ≤ k
    · obtain ⟨M, hM⟩ := hN n k hk
      exact ⟨M, fun _ => hM⟩
    · exact ⟨0, fun h => absurd h hk⟩
  choose f hf using key2
  -- step 8: the diagonal bound
  set g : ℕ → ℕ := fun k => (Finset.range (k + 1)).sup fun n => f n k with hg
  have hex : ∀ j, ∃ k, j ≤ φ k := fun j => ⟨j, hφ.id_le j⟩
  set κ : ℕ → ℕ := fun j => Nat.find (hex j) with hκ
  have hκspec : ∀ j, j ≤ φ (κ j) := fun j => Nat.find_spec (hex j)
  have hκlarge : ∀ j a, φ a < j → a < κ j := by
    intro j a hj
    by_contra hle
    have := hφ.monotone (not_lt.mp hle)
    have := hκspec j
    omega
  obtain ⟨b, hbB, hb⟩ : ∃ b ∈ B, ∃ᶠ j in atTop, g (κ j) < b j := by
    by_contra hcon
    refine hunb ⟨fun j => g (κ j), fun b hb => ?_⟩
    have h1 : ¬ ∃ᶠ j in atTop, g (κ j) < b j := fun h => hcon ⟨b, hb, h⟩
    rw [Filter.not_frequently] at h1
    exact h1.mono fun j hj => not_lt.mp hj
  have hbm := hmono b hbB
  -- infinitely many good indices
  have good : ∀ n a, ∃ k, a ≤ k ∧ n ≤ k ∧ N n ≤ k ∧ g k < b (φ k) := by
    intro n a
    obtain ⟨j, hj, hjb⟩ := frequently_atTop.mp hb (φ (max a (max n (N n))) + 1)
    have hlt : max a (max n (N n)) < κ j := hκlarge j _ (by omega)
    refine ⟨κ j, ?_, ?_, ?_, ?_⟩
    · exact (le_max_left _ _).trans hlt.le
    · exact ((le_max_left _ _).trans (le_max_right _ _)).trans hlt.le
    · exact ((le_max_right _ _).trans (le_max_right _ _)).trans hlt.le
    · exact hjb.trans_le (hbm (hκspec j))
  -- step 9: the graph point maps to `y`
  let A : fam B := ⟨graph b, graph_mem_fam hbB⟩
  have hclos : ∀ n, e (PsiSpace.point A) ∈ closure (O n) := by
    intro n
    have hcl : PsiSpace.point A ∈ closure (e ⁻¹' O n) := by
      rw [mem_closure_iff_nhds]
      intro t ht
      obtain ⟨F, hF⟩ := PsiSpace.mem_nhds_point_iff.mp ht
      obtain ⟨k, hak, hnk, hNk, hgk⟩ := good n (F.sup id + 1)
      have hfk : f n k ≤ g k :=
        Finset.le_sup (f := fun n => f n k) (Finset.mem_range.mpr (Nat.lt_succ_of_le hnk))
      have hO' := hf n k hNk (b (φ k)) (hfk.trans hgk.le)
      have hx : Nat.pair (φ k) (b (φ k)) ∈ graph b := ⟨φ k, rfl⟩
      have hxk : k ≤ Nat.pair (φ k) (b (φ k)) :=
        (hφ.id_le k).trans (Nat.left_le_pair _ _)
      have hxF : Nat.pair (φ k) (b (φ k)) ∉ F := by
        intro hxF
        have := Finset.le_sup (f := id) hxF
        simp only [id] at this
        omega
      exact ⟨PsiSpace.nat _, hF (PsiSpace.inl_mem_basic_iff.mpr ⟨hx, hxF⟩), hO'⟩
    exact map_mem_closure he.continuous hcl fun x hx => hx
  have hey : e (PsiSpace.point A) = y := by
    by_contra hne
    obtain ⟨P, P', hP, hP', hzP, hyP', hdis⟩ := t2_separation hne
    obtain ⟨n, -, hn⟩ := hW.toHasBasis.mem_iff.mp (hP'.mem_nhds hyP')
    have hsub : O n ⊆ P' := interior_subset.trans hn
    obtain ⟨x, hxP, hxO⟩ := mem_closure_iff_nhds.mp (hclos n) P (hP.mem_nhds hzP)
    exact Set.disjoint_left.mp hdis hxP (hsub hxO)
  -- step 10: a basic neighbourhood of the graph point contradicts the convergence
  obtain ⟨T, hT, hTe⟩ := he.isInducing.isOpen_iff.mp (PsiSpace.isOpen_basic A ∅)
  have hyT : y ∈ T := by
    rw [← hey]
    exact (Set.ext_iff.mp hTe (PsiSpace.point A)).mpr (PsiSpace.mem_basic A ∅)
  obtain ⟨k, hk⟩ := (hlim.eventually (hT.mem_nhds hyT)).exists
  have hmem : colPt B (φ k) ∈ PsiSpace.basic A ∅ := by
    rw [← hTe]; exact hk
  have := PsiSpace.inr_mem_basic_iff.mp hmem
  exact col_ne_graph (φ k) b (congrArg Subtype.val this)

/-! ### The weight -/

/-- A family space of an infinite-size-bounded family has a basis of at most that size. -/
theorem exists_basis_card_le {𝒜 : Set (Set ℕ)} {c : Cardinal.{0}} (hc : ℵ₀ ≤ c)
    (h𝒜 : #𝒜 ≤ c) :
    ∃ 𝔅 : Set (Set (PsiSpace 𝒜)), IsTopologicalBasis 𝔅 ∧ #𝔅 ≤ c := by
  refine ⟨range (fun n : ℕ => ({PsiSpace.nat n} : Set (PsiSpace 𝒜))) ∪
    range (fun p : 𝒜 × Finset ℕ => PsiSpace.basic p.1 p.2), ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨n, rfl⟩ | ⟨p, rfl⟩)
      · exact PsiSpace.isOpen_singleton_nat n
      · exact PsiSpace.isOpen_basic p.1 p.2
    · intro x U hxU hU
      cases x with
      | nat n =>
        exact ⟨{PsiSpace.nat n}, Or.inl ⟨n, rfl⟩, rfl, singleton_subset_iff.mpr hxU⟩
      | point A =>
        obtain ⟨F, hF⟩ := PsiSpace.exists_basic_subset hU hxU
        exact ⟨PsiSpace.basic A F, Or.inr ⟨(A, F), rfl⟩, PsiSpace.mem_basic A F, hF⟩
  · refine (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le hc ?_ ?_)
    · exact Cardinal.mk_range_le.trans (by simpa using hc)
    · refine Cardinal.mk_range_le.trans ?_
      rw [Cardinal.mk_prod, Cardinal.mk_finset_of_infinite]
      simp only [Cardinal.lift_id, Cardinal.mk_nat]
      exact Cardinal.mul_le_of_le hc h𝒜 hc

/-- There is an almost disjoint family on `ℕ` whose Mrówka space has a basis of size at most
`𝔟` and embeds in no Hausdorff, first-countable, countably compact space. -/
theorem exists_mrowka_weight_le_boundingNumber :
    ∃ 𝒜 : Set (Set ℕ), (𝒜.Pairwise fun A A' => (A ∩ A').Finite) ∧
      (∃ 𝔅 : Set (Set (PsiSpace 𝒜)), IsTopologicalBasis 𝔅 ∧ #𝔅 ≤ boundingNumber) ∧
      ∀ (Y : Type) [TopologicalSpace Y] [T2Space Y] [FirstCountableTopology Y]
        [CountablyCompactSpace Y] (e : PsiSpace 𝒜 → Y), ¬ IsEmbedding e := by
  obtain ⟨H, hH, hcH⟩ := exists_unbounded_cardinal_eq
  set B : Set (ℕ → ℕ) := code '' H with hBdef
  have hBun : IsUnbounded B := by
    rintro ⟨g, hg⟩
    refine hH ⟨g, fun h hh => ?_⟩
    exact (hg _ ⟨h, hh, rfl⟩).mono fun x hx => (le_code h x).trans hx
  have hBmono : ∀ b ∈ B, Monotone b := by
    rintro _ ⟨h, -, rfl⟩
    exact (strictMono_code h).monotone
  have hBfin : ∀ b ∈ B, ∀ b' ∈ B, b ≠ b' → {k | b k = b' k}.Finite := by
    rintro _ ⟨h, -, rfl⟩ _ ⟨h', -, rfl⟩ hne
    exact finite_agree_code fun heq => hne (heq ▸ rfl)
  have hℵ : ℵ₀ ≤ boundingNumber := aleph0_lt_boundingNumber.le
  have hBcard : #B ≤ boundingNumber := hcH ▸ Cardinal.mk_image_le
  have hfam : #(fam B) ≤ boundingNumber := by
    refine (Cardinal.mk_union_le _ _).trans (Cardinal.add_le_of_le
      hℵ ?_ ?_)
    · exact Cardinal.mk_range_le.trans (by simpa using
        hℵ)
    · exact Cardinal.mk_image_le.trans hBcard
  refine ⟨fam B, fam_pairwise hBfin,
    exists_basis_card_le hℵ hfam, ?_⟩
  intro Y _ _ _ _ e
  exact not_isEmbedding hBmono hBun e

end TopologyByExample.MrowkaBounding
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.UltrafilterCardinalities
section _Consolidated_004

/-!
# Cardinalities of ultrafilter spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Cardinal Set Filter
namespace TopologyByExample.UltrafilterCardinalities

/-- The ultrafilters on the natural numbers have cardinality two to the continuum. -/
theorem stoneCech : #(Ultrafilter ℕ) = 2 ^ 𝔠 := by
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]

/-- The strong ultrafilter carrier lists precisely the principal and free ultrafilters. -/
theorem strong : #StrongUltrafilter = 2 ^ 𝔠 := by
  let f : StrongUltrafilter → Ultrafilter ℕ := Sum.elim pure Subtype.val
  have hf : Function.Bijective f := by
    constructor
    · intro x y h
      cases x with
      | inl n =>
        cases y with
        | inl m => exact congrArg Sum.inl (Ultrafilter.pure_injective h)
        | inr u =>
          have hu := u.property ((finite_singleton n).compl_mem_cofinite)
          change pure n = u.val at h
          rw [← h] at hu
          simp at hu
      | inr u =>
        cases y with
        | inl n =>
          have hu := u.property ((finite_singleton n).compl_mem_cofinite)
          change u.val = pure n at h
          rw [h] at hu
          simp at hu
        | inr v => exact congrArg Sum.inr (Subtype.ext h)
    · intro u
      rcases u.le_cofinite_or_eq_pure with hu | ⟨n, rfl⟩
      · exact ⟨Sum.inr ⟨u, hu⟩, rfl⟩
      · exact ⟨Sum.inl n, rfl⟩
  exact (mk_congr (Equiv.ofBijective f hf)).trans stoneCech

/-- The Stone–Čech compactification of the naturals is larger than continuum. -/
theorem stoneCech_not_continuum : ¬ CardinalityContinuum (Ultrafilter ℕ) := by
  unfold CardinalityContinuum
  rw [stoneCech]
  exact (cantor 𝔠).ne'

/-- The strong ultrafilter space is larger than continuum. -/
theorem strong_not_continuum : ¬ CardinalityContinuum StrongUltrafilter := by
  unfold CardinalityContinuum
  rw [strong]
  exact (cantor 𝔠).ne'

/-- The Stone–Čech compactification of the naturals is not smaller than continuum. -/
theorem stoneCech_not_less : ¬ CardinalityLessThanContinuum (Ultrafilter ℕ) := by
  unfold CardinalityLessThanContinuum
  rw [stoneCech]
  exact (cantor 𝔠).le.not_gt

/-- The strong ultrafilter space is not smaller than continuum. -/
theorem strong_not_less : ¬ CardinalityLessThanContinuum StrongUltrafilter := by
  unfold CardinalityLessThanContinuum
  rw [strong]
  exact (cantor 𝔠).le.not_gt

/-- Katětov's specified subspace has continuum cardinality. -/
theorem katetov (v : Ultrafilter ℕ) (hv : (v : Filter ℕ) ≤ cofinite) :
    CardinalityContinuum (KatetovSubspace v) := by
  unfold CardinalityContinuum
  apply le_antisymm
  · let f : ℕ ⊕ {r : ℝ // Irrational r} → KatetovSubspace v :=
      Sum.elim (KatetovSubspace.nat v)
        (fun r => ⟨KatetovSubspace.point v r, Or.inr ⟨r, r.property, rfl⟩⟩)
    have hf : Function.Surjective f := by
      intro x
      rcases KatetovSubspace.mem_katetovSet.1 x.property with ⟨n, hn⟩ | ⟨r, hr, hx⟩
      · exact ⟨Sum.inl n, Subtype.ext hn.symm⟩
      · exact ⟨Sum.inr ⟨r, hr⟩, Subtype.ext hx⟩
    calc
      #(KatetovSubspace v) ≤ #(ℕ ⊕ {r : ℝ // Irrational r}) := mk_le_of_surjective hf
      _ = 𝔠 := by
        rw [mk_sum, lift_id, lift_id, mk_nat]
        change ℵ₀ + #{r : ℝ | Irrational r} = 𝔠
        rw [KatetovSubspace.mk_irrational, add_comm]
        exact add_eq_left aleph0_le_continuum aleph0_le_continuum
  · obtain ⟨s, _, _, hs⟩ := KatetovSubspace.exists_closed_discrete_continuum_le hv
    exact hs.trans (mk_set_le s)

end TopologyByExample.UltrafilterCardinalities
end

end _Consolidated_004
