/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Axioms.Diamond
import TopologyByExample.OpenProblems.Resolved.Opit1SetTheoretic

/-!
# Infinitely many pairwise T₁-complementary Hausdorff topologies

Each topology reads one coordinate in the space of free ultrafilters on ℕ
and a family of binary coordinates, one per point. The binary coordinates
at a point isolate it in the join of any two topologies. We arrange that
taking limits in one topology, then taking limits of those points in the
other, makes any infinite set dense. Thus any two have exactly the cofinite
topology in common.

We use the cardinal estimates and distinct representatives proved by Lucas
Wiman for TBE-OP-2572.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ
open TopologyByExample.OpenProblems.Solutions.TbeOp2572
open TopologyByExample.OrdinalCombinatorics (exists_bound_of_countable)
open TopologyByExample.StoneCechRemainder (basicSet isTopologicalBasis_basic isClopen_basicSet)

namespace TopologyByExample.OpenProblems.Resolved.WatsonFamily

private abbrev Ω := OrdinalCombinatorics.OmegaOne
private abbrev Point := Ω × K
private abbrev Demand := ℕ × ℕ × (ℕ → Point) × Finset Point × Set ℕ
private abbrev Index := Point × ℕ × (ℕ → K)

private lemma card_point : #Point = #K := by
  have hΩ : #Ω = ℵ₁ := by
    simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index (n := 0)
  have hle : ℵ₁ ≤ #K := by rw [card_K]; exact aleph_one_le_continuum.trans (cantor _).le
  rw [mk_prod, lift_id, lift_id, hΩ, mul_comm, mul_eq_left aleph0_le_card_K hle
    (aleph_pos 1).ne']

private lemma card_seq : #(ℕ → K) = #K := by
  rw [mk_arrow, mk_nat, card_K, lift_id, lift_id, ← power_mul, continuum_mul_aleph0]

private lemma prod_le {A B : Type} (ha : #A ≤ #K) (hb : #B ≤ #K) :
    #(A × B) ≤ #K := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ha hb).trans_eq (mul_eq_self aleph0_le_card_K)

private lemma nat_le : #ℕ ≤ #K := mk_nat.le.trans aleph0_le_card_K

private lemma card_demand : #Demand ≤ #K := by
  have : Infinite Point := infinite_iff.mpr (card_point.symm ▸ aleph0_le_card_K)
  refine prod_le nat_le (prod_le nat_le (prod_le ?_ (prod_le ?_ ?_)))
  · simpa only [mk_arrow, lift_id, card_point] using card_seq.le
  · rw [mk_finset_of_infinite, card_point]
  · rw [mk_set, mk_nat, two_power_aleph0, card_K]
    exact (cantor _).le

private lemma exists_decoder : ∃ d : K → Demand, Surjective d := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp card_demand
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

private def decode : K → Demand := exists_decoder.choose

private def axis (x : Point) := (decode x.2).1
private def target (x : Point) := (decode x.2).2.1
private def seq (x : Point) := (decode x.2).2.2.1
private def bits (x : Point) := (decode x.2).2.2.2.1
private def test (x : Point) := (decode x.2).2.2.2.2

/-- Realize a demand above a prescribed countable set. -/
private lemma above (n m : ℕ) (s : ℕ → Point) (D : Finset Point) (A : Set ℕ)
    (S : Set Point) (hS : S.Countable) :
    ∃ x : Point, axis x = n ∧ target x = m ∧ seq x = s ∧ bits x = D ∧ test x = A ∧
      (∀ i, (s i).1 < x.1) ∧ ∀ z ∈ S, z.1 < x.1 := by
  obtain ⟨k, hk⟩ := exists_decoder.choose_spec (n, m, s, D, A)
  obtain ⟨α, hα⟩ := exists_bound_of_countable (((countable_range s).union hS).image Prod.fst)
  refine ⟨(α, k), ?_, ?_, ?_, ?_, ?_, fun i ↦ hα ⟨s i, Or.inl ⟨i, rfl⟩, rfl⟩,
    fun z hz ↦ hα ⟨z, Or.inr hz, rfl⟩⟩
  all_goals simp only [axis, target, seq, bits, test, decode, hk]

private def candidates (u : Index) : Set K := by
  classical
  exact if u.2.1 = axis u.1 then
      if Injective u.2.2 then acc u.2.2 else univ
    else if (test u.1).Infinite then basicSet (test u.1) else univ

private lemma exists_pick :
    ∃ p : Index → K, Injective p ∧ ∀ u, p u ∈ candidates u := by
  apply exists_injective_mem _ (prod_le card_point.le (prod_le nat_le card_seq.le))
  rintro ⟨x, j, t⟩
  unfold candidates
  split
  · split
    · exact card_le_acc (by assumption)
    · rw [mk_univ]
  · split
    · exact (card_le_basicSet (by assumption) (Classical.arbitrary K)).trans
        (mk_le_mk_of_subset sdiff_subset)
    · rw [mk_univ]

private def pick : Index → K := exists_pick.choose

private lemma exists_limit (x : Point) (t : ℕ → K) :
    ∃ u : Ultrafilter ℕ, Injective t →
      Tendsto t u (𝓝 (pick (x, axis x, t))) := by
  classical
  by_cases ht : Injective t
  · have h : pick (x, axis x, t) ∈ acc t := by
      simpa only [pick, candidates, ite_true, ite_eq_left ht] using
        exists_pick.choose_spec.2 (x, axis x, t)
    have : NeBot (comap t (𝓝 (pick (x, axis x, t)))) := by
      refine comap_neBot_iff.mpr fun V hV ↦ ?_
      obtain ⟨_, ⟨A, rfl⟩, ha, hs⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp hV
      obtain ⟨i, hi⟩ := (h A ha).nonempty
      exact ⟨i, hs hi⟩
    exact ⟨Ultrafilter.of _, fun _ ↦ tendsto_iff_comap.mpr (Ultrafilter.of_le _)⟩
  · exact ⟨pure 0, fun h ↦ (ht h).elim⟩

private def along (x : Point) (t : ℕ → K) := (exists_limit x t).choose

/-- The coordinates of one point in all the topologies. -/
private structure Row where
  value : ℕ → K
  mark : ℕ → Point → Prop

private def data (x : Point) (r : ℕ → Row) (i : ℕ) := (r i).value (axis x)

private def hit (x : Point) (r : ℕ → Row) (z : Point) : Prop :=
  {i | (r i).mark (axis x) z} ∈ along x (data x r)

/-- At earlier coordinates take a limit on the designated axis and
read the requested bits wherever they do not conflict with that limit.
At all other coordinates read the designated axis of the coordinate itself. -/
private def step (x : Point) (r : ℕ → Row) : Row where
  value j := pick (x, j, data x r)
  mark j z :=
    if z.1 < x.1 then
      if j = axis x then hit x r z
      else j = target x ∧ z ∈ bits x ∧ ¬ hit x r z
    else x = z ∨ j = axis z

private def prior (x : Point) (f : ∀ y : Point, y.1 < x.1 → Row) (i : ℕ) : Row :=
  if h : (seq x i).1 < x.1 then f (seq x i) h
  else ⟨fun _ ↦ Classical.arbitrary K, fun _ _ ↦ False⟩

private def row : Point → Row :=
  (InvImage.wf (Prod.fst : Point → Ω) wellFounded_lt).fix
    (fun x f ↦ step x (prior x f))

private def past (x : Point) := prior x fun y _ ↦ row y

private lemma row_eq (x : Point) : row x = step x (past x) :=
  WellFounded.fix_eq _ _ _

private lemma past_eq {x : Point} {i : ℕ} (h : (seq x i).1 < x.1) :
    past x i = row (seq x i) := by
  simp only [past, prior, dite_eq_left h]

private def value (j : ℕ) (x : Point) := (row x).value j
private def bit (j : ℕ) (x z : Point) := (row x).mark j z

private lemma value_eq (j : ℕ) (x : Point) :
    value j x = pick (x, j, data x (past x)) := by rw [value, row_eq]; rfl

private lemma value_inj (j : ℕ) : Injective (value j) := by
  intro x y h
  rw [value_eq, value_eq] at h
  exact congrArg Prod.fst (exists_pick.choose_spec.1 h)

private lemma value_good {x : Point} {j : ℕ} (hj : j ≠ axis x) (hA : (test x).Infinite) :
    value j x ∈ basicSet (test x) := by
  rw [value_eq]
  simpa only [pick, candidates, ite_eq_right hj, ite_eq_left hA] using
    exists_pick.choose_spec.2 (x, j, data x (past x))

private lemma bit_self (j : ℕ) (x : Point) : bit j x x := by
  simp only [bit, row_eq x, step, lt_self_iff_false, ite_false, true_or]

private lemma bit_later (j : ℕ) (x z : Point) (h : ¬ z.1 < x.1) :
    bit j x z ↔ x = z ∨ j = axis z := by
  rw [bit, row_eq]
  simp only [step, ite_eq_right h]

private lemma bit_main (x z : Point) (h : z.1 < x.1) :
    bit (axis x) x z ↔ hit x (past x) z := by
  rw [bit, row_eq]
  simp only [step, ite_eq_left h, ite_true]

private lemma bit_other {j : ℕ} {x z : Point} (h : z.1 < x.1) (hj : j ≠ axis x) :
    bit j x z ↔ j = target x ∧ z ∈ bits x ∧ ¬ bit (axis x) x z := by
  rw [bit_main x z h, bit, row_eq]
  simp only [step, ite_eq_left h, ite_eq_right hj]

private lemma bit_pair {j k : ℕ} (h : j ≠ k) {x z : Point}
    (hj : bit j x z) (hk : bit k x z) : x = z := by
  by_cases hz : z.1 < x.1
  · by_cases h₁ : j = axis x
    · rw [h₁] at hj
      exact ((bit_other hz (h.symm.trans_eq h₁)).mp hk).2.2 hj |>.elim
    obtain ⟨h₃, -, h₄⟩ := (bit_other hz h₁).mp hj
    by_cases h₂ : k = axis x
    · rw [h₂] at hk
      exact (h₄ hk).elim
    exact (h (h₃.trans ((bit_other hz h₂).mp hk).1.symm)).elim
  · rcases (bit_later j x z hz).mp hj with h' | h'
    · exact h'
    exact ((bit_later k x z hz).mp hk).resolve_right (h.symm.trans_eq h')

/-- The topology reading one value and finitely many bits. -/
@[instance_reducible] private def tau (j : ℕ) : TopologicalSpace Point where
  IsOpen U := ∀ x ∈ U, ∃ V : Set K, IsOpen V ∧ value j x ∈ V ∧
    ∃ E : Finset Point, ∀ y, value j y ∈ V → (∀ z ∈ E, bit j y z ↔ bit j x z) → y ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, ∅, fun _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV := by
    classical
    intro x hx
    obtain ⟨A, ha, hxa, E, he⟩ := hU x hx.1
    obtain ⟨B, hb, hxb, D, hd⟩ := hV x hx.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hxa, hxb⟩, E ∪ D, fun y hy h ↦
      ⟨he y hy.1 fun z hz ↦ h z (Finset.mem_union_left _ hz),
        hd y hy.2 fun z hz ↦ h z (Finset.mem_union_right _ hz)⟩⟩
  isOpen_sUnion S hS := by
    intro x hx
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨A, ha, hxa, E, he⟩ := hS U hU x hxU
    exact ⟨A, ha, hxa, E, fun y hy h ↦ mem_sUnion.mpr ⟨U, hU, he y hy h⟩⟩

private lemma hausdorff (j : ℕ) : @T2Space Point (tau j) := by
  let : TopologicalSpace Point := tau j
  have hc : Continuous (value j) := ⟨fun A ha _ hx ↦ ⟨A, ha, hx, ∅, fun _ hy _ ↦ hy⟩⟩
  exact T2Space.of_injective_continuous (value_inj j) hc

private lemma open_bit (j : ℕ) (z : Point) : @IsOpen Point (tau j) {x | bit j x z} :=
  fun _ hx ↦ ⟨univ, isOpen_univ, trivial, {z},
    fun _ _ h ↦ (h z (Finset.mem_singleton_self _)).mpr hx⟩

private lemma discrete {j k : ℕ} (h : j ≠ k) : tau j ⊓ tau k = ⊥ := by
  let : TopologicalSpace Point := tau j ⊓ tau k
  refine (discreteTopology_iff_isOpen_singleton.mpr fun z ↦ ?_).eq_bot
  have hj : IsOpen {x | bit j x z} := TopologicalSpace.le_def.mp inf_le_left _ (open_bit j z)
  have hk : IsOpen {x | bit k x z} := TopologicalSpace.le_def.mp inf_le_right _ (open_bit k z)
  have he : ({z} : Set Point) = {x | bit j x z} ∩ {x | bit k x z} := by
    ext x
    exact ⟨fun (hx : x = z) ↦ hx.symm ▸ ⟨bit_self _ _, bit_self _ _⟩,
      fun h' ↦ bit_pair h h'.1 h'.2⟩
  rw [he]
  exact hj.inter hk

private def limit (x : Point) : Ultrafilter ℕ := along x (data x (past x))

private lemma bit_limit {x : Point} (hs : ∀ i, (seq x i).1 < x.1) (z : Point) :
    ∀ᶠ i in (limit x : Filter ℕ), bit (axis x) (seq x i) z ↔ bit (axis x) x z := by
  by_cases h : z.1 < x.1
  · have he : bit (axis x) x z ↔ {i | bit (axis x) (seq x i) z} ∈ limit x := by
      rw [bit_main x z h]
      simp only [hit, past_eq (hs _), limit, bit]
    by_cases hb : bit (axis x) x z
    · have hh : ∀ᶠ i in (limit x : Filter ℕ), bit (axis x) (seq x i) z := he.mp hb
      exact hh.mono fun _ hi ↦ iff_of_true hi hb
    · have hh : ∀ᶠ i in (limit x : Filter ℕ), ¬ bit (axis x) (seq x i) z :=
        Ultrafilter.compl_mem_iff_notMem.mpr (mt he.mpr hb)
      exact hh.mono fun _ hi ↦ iff_of_false hi hb
  · refine Eventually.of_forall fun i ↦ ?_
    have hl := (hs i).trans_le (not_lt.mp h)
    rw [bit_later _ _ _ hl.not_gt, bit_later _ _ _ h,
      or_iff_right (show seq x i ≠ z from fun e ↦ hl.ne (congrArg Prod.fst e))]
    exact ⟨Or.inr, fun e ↦ e.elim (fun he ↦ congrArg axis he) id⟩

private lemma hits_open {x : Point} (hs : ∀ i, (seq x i).1 < x.1)
    (hi : Injective (seq x)) {U : Set Point} (hU : @IsOpen Point (tau (axis x)) U)
    (hx : x ∈ U) : ∃ i, seq x i ∈ U := by
  obtain ⟨V, hv, hxv, E, he⟩ := hU x hx
  have ht : data x (past x) = value (axis x) ∘ seq x := by
    funext i
    rw [data, past_eq (hs i)]
    rfl
  have hd : Injective (data x (past x)) := ht.symm ▸ (value_inj _).comp hi
  have hf : Tendsto (data x (past x)) (limit x) (𝓝 (value (axis x) x)) := by
    rw [value_eq]
    exact (exists_limit _ _).choose_spec hd
  rw [ht] at hf
  have hb : ∀ᶠ i in (limit x : Filter ℕ), ∀ z ∈ E,
      bit (axis x) (seq x i) z ↔ bit (axis x) x z :=
    E.eventually_all.mpr fun z _ ↦ bit_limit hs z
  obtain ⟨i, h₁, h₂⟩ := ((hf.eventually (hv.eventually_mem hxv)).and hb).exists
  exact ⟨i, he _ h₁ h₂⟩

/-- The first round of limits gives infinitely many points outside the open
set with a prescribed finite list of zero bits on another axis. -/
private lemma zero_bits {j k : ℕ} (h : j ≠ k) {U : Set Point}
    (hU : @IsOpen Point (tau j) U) (hi : Uᶜ.Infinite) (E : Finset Point) :
    {x : Point | x ∉ U ∧ ∀ z ∈ E, ¬ bit k x z}.Infinite := by
  let s : ℕ → Point := fun i ↦ (hi.natEmbedding _ i).val
  have hs : Injective s := Subtype.val_injective.comp (hi.natEmbedding _).injective
  let S := {x : Point | x ∉ U ∧ ∀ z ∈ E, ¬ bit k x z}
  intro hfin
  obtain ⟨x, hx, -, he, hd, -, hr, hz⟩ :=
    above j k s ∅ univ (S ∪ E) (hfin.countable.union E.countable_toSet)
  rw [← he] at hs hr
  have h₀ : x ∉ U := by
    intro hxU
    obtain ⟨i, hiU⟩ := hits_open hr hs (hx.symm ▸ hU) hxU
    rw [he] at hiU
    exact (hi.natEmbedding _ i).property hiU
  have hxS : x ∈ S := by
    refine ⟨h₀, fun z hze hb ↦ ?_⟩
    have hm := ((bit_other (hz z (Or.inr hze)) (h.symm.trans_eq hx.symm)).mp hb).2.1
    rw [hd] at hm
    exact Finset.notMem_empty _ hm
  exact lt_irrefl _ (hz x (Or.inl hxS))

/-- The second limit must lie in any specified nonempty open set on the
first axis. A common open set with infinite complement must be empty. -/
private lemma common {j k : ℕ} (h : j ≠ k) {U : Set Point} (hj : @IsOpen Point (tau j) U)
    (hk : @IsOpen Point (tau k) U) (hi : Uᶜ.Infinite) : U = ∅ := by
  classical
  refine eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_
  obtain ⟨V, hv, hyv, E, hE⟩ := hj y hy
  obtain ⟨_, ⟨A, rfl⟩, ha, hav⟩ := isTopologicalBasis_basic.exists_subset_of_mem_open hyv hv
  have hA : A.Infinite := infinite_of_mem (value j y) ha
  have hS := zero_bits h hj hi E
  let s : ℕ → Point := fun i ↦ (hS.natEmbedding _ i).val
  have hs : Injective s := Subtype.val_injective.comp (hS.natEmbedding _).injective
  obtain ⟨x, hx, ht, he, hd, hu, hr, hz⟩ :=
    above k j s (E.filter (bit j y)) A E E.countable_toSet
  rw [← he] at hs hr
  have hja := h.trans_eq hx.symm
  have h₀ : ∀ z ∈ E, ¬ bit (axis x) x z := by
    intro z hze hb
    obtain ⟨i, hi⟩ := (bit_limit hr z).exists
    have hbit := hi.mpr hb
    rw [hx, he] at hbit
    exact (hS.natEmbedding _ i).property.2 z hze hbit
  have hxU : x ∈ U := by
    refine hE x (hav ?_) fun z hze ↦ ?_
    · rw [← hu]
      exact value_good hja (hu.symm ▸ hA)
    · rw [bit_other (hz z hze) hja, ht, hd, Finset.mem_filter]
      simp only [hze, h₀ z hze, not_false_eq_true, and_true, true_and]
  obtain ⟨i, hiU⟩ := hits_open hr hs (hx.symm ▸ hk) hxU
  rw [he] at hiU
  exact (hS.natEmbedding _ i).property.1 hiU

private lemma open_cofinite (j : ℕ) {U : Set Point} (hu : U = ∅ ∨ Uᶜ.Finite) :
    @IsOpen Point (tau j) U := by
  let := tau j
  have := hausdorff j
  rcases hu with rfl | h
  · exact isOpen_empty
  · exact isClosed_compl_iff.mp h.isClosed

/-- Steprāns and Watson's Problem 1(2), TBE-OP-1048, has an affirmative answer. -/
public theorem op1048 : PearlTopologyProceedings1.PearlNewClassicWatsonInfT1ComplementaryT2 := by
  refine ⟨Point, tau, infinite_iff.mpr (card_point.symm ▸ aleph0_le_card_K),
    hausdorff, fun j k h ↦ ⟨discrete h, fun U ↦ ⟨?_, ?_⟩⟩⟩
  · rintro ⟨hj, hk⟩
    exact or_iff_not_imp_right.mpr (common h hj hk)
  · exact fun hu ↦ ⟨open_cofinite j hu, open_cofinite k hu⟩

end TopologyByExample.OpenProblems.Resolved.WatsonFamily

end
