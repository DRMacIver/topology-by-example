/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Theorems.CpInterpolation
import Mathlib.Tactic

/-!
# Dense Fréchet subspaces of pointwise convergence on pseudocompact spaces

On a crowded set, demanding that a continuous function exceed a fixed
function by more than one somewhere is open and dense. Impose finitely
many such demands in each row of an array and use the Fréchet property
twice. For each initial segment of a diagonal sequence there is a point where
all terms exceed their pointwise limit by one. On a pseudocompact space
this is impossible: the distance from these conditions failing would be a
positive continuous function with infimum zero, whose reciprocal is unbounded.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ProfileDenseFrechet

variable {X : Type} [TopologicalSpace X] {D : Set (CpSpace X)}

local instance : T2Space (CpSpace X) := by unfold CpSpace; infer_instance

private def peak (f g : D) : Set X := {x | f.val.val x + 1 < g.val.val x}

private theorem open_peak (f g : D) : IsOpen (peak f g) :=
  isOpen_lt (f.val.property.add continuous_const) g.val.property

private theorem outside [T1Space X] {S : Set X} (hs : Preperfect S) (hn : S.Nonempty)
    (F : Finset X) : ∃ x ∈ S, x ∉ F := by
  obtain ⟨x, hx⟩ := hn
  have ht := (F.finite_toSet.sdiff (t := {x})).isClosed.isOpen_compl
  obtain ⟨y, ⟨hy, hym⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hx) _
    (ht.mem_nhds (show x ∈ ((F : Set X) \ {x})ᶜ from fun h ↦ h.2 rfl))
  exact ⟨y, hym, fun h ↦ hy ⟨h, hne⟩⟩

variable [T35Space X]

/-- The condition of having a peak somewhere in a nonempty crowded set
is open dense even after restricting to the dense subspace. -/
private theorem frequent (hd : Dense D) (f : D) {S : Set X} (hs : Preperfect S)
    (hn : S.Nonempty) :
    IsOpen {g : D | (S ∩ peak f g).Nonempty} ∧ Dense {g : D | (S ∩ peak f g).Nonempty} := by
  classical
  have ev (x : X) : Continuous fun g : CpSpace X ↦ g.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  let A := {g : CpSpace X | ∃ x ∈ S, f.val.val x + 1 < g.val x}
  have ho : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    rintro g ⟨x, hx, hg⟩
    exact mem_of_superset ((isOpen_lt continuous_const (ev x)).mem_nhds hg)
      fun h hh ↦ ⟨x, hx, hh⟩
  have ha : Dense A := by
    intro g
    refine mem_closure_iff.mpr fun O hO hg ↦ ?_
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hO
    obtain ⟨s, B, hb, huv⟩ := isOpen_pi_iff.mp hu g.val hg
    obtain ⟨x, hx, hnx⟩ := outside hs hn s
    let v (y : X) := if y = x then f.val.val y + 2 else g.val y
    obtain ⟨u, he⟩ := PointwiseFunctionSpace.exists_interpolant (s.finite_toSet.insert x) v
    refine ⟨⟨u.toFun, u.toContinuousMap.continuous⟩, huv fun y hy ↦ ?_, x, hx, ?_⟩
    · have hne : y ≠ x := fun e ↦ hnx (e ▸ hy)
      change u.toFun y ∈ B y
      rw [he _ (.inr hy), show v y = g.val y by simp [v, hne]]
      exact (hb y hy).2
    change f.val.val x + 1 < u.toFun x
    rw [he x (mem_insert x _)]
    simp [v]
  refine ⟨ho.preimage continuous_subtypeVal, fun g ↦ ?_⟩
  rw [closure_subtype]
  apply closure_mono (s := D ∩ A) _ ((hd.inter_of_isOpen_right ha ho) g.val)
  exact fun x hx ↦ ⟨⟨x, hx.1⟩, hx.2, rfl⟩

private def region (S : Set X) (f : D) (t : Finset D) :=
  (⋂ g ∈ t, peak f g) ∩ S

private theorem extend_region (hd : Dense D) (f : D) {S : Set X} (hs : Preperfect S)
    (t : Finset D) : IsOpen {g : D | (region S f t).Nonempty →
        (region S f t ∩ peak f g).Nonempty} ∧
      Dense {g : D | (region S f t).Nonempty → (region S f t ∩ peak f g).Nonempty} := by
  by_cases hn : (region S f t).Nonempty
  · have hr : Preperfect (region S f t) :=
      hs.open_inter (isOpen_biInter_finset fun _ _ ↦ open_peak _ _)
    simpa only [hn, true_implies] using frequent hd f hr hn
  simp [hn]

private theorem choices (hd : Dense D) (f : D) {S : Set X} (hs : Preperfect S)
    (F : Finset (Finset D)) :
    Dense {g : D | ∀ t ∈ F, (region S f t).Nonempty →
      (region S f t ∩ peak f g).Nonempty} := by
  classical
  induction F using Finset.induction_on with
  | empty => simp
  | @insert t F _ ih =>
    obtain ⟨ho, ha⟩ := extend_region hd f hs t
    simpa only [Finset.forall_mem_insert, ofPred_and] using ha.inter_of_isOpen_left ih ho

variable [FrechetUrysohnSpace D]

private theorem rows (hd : Dense D) (f : D) {S : Set X} (hs : Preperfect S) (hn : S.Nonempty)
    (h : ℕ → D) :
    ∃ g : ℕ → ℕ → D, (∀ n, Tendsto (g n) atTop (𝓝 (h n))) ∧
      (∀ n m, g n m ≠ f) ∧
      ∀ n m (t : Finset D), (∀ u ∈ t, ∃ i < n, ∃ j < n, g i j = u) →
        (region S f t).Nonempty → (region S f t ∩ peak f (g n m)).Nonempty := by
  classical
  let prior (n : ℕ) (u : ∀ i, i < n → ℕ → D) :=
    Finset.univ.image fun k : Fin n × Fin n ↦ u k.1 k.1.isLt k.2
  have step (n : ℕ) (u : ∀ i, i < n → ℕ → D) :
      ∃ v : ℕ → D, (∀ m, ∀ t ∈ (prior n u).powerset, (region S f t).Nonempty →
        (region S f t ∩ peak f (v m)).Nonempty) ∧ Tendsto v atTop (𝓝 (h n)) :=
    mem_closure_iff_seq_limit.mp (choices hd f hs _ (h n))
  choose next hg ht using step
  let g (n : ℕ) := Nat.strongRecOn (motive := fun _ ↦ ℕ → D) n next
  have he (n : ℕ) : g n = next n (fun i _ ↦ g i) := Nat.strongRecOn_eq next n
  have hh (n m : ℕ) (t : Finset D) (hprev : ∀ u ∈ t, ∃ i < n, ∃ j < n, g i j = u) :
      (region S f t).Nonempty → (region S f t ∩ peak f (g n m)).Nonempty := by
    rw [he n]
    refine hg _ _ _ _ (Finset.mem_powerset.mpr fun u hu ↦ ?_)
    obtain ⟨i, hi, j, hj, rfl⟩ := hprev u hu
    exact Finset.mem_image.mpr ⟨(⟨i, hi⟩, ⟨j, hj⟩), Finset.mem_univ _, rfl⟩
  refine ⟨g, fun n ↦ (he n).symm ▸ ht n (fun i _ ↦ g i), fun n m hh' ↦ ?_, hh⟩
  obtain ⟨x, _, hx⟩ := hh n m ∅ (by simp) (by simpa [region] using hn)
  rw [hh'] at hx
  exact (lt_add_one (f.val.val x)).not_ge (show f.val.val x + 1 < f.val.val x from hx).le

omit [T35Space X] [FrechetUrysohnSpace D] in
private theorem thin (i j : ℕ → ℕ) (hi : Tendsto i atTop atTop) :
    ∃ φ : ℕ → ℕ, Tendsto φ atTop atTop ∧ ∀ n m, m < n →
      i (φ m) < i (φ n) ∧ j (φ m) < i (φ n) := by
  have step (n : ℕ) (u : ∀ k, k < n → ℕ) :
      ∃ k : ℕ, n ≤ k ∧ ∀ m : Fin n, i (u m m.isLt) < i k ∧ j (u m m.isLt) < i k := by
    have ht : ∀ᶠ k in atTop, ∀ m : Fin n,
        i (u m m.isLt) < i k ∧ j (u m m.isLt) < i k :=
      eventually_all.mpr fun _ ↦
        (hi.eventually (eventually_gt_atTop _)).and (hi.eventually (eventually_gt_atTop _))
    exact ((eventually_ge_atTop n).and ht).exists
  choose next hn hm using step
  let φ (n : ℕ) := Nat.strongRecOn (motive := fun _ ↦ ℕ) n next
  have he (n : ℕ) : φ n = next n (fun i _ ↦ φ i) := Nat.strongRecOn_eq next n
  refine ⟨φ, tendsto_atTop_mono (fun n ↦ ?_) tendsto_id, fun n m h ↦ ?_⟩
  · rw [he n]
    exact hn _ _
  rw [he n]
  exact hm n (fun i _ ↦ φ i) ⟨m, h⟩

private theorem diagonal (hd : Dense D) (f : D) {S : Set X} (hs : Preperfect S)
    (hn : S.Nonempty) :
    ∃ v : ℕ → D, Tendsto v atTop (𝓝 f) ∧ ∀ n : ℕ, ∃ x, ∀ k < n, x ∈ peak f (v k) := by
  classical
  obtain ⟨h, hh, hl⟩ := mem_closure_iff_seq_limit.mp ((frequent hd f hs hn).2 f)
  obtain ⟨g, ht, hne, hg⟩ := rows hd f hs hn h
  let A := {x : D | ∃ i j, g i j = x}
  have hA : f ∈ closure A := by
    refine isClosed_closure.mem_of_tendsto hl (Eventually.of_forall fun n ↦ ?_)
    exact mem_closure_of_tendsto (ht n) (Eventually.of_forall fun m ↦ ⟨n, m, rfl⟩)
  obtain ⟨u, hu, hul⟩ := mem_closure_iff_seq_limit.mp hA
  choose i j hij using hu
  have hrow (n : ℕ) : ∀ᶠ k in atTop, i k ≠ n := by
    have hf : f ∉ insert (h n) (range (g n)) := by
      rintro (he | ⟨m, he⟩)
      · obtain ⟨x, _, hx⟩ := hh n
        rw [← he] at hx
        exact (lt_add_one (f.val.val x)).not_ge (show f.val.val x + 1 < f.val.val x from hx).le
      exact hne _ _ he
    have ho := (ht n).isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hf
    filter_upwards [hul.eventually ho] with k hk he
    exact hk (.inr ⟨j k, he ▸ hij k⟩)
  have hi : Tendsto i atTop atTop := by
    refine tendsto_atTop.mpr fun N ↦ ?_
    filter_upwards [(eventually_all_finset (Finset.range N)).mpr fun n _ ↦ hrow n] with m hm
    exact le_of_not_gt fun hh ↦ hm _ (Finset.mem_range.mpr hh) rfl
  obtain ⟨φ, hφ, hm⟩ := thin i j hi
  let v := u ∘ φ
  let t (n : ℕ) := (Finset.range n).image v
  have hreg (n : ℕ) : (region S f (t n)).Nonempty := by
    induction n with
    | zero => simpa [t, region] using hn
    | succ n ih =>
      have hprev : ∀ w ∈ t n, ∃ a < i (φ n), ∃ b < i (φ n), g a b = w := by
        intro w hw
        obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp hw
        obtain ⟨ha, hb⟩ := hm n k (Finset.mem_range.mp hk)
        exact ⟨_, ha, _, hb, hij _⟩
      obtain ⟨x, ⟨hx, hxS⟩, hy⟩ := hg _ (j (φ n)) _ hprev ih
      rw [hij] at hy
      refine ⟨x, mem_iInter₂.mpr ?_, hxS⟩
      intro w hw
      unfold t at hw
      rw [Finset.range_add_one, Finset.image_insert] at hw
      rcases Finset.mem_insert.mp hw with rfl | hw
      · exact hy
      exact mem_iInter₂.mp hx _ hw
  refine ⟨v, hul.comp hφ, fun n ↦ ?_⟩
  obtain ⟨x, hx, _⟩ := hreg n
  exact ⟨x, fun k hk ↦ mem_iInter₂.mp hx _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hk))⟩

omit [FrechetUrysohnSpace D] [T35Space X] in
private theorem contradiction [PseudocompactSpace X] (f : D) (v : ℕ → D)
    (hv : Tendsto v atTop (𝓝 f)) (hp : ∀ n : ℕ, ∃ x, ∀ k < n, x ∈ peak f (v k)) : False := by
  choose x hx using hp
  let G : X → ℕ → ℝ := fun y k ↦ max 0 (f.val.val y + 1 - (v k).val.val y)
  have hg : Continuous G := continuous_pi fun k ↦ continuous_const.max
    ((f.val.property.add continuous_const).sub (v k).val.property)
  have ht : Tendsto (G ∘ x) atTop (𝓝 0) := by
    apply tendsto_pi_nhds.mpr
    intro k
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    have he : f.val.val (x n) + 1 < (v k).val.val (x n) := hx n k hn
    exact (max_eq_left (sub_nonpos.mpr he.le)).symm
  have hn (y : X) : G y ≠ 0 := by
    intro he
    have hc : Continuous fun g : D ↦ g.val.val y :=
      (continuous_apply y).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    obtain ⟨k, hk⟩ := ((hc.continuousAt.tendsto.comp hv).eventually_lt_const
      (lt_add_one (f.val.val y))).exists
    have hh : 0 < G y k :=
      lt_of_lt_of_le (sub_pos.mpr hk) (le_max_right _ _)
    rw [he] at hh
    exact lt_irrefl _ hh
  let := metrizableSpaceMetric (ℕ → ℝ)
  have hne (y : X) : dist (G y) 0 ≠ 0 := dist_ne_zero.mpr (hn y)
  let H : C(X, ℝ) := ⟨fun y ↦ (dist (G y) 0)⁻¹, (hg.dist continuous_const).inv₀ hne⟩
  obtain ⟨b, hb⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range H).1
  have ha : Tendsto (fun n ↦ dist (G (x n)) 0) atTop (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨by simpa using ht.dist (tendsto_const_nhds (x := 0)),
      Eventually.of_forall fun n ↦ dist_pos.mpr (hn _)⟩
  obtain ⟨n, h⟩ := ((tendsto_inv_nhdsGT_zero.comp ha).eventually (eventually_gt_atTop b)).exists
  exact h.not_ge (hb (mem_range_self (x n)))

/-- A dense Fréchet subspace of Cₚ on a pseudocompact domain forces scatteredness. -/
public theorem op3178 : QagtPartQ3.TkachukPseudocompactCpDenseFrechetImpliesScattered := by
  rintro X _ _ _ ⟨D, hd, hD⟩
  have : Nonempty (CpSpace X) := ⟨⟨fun _ ↦ 0, continuous_const⟩⟩
  obtain ⟨f, hf⟩ := hd.nonempty
  refine ⟨fun S hs ↦ ?_⟩
  by_contra hn
  obtain ⟨v, hv, hp⟩ := diagonal hd ⟨f, hf⟩ hs (ne_empty_iff_nonempty.mp hn)
  exact contradiction _ v hv hp

/-- The countably compact case of the preceding result. -/
public theorem op1436 : QagtPartQ3.TkachukCountablyCompactCpDenseFrechetImpliesScattered := by
  intro X t h hX
  refine op3178 X h ⟨fun f ↦ ?_⟩
  have hc := (hX.isCountablyCompact_univ.image f.continuous).isCompact
  rw [image_univ] at hc
  exact ⟨hc.bddAbove, hc.bddBelow⟩

assert_standard_axioms op3178
assert_standard_axioms op1436

end TopologyByExample.OpenProblems.Resolved.ProfileDenseFrechet
