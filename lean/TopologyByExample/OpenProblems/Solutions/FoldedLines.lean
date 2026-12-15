/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.NumberTheory.Real.Irrational
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CuratedPruningPass2

/-!
# Arc-connected spaces with a countable dispersion set

Start with a family of real lines parametrized by a totally disconnected
space B. At each rational coordinate identify all labels. At irrational
coordinates identify t with −t on the same line. Use the quotient topology.

The negative half of one line and positive half of another then give a
continuous injection of the real line. Any two points lie on such a line.
Deleting the rational points leaves a totally disconnected space because
the absolute coordinate is continuous and each irrational fiber is a copy
of B. Those copies are closed, so we can prescribe large closed discrete
subspaces or a copy of βℕ.

Conversely, in a nontrivial arc-connected space any dispersion set is
dense. Indeed every nonempty open set contains a nonconstant initial
segment of an arc.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.FoldedLines

open FrontierMined

noncomputable section

private inductive X (B : Type)
  | rat (r : ℝ) (hr : ¬Irrational r)
  | other (r : ℝ) (hr : Irrational r) (hp : 0 < r) (b : B)

variable {B : Type}

open X

private theorem irr_abs {r : ℝ} (h : Irrational r) : Irrational |r| := by
  rcases le_total 0 r with he | he
  · rwa [abs_of_nonneg he]
  · rw [abs_of_nonpos he]
    exact h.neg

private def q (p : ℝ × B) : X B := by
  classical
  exact if h : Irrational p.1 then other |p.1| (irr_abs h) (abs_pos.mpr h.ne_zero) p.2
    else rat p.1 h

private theorem q_irr {r : ℝ} (hr : Irrational r) (b : B) :
    q (r, b) = other |r| (irr_abs hr) (abs_pos.mpr hr.ne_zero) b := by
  simp [q, hr]

private theorem q_rat {r : ℝ} (hr : ¬Irrational r) (b : B) :
    q (r, b) = rat r hr := by
  simp [q, hr]

private def height : X B → ℝ
  | rat r _ => |r|
  | other r _ _ _ => r

private theorem height_q (p : ℝ × B) : height (q p) = |p.1| := by
  unfold q
  split <;> rfl

variable [TopologicalSpace B]

private instance : TopologicalSpace (X B) := coinduced q inferInstance

private theorem cont_q : Continuous (q (B := B)) := continuous_coinduced_rng

private theorem cont_height : Continuous (height (B := B)) := by
  apply continuous_coinduced_dom.mpr
  simpa only [Function.comp_def, height_q] using
    (continuous_fst : Continuous (Prod.fst : ℝ × B → ℝ)).abs

private def line (b c : B) (r : ℝ) : X B := if r ≤ 0 then q (r, b) else q (r, c)

private theorem cont_line (b c : B) : Continuous (line b c) := by
  have hc (a : B) : Continuous (fun t : ℝ ↦ q (t, a)) :=
    cont_q.comp (continuous_id.prodMk continuous_const)
  exact (hc b).if_le (hc c) continuous_id continuous_const fun r h ↦ by
    change r = 0 at h
    subst r
    have hn : ¬Irrational 0 := fun h ↦ h.ne_zero rfl
    rw [q_rat hn, q_rat hn]

omit [TopologicalSpace B] in
private theorem line_inj {b c : B} (hbc : b ≠ c) : Function.Injective (line b c) := by
  intro r s he
  have ha : |r| = |s| := by
    have h := congrArg height he
    unfold line at h
    split at h <;> split at h <;> simpa only [height_q] using h
  rcases abs_eq_abs.mp ha with h | h
  · exact h
  subst r
  by_cases hs : Irrational s
  · unfold line at he
    rcases hs.ne_zero.lt_or_gt with h | h
    · rw [ite_eq_right (by linarith), ite_eq_left h.le, q_irr hs.neg, q_irr hs] at he
      exact (hbc (other.inj he).2.symm).elim
    · rw [ite_eq_left (by linarith), ite_eq_right h.not_ge, q_irr hs.neg, q_irr hs] at he
      exact (hbc (other.inj he).2).elim
  · have hn : ¬Irrational (-s) := fun h ↦ hs h.of_neg
    unfold line at he
    split at he <;> split at he <;> rw [q_rat hn, q_rat hs] at he <;> exact rat.inj he

omit [TopologicalSpace B] in
private theorem through [Nontrivial B] (x y : X B) :
    ∃ b c : B, b ≠ c ∧ x ∈ range (line b c) ∧ y ∈ range (line b c) := by
  classical
  let label : X B → B
    | rat _ _ => Classical.arbitrary B
    | other _ _ _ b => b
  have on_line (b c : B) (z : X B) (h : label z = b ∨ label z = c) :
      z ∈ range (line b c) := by
    cases z with
    | rat r hr =>
      refine ⟨r, ?_⟩
      unfold line
      split <;> exact q_rat hr _
    | other r hr hp a =>
      change a = b ∨ a = c at h
      rcases h with rfl | rfl
      · refine ⟨-r, ?_⟩
        unfold line
        rw [ite_eq_left (by linarith), q_irr hr.neg]
        simp [abs_of_pos hp]
      · refine ⟨r, ?_⟩
        unfold line
        rw [ite_eq_right hp.not_ge, q_irr hr]
        simp [abs_of_pos hp]
  by_cases h : label x = label y
  · obtain ⟨c, hc⟩ := exists_ne (label x)
    exact ⟨label x, c, hc.symm, on_line _ _ x (.inl rfl), on_line _ _ y (.inl h.symm)⟩
  exact ⟨label x, label y, h, on_line _ _ x (.inl rfl), on_line _ _ y (.inr rfl)⟩

private instance [Nontrivial B] : InjectivelyPathConnectedSpace (X B) where
  exists_injective_path x y h := by
    obtain ⟨b, c, hbc, ⟨r, rfl⟩, ⟨s, rfl⟩⟩ := through x y
    have hrs : s - r ≠ 0 := sub_ne_zero.mpr fun he ↦ h (congrArg _ he.symm)
    let p : Path (line b c r) (line b c s) := {
      toFun t := line b c (r + t.val * (s - r))
      continuous_toFun := (cont_line b c).comp (by fun_prop)
      source' := by simp
      target' := by simp }
    exact ⟨p, fun _ _ e ↦ Subtype.ext (mul_right_cancel₀ hrs
      (add_left_cancel (line_inj hbc e)))⟩

private theorem fiber {r : ℝ} (hr : Irrational r) (hp : 0 < r) :
    IsClosedEmbedding (other r hr hp : B → X B) := by
  rw [IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap]
  refine ⟨?_, fun _ _ he ↦ (other.inj he).2, ?_⟩
  · have he : (other r hr hp : B → X B) = fun b ↦ q (r, b) := by
      ext b
      rw [q_irr hr]
      simp [abs_of_pos hp]
    rw [he]
    exact cont_q.comp (continuous_const.prodMk continuous_id)
  · intro S hs
    apply isClosed_coinduced.mpr
    have he : q ⁻¹' (other r hr hp '' S) = {p : ℝ × B | |p.1| = r} ∩ Prod.snd ⁻¹' S := by
      ext ⟨t, b⟩
      by_cases ht : Irrational t
      · simp [q_irr ht, eq_comm, and_comm]
      · have hn : |t| ≠ r := by
          intro e
          rw [← e] at hr
          rcases le_total 0 t with h | h
          · exact ht (by rwa [abs_of_nonneg h] at hr)
          · rw [abs_of_nonpos h] at hr
            exact ht hr.of_neg
        simp [q_rat ht, hn]
    rw [he]
    exact (isClosed_eq continuous_fst.abs continuous_const).inter (hs.preimage continuous_snd)

private instance [TotallyDisconnectedSpace B] : HasCountableDispersionSet (X B) where
  exists_set := by
    let ratMap (a : ℚ) : X B := rat a (fun h ↦ h.ne_rat a rfl)
    refine ⟨range ratMap, countable_range _, ?_⟩
    intro S hS hs
    have hirr (x : X B) (hx : x ∈ S) : Irrational (height x) := by
      cases x with
      | rat r hr =>
        obtain ⟨a, ha⟩ := not_not.mp (show ¬¬r ∈ range (Rat.cast : ℚ → ℝ) from hr)
        subst r
        exact (hS hx ⟨a, rfl⟩).elim
      | other _ hr _ _ => exact hr
    have hd := hs.image height cont_height.continuousOn
    have hle (x y : X B) (hx : x ∈ S) (hy : y ∈ S) : height y ≤ height x := by
      by_contra! h
      obtain ⟨a, ha, hb⟩ := exists_rat_btwn h
      obtain ⟨z, hz, he⟩ := hd.Icc_subset (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
        ⟨ha.le, hb.le⟩
      exact (hirr _ hz).ne_rat a he
    rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact subsingleton_empty
    have hp : 0 < height x := by
      cases x with
      | rat r _ => exact lt_of_le_of_ne (abs_nonneg _) (hirr _ hx).ne_zero.symm
      | other _ _ hp _ => exact hp
    have ht := (fiber (B := B) (hirr _ hx) hp).isEmbedding.isTotallyDisconnected_range.mpr
      inferInstance
    refine ht _ ?_ hs
    intro y hy
    have he := le_antisymm (hle x y hx hy) (hle y x hy hx)
    cases y with
    | rat r hr =>
      have h' := hirr _ hy
      change Irrational |r| at h'
      rcases le_total 0 r with h | h
      · exact (hr (by rwa [abs_of_nonneg h] at h')).elim
      · rw [abs_of_nonpos h] at h'
        exact (hr h'.of_neg).elim
    | other r hr hp b =>
      change r = height x at he
      subst r
      exact ⟨b, rfl⟩

private instance [T1Space B] : T1Space (X B) where
  t1 x := by
    cases x with
    | other r hr hp b =>
      simpa using (fiber hr hp).isClosedMap {b} isClosed_singleton
    | rat r hr =>
      apply isClosed_coinduced.mpr
      have he : q ⁻¹' ({rat r hr} : Set (X B)) = {p : ℝ × B | p.1 = r} := by
        ext ⟨s, b⟩
        by_cases h : Irrational s
        · have hn : s ≠ r := fun e ↦ hr (e ▸ h)
          simp [q_irr h, hn]
        · simp [q_rat h]
      rw [he]
      exact isClosed_eq continuous_fst continuous_const

private theorem separable {Y : Type} [TopologicalSpace Y] [InjectivelyPathConnectedSpace Y]
    [d : HasCountableDispersionSet Y] : SeparableSpace Y := by
  cases subsingleton_or_nontrivial Y
  · infer_instance
  obtain ⟨D, hc, hd⟩ := d.exists_set
  refine ⟨D, hc, dense_iff_inter_open.mpr ?_⟩
  rintro U ho ⟨x, hx⟩
  obtain ⟨y, hne⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ hne.symm
  have h : p ⁻¹' U ∈ 𝓝 (0 : I) := (ho.preimage p.continuous).mem_nhds (by simpa using hx)
  obtain ⟨t, ht, hs⟩ := exists_Ico_subset_of_mem_nhds h ⟨1, zero_lt_one⟩
  by_contra hm
  have hsub : p '' Ico 0 t ⊆ Dᶜ := by
    rintro _ ⟨s, hst, rfl⟩ hD
    exact hm ⟨_, hs hst, hD⟩
  have ht' := hd _ hsub (isPreconnected_Ico.image _ p.continuous.continuousOn)
  obtain ⟨u, hu, hut⟩ := exists_between ht
  exact hu.ne (hp (ht' (mem_image_of_mem p ⟨le_rfl, ht⟩) (mem_image_of_mem p ⟨hu.le, hut⟩)))

private abbrev Beta := X (Ultrafilter ℕ)

private instance : Nontrivial (Ultrafilter ℕ) :=
  ⟨pure 0, pure 1, Ultrafilter.pure_injective.ne zero_ne_one⟩

private instance : ContainsBetaNat Beta := by
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  exact ⟨⟨_, (fiber hr hp).isEmbedding⟩⟩

private theorem not_tight : ¬CountablyTightSpace Beta :=
  CompactHausdorff.containsBetaNat_not_countablyTight

private theorem not_seq : ¬SequentialSpace Beta :=
  fun _ ↦ not_tight CompactHausdorff.sequential_countablyTight

private structure Large where
  val : Set (Set ℝ)

private instance : TopologicalSpace Large := ⊥
private instance : DiscreteTopology Large := ⟨rfl⟩

private theorem large : 2 ^ 𝔠 < #Large := by
  have h := Cardinal.mk_le_of_injective (show Function.Injective Large.mk from
    fun _ _ e ↦ congrArg Large.val e)
  rw [mk_set, mk_set, mk_real] at h
  exact (cantor _).trans_le h

private theorem uncountable : ¬Countable Large := by
  intro h
  exact large.not_ge (mk_le_aleph0.trans (aleph0_lt_continuum.trans (cantor _)).le)

private instance : Nontrivial Large := by
  by_contra! h
  exact uncountable inferInstance

private abbrev Big := X Large

private theorem too_big : ¬#Big ≤ 2 ^ 𝔠 := by
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  exact (large.trans_le (Cardinal.mk_le_of_injective (fiber (B := Large) hr hp).injective)).not_ge

private theorem not_lindelof : ¬LindelofSpace Big := by
  intro h
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  have : LindelofSpace Large := (fiber hr hp).LindelofSpace
  exact uncountable countable_of_Lindelof_of_discrete

private theorem not_hereditarily_separable : ¬HereditarilySeparableSpace Big := by
  intro h
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  let e := (fiber (B := Large) hr hp).isEmbedding.toHomeomorph.symm
  have := h.out (range (other r hr hp : Large → Big))
  exact uncountable (separableSpace_iff_countable.mp
    (e.surjective.denseRange.separableSpace e.continuous))

end

public section

/-- TBE-OP-9465. Arc-connected with a countable dispersion set, not countably tight. -/
theorem op9465 : Curated100Frontier9465 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9674. Arc-connected with a countable dispersion set, not Fréchet–Urysohn. -/
theorem op9674 : Curated100Frontier9674 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, fun _ ↦ not_seq inferInstance⟩

/-- TBE-OP-9927. Arc-connected spaces with a countable dispersion set satisfy ccc. -/
theorem op9927 : ¬Curated100Frontier9927 := by
  rintro ⟨Y, _, _, _, h⟩
  have : SeparableSpace Y := separable
  exact h fun _ ho hd ↦ hd.countable_of_isOpen (fun i hi ↦ (ho i hi).1)
    (fun i hi ↦ (ho i hi).2)

/-- TBE-OP-9943. Arc-connected with a countable dispersion set, not sequential. -/
theorem op9943 : Curated100Frontier9943 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-9967. Arc-connected with a countable dispersion set and a copy of βℕ. -/
theorem op9967 : Curated100Frontier9967 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10396. Arc-connected spaces with a countable dispersion set are separable. -/
theorem op10396 : ¬Curated100Frontier10396 := by
  rintro ⟨_, _, _, _, h⟩
  exact h separable

/-- TBE-OP-10423. Arc-connected with a countable dispersion set, not hereditarily separable. -/
theorem op10423 : Curated100Frontier10423 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_hereditarily_separable⟩

/-- TBE-OP-10515. Arc-connected with a countable dispersion set, not Lindelöf. -/
theorem op10515 : Curated100Frontier10515 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_lindelof⟩

/-- TBE-OP-10551. Arc-connected with a countable dispersion set, not hereditarily Lindelöf. -/
theorem op10551 : Curated100Frontier10551 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-10819. Arc-connected with a countable dispersion set, not radial. -/
theorem op10819 : Curated100Frontier10819 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, containsBetaNat_not_radialSpace⟩

/-- TBE-OP-11072. Arc-connected with a countable dispersion set and size above $2^𝔠$. -/
theorem op11072 : Curated100Frontier11072 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, too_big⟩

/-- TBE-OP-11089. Arc-connected with a countable dispersion set and weight above $𝔠$. -/
theorem op11089 : Curated100Frontier11089 :=
  ⟨Big, inferInstance, inferInstance, inferInstance,
    fun _ ↦ too_big CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

end

end TopologyByExample.OpenProblems.Solutions.FoldedLines
