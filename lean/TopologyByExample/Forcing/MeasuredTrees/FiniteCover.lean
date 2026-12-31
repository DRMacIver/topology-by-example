/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Arithmetic.Submodel
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.MeasuredTrees.Bounded
public import TopologyByExample.Forcing.MeasuredTrees.Cover
public import TopologyByExample.Forcing.MeasuredTrees.Partition
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Deciding a member of a dense family by a finite prefix

Take finite unions of supports, each covering enough uniform mass to witness
one of the possible rational lower bounds. They exhaust the uniform measure, since
otherwise a positive residual mass admits an extension of every finite union
by the same positive amount. Refine to a partition at one level, with
arbitrarily small loss.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.TrivialMiller Filter Topology
open SplittingTrees (str num str_num primrec_str)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N E : ZFSet.{u}}
  {M : CTM.{u}} {hV : M.carrier ⊆ V}

theorem ar_two (h : ArithModel V θ N) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : BDef N fun ρ ↦ R (ρ 0) (ρ 1)) :
    Ar (reals N) fun p : ℕ × ℕ ↦ R (zfNat p.1) (zfNat p.2) :=
  (ar_of_bdef h (R := fun a b _ _ _ ↦ R a b) hR).comp h.arithClosed
    (f := fun p : ℕ × ℕ ↦ (p.1, p.2, 0, 0, 0)) (by have hA := h.arithClosed; arith hA)

private def unionTree (X : ZFSet.{u}) : Set Str := {s | ∃ r ∈ X, s ∈ tree r}

private theorem covering (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (he : E ∈ N) (hs : E ⊆ (measured hV).P) :
    ∃ T : ℕ → Set Str, (Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ T p.1) ∧ Monotone T ∧
      (∀ i, ∃ X ∈ finSubsetsIn V E, X ⊆ N ∧ T i = unionTree X) ∧
      ∀ X ∈ finSubsetsIn V E, ∀ m ∈ masses (reals N), m ≤ uniform → supp m ⊆ unionTree X →
        ∀ q : ℕ × ℕ, rat q < m [] → ∃ i, rat q ≤ restrict uniform (T i) [] := by
  have hm := h.model
  have hne := h.nonempty
  have ho := h.omega
  have h0 := h.nat 0
  have hA := h.arithClosed
  have hev := hm.trans he
  have hF := TreePoset.model_finSubsets_mem hm he
  let F := finSubsetsIn V E
  let P := (measured hV).P
  obtain ⟨C, hC, hc⟩ := bounded_fits h
  obtain ⟨R, hR, hr⟩ := bounded_visible h
  let B := ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ X ∈ F, z = ZFSet.pair j X ∧
    ∃ a ∈ P, (∃ z ∈ ZFSet.omega, z = zfNat 0 ∧ C a z j) ∧
       ∀ s ∈ ZFSet.omega, R a s → ∃ r ∈ X, R r s)
    (ZFSet.prod ZFSet.omega F)
  have hB : B ∈ N := sep_mem_model hm (hm.prod_mem ho hF) (by bdef hne [hC _ _ _, hR _ _])
  obtain ⟨f, hf, hb, hsel, hu⟩ := exists_uniformization hm ho hF hB
  let T (i : ℕ) : Set Str := {s | ∃ j ∈ zfNat.{u} i, ∃ X ∈ F,
    ZFSet.pair j X ∈ f ∧ ∃ r ∈ X, s ∈ tree r}
  have hrc {X r} (hx : X ∈ F) (hr : r ∈ X) :=
    ((mem_measured hV).mp (hs (subset_of_mem_finSubsetsIn hev hx hr))).2
  have har := ar_two h (R := fun i s ↦ ∃ j ∈ i, ∃ X ∈ F,
    ZFSet.pair j X ∈ f ∧ ∃ r ∈ X, R r s) (by bdef hne [hR _ _])
  obtain ⟨Z, hZ, e⟩ : ∃ Z, Ar (reals N) Z ∧ ∀ i j : ℕ, Z (i, j) ↔ str j ∈ T i := by
    refine ⟨_, har, fun i j ↦ ?_⟩
    unfold T
    simp only [Set.mem_ofPred_eq]
    exact exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun X ↦ and_congr_right
      fun hx ↦ and_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun h' ↦
        hr r (hrc hx h') j
  refine ⟨T, Ar.of_iff (R := fun p : ℕ × Str ↦ ∃ j, str j = p.2 ∧ Z (p.1, j))
    (by arith hA [primrec_str, hZ]) (fun p ↦ ⟨fun ⟨j, he, h⟩ ↦ he ▸ (e _ _).mp h,
      fun h ↦ ⟨_, str_num _, (e _ _).mpr (by rwa [str_num])⟩⟩),
    fun _ _ hij _ ⟨j, hj, h⟩ ↦ ⟨j, zfNat_subset_iff.mpr hij hj, h⟩, fun i ↦ ?_,
    fun X hX m hM hmu hmt q hq ↦ ?_⟩
  · induction i with
    | zero =>
      exact ⟨∅, empty_mem_finSubsetsIn hev, ZFSet.empty_subset _, by simp [T, unionTree, zfNat]⟩
    | succ i ih =>
      obtain ⟨X, hx, hn, ht⟩ := ih
      have hi := h.nat i
      have h1 : ZFSet.sep (fun Y ↦ ZFSet.pair (zfNat i) Y ∈ f) F ∈ N :=
        sep_mem_model hm hF (by bdef hne)
      by_cases hh : ∃ Y, Y ∈ ZFSet.sep (fun Y ↦ ZFSet.pair (zfNat i) Y ∈ f) F
      · obtain ⟨Y, hy, h1⟩ := hm.pick h1 hh
        obtain ⟨hyF, hY⟩ := ZFSet.mem_sep.mp h1
        have hn' := hm.countable_subset hy (isCountableIn_of_finite (hm.trans hy)
          (finite_of_mem_finSubsetsIn hev hyF))
        refine ⟨X ∪ Y, union_mem_finSubsetsIn hev hx hyF, fun _ hz ↦
          (ZFSet.mem_union.mp hz).elim (fun hz ↦ hn hz) fun hz ↦ hn' hz, ?_⟩
        ext s
        have hts : s ∈ T i ↔ s ∈ unionTree X := ht ▸ Iff.rfl
        constructor
        · rintro ⟨j, hj, A, ha, hf, r, hr, hs⟩
          rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
          · obtain rfl := hu _ (zfNat_mem_omega i) _ ha _ hyF hf hY
            exact ⟨r, ZFSet.mem_union.mpr (.inr hr), hs⟩
          obtain ⟨r, h1, h2⟩ := hts.mp ⟨_, hj, _, ha, hf, r, hr, hs⟩
          exact ⟨r, ZFSet.mem_union.mpr (.inl h1), h2⟩
        · rintro ⟨r, hr, hs⟩
          rcases ZFSet.mem_union.mp hr with h | h
          · obtain ⟨j, hj, h1⟩ := hts.mpr ⟨_, h, hs⟩
            exact ⟨_, ZFSet.mem_insert_iff.mpr (.inr hj), h1⟩
          exact ⟨_, ZFSet.mem_insert_iff.mpr (.inl rfl), Y, hyF, hY, r, h, hs⟩
      refine ⟨X, hx, hn, Eq.trans ?_ ht⟩
      ext s
      constructor
      · rintro ⟨j, hj, A, ha, hf, hr⟩
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
        · exact (hh ⟨_, ZFSet.mem_sep.mpr ⟨ha, hf⟩⟩).elim
        exact ⟨_, hj, _, ha, hf, hr⟩
      exact fun ⟨_, hj, h⟩ ↦ ⟨_, ZFSet.mem_insert_iff.mpr (.inr hj), h⟩
  · let k := Nat.pair q.1 q.2
    have hmp := (rat_nonneg q).trans_lt hq
    have hmc := isCond_cond.{u} hM.1 hmp
    have hU : mass (∅ : ZFSet.{u}) = uniform := by
      have h0 : nums (∅ : ZFSet.{u}) = ∅ := by ext; simp [nums]
      rw [mass, h0, massOf_empty]
    have hB' : ZFSet.pair (zfNat k) X ∈ B := by
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hX⟩,
        _, zfNat_mem_omega k, _, hX, rfl, _, cond_mem_measured hV (masses_submodel h hM) hmp,
        ⟨_, zfNat_mem_omega 0, rfl, (hc _ _ hmc isCond_empty k).mpr ?_⟩, fun s hs ht ↦ ?_⟩
      · unfold Fits
        rw [mass_cond hM.1 hmp, hU]
        simpa [k, uniform] using And.intro hmu hq.le
      obtain ⟨s, rfl⟩ := mem_omega_iff.mp hs
      have h1 := (hr _ hmc s).mp ht
      rw [tree_cond hM.1 hmp] at h1
      obtain ⟨r, hrX, h2⟩ := hmt h1
      exact ⟨r, hrX, (hr _ (hrc hX hrX) s).mpr h2⟩
    obtain ⟨Y, hy, hyf⟩ := hsel _ (zfNat_mem_omega k) _ hX hB'
    obtain ⟨-, j, -, Z, -, e, a, ha, ⟨-, -, rfl, h1⟩, h2⟩ := ZFSet.mem_sep.mp (hb _ hyf)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    have hac := ((mem_measured hV).mp ha).2
    have h3 := (hc _ _ hac isCond_empty k).mp h1
    unfold Fits at h3
    rw [hU, show uniform [] = 1 by simp [uniform], mul_one, Nat.unpair_pair] at h3
    have hclosed : MeasuredTrees.Closed (T (k + 1)) := by
      rintro s ⟨j, hj, X, hx, h', r, hr, hs⟩ t ht
      exact ⟨_, hj, _, hx, h', _, hr, (hrc hx hr).isSplitting.down _ hs _ ht⟩
    refine ⟨k + 1, h3.2.trans (hac.nearlyFair.toIsMass.le_restrict uniform_nearlyFair.toIsMass
      hclosed h3.1 ?_ [])⟩
    intro t ht
    obtain ⟨r, hry, hs⟩ := h2 _ (zfNat_mem_omega (num t)) ((hr _ hac _).mpr (by
      rwa [str_num]))
    rw [hr _ (hrc hy hry), str_num] at hs
    exact ⟨_, zfNat_mem_iff.mpr k.lt_succ_self, _, hy, hyf, r, hry, hs⟩

/-- If each arithmetic positive residual mass admits a positive part supported in
some member of E, then on a closed set of arbitrarily large measure some
level of the tree determines a covering member of E. -/
theorem exists_partitioned_support (h : ArithModel V θ N) (hp : (measured hV).P ∈ N)
    (he : E ∈ N) (hs : E ⊆ (measured hV).P)
    (hd : ∀ m ∈ masses (reals N), 0 < m [] → ∃ r ∈ masses (reals N), 0 < r [] ∧ r ≤ m ∧
      ∃ a ∈ E, supp r ⊆ tree a)
    {c : ℝ} (h0 : 0 ≤ c) (h1 : c < 1) :
    ∃ p ∈ (measured hV).P, p ∈ N ∧ c < mass p [] ∧ mass p ≤ uniform ∧
      ∃ L, ∀ t ∈ tree p, t.length = L → ∃ a ∈ E, a ∈ N ∧ BelowAt p t a := by
  classical
  have hev := h.model.trans he
  have hA := h.arithClosed
  obtain ⟨T, ht, hmono, hu, hl⟩ := covering h hp he hs
  have hrc {X r} (hx : X ∈ finSubsetsIn V E) (hr : r ∈ X) :=
    ((mem_measured hV).mp (hs (subset_of_mem_finSubsetsIn hev hx hr))).2
  have hc (i) : MeasuredTrees.Closed (T i) := by
    obtain ⟨X, hx, -, h⟩ := hu i
    rw [h]
    rintro t ⟨r, hr, ht⟩ s hs
    exact ⟨r, hr, (hrc hx hr).isSplitting.down _ ht _ hs⟩
  obtain ⟨m, hm, hle, hlim⟩ := exists_residual hA ht hc hmono
  rcases (hm.1.nonneg []).eq_or_lt with hm0 | hm0
  · obtain ⟨i, hi⟩ := (hlim.eventually_const_lt (show c < 1 - m [] by simpa [← hm0])).exists
    obtain ⟨X, hx, hn, ht⟩ := hu i
    let Y := tree '' {a | a ∈ X}
    have hy : Y.Finite := (Set.finite_coe_iff.mp (finite_of_mem_finSubsetsIn hev hx)).image _
    have he : T i = ⋃₀ Y := by
      rw [ht]
      ext t
      exact ⟨fun ⟨a, ha, ht⟩ ↦ ⟨_, ⟨_, ha, rfl⟩, ht⟩, fun ⟨_, ⟨a, ha, e⟩, ht⟩ ↦
        ⟨a, ha, e.symm ▸ ht⟩⟩
    rw [he] at hi
    obtain ⟨C, hc, ha, ⟨L, hL⟩, hk⟩ := exists_partition hA uniform_nearlyFair.toIsMass hy
      (fun _ ⟨a, ha, e⟩ ↦ e ▸ ⟨(hrc hx ha).isSplitting.down,
        (mass_mem_submodel h (hn ha) (hrc hx ha)).2.pos hA⟩) hi
    have hC := restrict_mem hA (uniform_mem_masses hA) hc ha
    have hpos := h0.trans_lt hk
    refine ⟨_, cond_mem_measured hV (masses_submodel h hC) hpos, cond_mem_submodel h hC, ?_⟩
    rw [mass_cond hC.1 hpos, tree_cond hC.1 hpos]
    refine ⟨hk, fun _ ↦ restrict_le uniform_nearlyFair.toIsMass, L, fun t ht e ↦ ?_⟩
    obtain ⟨_, ⟨a, ha, e⟩, h'⟩ := hL t (mem_of_restrict uniform_nearlyFair.toIsMass ht) e.ge
    refine ⟨a, subset_of_mem_finSubsetsIn hev hx ha, hn ha, ?_⟩
    rw [BelowAt, tree_cond hC.1 hpos, e]
    exact fun _ hu hi ↦ h' _ (mem_of_restrict uniform_nearlyFair.toIsMass hi) hu
  obtain ⟨r, hr, hr0, hrm, a, ha, hra⟩ := hd m hm hm0
  obtain ⟨i, hi⟩ := (hlim.eventually_const_lt (sub_lt_self _ hr0)).exists
  let b := restrict uniform (T i)
  have hb : b ∈ masses (reals N) := restrict_mem hA (uniform_mem_masses hA) (hc i)
    (ht.comp hA (f := fun s : Str ↦ (i, s)) (by arith hA))
  let d (s) := b s + r s
  have hdu : d ≤ uniform := fun s ↦ (add_le_add_right (hrm s) _).trans (hle i s)
  have hdm : IsMass d := by
    refine ⟨fun s ↦ add_nonneg (hb.1.nonneg s) (hr.1.nonneg s), fun s ↦ ?_⟩
    unfold d
    rw [add_add_add_comm, hb.1.add, hr.1.add]
  have hD : d ∈ masses (reals N) :=
    ⟨uniform_nearlyFair.of_le hdm zero_le_one (fun s ↦ by rw [one_mul]; exact hdu s),
      ArR.add hA hb.2 hr.2⟩
  have hlow : 1 - m [] < d [] := (sub_lt_iff_lt_add.mp hi)
  have hbd (j) : restrict uniform (T j) [] ≤ 1 - m [] := by
    refine le_sub_iff_add_le.mpr ?_
    simpa [uniform] using hle j []
  obtain ⟨q, hq, hq'⟩ := exists_rat ((restrict_nonneg uniform_nearlyFair.toIsMass).trans
    (hbd 0)) hlow
  obtain ⟨X, hx, -, htx⟩ := hu i
  obtain ⟨j, hj⟩ := hl _ (insert_mem_finSubsetsIn hev ha hx) d hD hdu (fun s h' ↦ by
    rcases lt_or_ge 0 (r s) with h1 | h1
    · exact ⟨_, ZFSet.mem_insert_iff.mpr (.inl rfl), hra h1⟩
    have h2 : 0 < b s := lt_of_lt_of_le h' (add_le_of_nonpos_right h1)
    have h3 := mem_of_restrict uniform_nearlyFair.toIsMass h2
    rw [htx] at h3
    obtain ⟨r, hx, hs⟩ := h3
    exact ⟨_, ZFSet.mem_insert_iff.mpr (.inr hx), hs⟩) q hq'
  exact (hq.not_ge (hj.trans (hbd j))).elim

end TopologyByExample.MeasuredTrees
