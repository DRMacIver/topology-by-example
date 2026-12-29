/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.CpBaturov
import TopologyByExample.Theorems.ConvergentFreeSequence
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Star countability of Cₚ(K) under CH

This proves the positive consistency direction of TBE-OP-0437, following
O. T. Alas, L. R. Junqueira, V. V. Tkachuk and R. G. Wilson, *Star countable
spaces and ω-domination of discrete subspaces*, Theorem 3.7,
https://doi.org/10.1007/s13398-018-0515-y.

We exclude uncountable closed discrete families of functions by looking
for pairs of evaluation sites which agree on initial segments of a
separating family. A free sequence supplies such a closed discrete family
of functions by taking continuous cuts between its two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Topology TopologicalSpace Function Filter Order
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CpStar

private theorem cardinal : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- At a closed discrete set any choice of neighbourhoods is met
by some countable set. -/
private theorem star_hits {X : Type} [TopologicalSpace X] (hs : StarLindelofSpace X)
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (U : D → Set X) (hu : ∀ x, IsOpen (U x)) (hx : ∀ x, x.val ∈ U x) :
    ∃ A : Set X, A.Countable ∧ ∀ x, ∃ y ∈ A, y ∈ U x := by
  choose V hv he using fun x : D ↦ isDiscrete_iff_forall_mem_exists_isOpen.mp hd x.val x.property
  let W (x : D) := V x ∩ U x
  let S := insert Dᶜ (range W)
  have ho : ∀ s ∈ S, IsOpen s := by
    rintro _ (rfl | ⟨x, rfl⟩)
    · exact hc.isOpen_compl
    exact (hv x).inter (hu x)
  have cov : ⋃₀ S = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases h : x ∈ D
    · let d : D := ⟨x, h⟩
      have hm : x ∈ V d ∩ D := (he d).ge rfl
      exact mem_sUnion.mpr ⟨_, .inr (mem_range_self d), hm.1, hx d⟩
    exact mem_sUnion.mpr ⟨_, .inl rfl, h⟩
  obtain ⟨A, ha, hA⟩ := hs S ho cov
  refine ⟨A, ha, fun x ↦ ?_⟩
  obtain ⟨s, ⟨h, y, hy, hys⟩, hxs⟩ := mem_sUnion.mp (hA.ge (mem_univ x.val))
  rcases h with rfl | ⟨z, rfl⟩
  · exact (hxs x.property).elim
  obtain rfl : x = z := Subtype.ext ((he z).le ⟨hxs.1, x.property⟩)
  exact ⟨y, hy, hys.2⟩

/-- A closed discrete sequence of length ω₁ cannot admit indexed open
neighbourhoods which eventually omit every given point. -/
private theorem star_contra {X : Type} [TopologicalSpace X] (hs : StarLindelofSpace X)
    (d : OmegaOne → X) (hd : Injective d) (hc : IsClosed (range d)) (hi : IsDiscrete (range d))
    (U : OmegaOne → Set X) (hu : ∀ a, IsOpen (U a)) (hx : ∀ a, d a ∈ U a)
    (he : ∀ y, ∀ᶠ a in atTop, y ∉ U a) : False := by
  choose i h using fun x : range d ↦ x.property
  obtain ⟨A, ha, hA⟩ := star_hits hs hc hi (fun x ↦ U (i x)) (fun _ ↦ hu _)
    (fun x ↦ (h x) ▸ hx (i x))
  choose j hj using fun y : A ↦ eventually_atTop.1 (he y.val)
  have := ha.to_subtype
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range j)
  let x : range d := ⟨d b, mem_range_self b⟩
  obtain ⟨y, hy, hy'⟩ := hA x
  rw [show i x = b from hd (h x)] at hy'
  exact hj ⟨y, hy⟩ b (hb (mem_range_self _)) hy'

private theorem eventually_constant {f : OmegaOne → ℝ} {r : ℝ}
    (h : Tendsto f atTop (𝓝 r)) : ∀ᶠ a in atTop, f a = r := by
  choose i hi using fun n : ℕ ↦ eventually_atTop.mp
    (h.eventually (Metric.ball_mem_nhds _ (Nat.one_div_pos_of_nat (n := n))))
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  filter_upwards [eventually_ge_atTop b] with a ha
  by_contra hn
  obtain ⟨n, hne⟩ := exists_nat_one_div_lt (dist_pos.mpr hn)
  exact (Metric.mem_ball.mp (hi n a ((hb (mem_range_self _)).trans ha))).not_ge hne.le

variable {K : Type} [TopologicalSpace K]

private theorem eval_cont (x : K) : Continuous (fun g : CpSpace K ↦ g.val x) :=
  (continuous_apply _).comp continuous_subtypeVal

private instance : T1Space (CpSpace K) :=
  inferInstanceAs (T1Space {f : K → ℝ // Continuous f})

section Free

variable [CompactSpace K] [T2Space K]

private def Free (s : OmegaOne → K) : Prop :=
  ∀ a, Disjoint (closure (s '' Iio a)) (closure (s '' Ici a))

omit [T2Space K] in
/-- The real-valued functions giving all successor cuts of a free sequence
form a closed family. A putative new limit would assign contradictory
values at a cluster point of its zero segment. -/
private theorem closed_cuts (s : OmegaOne → K) (d : OmegaOne → CpSpace K)
    (h0 : ∀ a b, b ≤ a → (d a).val (s b) = 0)
    (h1 : ∀ a b, a < b → (d a).val (s b) = 1) :
    IsClosed (range d) := by
  classical
  apply isClosed_of_closure_subset
  intro g hg
  by_contra h
  let I := {a | g.val (s a) = 0}
  have hm : g ∈ closure (d '' I) := by
    apply mem_closure_iff.mpr
    intro U hu hgu
    obtain ⟨_, hv, b, rfl⟩ := mem_closure_iff.mp hg U hu hgu
    let a := wellFounded_lt.min (d ⁻¹' U) ⟨b, hv⟩
    refine ⟨d a, wellFounded_lt.min_mem (d ⁻¹' U) ⟨b, hv⟩, a, ?_, rfl⟩
    by_contra hn
    have ho := isOpen_ne_fun (eval_cont (s a)) (continuous_const (y := (0 : ℝ)))
    obtain ⟨_, ⟨hv', he⟩, c, rfl⟩ :=
      mem_closure_iff.mp hg _ (hu.inter ho) ⟨hgu, hn⟩
    exact he (h0 c a (le_of_not_gt (wellFounded_lt.not_lt_min (d ⁻¹' U) hv')))
  have : Nonempty I := by
    obtain ⟨_, _, a, ha, -⟩ := mem_closure_iff.mp hm univ isOpen_univ (mem_univ _)
    exact ⟨⟨a, ha⟩⟩
  have : NoMaxOrder I := by
    constructor
    intro a
    have ho := isOpen_ne_fun (eval_cont (s a)) (continuous_const (y := (1 : ℝ)))
    obtain ⟨_, ⟨he, hn⟩, b, hb, rfl⟩ := mem_closure_iff.mp hm _
      (ho.inter isOpen_compl_singleton)
      ⟨(show g.val (s a) = 0 from a.property).trans_ne zero_ne_one,
        (show g ≠ d a from fun e ↦ h ⟨_, e.symm⟩)⟩
    refine ⟨⟨b, hb⟩, lt_of_le_of_ne (le_of_not_gt fun he' ↦ he (h1 _ _ he')) ?_⟩
    exact fun e ↦ hn (congrArg (fun i : I ↦ d i) e.symm)
  obtain ⟨p, _, hp⟩ := isCompact_univ.exists_mapClusterPt (f := atTop)
    (u := fun a : I ↦ s a) (le_principal_iff.mpr univ_mem)
  have hgp : g.val p = 0 :=
    (isClosed_eq g.property continuous_const).mem_of_mapClusterPt hp (.of_forall fun i ↦ i.property)
  have hone : g.val p = 1 := by
    apply closure_minimal _ (isClosed_eq (eval_cont p) continuous_const) hm
    rintro _ ⟨a, ha, rfl⟩
    exact (isClosed_eq (d a).property continuous_const).mem_of_mapClusterPt hp
      ((eventually_gt_atTop (⟨a, ha⟩ : I)).mono fun i hi ↦ h1 _ _ hi)
  exact zero_ne_one (hgp.symm.trans hone)

private theorem cuts {s : OmegaOne → K} (hs : Free s) :
    ∃ d : OmegaOne → CpSpace K, IsClosed (range d) ∧
      ∀ a b, (d b).val (s a) ≠ (d b).val (s (succ a)) ↔ b = a := by
  choose f h₀ h₁ _ using fun a ↦ exists_continuous_zero_one_of_isClosed
    isClosed_closure isClosed_closure (hs (succ a))
  let d (a) : CpSpace K := ⟨f a, (f a).continuous⟩
  have h0 (a b) (h : b ≤ a) : (d a).val (s b) = 0 :=
    h₀ a (subset_closure (mem_image_of_mem _ (show b ∈ Iio (succ a) from
      h.trans_lt (lt_succ _))))
  have h1 (a b) (h : a < b) : (d a).val (s b) = 1 :=
    h₁ a (subset_closure (mem_image_of_mem _ (show b ∈ Ici (succ a) from succ_le_of_lt h)))
  refine ⟨d, closed_cuts s d h0 h1, fun a b ↦ ?_⟩
  rcases lt_trichotomy b a with h | rfl | h
  · simp [h1 _ _ h, h1 _ _ (h.trans (lt_succ a)), h.ne]
  · simp [h0 _ _ le_rfl, h1 _ _ (lt_succ b)]
  simp [h0 _ _ h.le, h0 _ _ (succ_le_of_lt h), h.ne']

omit [CompactSpace K] [T2Space K] in
private theorem discrete_of_tests {d : OmegaOne → CpSpace K}
    {U : OmegaOne → Set (CpSpace K)} (ho : ∀ i, IsOpen (U i))
    (he : ∀ a b, d b ∈ U a ↔ b = a) : Injective d ∧ IsDiscrete (range d) := by
  refine ⟨fun i j hij ↦ (he j i).mp (hij.symm ▸ (he j j).mpr rfl), ?_⟩
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  rintro _ ⟨a, rfl⟩
  refine ⟨U a, ho a, Subset.antisymm ?_ (singleton_subset_iff.mpr
    ⟨(he a a).mpr rfl, mem_range_self _⟩)⟩
  rintro _ ⟨h, b, rfl⟩
  exact congrArg d ((he _ _).mp h)

private theorem no_convergent_free (h : StarLindelofSpace (CpSpace K))
    {s : OmegaOne → K} {p : K} (hs : Free s) (hp : Tendsto s atTop (𝓝 p)) :
    False := by
  obtain ⟨d, hd, he⟩ := cuts hs
  let U (a) := {g : CpSpace K | g.val (s a) ≠ g.val (s (succ a))}
  have ho (a) : IsOpen (U a) := isOpen_ne_fun (eval_cont _) (eval_cont _)
  obtain ⟨hi, hdis⟩ := discrete_of_tests (d := d) ho he
  apply star_contra h d hi hd hdis U ho (fun a ↦ (he a a).mpr rfl)
  intro g
  obtain ⟨a, ha⟩ := eventually_atTop.mp (eventually_constant
    ((g.property.tendsto p).comp hp))
  filter_upwards [eventually_ge_atTop a] with b hb
  exact fun hne ↦ hne ((ha b hb).trans (ha _ (hb.trans (le_succ b))).symm)

end Free

section Reflection

variable {L : Type} [TopologicalSpace L] [CompactSpace L]

/-- Among a family discrete on L, only countably many functions can
factor on L through a fixed countable list of continuous functions. -/
private theorem determined_countable (f : OmegaOne → L → ℝ) (hc : ∀ a, Continuous (f a))
    (W : OmegaOne → Set (L → ℝ)) (ho : ∀ a, IsOpen (W a))
    (he : ∀ a b, f b ∈ W a ↔ b = a)
    (H : OmegaOne → L → ℝ) (hh : ∀ a, Continuous (H a)) (a : OmegaOne) :
    {b | ∀ x y, (∀ j < a, H j x = H j y) → f b x = f b y}.Countable := by
  classical
  let S := {b | ∀ x y, (∀ j < a, H j x = H j y) → f b x = f b y}
  let p (x : L) (j : Iio a) := H j x
  have hp : Continuous p := continuous_pi fun _ ↦ hh _
  let q := rangeFactorization p
  have hq : IsQuotientMap q :=
    hp.rangeFactorization.isClosedMap.isQuotientMap hp.rangeFactorization
      rangeFactorization_surjective
  choose z hz using (show Surjective q from rangeFactorization_surjective)
  have lift (b : S) : ∃ g : C(range p, ℝ), (fun x ↦ g (q x)) = f b := by
    have e : (f b ∘ z) ∘ q = f b := by
      funext x
      exact b.property _ _ fun j hj ↦
        congrFun (congrArg Subtype.val (hz (q x))) ⟨j, hj⟩
    exact ⟨⟨f b ∘ z, hq.continuous_iff.mpr (by rw [e]; exact hc b)⟩, e⟩
  choose g hg using lift
  have := (OmegaOne.countable_Iio a).to_subtype
  have : CompactSpace (range p) := isCompact_iff_compactSpace.mp (isCompact_range hp)
  let r (u : C(range p, ℝ)) (x : L) := u (q x)
  have hr : Continuous r := continuous_pi fun _ ↦ ContinuousEvalConst.continuous_eval_const _
  have htest (b c : S) : g c ∈ r ⁻¹' W b ↔ c = b := by
    change (fun x ↦ g c (q x)) ∈ W b ↔ _
    rw [hg c, he, Subtype.val_inj]
  have hg' : Injective g := fun b c e ↦ (htest c b).mp (e.symm ▸ (htest c c).mpr rfl)
  have hd : IsDiscrete (range g) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨b, rfl⟩
    refine ⟨_, (ho b).preimage hr, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨(htest b b).mpr rfl, mem_range_self _⟩)⟩
    rintro _ ⟨h, c, rfl⟩
    exact congrArg g ((htest b c).mp h)
  have := (IsLindelof.of_coe.countable_of_isDiscrete hd).to_subtype
  have : Countable S := (show Injective (rangeFactorization g) from
    fun _ _ e ↦ hg' (congrArg Subtype.val e)).countable
  exact Set.to_countable S

/-- On a compact space, any continuous real function takes equal values
on the pairs agreeing up to a sufficiently late countable stage. -/
private theorem agree (H : OmegaOne → L → ℝ) (hh : ∀ a, Continuous (H a))
    (sep : Injective fun x ↦ fun a ↦ H a x) (g : L → ℝ) (hg : Continuous g)
    (x y : OmegaOne → L) (he : ∀ a, ∀ j < a, H j (x a) = H j (y a)) :
    ∀ᶠ a in atTop, g (x a) = g (y a) := by
  have hlim : Tendsto (fun a ↦ dist (g (x a)) (g (y a))) atTop (𝓝 0) := by
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    let V (j) := {z : L × L | H j z.1 ≠ H j z.2}
    have hv (j) : IsOpen (V j) :=
      isOpen_ne_fun ((hh j).comp continuous_fst) ((hh j).comp continuous_snd)
    have hc : IsCompact {z : L × L | ε ≤ dist (g z.1) (g z.2)} :=
      (isClosed_le continuous_const
        ((hg.comp continuous_fst).dist (hg.comp continuous_snd))).isCompact
    obtain ⟨s, hs⟩ := hc.elim_finite_subcover V hv (by
      rintro ⟨u, v⟩ h
      have hn : u ≠ v := by
        rintro rfl
        exact hε.not_ge ((show ε ≤ dist (g u) (g u) from h).trans_eq (dist_self _))
      exact mem_iUnion.mpr (Function.ne_iff.mp (sep.ne hn)))
    obtain ⟨b, hb⟩ := s.finite_toSet.bddAbove
    filter_upwards [eventually_gt_atTop b] with a ha
    rw [Real.dist_0_eq_abs, abs_of_nonneg dist_nonneg]
    by_contra! hn
    obtain ⟨j, hj, ht⟩ := mem_iUnion₂.mp (hs (show (x a, y a) ∈ _ from hn))
    exact ht (he a j ((hb hj).trans_lt ha))
  exact (eventually_constant hlim).mono fun _ e ↦ dist_eq_zero.mp e

/-- Recursively pick fresh indices and pairs of points agreeing on
each initial segment but distinguished by the corresponding function. -/
private theorem pairs (f : OmegaOne → L → ℝ) (hc : ∀ a, Continuous (f a))
    (W : OmegaOne → Set (L → ℝ)) (ho : ∀ a, IsOpen (W a))
    (he : ∀ a b, f b ∈ W a ↔ b = a)
    (H : OmegaOne → L → ℝ) (hh : ∀ a, Continuous (H a)) :
    ∃ i : OmegaOne → OmegaOne, Injective i ∧
      ∀ a, ∃ x y, (∀ j < a, H j x = H j y) ∧ f (i a) x ≠ f (i a) y := by
  classical
  have pick (a : OmegaOne) (u : ∀ b, b < a → OmegaOne) :
      ∃ c, (∀ b, ∀ h : b < a, u b h ≠ c) ∧
        ∃ x y, (∀ j < a, H j x = H j y) ∧ f c x ≠ f c y := by
    have := (OmegaOne.countable_Iio a).to_subtype
    let T := range fun b : Iio a ↦ u b.val b.property
    have ht : T.Countable := countable_range _
    have hd := (determined_countable f hc W ho he H hh a).union ht
    have hn : ¬ (univ : Set OmegaOne).Countable := by
      intro h
      have hle := le_aleph0_iff_set_countable.mpr h
      rw [mk_univ, cardinal] at hle
      exact aleph0_lt_aleph_one.not_ge hle
    obtain ⟨c, hc'⟩ := not_subset.mp (show ¬ (univ : Set OmegaOne) ⊆ _ from fun h ↦
      hn (hd.mono h))
    have hm := mt (fun hx ↦ Or.inl hx) hc'.2
    refine ⟨c, fun b h e ↦ hc'.2 (Or.inr ⟨⟨b, h⟩, e⟩), ?_⟩
    simpa only [mem_ofPred_eq, not_forall, exists_prop] using hm
  choose step hs using pick
  let i : OmegaOne → OmegaOne := wellFounded_lt.fix step
  have spec (a) : (∀ b < a, i b ≠ i a) ∧
      ∃ x y, (∀ j < a, H j x = H j y) ∧ f (i a) x ≠ f (i a) y := by
    have e : i a = step a fun b _ ↦ i b := wellFounded_lt.fix_eq step a
    rw [e]
    exact hs _ _
  refine ⟨i, ?_, fun a ↦ (spec a).2⟩
  intro a b e
  exact le_antisymm (le_of_not_gt fun h ↦ (spec a).1 b h e.symm)
    (le_of_not_gt fun h ↦ (spec b).1 a h e)

private theorem reflect (h : StarLindelofSpace (CpSpace K))
    (i : L → K) (hi : Continuous i)
    (d : OmegaOne → CpSpace K) (hd : IsClosed (range d))
    (W : OmegaOne → Set (L → ℝ)) (ho : ∀ a, IsOpen (W a))
    (he : ∀ a b, (d b).val ∘ i ∈ W a ↔ b = a)
    (H : OmegaOne → L → ℝ) (hh : ∀ a, Continuous (H a))
    (sep : Injective fun x ↦ fun a ↦ H a x) : False := by
  obtain ⟨u, hu, hw⟩ := pairs (fun b ↦ (d b).val ∘ i) (fun b ↦ (d b).property.comp hi)
    W ho he H hh
  choose x y ha hn using hw
  let r (g : CpSpace K) := g.val ∘ i
  have hr : Continuous r := continuous_pi fun _ ↦ eval_cont _
  obtain ⟨hd', he'⟩ := discrete_of_tests (d := d) (fun a ↦ (ho a).preimage hr) he
  have sub : range (d ∘ u) ⊆ range d := range_comp_subset_range _ _
  let U (a) := {g : CpSpace K | g.val (i (x a)) ≠ g.val (i (y a))}
  refine star_contra h (d ∘ u) (hd'.comp hu) (isClosed_of_subset_discrete_closed sub he' hd)
    (he'.mono sub) U (fun _ ↦ isOpen_ne_fun (eval_cont _) (eval_cont _)) hn ?_
  intro g
  exact (agree H hh sep _ (g.property.comp hi) x y ha).mono fun _ h' hne ↦ hne h'

end Reflection

variable [CompactSpace K] [T2Space K]

/-- Under CH, countable traces on at most ℵ₁ sites give at most ℵ₁
functions. They separate the closure if each point there is already
in the closure of a countable set of sites. -/
private theorem separating (ch : continuum.{0} = aleph 1) {T : Set K} (ht : #T ≤ 𝔠)
    (hs : ∀ x ∈ closure T, ∃ C ⊆ T, C.Countable ∧ x ∈ closure C) :
    ∃ H : OmegaOne → closure T → ℝ, (∀ a, Continuous (H a)) ∧
      Injective fun x ↦ fun a ↦ H a x := by
  classical
  let J := ℕ → T × ℝ
  have hj : #J ≤ #OmegaOne := by
    change #(ℕ → T × ℝ) ≤ _
    rw [mk_arrow, mk_prod, mk_real, mk_nat, lift_id, lift_id, lift_id, lift_id,
      cardinal, ← ch]
    refine (power_le_power_right ?_).trans (le_of_eq continuum_power_aleph0)
    exact (mul_le_mul_left ht _).trans_eq (mul_eq_self aleph0_le_continuum)
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hj
  let fits (s : J) (g : C(K, ℝ)) := ∀ n, g (s n).1 = (s n).2
  have sel (s : J) : ∃ f : C(K, ℝ), (∃ g, fits s g) → fits s f := by
    by_cases h : ∃ g, fits s g
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    exact ⟨0, fun h' ↦ (h h').elim⟩
  choose f hf using sel
  let u := Function.extend e f (fun _ ↦ (0 : C(K, ℝ)))
  refine ⟨fun a x ↦ u a x.val, fun a ↦ (u a).continuous.comp continuous_subtypeVal, ?_⟩
  intro x y he
  apply Subtype.ext
  by_contra hne
  obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    isClosed_singleton (disjoint_singleton.mpr hne)
  obtain ⟨A, ha, ca, hx⟩ := hs _ x.property
  obtain ⟨B, hb, cb, hy⟩ := hs _ y.property
  obtain ⟨r, hr⟩ := (ca.union cb).exists_eq_range ((nonempty_of_mem hx).of_closure.inl)
  have hm (n : ℕ) : r n ∈ T := union_subset ha hb (hr.ge (mem_range_self n))
  let s : J := fun n ↦ (⟨r n, hm n⟩, g (r n))
  have heq : closure (A ∪ B) ⊆ {z | u (e s) z = g z} := by
    apply closure_minimal _ (isClosed_eq (u (e s)).continuous g.continuous)
    rw [hr]
    rintro _ ⟨n, rfl⟩
    change u (e s) (r n) = g (r n)
    rw [show u (e s) = f s from e.injective.extend_apply _ _ _]
    exact hf s ⟨g, fun _ ↦ rfl⟩ n
  have ex : u (e s) x = g x := heq (closure_mono subset_union_left hx)
  have ey : u (e s) y = g y := heq (closure_mono subset_union_right hy)
  exact zero_ne_one ((hg (mem_singleton _)).symm.trans (ex.symm.trans
    ((congrFun he (e s)).trans (ey.trans (hg' (mem_singleton _))))))

/-- A closed subset mapping onto the Cantor cube would give a compact
separable subset with a free sequence, by lifting a countable dense
set and then the ordinal cuts. -/
private theorem no_cube (ch : continuum.{0} = aleph 1) (h : StarLindelofSpace (CpSpace K)) :
    ¬ ∃ P : Set K, IsClosed P ∧ ∃ φ : P → OmegaOne → Bool,
      Continuous φ ∧ Surjective φ := by
  classical
  rintro ⟨P, hp, φ, hφ, hsur⟩
  have hle : #OmegaOne ≤ #(ℕ → Bool) := by
    rw [cardinal, mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0, ch]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
  have : SeparableSpace (OmegaOne → Bool) :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨v, hv⟩ := exists_dense_seq (OmegaOne → Bool)
  choose y hy using fun n ↦ hsur (v n)
  let T := range y
  have : CompactSpace P := isCompact_iff_compactSpace.mp hp.isCompact
  have : CompactSpace (closure T) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hall : Surjective (fun x : closure T ↦ φ x.val) := by
    have ho : IsClosed (φ '' closure T) := (isClosed_closure.isCompact.image hφ).isClosed
    have hsub : range v ⊆ φ '' closure T := by
      rintro _ ⟨n, rfl⟩
      exact ⟨y n, subset_closure (mem_range_self _), hy n⟩
    intro f
    obtain ⟨z, hz, e⟩ := closure_minimal hsub ho (hv f)
    exact ⟨⟨z, hz⟩, e⟩
  let i : closure T → K := fun z ↦ z.val.val
  have hi : Continuous i := continuous_subtypeVal.comp continuous_subtypeVal
  have hin : Injective i := Subtype.val_injective.comp Subtype.val_injective
  choose s hs using fun a : OmegaOne ↦ hall (fun b ↦ decide (b ≤ a))
  have free : Free (i ∘ s) := by
    intro a
    let f (z : closure T) := φ z.val a
    have hf : Continuous f := (continuous_apply _).comp (hφ.comp continuous_subtypeVal)
    have he (b : OmegaOne) : f (s b) = decide (a ≤ b) := congrFun (hs b) a
    have c (b : Bool) := hi.isClosedMap _ (isClosed_eq hf (continuous_const (y := b)))
    refine (disjoint_left.mpr ?_).mono (closure_minimal ?_ (c false))
      (closure_minimal ?_ (c true))
    · rintro _ ⟨x, (h₀ : f x = false), rfl⟩ ⟨y, (h₁ : f y = true), e⟩
      obtain rfl := hin e
      exact Bool.false_ne_true (h₀.symm.trans h₁)
    · rintro _ ⟨b, hb, rfl⟩
      exact ⟨s b, (he b).trans (decide_eq_false (not_le_of_gt hb)), rfl⟩
    rintro _ ⟨b, hb, rfl⟩
    exact ⟨s b, (he b).trans (decide_eq_true hb), rfl⟩
  obtain ⟨d, hd, he⟩ := cuts free
  have ht : T.Countable := countable_range _
  obtain ⟨H, hh, sep⟩ := separating ch
    ((le_aleph0_iff_set_countable.mpr ht).trans aleph0_le_continuum)
    (fun x hx ↦ ⟨T, Subset.rfl, ht, hx⟩)
  exact reflect h i hi d hd (fun a ↦ {g | g (s a) ≠ g (s (succ a))})
    (fun _ ↦ isOpen_ne_fun (continuous_apply _) (continuous_apply _)) he H hh sep

private theorem tight (ch : continuum.{0} = aleph 1) (h : StarLindelofSpace (CpSpace K)) :
    CountablyTightSpace K := by
  by_contra hn
  obtain ⟨s, p, hs, hp⟩ :=
    ConvergentFreeSequence.exists_tendsto_freeSequence_of_not_countablyTight hn (no_cube ch h)
  exact no_convergent_free h hs hp

private theorem extent (ch : continuum.{0} = aleph 1) (h : StarLindelofSpace (CpSpace K))
    (D : Set (CpSpace K)) (hc : IsClosed D) (hd : IsDiscrete D) : D.Countable := by
  classical
  by_contra hn
  have hle : #OmegaOne ≤ #D := by
    rw [cardinal]
    exact aleph_one_le_iff.mpr (not_le.mp fun h' ↦ hn (le_aleph0_iff_set_countable.mp h'))
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hle
  let d : OmegaOne → CpSpace K := fun a ↦ (e a).val
  have hi : Injective d := Subtype.val_injective.comp e.injective
  have hsub : range d ⊆ D := range_subset_iff.mpr fun a ↦ (e a).property
  have need (a : OmegaOne) : ∃ F : Finset K, ∃ V : K → Set ℝ,
      (∀ x ∈ F, IsOpen (V x)) ∧ ∀ b, (∀ x ∈ F, (d b).val x ∈ V x) ↔ b = a := by
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ (e a).property
    obtain ⟨u, ho, rfl⟩ := isOpen_induced_iff.mp hu
    have hm : d a ∈ Subtype.val ⁻¹' u ∩ D := he.ge rfl
    obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp ho (d a).val hm.1
    refine ⟨F, V, fun x hx ↦ (hv x hx).1, fun b ↦ ⟨fun hb ↦ ?_, ?_⟩⟩
    · exact hi (he.le ⟨hs hb, (e b).property⟩)
    rintro rfl x hx
    exact (hv x hx).2
  choose F V ho he using need
  let T : Set K := ⋃ a, (F a : Set K)
  have ht : #T ≤ 𝔠 := by
    apply (mk_iUnion_le _).trans
    refine (mul_le_mul' ?_ (ciSup_le' fun a ↦ ?_)).trans (mul_eq_self aleph0_le_continuum).le
    · exact cardinal.le.trans aleph_one_le_continuum
    exact (le_aleph0_iff_set_countable.mpr (F a).countable_toSet).trans aleph0_le_continuum
  have : CompactSpace (closure T) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  obtain ⟨H, hh, sep⟩ := separating ch ht ((tight ch h).out T)
  let u (a : OmegaOne) (x : F a) : closure T :=
    ⟨x.val, subset_closure (mem_iUnion.mpr ⟨a, x.property⟩)⟩
  let W (a : OmegaOne) : Set (closure T → ℝ) :=
    ⋂ x : F a, {g | g (u a x) ∈ V a x.val}
  refine reflect h Subtype.val continuous_subtypeVal d
    (isClosed_of_subset_discrete_closed hsub hd hc) W ?_ ?_ H hh sep
  · exact fun a ↦ isOpen_iInter_of_finite fun x ↦
      (ho a x.val x.property).preimage (continuous_apply _)
  intro a b
  rw [← he a b]
  exact ⟨fun h x hx ↦ mem_iInter.mp h ⟨x, hx⟩,
    fun h ↦ mem_iInter.mpr fun x ↦ h x.val x.property⟩

/-- TBE-OP-0437 under the continuum hypothesis. -/
public theorem op0437 (ch : continuum.{0} = aleph 1) :
    QagtPartQ3.TkachukCompactCpStarCountableImpliesLindelofZfc := by
  intro X t hk h₂ h
  exact CpBaturov.lindelof (fun f : CpSpace X ↦ f.val) ⟨rfl⟩
    (fun f ↦ f.property) (extent ch h)

end TopologyByExample.OpenProblems.Resolved.CpStar
