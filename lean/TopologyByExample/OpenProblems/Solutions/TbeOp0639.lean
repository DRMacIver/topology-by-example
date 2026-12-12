/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0639.Cover

/-!
# A Whyburn function space of uncountable tightness

For TBE-OP-0639 (Bella and Yaschenko, Tkachuk's problem book, volume 2, 4.2.1),
use the space of a bounding scale from `Space`. Its level points witness the failure
of the Lindelöf property. Countable tightness of the pointwise function space would
imply this property by `lindelofSpace_of_countablyTight_cp`.

To approximate a function in the closure of a set, at each precision take a closed
selection covering all tuples of levels up to a prescribed length, with uniform
control on a growing finite part of the grid and its column limits. A different
function differs somewhere on the grid and so has a neighbourhood missing all
sufficiently late selections.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0639

open X TbeOp1454 TkachukCpOpenProblems

/-- The finite part of the grid and its column limits checked at stage `n`. -/
def sample (n : ℕ) : Finset X := by
  classical
  exact ((Finset.range n).image tip) ∪
    ((Finset.range n ×ˢ Finset.range n).image fun p => cell p.1 p.2)

theorem cell_eventually (i j : ℕ) : ∀ᶠ n in atTop, cell i j ∈ sample n := by
  classical
  filter_upwards [eventually_gt_atTop i, eventually_gt_atTop j] with n hi hj
  exact Finset.mem_union_right _ (Finset.mem_image.mpr
    ⟨(i, j), Finset.mem_product.mpr ⟨Finset.mem_range.mpr hi, Finset.mem_range.mpr hj⟩, rfl⟩)

theorem sample_eventually (x : X) :
    ∀ᶠ n in atTop, x ∈ sample n ∨ x ∈ range level := by
  classical
  cases x with
  | cell i j => exact (cell_eventually i j).mono fun _ h => Or.inl h
  | tip i =>
    filter_upwards [eventually_gt_atTop i] with n hi
    exact Or.inl (Finset.mem_union_left _
      (Finset.mem_image_of_mem tip (Finset.mem_range.mpr hi)))
  | level a => exact Eventually.of_forall fun _ => Or.inr (mem_range_self _)

/-- The prescribed errors tend to zero. -/
def tol (n : ℕ) := (1 : ℝ) / (n + 1 : ℝ)

theorem tol_pos (n) : 0 < tol n := by unfold tol; positivity

theorem tol_small {ε : ℝ} (h : 0 < ε) : ∀ᶠ n in atTop, tol n < ε :=
  tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds h)

variable {A : Set (CpSpace X)} {z : CpSpace X}

theorem approx_finite (hz : z ∈ closure A) {r : ℝ} (hr : 0 < r) (D : Finset X) :
    ∃ f ∈ A, ∀ x ∈ D, err z f x < r := by
  let U := ⋂ x ∈ D, {f | err z f x < r}
  have ho : IsOpen U := isOpen_biInter_finset fun x _ =>
    isOpen_lt (eval_continuous _ _) continuous_const
  have hu : z ∈ U := mem_iInter₂.mpr fun x _ => by simp [err, hr]
  obtain ⟨f, hf, ha⟩ := mem_closure_iff.mp hz U ho hu
  exact ⟨f, ha, mem_iInter₂.mp hf⟩

/-- A closed choice at one precision. -/
theorem stage (hz : z ∈ closure A) (k : ℕ) :
    ∃ B ⊆ A, IsClosed B ∧ (∀ f ∈ B, ∀ x ∈ sample k, err z f x < tol k) ∧
      ∀ F : Finset Index, F.card ≤ k → ∃ f ∈ B, ∀ i ∈ F, err z f (level i) < tol k := by
  classical
  obtain ⟨t, ht, hts⟩ := exists_between (tol_pos k)
  obtain ⟨r, hr, hrt⟩ := exists_between ht
  let P := {f ∈ A | ∀ x ∈ sample k, err z f x < r}
  have hP (G : Finset Index) : ∃ f ∈ P, ∀ j ∈ G, err z f (level j) < r := by
    obtain ⟨f, hf, h⟩ := approx_finite hz hr (sample k ∪ G.image level)
    exact ⟨f, ⟨hf, fun x hx => h x (Finset.mem_union_left _ hx)⟩,
      fun j hj => h _ (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hj))⟩
  obtain ⟨B, hb, hc, h⟩ := cover_tuples hrt hts hP k
  refine ⟨B, fun _ hf => (hb hf).1, hc, fun f hf x hx =>
    ((hb hf).2 _ hx).trans (hrt.trans hts), ?_⟩
  intro F hF
  let e : F → Fin k := Fin.castLE hF ∘ F.equivFin
  have he : Function.Injective e := (Fin.castLE_injective hF).comp F.equivFin.injective
  obtain ⟨f, hf, h'⟩ := h (Function.extend e Subtype.val (fun _ => ⊥))
  refine ⟨f, hf, fun i hi => ?_⟩
  have h'' := h' (e ⟨i, hi⟩)
  rwa [he.extend_apply] at h''

/-- Simultaneous approximation on each finite set gives pointwise closure. -/
theorem closure_of_approx
    (h : ∀ D : Finset X, ∀ n, ∃ f ∈ A, ∀ x ∈ D, err z f x < tol n) :
    z ∈ closure A := by
  classical
  choose f hf he using h
  let g : Finset X × ℕ → CpSpace X := fun p => f p.1 p.2
  refine mem_closure_of_tendsto (b := atTop) (f := g) (tendsto_cpSpace ?_)
    (Eventually.of_forall fun _ => hf _ _)
  intro x
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  obtain ⟨n, hn⟩ := eventually_atTop.mp (tol_small hε)
  filter_upwards [eventually_ge_atTop (({x} : Finset X), n)] with p hp
  rw [Real.dist_eq]
  exact (he p.1 p.2 x (hp.1 (Finset.mem_singleton_self x))).trans (hn _ hp.2)

/-- The dense grid distinguishes any two continuous functions. -/
theorem exists_cell {g : CpSpace X} (h : g ≠ z) :
    ∃ i j, 0 < err z g (cell i j) := by
  by_contra! hle
  have he (i j) : g.val (cell i j) = z.val (cell i j) :=
    sub_eq_zero.mp (abs_eq_zero.mp ((hle i j).antisymm (abs_nonneg _)))
  have hc := isClosed_eq g.property z.property
  apply h
  apply Subtype.ext
  funext x
  cases x with
  | cell i j => exact he i j
  | tip i => exact hc.mem_of_tendsto (tendsto_tip i) (Eventually.of_forall (he i))
  | level a => exact hc.mem_of_tendsto (tendsto_graph a) (Eventually.of_forall fun n => he n _)

/-- The pointwise function space of the scale space is Whyburn. -/
theorem whyburn : IsWhyburnSpace (CpSpace X) := by
  classical
  rintro A z ⟨hz, hza⟩
  choose B hb hc hs ht using stage hz
  have hu : (⋃ n, B n) ⊆ A := iUnion_subset hb
  refine ⟨_, hu, eq_singleton_iff_unique_mem.mpr ⟨⟨?_, fun h => hza (hu h)⟩, ?_⟩⟩
  · apply closure_of_approx
    intro D n
    let p : X → Index
      | level i => i
      | _ => ⊥
    have hD := (eventually_all_finset D).mpr fun x _ => sample_eventually x
    obtain ⟨k, hk, htol, hcard⟩ := (hD.and ((tol_small (tol_pos n)).and
      (eventually_ge_atTop D.card))).exists
    obtain ⟨f, hf, h⟩ := ht k (D.image p) (Finset.card_image_le.trans hcard)
    refine ⟨f, mem_iUnion.mpr ⟨k, hf⟩, fun x hx => lt_trans ?_ htol⟩
    rcases hk x hx with h' | ⟨i, rfl⟩
    · exact hs k f hf _ h'
    exact h (p (level i)) (Finset.mem_image_of_mem _ hx)
  · rintro g ⟨hg, hn⟩
    by_contra hne
    obtain ⟨i, j, h⟩ := exists_cell hne
    obtain ⟨r, hr, he⟩ := exists_between h
    obtain ⟨k, hk⟩ := eventually_atTop.mp ((cell_eventually i j).and (tol_small hr))
    let U := {f | r < err z f (cell i j)}
    have ho : IsOpen U := isOpen_lt continuous_const (eval_continuous z _)
    have hsub : (⋃ n, B n) ∩ U ⊆ ⋃ n ∈ Finset.range k, B n := by
      rintro f ⟨hB, hf⟩
      obtain ⟨n, hfn⟩ := mem_iUnion.mp hB
      refine mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr ?_, hfn⟩
      by_contra! hkn
      exact hf.not_ge ((hs n f hfn _ (hk n hkn).1).trans (hk n hkn).2).le
    have hmem := closure_minimal hsub (isClosed_biUnion_finset fun n _ => hc n)
      (ho.closure_inter ⟨hg, he⟩)
    obtain ⟨n, _, hgn⟩ := mem_iUnion₂.mp hmem
    exact hn (mem_iUnion.mpr ⟨n, hgn⟩)

/-- TBE-OP-0639 has a negative answer in ZFC. -/
theorem disproof : ¬CpWhyburnImpliesCountablyTight :=
  fun h => not_countablyTight (h X inferInstance whyburn)

end TopologyByExample.OpenProblems.Solutions.TbeOp0639
