/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.MetricSpace.PiNat
import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# Open compact maps do not preserve γ-spaces, quasi-metrizability or orthobases

Let `Y` consist of the sequences `x : ℕ → ℕ`, and for each finite string `s` a sequence `q s j`
of isolated points converging to a point `p s`. The `n`-th neighbourhood of `x` contains, for
`m ≥ n`, the point `p (x↾m)` and the points `q (x↾m) j` with `j ≥ x m`. By the Baire category
theorem `Y` is not a γ-space and has no orthobase. Split each `p s` into a sequence `mid s k`
with limit `lim s`, and let the neighbourhoods of `x` use only the point `mid (x↾m) (x m)`. The
resulting space has a transitive neighbourhood system, so it is quasi-metrizable, and this system
is an orthobase. The projection is continuous and open, and its fibres are compact.

That open compact maps do not preserve quasi-metrizability of Moore spaces is due to J. Kofner,
Rocky Mountain J. Math. 12 (1982) 107–112; the example here is a different one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.OpenCompact

open PearlTopologyProceedings1

/-- The initial segment of length `m`. -/
private def cut (x : ℕ → ℕ) (m : ℕ) : List ℕ := (List.range m).map x

private theorem cut_eq {x y : ℕ → ℕ} {m n : ℕ} :
    cut x m = cut y n ↔ m = n ∧ ∀ i < m, x i = y i := by
  constructor
  · intro h
    have hmn : m = n := by simpa [cut] using congrArg List.length h
    subst hmn
    exact ⟨rfl, fun i hi ↦ List.map_inj_left.mp h i (List.mem_range.mpr hi)⟩
  · rintro ⟨rfl, h⟩
    exact List.map_inj_left.mpr fun i hi ↦ h i (List.mem_range.mp hi)

private theorem exists_cut_ne {x y : ℕ → ℕ} (h : x ≠ y) :
    ∃ n, ∀ m ≥ n, ∀ k, cut x m ≠ cut y k := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  exact ⟨i + 1, fun m hm k he ↦ hi ((cut_eq.mp he).2 i hm)⟩

/-! ### The image -/

/-- The points of the image. -/
private inductive Y
  | a (x : ℕ → ℕ)
  | p (s : List ℕ)
  | q (s : List ℕ) (j : ℕ)

/-- Basic neighbourhoods in the image. -/
private def gY (n : ℕ) : Y → Set Y
  | .a x => {z | match z with
    | .a y => y = x
    | .p s => ∃ m ≥ n, s = cut x m
    | .q s j => ∃ m ≥ n, s = cut x m ∧ x m ≤ j}
  | .p s => {z | match z with
    | .a _ => False
    | .p t => t = s
    | .q t j => t = s ∧ n ≤ j}
  | .q s j => {.q s j}

private def SY : NbhdSystem Y where
  g := gY
  self n z := by
    cases z with
    | a x => exact rfl
    | p s => exact rfl
    | q s j => exact rfl
  anti z m n h := by
    cases z with
    | a x =>
      rintro (y | s | ⟨s, j⟩) hw
      · exact hw
      · obtain ⟨k, hk, hs⟩ := hw
        exact ⟨k, h.trans hk, hs⟩
      · obtain ⟨k, hk, hs⟩ := hw
        exact ⟨k, h.trans hk, hs⟩
    | p s =>
      rintro (y | t | ⟨t, j⟩) hw
      · exact hw
      · exact hw
      · exact ⟨hw.1, h.trans hw.2⟩
    | q s j => exact Subset.rfl
  nbhd n z w hw := by
    cases z with
    | a x =>
      cases w with
      | a y =>
        obtain rfl : y = x := hw
        exact ⟨n, Subset.rfl⟩
      | p s =>
        obtain ⟨m, hm, rfl⟩ := hw
        refine ⟨x m, ?_⟩
        rintro (y | t | ⟨t, j⟩) hv
        · exact hv.elim
        · exact ⟨m, hm, hv⟩
        · exact ⟨m, hm, hv⟩
      | q s j => exact ⟨0, singleton_subset_iff.mpr hw⟩
    | p s =>
      cases w with
      | a y => exact hw.elim
      | p t =>
        obtain rfl : t = s := hw
        exact ⟨n, Subset.rfl⟩
      | q t j => exact ⟨0, singleton_subset_iff.mpr hw⟩
    | q s j =>
      cases hw
      exact ⟨0, Subset.rfl⟩

private instance : TopologicalSpace Y := SY.topology

private instance : SY.Compatible := ⟨rfl⟩

private theorem Y_t1 : T1Space Y := by
  refine SY.t1Space fun z w hzw ↦ ?_
  cases z with
  | a x =>
    cases w with
    | a y => exact ⟨0, fun h ↦ hzw (congrArg Y.a (show y = x from h).symm)⟩
    | p s =>
      refine ⟨s.length + 1, fun ⟨m, hm, h⟩ ↦ ?_⟩
      have := congrArg List.length h
      simp only [cut, List.length_map, List.length_range] at this
      omega
    | q s j =>
      refine ⟨s.length + 1, fun ⟨m, hm, h, _⟩ ↦ ?_⟩
      have := congrArg List.length h
      simp only [cut, List.length_map, List.length_range] at this
      omega
  | p s =>
    cases w with
    | a y => exact ⟨0, id⟩
    | p t => exact ⟨0, fun h ↦ hzw (congrArg Y.p (show t = s from h).symm)⟩
    | q t j => exact ⟨j + 1, fun h ↦ absurd h.2 (by omega)⟩
  | q s j => exact ⟨0, fun h ↦ hzw h.symm⟩

private theorem Y_regular : RegularSpace Y := by
  refine SY.regularSpace fun n z w hw ↦ ?_
  have key (n : ℕ) (x : ℕ → ℕ) (s : List ℕ) (hw : Y.p s ∉ gY n (.a x)) :
      Disjoint (gY 0 (.p s)) (gY n (.a x)) := by
    rw [Set.disjoint_left]
    rintro (y | t | ⟨t, j⟩) h1 h2
    · exact h1
    · obtain rfl : t = s := h1
      exact hw h2
    · obtain ⟨rfl, -⟩ := h1
      obtain ⟨m, hm, h, -⟩ := h2
      exact hw ⟨m, hm, h⟩
  cases w with
  | q t j => exact ⟨0, disjoint_singleton_left.mpr hw⟩
  | p t =>
    cases z with
    | a x => exact ⟨0, key n x t hw⟩
    | p s =>
      refine ⟨0, Set.disjoint_left.mpr ?_⟩
      rintro (y | u | ⟨u, j⟩) h1 h2
      · exact h1
      · exact hw ((show u = t from h1).symm.trans h2)
      · exact hw (h1.1.symm.trans h2.1)
    | q s j =>
      refine ⟨j + 1, disjoint_singleton_right.mpr fun h ↦ absurd h.2 (by omega)⟩
  | a y =>
    cases z with
    | a x =>
      obtain ⟨k, hk⟩ := exists_cut_ne (show y ≠ x from hw)
      refine ⟨k, Set.disjoint_left.mpr ?_⟩
      rintro (v | u | ⟨u, j⟩) h1 h2
      · exact hw ((show v = y from h1).symm.trans h2)
      · obtain ⟨m, hm, h⟩ := h1
        obtain ⟨l, -, h'⟩ := h2
        exact hk m hm l (h.symm.trans h')
      · obtain ⟨m, hm, h, -⟩ := h1
        obtain ⟨l, -, h', -⟩ := h2
        exact hk m hm l (h.symm.trans h')
    | p s =>
      refine ⟨s.length + 1, Set.disjoint_left.mpr ?_⟩
      have aux (m : ℕ) (hm : m ≥ s.length + 1) (h : s = cut y m) : False := by
        have := congrArg List.length h
        simp only [cut, List.length_map, List.length_range] at this
        omega
      rintro (v | u | ⟨u, j⟩) h1 h2
      · exact h2
      · obtain ⟨m, hm, h⟩ := h1
        exact aux m hm ((show u = s from h2) ▸ h)
      · obtain ⟨m, hm, h, -⟩ := h1
        exact aux m hm (h2.1 ▸ h)
    | q s j =>
      refine ⟨s.length + 1, disjoint_singleton_right.mpr ?_⟩
      rintro ⟨m, hm, h, -⟩
      have := congrArg List.length h
      simp only [cut, List.length_map, List.length_range] at this
      omega

/-- For every countable labelling of the sequences and every choice of neighbourhoods some `p s`
lies in the chosen neighbourhoods of many sequences with one label, so many that the largest
neighbourhoods of these do not meet in a neighbourhood of `p s`. -/
private theorem exists_bad (h : (ℕ → ℕ) → ℕ) (l : (ℕ → ℕ) → ℕ) : ∃ (c : ℕ) (s : List ℕ),
    ∀ U : Set Y, IsOpen U → Y.p s ∈ U →
      (∀ x, l x = c → Y.p s ∈ gY (h x) (.a x) → U ⊆ gY 0 (.a x)) → False := by
  have hcov : ⋃ i : ℕ × ℕ, closure {x : ℕ → ℕ | (h x, l x) = i} = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨(h x, l x), subset_closure rfl⟩
  obtain ⟨⟨n, c⟩, x₀, hx₀⟩ := nonempty_interior_of_iUnion_of_closed
    (fun _ ↦ isClosed_closure) hcov
  obtain ⟨V, hV, hVo, hxV⟩ := mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx₀)
  obtain ⟨_, ⟨y, N, rfl⟩, hy, hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ ↦ ℕ)).exists_subset_of_mem_open hxV hVo
  have hN : PiNat.cylinder x₀ N ⊆ V := by rwa [← PiNat.mem_cylinder_iff_eq.mp hy] at hsub
  let m := max N n
  refine ⟨c, cut x₀ m, fun U hU hp hsub ↦ ?_⟩
  obtain ⟨j, hj⟩ := SY.isOpen_iff.mp hU _ hp
  let x' := Function.update x₀ m (j + 1)
  have hx' : x' ∈ closure {x | (h x, l x) = (n, c)} := by
    refine hV (hN fun i hi ↦ Function.update_of_ne ?_ _ _)
    exact (hi.trans_le (le_max_left _ _)).ne
  obtain ⟨x, hx, hxl⟩ := mem_closure_iff.mp hx' _
    (PiNat.isOpen_cylinder (fun _ ↦ ℕ) x' (m + 1)) (PiNat.self_mem_cylinder x' (m + 1))
  have hlow (i : ℕ) (hi : i < m) : x₀ i = x i := by
    rw [hx i (hi.trans (Nat.lt_succ_self m))]
    exact (Function.update_of_ne hi.ne _ _).symm
  have hval : x m = j + 1 := by
    rw [hx m (Nat.lt_succ_self m)]
    exact Function.update_self _ _ _
  obtain ⟨hhx, hlx⟩ := Prod.mk.inj hxl
  have hmem : Y.q (cut x₀ m) j ∈ U := hj ⟨rfl, le_rfl⟩
  obtain ⟨k, -, he, hk⟩ := hsub x hlx
    (show ∃ k ≥ h x, cut x₀ m = cut x k from
      ⟨m, hhx ▸ le_max_right _ _, cut_eq.mpr ⟨rfl, hlow⟩⟩) hmem
  obtain ⟨rfl, -⟩ := cut_eq.mp he
  omega

private theorem Y_not_gamma : ¬ IsGammaTopSpace Y := by
  rintro ⟨g, hg, hb, hγ⟩
  choose n hn using fun x ↦ hb (.a x) _ (SY.isOpen 0 (.a x)) (SY.self 0 (.a x))
  choose m hm using fun x ↦ hγ (.a x) (n x)
  choose h hh using fun x ↦ SY.isOpen_iff.mp (hg (m x) (.a x)).1 _ (hg (m x) (.a x)).2
  obtain ⟨c, s, hbad⟩ := exists_bad h m
  refine hbad (g c (.p s)) (hg _ _).1 (hg _ _).2 fun x hx hp ↦ ?_
  subst hx
  exact (hm x _ (hh x hp)).trans (hn x)

private theorem Y_no_orthobase : ¬ HasOrthobase Y := by
  rintro ⟨B, hB, ho⟩
  choose V hVB hxV hV using fun x ↦ hB.exists_subset_of_mem_open (SY.self 0 (.a x))
    (SY.isOpen 0 (.a x))
  choose h hh using fun x ↦ SY.isOpen_iff.mp (hB.isOpen (hVB x)) _ (hxV x)
  obtain ⟨c, s, hbad⟩ := exists_bad h fun _ ↦ 0
  let H : Set (Set Y) := V '' {x | 0 = c ∧ Y.p s ∈ gY (h x) (.a x)}
  have hp : Y.p s ∈ ⋂₀ H := by
    rintro _ ⟨x, hx, rfl⟩
    exact hh x hx.2
  rcases ho H (by rintro _ ⟨x, -, rfl⟩; exact hVB x) with hopen | ⟨y, hy, hsmall⟩
  · exact hbad _ hopen hp fun x hx hpx ↦
      (sInter_subset_of_mem (show V x ∈ H from ⟨x, ⟨hx, hpx⟩, rfl⟩)).trans (hV x)
  · obtain rfl : Y.p s = y := by rwa [hy] at hp
    obtain ⟨_, ⟨x, -, rfl⟩, hsub⟩ := hsmall _ (SY.isOpen 0 (.p s)) (SY.self 0 _)
    exact hsub (hxV x)

/-! ### The domain -/

/-- The points of the domain. -/
private inductive X
  | a (x : ℕ → ℕ)
  | lim (s : List ℕ)
  | mid (s : List ℕ) (k : ℕ)
  | iso (s : List ℕ) (k i : ℕ)

/-- Basic neighbourhoods in the domain. -/
private def gX (n : ℕ) : X → Set X
  | .a x => {z | match z with
    | .a y => y = x
    | .lim _ => False
    | .mid s k => ∃ m ≥ n, s = cut x m ∧ k = x m
    | .iso s k _ => ∃ m ≥ n, s = cut x m ∧ k = x m}
  | .lim s => {z | match z with
    | .a _ => False
    | .lim t => t = s
    | .mid t k => t = s ∧ n ≤ k
    | .iso t k _ => t = s ∧ n ≤ k}
  | .mid s k => {z | match z with
    | .a _ => False
    | .lim _ => False
    | .mid t l => t = s ∧ l = k
    | .iso t l i => t = s ∧ l = k ∧ n ≤ i}
  | .iso s k i => {.iso s k i}

private theorem gX_self (n : ℕ) (z : X) : z ∈ gX n z := by
  cases z with
  | a x => exact rfl
  | lim s => exact rfl
  | mid s k => exact ⟨rfl, rfl⟩
  | iso s k i => exact rfl

private theorem gX_anti (z : X) : Antitone fun n ↦ gX n z := by
  intro m n h
  cases z with
  | a x =>
    rintro (y | s | ⟨s, k⟩ | ⟨s, k, i⟩) hw
    · exact hw
    · exact hw
    · exact hw.imp fun l hl ↦ ⟨h.trans hl.1, hl.2⟩
    · exact hw.imp fun l hl ↦ ⟨h.trans hl.1, hl.2⟩
  | lim s =>
    rintro (y | t | ⟨t, k⟩ | ⟨t, k, i⟩) hw
    · exact hw
    · exact hw
    · exact ⟨hw.1, h.trans hw.2⟩
    · exact ⟨hw.1, h.trans hw.2⟩
  | mid s k =>
    rintro (y | t | ⟨t, l⟩ | ⟨t, l, i⟩) hw
    · exact hw
    · exact hw
    · exact hw
    · exact ⟨hw.1, hw.2.1, h.trans hw.2.2⟩
  | iso s k i => exact Subset.rfl

/-- A basic set containing a point is a basic set of that point or contains all of these. -/
private theorem gX_cases {n : ℕ} {z w : X} (hw : w ∈ gX n z) :
    gX n z = gX n w ∨ gX 0 w ⊆ gX n z := by
  cases w with
  | iso s k i => exact Or.inr (singleton_subset_iff.mpr hw)
  | a y =>
    cases z with
    | a x => exact Or.inl (by rw [show y = x from hw])
    | lim s => exact hw.elim
    | mid s k => exact hw.elim
    | iso s k i => cases hw
  | lim t =>
    cases z with
    | a x => exact hw.elim
    | lim s => exact Or.inl (by rw [show t = s from hw])
    | mid s k => exact hw.elim
    | iso s k i => cases hw
  | mid t l =>
    cases z with
    | a x =>
      right
      rintro (y | u | ⟨u, k⟩ | ⟨u, k, i⟩) hv
      · exact hv.elim
      · exact hv.elim
      · obtain ⟨rfl, rfl⟩ := hv
        exact hw
      · obtain ⟨rfl, rfl, -⟩ := hv
        exact hw
    | lim s =>
      right
      rintro (y | u | ⟨u, k⟩ | ⟨u, k, i⟩) hv
      · exact hv
      · exact hv.elim
      · obtain ⟨rfl, rfl⟩ := hv
        exact hw
      · obtain ⟨rfl, rfl, -⟩ := hv
        exact hw
    | mid s k =>
      obtain ⟨rfl, rfl⟩ := hw
      exact Or.inl rfl
    | iso s k i => cases hw

private theorem gX_trans {n : ℕ} {z w : X} (hw : w ∈ gX n z) : gX n w ⊆ gX n z :=
  (gX_cases hw).elim (fun h ↦ h.ge) fun h ↦ (gX_anti w (Nat.zero_le n)).trans h

private def SX : NbhdSystem X where
  g := gX
  self := gX_self
  anti := gX_anti
  nbhd n _ _ hw := ⟨n, gX_trans hw⟩

private instance : TopologicalSpace X := SX.topology

private instance : SX.Compatible := ⟨rfl⟩

private theorem X_t1 : T1Space X := by
  refine SX.t1Space fun z w hzw ↦ ?_
  have len {s : List ℕ} {x : ℕ → ℕ} {m : ℕ} (hm : m ≥ s.length + 1) (h : s = cut x m) :
      False := by
    have := congrArg List.length h
    simp only [cut, List.length_map, List.length_range] at this
    omega
  cases z with
  | a x =>
    cases w with
    | a y => exact ⟨0, fun h ↦ hzw (congrArg X.a (show y = x from h).symm)⟩
    | lim s => exact ⟨0, id⟩
    | mid s k => exact ⟨s.length + 1, fun ⟨_, hm, h, _⟩ ↦ len hm h⟩
    | iso s k i => exact ⟨s.length + 1, fun ⟨_, hm, h, _⟩ ↦ len hm h⟩
  | lim s =>
    cases w with
    | a y => exact ⟨0, id⟩
    | lim t => exact ⟨0, fun h ↦ hzw (congrArg X.lim (show t = s from h).symm)⟩
    | mid t k => exact ⟨k + 1, fun h ↦ absurd h.2 (by omega)⟩
    | iso t k i => exact ⟨k + 1, fun h ↦ absurd h.2 (by omega)⟩
  | mid s k =>
    cases w with
    | a y => exact ⟨0, id⟩
    | lim t => exact ⟨0, id⟩
    | mid t l => exact ⟨0, fun h ↦ hzw (by rw [h.1, h.2])⟩
    | iso t l i => exact ⟨i + 1, fun h ↦ absurd h.2.2 (by omega)⟩
  | iso s k i => exact ⟨0, fun h ↦ hzw h.symm⟩

/-- Basic sets of distinct points that do not contain each other's points are eventually
disjoint. -/
private theorem X_regular : RegularSpace X := by
  refine SX.regularSpace fun n z w hw ↦ ?_
  have len {s : List ℕ} {x : ℕ → ℕ} {m : ℕ} (hm : m ≥ s.length + 1) (h : s = cut x m) :
      False := by
    have := congrArg List.length h
    simp only [cut, List.length_map, List.length_range] at this
    omega
  cases w with
  | iso t l i => exact ⟨0, disjoint_singleton_left.mpr hw⟩
  | mid t l =>
    cases z with
    | iso s k i => exact ⟨i + 1, disjoint_singleton_right.mpr fun h ↦ absurd h.2.2 (by omega)⟩
    | a x =>
      refine ⟨0, Set.disjoint_left.mpr ?_⟩
      rintro (y | u | ⟨u, k⟩ | ⟨u, k, i⟩) h1 h2
      · exact h1
      · exact h1
      · obtain ⟨rfl, rfl⟩ := h1
        exact hw h2
      · obtain ⟨rfl, rfl, -⟩ := h1
        exact hw h2
    | lim s =>
      refine ⟨0, Set.disjoint_left.mpr ?_⟩
      rintro (y | u | ⟨u, k⟩ | ⟨u, k, i⟩) h1 h2
      · exact h1
      · exact h1
      · obtain ⟨rfl, rfl⟩ := h1
        exact hw h2
      · obtain ⟨rfl, rfl, -⟩ := h1
        exact hw h2
    | mid s k' =>
      refine ⟨0, Set.disjoint_left.mpr ?_⟩
      rintro (y | u | ⟨u, k⟩ | ⟨u, k, i⟩) h1 h2
      · exact h1
      · exact h1
      · obtain ⟨rfl, rfl⟩ := h1
        exact hw h2
      · obtain ⟨rfl, rfl, -⟩ := h1
        exact hw ⟨h2.1, h2.2.1⟩
  | lim t =>
    cases z with
    | iso s k i => exact ⟨k + 1, disjoint_singleton_right.mpr fun h ↦ absurd h.2 (by omega)⟩
    | a x =>
      refine ⟨x t.length + 1, Set.disjoint_left.mpr ?_⟩
      have aux {k m : ℕ} (hk : x t.length + 1 ≤ k) (h : t = cut x m) (h' : k = x m) : False := by
        have := congrArg List.length h
        simp only [cut, List.length_map, List.length_range] at this
        rw [this] at hk
        omega
      rintro (y | u | ⟨u, k⟩ | ⟨u, k, i⟩) h1 h2
      · exact h1
      · exact h2
      · obtain ⟨rfl, hk⟩ := h1
        obtain ⟨m, -, h, h'⟩ := h2
        exact aux hk h h'
      · obtain ⟨rfl, hk⟩ := h1
        obtain ⟨m, -, h, h'⟩ := h2
        exact aux hk h h'
    | lim s =>
      refine ⟨0, Set.disjoint_left.mpr ?_⟩
      rintro (y | u | ⟨u, k⟩ | ⟨u, k, i⟩) h1 h2
      · exact h1
      · exact hw ((show u = t from h1).symm.trans h2)
      · exact hw (h1.1.symm.trans h2.1)
      · exact hw (h1.1.symm.trans h2.1)
    | mid s k' =>
      refine ⟨k' + 1, Set.disjoint_left.mpr ?_⟩
      rintro (y | u | ⟨u, k⟩ | ⟨u, k, i⟩) h1 h2
      · exact h1
      · exact h2
      · have := h1.2
        have := h2.2
        omega
      · have := h1.2
        have := h2.2.1
        omega
  | a y =>
    cases z with
    | iso s k i =>
      exact ⟨s.length + 1, disjoint_singleton_right.mpr fun ⟨_, hm, h, _⟩ ↦ len hm h⟩
    | a x =>
      obtain ⟨k, hk⟩ := exists_cut_ne (show y ≠ x from hw)
      refine ⟨k, Set.disjoint_left.mpr ?_⟩
      rintro (v | u | ⟨u, j⟩ | ⟨u, j, i⟩) h1 h2
      · exact hw ((show v = y from h1).symm.trans h2)
      · exact h1
      · obtain ⟨m, hm, h, -⟩ := h1
        obtain ⟨l, -, h', -⟩ := h2
        exact hk m hm l (h.symm.trans h')
      · obtain ⟨m, hm, h, -⟩ := h1
        obtain ⟨l, -, h', -⟩ := h2
        exact hk m hm l (h.symm.trans h')
    | lim s =>
      refine ⟨s.length + 1, Set.disjoint_left.mpr ?_⟩
      rintro (v | u | ⟨u, j⟩ | ⟨u, j, i⟩) h1 h2
      · exact h2
      · exact h1
      · obtain ⟨m, hm, h, -⟩ := h1
        exact len hm (h2.1 ▸ h)
      · obtain ⟨m, hm, h, -⟩ := h1
        exact len hm (h2.1 ▸ h)
    | mid s k' =>
      refine ⟨s.length + 1, Set.disjoint_left.mpr ?_⟩
      rintro (v | u | ⟨u, j⟩ | ⟨u, j, i⟩) h1 h2
      · exact h2
      · exact h2
      · obtain ⟨m, hm, h, -⟩ := h1
        exact len hm (h2.1 ▸ h)
      · obtain ⟨m, hm, h, -⟩ := h1
        exact len hm (h2.1 ▸ h)

private theorem X_quasi : IsQuasiMetrizable X := by
  refine ⟨gX, fun n x ↦ ⟨SX.isOpen n x, gX_self n x⟩, fun x U hU hx ↦ SX.isOpen_iff.mp hU x hx,
    fun x n y hy ↦ (gX_trans hy).trans (gX_anti x (Nat.le_succ n))⟩

private theorem gamma_of_quasi {T : Type} [TopologicalSpace T] (h : IsQuasiMetrizable T) :
    IsGammaTopSpace T := by
  obtain ⟨g, h1, h2, h3⟩ := h
  exact ⟨g, h1, h2, fun x n ↦ ⟨n + 1, h3 x n⟩⟩

private theorem X_orthobase : HasOrthobase X := by
  refine ⟨_, SX.isTopologicalBasis, fun H hH ↦ ?_⟩
  by_cases hs : ∃ p ∈ ⋂₀ H, ∀ N, ∃ n ≥ N, gX n p ∈ H
  · obtain ⟨p, hp, hsmall⟩ := hs
    have hin (U : Set X) (hU : IsOpen U) (hpU : p ∈ U) : ∃ V ∈ H, V ⊆ U := by
      obtain ⟨N, hN⟩ := SX.isOpen_iff.mp hU p hpU
      obtain ⟨n, hn, hnH⟩ := hsmall N
      exact ⟨_, hnH, (gX_anti p hn).trans hN⟩
    refine Or.inr ⟨p, subset_antisymm (fun w hw ↦ ?_) (singleton_subset_iff.mpr hp), hin⟩
    by_contra hne
    have := X_t1
    obtain ⟨V, hVH, hV⟩ := hin {w}ᶜ isClosed_singleton.isOpen_compl fun h ↦ hne h.symm
    exact hV (hw V hVH) rfl
  · push Not at hs
    refine Or.inl (SX.isOpen_iff.mpr fun p hp ↦ ?_)
    obtain ⟨N, hN⟩ := hs p hp
    refine ⟨N, subset_sInter fun V hV ↦ ?_⟩
    obtain ⟨n, z, rfl⟩ := hH hV
    rcases gX_cases (hp _ hV) with h | h
    · have hn : n < N := by
        by_contra hn
        exact hN n (not_lt.mp hn) (h ▸ hV)
      exact (gX_anti p hn.le).trans h.ge
    · exact (gX_anti p (Nat.zero_le N)).trans h

/-! ### The map -/

/-- Forget the splitting. -/
private def f : X → Y
  | .a x => .a x
  | .lim s => .p s
  | .mid s _ => .p s
  | .iso s k i => .q s (k + i)

private theorem f_continuous : Continuous f := by
  refine continuous_def.mpr fun U hU ↦ SX.isOpen_iff.mpr fun z hz ↦ ?_
  obtain ⟨n, hn⟩ := SY.isOpen_iff.mp hU _ hz
  refine ⟨n, fun w hw ↦ hn ?_⟩
  cases z with
  | a x =>
    cases w with
    | a y => exact hw
    | lim s => exact hw.elim
    | mid s k =>
      obtain ⟨m, hm, h, -⟩ := hw
      exact ⟨m, hm, h⟩
    | iso s k i =>
      obtain ⟨m, hm, h, rfl⟩ := hw
      exact ⟨m, hm, h, Nat.le_add_right _ _⟩
  | lim s =>
    cases w with
    | a y => exact hw.elim
    | lim t => exact hw
    | mid t k => exact hw.1
    | iso t k i => exact ⟨hw.1, hw.2.trans (Nat.le_add_right _ _)⟩
  | mid s k =>
    cases w with
    | a y => exact hw.elim
    | lim t => exact hw.elim
    | mid t l => exact hw.1
    | iso t l i => exact ⟨hw.1, hw.2.2.trans (Nat.le_add_left _ _)⟩
  | iso s k i =>
    cases hw
    exact rfl

private theorem f_open : IsOpenMap f := by
  intro U hU
  refine SY.isOpen_iff.mpr ?_
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨n, hn⟩ := SX.isOpen_iff.mp hU _ hz
  cases z with
  | a x =>
    refine ⟨n, ?_⟩
    rintro (y | s | ⟨s, j⟩) hw
    · exact ⟨.a y, hn hw, rfl⟩
    · obtain ⟨m, hm, h⟩ := hw
      exact ⟨.mid s (x m), hn ⟨m, hm, h, rfl⟩, rfl⟩
    · obtain ⟨m, hm, h, hj⟩ := hw
      exact ⟨.iso s (x m) (j - x m), hn ⟨m, hm, h, rfl⟩, by simp only [f, Nat.add_sub_cancel' hj]⟩
  | lim s =>
    refine ⟨n, ?_⟩
    rintro (y | t | ⟨t, j⟩) hw
    · exact hw.elim
    · exact ⟨.lim t, hn hw, rfl⟩
    · exact ⟨.iso t j 0, hn hw, rfl⟩
  | mid s k =>
    refine ⟨k + n, ?_⟩
    rintro (y | t | ⟨t, j⟩) hw
    · exact hw.elim
    · exact ⟨.mid t k, hn ⟨hw, rfl⟩, rfl⟩
    · have hj : k + n ≤ j := hw.2
      exact ⟨.iso t k (j - k), hn ⟨hw.1, rfl, by omega⟩,
        by simp only [f, Nat.add_sub_cancel' (show k ≤ j by omega)]⟩
  | iso s k i => exact ⟨0, singleton_subset_iff.mpr ⟨_, hz, rfl⟩⟩

private theorem f_surjective : Function.Surjective f := by
  rintro (x | s | ⟨s, j⟩)
  exacts [⟨.a x, rfl⟩, ⟨.lim s, rfl⟩, ⟨.iso s j 0, rfl⟩]

private theorem f_compact (y : Y) : IsCompact (f ⁻¹' {y}) := by
  cases y with
  | a x =>
    convert isCompact_singleton (x := X.a x)
    ext (y | s | ⟨s, k⟩ | ⟨s, k, i⟩) <;> simp [f]
  | q s j =>
    refine (((finite_Iic j).prod (finite_Iic j)).image
      fun t ↦ X.iso s t.1 t.2).subset ?_ |>.isCompact
    rintro (y | t | ⟨t, k⟩ | ⟨t, k, i⟩) hz
    · cases hz
    · cases hz
    · cases hz
    · obtain ⟨rfl, h⟩ := Y.q.inj hz
      exact ⟨(k, i), ⟨mem_Iic.mpr (by omega), mem_Iic.mpr (by omega)⟩, rfl⟩
  | p s =>
    have ht : Tendsto (X.mid s) atTop (𝓝 (.lim s)) :=
      (SX.hasBasis _).tendsto_right_iff.mpr fun n _ ↦
        eventually_atTop.mpr ⟨n, fun k hk ↦ ⟨rfl, hk⟩⟩
    convert ht.isCompact_insert_range
    ext (y | t | ⟨t, k⟩ | ⟨t, k, i⟩) <;> simp [f, eq_comm]

public section

/-- TBE-OP-4336: open compact maps between regular `T₁` spaces need not preserve γ-spaces. -/
theorem op4336 : ¬ PearlH03OpenCompactMapPreservesGammaSpace := fun h ↦
  Y_not_gamma (h X Y f X_regular X_t1 (gamma_of_quasi X_quasi) Y_regular Y_t1 f_continuous f_open
    f_surjective f_compact)

/-- TBE-OP-4338: open compact maps between regular `T₁` spaces need not preserve
quasi-metrizability. -/
theorem op4338 : ¬ PearlH03OpenCompactMapPreservesQuasiMetrizable := fun h ↦
  Y_not_gamma (gamma_of_quasi (h X Y f X_regular X_t1 X_quasi Y_regular Y_t1 f_continuous f_open
    f_surjective f_compact))

/-- TBE-OP-4337: open compact maps between regular `T₁` spaces need not preserve orthobases. -/
theorem op4337 : ¬ PearlH03OpenCompactMapPreservesOrthobase := fun h ↦
  Y_no_orthobase (h X Y f X_regular X_t1 X_orthobase Y_regular Y_t1 f_continuous f_open
    f_surjective f_compact)

end

end TopologyByExample.OpenProblems.Resolved.OpenCompact
