/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.TorontoStudyFibres
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.Perfect

/-!
# A locally countable refinement of the Cantor topology

The points of the Cantor set are divided into countably many levels. Some points of positive level
have a sequence of points of the previous level converging to them, in such a way that every
uncountable set contains the sequence of some point. The neighbourhoods of a point consist of the
point and of neighbourhoods of the terms of a tail of its sequence. The resulting space is regular,
first countable and locally countable, its levels are discrete, and no uncountable subset is closed
and discrete. It follows that the space is `ℵ`-preparacompact and weakly submetacompact, but not
paracompact.

A space with these properties was constructed by E. K. van Douwen and H. H. Wicke, *A real, weird
topology on the reals*, Houston J. Math. 3 (1977), 141–152; S. W. Davis and J. C. Smith, *The
paracompactness of preparacompact spaces*, Topology Proc. 4 (1979), 345–360, noted that it answers
the question treated here. The construction below is a variant in the same spirit.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.WeirdReals

/-- The points. -/
@[expose] def Pt : Type := ℕ → Bool

/-- The points that agree with `x` below `n`. -/
@[expose] def cyl (x : Pt) (n : ℕ) : Set Pt := {y | ∀ i < n, y i = x i}

/-- Levels and sequences. -/
structure Data where
  /-- The level of a point. -/
  lev : Pt → ℕ
  /-- The points that have a sequence. -/
  att : Set Pt
  /-- The sequence of a point. -/
  s : Pt → ℕ → Pt
  mem_cyl : ∀ x ∈ att, ∀ k, s x k ∈ cyl x k
  lev_s : ∀ x ∈ att, ∀ k, lev (s x k) + 1 = lev x
  exists_att : ∀ A : Set Pt, ¬ A.Countable → ∃ x ∈ att, ∀ k, s x k ∈ A

private theorem mk_index : #((ℕ → ℕ → Bool) × ℕ) = 𝔠 := by simp

theorem exists_data : Nonempty Data := by
  classical
  let S : (ℕ → ℕ → Bool) × ℕ → Set (ℕ → Bool) := fun p =>
    if (closure (range p.1)).Countable then Set.univ else closure (range p.1)
  have hS : ∀ p, #((ℕ → ℕ → Bool) × ℕ) ≤ #(S p) := by
    intro p
    rw [mk_index]
    by_cases h : (closure (range p.1)).Countable
    · rw [show S p = Set.univ from ite_eq_left h]
      simp
    · rw [show S p = closure (range p.1) from ite_eq_right h]
      have : PolishSpace (ℕ → Bool) := {}
      obtain ⟨g, hg, -, hgi⟩ := isClosed_closure.exists_nat_bool_injection_of_not_countable h
      calc 𝔠 = #(ℕ → Bool) := by simp
        _ ≤ _ := mk_le_of_injective (f := fun x => (⟨g x, hg (mem_range_self x)⟩ :
          closure (range p.1))) fun x y h => hgi (Subtype.mk.inj h)
  obtain ⟨f, hf, hfS⟩ := TorontoStudy.distinct_choices S hS
  let lev : (ℕ → Bool) → ℕ := fun x => if h : ∃ p, f p = x then h.choose.2 + 1 else 0
  have hlev : ∀ p, lev (f p) = p.2 + 1 := fun p => by
    have h : ∃ q, f q = f p := ⟨p, rfl⟩
    have h1 : lev (f p) = h.choose.2 + 1 := dite_eq_left h
    rw [h1, hf h.choose_spec]
  let att : Set (ℕ → Bool) := {x | ∃ p, f p = x ∧ ¬ (closure (range p.1)).Countable ∧
    ∀ i, lev (p.1 i) = p.2}
  have hs : ∀ x : ℕ → Bool, ∀ k, ∃ y, ∀ p, f p = x → ¬ (closure (range p.1)).Countable →
      y ∈ range p.1 ∧ ∀ i < k, y i = x i := by
    intro x k
    by_cases h : ∃ p, f p = x ∧ ¬ (closure (range p.1)).Countable
    · obtain ⟨p, hp, hc⟩ := h
      have h1 := hfS p
      rw [hp, show S p = closure (range p.1) from ite_eq_right hc] at h1
      have hO : IsOpen {y : ℕ → Bool | ∀ i < k, y i = x i} := by
        have : {y : ℕ → Bool | ∀ i < k, y i = x i} =
            ⋂ i ∈ Iio k, (fun y : ℕ → Bool => y i) ⁻¹' {x i} := by
          ext
          simp
        rw [this]
        exact (finite_Iio k).isOpen_biInter fun i _ =>
          (isOpen_discrete ({x i} : Set Bool)).preimage (continuous_apply i)
      obtain ⟨y, hy, hyp⟩ := mem_closure_iff.1 h1 _ hO fun _ _ => rfl
      refine ⟨y, fun q hq _ => ?_⟩
      rw [hf (hq.trans hp.symm)]
      exact ⟨hyp, hy⟩
    · exact ⟨x, fun p hp hc => absurd ⟨p, hp, hc⟩ h⟩
  choose s hs using hs
  refine ⟨⟨lev, att, s, ?_, ?_, ?_⟩⟩
  · rintro x ⟨p, hp, hc, -⟩ k
    exact (hs x k p hp hc).2
  · rintro x ⟨p, hp, hc, hl⟩ k
    obtain ⟨i, hi⟩ := (hs x k p hp hc).1
    rw [← hi, hl i, ← hp, hlev]
  · intro (A : Set (ℕ → Bool)) hA
    have hn : ∃ n, ¬ (A ∩ lev ⁻¹' {n}).Countable := by
      by_contra hne
      push Not at hne
      have h1 : A ⊆ ⋃ n, A ∩ lev ⁻¹' {n} := fun x hx => mem_iUnion.2 ⟨lev x, hx, rfl⟩
      exact hA ((countable_iUnion hne).mono h1)
    obtain ⟨n, hn⟩ := hn
    obtain ⟨C, hC, hCA, hAC⟩ :=
      TopologicalSpace.exists_countable_dense_subset (A ∩ lev ⁻¹' {n})
    have hCne : C.Nonempty := by
      rw [← ne_empty_iff_nonempty]
      rintro rfl
      rw [closure_empty] at hAC
      exact hn (countable_empty.mono hAC)
    obtain ⟨c, rfl⟩ := hC.exists_eq_range hCne
    have hc : ¬ (closure (range c)).Countable := fun h => hn (h.mono hAC)
    refine ⟨f (c, n), ⟨(c, n), rfl, hc, fun i => (hCA (mem_range_self i)).2⟩, fun k => ?_⟩
    exact (hCA (hs _ k (c, n) rfl hc).1).1

variable (𝒟 : Data)

/-- The basic neighbourhoods. The set around the term `s x k` of the sequence of `x` is contained in
the set of points that agree with `x` below `k`. -/
inductive In : Pt → ℕ → Pt → Prop
  | self (x : Pt) (m : ℕ) : In x m x
  | step (x : Pt) (m k : ℕ) (y : Pt) : x ∈ 𝒟.att → m ≤ k → In (𝒟.s x k) k y → In x m y

variable {𝒟}

theorem In.mono {x y : Pt} {l m : ℕ} (h : In 𝒟 x m y) (hlm : l ≤ m) : In 𝒟 x l y := by
  cases h with
  | self => exact .self _ _
  | step _ _ k _ hx hmk h => exact .step _ _ k _ hx (hlm.trans hmk) h

theorem In.mem_cyl {x y : Pt} {m : ℕ} (h : In 𝒟 x m y) : y ∈ cyl x m := by
  induction h with
  | self => exact fun _ _ => rfl
  | step x m k y hx hmk _ ih =>
    exact fun i hi => (ih i (hi.trans_le hmk)).trans (𝒟.mem_cyl x hx k i (hi.trans_le hmk))

theorem In.lev_le {x y : Pt} {m : ℕ} (h : In 𝒟 x m y) : 𝒟.lev y ≤ 𝒟.lev x ∧
    (𝒟.lev y = 𝒟.lev x → y = x) := by
  induction h with
  | self => exact ⟨le_rfl, fun _ => rfl⟩
  | step x m k y hx _ _ ih =>
    have := 𝒟.lev_s x hx k
    exact ⟨by omega, fun h => by omega⟩

theorem countable_nhd (x : Pt) (m : ℕ) : {y | In 𝒟 x m y}.Countable := by
  induction h : 𝒟.lev x using Nat.strong_induction_on generalizing x m with
  | _ n ih =>
    by_cases hx : x ∈ 𝒟.att
    · have hsub : {y | In 𝒟 x m y} ⊆ {x} ∪ ⋃ k, {y | In 𝒟 (𝒟.s x k) k y} := by
        intro y hy
        cases hy with
        | self => exact Or.inl rfl
        | step _ _ k _ _ _ h => exact Or.inr (mem_iUnion.2 ⟨k, h⟩)
      refine ((countable_singleton x).union (countable_iUnion fun k => ?_)).mono hsub
      exact ih _ (by have := 𝒟.lev_s x hx k; omega) _ _ rfl
    · refine (countable_singleton x).mono fun y hy => ?_
      cases hy with
      | self => rfl
      | step _ _ _ _ h _ _ => exact absurd h hx

/-- Two points have disjoint neighbourhoods, one of which is given. -/
theorem exists_disjoint (x : Pt) (m : ℕ) (y : Pt) (hy : ¬ In 𝒟 x m y) :
    ∃ l, ∀ z, In 𝒟 y l z → ¬ In 𝒟 x m z := by
  induction h : 𝒟.lev x using Nat.strong_induction_on generalizing x m with
  | _ n ih =>
    have hxy : x ≠ y := fun h => hy (h ▸ .self _ _)
    obtain ⟨N, hN⟩ := Function.ne_iff.1 hxy
    have hcyl : ∀ z, z ∈ cyl y (N + 1) → z ∉ cyl x (N + 1) := fun z h1 h2 =>
      hN ((h2 N (Nat.lt_succ_self N)).symm.trans (h1 N (Nat.lt_succ_self N)))
    have h1 : ∀ k, ∃ l, x ∈ 𝒟.att → m ≤ k → ∀ z, In 𝒟 y l z → ¬ In 𝒟 (𝒟.s x k) k z := by
      intro k
      by_cases hx : x ∈ 𝒟.att ∧ m ≤ k
      · obtain ⟨l, hl⟩ := ih _ (by have := 𝒟.lev_s x hx.1 k; omega) (𝒟.s x k) k
          (fun h => hy (.step _ _ k _ hx.1 hx.2 h)) rfl
        exact ⟨l, fun _ _ => hl⟩
      · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ hx⟩
    choose l hl using h1
    refine ⟨max (N + 1) ((Finset.range (N + 1)).sup l), fun z hz hxz => ?_⟩
    have hzy := (hz.mono (le_max_left _ _)).mem_cyl
    cases hxz with
    | self => exact hcyl _ hzy fun _ _ => rfl
    | step _ _ k _ hx hmk h =>
      by_cases hk : k < N + 1
      · refine hl k hx hmk z (hz.mono ?_) h
        exact (Finset.le_sup (f := l) (Finset.mem_range.2 hk)).trans (le_max_right _ _)
      · exact hcyl _ hzy ((In.step x k k z hx le_rfl h).mono (not_lt.1 hk)).mem_cyl

variable (𝒟)

/-- The space. -/
@[expose, nolint unusedArguments] def Space (_ : Data) : Type := Pt

instance : TopologicalSpace (Space 𝒟) where
  IsOpen U := ∀ x ∈ U, ∃ m, ∀ y, In 𝒟 x m y → y ∈ U
  isOpen_univ _ _ := ⟨0, fun _ _ => trivial⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨l, h1⟩ := hU x hx.1
    obtain ⟨m, h2⟩ := hV x hx.2
    exact ⟨max l m, fun y hy =>
      ⟨h1 y (hy.mono (le_max_left _ _)), h2 y (hy.mono (le_max_right _ _))⟩⟩
  isOpen_sUnion 𝒰 h𝒰 x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨m, h⟩ := h𝒰 U hU x hxU
    exact ⟨m, fun y hy => ⟨U, hU, h y hy⟩⟩

variable {𝒟}

/-- A basic neighbourhood. -/
@[expose] def nhd (x : Space 𝒟) (m : ℕ) : Set (Space 𝒟) := {y | In 𝒟 x m y}

theorem isOpen_nhd (x : Space 𝒟) (m : ℕ) : IsOpen (nhd x m) := by
  intro y hy
  change In 𝒟 x m y at hy
  induction hy with
  | self x m => exact ⟨m, fun _ h => h⟩
  | step x m k y hx hmk _ ih =>
    obtain ⟨l, hl⟩ := ih
    exact ⟨l, fun z hz => In.step _ _ k _ hx hmk (hl z hz)⟩

theorem mem_nhd (x : Space 𝒟) (m : ℕ) : x ∈ nhd x m := In.self _ _

theorem exists_nhd_subset {x : Space 𝒟} {U : Set (Space 𝒟)} (hU : U ∈ 𝓝 x) : ∃ m, nhd x m ⊆ U := by
  obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.1 hU
  obtain ⟨m, hm⟩ := hV x hx
  exact ⟨m, fun y hy => hVU (hm y hy)⟩

theorem isClosed_nhd (x : Space 𝒟) (m : ℕ) : IsClosed (nhd x m) := by
  rw [← isOpen_compl_iff]
  exact fun y hy => exists_disjoint x m y hy

instance : T1Space (Space 𝒟) := by
  refine ⟨fun x => ?_⟩
  rw [← isOpen_compl_iff]
  intro y hy
  obtain ⟨N, hN⟩ := Function.ne_iff.1 (show (y : Pt) ≠ x from hy)
  refine ⟨N + 1, fun z hz h => hN ?_⟩
  obtain rfl : z = x := h
  exact (hz.mem_cyl N (Nat.lt_succ_self N)).symm

instance : RegularSpace (Space 𝒟) := by
  refine .of_exists_mem_nhds_isClosed_subset fun x U hU => ?_
  obtain ⟨m, hm⟩ := exists_nhd_subset hU
  exact ⟨_, (isOpen_nhd x m).mem_nhds (mem_nhd x m), isClosed_nhd x m, hm⟩

theorem exists_limit {A : Set (Space 𝒟)} (hA : ¬ A.Countable) : ∃ x, x ∈ closure (A \ {x}) := by
  obtain ⟨x, hx, hs⟩ := 𝒟.exists_att A hA
  refine ⟨x, mem_closure_iff_nhds.2 fun U hU => ?_⟩
  obtain ⟨m, hm⟩ := exists_nhd_subset hU
  refine ⟨𝒟.s x m, hm (In.step _ _ m _ hx le_rfl (.self _ _)), hs m, fun h => ?_⟩
  have h1 := 𝒟.lev_s x hx m
  rw [show 𝒟.s x m = x from h] at h1
  omega

open PearlTopologyProceedings1

theorem isQSpace : IsQSpace (Space 𝒟) := by
  refine fun x => ⟨nhd x, fun n => ⟨isOpen_nhd x n, mem_nhd x n⟩, fun y hy _ => ⟨x, ?_⟩⟩
  have : Tendsto y atTop (𝓝 x) := fun U hU => by
    obtain ⟨m, hm⟩ := exists_nhd_subset hU
    exact (eventually_ge_atTop m).mono fun n hn => hm (In.mono (hy n) hn)
  exact this.mapClusterPt

theorem isAlephPreparacompact : IsAlephPreparacompact (Space 𝒟) := by
  refine ⟨inferInstance, fun 𝒰 hO hc => ?_⟩
  have h : ∀ x : Space 𝒟, ∃ m, ∃ U ∈ 𝒰, nhd x m ⊆ U := fun x => by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.1 (hc.ge (mem_univ x))
    obtain ⟨m, hm⟩ := exists_nhd_subset ((hO U hU).mem_nhds hx)
    exact ⟨m, U, hU, hm⟩
  choose m h using h
  refine ⟨Space 𝒟, fun x => nhd x (m x), fun x => ⟨isOpen_nhd _ _, h x⟩,
    eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, mem_nhd _ _⟩, fun B p q hB _ _ hq _ => ?_⟩
  refine exists_limit fun hc => hB ?_
  have h1 : Countable (range q) := hc.to_subtype
  have h2 : Countable B := (rangeFactorization_injective.2 hq).countable
  exact B.to_countable

theorem isWeaklySubmetacompact : IsWeaklySubmetacompact (Space 𝒟) := by
  intro 𝒰 hO hc
  have h : ∀ x : Space 𝒟, ∃ m, ∃ U ∈ 𝒰, nhd x m ⊆ U := fun x => by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.1 (hc.ge (mem_univ x))
    obtain ⟨m, hm⟩ := exists_nhd_subset ((hO U hU).mem_nhds hx)
    exact ⟨m, U, hU, hm⟩
  choose m h using h
  refine ⟨fun n => (fun x => nhd x (m x)) '' {x : Space 𝒟 | 𝒟.lev x = n}, ?_, ?_, fun x => ?_⟩
  · rintro n _ ⟨x, -, rfl⟩
    exact ⟨isOpen_nhd _ _, h x⟩
  · exact eq_univ_of_forall fun x => mem_iUnion.2 ⟨𝒟.lev x, _, ⟨x, rfl, rfl⟩, mem_nhd _ _⟩
  · refine ⟨𝒟.lev x, ⟨_, ⟨x, rfl, rfl⟩, mem_nhd _ _⟩, (finite_singleton (nhd x (m x))).subset ?_⟩
    rintro _ ⟨⟨y, hy, rfl⟩, hxy⟩
    have := In.lev_le hxy
    rw [this.2 (Eq.symm hy)]
    rfl

theorem not_paracompactSpace : ¬ ParacompactSpace (Space 𝒟) := by
  intro hp
  obtain ⟨β, t, ht, hc, hf, hr⟩ := hp.locallyFinite_refinement (Space 𝒟) (fun x => nhd x 0)
    (fun x => isOpen_nhd x 0) (eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, mem_nhd x 0⟩)
  have hco : ∀ b, (t b).Countable := fun b => by
    obtain ⟨x, hx⟩ := hr b
    exact (countable_nhd x 0).mono hx
  let β' := {b // (t b).Nonempty}
  let a : β' → Space 𝒟 := fun b => b.property.some
  have ha : ∀ b, a b ∈ t b.val := fun b => b.property.some_mem
  by_cases hA : (range a).Countable
  · have h1 : ∀ x, (a ⁻¹' {x}).Finite := fun x =>
      ((hf.point_finite x).preimage (Subtype.val_injective.injOn)).subset fun b hb => by
        obtain rfl : a b = x := hb
        exact ha b
    have h2 : (Set.univ : Set β').Countable :=
      (hA.biUnion fun x _ => (h1 x).countable).mono fun b _ =>
        mem_iUnion₂.2 ⟨a b, mem_range_self b, rfl⟩
    have h3 : (Set.univ : Set (Space 𝒟)).Countable :=
      (h2.biUnion fun b _ => hco b.val).mono fun x _ => by
        obtain ⟨b, hb⟩ := mem_iUnion.1 (hc.ge (mem_univ x))
        exact mem_iUnion₂.2 ⟨⟨b, x, hb⟩, mem_univ _, hb⟩
    have h4 := Cardinal.mk_le_aleph0_iff.2 (countable_univ_iff.1 h3)
    have h5 : #(Space 𝒟) = 𝔠 := by simp [Space, Pt]
    rw [h5] at h4
    exact h4.not_gt aleph0_lt_continuum
  · obtain ⟨x, hx⟩ := exists_limit hA
    obtain ⟨N, hN, hfin⟩ := hf x
    have h1 : (N ∩ range a).Finite := by
      refine ((hfin.preimage (Subtype.val_injective.injOn)).image a).subset ?_
      rintro _ ⟨hy, b, rfl⟩
      exact ⟨b, ⟨a b, ha b, hy⟩, rfl⟩
    have h2 : ((N ∩ range a) \ {x})ᶜ ∈ 𝓝 x :=
      (h1.subset sdiff_subset).isClosed.isOpen_compl.mem_nhds fun h => h.2 rfl
    obtain ⟨y, hy, hyA, hyx⟩ := mem_closure_iff_nhds.1 hx _ (inter_mem hN h2)
    exact hy.2 ⟨⟨hy.1, hyA⟩, hyx⟩

/-- A regular `q`-space which is `ℵ`-preparacompact and weakly submetacompact need not be
paracompact. -/
theorem op3710 : ¬ PearlD02RegularQSpaceAlephPreparacompactWeakSub := by
  intro h
  obtain ⟨𝒟⟩ := exists_data
  exact not_paracompactSpace (𝒟 := 𝒟) (h (Space 𝒟) inferInstance inferInstance isQSpace
    isAlephPreparacompact isWeaklySubmetacompact)

end TopologyByExample.OpenProblems.Resolved.WeirdReals
