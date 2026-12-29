/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import all TopologyByExample.OpenProblems.Resolved.ProductExtension
import all TopologyByExample.OpenProblems.Resolved.ProductPrefixes
import all TopologyByExample.OpenProblems.Resolved.StratifiableExtension
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Tactic

/-!
# Continuous majorants from bounded extensions with a stratifiable factor

Choose locally finite systems of weights with increasing closed discrete
sets of centres. At every centre all later systems read just that centre.
The weights of earlier systems vary little between a point and a centre.

For a given function, record large changes between successive systems
by a running sum of continuous increments in the unit interval. Both
the original function and the running sum can be tested by their sines
and cosines after rescaling. Applying continuous bounded extensions to
these tests controls first the increments, then the original function.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProductExtension

open Opit2Ch01To17

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

namespace Strata

variable (s : Strata Y) [T1Space Y]

include s in
private theorem kernel (U : Y → Set Y) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ i, i ∈ U i) : ∃ D : Set Y, (∀ i, IsOpen (D \ {i})ᶜ) ∧
      ∀ y, ∃ i ∈ D, y ∈ U i := by
  classical
  choose r hr using fun i ↦ mem_iUnion.mp (show i ∈ ⋃ n, s.G n (U i) by
    rw [s.cover _ (ho i)]; exact hc i)
  let : LinearOrder Y := WellOrderingRel.isWellOrder.linearOrder
  let : WellFoundedLT Y := ⟨(WellOrderingRel.isWellOrder (α := Y)).wf.apply⟩
  let key (y : Y) : ℕ ×ₗ Y := toLex (r y, y)
  have wf : WellFounded (fun i j ↦ key i < key j) := InvImage.wf key wellFounded_lt
  let rule (i : Y) (p : ∀ j, key j < key i → Prop) : Prop :=
    ∀ j (h : key j < key i), p j h → i ∉ U j
  let D := {y | wf.fix (C := fun _ ↦ Prop) rule y}
  have eq (i) : i ∈ D ↔ ∀ j, key j < key i → j ∈ D → i ∉ U j :=
    Iff.of_eq (wf.fix_eq rule i)
  have cov (y) : ∃ i ∈ D, y ∈ U i := by
    by_contra! h
    exact h y ((eq y).mpr fun j _ hj ↦ h j hj) (hc y)
  have disc (y) : (D \ {y})ᶜ ∈ 𝓝 y := by
    obtain ⟨i, ⟨hi, hy⟩, hmin⟩ := wf.has_min {i | i ∈ D ∧ y ∈ U i} (cov y)
    have hr' : y ∈ s.region (r i) y := by
      intro h
      obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp h
      exact (s.good _ _ isOpen_compl_singleton).2 hj rfl
    have hm : ({i} \ {y})ᶜ ∈ 𝓝 y :=
      ((finite_singleton i).sdiff.isClosed.isOpen_compl).mem_nhds (fun h ↦ h.2 rfl)
    refine mem_of_superset (inter_mem hm (inter_mem ((ho _).mem_nhds hy)
      ((s.region_open _ _).mem_nhds hr'))) ?_
    rintro z ⟨hz, hU, hR⟩ ⟨hd, hn⟩
    rcases lt_trichotomy (key z) (key i) with h | h | h
    · have hle : r z ≤ r i := by
        rcases Prod.Lex.lt_iff.mp h with h | ⟨h, -⟩
        · exact le_of_lt h
        exact le_of_eq h
      have hn' : y ∉ U z := fun hh ↦ hmin z ⟨hd, hh⟩ h
      have hsub : U z ⊆ {y}ᶜ := fun t ht he ↦ hn' ((show t = y from he) ▸ ht)
      exact hR (mem_iUnion₂.mpr ⟨r z, hle, subset_closure
        (s.mono _ _ _ (ho _) isOpen_compl_singleton hsub (hr z))⟩)
    · exact hz ⟨congrArg (fun p : ℕ ×ₗ Y ↦ (ofLex p).2) h, hn⟩
    exact (eq z).mp hd i h hi hU
  refine ⟨D, fun i ↦ isOpen_iff_mem_nhds.mpr ?_, cov⟩
  intro y hy
  rcases eq_or_ne y i with rfl | hn
  · exact disc _
  exact mem_of_superset (disc y) fun z hz h ↦ hz
    ⟨h.1, fun he ↦ hy ⟨(show z = y from he) ▸ h.1, hn⟩⟩

end Strata

private structure Frame (Y : Type) [TopologicalSpace Y] where
  D : Set Y
  disc : ∀ i, IsOpen (D \ {i})ᶜ
  w : Y → C(Y, ℝ)
  lf : LocallyFinite fun i ↦ {y | w i y ≠ 0}
  bounds : ∀ i y, w i y ∈ Icc (0 : ℝ) 1
  hit : ∀ y, ∃ i, w i y = 1
  active : ∀ i y, w i y ≠ 0 → i ∈ D ∧ (y ∈ D → y = i)

namespace Frame

variable (F : Frame Y)

private theorem uniform (y : Y) {ε : ℝ} (he : 0 < ε) :
    ∀ᶠ z in 𝓝 y, ∀ i, |F.w i z - F.w i y| ≤ ε := by
  obtain ⟨U, hu, hf⟩ := F.lf y
  have ht : ∀ᶠ z in 𝓝 y, ∀ i ∈ {i | ({t | F.w i t ≠ 0} ∩ U).Nonempty},
      |F.w i z - F.w i y| ≤ ε := by
    refine (eventually_all_finite hf).mpr fun i _ ↦ ?_
    filter_upwards [(F.w i).continuous.continuousAt (Metric.ball_mem_nhds _ he)] with z hz
    exact (Real.dist_eq _ _ ▸ (show dist (F.w i z) (F.w i y) < ε from hz)).le
  filter_upwards [hu, ht] with z hz h
  intro i
  by_cases hn : ({t | F.w i t ≠ 0} ∩ U).Nonempty
  · exact h i hn
  have hn' (t) (ht : t ∈ U) : F.w i t = 0 := by_contra fun hh ↦ hn ⟨t, hh, ht⟩
  rw [hn' _ hz, hn' _ (mem_of_mem_nhds hu), sub_self, abs_zero]
  exact he.le

private theorem own {i} (hi : i ∈ F.D) : F.w i i = 1 := by
  obtain ⟨j, hj⟩ := F.hit i
  exact (F.active j i (hj.trans_ne one_ne_zero)).2 hi ▸ hj

end Frame

private def tol (n : ℕ) : ℝ := 1 / (100 * ((n : ℝ) + 1))

private theorem tol_pos (n) : 0 < tol n := by unfold tol; positivity

private structure Tower (s : Strata Y) where
  L : ℕ → Frame Y
  near : ∀ n i y, (L n).w i y ≠ 0 → y ∈ s.region n i
  grows : ∀ m n, m < n → (L m).D ⊆ (L n).D
  fine : ∀ n i y, (L n).w i y ≠ 0 → ∀ m < n, ∀ j,
    |(L m).w j y - (L m).w j i| ≤ tol n

namespace Strata

variable [T1Space Y] [Nonempty Y] (s : Strata Y)

private theorem build (n : ℕ) (v : ∀ m, m < n → Frame Y) :
    ∃ L : Frame Y, (∀ i y, L.w i y ≠ 0 → y ∈ s.region n i) ∧
      (∀ m (h : m < n), (v m h).D ⊆ L.D) ∧
      ∀ i y, L.w i y ≠ 0 → ∀ m (h : m < n), ∀ j,
        |(v m h).w j y - (v m h).w j i| ≤ tol n := by
  classical
  have aux (i : Y) : ∃ U : Set Y, IsOpen U ∧ i ∈ U ∧ ∀ y ∈ U,
      y ∈ s.region n i ∧ ∀ m (h : m < n), (y ∈ (v m h).D → y = i) ∧
        ∀ j, |(v m h).w j y - (v m h).w j i| ≤ tol n := by
    have reg : i ∈ s.region n i := by
      intro h
      obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp h
      exact (s.good j _ isOpen_compl_singleton).2 hj rfl
    have hv : ∀ᶠ y in 𝓝 i, ∀ k : Fin n,
        (y ∈ (v k k.isLt).D → y = i) ∧
        ∀ j, |(v k k.isLt).w j y - (v k k.isLt).w j i| ≤ tol n := by
      refine eventually_all.mpr fun k ↦ ?_
      let F := v k k.isLt
      filter_upwards [(F.disc i).mem_nhds (show i ∈ (F.D \ {i})ᶜ from fun h ↦ h.2 rfl),
        F.uniform i (tol_pos n)] with y hy hh
      exact ⟨fun hd ↦ by_contra fun hn ↦ hy ⟨hd, hn⟩, hh⟩
    obtain ⟨U, hu, ho, hi⟩ := mem_nhds_iff.mp (inter_mem ((s.region_open _ _).mem_nhds reg) hv)
    exact ⟨U, ho, hi, fun y hy ↦ ⟨(hu hy).1, fun m h ↦ (hu hy).2 ⟨m, h⟩⟩⟩
  choose U ho hi hs using aux
  obtain ⟨D, hd, hc⟩ := s.kernel U ho hi
  let V (i) := if i ∈ D then U i ∩ (D \ {i})ᶜ else ∅
  have vo (i) : IsOpen (V i) := by
    unfold V
    split
    · exact (ho i).inter (hd _)
    exact isOpen_empty
  have vc : univ ⊆ ⋃ i, V i := by
    intro y _
    by_cases hy : y ∈ D
    · exact mem_iUnion.mpr ⟨y, by simp [V, hy, hi]⟩
    obtain ⟨i, hid, hiy⟩ := hc y
    exact mem_iUnion.mpr ⟨i, by simp [V, hid, hiy, hy]⟩
  have := s.hausdorff
  have := s.paracompact
  obtain ⟨ρ, hr⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ _ vo vc
  obtain ⟨M, hm⟩ := maximum (fun i ↦ ρ i) ρ.locallyFinite ρ.nonneg
  have pos (z) : 0 < M z := by
    obtain ⟨i, h⟩ := ρ.exists_pos (mem_univ z)
    exact h.trans_le ((hm z).2 i)
  let w (y) : C(Y, ℝ) := ⟨fun z ↦ ρ y z / M z,
    (ρ y).continuous.div M.continuous fun _ ↦ (pos _).ne'⟩
  have nz (i y) (h : w i y ≠ 0) : ρ i y ≠ 0 := fun he ↦ h (by simp [w, he])
  have spec (i y) (h : w i y ≠ 0) : i ∈ D ∧ y ∈ U i ∧ (y ∈ D → y = i) := by
    have hv : y ∈ V i := hr i (subset_closure (nz i y h))
    by_cases hh : i ∈ D
    · rw [show V i = _ from ite_eq_left hh] at hv
      exact ⟨hh, hv.1, fun hy ↦ by_contra fun hn ↦ hv.2 ⟨hy, hn⟩⟩
    simp [V, hh] at hv
  refine ⟨⟨D, hd, w, ρ.locallyFinite.subset (fun i y ↦ nz i y), fun i y ↦
    ⟨div_nonneg (ρ.nonneg _ _) (pos _).le, (div_le_one (pos _)).mpr ((hm _).2 _)⟩,
    ?_, fun i y h ↦ ⟨(spec i y h).1, (spec i y h).2.2⟩⟩,
    fun i y h ↦ (hs i y (spec i y h).2.1).1, ?_,
    fun i y h m hm ↦ ((hs i y (spec i y h).2.1).2 m hm).2⟩
  · intro y
    obtain ⟨i, h⟩ := (hm y).1
    exact ⟨i, by simp [w, ← h, div_self (pos y).ne']⟩
  intro m hm y hy
  obtain ⟨i, hi, hiy⟩ := hc y
  rwa [((hs i y hiy).2 m hm).1 hy]

private theorem tower : Nonempty (Tower s) := by
  choose F h₁ h₂ h₃ using s.build
  let L : ℕ → Frame Y := wellFounded_lt.fix (C := fun _ ↦ Frame Y) F
  have eq (n) : L n = F n (fun m _ ↦ L m) := wellFounded_lt.fix_eq F n
  refine ⟨⟨L, ?_, ?_, ?_⟩⟩
  · intro n
    rw [eq n]
    exact h₁ _ _
  · intro m n hm
    rw [eq n]
    exact h₂ n (fun j _ ↦ L j) _ hm
  intro n i y h m hm
  rw [eq n] at h
  exact h₃ _ (fun j _ ↦ L j) _ _ h m hm

end Strata

variable {s : Strata Y}

namespace Tower

variable (t : Tower s)

private theorem nearby [T1Space Y] (f : C(X × Y, ℝ)) (p : X × Y) {ε : ℝ} (he : 0 < ε) :
    ∃ N : ℕ, ∀ᶠ z in 𝓝 p, ∀ n ≥ N, ∀ i, (t.L n).w i z.2 ≠ 0 →
      |f (z.1, i) - f z| < ε := by
  obtain ⟨U, V, hu, hx, hv, hy, hsub⟩ := mem_nhds_prod_iff'.mp
    (f.continuous.continuousAt (x := p) (Metric.ball_mem_nhds _ (half_pos he)))
  obtain ⟨N, hn⟩ := mem_iUnion.mp (show p.2 ∈ ⋃ n, s.G n V by
    rw [s.cover _ hv]; exact hy)
  refine ⟨N, ?_⟩
  filter_upwards [(hu.prod (s.good N _ hv).1).mem_nhds (show p ∈ U ×ˢ s.G N V from ⟨hx, hn⟩)]
    with z hz
  intro n h i hi
  have h₁ : dist (f z) (f p) < ε / 2 := hsub ⟨hz.1, (s.good _ _ hv).2 (subset_closure hz.2)⟩
  have h₂ : dist (f (z.1, i)) (f p) < ε / 2 :=
    hsub ⟨hz.1, s.centre h (t.near n i _ hi) hv hz.2⟩
  rw [← Real.dist_eq]
  exact (dist_triangle_right _ _ (f p)).trans_lt (by linarith)

private def cost (f : C(X × Y, ℝ)) (x : X) (i j : Y) : ℝ :=
  max 0 (2 * |f (x, i) - f (x, j)| - 1)

private def fee (f : C(X × Y, ℝ)) (n : ℕ) (i j : Y) : C(X × Y, ℝ) :=
  ⟨fun p ↦ min ((t.L n).w i p.2)
    (min ((t.L (n + 1)).w j p.2) (cost f p.1 i j)), by
      have h₁ := ((t.L n).w i).continuous
      have h₂ := ((t.L (n + 1)).w j).continuous
      unfold cost
      fun_prop⟩

private structure Counter (t : Tower s) (f : C(X × Y, ℝ)) where
  J : ℕ → C(X × Y, ℝ)
  upper : ∀ n p i j, t.fee f n i j p ≤ J n p
  attained : ∀ n p, ∃ i j, J n p = t.fee f n i j p

private theorem fee_nn (f : C(X × Y, ℝ)) (n i j p) : 0 ≤ t.fee f n i j p :=
  le_min ((t.L _).bounds _ _).1 (le_min ((t.L _).bounds _ _).1 (le_max_left _ _))

private theorem counter [Nonempty Y] (f : C(X × Y, ℝ)) : Nonempty (Counter t f) := by
  have aux (n : ℕ) : LocallyFinite fun b : Y × Y ↦ {p | t.fee f n b.1 b.2 p ≠ 0} := by
    intro p
    obtain ⟨U, hu, hf⟩ := (t.L n).lf p.2
    obtain ⟨V, hv, hg⟩ := (t.L (n + 1)).lf p.2
    refine ⟨Prod.snd ⁻¹' (U ∩ V), continuous_snd.continuousAt (inter_mem hu hv),
      (hf.prod hg).subset ?_⟩
    rintro ⟨i, j⟩ ⟨z, hz, hz'⟩
    have hp := lt_of_le_of_ne (t.fee_nn f n i j z) (Ne.symm hz)
    have hi := lt_min_iff.mp hp
    exact ⟨⟨z.2, hi.1.ne', hz'.1⟩, ⟨z.2, (lt_min_iff.mp hi.2).1.ne', hz'.2⟩⟩
  choose J hj using fun n ↦ maximum (fun b : Y × Y ↦ t.fee f n b.1 b.2)
    (aux n) (fun _ _ ↦ t.fee_nn _ _ _ _ _)
  refine ⟨⟨J, fun n p i j ↦ (hj n p).2 (i, j), fun n p ↦ ?_⟩⟩
  obtain ⟨⟨i, j⟩, h⟩ := (hj n p).1
  exact ⟨i, j, h⟩

namespace Counter

variable {t : Tower s} {f : C(X × Y, ℝ)} (c : Counter t f)

private theorem bounded (n p) : c.J n p ∈ Icc (0 : ℝ) 1 := by
  obtain ⟨i, j, h⟩ := c.attained n p
  rw [h]
  exact ⟨t.fee_nn _ _ _ _ _, (min_le_left _ _).trans ((t.L _).bounds _ _).2⟩

private theorem positive (n p) (h : 0 < c.J n p) :
    ∃ i j, c.J n p = t.fee f n i j p ∧ (t.L n).w i p.2 ≠ 0 ∧
      (t.L (n + 1)).w j p.2 ≠ 0 ∧ 1 / 2 < |f (p.1, i) - f (p.1, j)| := by
  obtain ⟨i, j, he⟩ := c.attained n p
  rw [he] at h
  simp only [fee, cost, ContinuousMap.coe_mk, lt_min_iff, lt_max_iff, lt_self_iff_false,
    false_or] at h
  exact ⟨i, j, he, h.1.ne', h.2.1.ne', by linarith [h.2.2]⟩

private theorem quiet [T1Space Y] (p : X × Y) :
    ∃ N : ℕ, ∀ᶠ z in 𝓝 p, ∀ n ≥ N, c.J n z = 0 := by
  obtain ⟨N, hn⟩ := t.nearby f p (show (0 : ℝ) < 1 / 4 by norm_num)
  refine ⟨N, ?_⟩
  filter_upwards [hn] with z hz
  intro n h
  by_contra hh
  obtain ⟨i, j, -, hi, hj, hlarge⟩ := c.positive n z (lt_of_le_of_ne
    (c.bounded _ _).1 (Ne.symm hh))
  have h₁ := abs_lt.mp (hz n h i hi)
  have h₂ := abs_lt.mp (hz (n + 1) (by omega) j hj)
  exact hlarge.not_ge (abs_le.mpr ⟨by linarith, by linarith⟩)

private def total (n : ℕ) : C(X × Y, ℝ) :=
  ⟨fun p ↦ ∑ k ∈ Finset.range n, c.J k p, by fun_prop⟩

private theorem total_step (n p) : c.total (n + 1) p = c.total n p + c.J n p :=
  Finset.sum_range_succ _ _

private theorem total_mono (p) : Monotone fun n ↦ c.total n p :=
  monotone_nat_of_le_succ fun n ↦ by
    simp only [c.total_step]
    exact le_add_of_nonneg_right (c.bounded _ _).1

private theorem result [T1Space Y] :
    ∃ C : C(X × Y, ℝ), ∀ p, ∀ᶠ n in atTop, C p = c.total n p := by
  apply stabilize
  intro p
  obtain ⟨N, hn⟩ := c.quiet p
  refine ⟨N, ?_⟩
  filter_upwards [hn] with z hz
  intro n h
  rw [c.total_step, hz n h, add_zero]

private theorem total_at (C : C(X × Y, ℝ))
    (hc : ∀ p, ∀ᶠ n in atTop, C p = c.total n p) (n : ℕ) {i} (hi : i ∈ (t.L n).D)
    (x : X) : C (x, i) = c.total n (x, i) := by
  have hd (m : ℕ) (hm : n ≤ m) : i ∈ (t.L m).D := by
    rcases hm.eq_or_lt with rfl | h
    · exact hi
    exact t.grows n m h hi
  obtain ⟨m, he, hm⟩ := ((hc (x, i)).and (eventually_ge_atTop n)).exists
  rw [he]
  clear he
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m h ih =>
    rw [c.total_step, ih, add_eq_left]
    by_contra hn
    obtain ⟨j, k, -, hj, hk, hl⟩ := c.positive m (x, i) (lt_of_le_of_ne
      (c.bounded _ _).1 (Ne.symm hn))
    have hj' : i = j := ((t.L m).active _ _ hj).2 (hd m h)
    have hk' : i = k := ((t.L (m + 1)).active _ _ hk).2 (hd _ (by omega))
    rw [← hj', ← hk'] at hl
    norm_num at hl

private theorem transfer {m : ℕ} (x : X) {y z : Y} {δ : ℝ} (hd : 0 ≤ δ)
    (h₁ : ∀ j, (t.L m).w j y ≤ (t.L m).w j z + δ)
    (h₂ : ∀ j, (t.L (m + 1)).w j y ≤ (t.L (m + 1)).w j z + δ) :
    c.J m (x, y) ≤ c.J m (x, z) + δ := by
  obtain ⟨i, j, he⟩ := c.attained m (x, y)
  rw [he]
  apply le_trans _ (add_le_add_left (c.upper m (x, z) i j) δ)
  simp only [fee, ContinuousMap.coe_mk]
  rw [← min_add_add_right, ← min_add_add_right]
  exact min_le_min (h₁ i) (min_le_min (h₂ j) (le_add_of_nonneg_right hd))

private theorem add_tol {k n : ℕ} (h : k ≤ n) (p q : X × Y)
    (hh : ∀ m < k, c.J m p ≤ c.J m q + tol n) :
    c.total k p ≤ c.total k q + 1 / 100 := by
  have ht : (k : ℝ) * tol n ≤ 1 / 100 := by
    rw [tol, ← mul_div_assoc, div_le_div_iff₀ (by positivity) (by norm_num)]
    linarith [(Nat.cast_le (α := ℝ)).mpr h]
  have hsum := Finset.sum_le_sum (s := Finset.range k)
    (fun m hm ↦ hh m (Finset.mem_range.mp hm))
  simp only [Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, nsmul_eq_mul] at hsum
  exact hsum.trans (add_le_add_right ht _)

private theorem comparison (C : C(X × Y, ℝ))
    (hc : ∀ p, ∀ᶠ n in atTop, C p = c.total n p) (n : ℕ) (x : X) {i y : Y}
    (hi : (t.L n).w i y = 1) :
    c.total n (x, y) - 1 - 1 / 100 ≤ C (x, i) ∧ C (x, i) ≤ c.total n (x, y) + 1 / 100 := by
  have hne := hi.trans_ne one_ne_zero
  have hid := ((t.L n).active _ _ hne).1
  have h := t.fine n i y hne
  rw [c.total_at C hc n hid]
  constructor
  · cases n with
    | zero =>
      norm_num [total]
    | succ n =>
      have ht : c.total n (x, y) ≤ c.total n (x, i) + 1 / 100 := by
        apply c.add_tol (Nat.le_succ n)
        intro m hm
        apply c.transfer x (tol_pos _).le
        · intro j
          linarith [(abs_le.mp (h m (by omega) j)).2]
        · intro j
          linarith [(abs_le.mp (h (m + 1) (by omega) j)).2]
      rw [c.total_step, c.total_step]
      linarith [(c.bounded n (x, y)).2, (c.bounded n (x, i)).1]
  apply c.add_tol (le_refl n)
  intro m hm
  apply c.transfer x (tol_pos _).le
  · intro j
    linarith [(abs_le.mp (h m hm j)).1]
  intro j
  rcases (show m + 1 ≤ n from hm).eq_or_lt with rfl | hn
  · by_cases hj : (t.L (m + 1)).w j i = 0
    · rw [hj]
      exact add_nonneg ((t.L _).bounds _ _).1 (tol_pos _).le
    rw [← ((t.L _).active j i hj).2 hid, hi]
    exact ((t.L _).bounds _ _).2.trans (le_add_of_nonneg_right (tol_pos _).le)
  linarith [(abs_le.mp (h _ hn j)).1]

end Counter

end Tower

private theorem phase {u v : ℝ} (h : |u - v| ≤ 3)
    (hs : |Real.sin (u / 4) - Real.sin (v / 4)| ≤ 1 / 1000)
    (hc : |Real.cos (u / 4) - Real.cos (v / 4)| ≤ 1 / 1000) :
    |u - v| ≤ 1 / 20 := by
  have hu : |(u - v) / 4| ≤ 1 := by
    rw [abs_div, abs_of_pos (show (0 : ℝ) < 4 by norm_num)]
    linarith
  have bound : |Real.sin ((u - v) / 4)| ≤ 1 / 1000 + 1 / 1000 := by
    rw [sub_div, Real.sin_sub, show Real.sin (u / 4) * Real.cos (v / 4) -
        Real.cos (u / 4) * Real.sin (v / 4) =
        (Real.sin (u / 4) - Real.sin (v / 4)) * Real.cos (v / 4) -
        (Real.cos (u / 4) - Real.cos (v / 4)) * Real.sin (v / 4) by ring]
    apply le_trans (abs_sub _ _)
    rw [abs_mul, abs_mul]
    exact add_le_add ((mul_le_of_le_one_right (abs_nonneg _) (Real.abs_cos_le_one _)).trans hs)
      ((mul_le_of_le_one_right (abs_nonneg _) (Real.abs_sin_le_one _)).trans hc)
  have lower (a : ℝ) (ha : 0 ≤ a) (hb : a ≤ 1) : a ≤ 2 * Real.sin a := by
    have h₁ : a ^ 2 ≤ 1 := by nlinarith
    have h₂ : a ^ 3 ≤ a := by nlinarith [mul_le_mul_of_nonneg_right h₁ ha]
    linarith [Real.sin_ge_sub_cube ha]
  have hh := lower _ (abs_nonneg _) hu
  rw [show |(u - v) / 4| = |u - v| / 4 by
    rw [abs_div, abs_of_pos (show (0 : ℝ) < 4 by norm_num)]] at hh
  rw [abs_le] at bound
  rcases le_total v u with h | h
  · rw [abs_of_nonneg (sub_nonneg.mpr h)] at hh ⊢
    linarith
  rw [abs_of_nonpos (sub_nonpos.mpr h), neg_div, Real.sin_neg] at hh
  rw [abs_of_nonpos (sub_nonpos.mpr h)]
  linarith

private theorem backwards {k : ℕ} {P : ℕ → Prop} (he : ∀ᶠ n in atTop, P n)
    (h : ∀ n ≥ k, P (n + 1) → P n) : ∀ n ≥ k, P n := by
  obtain ⟨N, hn⟩ := eventually_atTop.mp he
  have aux (j : ℕ) : ∀ n ≥ k, N ≤ n + j → P n := by
    induction j with
    | zero => exact fun n _ hj ↦ hn n hj
    | succ j ih => exact fun n hk hj ↦ h n hk (ih _ (by omega) (by omega))
  exact fun n hk ↦ aux N n hk (by omega)

namespace Tower

private def Close (t : Tower s) (f : C(X × Y, ℝ)) (p : X × Y) (k : ℕ) : Prop :=
  ∀ n ≥ k, ∀ i, (t.L n).w i p.2 = 1 →
    |f (p.1, i) - f p| ≤ 3 → |f (p.1, i) - f p| ≤ 1 / 20

namespace Counter

variable {t : Tower s} {f : C(X × Y, ℝ)} (c : Counter t f)

private theorem small (C : C(X × Y, ℝ))
    (hc : ∀ p, ∀ᶠ n in atTop, C p = c.total n p)
    (p : X × Y) {k : ℕ} (hk : t.Close C p k) :
    ∀ n ≥ k, c.J n p ≤ 1 / 10 := by
  have lower : ∀ n ≥ k, C p - c.total n p ≤ 1 / 10 := by
    apply backwards
    · filter_upwards [hc p] with n hn
      rw [hn]
      norm_num
    intro n hn h
    obtain ⟨i, hi⟩ := (t.L n).hit p.2
    have he := c.comparison C hc n p.1 hi
    obtain ⟨m, hm, hnm⟩ := ((hc p).and (eventually_ge_atTop n)).exists
    have hle : c.total n p ≤ C p := (c.total_mono p hnm).trans_eq hm.symm
    rw [c.total_step] at h
    have ha : |C (p.1, i) - C p| ≤ 3 :=
      abs_le.mpr ⟨by linarith [(c.bounded n p).2], by linarith⟩
    linarith [(abs_le.mp (hk n hn i hi ha)).1]
  intro n hn
  obtain ⟨m, hm, hnm⟩ := ((hc p).and (eventually_gt_atTop n)).exists
  have hle : c.total (n + 1) p ≤ C p := (c.total_mono p hnm).trans_eq hm.symm
  rw [c.total_step] at hle
  linarith [lower n hn]

private theorem track [T1Space Y] (C : C(X × Y, ℝ))
    (hc : ∀ p, ∀ᶠ n in atTop, C p = c.total n p)
    (p : X × Y) {k : ℕ} (hk : t.Close C p k) (hf : t.Close f p k) :
    ∀ n ≥ k, ∀ i, (t.L n).w i p.2 = 1 → |f (p.1, i) - f p| ≤ 1 / 20 := by
  apply backwards
  · obtain ⟨N, hn⟩ := t.nearby f p (by norm_num : (0 : ℝ) < 1 / 20)
    filter_upwards [eventually_ge_atTop N] with n h i hi
    exact (hn.self_of_nhds n h _ (hi.trans_ne one_ne_zero)).le
  intro n hn h i hi
  obtain ⟨j, hj⟩ := (t.L (n + 1)).hit p.2
  have hcost := (c.upper n p i j).trans (c.small C hc p hk n hn)
  simp only [fee, ContinuousMap.coe_mk, hi, hj, min_le_iff, cost, max_le_iff] at hcost
  have hdiff : |f (p.1, i) - f (p.1, j)| ≤ 1 := by
    rcases hcost with h' | h' | h'
    · linarith
    · linarith
    linarith
  apply hf n hn i hi
  rw [abs_le] at hdiff
  exact abs_le.mpr ⟨by linarith [(abs_le.mp (h _ hj)).1], by linarith [(abs_le.mp (h _ hj)).2]⟩

end Counter

variable (t : Tower s) [Nonempty Y]

private theorem error_bound [T1Space Y] (f : C(X × Y, ℝ)) :
    ∃ B : C(X × Y, ℝ), (∀ p, 0 ≤ B p) ∧
      ∀ p (n : ℕ), B p < n → ∀ i, (t.L n).w i p.2 = 1 →
        |f (p.1, i) - f p| ≤ 1 / 1000 := by
  let u (n : ℕ) (i : Y) : C(X × Y, ℝ) :=
    ⟨fun p ↦ (t.L n).w i p.2 * |f (p.1, i) - f p|, by
      have := ((t.L n).w i).continuous
      fun_prop⟩
  have hl (n) : LocallyFinite fun i ↦ {p | u n i p ≠ 0} :=
    ((t.L n).lf.preimage_continuous continuous_snd).subset fun _ _ h ↦ left_ne_zero_of_mul h
  choose M hm using fun n ↦ maximum (u n) (hl n) fun _ _ ↦
    mul_nonneg ((t.L _).bounds _ _).1 (abs_nonneg _)
  let v (n : ℕ) : C(X × Y, ℝ) := ⟨fun p ↦ (2000 * M n p - 1) * n, by fun_prop⟩
  obtain ⟨B, hb⟩ := envelope v fun p ↦ by
    obtain ⟨N, hn⟩ := t.nearby f p (by norm_num : (0 : ℝ) < 1 / 2000)
    refine ⟨N, ?_⟩
    filter_upwards [hn] with z hz
    intro n h
    obtain ⟨i, hi⟩ := (hm n z).1
    have hle : M n z ≤ 1 / 2000 := by
      rw [hi]
      by_cases hne : (t.L n).w i z.2 = 0
      · simp [u, hne]
      exact (mul_le_of_le_one_left (abs_nonneg _) ((t.L n).bounds i z.2).2).trans
        (hz n h i hne).le
    exact mul_nonpos_of_nonpos_of_nonneg (by linarith) (Nat.cast_nonneg n)
  refine ⟨B, fun p ↦ (hb p).1, fun p n hn i hi ↦ ?_⟩
  have hle := (hm n p).2 i
  simp only [u, ContinuousMap.coe_mk, hi, one_mul] at hle
  by_contra! h
  apply hn.not_ge
  exact (le_mul_of_one_le_left (Nat.cast_nonneg n) (show 1 ≤ 2000 * M n p - 1 by
    linarith)).trans ((hb p).2.1 n)

variable [T1Space Y] {A : Set X}

omit [T1Space Y] [Nonempty Y] in
private theorem lift_test (he : IsCStarEmbedded (A ×ˢ (univ : Set Y)))
    (f : C(A × Y, ℝ)) (hf : ∀ p, |f p| ≤ 1) :
    ∃ g : C(X × Y, ℝ), ∀ (a : A) y, g (a.val, y) = f (a, y) := by
  let u : C(↥(A ×ˢ (univ : Set Y)), A × Y) :=
    ⟨fun p ↦ (⟨p.val.1, p.property.1⟩, p.val.2),
      (((continuous_fst.comp continuous_subtypeVal).subtype_mk _).prodMk
        (continuous_snd.comp continuous_subtypeVal))⟩
  obtain ⟨g, hg⟩ := he (f.comp u) ⟨1, fun _ ↦ hf _⟩
  exact ⟨g, fun a y ↦ hg ⟨(a, y), a.property, trivial⟩⟩

private theorem scale (he : IsCStarEmbedded (A ×ˢ (univ : Set Y))) (f : C(A × Y, ℝ)) :
    ∃ B : C(X × Y, ℝ), (∀ z, 0 ≤ B z) ∧
      ∀ (a : A) y (k : ℕ), B (a.val, y) < k → t.Close f (a, y) k := by
  obtain ⟨g, hg⟩ := lift_test he ⟨fun p ↦ Real.sin (f p / 4), by fun_prop⟩
    (fun _ ↦ Real.abs_sin_le_one _)
  obtain ⟨h, hh⟩ := lift_test he ⟨fun p ↦ Real.cos (f p / 4), by fun_prop⟩
    (fun _ ↦ Real.abs_cos_le_one _)
  obtain ⟨G, hG, hs⟩ := t.error_bound g
  obtain ⟨H, hH, hc⟩ := t.error_bound h
  refine ⟨G + H, fun z ↦ add_nonneg (hG z) (hH z), fun a y k hk n hn i hi hlt ↦ ?_⟩
  have hle : (k : ℝ) ≤ n := Nat.cast_le.mpr hn
  change G (a.val, y) + H (a.val, y) < k at hk
  apply phase hlt
  · have h₁ := hs (a.val, y) n (by linarith [hH (a.val, y)]) i hi
    simpa only [hg, ContinuousMap.coe_mk] using h₁
  have h₂ := hc (a.val, y) n (by linarith [hG (a.val, y)]) i hi
  simpa only [hh, ContinuousMap.coe_mk] using h₂

include t in
private theorem majorize (ha : IsCEmbedded A)
    (he : IsCStarEmbedded (A ×ˢ (univ : Set Y))) (f : C(A × Y, ℝ)) :
    ∃ G : C(X × Y, ℝ), ∀ (a : A) y, f (a, y) ≤ G (a.val, y) := by
  obtain ⟨c⟩ := t.counter f
  obtain ⟨C, hc⟩ := c.result
  obtain ⟨B₁, b₁, h₁⟩ := t.scale he f
  obtain ⟨B₂, b₂, h₂⟩ := t.scale he C
  let B := B₁ + B₂
  choose g hg using fun i ↦ ha ⟨fun a ↦ f (a, i), by fun_prop⟩
  let u (n) (i) : C(X × Y, ℝ) := ⟨fun z ↦ (t.L n).w i z.2 * (|g i z.1| + 1), by
    have := ((t.L n).w i).continuous
    fun_prop⟩
  have hl (n) : LocallyFinite fun i ↦ {p | u n i p ≠ 0} :=
    ((t.L n).lf.preimage_continuous continuous_snd).subset fun _ _ h ↦ left_ne_zero_of_mul h
  choose M hm using fun n ↦ maximum (u n) (hl n) fun _ _ ↦
    mul_nonneg ((t.L _).bounds _ _).1 (add_nonneg (abs_nonneg _) zero_le_one)
  let v (n : ℕ) : C(X × Y, ℝ) := ⟨fun z ↦ weight B n z * M n z, by fun_prop⟩
  obtain ⟨G, hG⟩ := envelope v fun p ↦ by
    obtain ⟨N, hn⟩ := weight_loc B p
    refine ⟨N, ?_⟩
    filter_upwards [hn] with z hz
    intro n h
    simp [v, hz n h]
  refine ⟨G, fun a y ↦ ?_⟩
  let z := (a.val, y)
  obtain ⟨n, hn⟩ := weight_one B z (add_nonneg (b₁ _) (b₂ _))
  obtain ⟨i, hi⟩ := (t.L n).hit y
  have hB : B₁ z + B₂ z < n := weight_lt B n z (hn.trans_ne one_ne_zero)
  have he₁ := h₁ a y n (show B₁ z < n by linarith [b₂ z])
  have he₂ := h₂ a y n (show B₂ z < n by linarith [b₁ z])
  have hh : |f (a, i) - f (a, y)| ≤ 1 / 20 := c.track C hc (a, y) he₂ he₁ n le_rfl i hi
  apply le_trans _ ((hG z).2.1 n)
  simp only [v, ContinuousMap.coe_mk, hn, one_mul]
  apply le_trans _ ((hm n z).2 i)
  simp only [u, ContinuousMap.coe_mk, z, hi, one_mul, hg]
  linarith [(abs_le.mp hh).1, le_abs_self (f (a, i))]

end Tower

/-- Continuous majorants on the product with a stratifiable space from
ordinary extensions on the first factor and bounded extensions on the product. -/
public theorem majorize_stratifiable {A : Set X} (hy : IsStratifiableSpace Y)
    (ha : IsCEmbedded A) (he : IsCStarEmbedded (A ×ˢ (univ : Set Y))) :
    IsUOmegaEmbedded (A ×ˢ (univ : Set Y)) := by
  intro f
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨0, fun x ↦ isEmptyElim x.val.2⟩
  obtain ⟨ht, G, hg, hc, hm⟩ := hy
  let s : Strata Y := ⟨G, hg, hc, hm⟩
  obtain ⟨t⟩ := s.tower
  let u : C(A × Y, ↥(A ×ˢ (univ : Set Y))) :=
    ⟨fun p ↦ ⟨(p.1.val, p.2), p.1.property, trivial⟩,
      ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd).subtype_mk _⟩
  obtain ⟨g, h⟩ := t.majorize ha he (f.comp u)
  exact ⟨g, fun x ↦ h ⟨x.val.1, x.property.1⟩ x.val.2⟩

/-- Ohta and Yamazaki's Question 7(ii), TBE-OP-3070. -/
public theorem op3070 : OhtaYamazakiStratifiableCStarEmbeddedImpliesUOmega :=
  fun _ _ _ _ _ _ hy ha he ↦ majorize_stratifiable hy ha he

end TopologyByExample.OpenProblems.Resolved.ProductExtension
