/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Spaces.KatetovSubspace
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.TinyBundle015
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin029
public import TopologyByExample.Theorems.TinyBundle027

/-!
# `TopologyByExample.Spaces.TinyBundle016`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CWKleinCover
section _Consolidated_001

/-!
# The planar covering of the Klein bottle

The generators are a horizontal translation and a vertical glide reflection.
The half-open square of side two meets every orbit exactly once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample
namespace CWKleinBottle

/-- Sign of the reflection performed by a power of the glide. -/
def σ (n : ℤ) : ℤ := if n % 2 = 0 then 1 else -1

@[simp] theorem σ_zero : σ 0 = 1 := by decide

@[simp] theorem σ_one : σ 1 = -1 := by decide

theorem σ_cases (n : ℤ) : σ n = 1 ∨ σ n = -1 := by unfold σ; split <;> simp

theorem σ_add (m n : ℤ) : σ (m + n) = σ m * σ n := by
  unfold σ
  split_ifs <;> norm_num <;> omega

/-- A horizontal translation followed in the multiplication convention by
a power of the vertical glide. -/
@[ext]
structure Deck where
  /-- Horizontal displacement in units of two. -/
  x : ℤ
  /-- Vertical displacement in units of two. -/
  y : ℤ

instance : One Deck := ⟨⟨0, 0⟩⟩
instance : Mul Deck := ⟨fun g h ↦ ⟨g.x + σ g.y * h.x, g.y + h.y⟩⟩
instance : Inv Deck := ⟨fun g ↦ ⟨-(σ (-g.y) * g.x), -g.y⟩⟩

@[simp] theorem x_one : (1 : Deck).x = 0 := rfl
@[simp] theorem y_one : (1 : Deck).y = 0 := rfl
@[simp] theorem x_mul (g h : Deck) : (g * h).x = g.x + σ g.y * h.x := rfl
@[simp] theorem y_mul (g h : Deck) : (g * h).y = g.y + h.y := rfl
@[simp] theorem x_inv (g : Deck) : (g⁻¹).x = -(σ (-g.y) * g.x) := rfl
@[simp] theorem y_inv (g : Deck) : (g⁻¹).y = -g.y := rfl

instance : Group Deck where
  one_mul g := by ext <;> simp
  mul_one g := by ext <;> simp
  mul_assoc g h k := by ext <;> simp [σ_add, mul_add, add_assoc, mul_assoc]
  inv_mul_cancel g := by ext <;> simp

instance : MulAction Deck (ℝ × ℝ) where
  smul g a := (2 * g.x + (σ g.y : ℝ) * a.1, 2 * g.y + a.2)
  one_smul a := by
    change (2 * ((0 : ℤ) : ℝ) + (σ 0 : ℝ) * a.1, 2 * ((0 : ℤ) : ℝ) + a.2) = a
    simp
  mul_smul g h a := by
    change (2 * ((g.x + σ g.y * h.x : ℤ) : ℝ) + (σ (g.y + h.y) : ℝ) * a.1,
      2 * ((g.y + h.y : ℤ) : ℝ) + a.2) =
      (2 * g.x + (σ g.y : ℝ) * (2 * h.x + (σ h.y : ℝ) * a.1),
        2 * g.y + (2 * h.y + a.2))
    rw [σ_add]
    push_cast
    ext <;> ring

theorem action (g : Deck) (a : ℝ × ℝ) :
    g • a = (2 * g.x + (σ g.y : ℝ) * a.1, 2 * g.y + a.2) := rfl

instance : ContinuousConstSMul Deck (ℝ × ℝ) where
  continuous_const_smul g := by simp only [action]; fun_prop

instance : IsCancelSMul Deck (ℝ × ℝ) := by
  apply isCancelSMul_iff_eq_one_of_smul_eq.mpr
  intro g a h
  rw [action] at h
  have hy : (g.y : ℝ) = 0 := by linarith [congrArg Prod.snd h]
  have hy' : g.y = 0 := by exact_mod_cast hy
  rw [hy', σ_zero] at h
  have hx : (g.x : ℝ) = 0 := by
    have := congrArg Prod.fst h
    simp only [Int.cast_one, one_mul] at this
    linarith
  exact Deck.ext (by change g.x = 0; exact_mod_cast hx) hy'

private lemma bounded (K : Set (ℝ × ℝ)) (hk : IsCompact K) :
    ∃ R : ℤ, ∀ a ∈ K, |a.1| ≤ R ∧ |a.2| ≤ R := by
  obtain ⟨r, hr⟩ := hk.isBounded.subset_closedBall (0, 0)
  obtain ⟨R, hR⟩ := exists_int_gt r
  refine ⟨R, fun a ha ↦ ?_⟩
  simpa [Prod.dist_eq, Real.dist_eq] using (le_trans (mem_closedBall.mp (hr ha)) hR.le)

instance : ProperlyDiscontinuousSMul Deck (ℝ × ℝ) where
  finite_disjoint_inter_image := by
    intro K L hk hl
    obtain ⟨r, hr⟩ := bounded K hk
    obtain ⟨s, hs⟩ := bounded L hl
    let S := Icc (-(r+s)) (r+s)
    have hf : (S ×ˢ S).Finite := (finite_Icc _ _).prod (finite_Icc _ _)
    refine (hf.image (fun p ↦ Deck.mk p.1 p.2)).subset ?_
    rintro g ⟨_, ⟨a, ha, rfl⟩, hga⟩
    refine ⟨(g.x, g.y), ?_, rfl⟩
    obtain ⟨ha₁, ha₂⟩ := hr a ha
    obtain ⟨hb₁, hb₂⟩ := hs _ hga
    suffices h : |(g.x : ℝ)| ≤ r + (s : ℝ) ∧ |(g.y : ℝ)| ≤ r + (s : ℝ) by
      simp only [abs_le] at h
      change (-(r+s) ≤ g.x ∧ g.x ≤ r+s) ∧ (-(r+s) ≤ g.y ∧ g.y ≤ r+s)
      exact_mod_cast h
    simp only [action] at hb₁ hb₂
    simp only [abs_le] at *
    rcases σ_cases g.y with h | h <;> rw [h] at hb₁ <;> norm_num at hb₁ <;>
      constructor <;> constructor <;> linarith

end CWKleinBottle

/-- The Klein bottle as a quotient of the plane by translations and glide reflections. -/
abbrev CWKleinBottle := Quotient (MulAction.orbitRel CWKleinBottle.Deck (ℝ × ℝ))

namespace CWKleinBottle

/-- Projection from the universal cover. -/
def q : ℝ × ℝ → CWKleinBottle := Quotient.mk _

theorem cover : IsQuotientCoveringMap q Deck :=
  isQuotientCoveringMap_quotientMk_of_properlyDiscontinuousSMul

theorem q_cont : Continuous q := cover.continuous

theorem q_horizontal (y : ℝ) : q (1, y) = q (-1, y) := by
  apply cover.apply_eq_iff_mem_orbit.mpr
  refine ⟨⟨1, 0⟩, ?_⟩
  norm_num [action]

theorem q_vertical (x : ℝ) : q (x, 1) = q (-x, -1) := by
  apply cover.apply_eq_iff_mem_orbit.mpr
  refine ⟨⟨0, 1⟩, ?_⟩
  norm_num [action]

private lemma reduce (x : ℝ) : ∃ n : ℤ, 2 * (n : ℝ) + x ∈ Ico (-1 : ℝ) 1 := by
  refine ⟨-⌊(x+1)/2⌋, ?_⟩
  rw [Int.cast_neg]
  constructor <;> linarith [Int.floor_le ((x+1)/2), Int.lt_floor_add_one ((x+1)/2)]

theorem square_surj (z : CWKleinBottle) :
    ∃ a ∈ Ico (-1 : ℝ) 1 ×ˢ Ico (-1 : ℝ) 1, q a = z := by
  obtain ⟨⟨x, y⟩, rfl⟩ := cover.surjective z
  obtain ⟨n, hn⟩ := reduce y
  obtain ⟨m, hm⟩ := reduce ((σ n : ℝ) * x)
  exact ⟨(⟨m,n⟩ : Deck) • (x,y), ⟨hm, hn⟩, cover.map_smul _⟩

private lemma zero_shift {u v : ℝ} (hu : u ∈ Ico (-1 : ℝ) 1) (hv : v ∈ Ico (-1 : ℝ) 1)
    {n : ℤ} (h : 2 * (n : ℝ) + u = v) : n = 0 := by
  have hp : (-1 : ℝ) < (n : ℝ) := by linarith [hu.2, hv.1]
  have hm : (n : ℝ) < 1 := by linarith [hu.1, hv.2]
  norm_cast at hp hm
  omega

theorem square_inj : InjOn q (Ico (-1 : ℝ) 1 ×ˢ Ico (-1 : ℝ) 1) := by
  intro a ha b hb he
  obtain ⟨g, hg⟩ := cover.apply_eq_iff_mem_orbit.mp he
  simp only [action] at hg
  have hy : g.y = 0 := zero_shift hb.2 ha.2 (congrArg Prod.snd hg)
  have hx : g.x = 0 := zero_shift hb.1 ha.1 (by simpa [hy] using congrArg Prod.fst hg)
  simpa [hx, hy] using hg.symm

instance : CompactSpace CWKleinBottle := by
  rw [← isCompact_univ_iff]
  have h : q '' (Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨a, ha, rfl⟩ := square_surj z
    exact mem_image_of_mem q ⟨Ico_subset_Icc_self ha.1, Ico_subset_Icc_self ha.2⟩
  rw [← h]
  exact (isCompact_Icc.prod isCompact_Icc).image q_cont

instance : PathConnectedSpace CWKleinBottle := cover.surjective.pathConnectedSpace q_cont

end CWKleinBottle

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.RSWHomeoGroup
section _Consolidated_002

/-!
# The homeomorphism group of the Rubin–Schori–Walsh space

The Rubin–Schori–Walsh space is a separable metrizable space with a dense set of isolated points
that is not `σ`-compact. Permuting isolated points therefore makes inversion discontinuous for the
compact-open topology on its homeomorphism group
(`TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- The homeomorphism group of the Rubin–Schori–Walsh space is not a topological group in the
compact-open topology. -/
theorem rswSpace_not_compactOpenHomeoGroup : ¬ CompactOpenHomeoGroup RSWSpace :=
  HomeoGroups.not_compactOpenHomeoGroup_of_dense_isolated_not_sigmaCompact
    rswSpace_dense_isolated rswSpace_not_sigmaCompact

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SeparableLevelsSpace
section _Consolidated_003

/-!
# The space of partial binary rows

Each point has a level. Below it all bits are zero, above it all are defined. At its own
level an ordinary point has defined bits and a boundary point has undefined bits. Basic
open sets prescribe finitely many defined bits. The boundary of a level has enough points
to realize all finite patterns above it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.SeparableLevels

/-- Level of the point(s) represented by a row. -/
def rank : Key → Level
  | (.inl l, _) => l
  | (.inr (.inl a), _) => stage a 0
  | (.inr (.inr a), n) => stage a (n + 1)

/-- Which rows are boundary rows. -/
def border : Key → Prop
  | (.inl _, _) => False
  | (.inr _, _) => True

/-- Only the sample rows admit finite changes. -/
def flexible : Key → Prop
  | (.inr (.inr _), _) => True
  | _ => False

/-- The ordinary and boundary points, including finite changes of sample rows. -/
@[ext]
structure Point where
  /-- Original row. -/
  key : Key
  /-- Coordinates where the bit is reversed. -/
  edits : Set Coord
  /-- Finitely many reversals are allowed. -/
  finite : edits.Finite
  /-- Changes must be above the level of a sample row. -/
  valid : ∀ i ∈ edits, flexible key ∧ rank key < i.1

/-- The unaltered row. -/
def plain (k : Key) : Point := ⟨k, ∅, finite_empty, by simp⟩

/-- An ordinary point at a given level. -/
def base (l : Level) (n : ℕ) := plain (ordinary l, n)

/-- The level of a point. -/
abbrev level (x : Point) : Level := rank x.key

/-- An undefined bit on a boundary row. -/
def edge (l : Level) (x : Point) : Prop := level x = l ∧ border x.key

open Classical in
/-- The bit of a point, with a dummy value on the undefined coordinates. -/
def bit (x : Point) (i : Coord) : Bool :=
  if i.1 < level x then false else
    if i ∈ x.edits then !(table.row x.key.1 i x.key.2) else table.row x.key.1 i x.key.2

/-- A finite assignment of defined bits when `F` is finite. -/
def box (F : Set Coord) (p : Coord → Bool) : Set Point :=
  {x | ∀ i ∈ F, ¬ edge i.1 x ∧ bit x i = p i}

theorem bit_below {x : Point} {i : Coord} (h : i.1 < level x) : bit x i = false :=
  ite_eq_left h

theorem bit_above {x : Point} {i : Coord} (h : level x < i.1) (he : i ∉ x.edits) :
    bit x i = table.row x.key.1 i x.key.2 := by
  simp [bit, h.not_gt, he]

theorem active_above {k : Key} {i : Coord} (h : rank k < i.1) : i ∈ active k.1 := by
  rcases k with ⟨_ | _ | _, _⟩
  · trivial
  · exact h
  trivial

theorem not_edge_above {x : Point} {i : Coord} (h : level x < i.1) : ¬ edge i.1 x :=
  fun he ↦ h.ne he.1

/-- The topology generated by finite assignments of defined bits. -/
instance : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ F : Set Coord, F.Finite ∧ ∃ p, x ∈ box F p ∧ box F p ⊆ U
  isOpen_univ _ _ := ⟨∅, finite_empty, fun _ ↦ false, by simp [box], subset_univ _⟩
  isOpen_inter _ _ h₁ h₂ x hx := by
    obtain ⟨F, hF, p, hp, hf⟩ := h₁ x hx.1
    obtain ⟨G, hG, q, hq, hg⟩ := h₂ x hx.2
    refine ⟨F ∪ G, hF.union hG, bit x, fun i hi ↦ ⟨?_, rfl⟩, fun y hy ↦ ⟨hf ?_, hg ?_⟩⟩
    · exact hi.elim (fun h ↦ (hp i h).1) fun h ↦ (hq i h).1
    · intro i hi
      exact ⟨(hy i (.inl hi)).1, (hy i (.inl hi)).2.trans (hp i hi).2⟩
    intro i hi
    exact ⟨(hy i (.inr hi)).1, (hy i (.inr hi)).2.trans (hq i hi).2⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨F, hf, p, hp, hsub⟩ := h U hU x hxU
    exact ⟨F, hf, p, hp, hsub.trans (subset_sUnion_of_mem hU)⟩

theorem open_box {F : Set Coord} (hf : F.Finite) (p : Coord → Bool) :
    IsOpen (box F p) := fun _ h ↦ ⟨F, hf, p, h, Subset.rfl⟩

theorem box_inside {U : Set Point} (h : IsOpen U) {x : Point} (hx : x ∈ U) :
    ∃ F : Set Coord, F.Finite ∧ ∃ p, x ∈ box F p ∧ box F p ⊆ U := h x hx

/-- An assignment compatible with the constant zero bits below a level has an ordinary
realization at that level. -/
theorem base_fill (l : Level) {F : Set Coord} (hF : F.Finite) {p : Coord → Bool}
    (h : ∀ i ∈ F, i.1 < l → p i = false) : ∃ n, base l n ∈ box F p := by
  obtain ⟨n, -, hn⟩ := table.fills (ordinary l) F hF (subset_univ _) p
  refine ⟨n, fun i hi ↦ ⟨fun he ↦ he.2, ?_⟩⟩
  by_cases hl : i.1 < l
  · exact (bit_below hl).trans (h i hi hl).symm
  simpa [bit, base, plain, level, rank, hl, ordinary] using hn i hi

/-- Every assignment strictly above a level has a boundary realization there. -/
theorem edge_fill (l : Level) {F : Set Coord} (hF : F.Finite) (p : Coord → Bool)
    (h : ∀ i ∈ F, l < i.1) : ∃ x, edge l x ∧ x ∈ box F p := by
  obtain ⟨⟨a, n⟩, rfl⟩ := toLex.surjective l
  cases n with
  | zero =>
    obtain ⟨n, -, hn⟩ := table.fills (initial a) F hF (fun {_} hi ↦ h _ hi) p
    refine ⟨plain (initial a, n), ⟨rfl, trivial⟩, fun i hi ↦
      ⟨not_edge_above (h i hi), ?_⟩⟩
    rw [bit_above (x := plain (initial a, n)) (i := i) (h i hi) (by simp [plain])]
    exact hn i hi
  | succ n =>
    classical
    let k : Key := (samples a, n)
    let x : Point := ⟨k, {i ∈ F | table.row k.1 i k.2 ≠ p i},
      hF.sep _, fun i hi ↦ ⟨trivial, h i hi.1⟩⟩
    refine ⟨x, ⟨rfl, trivial⟩, fun i hi ↦ ⟨not_edge_above (h i hi), ?_⟩⟩
    have he : ¬ i.1 < level x := (h i hi).not_gt
    simp only [bit, ite_eq_right he]
    split
    · next hmem =>
        have hne : table.row x.key.1 i x.key.2 ≠ p i := hmem.2
        cases h₁ : table.row x.key.1 i x.key.2 <;> cases h₂ : p i <;> simp [h₁, h₂] at hne ⊢
    next hmem => exact of_not_not fun hne ↦ hmem ⟨hi, hne⟩

end TopologyByExample.SeparableLevels
end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.NovakProperties
section _Consolidated_004

/-!
# Initial grid properties of Novak's space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Cardinal Topology TopologicalSpace
namespace TopologyByExample.NovakSpace

/-- The principal point associated to a natural number. -/
def nat (n : ℕ) : Carrier := ⟨pure n, Or.inl (mem_range_self n)⟩

instance : Nonempty Carrier := ⟨nat 0⟩

/-- Novak's space is separable, with the principal points as a countable dense set. -/
theorem separableSpace : SeparableSpace Carrier := by
  refine ⟨⟨range nat, countable_range _, Subtype.dense_iff.2 ?_⟩⟩
  rw [← range_comp]
  exact fun _ _ ↦ denseRange_pure.closure_range ▸ mem_univ _

/-- Novak's space is extremally disconnected as a dense subspace of beta N. -/
theorem extremallyDisconnected : ExtremallyDisconnected Carrier :=
  have := StoneCechNaturals.extremallyDisconnected
  ExtremallyDisconnected.of_dense dense_underlying

/-- Novak's space is not compact, since its square is not countably compact. -/
theorem not_compactSpace : ¬CompactSpace Carrier := by
  intro h
  let := h
  exact not_countablyCompactSpace_square inferInstance

/-- Novak's space is not sequentially compact. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace Carrier := by
  intro h
  let := h
  exact not_countablyCompactSpace_square inferInstance

/-- Novak's space is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Carrier := by
  intro h
  let := h
  exact not_seqCompactSpace inferInstance

/-- Novak's space is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace Carrier := by
  intro h
  let := h
  have hd : DiscreteTopology Carrier := by
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    obtain ⟨K, hK, hx⟩ := exists_compact_mem_nhds x
    exact isOpen_singleton_of_finite_mem_nhds x hx (finite_of_isCompact hK)
  let := hd
  exact not_firstCountableTopology inferInstance

/-- Novak's space is not sigma compact, since its compact subsets are finite. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace Carrier := by
  intro h
  let := h
  have hc : (univ : Set Carrier).Countable := by
    rw [← iUnion_compactCovering]
    exact countable_iUnion fun n ↦
      (finite_of_isCompact (isCompact_compactCovering Carrier n)).countable
  have hm : Cardinal.mk Carrier ≤ ℵ₀ := mk_le_aleph0_iff.mpr (countable_univ_iff.mp hc)
  rw [cardinal_carrier] at hm
  exact NovakAccumulation.aleph0_lt_kappa.not_ge hm

/-- The carrier is larger than the continuum. -/
theorem not_cardinalityContinuum : ¬CardinalityContinuum Carrier := by
  unfold CardinalityContinuum
  rw [cardinal_carrier]
  exact (cantor continuum).ne'

/-- The carrier is not smaller than the continuum. -/
theorem not_cardinalityLessThanContinuum : ¬CardinalityLessThanContinuum Carrier := by
  unfold CardinalityLessThanContinuum
  rw [cardinal_carrier]
  exact (cantor continuum).le.not_gt

/-- The cardinality bound by two to the continuum is attained. -/
theorem cardinalityAtMostTwoToContinuum : CardinalityAtMostTwoToContinuum Carrier :=
  cardinal_carrier.le

/-- Every principal point is isolated. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({nat n} : Set Carrier) := by
  have he : {nat n} = Subtype.val ⁻¹' {u : Ultrafilter ℕ | {n} ∈ u} := by
    ext x
    constructor
    · rintro rfl
      simp [nat]
    · intro hx
      apply Set.mem_singleton_iff.mpr
      apply Subtype.ext
      exact KatetovSubspace.eq_pure_of_singleton_mem hx
  rw [he]
  exact (ultrafilter_isOpen_basic {n}).preimage continuous_subtypeVal

/-- Novak's space has isolated points. -/
theorem hasIsolatedPoint : HasIsolatedPoint Carrier := ⟨nat 0, isOpen_singleton_nat 0⟩

end TopologyByExample.NovakSpace
end

end _Consolidated_004
