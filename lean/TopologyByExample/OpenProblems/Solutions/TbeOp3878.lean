/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Resolution of TBE-OP-3878

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Topology Filter Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3878

/-- Neighbourhoods in `J → ℝ` contain a box on finitely many coordinates. -/
lemma box_of_nhds {J : Type} (g : J → ℝ) {W : Set (J → ℝ)} (hW : W ∈ 𝓝 g) :
    ∃ L : Finset J, ∃ ε > 0, ∀ y : J → ℝ, (∀ j ∈ L, |y j - g j| < ε) → y ∈ W := by
  rw [nhds_pi, Filter.mem_pi'] at hW
  obtain ⟨I, t, ht, hsub⟩ := hW
  have : ∀ i, ∃ δ > 0, Metric.ball (g i) δ ⊆ t i := fun i => Metric.mem_nhds_iff.1 (ht i)
  choose δ hδ hball using this
  have hev : ∀ᶠ ε in 𝓝[>] (0:ℝ), ∀ i ∈ I, ε < δ i :=
    (Finset.eventually_all I).2 fun i _ => nhdsWithin_le_nhds (gt_mem_nhds (hδ i))
  obtain ⟨ε, hε, hεpos⟩ := (hev.and (self_mem_nhdsWithin (s := Ioi (0:ℝ)))).exists
  refine ⟨I, ε, hεpos, fun y hy => hsub fun i hi => hball i ?_⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact (hy i hi).trans (hε i hi)

/-- Continuity of a real function on a subspace of `J → ℝ` at a point, via finitely many
coordinates. -/
lemma loc_of_cont {J : Type} {P : (J → ℝ) → Prop} (φ : {f // P f} → ℝ) (hφ : Continuous φ)
    (z : {f // P f}) (ε : ℝ) (hε : 0 < ε) :
    ∃ L : Finset J, ∀ w : {f // P f}, (∀ j ∈ L, w.val j = z.val j) → |φ w - φ z| < ε := by
  have h : φ ⁻¹' Metric.ball (φ z) ε ∈ 𝓝 z := hφ.continuousAt (Metric.ball_mem_nhds _ hε)
  rw [mem_nhds_subtype] at h
  obtain ⟨u, hu, hus⟩ := h
  obtain ⟨L, δ, hδ, hL⟩ := box_of_nhds _ hu
  refine ⟨L, fun w hw => ?_⟩
  have : w ∈ φ ⁻¹' Metric.ball (φ z) ε := hus (hL _ fun j hj => by simp [hw j hj, hδ])
  simpa [Metric.mem_ball, Real.dist_eq] using this

lemma tests_countable {J : Type} {D : Set J} (hD : D.Countable) :
    {s : Finset (J × ℚ) | ∀ p ∈ s, p.1 ∈ D}.Countable := by
  have h := (Set.countable_ofPred_finite_subset (hD.prod (Set.countable_univ (α := ℚ)))).preimage
    (f := ((↑) : Finset (J × ℚ) → Set (J × ℚ))) Finset.coe_injective
  refine h.mono fun s hs => ?_
  exact ⟨s.finite_toSet, fun p hp => ⟨hs p hp, trivial⟩⟩

/-- The closing-off lemma. -/
lemma closing {J : Type} (w : Finset (J × ℚ) → ℕ → Set J) (hw : ∀ s n, (w s n).Countable) :
    ∃ C : Set J, C.Countable ∧
      ∀ s : Finset (J × ℚ), (∀ p ∈ s, p.1 ∈ C) → ∀ n, w s n ⊆ C := by
  let seq : ℕ → Set J := fun k => Nat.rec ∅
    (fun _ D => D ∪ ⋃ s ∈ {s : Finset (J × ℚ) | ∀ p ∈ s, p.1 ∈ D}, ⋃ n : ℕ, w s n) k
  have hseq0 : seq 0 = ∅ := rfl
  have hseqS : ∀ k, seq (k + 1) =
      seq k ∪ ⋃ s ∈ {s : Finset (J × ℚ) | ∀ p ∈ s, p.1 ∈ seq k}, ⋃ n : ℕ, w s n := fun k => rfl
  have hcount : ∀ k, (seq k).Countable := by
    intro k
    induction k with
    | zero => rw [hseq0]; exact Set.countable_empty
    | succ k ih =>
      rw [hseqS]
      exact ih.union ((tests_countable ih).biUnion fun s _ => Set.countable_iUnion fun n => hw s n)
  have hmono : Monotone seq := monotone_nat_of_le_succ fun k => by
    rw [hseqS]; exact Set.subset_union_left
  refine ⟨⋃ k, seq k, Set.countable_iUnion hcount, fun s hs n => ?_⟩
  have hfin : ∃ k, ∀ p ∈ s, p.1 ∈ seq k := by
    classical
    induction s using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert a s _ ih =>
      obtain ⟨k, hk⟩ := ih fun p hp => hs p (Finset.mem_insert_of_mem hp)
      obtain ⟨k', hk'⟩ := Set.mem_iUnion.1 (hs a (Finset.mem_insert_self a s))
      refine ⟨max k k', fun p hp => ?_⟩
      rcases Finset.mem_insert.1 hp with rfl | hp
      · exact hmono (le_max_right _ _) hk'
      · exact hmono (le_max_left _ _) (hk p hp)
  obtain ⟨k, hk⟩ := hfin
  intro j hj
  refine Set.mem_iUnion.2 ⟨k + 1, ?_⟩
  rw [hseqS]
  exact Or.inr (Set.mem_biUnion (x := s) hk (Set.mem_iUnion.2 ⟨n, hj⟩))

/-- `C_p(I | X)` for the Fortissimo space: functions constant off a countable set. -/
abbrev ZZ (I : Type) := {f : I → ℝ // ∃ c : ℝ, {i : I | f i ≠ c}.Countable}

/-- The `Σ`-product of real lines about `0`. -/
abbrev SS (J : Type) := {f : J → ℝ // {x : J | f x ≠ 0}.Countable}

lemma cmem {I : Type} (f : I → ℝ) (T : Set I) (hT : T.Countable) (h : ∀ i ∉ T, f i = 0) :
    ∃ c : ℝ, {i | f i ≠ c}.Countable :=
  ⟨0, hT.mono fun i hi => by by_contra h'; exact hi (h i h')⟩

/-- Part A: the space of functions constant off a countable set is not normal. -/
theorem not_normal {I : Type} (X1 X2 : Set I) (h1 : ¬ X1.Countable) (h2 : ¬ X2.Countable)
    (hd : Disjoint X1 X2) : ¬ NormalSpace (ZZ I) := by
  classical
  intro hN
  let F1 : Set (ZZ I) := {f | ∀ i ∈ X1, f.val i = 0}
  let F2 : Set (ZZ I) := {f | ∀ i ∈ X2, f.val i = 1}
  have hF1 : IsClosed F1 := by
    simp only [F1, Set.ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have hF2 : IsClosed F2 := by
    simp only [F2, Set.ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have hdis : Disjoint F1 F2 := by
    rw [Set.disjoint_left]
    intro f hf1 hf2
    obtain ⟨c, hc⟩ := f.property
    obtain ⟨i, hi1, hic⟩ : ∃ i ∈ X1, f.val i = c := by
      by_contra h; push Not at h; exact h1 (hc.mono fun i hi => h i hi)
    obtain ⟨j, hj2, hjc⟩ : ∃ j ∈ X2, f.val j = c := by
      by_contra h; push Not at h; exact h2 (hc.mono fun i hi => h i hi)
    have a := hf1 i hi1
    have b := hf2 j hj2
    linarith
  obtain ⟨φ, hφ0, hφ1, -⟩ := exists_continuous_zero_one_of_isClosed hF1 hF2 hdis
  have loc : ∀ (z : ZZ I) (ε : ℝ), 0 < ε →
      ∃ L : Finset I, ∀ w : ZZ I, (∀ j ∈ L, w.val j = z.val j) → |φ w - φ z| < ε :=
    fun z ε hε => loc_of_cont φ φ.continuous z ε hε
  let dfun : Finset I → I → ℝ := fun s i => if i ∈ s then 1 else 0
  let d : Finset I → ZZ I := fun s =>
    ⟨dfun s, cmem _ (↑s) s.countable_toSet fun i hi => by
      simp only [Finset.mem_coe] at hi; simp [dfun, hi]⟩
  choose K hK using fun (s : Finset (I × ℚ)) (n : ℕ) =>
    loc (d (s.image Prod.fst)) (1 / ((n : ℝ) + 1)) (by positivity)
  obtain ⟨C, hCc, hC⟩ := closing (fun s n => (K s n : Set I)) (fun s n => (K s n).countable_toSet)
  -- the key claim: `φ x = φ x_C` for finitely supported 0/1 functions
  have claim : ∀ (x : ZZ I) (S : Finset I), (∀ i ∉ S, x.val i = 0) →
      (∀ i, x.val i = 0 ∨ x.val i = 1) → ∀ z : ZZ I,
      (∀ i, z.val i = if i ∈ C then x.val i else 0) → φ x = φ z := by
    intro x S hS h01 z hz
    by_contra hne
    have hpos : 0 < |φ x - φ z| := abs_pos.2 (sub_ne_zero.2 hne)
    set ε := |φ x - φ z| / 3 with hεdef
    have hε : 0 < ε := by positivity
    obtain ⟨M, hM⟩ := loc x ε hε
    obtain ⟨L, hL⟩ := loc z ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    let T : Finset I := (M ∪ L).filter (fun j => j ∈ C ∧ x.val j = 1)
    let s : Finset (I × ℚ) := T.image (fun j => (j, (0 : ℚ)))
    have hsT : s.image Prod.fst = T := by
      ext j; simp [s]
    have hsC : ∀ p ∈ s, p.1 ∈ C := by
      intro p hp
      simp only [s, Finset.mem_image] at hp
      obtain ⟨j, hj, rfl⟩ := hp
      exact (Finset.mem_filter.1 hj).2.1
    have hKC := hC s hsC n
    have hKd := hK s n
    rw [hsT] at hKd
    let wfun : I → ℝ := fun i => if i ∈ M ∧ i ∉ C then x.val i else dfun T i
    let w : ZZ I := ⟨wfun, cmem _ (↑S ∪ ↑T) (S.countable_toSet.union T.countable_toSet) (by
      intro i hi
      simp only [Set.mem_union, Finset.mem_coe, not_or] at hi
      simp only [wfun, dfun, hi.2, ite_false]
      split_ifs <;> simp [hS i hi.1])⟩
    have e1 : |φ w - φ x| < ε := hM w fun j hj => by
      simp only [w, wfun, dfun, T, Finset.mem_filter, Finset.mem_union, hj, true_or, true_and]
      by_cases hjC : j ∈ C
      · simp only [hjC, not_true_eq_false, ite_false, true_and]
        rcases h01 j with h | h <;> simp [h]
      · simp [hjC]
    have e2 : |φ w - φ (d T)| < 1 / ((n : ℝ) + 1) := hKd w fun j hj => by
      have jC : j ∈ C := hKC hj
      simp [w, wfun, d, jC]
    have e3 : |φ (d T) - φ z| < ε := hL (d T) fun j hj => by
      rw [hz j]
      simp only [d, dfun, T, Finset.mem_filter, Finset.mem_union, hj, or_true, true_and]
      by_cases hjC : j ∈ C
      · simp only [hjC, true_and, ite_true]
        rcases h01 j with h | h <;> simp [h]
      · simp [hjC]
    rw [abs_lt] at e1 e2 e3
    have : |φ x - φ z| < 3 * ε := by rw [abs_lt]; constructor <;> linarith
    linarith
  -- the contradiction
  let vfun : I → ℝ := fun i => if i ∈ C ∧ i ∈ X1 then 0 else 1
  have hv : ∃ c : ℝ, {i | vfun i ≠ c}.Countable :=
    ⟨1, hCc.mono fun i hi => by
      by_contra h; apply hi; simp [vfun, h]⟩
  let v : ZZ I := ⟨vfun, hv⟩
  let u : ZZ I := ⟨fun i => if i ∈ C then vfun i else 0, cmem _ C hCc fun i hi => by simp [hi]⟩
  have hv1 : φ v = 1 := hφ1 (show v ∈ F2 from fun i hi => by
    have : i ∉ X1 := fun h => Set.disjoint_left.1 hd h hi
    simp [v, vfun, this])
  have hu0 : φ u = 0 := hφ0 (show u ∈ F1 from fun i hi => by
    simp only [u, vfun]; split_ifs <;> simp_all)
  obtain ⟨M, hM⟩ := loc v (1/4) (by norm_num)
  obtain ⟨L, hL⟩ := loc u (1/4) (by norm_num)
  let N := M ∪ L
  let vN : ZZ I := ⟨fun i => if i ∈ N then vfun i else 0,
    cmem _ (↑N) N.countable_toSet fun i hi => by
      simp only [Finset.mem_coe] at hi; simp [hi]⟩
  let vNC : ZZ I := ⟨fun i => if i ∈ C then vN.val i else 0, cmem _ C hCc fun i hi => by simp [hi]⟩
  have hA : |φ vN - φ v| < 1/4 := hM vN fun j hj => by
    change (if j ∈ N then vfun j else 0) = vfun j
    simp [N, hj]
  have hB : |φ vNC - φ u| < 1/4 := hL vNC fun j hj => by
    simp only [vNC, vN, u, N, Finset.mem_union, hj, or_true, ite_true]
  have hcl : φ vN = φ vNC := claim vN N (fun i hi => by simp [vN, hi])
    (fun i => by simp only [vN, vfun]; split_ifs <;> simp) vNC (fun i => rfl)
  rw [hv1] at hA
  rw [hu0, ← hcl] at hB
  rw [abs_lt] at hA hB
  linarith [hA.1, hB.2]

/-- Part B: `Σ`-products of real lines are normal. -/
theorem normal_SS (J : Type) : NormalSpace (SS J) := by
  classical
  refine ⟨fun F G hF hG hFG => ?_⟩
  let box : Finset (J × ℚ) → ℕ → Set (J → ℝ) :=
    fun s n => {y | ∀ p ∈ s, |y p.1 - p.2| < 1 / ((n : ℝ) + 1)}
  have hw : ∀ (P : Set (SS J)) (s : Finset (J × ℚ)) (n : ℕ), ∃ W : Set J, W.Countable ∧
      ((∃ y ∈ P, y.val ∈ box s n) → ∃ y ∈ P, y.val ∈ box s n ∧ ∀ j, y.val j ≠ 0 → j ∈ W) := by
    intro P s n
    by_cases h : ∃ y ∈ P, y.val ∈ box s n
    · obtain ⟨y, hy, hyb⟩ := h
      exact ⟨_, y.property, fun _ => ⟨y, hy, hyb, fun j hj => hj⟩⟩
    · exact ⟨∅, Set.countable_empty, fun h' => absurd h' h⟩
  choose WF hWFc hWF using hw F
  choose WG hWGc hWG using hw G
  obtain ⟨A, hAc, hA⟩ :=
    closing (fun s n => WF s n ∪ WG s n) (fun s n => (hWFc s n).union (hWGc s n))
  have : Countable A := hAc.to_subtype
  let r : SS J → (A → ℝ) := fun x a => x.val a
  have hr : Continuous r :=
    continuous_pi fun a => (continuous_apply (a : J)).comp continuous_subtypeVal
  let ext : (A → ℝ) → SS J := fun a =>
    ⟨fun j => if h : j ∈ A then a ⟨j, h⟩ else 0,
      hAc.mono (by intro j hj; by_contra h; simp [h] at hj)⟩
  have key : ∀ P : Set (SS J), IsClosed P →
      (∀ s n, (∀ p ∈ s, p.1 ∈ A) → (∃ y ∈ P, y.val ∈ box s n) →
        ∃ y ∈ P, y.val ∈ box s n ∧ ∀ j, y.val j ≠ 0 → j ∈ A) →
      ∀ a ∈ closure (r '' P), ext a ∈ P := by
    intro P hP hWP a ha
    apply hP.closure_subset
    rw [mem_closure_iff_nhds]
    intro W hW
    rw [nhds_subtype_eq_comap, Filter.mem_comap] at hW
    obtain ⟨W', hW', hW'W⟩ := hW
    obtain ⟨L, ε, hε, hLW⟩ := box_of_nhds _ hW'
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    set η : ℝ := 1 / ((n : ℝ) + 1) with hηdef
    have hη : 0 < η := by positivity
    have hq : ∀ j : J, ∃ q : ℚ, |(ext a).val j - q| < η / 2 := fun j => by
      obtain ⟨q, h1, h2⟩ := exists_rat_btwn
        (show (ext a).val j - η / 2 < (ext a).val j + η / 2 by linarith)
      exact ⟨q, by rw [abs_lt]; constructor <;> linarith⟩
    choose q hq using hq
    have hnb : ∀ᶠ b in 𝓝 a, ∀ j ∈ L, ∀ h : j ∈ A, |b ⟨j, h⟩ - a ⟨j, h⟩| < η / 2 := by
      rw [Finset.eventually_all]
      intro j _
      by_cases hj : j ∈ A
      · have := (continuous_apply (⟨j, hj⟩ : A)).continuousAt.eventually
          (Metric.ball_mem_nhds (a ⟨j, hj⟩) (half_pos hη))
        filter_upwards [this] with b hb h'
        simpa [Metric.mem_ball, Real.dist_eq] using hb
      · exact Filter.Eventually.of_forall fun b h => absurd h hj
    obtain ⟨_, hbx, ⟨x, hxP, rfl⟩⟩ := mem_closure_iff_nhds.1 ha _ hnb
    let s : Finset (J × ℚ) := (L.filter (· ∈ A)).image (fun j => (j, q j))
    have hsA : ∀ p ∈ s, p.1 ∈ A := by
      intro p hp
      simp only [s, Finset.mem_image, Finset.mem_filter] at hp
      obtain ⟨j, ⟨_, hjA⟩, rfl⟩ := hp
      exact hjA
    have hxb : x.val ∈ box s n := by
      intro p hp
      simp only [s, Finset.mem_image, Finset.mem_filter] at hp
      obtain ⟨j, ⟨hjL, hjA⟩, rfl⟩ := hp
      have h1 := hbx j hjL hjA
      have h2 := hq j
      simp only [ext, dite_eq_left hjA] at h2
      simp only [r] at h1
      rw [abs_lt] at h1 h2 ⊢
      constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
    obtain ⟨y, hyP, hyb, hysupp⟩ := hWP s n hsA ⟨x, hxP, hxb⟩
    refine ⟨y, hW'W (hLW _ ?_), hyP⟩
    intro j hj
    by_cases hjA : j ∈ A
    · have h1 := hyb (j, q j) (Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨hj, hjA⟩))
      have h2 := hq j
      rw [abs_lt] at h1 h2 ⊢
      constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
    · have hy0 : y.val j = 0 := by
        by_contra h; exact hjA (hysupp j h)
      simp [hjA, hy0, hε]
  have hFext := key F hF fun s n hs h => by
    obtain ⟨y, hy, hyb, hys⟩ := hWF s n h
    exact ⟨y, hy, hyb, fun j hj => hA s hs n (Or.inl (hys j hj))⟩
  have hGext := key G hG fun s n hs h => by
    obtain ⟨y, hy, hyb, hys⟩ := hWG s n h
    exact ⟨y, hy, hyb, fun j hj => hA s hs n (Or.inr (hys j hj))⟩
  have hdisj : Disjoint (closure (r '' F)) (closure (r '' G)) :=
    Set.disjoint_left.2 fun a h1 h2 => Set.disjoint_left.1 hFG (hFext a h1) (hGext a h2)
  obtain ⟨U, V, hU, hV, hFU, hGV, hUV⟩ := normal_separation isClosed_closure isClosed_closure hdisj
  exact ⟨r ⁻¹' U, r ⁻¹' V, hU.preimage hr, hV.preimage hr,
    fun x hx => hFU (subset_closure ⟨x, hx, rfl⟩),
    fun x hx => hGV (subset_closure ⟨x, hx, rfl⟩), hUV.preimage r⟩

open TopologyByExample.OpenProblems.PearlTopologyProceedings1 in
/-- Verified resolution of TBE-OP-3878. -/
public theorem disproved : ¬ PearlL42FortissimoRestrictionCpHomeoSigmaProd := by
  intro h
  have hR : ¬ Countable (ℝ ⊕ ℝ) := by
    intro hc
    exact Cardinal.not_countable_real (Set.countable_univ_iff.2
      (Function.Injective.countable (Sum.inl_injective : Function.Injective (Sum.inl : ℝ → ℝ ⊕ ℝ))))
  obtain ⟨e⟩ := h (ℝ ⊕ ℝ) hR
  have := normal_SS (Option (ℝ ⊕ ℝ))
  have h1 : ¬ (Set.range (Sum.inl : ℝ → ℝ ⊕ ℝ)).Countable := by
    intro hc
    apply Cardinal.not_countable_real
    simpa using hc.preimage Sum.inl_injective
  have h2 : ¬ (Set.range (Sum.inr : ℝ → ℝ ⊕ ℝ)).Countable := by
    intro hc
    apply Cardinal.not_countable_real
    simpa using hc.preimage Sum.inr_injective
  have hd : Disjoint (Set.range (Sum.inl : ℝ → ℝ ⊕ ℝ)) (Set.range Sum.inr) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, rfl⟩ ⟨b, hb⟩
    cases hb
  exact not_normal _ _ h1 h2 hd e.isClosedEmbedding.normalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp3878
