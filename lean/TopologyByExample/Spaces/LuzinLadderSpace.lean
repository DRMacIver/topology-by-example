/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredStage
public import TopologyByExample.Spaces.LuzinLadders
public import TopologyByExample.Theorems.ChoquetPairs
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.GroupableHurewicz
public import TopologyByExample.Theorems.RetractGames
import all TopologyByExample.Theorems.CoverGames

/-!
# A Luzin set refined by ladders

The points are the rationals and the reals of a Luzin set chosen under diamond. The points of the
Luzin set are isolated, and the ladders converge to rationals. One member of each of countably many
covers by finite sets, or by compact sets, suffices for a cover of the same sort. The identity map
onto a Luzin set of reals is continuous, so ω-covers need not have groupable selections.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.LuzinLadders

open OrdinalCombinatorics Coloured CoverGames SelectionPrinciples

/-- The least countable ordinal supplies the initial stage. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

/-- The rationals and the isolated points. -/
inductive Fan (d : System)
  /-- A rational. -/
  | tip (n : ℕ)
  /-- An isolated point. -/
  | pt (a : I)

/-- The space associated with a choice of system under diamond. -/
abbrev Space (h : Diamond) := Fan (Classical.choice (exists_system h))

open Fan

variable {d : System}

instance : TopologicalSpace (Fan d) where
  IsOpen U := ∀ i, tip (d.c i) ∈ U → {x ∈ d.A i | pt x ∉ U}.Finite
  isOpen_univ := fun _ _ ↦ by simp
  isOpen_inter U V hu hv i h := by
    refine ((hu i h.1).union (hv i h.2)).subset fun x hx ↦ ?_
    by_cases h' : pt x ∈ U
    · exact Or.inr ⟨hx.1, fun h'' ↦ hx.2 ⟨h', h''⟩⟩
    exact Or.inl ⟨hx.1, h'⟩
  isOpen_sUnion S hs := by
    rintro i ⟨U, hU, ht⟩
    exact (hs U hU i ht).subset fun _ h ↦ ⟨h.1, fun hx ↦ h.2 (mem_sUnion_of_mem hx hU)⟩

instance : Nontrivial (Fan d) := ⟨tip 0, tip 1, fun h ↦ by cases h⟩

private theorem isolated (a : I) : IsOpen ({pt a} : Set (Fan d)) :=
  fun i h ↦ nomatch (show (tip (d.c i) : Fan d) = pt a from h)

/-- The real number underlying a point. -/
def real : Fan d → ℝ
  | tip n => q n
  | pt a => d.r a

theorem real_injective : Function.Injective (real (d := d)) := by
  rintro (n | a) (m | b) h
  · exact congrArg tip (q_injective h)
  · exact (d.ne_q b n h.symm).elim
  · exact (d.ne_q a m h).elim
  · exact congrArg pt (d.inj h)

theorem continuous_real : Continuous (real (d := d)) := by
  refine continuous_def.mpr fun U hU i hi ↦ ?_
  obtain ⟨ε, hε, hs⟩ := Metric.isOpen_iff.mp hU _ hi
  refine (d.conv i ε hε).subset fun x hx ↦ ⟨hx.1, not_lt.mp fun h ↦ hx.2 (hs ?_)⟩
  rwa [Metric.mem_ball, Real.dist_eq]

/-- The space is Hausdorff. -/
theorem t2Space : T2Space (Fan d) := .of_injective_continuous real_injective continuous_real

/-- The space is Fréchet-Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace (Fan d) where
  closure_subset_seqClosure S x hx := by
    by_cases h : x ∈ S
    · exact subset_seqClosure h
    cases x with
    | pt a =>
      obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp hx _ (isolated a) rfl
      exact (h hm).elim
    | tip n =>
      have hex : ∃ i, d.c i = n ∧ {x ∈ d.A i | pt x ∈ S}.Infinite := by
        by_contra! hf
        have ho : IsOpen (insert (tip n) (range pt) \ S : Set (Fan d)) := by
          rintro i ⟨hi | ⟨a, ha⟩, -⟩
          · exact (hf i (tip.inj hi)).subset fun x hx ↦ ⟨hx.1, by simpa using hx.2⟩
          · cases ha
        obtain ⟨y, hy, hyS⟩ := mem_closure_iff.mp hx _ ho ⟨mem_insert _ _, h⟩
        exact hy.2 hyS
      obtain ⟨i, rfl, ha⟩ := hex
      let e := ha.natEmbedding
      refine ⟨fun n ↦ pt (e n), fun n ↦ (e n).property.2, ?_⟩
      refine tendsto_nhds.mpr fun U hu ht ↦ ?_
      have he := (Subtype.val_injective.comp e.injective).tendsto_cofinite.eventually
        (hu i ht).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at he
      exact he.mono fun n hn ↦ by_contra fun hh ↦ hn ⟨(e n).property.1, hh⟩

/-- Every nonempty subset has an isolated point. -/
theorem scatteredSpace : ScatteredSpace (Fan d) := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  by_cases h : ∃ a, pt a ∈ s
  · obtain ⟨a, ha⟩ := h
    exact ⟨_, ha, _, (isolated a).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨n | a, hx⟩ := hs
  · refine ⟨_, hx, insert (tip n) (range pt), ?_, ?_⟩
    · exact IsOpen.mem_nhds (fun i _ ↦ by simp) (mem_insert _ _)
    rintro _ ⟨rfl | ⟨a, rfl⟩, hy⟩
    · rfl
    exact (h ⟨a, hy⟩).elim
  exact (h ⟨a, hx⟩).elim

/-- The space is strongly Choquet. -/
theorem stronglyChoquetSpace : StronglyChoquetSpace (Fan d) :=
  have := scatteredSpace (d := d)
  StronglyChoquetSpace.of_scattered

/-- A set of indices with countable trace near each rational is countable. -/
private theorem countable_of_traces {B : Set I}
    (h : ∀ n, ∃ ε > 0, {x ∈ B | |d.r x - q n| < ε}.Countable) : B.Countable := by
  choose ε hε hc using h
  let U := ⋃ n, Metric.ball (q n) (ε n)
  have ho : IsOpen U := isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  have hd : Dense U := q_dense.mono <| by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, Metric.mem_ball_self (hε n)⟩
  have hm := d.luzin _ (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, hd⟩).2.isMeagre
  refine ((countable_iUnion hc).union hm).mono fun x hx ↦ ?_
  by_cases hU : d.r x ∈ U
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hU
    exact Or.inl (mem_iUnion.mpr ⟨n, hx, by rwa [Metric.mem_ball, Real.dist_eq] at hn⟩)
  · exact Or.inr hU

/-- An open set contains all but countably many points near each of its rationals. -/
private theorem exists_radius {U : Set (Fan d)} (hU : IsOpen U) {n : ℕ} (hn : tip n ∈ U) :
    ∃ ε > 0, {x | pt x ∉ U ∧ |d.r x - q n| < ε}.Countable := by
  by_contra! h
  obtain ⟨i, rfl, hs, hi⟩ := d.large {x | pt x ∉ U} n h
  exact hi ((hU i hn).subset fun x hx ↦ ⟨hx, hs hx⟩)

private theorem countable_missed {U : Set (Fan d)} (hU : IsOpen U) (h : ∀ n, tip n ∈ U) :
    {x | pt x ∉ U}.Countable :=
  countable_of_traces fun n ↦ exists_radius hU (h n)

/-- An open set containing the first rationals contains a late part of a union of balls. -/
theorem exists_tail {U : Set (Fan d)} (hU : IsOpen U) {n : ℕ} (hn : ∀ c ≤ n, tip c ∈ U) :
    ∃ (k : ℕ) (b : I), ∀ x, b ≤ x → d.r x ∈ ball n k → pt x ∈ U := by
  have (c : Iic n) : ∃ (k : ℕ) (b : I), ∀ x, pt x ∉ U → |d.r x - q c| < 1 / (k + 1) → x < b := by
    obtain ⟨ε, hε, hc⟩ := exists_radius hU (hn c c.property)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    obtain ⟨b, hb⟩ := exists_bound_of_countable hc
    exact ⟨k, b, fun x hx h ↦ hb ⟨hx, h.trans hk⟩⟩
  choose k b h using this
  obtain ⟨K, hK⟩ := (finite_range k).bddAbove
  obtain ⟨B, hB⟩ := exists_bound_of_countable (finite_range b).countable
  refine ⟨K, B, fun x hx hr ↦ by_contra fun hxU ↦ ?_⟩
  obtain ⟨c, hc, hr⟩ := mem_iUnion₂.mp hr
  rw [Metric.mem_ball, Real.dist_eq] at hr
  refine ((h ⟨c, hc⟩ x hxU (hr.trans_le ?_)).trans (hB (mem_range_self _))).not_ge hx
  have : k ⟨c, hc⟩ ≤ K := hK (mem_range_self _)
  gcongr

private theorem uncountable_I : ¬(univ : Set I).Countable := fun h ↦ by
  obtain ⟨b, hb⟩ := exists_bound_of_countable h
  exact lt_irrefl b (hb (mem_univ b))

/-- The real numbers underlying the points form a Luzin set. -/
theorem isLuzinSet_real : IsLuzinSet (range (real (d := d))) where
  not_countable h := uncountable_I <| by
    have := (h.preimage (real_injective (d := d))).preimage (f := pt) fun _ _ h ↦ pt.inj h
    exact this.mono fun x _ ↦ mem_range_self _
  countable_inter M hM := by
    refine ((countable_range q).union ((d.luzin M hM).image d.r)).mono ?_
    rintro _ ⟨⟨n | a, rfl⟩, h⟩
    · exact Or.inl (mem_range_self n)
    · exact Or.inr ⟨a, h, rfl⟩

private theorem isClosed_pts {s : Set I} (hs : ∀ i, (d.A i ∩ s).Finite) :
    IsClosed (pt '' s : Set (Fan d)) := by
  rw [← isOpen_compl_iff]
  exact fun i _ ↦ (hs i).subset fun x hx ↦ by simpa using hx

private theorem finite_trace {K : Set (Fan d)} (hk : IsCompact K) {s : Set I}
    (hs : ∀ i, (d.A i ∩ s).Finite) (h : ∀ x ∈ s, pt x ∈ K) : s.Finite := by
  have hf : (pt '' s : Set (Fan d)).Finite := by
    apply (hk.of_isClosed_subset (isClosed_pts hs) (image_subset_iff.mpr h)).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨_, isolated a, inter_eq_left.mpr (singleton_subset_iff.mpr (mem_image_of_mem _ ha))⟩
  exact hf.of_finite_image fun _ _ _ _ he ↦ pt.inj he

private theorem finite_tips {K : Set (Fan d)} (hk : IsCompact K) : {n | tip n ∈ K}.Finite := by
  have hc : IsClosed (range tip : Set (Fan d)) := by
    rw [← isOpen_compl_iff]
    exact fun i h ↦ (h (mem_range_self _)).elim
  have hf : (K ∩ range tip : Set (Fan d)).Finite := by
    apply (hk.inter_right hc).finite
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨hK, n, rfl⟩
    refine ⟨insert (tip n) (range pt), fun i _ ↦ by simp, Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨rfl | ⟨a, rfl⟩, -, m, hm⟩
      · rfl
      · cases hm
    · exact singleton_subset_iff.mpr ⟨mem_insert _ _, hK, mem_range_self n⟩
  exact (hf.preimage (f := tip) fun _ _ _ _ h ↦ tip.inj h).subset fun n hn ↦
    ⟨hn, mem_range_self n⟩

private theorem countable_trace {K : Set (Fan d)} (hk : IsCompact K) :
    {i | pt i ∈ K}.Countable := by
  let f : Fan d → range (real (d := d)) := rangeFactorization real
  have hc := LuzinRealSubsets.compact_countable isLuzinSet_real
    (hk.image (f := f) (continuous_real.subtype_mk _))
  have hi : Function.Injective fun i ↦ f (pt i) := fun i j h ↦
    pt.inj (real_injective (congrArg Subtype.val h))
  exact (hc.preimage hi).mono fun i hi ↦ mem_image_of_mem f hi

/-- Compact sets are covered by finitely many supports up to finitely many points. -/
theorem compact_shape {K : Set (Fan d)} (hk : IsCompact K) :
    {n | tip n ∈ K}.Finite ∧
      ∃ G : Finset I, {x | pt x ∈ K} ⊆ ⋃ i ∈ G, insert i {x ∈ d.A i | True} := by
  classical
  refine ⟨finite_tips hk, ?_⟩
  obtain ⟨j, hj⟩ := exists_bound_of_countable (countable_trace hk)
  obtain ⟨j', hj'⟩ := exists_gt j
  by_cases h : ∃ F : Finset (Iio j'), ({x | pt x ∈ K} \ parts (fun i : Iio j' ↦ d.A i) F).Finite
  · obtain ⟨F, hF⟩ := h
    refine ⟨F.image Subtype.val ∪ hF.toFinset, fun x hx ↦ ?_⟩
    by_cases hxF : x ∈ parts (fun i : Iio j' ↦ d.A i) F
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxF
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ (Finset.mem_image_of_mem _ hi),
        Or.inr ⟨hxi, trivial⟩⟩
    · exact mem_iUnion₂.mpr ⟨x, Finset.mem_union_right _ (hF.mem_toFinset.mpr ⟨hx, hxF⟩),
        Or.inl rfl⟩
  · have : Countable (Iio j') := to_countable _
    obtain ⟨C, hC, hi, hf⟩ := diagonal (not_exists.mp h)
    refine (hi (finite_trace hk (fun i ↦ ?_) hC)).elim
    rcases lt_or_ge i j' with hij | hij
    · exact inter_comm C _ ▸ hf ⟨i, hij⟩
    · exact (d.thin i j (hj'.trans_le hij)).subset (inter_subset_inter_right _
        fun x hx ↦ hj (hC hx))

/-- The first rationals and finitely many supports with their limits. -/
private def piece (d : System) (m : Prop) (n : ℕ) (F : Finset I) : Set (Fan d) :=
  tip '' Iic n ∪ ⋃ i ∈ F, insert (tip (d.c i)) (pt '' insert i {x ∈ d.A i | m})

private theorem compact_support (i : I) (m : Prop) :
    IsCompact (insert (tip (d.c i)) (pt '' insert i {x ∈ d.A i | m}) : Set (Fan d)) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  have hf : (insert (tip (d.c i)) (pt '' insert i {x ∈ d.A i | m}) \ U j).Finite := by
    refine (((ho j i hj).insert i).image pt).subset ?_
    rintro x ⟨rfl | ⟨a, ha, rfl⟩, hn⟩
    · exact (hn hj).elim
    · exact ⟨a, ha.imp_right fun h ↦ ⟨h.1, hn⟩, rfl⟩
  obtain ⟨F, hF⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert j F, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U j
  · exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_self _ _, h⟩
  obtain ⟨l, hl, hlx⟩ := mem_iUnion₂.mp (hF ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨l, Finset.mem_insert_of_mem hl, hlx⟩

private theorem compact_piece (m : Prop) (n : ℕ) (F : Finset I) : IsCompact (piece d m n F) :=
  ((finite_Iic n).image tip).isCompact.union
    (F.finite_toSet.isCompact_biUnion fun i _ ↦ compact_support i m)

private theorem finite_piece (n : ℕ) (F : Finset I) : (piece d False n F).Finite :=
  ((finite_Iic n).image tip).union
    (F.finite_toSet.biUnion fun i _ ↦ Finite.insert _ (Finite.image _ (by simp)))

private theorem select (m : Prop) (W : ℕ → Finset I → Set (Fan d))
    (ho : ∀ n F, IsOpen (W n F)) (hW : ∀ n F, piece d m n F ⊆ W n F) :
    ∃ F : ℕ → Finset I, ∀ (G : Finset I) (M : ℕ), ∃ n, piece d m M G ⊆ W n (F n) := by
  classical
  have ht (n : ℕ) (F : Finset I) (c : ℕ) (hc : c ≤ n) : tip c ∈ W n F :=
    hW n F (Or.inl (mem_image_of_mem _ hc))
  choose k b h using fun n F ↦ exists_tail (ho n F) (ht n F)
  obtain ⟨F, hF⟩ := d.choose m k b
  refine ⟨F, fun G M ↦ ?_⟩
  obtain ⟨n, hn, hs⟩ := hF G (max M (G.sup d.c))
  refine ⟨n, union_subset ?_ (iUnion₂_subset fun i hi ↦ insert_subset ?_ ?_)⟩
  · rintro _ ⟨c, hc, rfl⟩
    exact ht _ _ _ ((mem_Iic.mp hc).trans ((le_max_left _ _).trans hn))
  · exact ht _ _ _ ((Finset.le_sup (f := d.c) hi).trans ((le_max_right _ _).trans hn))
  · rintro _ ⟨x, hx, rfl⟩
    obtain hx | ⟨hb, hr⟩ := hs (mem_iUnion₂.mpr ⟨i, hi, hx⟩)
    · obtain ⟨l, hl, hx⟩ := mem_iUnion₂.mp hx
      exact hW n _ (Or.inr (mem_iUnion₂.mpr ⟨l, hl, Or.inr ⟨x, hx, rfl⟩⟩))
    · exact h _ _ x hb hr

private theorem wins {k : Kind} (m : Prop) (hp : ∀ n F, k.target (piece d m n F))
    (hs : ∀ s : Set (Fan d), k.target s → ∃ n F, s ⊆ piece d m n F) :
    Wins k .one .sequence (Fan d) := by
  classical
  have main (U : ℕ → Set (Set (Fan d))) (hU : ∀ n, Legal k (U n)) :
      ∃ V : ℕ → Set (Fan d), (∀ n, V n ∈ U n) ∧ ∀ s, k.target s → ∃ n, s ⊆ V n := by
    choose W hW hs' using fun n F ↦ (hU n).2.2.2 _ (hp n F)
    obtain ⟨F, hF⟩ := select m W (fun n F ↦ (hU n).2.1 _ (hW n F)) hs'
    refine ⟨fun n ↦ W n (F n), fun n ↦ hW n _, fun s h ↦ ?_⟩
    obtain ⟨M, G, hsG⟩ := hs s h
    obtain ⟨n, hn⟩ := hF G M
    exact ⟨n, hsG.trans hn⟩
  choose! V hV hc using main
  refine ⟨fun U n ↦ {V U n}, fun U W n h ↦ ?_, fun U hU ↦
    ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hV U hU n), _, rfl⟩, fun s h ↦ ?_⟩⟩
  · rw [show U = W from funext fun i ↦ h i trivial]
  · obtain ⟨n, hn⟩ := hc U hU s h
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

/-- The space is k-Rothberger. -/
theorem kRothberger : Wins .compact .one .sequence (Fan d) := by
  refine wins True (compact_piece True) fun K hK ↦ ?_
  obtain ⟨hf, G, hG⟩ := compact_shape hK
  obtain ⟨M, hM⟩ := hf.bddAbove
  refine ⟨M, G, ?_⟩
  rintro (n | x) hx
  · exact Or.inl (mem_image_of_mem _ (hM hx))
  · obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hG hx)
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, Or.inr ⟨x, h, rfl⟩⟩)

/-- The space is ω-Rothberger. -/
theorem omegaRothberger : Wins .omega .one .sequence (Fan d) := by
  classical
  refine wins False finite_piece fun s hs ↦ ?_
  obtain ⟨M, hM⟩ := (hs.preimage (f := tip) fun _ _ _ _ h ↦ tip.inj h).bddAbove
  have hf := hs.preimage (f := pt) fun _ _ _ _ h ↦ pt.inj h
  refine ⟨M, hf.toFinset, ?_⟩
  rintro (n | x) hx
  · exact Or.inl (mem_image_of_mem _ (hM hx))
  · exact Or.inr (mem_iUnion₂.mpr ⟨x, hf.mem_toFinset.mpr hx, Or.inr ⟨x, Or.inl rfl, rfl⟩⟩)

/-- The space does not have groupable ω-subcovers. -/
theorem not_omegaChooseGroupable : ¬OmegaChooseGroupable (Fan d) := by
  intro h
  have hc : Continuous (rangeFactorization (real (d := d))) := continuous_real.subtype_mk _
  exact not_omegaChooseGroupable_of_isLuzinSet isLuzinSet_real
    (omegaRothberger.finite.omega_image hc rangeFactorization_surjective)
    (h.image hc rangeFactorization_surjective)

end TopologyByExample.LuzinLadders
