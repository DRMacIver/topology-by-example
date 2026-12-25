/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Bases
import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Data.Set.Finite.Lattice

/-!
# Cylinders whose fibres carry initial segment topologies

Let `Y` be a space, `C` a linear order without a last element, and `D y` a set of elements of `C`
for every `y` in `Y`. The points of `Cyl D` are the pairs `(y, t)` with `t` in `D y`, and basic
neighbourhoods of such a point are the traces of the sets `O × (-∞, c)`, where `O` is a
neighbourhood of `y` and `t < c`.

If `Y` is locally compact and all sets `D y` are dense in a weak sense then `Cyl D` is
core-compact. A compact neighbourhood of a point would give an upper semicontinuous choice
of elements of the sets `D y` for all `y` in a nonempty open set. There are few such functions, so
the sets `D y` can be chosen such that no point has a compact neighbourhood. This follows the idea
of the example of K. H. Hofmann and J. D. Lawson (*The spectral theory of distributive continuous
lattices*, 1978) of a core-compact space that is not locally compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LowerCylinder

variable {Y C : Type} [TopologicalSpace Y] [LinearOrder C]

/-- The points of the cylinder with fibres `D y`. -/
structure Cyl (D : Y → Set C) where
  /-- The coordinate in the base. -/
  fst : Y
  /-- The coordinate in the linear order. -/
  snd : C
  /-- The second coordinate belongs to the fibre. -/
  mem : snd ∈ D fst

variable {D : Y → Set C}

/-- The product of a set in the base and an initial segment. -/
def box (D : Y → Set C) (O : Set Y) (c : C) : Set (Cyl D) := {p | p.fst ∈ O ∧ p.snd < c}

instance [NoMaxOrder C] : TopologicalSpace (Cyl D) where
  IsOpen U := ∀ p ∈ U, ∃ O : Set Y, IsOpen O ∧ p.fst ∈ O ∧ ∃ c, p.snd < c ∧ box D O c ⊆ U
  isOpen_univ p _ := by
    obtain ⟨c, hc⟩ := exists_gt p.snd
    exact ⟨univ, isOpen_univ, mem_univ _, c, hc, subset_univ _⟩
  isOpen_inter U V hU hV p hp := by
    obtain ⟨O, hO, hpO, c, hc, h⟩ := hU p hp.1
    obtain ⟨O', hO', hpO', c', hc', h'⟩ := hV p hp.2
    exact ⟨O ∩ O', hO.inter hO', ⟨hpO, hpO'⟩, min c c', lt_min hc hc', fun q hq ↦
      ⟨h ⟨hq.1.1, hq.2.trans_le (min_le_left _ _)⟩,
        h' ⟨hq.1.2, hq.2.trans_le (min_le_right _ _)⟩⟩⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hU, hpU⟩ := hp
    obtain ⟨O, hO, hpO, c, hc, h⟩ := hS U hU p hpU
    exact ⟨O, hO, hpO, c, hc, h.trans (subset_sUnion_of_mem hU)⟩

variable [NoMaxOrder C]

theorem isOpen_iff {U : Set (Cyl D)} : IsOpen U ↔
    ∀ p ∈ U, ∃ O : Set Y, IsOpen O ∧ p.fst ∈ O ∧ ∃ c, p.snd < c ∧ box D O c ⊆ U := Iff.rfl

theorem isOpen_box {O : Set Y} (hO : IsOpen O) (c : C) : IsOpen (box D O c) :=
  fun _ hp ↦ ⟨O, hO, hp.1, c, hp.2, Subset.rfl⟩

theorem mem_nhds_iff' {U : Set (Cyl D)} {p : Cyl D} : U ∈ 𝓝 p ↔
    ∃ O : Set Y, IsOpen O ∧ p.fst ∈ O ∧ ∃ c, p.snd < c ∧ box D O c ⊆ U := by
  constructor
  · intro h
    obtain ⟨V, hV, hVo, hp⟩ := mem_nhds_iff.mp h
    obtain ⟨O, hO, hpO, c, hc, h⟩ := hVo p hp
    exact ⟨O, hO, hpO, c, hc, h.trans hV⟩
  · rintro ⟨O, hO, hpO, c, hc, h⟩
    exact mem_of_superset ((isOpen_box hO c).mem_nhds ⟨hpO, hc⟩) h

theorem isOpen_snd_lt (c : C) : IsOpen {p : Cyl D | p.snd < c} := by
  simpa [box] using isOpen_box (D := D) isOpen_univ c

theorem continuous_fst : Continuous (Cyl.fst : Cyl D → Y) := by
  refine continuous_def.mpr fun O hO p hp ↦ ?_
  obtain ⟨c, hc⟩ := exists_gt p.snd
  exact ⟨O, hO, hp, c, hc, fun q hq ↦ hq.1⟩

/-! ### Core-compactness -/

theorem coreCompactSpace [LocallyCompactSpace Y] [DenselyOrdered C]
    (hD : ∀ y a b, a < b → ∃ t ∈ D y, a ≤ t ∧ t < b) : CoreCompactSpace (Cyl D) where
  exists_wayBelowOpen U hU p hp := by
    classical
    obtain ⟨O, hO, hpO, c, hc, h⟩ := hU p hp
    obtain ⟨N, hN, hNO, hNc⟩ := local_compact_nhds (hO.mem_nhds hpO)
    obtain ⟨d, hpd, hdc⟩ := exists_between hc
    refine ⟨box D (interior N) d, isOpen_box isOpen_interior d,
      ⟨mem_interior_iff_mem_nhds.mpr hN, hpd⟩, ?_, fun 𝒰 h𝒰 hU𝒰 ↦ ?_⟩
    · exact fun q hq ↦ h ⟨hNO (interior_subset hq.1), hq.2.trans hdc⟩
    have key : ∀ y ∈ N, ∃ (O' : Set Y) (W : Set (Cyl D)), IsOpen O' ∧ y ∈ O' ∧ W ∈ 𝒰 ∧
        box D O' d ⊆ W := by
      intro y hy
      obtain ⟨t, ht, hdt, htc⟩ := hD y d c hdc
      obtain ⟨W, hW, hyW⟩ := hU𝒰 (h (show (⟨y, t, ht⟩ : Cyl D) ∈ box D O c from ⟨hNO hy, htc⟩))
      obtain ⟨O', hO', hyO', c', hc', h'⟩ := h𝒰 W hW _ hyW
      exact ⟨O', W, hO', hyO', hW, fun q hq ↦ h' ⟨hq.1, hq.2.trans (hdt.trans_lt hc')⟩⟩
    choose! O' W hO' hyO' hW h' using key
    obtain ⟨F, hNF⟩ := hNc.elim_nhds_subcover' (fun y _ ↦ O' y)
      fun y hy ↦ (hO' y hy).mem_nhds (hyO' y hy)
    refine ⟨(fun y : N ↦ W y) '' (F : Set N), ?_, F.finite_toSet.image _, fun q hq ↦ ?_⟩
    · rintro _ ⟨y, _, rfl⟩
      exact hW y y.property
    · obtain ⟨y, hy, hqy⟩ := mem_iUnion₂.mp (hNF (interior_subset hq.1))
      exact ⟨W y, ⟨y, hy, rfl⟩, h' y y.property ⟨hqy, hq.2⟩⟩

/-! ### Compact neighbourhoods -/

/-- Codes for functions from open subsets of the base to the linear order. -/
abbrev Code (C : Type) : Type := ℕ × C × (ℕ → C) × (ℕ → Set ℕ)

omit [LinearOrder C] [NoMaxOrder C] in
theorem mk_code_le (hC : Cardinal.mk C ≤ Cardinal.continuum) :
    Cardinal.mk (Code C) ≤ Cardinal.continuum := by
  have h1 : Cardinal.mk (ℕ → C) ≤ Cardinal.continuum := by
    rw [← Cardinal.power_def, Cardinal.mk_nat, ← Cardinal.continuum_power_aleph0]
    exact Cardinal.power_le_power_right hC
  have h2 : Cardinal.mk (ℕ → Set ℕ) ≤ Cardinal.continuum := by
    simp [Cardinal.mk_set]
  simp only [Code, Cardinal.mk_prod, Cardinal.lift_id]
  refine Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum ?_ ?_
  · exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_le_continuum
  refine Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum hC ?_
  exact Cardinal.mul_le_of_le Cardinal.aleph0_le_continuum h1 h2

open Classical in
/-- The function given by a code, relative to a sequence of basic open sets. -/
def decode (B : ℕ → Set Y) (k : Code C) (y : Y) : C :=
  if h : ∃ t < k.2.1, ∀ n, k.2.2.1 n ≤ t ↔ ∀ i ∈ k.2.2.2 n, y ∉ B i then h.choose else k.2.1

omit [TopologicalSpace Y] [NoMaxOrder C] in
theorem decode_eq {B : ℕ → Set Y} {k : Code C} {y : Y} {t : C} (ht : t < k.2.1)
    (h : ∀ n, k.2.2.1 n ≤ t ↔ ∀ i ∈ k.2.2.2 n, y ∉ B i)
    (hk : ∀ s t, s < t → t < k.2.1 → ∃ n, s < k.2.2.1 n ∧ k.2.2.1 n ≤ t) :
    decode B k y = t := by
  have h1 : ∃ t < k.2.1, ∀ n, k.2.2.1 n ≤ t ↔ ∀ i ∈ k.2.2.2 n, y ∉ B i := ⟨t, ht, h⟩
  rw [decode, dite_eq_left h1]
  obtain ⟨h2, h3⟩ := h1.choose_spec
  rcases lt_trichotomy h1.choose t with hlt | heq | hlt
  · obtain ⟨n, hn, hn'⟩ := hk _ _ hlt ht
    exact absurd ((h3 n).mpr ((h n).mp hn')) hn.not_ge
  · exact heq
  · obtain ⟨n, hn, hn'⟩ := hk _ _ hlt h2
    exact absurd ((h n).mpr ((h3 n).mp hn')) hn.not_ge

theorem exists_code [T2Space Y] {B : ℕ → Set Y} (hB : IsTopologicalBasis (range B))
    (hD : ∀ y a b, a < b → ∃ t ∈ D y, a ≤ t ∧ t < b)
    (hC : ∀ c : C, ∃ e : ℕ → C, ∀ s t, s < t → t < c → ∃ n, s < e n ∧ e n ≤ t)
    {K : Set (Cyl D)} (hK : IsCompact K) {p : Cyl D} (hp : K ∈ 𝓝 p) :
    ∃ k : Code C, p.fst ∈ B k.1 ∧ ∀ y ∈ B k.1, decode B k y ∈ D y := by
  classical
  obtain ⟨O, hO, hpO, c₀, hc₀, h⟩ := mem_nhds_iff'.mp hp
  obtain ⟨_, ⟨i, rfl⟩, hpi, hi⟩ := hB.exists_subset_of_mem_open hpO hO
  -- a bound
  obtain ⟨c, hc⟩ : ∃ c, K ⊆ {q | q.snd < c} := by
    have : Nonempty C := ⟨p.snd⟩
    refine hK.elim_directed_cover (fun c : C ↦ {q : Cyl D | q.snd < c}) isOpen_snd_lt
      (fun q _ ↦ ?_) ?_
    · obtain ⟨c, hc⟩ := exists_gt q.snd
      exact mem_iUnion.mpr ⟨c, hc⟩
    · exact directed_of_isDirected_le fun a b hab q hq ↦ lt_of_lt_of_le hq hab
  obtain ⟨e, he⟩ := hC c
  -- the greatest elements of the fibres
  have hmax : ∀ y ∈ B i, ∃ q ∈ K, q.fst = y ∧ ∀ q' ∈ K, q'.fst = y → q'.snd ≤ q.snd := by
    intro y hy
    obtain ⟨t, ht, -, htc⟩ := hD y _ _ hc₀
    have hKy : IsCompact (K ∩ Cyl.fst ⁻¹' {y}) :=
      hK.inter_right (isClosed_singleton.preimage continuous_fst)
    have h0 : (⟨y, t, ht⟩ : Cyl D) ∈ K ∩ Cyl.fst ⁻¹' {y} := ⟨h ⟨hi hy, htc⟩, rfl⟩
    by_contra! hn
    have : Nonempty (K ∩ Cyl.fst ⁻¹' {y} : Set (Cyl D)) := ⟨_, h0⟩
    have h1 : ∃ q : (K ∩ Cyl.fst ⁻¹' {y} : Set (Cyl D)),
        K ∩ Cyl.fst ⁻¹' {y} ⊆ {q' : Cyl D | q'.snd < q.val.snd} := by
      refine hKy.elim_directed_cover _ (fun q ↦ isOpen_snd_lt _) (fun q hq ↦ ?_) ?_
      · obtain ⟨q', hq', hy', hlt⟩ := hn q hq.1 hq.2
        exact mem_iUnion.mpr ⟨⟨q', hq', hy'⟩, hlt⟩
      · intro a b
        rcases le_total a.val.snd b.val.snd with hab | hab
        · exact ⟨b, fun q hq ↦ lt_of_lt_of_le hq hab, Subset.rfl⟩
        · exact ⟨a, Subset.rfl, fun q hq ↦ lt_of_lt_of_le hq hab⟩
    obtain ⟨⟨q, hq⟩, hq'⟩ := h1
    exact lt_irrefl _ (hq' hq)
  -- the closed sets
  have hF (n : ℕ) : IsClosed (Cyl.fst '' (K ∩ {q : Cyl D | e n ≤ q.snd})) := by
    refine ((hK.inter_right ?_).image continuous_fst).isClosed
    have := (isOpen_snd_lt (D := D) (e n)).isClosed_compl
    simpa [compl_def] using this
  have hS (n : ℕ) : ∃ S : Set ℕ, ∀ y, y ∈ Cyl.fst '' (K ∩ {q : Cyl D | e n ≤ q.snd}) ↔
      ∀ j ∈ S, y ∉ B j := by
    refine ⟨{j | B j ⊆ (Cyl.fst '' (K ∩ {q : Cyl D | e n ≤ q.snd}))ᶜ}, fun y ↦
      ⟨fun hy j hj hyj ↦ hj hyj hy, fun hy ↦ ?_⟩⟩
    by_contra hn
    obtain ⟨_, ⟨j, rfl⟩, hyj, hj⟩ := hB.exists_subset_of_mem_open hn (hF n).isOpen_compl
    exact hy j hj hyj
  choose S hS using hS
  refine ⟨(i, c, e, S), hpi, fun y hy ↦ ?_⟩
  obtain ⟨q, hq, rfl, hq'⟩ := hmax y hy
  rw [decode_eq (t := q.snd) (hc hq) (fun n ↦ ?_) he]
  · exact q.mem
  · change e n ≤ q.snd ↔ ∀ j ∈ S n, q.fst ∉ B j
    rw [← hS n]
    exact ⟨fun hn ↦ ⟨q, ⟨hq, hn⟩, rfl⟩, fun ⟨q', ⟨h1, h2⟩, h3⟩ ↦ le_trans h2 (hq' q' h1 h3)⟩

/-- If the sets `D y` avoid all coded functions then no point has a compact neighbourhood. -/
theorem not_mem_nhds_of_isCompact [T2Space Y] {B : ℕ → Set Y} (hB : IsTopologicalBasis (range B))
    (hD : ∀ y a b, a < b → ∃ t ∈ D y, a ≤ t ∧ t < b)
    (hC : ∀ c : C, ∃ e : ℕ → C, ∀ s t, s < t → t < c → ∃ n, s < e n ∧ e n ≤ t)
    (h : ∀ k : Code C, (B k.1).Nonempty → ∃ y ∈ B k.1, decode B k y ∉ D y)
    {K : Set (Cyl D)} (hK : IsCompact K) (p : Cyl D) : K ∉ 𝓝 p := by
  intro hp
  obtain ⟨k, hk, hk'⟩ := exists_code hB hD hC hK hp
  obtain ⟨y, hy, hy'⟩ := h k ⟨_, hk⟩
  exact hy' (hk' y hy)

theorem not_weaklyLocallyCompactSpace [T2Space Y] [Nonempty (Cyl D)] {B : ℕ → Set Y}
    (hB : IsTopologicalBasis (range B))
    (hD : ∀ y a b, a < b → ∃ t ∈ D y, a ≤ t ∧ t < b)
    (hC : ∀ c : C, ∃ e : ℕ → C, ∀ s t, s < t → t < c → ∃ n, s < e n ∧ e n ≤ t)
    (h : ∀ k : Code C, (B k.1).Nonempty → ∃ y ∈ B k.1, decode B k y ∉ D y) :
    ¬ WeaklyLocallyCompactSpace (Cyl D) := by
  intro hw
  obtain ⟨p⟩ := ‹Nonempty (Cyl D)›
  obtain ⟨K, hK, hp⟩ := exists_compact_mem_nhds p
  exact not_mem_nhds_of_isCompact hB hD hC h hK p hp

/-! ### Sequential compactness -/

theorem seqCompactSpace [SeqCompactSpace Y]
    (hD : ∀ y a b, a < b → ∃ t ∈ D y, a ≤ t ∧ t < b)
    (hC : ∀ u : ℕ → C, ∃ c, ∀ n, u n ≤ c) : SeqCompactSpace (Cyl D) where
  isSeqCompact_univ u _ := by
    obtain ⟨y, -, φ, hφ, hy⟩ := isSeqCompact_univ (X := Y) (x := fun n ↦ (u n).fst)
      fun _ ↦ mem_univ _
    obtain ⟨c, hc⟩ := hC fun n ↦ (u n).snd
    obtain ⟨d, hd⟩ := exists_gt c
    obtain ⟨t, ht, hct, -⟩ := hD y c d hd
    refine ⟨⟨y, t, ht⟩, mem_univ _, φ, hφ, fun U hU ↦ ?_⟩
    obtain ⟨O, hO, hyO, c', hc', h⟩ := mem_nhds_iff'.mp hU
    have h1 : ∀ᶠ n in atTop, (u (φ n)).fst ∈ O := hy (hO.mem_nhds hyO)
    refine Filter.mem_map.mpr ?_
    filter_upwards [h1] with n hn
    exact h ⟨hn, ((hc _).trans hct).trans_lt hc'⟩

end TopologyByExample.OpenProblems.Resolved.LowerCylinder
