/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Data.Finsupp.Basic
import Mathlib.Topology.Ultrafilter
import Mathlib.Data.Fintype.Pigeonhole

/-!
# Null sequences and finite linear forms on a Boolean cube

A family of null sequences is suitable if on each row infinitely many finite linear
forms vanish on every term of any given finite selection of the sequences. A new
null sequence has a subsequence preserving suitability. For countable suitable
families we construct a character respecting convergence, with arbitrarily late
nonzero values on the coordinate vectors of every row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RowForms

/-- The field with two elements. -/
abbrev F := ZMod 2
/-- The Cantor group with its coordinates grouped into rows. -/
abbrev K := ℕ × ℕ → F
/-- Coefficients of a finitely supported linear form on a single row. -/
abbrev W := ℕ →₀ F

/-- A single coordinate vector. -/
def unit (r k : ℕ) : K := Pi.single (r, k) 1

/-- Apply a finite linear form to row `r`. -/
def ev (r : ℕ) (a : W) : K →+ F where
  toFun x := a.sum fun k v ↦ v * x (r, k)
  map_zero' := by simp
  map_add' x y := by simp [Finsupp.sum, mul_add, Finset.sum_add_distrib]

private theorem ev_add (r : ℕ) (a b : W) (x : K) :
    ev r (a + b) x = ev r a x + ev r b x := by
  change (a + b).sum (fun k v ↦ v * x (r, k)) = _
  exact Finsupp.sum_add_index' (fun _ ↦ by simp) fun _ _ _ ↦ by simp [add_mul]

private theorem ev_sub (r : ℕ) (a b : W) (x : K) :
    ev r (a - b) x = ev r a x - ev r b x := by
  rw [eq_sub_iff_add_eq, ← ev_add, sub_add_cancel]

private theorem ev_continuous (r : ℕ) (a : W) : Continuous (ev r a) := by
  change Continuous fun x : K ↦ ∑ k ∈ a.support, a k * x (r, k)
  exact continuous_finsetSum _ fun k _ ↦
    (continuous_of_discreteTopology (f := fun u ↦ a k * u)).comp (continuous_apply _)

private theorem ev_unit (r k : ℕ) (a : W) : ev r a (unit r k) = a k := by
  change (∑ i ∈ a.support, a i * unit r k (r, i)) = a k
  by_cases ha : a k = 0 <;> simp [unit, Pi.single_apply, Finsupp.mem_support_iff, ha]

private theorem ev_off {r s : ℕ} (h : s ≠ r) (k : ℕ) (a : W) : ev s a (unit r k) = 0 := by
  change (∑ i ∈ a.support, a i * unit r k (s, i)) = 0
  simp [unit, h]

/-- The forms on a fixed row annihilating a family of sequences. -/
def pool (r : ℕ) (U : Set (ℕ → K)) : Set W :=
  {a | ∀ z ∈ U, ∀ k, ev r a (z k) = 0}

/-- Every finite part of the family has infinitely many annihilators on each row. -/
def Good (U : Set (ℕ → K)) : Prop :=
  ∀ r V, V ⊆ U → V.Finite → (pool r V).Infinite

theorem good_empty : Good ∅ := by
  intro r V hv _
  rw [subset_empty_iff.mp hv, show pool r ∅ = univ by simp [pool]]
  have : Infinite W := by
    refine Infinite.of_injective (fun n : ℕ ↦ Finsupp.single n (1 : F)) ?_
    intro i j h
    by_contra hne
    have he := DFunLike.congr_fun h i
    simp only [Finsupp.single_eq_same, Finsupp.single_eq_of_ne hne] at he
    exact (show (1 : F) ≠ 0 by decide) he
  exact infinite_univ

private theorem fresh {r : ℕ} {U : Set (ℕ → K)} (h : (pool r U).Infinite)
    {A : Set K} (ha : A.Finite) {B : Set W} (hb : B.Finite) :
    ∃ a ∈ pool r U, a ∉ B ∧ ∀ x ∈ A, ev r a x = 0 := by
  have : Infinite (pool r U) := h.to_subtype
  have : Finite A := ha.to_subtype
  let f (a : pool r U) (x : A) := ev r a.val x.val
  obtain ⟨v, hv⟩ := Finite.exists_infinite_fiber f
  let T := f ⁻¹' {v}
  have : Infinite T := hv
  let b : T := Classical.arbitrary _
  let g (c : T) := c.val.val - b.val.val
  have hg : Function.Injective g := fun _ _ he ↦ Subtype.ext (Subtype.ext (sub_left_injective he))
  obtain ⟨_, ⟨c, rfl⟩, hn⟩ := ((infinite_range_of_injective hg).sdiff hb).nonempty
  refine ⟨g c, fun z hz k ↦ ?_, hn, fun x hx ↦ ?_⟩
  · rw [show g c = _ from rfl, ev_sub, c.val.property z hz, b.val.property z hz, sub_zero]
  unfold g
  rw [ev_sub, sub_eq_zero]
  exact congrFun ((show f c.val = v from c.property).trans
    (show f b.val = v from b.property).symm) ⟨x, hx⟩

/-- Choose objects in well-founded order, using only the previously chosen objects. -/
theorem select {I E : Type} [Preorder I] [WellFoundedLT I]
    (R : ∀ i : I, (Iio i → E) → E → Prop)
    (h : ∀ i s, ∃ e, R i s e) :
    ∃ f : I → E, ∀ i, R i (fun j ↦ f j.val) (f i) := by
  classical
  choose g hg using h
  let f : I → E := wellFounded_lt.fix fun i rec ↦ g i fun j ↦ rec j.val j.property
  refine ⟨f, fun i ↦ ?_⟩
  have he : f i = g i (fun j ↦ f j.val) := wellFounded_lt.fix_eq _ i
  rw [he]
  exact hg _ _

private theorem thin_aux {U : Set (ℕ → K)} (hU : Good U)
    (r : ℕ → ℕ) (V : ℕ → Set (ℕ → K)) (hv : ∀ n, V n ⊆ U) (hf : ∀ n, (V n).Finite)
    {z : ℕ → K} (hz : Tendsto z atTop (𝓝 0)) :
    ∃ (t : ℕ → ℕ) (w : ℕ → W), Tendsto t atTop atTop ∧ Function.Injective w ∧
      (∀ n, w n ∈ pool (r n) (V n)) ∧ ∀ n m, ev (r n) (w n) (z (t m)) = 0 := by
  let R (n : ℕ) (s : Iio n → ℕ × W) (p : ℕ × W) : Prop :=
    n ≤ p.1 ∧ p.2 ∈ pool (r n) (V n) ∧ ev (r n) p.2 (z p.1) = 0 ∧
      ∀ i, p.2 ≠ (s i).2 ∧ ev (r n) p.2 (z (s i).1) = 0 ∧ ev (r i) (s i).2 (z p.1) = 0
  have step (n : ℕ) (s : Iio n → ℕ × W) : ∃ p, R n s p := by
    obtain ⟨a, ha, hb, hc⟩ := fresh (hU (r n) _ (hv n) (hf n))
      (finite_range fun i ↦ z (s i).1) (finite_range fun i ↦ (s i).2)
    have he (r : ℕ) (b : W) : ∀ᶠ k in atTop, ev r b (z k) = 0 := by
      have h := ((ev_continuous r b).tendsto _).comp hz
      rw [map_zero] at h
      exact h.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    obtain ⟨k, hk, he', hs⟩ := ((eventually_ge_atTop n).and ((he (r n) a).and
      (eventually_all.mpr fun i : Iio n ↦ he (r i) (s i).2))).exists
    exact ⟨(k, a), hk, ha, he', fun i ↦ ⟨fun h ↦ hb ⟨i, h.symm⟩, hc _ (mem_range_self i), hs i⟩⟩
  obtain ⟨f, h⟩ := select R step
  refine ⟨fun n ↦ (f n).1, fun n ↦ (f n).2, tendsto_atTop_mono (fun n ↦ (h n).1)
    tendsto_id, ?_, fun n ↦ (h n).2.1, ?_⟩
  · intro i j he
    rcases lt_trichotomy i j with hl | heq | hg
    · exact False.elim (((h j).2.2.2 ⟨i, hl⟩).1 he.symm)
    · exact heq
    exact False.elim (((h i).2.2.2 ⟨j, hg⟩).1 he)
  intro i j
  rcases lt_trichotomy i j with hl | rfl | hg
  · exact ((h j).2.2.2 ⟨i, hl⟩).2.2
  · exact (h i).2.2.1
  exact ((h i).2.2.2 ⟨j, hg⟩).2.1

/-- Thin a null sequence to retain infinitely many forms on each finite selection. -/
theorem thin {U : Set (ℕ → K)} (hu : U.Countable) (hU : Good U)
    {z : ℕ → K} (hz : Tendsto z atTop (𝓝 0)) :
    ∃ t : ℕ → ℕ, Tendsto t atTop atTop ∧ Good (insert (z ∘ t) U) := by
  classical
  have : Countable U := hu.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat ((ℕ × Finset U) × ℕ)
  let V (n : ℕ) := Subtype.val '' ((e n).1.2 : Set U)
  obtain ⟨t, w, ht, hw, hv, hz'⟩ := thin_aux hU (fun n ↦ (e n).1.1) V
    (fun _ ↦ image_subset_iff.mpr fun x _ ↦ x.property)
    (fun _ ↦ Finite.image _ (Finset.finite_toSet _)) hz
  refine ⟨t, ht, fun r B hb hf ↦ ?_⟩
  let A := (hf.preimage (Subtype.val_injective (p := (· ∈ U))).injOn).toFinset
  choose i hi using fun k : ℕ ↦ he ((r, A), k)
  have hinj : Function.Injective i := fun m n h ↦ congrArg Prod.snd
    ((hi m).symm.trans ((congrArg e h).trans (hi n)))
  refine (infinite_range_of_injective (hw.comp hinj)).mono ?_
  rintro _ ⟨k, rfl⟩
  intro u hu n
  have hr : (e (i k)).1.1 = r := by rw [hi]
  rw [← hr]
  rcases hb hu with heq | hmem
  · rw [show u = z ∘ t from heq]
    exact hz' _ _
  refine hv (i k) u ?_ n
  refine ⟨⟨u, hmem⟩, ?_, rfl⟩
  simp [hi, A, hu]

/-- A character killing tails of the selected sequences, whose values on each row of
coordinate vectors are eventually zero and include a nonzero term after a given cutoff. -/
theorem character {U : Set (ℕ → K)} (hu : U.Countable) (hU : Good U)
    (hz : ∀ z ∈ U, Tendsto z atTop (𝓝 0)) (f : ℕ → ℕ) :
    ∃ χ : K →+ F, (∀ z ∈ U, ∀ᶠ k in atTop, χ (z k) = 0) ∧
      ∀ r, (∀ᶠ k in atTop, χ (unit r k) = 0) ∧ ∃ k ≥ f r, χ (unit r k) ≠ 0 ∧
        ∀ j < f r, χ (unit r j) = 0 := by
  classical
  obtain ⟨j, hj⟩ := hu.exists_injective_nat
  let V (r : ℕ) := Subtype.val '' (j ⁻¹' Iic r)
  have hf (r : ℕ) : (V r).Finite :=
    ((finite_Iic r).preimage hj.injOn).image _
  choose w hw hn he using fun r ↦ fresh
    (hU r (V r) (image_subset_iff.mpr fun x _ ↦ x.property) (hf r))
    ((finite_Iio (f r)).image (unit r)) (finite_singleton (0 : W))
  let p (n : ℕ) : K →+ F :=
    ⟨⟨fun x ↦ ∑ r ∈ Finset.range n, ev r (w r) x, by simp⟩,
      fun x y ↦ by simp [Finset.sum_add_distrib]⟩
  have hp (n : ℕ) (x : K) : p n x = ∑ r ∈ Finset.range n, ev r (w r) x := rfl
  obtain ⟨g, _, h⟩ := isCompact_univ.isCountablyCompact.seq_clusterPt
    (fun n : ℕ ↦ ⇑(p n)) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨l, hl, hg⟩ := mapClusterPt_iff_ultrafilter.mp h
  have ht (x : K) : Tendsto (fun n ↦ p n x) l (𝓝 (g x)) := tendsto_pi_nhds.mp hg x
  have eq (x : K) (v : F) (h : ∀ᶠ n in atTop, p n x = v) : g x = v :=
    tendsto_nhds_unique (ht x)
      (tendsto_const_nhds.congr' ((h.filter_mono hl).mono fun _ he ↦ he.symm))
  let χ : K →+ F := ⟨⟨g, eq 0 0 (Eventually.of_forall fun n ↦ map_zero (p n))⟩,
    fun x y ↦ tendsto_nhds_unique (ht _) (((ht x).add (ht y)).congr'
      (Eventually.of_forall fun n ↦ (map_add (p n) x y).symm))⟩
  have hχ (r k : ℕ) : χ (unit r k) = w r k := by
    refine eq _ _ ?_
    filter_upwards [eventually_gt_atTop r] with n hn
    rw [hp]
    rw [Finset.sum_eq_single_of_mem r (Finset.mem_range.mpr hn) (fun s _ hs ↦ ev_off hs k _)]
    exact ev_unit r k _
  refine ⟨χ, fun z hzu ↦ ?_, fun r ↦ ?_⟩
  · let m := j ⟨z, hzu⟩
    have h0 (r : ℕ) : ∀ᶠ k in atTop, ev r (w r) (z k) = 0 := by
      have h := ((ev_continuous r (w r)).tendsto _).comp (hz z hzu)
      rw [map_zero] at h
      exact h.eventually ((isOpen_discrete ({0} : Set F)).mem_nhds rfl)
    filter_upwards [(eventually_all_finite (finite_Iio m)).mpr fun r _ ↦ h0 r] with k hk
    refine eq _ _ (Eventually.of_forall fun n ↦ ?_)
    rw [hp]
    refine Finset.sum_eq_zero fun r _ ↦ ?_
    rcases lt_or_ge r m with hr | hr
    · exact hk r hr
    exact hw r z ⟨⟨z, hzu⟩, hr, rfl⟩ k
  · simp_rw [hχ]
    obtain ⟨m, hm⟩ := (w r).support.finite_toSet.bddAbove
    refine ⟨(eventually_gt_atTop m).mono fun k hk ↦ Finsupp.notMem_support_iff.mp
      fun ha ↦ hk.not_ge (hm ha), ?_⟩
    obtain ⟨k, hk⟩ := Function.ne_iff.mp
      (show ⇑(w r) ≠ (fun _ ↦ (0 : F)) from fun h ↦ hn r (DFunLike.ext' h))
    exact ⟨k, le_of_not_gt fun h ↦ hk ((ev_unit r k _).symm.trans (he r _ ⟨k, h, rfl⟩)), hk,
      fun i hi ↦ (ev_unit r i _).symm.trans (he r _ ⟨i, hi, rfl⟩)⟩

end TopologyByExample.OpenProblems.Resolved.RowForms
