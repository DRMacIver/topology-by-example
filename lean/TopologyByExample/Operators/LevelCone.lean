/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Operators.CoreProductTransfers
import TopologyByExample.Theorems.SeparationVariants
public import Mathlib.Topology.Separation.Regular

/-!
# Levels and cones over them

In Roy's lattice space the points lie on lines, a neighbourhood of a point on an even line stays
on that line, and a neighbourhood of a point on an odd line meets the two adjacent lines. We
abstract the lines into a level function on a space, `LevelledSpace`, and put a further point above
all levels. Over a second factor `X` this gives the cone `LevelCone L X`, whose underlying set is
`X × L` with one more point, the apex. Its neighbourhoods contain everything above some level.

Moving down the levels one at a time shows that a continuous real function on the cone is constant.

## Main statements

* `TopologyByExample.LevelCone.stronglyConnectedSpace`.
* `TopologyByExample.LevelCone.t2Space_iff`, `t25Space_iff`, `semiregularSpace_iff`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- A space divided into levels. The part above an even level is open, the part above an odd level
is closed, points of odd levels are limits of points further up, and points of an even level are
limits of every open set that contains the part above it. -/
class LevelledSpace (L : Type*) [TopologicalSpace L] where
  /-- The level of a point. -/
  level : L → ℕ
  isOpen_even : ∀ n, IsOpen {y | 2 * n ≤ level y}
  isClosed_odd : ∀ n, IsClosed {y | 2 * n + 1 ≤ level y}
  climb : ∀ n y, level y = 2 * n + 1 → y ∈ closure {z | 2 * n + 2 ≤ level z}
  link : ∀ n y, level y = 2 * n → ∀ W, IsOpen W → {z | 2 * n + 1 ≤ level z} ⊆ W → y ∈ closure W
  exists_level : ∀ n, ∃ y, level y = n

open LevelledSpace

/-- The cone over `X` along the levels of `L`: the product `X × L` with an apex above all levels. -/
def LevelCone (L X : Type*) := Option (X × L)

namespace LevelCone

variable {L X : Type*}

/-- The apex. -/
def apex : LevelCone L X := none

/-- The points other than the apex. -/
def of (p : X × L) : LevelCone L X := some p

instance : Nonempty (LevelCone L X) := ⟨apex⟩

instance [Nonempty L] [Nonempty X] : Nontrivial (LevelCone L X) :=
  inferInstanceAs (Nontrivial (Option (X × L)))

theorem of_injective : Function.Injective (of : X × L → LevelCone L X) := Option.some_injective _

@[simp] theorem of_inj {p q : X × L} : (of p : LevelCone L X) = of q ↔ p = q :=
  of_injective.eq_iff

@[simp] theorem of_ne_apex (p : X × L) : (of p : LevelCone L X) ≠ apex := Option.some_ne_none _

@[simp] theorem apex_ne_of (p : X × L) : (apex : LevelCone L X) ≠ of p := (of_ne_apex p).symm

@[elab_as_elim, cases_eliminator]
theorem ind {motive : LevelCone L X → Prop} (apex : motive apex) (of : ∀ p, motive (of p)) :
    ∀ z, motive z
  | none => apex
  | some p => of p

theorem range_of : range (of : X × L → LevelCone L X) = {apex}ᶜ := by
  ext z
  cases z with
  | apex => simp
  | of p => simp

variable [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X]

instance : TopologicalSpace (LevelCone L X) where
  IsOpen U := IsOpen (of ⁻¹' U) ∧ (apex ∈ U → ∃ n, ∀ p : X × L, 2 * n ≤ level p.2 → of p ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨0, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨m, hm⟩ := hU.2 h.1
    obtain ⟨n, hn⟩ := hV.2 h.2
    exact ⟨max m n, fun p hp ↦ ⟨hm p (by omega), hn p (by omega)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨U, hU, h⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨n, hn⟩ := (hS U hU).2 h
      exact ⟨n, fun p hp ↦ ⟨U, hU, hn p hp⟩⟩

theorem isOpen_iff {U : Set (LevelCone L X)} : IsOpen U ↔
    IsOpen (of ⁻¹' U) ∧ (apex ∈ U → ∃ n, ∀ p : X × L, 2 * n ≤ level p.2 → of p ∈ U) := Iff.rfl

theorem isOpenEmbedding_of : IsOpenEmbedding (of : X × L → LevelCone L X) := by
  refine .of_continuous_injective_isOpenMap ⟨fun U hU ↦ hU.1⟩ of_injective fun U hU ↦
    isOpen_iff.2 ⟨by rwa [preimage_image_eq _ of_injective], fun h ↦ ?_⟩
  obtain ⟨p, -, hp⟩ := h
  exact absurd hp (of_ne_apex p)

theorem continuous_of : Continuous (of : X × L → LevelCone L X) := isOpenEmbedding_of.continuous

/-- The apex and everything above an even level. -/
def tail (L X : Type*) [TopologicalSpace L] [LevelledSpace L] (n : ℕ) : Set (LevelCone L X) :=
  insert apex (of '' {p | 2 * n ≤ level p.2})

omit [TopologicalSpace X] in
@[simp] theorem apex_mem_tail (n : ℕ) : apex ∈ tail L X n := mem_insert _ _

omit [TopologicalSpace X] in
@[simp] theorem of_mem_tail {n : ℕ} {p : X × L} : of p ∈ tail L X n ↔ 2 * n ≤ level p.2 := by
  simp [tail]

omit [TopologicalSpace X] in
theorem tail_anti : Antitone (tail L X) := fun m n h z hz ↦ by
  cases z with
  | apex => simp
  | of p => simp only [of_mem_tail] at hz ⊢; omega

theorem isOpen_tail (n : ℕ) : IsOpen (tail L X n) := by
  refine isOpen_iff.2 ⟨?_, fun _ ↦ ⟨n, fun p hp ↦ of_mem_tail.2 hp⟩⟩
  have : of ⁻¹' tail L X n = Prod.snd ⁻¹' {y | 2 * n ≤ level y} := by ext; simp
  rw [this]
  exact (isOpen_even n).preimage continuous_snd

theorem tail_mem_nhds (n : ℕ) : tail L X n ∈ 𝓝 apex := (isOpen_tail n).mem_nhds (apex_mem_tail n)

theorem hasBasis_nhds_apex : (𝓝 (apex : LevelCone L X)).HasBasis (fun _ ↦ True) (tail L X) := by
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨n, _, hn⟩ ↦ mem_of_superset (tail_mem_nhds n) hn⟩⟩
  obtain ⟨U, hUs, hU, ha⟩ := mem_nhds_iff.1 hs
  obtain ⟨n, hn⟩ := (isOpen_iff.1 hU).2 ha
  refine ⟨n, trivial, fun z hz ↦ ?_⟩
  cases z with
  | apex => exact hUs ha
  | of p => exact hUs (hn p (of_mem_tail.1 hz))

/-- The apex and everything above an odd level form a closed set. -/
theorem isClosed_upper (n : ℕ) :
    IsClosed (insert apex (of '' {p : X × L | 2 * n + 1 ≤ level p.2}) : Set (LevelCone L X)) := by
  have : (insert apex (of '' {p : X × L | 2 * n + 1 ≤ level p.2}) : Set (LevelCone L X))ᶜ =
      of '' (Prod.snd ⁻¹' {y | 2 * n + 1 ≤ level y}ᶜ) := by
    ext z
    cases z <;> simp
  rw [← isOpen_compl_iff, this]
  exact isOpenEmbedding_of.isOpenMap _ ((isClosed_odd n).isOpen_compl.preimage continuous_snd)

/-- The closure of a set of bounded level does not contain the apex. -/
theorem closure_image_of {s : Set (X × L)} {n : ℕ} (hs : ∀ p ∈ s, level p.2 < 2 * n) :
    closure (of '' s) = (of '' closure s : Set (LevelCone L X)) := by
  refine subset_antisymm (fun z hz ↦ ?_) (image_closure_subset_closure_image continuous_of)
  cases z with
  | apex =>
    obtain ⟨_, h, p, hp, rfl⟩ := mem_closure_iff_nhds.1 hz _ (tail_mem_nhds n)
    exact absurd (of_mem_tail.1 h) (hs p hp).not_ge
  | of p =>
    refine mem_image_of_mem _ ?_
    rwa [isOpenEmbedding_of.isInducing.closure_eq_preimage_closure_image s]

/-- Everything below an even level is a neighbourhood of each of its points. -/
theorem lower_mem_nhds (p : X × L) : {q : X × L | level q.2 < 2 * (level p.2 + 1)} ∈ 𝓝 p := by
  have h : {q : X × L | level q.2 < 2 * level p.2 + 1} ∈ 𝓝 p := by
    refine IsOpen.mem_nhds ?_ (by simp only [mem_ofPred_eq]; omega)
    convert (isClosed_odd (L := L) (level p.2)).isOpen_compl.preimage continuous_snd using 1
    ext; simp
  exact mem_of_superset h fun q hq ↦ by simp only [mem_ofPred_eq] at hq ⊢; omega

/-! ### The slices -/

/-- The closed copy of `X` at a point of the levels. -/
theorem isClosedEmbedding_slice [T1Space L] (y : L) :
    IsClosedEmbedding fun x : X ↦ (of (x, y) : LevelCone L X) := by
  have he : IsEmbedding fun x : X ↦ (of (x, y) : LevelCone L X) :=
    isOpenEmbedding_of.isEmbedding.comp (isEmbedding_prodMkLeft y)
  refine ⟨he, ?_⟩
  have hc : IsClosed (Prod.snd ⁻¹' {y} : Set (X × L)) := isClosed_singleton.preimage continuous_snd
  have h := closure_image_of (X := X) (s := Prod.snd ⁻¹' {y}) (n := level y + 1)
    (by rintro p rfl; omega)
  rw [hc.closure_eq] at h
  convert closure_eq_iff_isClosed.1 h using 1
  ext z
  cases z with
  | apex => simp
  | of p => obtain ⟨a, b⟩ := p; simp [eq_comm]

/-- The projection to the cone over a point. -/
def proj : LevelCone L X → LevelCone L Unit := Option.map fun p ↦ ((), p.2)

omit [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X] in
@[simp] theorem proj_apex : proj (apex : LevelCone L X) = apex := rfl

omit [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X] in
@[simp] theorem proj_of (p : X × L) : proj (of p : LevelCone L X) = of ((), p.2) := rfl

theorem continuous_proj : Continuous (proj : LevelCone L X → LevelCone L Unit) := by
  refine ⟨fun U hU ↦ isOpen_iff.2 ⟨?_, fun h ↦ ?_⟩⟩
  · exact hU.1.preimage (f := fun p : X × L ↦ ((), p.2)) (by fun_prop)
  · obtain ⟨n, hn⟩ := hU.2 h
    exact ⟨n, fun p hp ↦ hn _ hp⟩

/-- The ray from the apex along a point of `X`. -/
def ray (x : X) : LevelCone L Unit → LevelCone L X := Option.map fun p ↦ (x, p.2)

omit [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X] in
@[simp] theorem ray_apex (x : X) : ray x (apex : LevelCone L Unit) = apex := rfl

omit [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X] in
@[simp] theorem ray_of (x : X) (p : Unit × L) : ray x (of p) = of (x, p.2) := rfl

theorem continuous_ray (x : X) : Continuous (ray (L := L) x) := by
  refine ⟨fun U hU ↦ isOpen_iff.2 ⟨?_, fun h ↦ ?_⟩⟩
  · exact hU.1.preimage (f := fun p : Unit × L ↦ (x, p.2)) (by fun_prop)
  · obtain ⟨n, hn⟩ := hU.2 h
    exact ⟨n, fun p hp ↦ hn _ hp⟩

theorem isEmbedding_ray (x : X) : IsEmbedding (ray (L := L) x) := by
  have h : proj ∘ ray (L := L) x = id := by
    funext z
    cases z <;> simp
  exact .of_comp (continuous_ray x) continuous_proj (h ▸ .id)

/-! ### Connectedness -/

/-- Every continuous real function on the cone is constant: a bound for its distance to the value
at the apex passes from each level to the next lower one. -/
theorem apply_eq_apex (f : C(LevelCone L X, ℝ)) (p : X × L) : f (of p) = f apex := by
  obtain ⟨x, y⟩ := p
  let g : L → ℝ := fun y ↦ |f (of (x, y)) - f apex|
  have hg : Continuous g := by
    have : Continuous fun y : L ↦ (of (x, y) : LevelCone L X) := continuous_of.comp (by fun_prop)
    fun_prop
  suffices h : ∀ ε > 0, g y ≤ ε by
    exact sub_eq_zero.1 (abs_nonpos_iff.1 (le_of_forall_pos_le_add fun ε hε ↦ by
      simpa using h ε hε))
  intro ε hε
  have hf : ∀ᶠ z in 𝓝 (apex : LevelCone L X), |f z - f apex| < ε :=
    (Continuous.tendsto (by fun_prop) _).eventually_lt_const (by simpa)
  obtain ⟨n, -, hn⟩ := hasBasis_nhds_apex.mem_iff.1 hf
  have key : ∀ k y, 2 * (n - k) ≤ level y → g y ≤ ε := by
    intro k
    induction k with
    | zero => exact fun y hy ↦ (hn (of_mem_tail (p := (x, y)).2 (by simpa using hy))).le
    | succ k ih =>
      intro y hy
      rcases Nat.lt_or_ge k n with hk | hk
      swap
      · exact ih y (by omega)
      let m := n - (k + 1)
      have hodd : ∀ y, 2 * m + 1 ≤ level y → g y ≤ ε := fun y hy ↦ by
        rcases hy.eq_or_lt with h | h
        · exact closure_minimal (t := {y | g y ≤ ε}) (fun z hz ↦ ih z (by
            simp only [mem_ofPred_eq] at hz; omega)) (isClosed_le hg continuous_const)
            (climb m y h.symm)
        · exact ih y (by omega)
      rcases (show 2 * m ≤ level y from hy).eq_or_lt with h | h
      · refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
        exact closure_minimal (s := {y | g y < ε + δ}) (t := {y | g y ≤ ε + δ})
          (fun z (hz : g z < ε + δ) ↦ hz.le) (isClosed_le hg continuous_const)
          (link m y h.symm _ (isOpen_lt hg continuous_const) fun z hz ↦
            (hodd z hz).trans_lt (by linarith))
      · exact hodd y h
  exact key n y (by simp)

/-- The cone is strongly connected. -/
instance stronglyConnectedSpace : StronglyConnectedSpace (LevelCone L X) := by
  refine ⟨fun f z w ↦ ?_⟩
  have h : ∀ z, f z = f apex := fun z ↦ by
    cases z with
    | apex => rfl
    | of p => exact apply_eq_apex f p
  rw [h z, h w]

/-! ### Separation -/

instance t1Space [T1Space L] [T1Space X] : T1Space (LevelCone L X) := by
  refine ⟨fun z ↦ ?_⟩
  cases z with
  | apex =>
    rw [← isOpen_compl_iff, ← range_of]
    exact isOpenEmbedding_of.isOpen_range
  | of p =>
    simpa using (isClosedEmbedding_slice p.2).isClosedMap {p.1} isClosed_singleton

/-- The points of level at most `2 * n + 1` form a closed set. -/
theorem isClosed_lower (n : ℕ) :
    IsClosed (of '' {p | level p.2 < 2 * n} : Set (LevelCone L X)) := by
  have : (of '' {p | level p.2 < 2 * n} : Set (LevelCone L X)) = (tail L X n)ᶜ := by
    ext z
    cases z <;> simp
  exact this ▸ (isOpen_tail n).isClosed_compl

/-- Separate a point from the apex by a closed neighbourhood and a neighbourhood with a disjoint
closure. -/
theorem exists_nhds_apex (p : X × L) : ∃ U ∈ 𝓝 (of p : LevelCone L X), IsClosed U ∧
    ∃ V ∈ 𝓝 (apex : LevelCone L X), IsClosed V ∧ Disjoint U V := by
  refine ⟨_, isOpenEmbedding_of.image_mem_nhds.2 (lower_mem_nhds p), isClosed_lower _, _,
    mem_of_superset (tail_mem_nhds (level p.2 + 2)) ?_, isClosed_upper (level p.2 + 1), ?_⟩
  · exact insert_subset_insert (image_mono fun q hq ↦ by simp only [mem_ofPred_eq] at hq ⊢; omega)
  · rw [Set.disjoint_left]
    rintro _ ⟨q, hq, rfl⟩ h
    simp only [mem_insert_iff, of_ne_apex, false_or, of_injective.mem_set_image,
      mem_ofPred_eq] at h hq
    omega

omit [TopologicalSpace L] [LevelledSpace L] [TopologicalSpace X] in
/-- Two different points of the cone, up to order, are the apex and another point, or two points
of the product. -/
private theorem pair_cases {P : LevelCone L X → LevelCone L X → Prop} (hs : ∀ z w, P z w → P w z)
    (ha : ∀ p, P (of p) apex) (ho : ∀ p q, p ≠ q → P (of p) (of q)) {z w : LevelCone L X}
    (h : z ≠ w) : P z w := by
  cases z with
  | apex =>
    cases w with
    | apex => exact absurd rfl h
    | of q => exact hs _ _ (ha q)
  | of p =>
    cases w with
    | apex => exact ha p
    | of q => exact ho p q (mt (congrArg of) h)

theorem t2Space [T2Space L] [T2Space X] : T2Space (LevelCone L X) := by
  refine ⟨fun z w h ↦ pair_cases (P := fun z w ↦ ∃ U V, IsOpen U ∧ IsOpen V ∧ z ∈ U ∧ w ∈ V ∧
    Disjoint U V) ?_ ?_ ?_ h⟩
  · rintro z w ⟨U, V, hU, hV, hz, hw, h⟩
    exact ⟨V, U, hV, hU, hw, hz, h.symm⟩
  · intro p
    obtain ⟨U, hU, -, V, hV, -, hd⟩ := exists_nhds_apex p
    exact ⟨interior U, interior V, isOpen_interior, isOpen_interior, mem_interior_iff_mem_nhds.2 hU,
      mem_interior_iff_mem_nhds.2 hV, hd.mono interior_subset interior_subset⟩
  · intro p q h
    obtain ⟨U, V, hU, hV, hp, hq, hd⟩ := t2_separation h
    exact ⟨_, _, isOpenEmbedding_of.isOpenMap _ hU, isOpenEmbedding_of.isOpenMap _ hV,
      mem_image_of_mem _ hp, mem_image_of_mem _ hq, (disjoint_image_iff of_injective).2 hd⟩

theorem t2Space_iff [T2Space L] [Nonempty L] : T2Space (LevelCone L X) ↔ T2Space X :=
  ⟨fun _ ↦ (isClosedEmbedding_slice (L := L) (Classical.arbitrary L)).isEmbedding.t2Space,
    fun _ ↦ t2Space⟩

theorem t25Space [T25Space L] [T25Space X] : T25Space (LevelCone L X) := by
  refine ⟨fun z w h ↦ ?_⟩
  suffices H : ∃ U ∈ 𝓝 z, IsClosed U ∧ ∃ V ∈ 𝓝 w, IsClosed V ∧ Disjoint U V by
    obtain ⟨U, hU, hcU, V, hV, hcV, hd⟩ := H
    refine (((𝓝 z).basis_sets.lift' (monotone_closure _)).disjoint_iff
      ((𝓝 w).basis_sets.lift' (monotone_closure _))).2 ⟨U, hU, V, hV, ?_⟩
    simpa [hcU.closure_eq, hcV.closure_eq] using hd
  refine pair_cases (P := fun z w ↦ ∃ U ∈ 𝓝 z, IsClosed U ∧ ∃ V ∈ 𝓝 w, IsClosed V ∧
    Disjoint U V) ?_ exists_nhds_apex ?_ h
  · rintro z w ⟨U, hU, hcU, V, hV, hcV, hd⟩
    exact ⟨V, hV, hcV, U, hU, hcU, hd.symm⟩
  · intro p q h
    obtain ⟨U, hU, hUo, V, hV, hVo, hd⟩ := exists_open_nhds_disjoint_closure h
    have key : ∀ (r : X × L) (W : Set (X × L)), r ∈ W → IsOpen W →
        closure (W ∩ {s | level s.2 < 2 * (level r.2 + 1)}) ⊆ closure W ∧
        of '' closure (W ∩ {s | level s.2 < 2 * (level r.2 + 1)}) ∈ 𝓝 (of r : LevelCone L X) ∧
        IsClosed (of '' closure (W ∩ {s | level s.2 < 2 * (level r.2 + 1)}) :
          Set (LevelCone L X)) := fun r W hr hW ↦
      ⟨closure_mono inter_subset_left, isOpenEmbedding_of.image_mem_nhds.2
        (mem_of_superset (inter_mem (hW.mem_nhds hr) (lower_mem_nhds r)) subset_closure),
        closure_image_of (L := L) (X := X)
          (s := W ∩ {s | level s.2 < 2 * (level r.2 + 1)}) (fun _ h ↦ h.2) ▸ isClosed_closure⟩
    obtain ⟨h1, h2, h3⟩ := key p U hU hUo
    obtain ⟨h1', h2', h3'⟩ := key q V hV hVo
    exact ⟨_, h2, h3, _, h2', h3', (disjoint_image_iff of_injective).2 (hd.mono h1 h1')⟩

theorem t25Space_iff [T25Space L] [Nonempty L] : T25Space (LevelCone L X) ↔ T25Space X :=
  ⟨fun _ ↦ (isClosedEmbedding_slice (L := L) (Classical.arbitrary L)).isEmbedding.t25Space,
    fun _ ↦ t25Space⟩

/-- A space is semiregular if each neighbourhood of a point contains the interior of the closure
of a smaller open neighbourhood. -/
theorem _root_.TopologyByExample.SemiregularSpace.of_nhds {Y : Type*} [TopologicalSpace Y]
    (h : ∀ y : Y, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, interior (closure V) ⊆ U) : SemiregularSpace Y := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior)
    fun y U hy hU ↦ ?_⟩
  obtain ⟨V, hV, hVU⟩ := h y U (hU.mem_nhds hy)
  exact ⟨_, interior_closure_idem, interior_mono subset_closure (mem_interior_iff_mem_nhds.2 hV),
    hVU⟩

theorem semiregularSpace [SemiregularSpace L] [SemiregularSpace X] :
    SemiregularSpace (LevelCone L X) := by
  refine .of_nhds fun z U hU ↦ ?_
  cases z with
  | apex =>
    obtain ⟨n, -, hn⟩ := hasBasis_nhds_apex.mem_iff.1 hU
    refine ⟨_, tail_mem_nhds (n + 1), (interior_subset.trans (closure_minimal
      (insert_subset_insert (image_mono fun q hq ↦ ?_)) (isClosed_upper n))).trans
      (Subset.trans (insert_subset_insert (image_mono fun q hq ↦ ?_)) hn)⟩ <;>
    · simp only [mem_ofPred_eq] at hq ⊢; omega
  | of p =>
    have : SemiregularSpace (X × L) := inferInstance
    obtain ⟨V, hV, hpV, hVU⟩ := (SemiregularSpace.isTopologicalBasis (X := X × L)).mem_nhds_iff.1
      (inter_mem (isOpenEmbedding_of.continuous.continuousAt hU) (lower_mem_nhds p))
    refine ⟨of '' V, isOpenEmbedding_of.image_mem_nhds.2
      ((hV ▸ isOpen_interior : IsOpen V).mem_nhds hpV), ?_⟩
    rw [closure_image_of fun q hq ↦ (hVU hq).2]
    intro z hz
    obtain ⟨q, -, rfl⟩ := interior_subset hz
    have : q ∈ interior (closure V) := by
      rw [mem_interior_iff_mem_nhds, ← isOpenEmbedding_of.image_mem_nhds (Y := LevelCone L X)]
      exact mem_interior_iff_mem_nhds.1 hz
    exact (hVU (hV ▸ this)).1

theorem semiregularSpace_iff [SemiregularSpace L] [Nonempty L] [Nonempty X] :
    SemiregularSpace (LevelCone L X) ↔ SemiregularSpace X :=
  ⟨fun _ ↦ (CoreProductTransfers.semiregularSpace_prod_iff (Y := L)).1
    (.of_isOpenEmbedding isOpenEmbedding_of) |>.1, fun _ ↦ semiregularSpace⟩

end LevelCone

end TopologyByExample
