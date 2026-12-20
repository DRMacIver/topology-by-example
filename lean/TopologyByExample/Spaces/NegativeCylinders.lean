/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.TsabanDSpace

/-!
# A T₁ non-D space with hereditarily Lindelöf finite powers

Use negative cylinders and cofinite deletions, building the family of supports in
ω₁ stages with continuum many candidates at each stage. Tsaban's approximation
lemma supplies converging sequences of tuples of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Negative

open Tsaban

private abbrev P := Ω × Set ℕ

private theorem exists_decode : ∃ d : Set ℕ → ℕ → P, Function.Surjective d := by
  have h : #(ℕ → P) ≤ #(Set ℕ) := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_set_nat]
    have hp : #P ≤ 𝔠 := by
      rw [mk_prod, lift_id, lift_id, card_Omega, mk_set_nat]
      exact (mul_le_mul_left aleph_one_le_continuum _).trans_eq
        (mul_eq_self aleph0_lt_continuum.le)
    exact (Cardinal.power_le_power_right hp).trans_eq continuum_power_aleph0
  obtain ⟨e⟩ := h
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

private def decode := exists_decode.choose
private def candidate (c : Set ℕ) := range (decode c)

/-- A candidate support at stage `a` consists of earlier points. At each earlier point,
a finite list of negative requirements cuts the candidate down to a finite set. -/
private def Good (a : Ω) (g : P → Set P) (A : Set P) : Prop :=
  (∀ q ∈ A, q.1 < a) ∧
  ∀ p : P, p.1 < a → ∃ B H : Finset P, (∀ j ∈ B, j ∉ g p) ∧
    ∀ q ∈ A, (∀ j ∈ B, j ∉ g q) → q ∈ H

private def step (a : Ω) (prev : ∀ b, b < a → Set ℕ → Set P) (c : Set ℕ) : Set P := by
  classical
  let g (p : P) := if h : p.1 < a then prev p.1 h p.2 else ∅
  exact if Good a g (candidate c) then candidate c else ∅

private def stage : Ω → Set ℕ → Set P := WellFoundedLT.fix step
private def x (p : P) := stage p.1 p.2

open Classical in
private theorem x_eq (p : P) : x p = if Good p.1 x (candidate p.2) then candidate p.2 else ∅ := by
  unfold x
  rw [show stage p.1 = step p.1 (fun b _ ↦ stage b) from WellFoundedLT.fix_eq ..]
  unfold step
  apply if_congr _ rfl rfl
  unfold Good
  refine and_congr_right fun ha ↦ forall_congr' fun q ↦ forall_congr' fun hq ↦ ?_
  refine exists_congr fun B ↦ exists_congr fun H ↦ ?_
  simp only [dite_eq_left hq]
  exact and_congr_right fun _ ↦ forall_congr' fun r ↦ forall_congr' fun hr ↦ by
    simp only [dite_eq_left (ha r hr)]

private theorem good (p : P) : Good p.1 x (x p) := by
  classical
  rw [show x p = _ from x_eq p]
  split
  · assumption
  exact ⟨by simp, fun _ _ ↦ ⟨∅, ∅, by simp⟩⟩

private theorem small (p : P) : (x p).Countable := by
  classical
  rw [x_eq]
  split
  · exact countable_range _
  exact countable_empty

private theorem appears {a : Ω} {A : Set P} (hc : A.Countable) (hn : A.Nonempty)
    (h : Good a x A) : ∃ p, x p = A := by
  classical
  obtain ⟨f, rfl⟩ := hc.exists_eq_range hn
  obtain ⟨c, rfl⟩ := (show Function.Surjective decode from exists_decode.choose_spec) f
  exact ⟨(a, c), by rw [x_eq]; exact ite_eq_left h⟩

private def basic (B H : Finset P) := {a : P | (∀ i ∈ B, i ∉ x a) ∧ a ∉ H}

@[instance_reducible]
private def topo : TopologicalSpace P where
  IsOpen U := ∀ a ∈ U, ∃ B H, a ∈ basic B H ∧ basic B H ⊆ U
  isOpen_univ a _ := ⟨∅, ∅, by simp [basic], subset_univ _⟩
  isOpen_sUnion S hs a h := by
    obtain ⟨U, hu, ha⟩ := mem_sUnion.mp h
    obtain ⟨B, H, hm, ht⟩ := hs U hu a ha
    exact ⟨B, H, hm, ht.trans (subset_sUnion_of_mem hu)⟩
  isOpen_inter U V hu hv a h := by
    obtain ⟨B, H, hm, ht⟩ := hu a h.1
    obtain ⟨C, G, hn, hs⟩ := hv a h.2
    refine ⟨B ∪ C, H ∪ G, ?_, ?_⟩
    · simp only [basic, mem_ofPred_eq, Finset.mem_union, not_or] at hm hn ⊢
      exact ⟨fun i hi ↦ hi.elim (hm.1 i) (hn.1 i), hm.2, hn.2⟩
    intro i hi
    simp only [basic, mem_ofPred_eq, Finset.mem_union, not_or] at hi
    exact ⟨ht ⟨fun j hj ↦ hi.1 j (.inl hj), hi.2.1⟩, hs ⟨fun j hj ↦ hi.1 j (.inr hj), hi.2.2⟩⟩

/-- Encode the union of ω₁ countable supports into ω₁ before applying approximation. -/
private theorem approx {V : Type} (F : Ω → Set V) (hc : ∀ a, (F a).Countable)
    {T : Set Ω} (ht : ¬ T.Countable) :
    ∃ a ∈ T, ∃ s : ℕ → Ω, Function.Injective s ∧ (∀ n, s n ∈ T) ∧
      ∀ v ∉ F a, ∀ᶠ n in atTop, v ∉ F (s n) := by
  classical
  let J := ⋃ i, F i
  have hJ : #J ≤ #Ω := by
    rw [card_Omega]
    refine mk_iUnion_le_sum_mk.trans ((sum_le_sum _ (fun _ ↦ ℵ₁) fun i ↦ ?_).trans ?_)
    · exact (le_aleph0_iff_set_countable.mpr (hc i)).trans aleph0_lt_aleph_one.le
    simp only [Cardinal.sum_const, lift_id, card_Omega, mul_eq_self aleph0_lt_aleph_one.le]
    exact le_rfl
  obtain ⟨e⟩ := hJ
  let A (a : Ω) := e '' (Subtype.val ⁻¹' F a)
  let y (a : Ω) : Cantor := fun j ↦ decide (j ∈ A a)
  have he (a : Ω) (v : J) : y a (e v) = true ↔ v.val ∈ F a := by
    simp [y, A]
  have hy (a : Ω) : (support (y a)).Countable := by
    have hs : support (y a) = A a := by ext; simp [support, y]
    rw [hs]
    exact ((hc a).preimage Subtype.val_injective).image _
  let g (a : Ω) (_ : Fin 1) := a
  obtain ⟨d, _, hh⟩ := exists_approx_ordinal (by decide : 0 < 1) (g '' T) y hy ⊥
  obtain ⟨a, ha, hd⟩ : ∃ a ∈ T, d ≤ a := by
    by_contra! h
    exact ht ((OmegaOne.countable_Iio d).mono fun i hi ↦ h i hi)
  obtain ⟨u, hu, hm, hv⟩ := hh (g a) (mem_image_of_mem _ ha) (fun h ↦ hd.not_gt (h 0))
  choose s hs hg using fun n ↦ (hm n).1
  refine ⟨a, ha, s, fun i j h ↦ hu (by rw [← hg i, ← hg j, h]), hs, ?_⟩
  intro v h
  by_cases hj : v ∈ J
  · let w : J := ⟨v, hj⟩
    have hw : trunc d (y a) (e w) = false := by
      have h' : y a (e w) ≠ true := (he a w).not.mpr h
      simp [trunc, Bool.eq_false_iff.mpr h']
    have hh' := tendsto_pi_nhds.mp (hv 0) (e w)
    rw [nhds_discrete, tendsto_pure] at hh'
    filter_upwards [hh'] with n hn hv'
    rw [← hg n] at hn
    exact Bool.noConfusion (((he (s n) w).mpr hv').symm.trans (hn.trans hw))
  exact Eventually.of_forall fun n h ↦ hj (mem_iUnion.mpr ⟨s n, h⟩)

/-- A sequence converging to a lower stage eventually avoids the support at `q`.
The same is immediate if every term has rank at least that of `q`. -/
private theorem avoid (p q : P) (u : ℕ → P) (hi : Function.Injective u)
    (ht : ∀ j ∉ x p, ∀ᶠ n in atTop, j ∉ x (u n))
    (hr : p.1 < q.1 ∨ (∀ n, q.1 ≤ (u n).1)) :
    ∀ᶠ n in atTop, u n ∉ x q ∧ q ≠ u n := by
  have ne : ∀ᶠ n in atTop, q ≠ u n := by
    have h' := hi.tendsto_cofinite.eventually (finite_singleton q).eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at h'
    exact h'.mono fun _ hh he ↦ hh he.symm
  refine Filter.Eventually.and ?_ ne
  rcases hr with h | h
  · obtain ⟨B, H, hb, hh⟩ := (good q).2 p h
    have ev : ∀ᶠ n in atTop, ∀ j ∈ B, j ∉ x (u n) :=
      (eventually_all_finite B.finite_toSet).mpr fun j hj ↦ ht j (hb j hj)
    have he := hi.tendsto_cofinite.eventually H.finite_toSet.eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at he
    filter_upwards [ev, he] with n hn he' hq
    exact he' (hh _ hq hn)
  exact Eventually.of_forall fun n hn ↦ (h n).not_gt ((good q).1 _ hn)

/-- Against finitely many tuple coordinates, find an earlier petal missed by them all. -/
private theorem petalsFixed {m k : ℕ} (z : Ω → Fin m → P)
    (f : Ω → Fin k → P) {T : Set Ω} (ht : ¬ T.Countable)
    (hd : ∀ j, InjOn (fun a ↦ f a j) T) :
    ∃ a ∈ T, ∃ c ∈ T, a < c ∧ ∀ i j, f a j ∉ x (z c i) ∧ z c i ≠ f a j := by
  classical
  have hne : (atTop ⊓ 𝓟 T : Filter Ω).NeBot := by
    rw [inf_principal_neBot_iff]
    intro U hu
    obtain ⟨a, ha⟩ := mem_atTop_sets.mp hu
    by_contra! h
    exact ht ((OmegaOne.countable_Iic a).mono fun y hy ↦ le_of_not_ge fun hh ↦
      (show y ∉ U ∩ T by simp [h]) ⟨ha y hh, hy⟩)
  let u := Ultrafilter.of (atTop ⊓ 𝓟 T : Filter Ω)
  have hu : (u : Filter Ω) ≤ atTop ⊓ 𝓟 T := Ultrafilter.of_le _
  -- For each petal slot, compare its rank with the ranks in a typical later tuple.
  let high (a : Ω) (i : Fin m) (j : Fin k) :=
    ∀ᶠ c in (u : Filter Ω), (f a j).1 < (z c i).1
  let label (a : Ω) (i : Fin m) (j : Fin k) := decide (high a i j)
  have hsmall : #(Fin m → Fin k → Bool) < ℵ₁ := mk_le_aleph0.trans_lt aleph0_lt_aleph_one
  have hcard := lt_aleph_one_iff.mp.mt (le_aleph0_iff_set_countable.mp.mt ht)
  obtain ⟨b, hb⟩ := Morita.exists_fiber_card_le isRegular_aleph_one
    (le_of_not_gt hcard) label hsmall
  let A := T ∩ label ⁻¹' {b}
  have ha : ¬ A.Countable := fun h ↦ (aleph0_lt_aleph_one.trans_le hb).not_ge
    (le_aleph0_iff_set_countable.mpr h)
  let F (a : Ω) := {v : Fin k × P | v.2 ∈ x (f a v.1)}
  have hf (a : Ω) : (F a).Countable := by
    refine (countable_iUnion fun j ↦ (small (f a j)).image (Prod.mk j)).mono ?_
    exact fun v h ↦ mem_iUnion.mpr ⟨v.1, v.2, h, rfl⟩
  obtain ⟨a, hm, s, hs, hsa, hv⟩ := approx F hf ha
  -- In the low case it suffices to compare with the least rank along the sequence.
  -- Thus we need only finitely many conditions from the ultrafilter.
  have rank (i : Fin m) (j : Fin k) :
      ∀ᶠ c in (u : Filter Ω), (f a j).1 < (z c i).1 ∨
        ∀ n, (z c i).1 ≤ (f (s n) j).1 := by
    by_cases h : high a i j
    · exact h.mono fun _ hh ↦ Or.inl hh
    obtain ⟨_, ⟨n, rfl⟩, hmin⟩ := wellFounded_lt.has_min _
      (range_nonempty fun n ↦ (f (s n) j).1)
    have hn : ¬ high (s n) i j := by
      have he := congrFun (congrFun ((show label a = b from hm.2).trans
        (show label (s n) = b from (hsa n).2).symm) i) j
      simpa [label, h] using he
    unfold high at hn
    push Not at hn
    exact hn.mono fun _ hh ↦ Or.inr fun l ↦ hh.trans (le_of_not_gt (hmin _ (mem_range_self l)))
  obtain ⟨l, hl⟩ := OmegaOne.bddAbove_of_countable (countable_range s)
  have huT : ∀ᶠ c in (u : Filter Ω), c ∈ T := (hu.trans inf_le_right) (mem_principal_self T)
  obtain ⟨c, hc, hlc, hr⟩ := (huT.and (((eventually_gt_atTop l).filter_mono
    (hu.trans inf_le_left)).and (eventually_all.mpr fun i ↦ eventually_all.mpr (rank i)))).exists
  have ev (i : Fin m) (j : Fin k) :
      ∀ᶠ n in atTop, f (s n) j ∉ x (z c i) ∧ z c i ≠ f (s n) j :=
    avoid (f a j) (z c i) (fun n ↦ f (s n) j)
      (fun n l h ↦ hs (hd j (hsa n).1 (hsa l).1 h))
      (fun p hp ↦ hv (j, p) hp) (hr i j)
  obtain ⟨n, hn⟩ := (eventually_all.mpr fun i ↦ eventually_all.mpr (ev i)).exists
  exact ⟨s n, (hsa n).1, c, hc, lt_of_le_of_lt (hl (mem_range_self n)) hlc, hn⟩

private theorem petals {m : ℕ} (z : Ω → Fin m → P)
    (S : Ω → Finset P) {T : Set Ω} (ht : ¬ T.Countable)
    (hd : T.Pairwise (fun a b ↦ Disjoint (S a) (S b))) :
    ∃ a ∈ T, ∃ c ∈ T, a < c ∧ ∀ i, ∀ t ∈ S a, t ∉ x (z c i) ∧ z c i ≠ t := by
  classical
  have hcard := lt_aleph_one_iff.mp.mt (le_aleph0_iff_set_countable.mp.mt ht)
  obtain ⟨k, hk⟩ := Morita.exists_fiber_card_le isRegular_aleph_one
    (le_of_not_gt hcard) (fun a ↦ (S a).card) (by rw [mk_nat]; exact aleph0_lt_aleph_one)
  let A := T ∩ (fun a ↦ (S a).card) ⁻¹' {k}
  have ha : ¬ A.Countable := fun h ↦ (aleph0_lt_aleph_one.trans_le hk).not_ge
    (le_aleph0_iff_set_countable.mpr h)
  let e (a) (h : a ∈ A) := (S a).equivFinOfCardEq (show (S a).card = k from h.2)
  let f (a) (i : Fin k) := if h : a ∈ A then ((e a h).symm i).val else (⊥, ∅)
  have hf (a) (h : a ∈ A) (i : Fin k) : f a i ∈ S a := by
    simp only [f, dite_eq_left h]
    exact ((e a h).symm i).property
  have hi (i) : InjOn (fun a ↦ f a i) A := by
    intro a h b h' he
    by_contra hn
    exact Finset.disjoint_left.mp (hd h.1 h'.1 hn) (hf a h i) (by
      rw [show f a i = f b i from he]; exact hf b h' i)
  obtain ⟨a, ha, c, hc, hac, hp⟩ := petalsFixed z f ha hi
  refine ⟨a, ha.1, c, hc.1, hac, fun i t ht ↦ ?_⟩
  simpa only [f, dite_eq_left ha, Equiv.symm_apply_apply] using hp i (e a ha ⟨t, ht⟩)

/-- Thin the boxes to a Δ-system with identical requirements on its root. -/
private theorem basicPair {m : ℕ} (z : Ω → Fin m → P)
    (B H : Ω → Fin m → Finset P) (hh : ∀ a i, z a i ∈ basic (B a i) (H a i)) :
    ∃ a c, a < c ∧ ∀ i, z c i ∈ basic (B a i) (H a i) := by
  classical
  let S (a) := Finset.univ.biUnion fun i ↦ B a i ∪ H a i
  have hΩcard : ℵ₁ ≤ #(Set.univ : Set Ω) := by rw [mk_univ, card_Omega]
  obtain ⟨T, -, hTcard, R, _, hTdisj⟩ :=
    Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one hΩcard S
  let label (a) (i : Fin m) (r : R) := (decide (r.val ∈ B a i), decide (r.val ∈ H a i))
  have hsmall : #(Fin m → R → Bool × Bool) < ℵ₁ := mk_le_aleph0.trans_lt aleph0_lt_aleph_one
  obtain ⟨f, hf⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hTcard label hsmall
  let A := T ∩ label ⁻¹' {f}
  have ha : ¬ A.Countable := fun h ↦ (aleph0_lt_aleph_one.trans_le hf).not_ge
    (le_aleph0_iff_set_countable.mpr h)
  obtain ⟨a, ha, c, hc, hac, hpair⟩ :=
    petals z (fun a ↦ S a \ R) ha (fun _ h _ h' hne ↦ hTdisj h.1 h'.1 hne)
  refine ⟨a, c, hac, fun i ↦ ?_⟩
  have he (r : R) : label a i r = label c i r :=
    congrFun (congrFun ((show label a = f from ha.2).trans (show label c = f from hc.2).symm) i) r
  constructor
  · intro j hj
    by_cases h : j ∈ R
    · apply (hh c i).1
      have he' := congrArg Prod.fst (he ⟨j, h⟩)
      simpa [label, hj] using he'
    exact (hpair i j (Finset.mem_sdiff.mpr ⟨Finset.mem_biUnion.mpr
      ⟨i, Finset.mem_univ _, Finset.mem_union_left _ hj⟩, h⟩)).1
  intro hj
  by_cases h : z c i ∈ R
  · apply (hh c i).2
    have he' := congrArg Prod.snd (he ⟨z c i, h⟩)
    simpa [label, hj] using he'
  exact (hpair i _ (Finset.mem_sdiff.mpr ⟨Finset.mem_biUnion.mpr
    ⟨i, Finset.mem_univ _, Finset.mem_union_right _ hj⟩, h⟩)).2 rfl

private theorem power (m : ℕ) : letI := topo; HereditarilyLindelofSpace (Fin m → P) := by
  let := topo
  refine OpenProblems.Solutions.MooreLSpace.hereditarilyLindelofSpace_of_forall_not_rightSeparated
    isTopologicalBasis_opens ?_
  intro z U ho hm
  have aux (a) : ∃ B H : Fin m → Finset P, (∀ i, z a i ∈ basic (B i) (H i)) ∧
      ∀ y : Fin m → P, (∀ i, y i ∈ basic (B i) (H i)) → y ∈ U a := by
    obtain ⟨S, v, hv, hsub⟩ := isOpen_pi_iff.mp (show IsOpen (U a) from ho a) _ (hm a)
    have h (i) : ∃ B H, z a i ∈ basic B H ∧ (i ∈ S → basic B H ⊆ v i) := by
      by_cases h : i ∈ S
      · obtain ⟨B, H, hx, hs⟩ := (hv i h).1 _ (hv i h).2
        exact ⟨B, H, hx, fun _ ↦ hs⟩
      exact ⟨∅, ∅, by simp [basic], fun hh ↦ (h hh).elim⟩
    choose B H hb hh using h
    exact ⟨B, H, hb, fun y hy ↦ hsub fun i hi ↦ hh i hi (hy i)⟩
  choose B H hb hh using aux
  obtain ⟨a, c, hac, h⟩ := basicPair z B H hb
  exact ⟨a, c, hac, hh a _ h⟩

private theorem t1 : letI := topo; T1Space P := by
  let := topo
  constructor
  intro a
  rw [← isOpen_compl_iff]
  intro b h
  exact ⟨∅, {a}, by simpa [basic] using h, by simp [basic]⟩

/-- Every countable closed discrete set occurs as a support, so its assigned
negative cylinders miss the corresponding point. -/
private theorem nonD : letI := topo; LindelofSpace P → ¬ VanDouwenDSpace P := by
  classical
  let := topo
  intro hl hd
  obtain ⟨A, hclosed, hdisc, hcov⟩ := hd (fun a ↦ basic {a} ∅)
    (fun a ↦ ⟨by
      have h : a ∉ x a := fun ha ↦ lt_irrefl _ ((good a).1 a ha)
      simpa [basic] using h, fun _ hh ↦ ⟨_, _, hh, subset_rfl⟩⟩)
  have hc : A.Countable := hclosed.isLindelof.countable_of_isDiscrete hdisc
  obtain ⟨l, hl⟩ := OmegaOne.bddAbove_of_countable (hc.image Prod.fst)
  have cover (p : P) : ∃ a ∈ A, a ∉ x p := by
    have hh : p ∈ ⋃ a ∈ A, basic {a} ∅ := by rw [hcov]; exact mem_univ _
    obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp hh
    exact ⟨i, hi, hh.1 _ (Finset.mem_singleton_self _)⟩
  have hy : Good (Order.succ l) x A := by
    refine ⟨fun i hi ↦ (hl (mem_image_of_mem _ hi)).trans_lt (Order.lt_succ l), ?_⟩
    intro p _
    obtain ⟨V, hv, hp, hmiss⟩ :
        ∃ V : Set P, IsOpen V ∧ p ∈ V ∧ ∀ z ∈ V, z ∈ A → z = p := by
      by_cases h : p ∈ A
      · obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hdisc p h
        exact ⟨V, hv, ((Set.ext_iff.mp he p).mpr (mem_singleton p)).1,
          fun z hz ha ↦ (Set.ext_iff.mp he z).mp ⟨hz, ha⟩⟩
      exact ⟨Aᶜ, hclosed.isOpen_compl, h, fun _ h ha ↦ (h ha).elim⟩
    obtain ⟨B, H, hm, hs⟩ := hv p hp
    refine ⟨B, insert p H, hm.1, fun q hq he ↦ Finset.mem_insert.mpr ?_⟩
    exact or_iff_not_imp_left.mpr fun hn ↦ by_contra fun hh ↦ hn (hmiss _ (hs ⟨he, hh⟩) hq)
  obtain ⟨p, hp⟩ := appears hc (by obtain ⟨a, ha, _⟩ := cover (⊥, ∅); exact ⟨a, ha⟩) hy
  obtain ⟨a, ha, hn⟩ := cover p
  exact hn (hp.symm ▸ ha)

/-- There is a T₁ space with hereditarily Lindelöf finite powers which fails to be a D-space. -/
public theorem exists_nonD :
    ∃ (X : Type) (_ : TopologicalSpace X),
      (∀ m : ℕ, HereditarilyLindelofSpace (Fin m → X)) ∧ T1Space X ∧ ¬ VanDouwenDSpace X := by
  let := topo
  have := power 1
  exact ⟨P, topo, power, t1, nonD (LindelofSpace.of_continuous_surjective
    (continuous_apply (0 : Fin 1)) (fun z ↦ ⟨fun _ ↦ z, rfl⟩))⟩

end TopologyByExample.Negative
