/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Instances.ZMod

/-!
# A countable Boolean group with a strictly finer sequential coreflection

The points are a single point at infinity together with, for every `r`, the compact countable
space of all sets of at most `r` natural numbers. A basic neighbourhood of infinity consists of
infinity and, in all late blocks, the sets containing `f r` for finitely many prescribed
functions `f`. Every such neighbourhood meets all late blocks, while a set meeting every block in a
finite set does not accumulate at infinity.

The group of finite sets of points under symmetric difference carries the topology whose basic
neighbourhoods of zero are the finite sums of pairs of sufficiently close points. It is a countable
Hausdorff group topology. A set meeting each of the compacta `K j` (words of length at most `j` in
the first `j` blocks and infinity) in a finite set is closed: the required neighbourhood is built by
a compactness argument in a coarser decomposition of the point space which depends on the set.
Consequently the group is remotely sequential and strongly groomed, its sequential coreflection is
`k_ω`, and it is neither sequential nor first countable nor `k_ω`.

The construction is a variant of Examples 20 and 21 of M. Hrušák and A. Shibakov,
*Invariant ideal axiom and definable topology*.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1564

/-- A point of a block: a set of at most `r` naturals, tagged with `r`. -/
private abbrev P := {p : ℕ × Finset ℕ // p.2.card ≤ p.1}

/-- The points, `none` being the point at infinity. -/
private abbrev Pt := Option P

/-- The Boolean group on the points. -/
private abbrev V := Pt →₀ ZMod 2

/-- The letter of a point. -/
private noncomputable abbrev δ (x : Pt) : V := Finsupp.single x 1

private def lift (r : ℕ) (c : ℕ → Bool) : ℕ → Bool :=
  fun n ↦ if n < r then false else if n = r then true else c (n - r - 1)

/-- The code of a point in Cantor space. -/
private def code : Pt → (ℕ → Bool)
  | none => fun _ ↦ false
  | some p => lift p.val.1 fun i ↦ decide (i ∈ p.val.2)

private def agree (t : ℕ) (x y : Pt) : Prop := ∀ i < t, code x i = code y i

private theorem agree_refl (t : ℕ) (x : Pt) : agree t x x := fun _ _ ↦ rfl

private theorem agree_mono {s t : ℕ} (h : s ≤ t) {x y : Pt} (ha : agree t x y) : agree s x y :=
  fun i hi ↦ ha i (hi.trans_le h)

private theorem agree_block {t : ℕ} {p : P} {y : Pt} (h : agree t (some p) y) (ht : p.val.1 < t) :
    ∃ q : P, y = some q ∧ q.val.1 = p.val.1 ∧
      ∀ i, p.val.1 + 1 + i < t → (i ∈ q.val.2 ↔ i ∈ p.val.2) := by
  cases y with
  | none =>
    have := h _ ht
    simp [code, lift] at this
  | some q =>
    have hq : q.val.1 = p.val.1 := by
      rcases lt_trichotomy q.val.1 p.val.1 with hlt | heq | hgt
      · have := h _ (hlt.trans ht)
        simp [code, lift, hlt] at this
      · exact heq
      · have := h _ ht
        simp [code, lift, hgt] at this
    refine ⟨q, rfl, hq, fun i hi ↦ ?_⟩
    have := h _ hi
    have e1 : ¬ p.val.1 + 1 + i < p.val.1 := by omega
    have e2 : p.val.1 + 1 + i ≠ p.val.1 := by omega
    have e3 : p.val.1 + 1 + i - p.val.1 - 1 = i := by omega
    simp only [code, lift, hq, e1, e2, e3, ite_false, decide_eq_decide] at this
    exact this.symm

private theorem code_injective : Injective code := by
  intro x y h
  have key : ∀ (p : P) (y : Pt), code (some p) = code y → some p = y := by
    intro p y h
    have ha : ∀ t, agree t (some p) y := fun t i _ ↦ congrFun h i
    obtain ⟨q, rfl, hq, -⟩ := agree_block (ha (p.val.1 + 1)) (Nat.lt_succ_self _)
    congr 1
    apply Subtype.ext
    apply Prod.ext hq.symm
    ext i
    obtain ⟨q', hq', -, hm⟩ :=
      agree_block (ha (p.val.1 + 1 + i + 1)) (by omega)
    obtain rfl := Option.some.inj hq'
    exact (hm i (Nat.lt_succ_self _)).symm
  cases x with
  | some p => exact key p y h
  | none =>
    cases y with
    | none => rfl
    | some q => exact (key q none h.symm).symm

private theorem exists_sep (s : Finset Pt) (x : Pt) : ∃ t, ∀ z ∈ s, agree t x z → z = x := by
  have h : ∀ z ∈ (s : Set Pt), ∀ᶠ t in atTop, agree t x z → z = x := by
    intro z _
    by_cases hz : z = x
    · exact Eventually.of_forall fun _ _ ↦ hz
    obtain ⟨i, hi⟩ := Function.ne_iff.1 fun h ↦ hz (code_injective h).symm
    filter_upwards [eventually_gt_atTop i] with t ht ha
    exact absurd (ha i ht) hi
  exact ((eventually_all_finite s.finite_toSet).2 h).exists

/-! ### Admissible relations and the group topology -/

private def Good (R : Pt → Pt → Prop) : Prop :=
  (∀ x, R x x) ∧ (∀ p : P, ∃ t, ∀ y, agree t (some p) y → R (some p) y) ∧
    ∃ N, ∃ F : Finset (ℕ → ℕ), ∀ q : P, N ≤ q.val.1 →
      (∀ f ∈ F, f q.val.1 ∈ q.val.2) → R none (some q)

private theorem good_true : Good fun _ _ ↦ True :=
  ⟨fun _ ↦ trivial, fun _ ↦ ⟨0, fun _ _ ↦ trivial⟩, 0, ∅, fun _ _ _ ↦ trivial⟩

private theorem Good.and {R S : Pt → Pt → Prop} (hR : Good R) (hS : Good S) :
    Good fun x y ↦ R x y ∧ S x y := by
  classical
  obtain ⟨r1, a1, N1, F1, h1⟩ := hR
  obtain ⟨r2, a2, N2, F2, h2⟩ := hS
  refine ⟨fun x ↦ ⟨r1 x, r2 x⟩, fun p ↦ ?_, max N1 N2, F1 ∪ F2, fun q hq hf ↦ ?_⟩
  · obtain ⟨t1, ht1⟩ := a1 p
    obtain ⟨t2, ht2⟩ := a2 p
    exact ⟨max t1 t2, fun y hy ↦ ⟨ht1 y (agree_mono (le_max_left _ _) hy),
      ht2 y (agree_mono (le_max_right _ _) hy)⟩⟩
  · exact ⟨h1 q (le_of_max_le_left hq) fun f h ↦ hf f (Finset.mem_union_left _ h),
      h2 q (le_of_max_le_right hq) fun f h ↦ hf f (Finset.mem_union_right _ h)⟩

private def W (E : ℕ → Pt → Pt → Prop) : Set V :=
  {g | ∃ S : Finset ℕ, ∃ x y : ℕ → Pt, (∀ n ∈ S, E n (x n) (y n)) ∧
    g = ∑ n ∈ S, (δ (x n) + δ (y n))}

private theorem W_mono {E E' : ℕ → Pt → Pt → Prop} (h : ∀ n x y, E n x y → E' n x y) :
    W E ⊆ W E' := by
  rintro g ⟨S, x, y, hxy, rfl⟩
  exact ⟨S, x, y, fun n hn ↦ h _ _ _ (hxy n hn), rfl⟩

private theorem W_add (E : ℕ → Pt → Pt → Prop) :
    W (fun n x y ↦ E (2 * n) x y ∧ E (2 * n + 1) x y) +
      W (fun n x y ↦ E (2 * n) x y ∧ E (2 * n + 1) x y) ⊆ W E := by
  classical
  rintro _ ⟨_, ⟨S, x, y, h, rfl⟩, _, ⟨T, x', y', h', rfl⟩, rfl⟩
  have i1 : Injective fun n : ℕ ↦ 2 * n := fun a b hab ↦ by
    simp only at hab; omega
  have i2 : Injective fun n : ℕ ↦ 2 * n + 1 := fun a b hab ↦ by
    simp only at hab; omega
  have hd : Disjoint (S.image fun n ↦ 2 * n) (T.image fun n ↦ 2 * n + 1) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    obtain ⟨b, -, rfl⟩ := Finset.mem_image.1 ha
    obtain ⟨c, -, hc⟩ := Finset.mem_image.1 hb
    omega
  have e1 : ∀ n : ℕ, (2 * n) % 2 = 0 ∧ (2 * n) / 2 = n := fun n ↦ by omega
  have e2 : ∀ n : ℕ, (2 * n + 1) % 2 ≠ 0 ∧ (2 * n + 1) / 2 = n := fun n ↦ by omega
  refine ⟨S.image (fun n ↦ 2 * n) ∪ T.image (fun n ↦ 2 * n + 1),
    fun m ↦ if m % 2 = 0 then x (m / 2) else x' (m / 2),
    fun m ↦ if m % 2 = 0 then y (m / 2) else y' (m / 2), fun m hm ↦ ?_, ?_⟩
  · rcases Finset.mem_union.1 hm with hm | hm
    · obtain ⟨n, hn, rfl⟩ := Finset.mem_image.1 hm
      simp only [(e1 n).1, (e1 n).2, ite_true]
      exact (h n hn).1
    · obtain ⟨n, hn, rfl⟩ := Finset.mem_image.1 hm
      simp only [(e2 n).1, (e2 n).2, ite_false]
      exact (h' n hn).2
  · rw [Finset.sum_union hd, Finset.sum_image i1.injOn, Finset.sum_image i2.injOn]
    congr 1
    · exact Finset.sum_congr rfl fun n _ ↦ by simp only [(e1 n).1, (e1 n).2, ite_true]
    · exact Finset.sum_congr rfl fun n _ ↦ by simp only [(e2 n).1, (e2 n).2, ite_false]

private theorem neg_eq (g : V) : -g = g := by
  ext x
  exact ZModModule.neg_eq_self _

private theorem add_add_self (a b : V) : a + b + b = a := by
  rw [add_assoc]
  nth_rw 2 [← neg_eq b]
  rw [add_neg_cancel, add_zero]

@[instance_reducible]
private noncomputable def basis : AddGroupFilterBasis V :=
  addGroupFilterBasisOfComm {s | ∃ E : ℕ → Pt → Pt → Prop, (∀ n, Good (E n)) ∧ s = W E}
    ⟨_, _, fun _ ↦ good_true, rfl⟩
    (by
      rintro _ _ ⟨E, hE, rfl⟩ ⟨E', hE', rfl⟩
      exact ⟨_, ⟨fun n x y ↦ E n x y ∧ E' n x y, fun n ↦ (hE n).and (hE' n), rfl⟩,
        subset_inter (W_mono fun _ _ _ h ↦ h.1) (W_mono fun _ _ _ h ↦ h.2)⟩)
    (by
      rintro _ ⟨E, -, rfl⟩
      exact ⟨∅, fun _ ↦ none, fun _ ↦ none, by simp, by simp⟩)
    (by
      rintro _ ⟨E, hE, rfl⟩
      exact ⟨_, ⟨_, fun n ↦ (hE (2 * n)).and (hE (2 * n + 1)), rfl⟩, W_add E⟩)
    (by
      rintro _ ⟨E, hE, rfl⟩
      refine ⟨_, ⟨E, hE, rfl⟩, fun g hg ↦ ?_⟩
      rwa [mem_preimage, neg_eq])

private noncomputable instance : TopologicalSpace V := basis.topology

private instance : IsTopologicalAddGroup V := basis.isTopologicalAddGroup

private theorem hasBasis (v : V) :
    (𝓝 v).HasBasis (fun s ↦ s ∈ basis) fun s ↦ (fun w ↦ v + w) '' s :=
  basis.nhds_hasBasis v

private theorem image_W_mem {E : ℕ → Pt → Pt → Prop} (hE : ∀ n, Good (E n)) (v : V) :
    (fun w ↦ v + w) '' W E ∈ 𝓝 v :=
  (hasBasis v).mem_of_mem ⟨E, hE, rfl⟩

open Classical in
private noncomputable def χ (A : Set Pt) : V →+ ZMod 2 :=
  Finsupp.liftAddHom fun x ↦ if x ∈ A then AddMonoidHom.id (ZMod 2) else 0

open Classical in
private theorem χ_δ (A : Set Pt) (x : Pt) : χ A (δ x) = if x ∈ A then 1 else 0 := by
  simp only [χ, Finsupp.liftAddHom_apply_single]
  split_ifs <;> rfl

private theorem χ_pair (A : Set Pt) {x y : Pt} (h : x ∈ A ↔ y ∈ A) :
    χ A (δ x + δ y) = 0 := by
  classical
  rw [map_add, χ_δ, χ_δ, if_congr h rfl rfl]
  exact CharTwo.add_self_eq_zero _

private theorem eq_one_of_mem {g : V} {x : Pt} (h : x ∈ g.support) : g x = 1 := by
  have key : ∀ a : ZMod 2, a ≠ 0 → a = 1 := by decide
  exact key _ (Finsupp.mem_support_iff.1 h)

private theorem sum_support (g : V) : ∑ x ∈ g.support, δ x = g := by
  conv_rhs => rw [← Finsupp.sum_single g]
  exact Finset.sum_congr rfl fun x hx ↦ by rw [eq_one_of_mem hx]

private theorem χ_eq_one (A : Set Pt) {g : V} {x : Pt}
    (hx : x ∈ g.support) (h : ∀ z ∈ g.support, z ∈ A ↔ z = x) : χ A g = 1 := by
  conv_lhs => rw [← sum_support g]
  rw [map_sum, Finset.sum_eq_single x]
  · classical
    rw [χ_δ, ite_eq_left ((h x hx).2 rfl)]
  · intro z hz hzx
    classical
    rw [χ_δ, ite_eq_right fun hA ↦ hzx ((h z hz).1 hA)]
  · exact fun hn ↦ absurd hx hn

private theorem exists_cyl {g : V} (hg : g ≠ 0) :
    ∃ x ∈ g.support, ∃ t, (∀ p, x = some p → p.val.1 < t) ∧
      (∀ z ∈ g.support, agree t x z ↔ z = x) := by
  obtain ⟨x, hx⟩ := Finsupp.support_nonempty_iff.2 hg
  obtain ⟨t, ht⟩ := exists_sep g.support x
  refine ⟨x, hx, max t (x.elim 0 fun p ↦ p.val.1 + 1), fun p hp ↦ ?_, fun z hz ↦ ?_⟩
  · subst hp
    exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
  · refine ⟨fun h ↦ ht z hz (agree_mono (le_max_left _ _) h), ?_⟩
    rintro rfl
    exact agree_refl _ _

private theorem exists_good_notMem {g : V} (hg : g ≠ 0) :
    ∃ E : ℕ → Pt → Pt → Prop, (∀ n, Good (E n)) ∧ g ∉ W E := by
  classical
  suffices h : ∃ A : Set Pt, Good (fun a b ↦ a ∈ A ↔ b ∈ A) ∧ χ A g = 1 by
    obtain ⟨A, hA, h1⟩ := h
    refine ⟨fun _ a b ↦ a ∈ A ↔ b ∈ A, fun _ ↦ hA, ?_⟩
    rintro ⟨S, x, y, hxy, rfl⟩
    rw [map_sum, Finset.sum_eq_zero fun n hn ↦ χ_pair A (hxy n hn)] at h1
    exact zero_ne_one h1
  by_cases hp : ∃ p : P, some p ∈ g.support
  · obtain ⟨p, hp⟩ := hp
    obtain ⟨t, ht⟩ := exists_sep g.support (some p)
    let T := max t (p.val.1 + 1)
    have hT : p.val.1 < T := lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
    refine ⟨{z | agree T (some p) z}, ⟨fun _ ↦ Iff.rfl, fun q ↦ ⟨T, fun y hy ↦ ?_⟩, T, ∅, ?_⟩,
      χ_eq_one _ hp fun z hz ↦ ?_⟩
    · exact ⟨fun h i hi ↦ (h i hi).trans (hy i hi), fun h i hi ↦ (h i hi).trans (hy i hi).symm⟩
    · intro q hq _
      refine iff_of_false (fun h ↦ ?_) fun h ↦ ?_
      · obtain ⟨_, h0, -⟩ := agree_block h hT
        simp at h0
      · obtain ⟨q', hq', hb, -⟩ := agree_block h hT
        obtain rfl := Option.some.inj hq'
        omega
    · refine ⟨fun h ↦ ht z hz (agree_mono (le_max_left _ _) h), ?_⟩
      rintro rfl
      exact agree_refl _ _
  · obtain ⟨x, hx⟩ := Finsupp.support_nonempty_iff.2 hg
    refine ⟨{_z | True}, ⟨fun _ ↦ Iff.rfl, fun q ↦ ⟨0, fun _ _ ↦ Iff.rfl⟩, 0, ∅,
      fun _ _ _ ↦ Iff.rfl⟩, χ_eq_one _ hx fun z hz ↦ ?_⟩
    have hn : ∀ w ∈ g.support, w = none := by
      intro w hw
      cases w with
      | none => rfl
      | some q => exact absurd ⟨q, hw⟩ hp
    simp [hn z hz, hn x hx]

private instance : T2Space V := by
  apply IsTopologicalAddGroup.t2Space_of_zero_sep
  intro g hg
  obtain ⟨E, hE, hgE⟩ := exists_good_notMem hg
  refine ⟨_, image_W_mem hE 0, ?_⟩
  simpa using hgE

/-! ### The compacta -/

private def M (j : ℕ) : Set Pt := {x | ∀ p, x = some p → p.val.1 < j}

private def K (j : ℕ) : Set V := {g | g.support.card ≤ j ∧ ∀ x ∈ g.support, x ∈ M j}

private theorem K_mono {a b : ℕ} (h : a ≤ b) : K a ⊆ K b :=
  fun _ hg ↦ ⟨hg.1.trans h, fun x hx p hp ↦ (hg.2 x hx p hp).trans_le h⟩

private theorem exists_K (g : V) : ∃ j, g ∈ K j := by
  refine ⟨g.support.card + g.support.sup (fun x ↦ x.elim 0 fun p ↦ p.val.1 + 1),
    Nat.le_add_right _ _, fun x hx p hp ↦ ?_⟩
  have h := Finset.le_sup (f := fun x : Pt ↦ x.elim 0 fun p ↦ p.val.1 + 1) hx
  subst hp
  simp only [Option.elim_some] at h
  omega

private theorem support_add_card (a b : V) :
    (a + b).support.card ≤ a.support.card + b.support.card := by
  classical
  exact (Finset.card_le_card Finsupp.support_add).trans (Finset.card_union_le _ _)

private theorem mem_support_add' {a b : V} {x : Pt} (h : x ∈ (a + b).support) :
    x ∈ a.support ∨ x ∈ b.support := by
  classical
  exact Finset.mem_union.1 (Finsupp.support_add h)

private theorem K_add {a b : ℕ} {g h : V} (hg : g ∈ K a) (hh : h ∈ K b) : g + h ∈ K (a + b) := by
  refine ⟨(support_add_card g h).trans (Nat.add_le_add hg.1 hh.1), fun x hx p hp ↦ ?_⟩
  rcases mem_support_add' hx with hx | hx
  · exact (hg.2 x hx p hp).trans_le (Nat.le_add_right _ _)
  · exact (hh.2 x hx p hp).trans_le (Nat.le_add_left _ _)

/-! ### Compactness in Cantor space -/

private theorem eventually_cyl (c0 : ℕ → Bool) (t : ℕ) :
    ∀ᶠ c in 𝓝 c0, ∀ n < t, c n = c0 n := by
  refine (eventually_all_finite (finite_lt_nat t)).2 fun n _ ↦ ?_
  exact (continuous_apply n).continuousAt ((isOpen_discrete {c0 n}).mem_nhds rfl)

private def Small (r : ℕ) : Set (ℕ → Bool) :=
  {c | ∀ T : Finset ℕ, (∀ i ∈ T, c i = true) → T.card ≤ r}

private theorem isClosed_Small (r : ℕ) : IsClosed (Small r) := by
  have : Small r = ⋂ T : Finset ℕ, ⋂ (_ : ¬ T.card ≤ r), ⋃ i ∈ T, {c : ℕ → Bool | c i = false} := by
    ext c
    simp only [Small, mem_ofPred_eq, mem_iInter, mem_iUnion, exists_prop]
    refine forall_congr' fun T ↦ ?_
    rw [← not_imp_not]
    simp
  rw [this]
  exact isClosed_iInter fun T ↦ isClosed_iInter fun _ ↦ T.finite_toSet.isClosed_biUnion fun i _ ↦
    isClosed_eq (continuous_apply i) continuous_const

private theorem continuous_lift (r : ℕ) : Continuous (lift r) := by
  refine continuous_pi fun n ↦ ?_
  unfold lift
  split_ifs
  · exact continuous_const
  · exact continuous_const
  · exact continuous_apply _

private theorem exists_point {r : ℕ} {c : ℕ → Bool} (hc : c ∈ Small r) :
    ∃ q : P, q.val.1 = r ∧ code (some q) = lift r c ∧ ∀ i, i ∈ q.val.2 ↔ c i = true := by
  have hf : {i | c i = true}.Finite := by
    by_contra h
    obtain ⟨T, hT, hcard⟩ := Set.Infinite.exists_subset_card_eq h (r + 1)
    have := hc T fun i hi ↦ hT hi
    omega
  have hm : ∀ i, i ∈ hf.toFinset ↔ c i = true := fun i ↦ hf.mem_toFinset
  refine ⟨⟨(r, hf.toFinset), hc _ fun i hi ↦ (hm i).1 hi⟩, rfl, ?_, hm⟩
  change lift r (fun i ↦ decide (i ∈ hf.toFinset)) = lift r c
  congr 1
  funext i
  rw [Bool.eq_iff_iff, decide_eq_true_iff]
  exact hm i

private theorem point_mem_Small (q : P) : (fun i ↦ decide (i ∈ q.val.2)) ∈ Small q.val.1 := by
  intro T hT
  exact (Finset.card_le_card fun i hi ↦ by simpa using hT i hi).trans q.property

private theorem code_M (j : ℕ) :
    code '' M j = {code none} ∪ ⋃ r ∈ Iio j, lift r '' Small r := by
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    cases x with
    | none => exact Or.inl rfl
    | some q => exact Or.inr (mem_biUnion (hx q rfl) ⟨_, point_mem_Small q, rfl⟩)
  · rintro c (rfl | hc)
    · exact ⟨none, fun p hp ↦ by simp at hp, rfl⟩
    · obtain ⟨r, hr, d, hd, rfl⟩ := mem_iUnion₂.1 hc
      obtain ⟨q, hq, hcode, -⟩ := exists_point hd
      refine ⟨some q, fun p hp ↦ ?_, hcode⟩
      rw [← Option.some.inj hp, hq]
      exact hr

private theorem isCompact_code_M (j : ℕ) : IsCompact (code '' M j) := by
  rw [code_M]
  exact isCompact_singleton.union <| (finite_Iio j).isCompact_biUnion fun r _ ↦
    (isClosed_Small r).isCompact.image (continuous_lift r)

private noncomputable def dec {Q : Set Pt} (c : code '' Q) : Pt := c.property.choose

private theorem dec_mem {Q : Set Pt} (c : code '' Q) : dec c ∈ Q := c.property.choose_spec.1

private theorem code_dec {Q : Set Pt} (c : code '' Q) : code (dec c) = c.val :=
  c.property.choose_spec.2

private theorem dec_code {Q : Set Pt} {x : Pt} (h : code x ∈ code '' Q) :
    dec (⟨code x, h⟩ : code '' Q) = x :=
  code_injective (code_dec _)

private theorem eventually_dec {Q : Set Pt} (c0 : code '' Q) (t : ℕ) :
    ∀ᶠ c in 𝓝 c0, agree t (dec c0) (dec c) := by
  filter_upwards [continuous_subtypeVal.continuousAt.eventually (eventually_cyl c0.val t)]
    with c hc i hi
  rw [code_dec, code_dec]
  exact (hc i hi).symm

private theorem good_M {R : Pt → Pt → Prop} (hR : Good R) {j : ℕ} {x0 : Pt} (hx : x0 ∈ M j) :
    ∃ t, ∀ y ∈ M j, agree t x0 y → R x0 y := by
  cases x0 with
  | some p =>
    obtain ⟨t, ht⟩ := hR.2.1 p
    exact ⟨t, fun y _ h ↦ ht y h⟩
  | none =>
    refine ⟨j, fun y hy h ↦ ?_⟩
    cases y with
    | none => exact hR.1 _
    | some q =>
      have := h q.val.1 (hy q rfl)
      simp [code, lift] at this

private abbrev A (j : ℕ) := Fin j → (code '' M j) × Bool

private instance (j : ℕ) : CompactSpace (code '' M j) :=
  isCompact_iff_compactSpace.1 (isCompact_code_M j)

private noncomputable def word (j : ℕ) (a : A j) : V :=
  ∑ i, bif (a i).2 then δ (dec (a i).1) else 0

private theorem continuous_letter (j : ℕ) : Continuous fun c : code '' M j ↦ δ (dec c) := by
  refine continuous_iff_continuousAt.2 fun c0 ↦ (hasBasis (δ (dec c0))).tendsto_right_iff.2 ?_
  rintro _ ⟨E, hE, rfl⟩
  obtain ⟨t, ht⟩ := good_M (hE 0) (dec_mem c0)
  filter_upwards [eventually_dec c0 t] with c hc
  refine ⟨δ (dec c0) + δ (dec c), ⟨{0}, fun _ ↦ dec c0, fun _ ↦ dec c, ?_, by simp⟩, ?_⟩
  · intro n hn
    rw [Finset.mem_singleton.1 hn]
    exact ht _ (dec_mem c) hc
  · change δ (dec c0) + (δ (dec c0) + δ (dec c)) = δ (dec c)
    rw [add_comm (δ (dec c0)) (δ (dec c)), add_comm, add_add_self]

private theorem continuous_word (j : ℕ) : Continuous (word j) := by
  refine continuous_finsetSum _ fun i _ ↦ ?_
  have h : Continuous fun cb : (code '' M j) × Bool ↦ bif cb.2 then δ (dec cb.1) else 0 := by
    refine continuous_prod_of_discrete_right.2 fun b ↦ ?_
    cases b with
    | false => exact continuous_const
    | true => exact continuous_letter j
  exact h.comp (continuous_apply i)

private theorem range_word (j : ℕ) : range (word j) = K j := by
  classical
  apply Subset.antisymm
  · rintro _ ⟨a, rfl⟩
    have hs : ∀ x ∈ (word j a).support, ∃ i, x = dec (a i).1 ∧ (a i).2 = true := by
      intro x hx
      obtain ⟨i, -, hi⟩ := Finset.mem_biUnion.1 (Finsupp.support_finsetSum hx)
      cases h : (a i).2 with
      | false => simp [h] at hi
      | true =>
        rw [h, Bool.cond_true] at hi
        exact ⟨i, Finset.mem_singleton.1 (Finsupp.support_single_subset hi), h⟩
    refine ⟨?_, fun x hx ↦ ?_⟩
    · have : (word j a).support ⊆ Finset.univ.image fun i ↦ dec (a i).1 := by
        intro x hx
        obtain ⟨i, rfl, -⟩ := hs x hx
        exact Finset.mem_image_of_mem _ (Finset.mem_univ _)
      exact (Finset.card_le_card this).trans (Finset.card_image_le.trans (by simp))
    · obtain ⟨i, rfl, -⟩ := hs x hx
      exact dec_mem _
  · intro g hg
    let e := g.support.equivFin
    have h0 : code none ∈ code '' M j := ⟨none, fun p hp ↦ by simp at hp, rfl⟩
    have hm : ∀ x : g.support, code x.val ∈ code '' M j := fun x ↦ ⟨x.val, hg.2 _ x.property, rfl⟩
    refine ⟨fun i ↦ if h : i.val < g.support.card then (⟨_, hm (e.symm ⟨i.val, h⟩)⟩, true)
      else (⟨_, h0⟩, false), ?_⟩
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hg.1
    have key : ∀ (n : ℕ) (hn : n = g.support.card + k),
        ∑ i : Fin n, (if h : i.val < g.support.card then δ (e.symm ⟨i.val, h⟩).val else 0) = g := by
      rintro n rfl
      rw [Fin.sum_univ_add]
      have h1 : ∀ i : Fin g.support.card, (Fin.castAdd k i).val < g.support.card := fun i ↦ i.isLt
      have h2 : ∀ i : Fin k, ¬ (Fin.natAdd g.support.card i).val < g.support.card := fun i ↦ by
        simp
      simp only [h1, h2, dite_true, dite_false, Finset.sum_const_zero, add_zero]
      change ∑ i : Fin g.support.card, δ (e.symm i).val = g
      rw [e.symm.sum_comp (fun x ↦ δ x.val), Finset.sum_coe_sort g.support fun x ↦ δ x]
      exact sum_support g
    refine Eq.trans (Finset.sum_congr rfl fun i _ ↦ ?_) (key j hk)
    by_cases h : i.val < g.support.card
    · simp only [dite_eq_left h, Bool.cond_true, dec_code]
    · simp only [dite_eq_right h, Bool.cond_false]

private theorem isCompact_K (j : ℕ) : IsCompact (K j) :=
  range_word j ▸ isCompact_range (continuous_word j)

/-! ### Sets meeting every compactum finitely are closed -/

private def piece (k : ℕ → ℕ) : Pt → ℕ
  | none => 0
  | some p => if k p.val.1 ∈ p.val.2 then 0 else p.val.1 + 1

private def pieceSet (k : ℕ → ℕ) (i : ℕ) : Set Pt := {x | piece k x = i}

private def Cl (k : ℕ → ℕ) :=
  {A : Set Pt // ∀ i, ∃ t, ∀ x y, piece k x = i → piece k y = i → agree t x y → (x ∈ A ↔ y ∈ A)}

private noncomputable def ρ (k : ℕ → ℕ) : V →+ (Cl k → ZMod 2) :=
  AddMonoidHom.mk' (fun g A ↦ χ A.val g) fun a b ↦ by
    funext A
    exact map_add _ a b

private theorem ρ_apply (k : ℕ → ℕ) (g : V) (A : Cl k) : ρ k g A = χ A.val g := rfl

private theorem ρ_injective (k : ℕ → ℕ) : Injective (ρ k) := by
  classical
  refine (injective_iff_map_eq_zero _).2 fun g h ↦ ?_
  by_contra hg
  obtain ⟨x, hx, t, -, ht⟩ := exists_cyl hg
  let B : Cl k := ⟨{z | agree t x z}, fun _ ↦ ⟨t, fun a b _ _ hab ↦
    ⟨fun ha i hi ↦ (ha i hi).trans (hab i hi), fun hb i hi ↦ (hb i hi).trans (hab i hi).symm⟩⟩⟩
  have h1 : χ B.val g = 1 := χ_eq_one _ hx ht
  rw [← ρ_apply, h] at h1
  exact zero_ne_one h1

private theorem continuous_ρ (k : ℕ → ℕ) (i : ℕ) :
    Continuous fun c : code '' pieceSet k i ↦ ρ k (δ (dec c)) := by
  classical
  refine continuous_pi fun B ↦ IsLocallyConstant.continuous ?_
  refine (IsLocallyConstant.iff_eventually_eq _).2 fun c0 ↦ ?_
  obtain ⟨t, ht⟩ := B.property i
  filter_upwards [eventually_dec c0 t] with c hc
  rw [ρ_apply, ρ_apply, χ_δ, χ_δ]
  exact if_congr (ht _ _ (dec_mem c0) (dec_mem c) hc).symm rfl rfl

private def blk (k : ℕ → ℕ) (r : ℕ) (b : Bool) : Set (ℕ → Bool) :=
  lift r '' (Small r ∩ {c | c (k r) = b})

private theorem isCompact_blk (k : ℕ → ℕ) (r : ℕ) (b : Bool) : IsCompact (blk k r b) :=
  (((isClosed_Small r).inter (isClosed_eq (continuous_apply _)
    continuous_const)).isCompact).image (continuous_lift r)

private theorem mem_blk (k : ℕ → ℕ) (q : P) :
    code (some q) ∈ blk k q.val.1 (decide (k q.val.1 ∈ q.val.2)) :=
  ⟨_, ⟨point_mem_Small q, rfl⟩, rfl⟩

private theorem exists_of_mem_blk {k : ℕ → ℕ} {r : ℕ} {b : Bool} {c : ℕ → Bool}
    (hc : c ∈ blk k r b) :
    ∃ q : P, q.val.1 = r ∧ code (some q) = c ∧ decide (k r ∈ q.val.2) = b := by
  obtain ⟨d, ⟨hd, hb⟩, rfl⟩ := hc
  obtain ⟨q, hq, hcode, hm⟩ := exists_point hd
  refine ⟨q, hq, hcode, ?_⟩
  rw [← show d (k r) = b from hb, Bool.eq_iff_iff, decide_eq_true_iff]
  exact hm _

private theorem isCompact_piece (k : ℕ → ℕ) (i : ℕ) : IsCompact (code '' pieceSet k i) := by
  cases i with
  | succ r =>
    have : code '' pieceSet k (r + 1) = blk k r false := by
      apply Subset.antisymm
      · rintro _ ⟨x, hx, rfl⟩
        cases x with
        | none => simp [pieceSet, piece] at hx
        | some q =>
          change (if k q.val.1 ∈ q.val.2 then 0 else q.val.1 + 1) = r + 1 at hx
          split_ifs at hx with h
          obtain rfl : q.val.1 = r := by omega
          simpa [h] using mem_blk k q
      · intro c hc
        obtain ⟨q, rfl, hcode, hb⟩ := exists_of_mem_blk hc
        refine ⟨some q, ?_, hcode⟩
        change (if k q.val.1 ∈ q.val.2 then 0 else q.val.1 + 1) = q.val.1 + 1
        rw [ite_eq_right (by simpa using hb)]
    rw [this]
    exact isCompact_blk _ _ _
  | zero =>
    have : code '' pieceSet k 0 = {code none} ∪ ⋃ r, blk k r true := by
      apply Subset.antisymm
      · rintro _ ⟨x, hx, rfl⟩
        cases x with
        | none => exact Or.inl rfl
        | some q =>
          change (if k q.val.1 ∈ q.val.2 then 0 else q.val.1 + 1) = 0 at hx
          split_ifs at hx with h
          exact Or.inr (mem_iUnion.2 ⟨q.val.1, by simpa [h] using mem_blk k q⟩)
      · rintro c (rfl | hc)
        · exact ⟨none, rfl, rfl⟩
        · obtain ⟨r, hr⟩ := mem_iUnion.1 hc
          obtain ⟨q, rfl, hcode, hb⟩ := exists_of_mem_blk hr
          refine ⟨some q, ?_, hcode⟩
          change (if k q.val.1 ∈ q.val.2 then 0 else q.val.1 + 1) = 0
          rw [ite_eq_left (by simpa using hb)]
    rw [this]
    refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
    classical
    obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 (hU i0) _ hi0
    have hcomp : IsCompact (⋃ r ∈ Iio (I.sup id + 1), blk k r true) :=
      (finite_Iio _).isCompact_biUnion fun r _ ↦ isCompact_blk _ _ _
    obtain ⟨T, hT⟩ := hcomp.elim_finite_subcover U hU
      ((iUnion₂_subset fun r _ ↦ (subset_iUnion (fun r ↦ blk k r true) r).trans
        subset_union_right).trans hcov)
    have hfar : ∀ c : ℕ → Bool, (∀ n ∈ I, c n = false) → c ∈ U i0 := by
      intro c hc
      refine hsub fun n hn ↦ ?_
      rw [hc n hn]
      exact (hu n hn).2
    refine ⟨insert i0 T, ?_⟩
    rw [Finset.set_biUnion_insert]
    rintro c (rfl | hc)
    · exact Or.inl hi0
    obtain ⟨r, hr⟩ := mem_iUnion.1 hc
    by_cases h : r < I.sup id + 1
    · exact Or.inr (hT (mem_biUnion h hr))
    refine Or.inl (hfar _ fun n hn ↦ ?_)
    obtain ⟨d, -, rfl⟩ := hr
    have : n ≤ I.sup id := Finset.le_sup (f := id) hn
    exact ite_eq_left (by omega)

private def D (k : ℕ → ℕ) (i t : ℕ) : Set V :=
  {g | ∃ x y, piece k x = i ∧ piece k y = i ∧ agree t x y ∧ g = δ x + δ y}

private theorem isCompact_D (k : ℕ → ℕ) (i t : ℕ) : IsCompact (ρ k '' D k i t) := by
  have : CompactSpace (code '' pieceSet k i) :=
    isCompact_iff_compactSpace.1 (isCompact_piece k i)
  let Z : Set ((code '' pieceSet k i) × (code '' pieceSet k i)) :=
    {c | ∀ n ∈ Iio t, c.1.val n = c.2.val n}
  have hZ : IsCompact Z := by
    refine IsClosed.isCompact ?_
    have : Z = ⋂ n ∈ Iio t, {c : (code '' pieceSet k i) × (code '' pieceSet k i) |
        c.1.val n = c.2.val n} := by
      ext c
      simp [Z]
    rw [this]
    exact isClosed_biInter fun n _ ↦ isClosed_eq
      ((continuous_apply n).comp (continuous_subtypeVal.comp continuous_fst))
      ((continuous_apply n).comp (continuous_subtypeVal.comp continuous_snd))
  have himg : ρ k '' D k i t =
      (fun c ↦ ρ k (δ (dec c.1)) + ρ k (δ (dec c.2))) '' Z := by
    apply Subset.antisymm
    · rintro _ ⟨_, ⟨x, y, hx, hy, ha, rfl⟩, rfl⟩
      have mx : code x ∈ code '' pieceSet k i := ⟨x, hx, rfl⟩
      have my : code y ∈ code '' pieceSet k i := ⟨y, hy, rfl⟩
      refine ⟨(⟨_, mx⟩, ⟨_, my⟩), fun n hn ↦ ha n hn, ?_⟩
      simp only [dec_code, map_add]
    · rintro _ ⟨c, hc, rfl⟩
      refine ⟨_, ⟨dec c.1, dec c.2, dec_mem c.1, dec_mem c.2, fun n hn ↦ ?_, rfl⟩, map_add _ _ _⟩
      rw [code_dec, code_dec]
      exact hc n hn
  rw [himg]
  exact hZ.image (((continuous_ρ k i).comp continuous_fst).add
    ((continuous_ρ k i).comp continuous_snd))

private def H (k : ℕ → ℕ) (m : ℕ) : Set V :=
  {g | g.support.card ≤ m ∧ ∀ q : P, some q ∈ g.support → piece k (some q) ≠ 0 → q.val.1 < m}

private theorem H_mono (k : ℕ → ℕ) {a b : ℕ} (h : a ≤ b) : H k a ⊆ H k b :=
  fun _ hg ↦ ⟨hg.1.trans h, fun q hq hp ↦ (hg.2 q hq hp).trans_le h⟩

private theorem H_add {k : ℕ → ℕ} {a b : ℕ} {g h : V} (hg : g ∈ H k a) (hh : h ∈ H k b) :
    g + h ∈ H k (a + b) := by
  refine ⟨(support_add_card g h).trans (Nat.add_le_add hg.1 hh.1), fun q hq hp ↦ ?_⟩
  rcases mem_support_add' hq with hq | hq
  · exact (hg.2 q hq hp).trans_le (Nat.le_add_right _ _)
  · exact (hh.2 q hq hp).trans_le (Nat.le_add_left _ _)

private theorem D_subset_H (k : ℕ → ℕ) (i t : ℕ) : D k i t ⊆ H k (i + 2) := by
  classical
  rintro _ ⟨x, y, hx, hy, -, rfl⟩
  have hs : ∀ z ∈ (δ x + δ y).support, z = x ∨ z = y := by
    intro z hz
    rcases mem_support_add' hz with hz | hz
    · exact Or.inl (Finset.mem_singleton.1 (Finsupp.support_single_subset hz))
    · exact Or.inr (Finset.mem_singleton.1 (Finsupp.support_single_subset hz))
  refine ⟨?_, fun q hq hp ↦ ?_⟩
  · have h1 : (δ x).support.card ≤ 1 :=
      (Finset.card_le_card Finsupp.support_single_subset).trans (by simp)
    have h2 : (δ y).support.card ≤ 1 :=
      (Finset.card_le_card Finsupp.support_single_subset).trans (by simp)
    exact (support_add_card _ _).trans (by omega)
  · have hi : piece k (some q) = i := by
      rcases hs _ hq with h | h <;> rw [h]
      exacts [hx, hy]
    change (if k q.val.1 ∈ q.val.2 then 0 else q.val.1 + 1) ≠ 0 at hp
    change (if k q.val.1 ∈ q.val.2 then 0 else q.val.1 + 1) = i at hi
    split_ifs at hp hi with h
    · exact absurd rfl hp
    · omega

private theorem tube {k : ℕ → ℕ} {L C : Set V} (hL : ∀ m, (L ∩ H k m).Finite)
    (hC : IsCompact (ρ k '' C)) (hd : Disjoint C L) {m : ℕ} (hm : C ⊆ H k m) (i : ℕ) :
    ∃ t, Disjoint (C + D k i t) L := by
  have key : ∀ l ∈ L ∩ H k (m + (i + 2)), ∀ᶠ t in atTop, ∀ d ∈ D k i t, l + d ∉ C := by
    intro l hl
    have hl' : ρ k l ∈ (ρ k '' C)ᶜ := by
      rintro ⟨c, hc, h⟩
      exact hd.le_bot ⟨ρ_injective k h ▸ hc, hl.1⟩
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hC.isClosed.isOpen_compl _ hl'
    have hI : ∀ B ∈ (I : Set (Cl k)), ∀ᶠ t in atTop, ∀ d ∈ D k i t, ρ k d B = 0 := by
      intro B _
      classical
      obtain ⟨t0, ht0⟩ := B.property i
      filter_upwards [eventually_ge_atTop t0] with t ht
      rintro _ ⟨x, y, hx, hy, ha, rfl⟩
      rw [ρ_apply]
      exact χ_pair _ (ht0 x y hx hy (agree_mono ht ha))
    filter_upwards [(eventually_all_finite I.finite_toSet).2 hI] with t ht d hdD hC'
    refine hsub (fun B hB ↦ ?_) ⟨_, hC', rfl⟩
    rw [map_add, Pi.add_apply, ht B hB d hdD, add_zero]
    exact (hu B hB).2
  obtain ⟨t, ht⟩ := ((eventually_all_finite (hL _)).2 key).exists
  refine ⟨t, disjoint_left.2 ?_⟩
  rintro _ ⟨c, hc, d, hdD, rfl⟩ hcd
  refine ht _ ⟨hcd, H_add (hm hc) (D_subset_H _ _ _ hdD)⟩ d hdD ?_
  rwa [add_add_self]

private theorem exists_disjoint_of_H {k : ℕ → ℕ} {L : Set V} (h0 : (0 : V) ∉ L)
    (hL : ∀ m, (L ∩ H k m).Finite) :
    ∃ E : ℕ → Pt → Pt → Prop, (∀ n, Good (E n)) ∧ Disjoint (W E) L := by
  classical
  let State := {C : Set V // IsCompact (ρ k '' C) ∧ Disjoint C L ∧ ∃ m, C ⊆ H k m}
  have step : ∀ (j : ℕ) (S : State), ∃ t, Disjoint (S.val + D k j.unpair.2 t) L := by
    intro j S
    obtain ⟨m, hm⟩ := S.property.2.2
    exact tube hL S.property.1 S.property.2.1 hm _
  choose tt htt using step
  let next (j : ℕ) (S : State) : State := ⟨S.val ∪ (S.val + D k j.unpair.2 (tt j S)), by
    refine ⟨?_, disjoint_union_left.2 ⟨S.property.2.1, htt j S⟩, ?_⟩
    · rw [image_union, image_add]
      exact S.property.1.union (S.property.1.add (isCompact_D _ _ _))
    · obtain ⟨m, hm⟩ := S.property.2.2
      refine ⟨m + (j.unpair.2 + 2), union_subset (hm.trans (H_mono _ (Nat.le_add_right _ _))) ?_⟩
      rintro _ ⟨c, hc, d, hd, rfl⟩
      exact H_add (hm hc) (D_subset_H _ _ _ hd)⟩
  let start : State := ⟨{0}, by
    refine ⟨?_, disjoint_singleton_left.2 h0, 0, ?_⟩
    · rw [image_singleton]
      exact isCompact_singleton
    · rw [singleton_subset_iff]
      exact ⟨by simp, fun q hq ↦ by simp at hq⟩⟩
  let st : ℕ → State := fun j ↦ Nat.rec start next j
  let t : ℕ → ℕ := fun j ↦ tt j (st j)
  have hst : ∀ j, (st (j + 1)).val = (st j).val ∪ ((st j).val + D k j.unpair.2 (t j)) := fun _ ↦ rfl
  refine ⟨fun n x y ↦ piece k x = piece k y ∧ agree (t (Nat.pair n (piece k x))) x y,
    fun n ↦ ⟨fun x ↦ ⟨rfl, agree_refl _ _⟩, fun p ↦ ?_, ?_⟩, ?_⟩
  · refine ⟨max (t (Nat.pair n (piece k (some p)))) (p.val.1 + 1 + k p.val.1 + 1), fun y hy ↦ ?_⟩
    obtain ⟨q, rfl, hq, hmem⟩ :=
      agree_block hy (lt_of_lt_of_le (by omega) (le_max_right _ _))
    refine ⟨?_, agree_mono (le_max_left _ _) hy⟩
    have h := hmem (k p.val.1) (lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _))
    change (if k p.val.1 ∈ p.val.2 then 0 else p.val.1 + 1) =
      if k q.val.1 ∈ q.val.2 then 0 else q.val.1 + 1
    rw [hq]
    exact if_congr h.symm rfl rfl
  · refine ⟨t (Nat.pair n 0), {k}, fun q hq hf ↦ ?_⟩
    have hk := hf k (Finset.mem_singleton_self _)
    refine ⟨(ite_eq_left hk).symm, fun i hi ↦ ?_⟩
    have : i < q.val.1 := lt_of_lt_of_le hi hq
    exact (ite_eq_left this).symm
  · have mem : ∀ (x y : ℕ → Pt) (j : ℕ) (S : Finset ℕ),
        (∀ n ∈ S, piece k (x n) = piece k (y n) ∧
          agree (t (Nat.pair n (piece k (x n)))) (x n) (y n)) →
        (∀ n ∈ S, Nat.pair n (piece k (x n)) < j) →
        ∑ n ∈ S, (δ (x n) + δ (y n)) ∈ (st j).val := by
      intro x y j
      induction j with
      | zero =>
        intro S _ h
        obtain rfl : S = ∅ := Finset.eq_empty_of_forall_notMem fun n hn ↦ by
          have := h n hn
          omega
        rw [Finset.sum_empty]
        exact rfl
      | succ j ih =>
        intro S hxy h
        rw [hst]
        by_cases hex : ∃ n ∈ S, Nat.pair n (piece k (x n)) = j
        · obtain ⟨n0, hn0, hj⟩ := hex
          refine Or.inr ?_
          rw [← Finset.sum_erase_add S _ hn0]
          refine add_mem_add (ih _ (fun n hn ↦ hxy n (Finset.mem_of_mem_erase hn)) fun n hn ↦ ?_) ?_
          · have h1 := h n (Finset.mem_of_mem_erase hn)
            have h2 : Nat.pair n (piece k (x n)) ≠ j := by
              intro he
              rw [← hj, Nat.pair_eq_pair] at he
              exact Finset.ne_of_mem_erase hn he.1
            omega
          · have hi : j.unpair.2 = piece k (x n0) := by rw [← hj, Nat.unpair_pair]
            refine ⟨x n0, y n0, hi.symm, (hxy n0 hn0).1.symm.trans hi.symm, ?_, rfl⟩
            rw [← hj]
            exact (hxy n0 hn0).2
        · refine Or.inl (ih S hxy fun n hn ↦ ?_)
          have h1 := h n hn
          have h2 : Nat.pair n (piece k (x n)) ≠ j := fun he ↦ hex ⟨n, hn, he⟩
          omega
    refine disjoint_left.2 ?_
    rintro _ ⟨S, x, y, hxy, rfl⟩ hmem
    refine (st (S.sup (fun n ↦ Nat.pair n (piece k (x n))) + 1)).property.2.1.le_bot
      ⟨mem x y (S.sup (fun n ↦ Nat.pair n (piece k (x n))) + 1) S hxy fun n hn ↦ ?_, hmem⟩
    exact Nat.lt_succ_of_le (Finset.le_sup (f := fun n ↦ Nat.pair n (piece k (x n))) hn)

private theorem exists_disjoint {L : Set V} (h0 : (0 : V) ∉ L) (hL : ∀ j, (L ∩ K j).Finite) :
    ∃ E : ℕ → Pt → Pt → Prop, (∀ n, Good (E n)) ∧ Disjoint (W E) L := by
  classical
  have hk : ∀ r, ∃ a : ℕ, ∀ g ∈ L ∩ K (r + 1), ∀ q : P, some q ∈ g.support → a ∉ q.val.2 := by
    intro r
    obtain ⟨a, ha⟩ := Infinite.exists_notMem_finset
      ((hL (r + 1)).toFinset.biUnion fun g ↦ g.support.biUnion fun x ↦ x.elim ∅ fun q ↦ q.val.2)
    refine ⟨a, fun g hg q hq haq ↦ ha ?_⟩
    exact Finset.mem_biUnion.2 ⟨g, (hL _).mem_toFinset.2 hg, Finset.mem_biUnion.2 ⟨_, hq, haq⟩⟩
  choose k hk using hk
  refine exists_disjoint_of_H h0 (k := k) fun m ↦ (hL m).subset ?_
  rintro g ⟨hgL, hg⟩
  refine ⟨hgL, hg.1, fun x hx p hp ↦ ?_⟩
  subst hp
  by_contra hpm
  obtain ⟨y, hy, hmax⟩ := Finset.exists_max_image g.support
    (fun x ↦ x.elim 0 fun p ↦ p.val.1) ⟨_, hx⟩
  have hpy := hmax _ hx
  cases y with
  | none =>
    simp only [Option.elim_some, Option.elim_none] at hpy
    have h1 : g ∈ K (0 + 1) := by
      have hm0 : m = 0 ∨ 0 < m := Nat.eq_zero_or_pos m
      rcases hm0 with hm0 | hm0
      · have hc := hg.1
        rw [hm0, Nat.le_zero, Finset.card_eq_zero] at hc
        rw [hc] at hx
        simp at hx
      · omega
    have h2 := hk 0 g ⟨hgL, h1⟩ p hx
    have h3 : piece k (some p) ≠ 0 := by
      change (if k p.val.1 ∈ p.val.2 then 0 else p.val.1 + 1) ≠ 0
      rw [show p.val.1 = 0 by omega]
      rw [ite_eq_right h2]
      omega
    exact hpm (hg.2 p hx h3)
  | some q =>
    simp only [Option.elim_some] at hpy
    have h1 : g ∈ K (q.val.1 + 1) := by
      refine ⟨hg.1.trans (by omega), fun z hz z' hz' ↦ ?_⟩
      have := hmax z hz
      subst hz'
      simp only [Option.elim_some] at this
      omega
    have h2 := hk q.val.1 g ⟨hgL, h1⟩ q hy
    have h3 : piece k (some q) ≠ 0 := by
      change (if k q.val.1 ∈ q.val.2 then 0 else q.val.1 + 1) ≠ 0
      rw [ite_eq_right h2]
      omega
    have := hg.2 q hy h3
    omega

private theorem isClosed_of_finite {L : Set V} (hL : ∀ j, (L ∩ K j).Finite) : IsClosed L := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun g hg ↦ ?_)
  obtain ⟨j0, hj0⟩ := exists_K g
  have h0 : (0 : V) ∉ (fun w ↦ g + w) ⁻¹' L := by simpa using hg
  have hL' : ∀ j, (((fun w ↦ g + w) ⁻¹' L) ∩ K j).Finite := by
    intro j
    refine ((hL (j0 + j)).preimage (add_right_injective g).injOn).subset ?_
    rintro w ⟨hw, hwK⟩
    exact ⟨hw, K_add hj0 hwK⟩
  obtain ⟨E, hE, hd⟩ := exists_disjoint h0 hL'
  refine mem_of_superset (image_W_mem hE g) ?_
  rintro _ ⟨w, hw, rfl⟩ h
  exact hd.le_bot ⟨hw, h⟩

/-! ### Convergent sequences -/

private theorem eventually_mem_K {s : ℕ → V} {x : V} (hs : Tendsto s atTop (𝓝 x)) :
    ∃ j, ∀ᶠ n in atTop, s n ∈ K j := by
  by_contra h
  obtain ⟨j0, hj0⟩ := exists_K x
  have h' : ∀ j, ∃ n, j ≤ n ∧ s n ∉ K (j0 + j) := by
    intro j
    by_contra h'
    refine h ⟨j0 + j, ?_⟩
    filter_upwards [eventually_ge_atTop j] with n hn
    by_contra h''
    exact h' ⟨n, hn, h''⟩
  choose φ hφ hK using h'
  have hc : IsClosed (range (s ∘ φ)) := by
    refine isClosed_of_finite fun i ↦ ((finite_Iio i).image (s ∘ φ)).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hi⟩
    refine ⟨j, ?_, rfl⟩
    by_contra hij
    exact hK j (K_mono ((not_lt.1 hij).trans (Nat.le_add_left _ _)) hi)
  obtain ⟨j, hj⟩ := hc.mem_of_tendsto (hs.comp (tendsto_atTop_mono hφ tendsto_id))
    (Eventually.of_forall fun n ↦ mem_range_self n)
  exact hK j (by
    change (s ∘ φ) j ∈ _
    rw [hj]
    exact K_mono (Nat.le_add_right _ _) hj0)

private theorem remotely : QagtPartQ3.IsRemotelySequentialSpace V := by
  intro B hB
  have : ∃ j, (B ∩ K j).Infinite := by
    by_contra h
    exact hB (isClosed_of_finite fun j ↦ not_infinite.1 fun hi ↦ h ⟨j, hi⟩)
  obtain ⟨j, hj⟩ := this
  let u := hj.natEmbedding
  have hu : ∀ n, ∃ a, word j a = (u n).val := by
    intro n
    exact (Set.ext_iff.1 (range_word j) _).2 (u n).property.2
  choose a ha using hu
  obtain ⟨b, φ, hφ, hb⟩ := CompactSpace.tendsto_subseq a
  refine ⟨fun n ↦ (u (φ n)).val, word j b, fun m n h ↦ ?_, fun n ↦ (u _).property.1, ?_⟩
  · exact hφ.injective (u.injective (Subtype.ext h))
  · have := ((continuous_word j).tendsto b).comp hb
    refine this.congr fun n ↦ ?_
    exact ha _

/-- The nonzero letters coming from the blocks. -/
private noncomputable def A0 : Set V := range fun p : P ↦ δ (some p)

private theorem isClosed_A0_inter (j : ℕ) : IsClosed (A0 ∩ K (j + 1)) := by
  let Z : Set (code '' M (j + 1)) := {c | c.val ≠ code none}
  have hZ : IsClosed Z := by
    have h : Z = {c : code '' M (j + 1) | ∀ n < j + 1, c.val n = code none n}ᶜ := by
      ext c
      refine ⟨fun hc h ↦ hc ?_, fun hc h ↦ hc fun n _ ↦ by rw [h]⟩
      obtain ⟨x, hx, hxc⟩ := c.property
      cases x with
      | none => exact hxc.symm
      | some q =>
        have h1 := h q.val.1 (hx q rfl)
        rw [← hxc] at h1
        simp [code, lift] at h1
    rw [h]
    refine IsOpen.isClosed_compl (isOpen_iff_mem_nhds.2 fun c0 hc0 ↦ ?_)
    filter_upwards [continuous_subtypeVal.continuousAt.eventually (eventually_cyl c0.val (j + 1))]
      with c hc n hn
    rw [hc n hn]
    exact hc0 n hn
  have himg : A0 ∩ K (j + 1) = (fun c ↦ δ (dec c)) '' Z := by
    apply Subset.antisymm
    · rintro _ ⟨⟨p, rfl⟩, hK⟩
      have hp : some p ∈ M (j + 1) :=
        hK.2 _ (by simp)
      have hm : code (some p) ∈ code '' M (j + 1) := ⟨_, hp, rfl⟩
      refine ⟨⟨_, hm⟩, fun h ↦ ?_, by simp only [dec_code]⟩
      have := code_injective (show code (some p) = code none from h)
      simp at this
    · rintro _ ⟨c, hc, rfl⟩
      have hm := dec_mem c
      cases hd : dec c with
      | none =>
        refine absurd ?_ hc
        rw [← code_dec c, hd]
      | some p =>
        refine ⟨⟨p, by simp only [hd]⟩, ?_, fun x hx ↦ ?_⟩
        · exact (Finset.card_le_card Finsupp.support_single_subset).trans (by simp)
        · change x ∈ (δ (dec c)).support at hx
          rw [Finset.mem_singleton.1 (Finsupp.support_single_subset hx)]
          exact hm
  rw [himg]
  exact (hZ.isCompact.image (continuous_letter _)).isClosed

private theorem not_isClosed_A0 : ¬ IsClosed A0 := by
  intro h
  have hn : δ none ∉ A0 := by
    rintro ⟨p, hp⟩
    have := Finsupp.single_left_injective (one_ne_zero (α := ZMod 2)) hp
    simp at this
  obtain ⟨_, ⟨E, hE, rfl⟩, hs⟩ := (hasBasis _).mem_iff.1 (h.isOpen_compl.mem_nhds hn)
  obtain ⟨N, F, hF⟩ := (hE 0).2.2
  let r := max N F.card
  have hcard : (F.image fun f ↦ f r).card ≤ r := Finset.card_image_le.trans (le_max_right _ _)
  let q : P := ⟨(r, F.image fun f ↦ f r), hcard⟩
  have hR : E 0 none (some q) :=
    hF q (le_max_left _ _) fun f hf ↦ Finset.mem_image_of_mem (fun f ↦ f r) hf
  refine hs ⟨δ none + δ (some q), ⟨{0}, fun _ ↦ none, fun _ ↦ some q, ?_, by simp⟩, ?_⟩ ⟨q, rfl⟩
  · intro n hn
    rw [Finset.mem_singleton.1 hn]
    exact hR
  · change δ none + (δ none + δ (some q)) = δ (some q)
    rw [add_comm (δ none) (δ (some q)), add_comm, add_add_self]

private theorem isSeqClosed_A0 : IsSeqClosed A0 := by
  intro s x hs hx
  obtain ⟨j, hj⟩ := eventually_mem_K hx
  refine ((isClosed_A0_inter j).mem_of_tendsto hx ?_).1
  filter_upwards [hj] with n hn
  exact ⟨hs n, K_mono (Nat.le_succ _) hn⟩

private theorem not_sequential : ¬ SequentialSpace V :=
  fun _ ↦ not_isClosed_A0 isSeqClosed_A0.isClosed

/-! ### The sequential coreflection -/

private theorem coreflection : @QagtPartQ3.IsKOmegaSpace V (QagtPartQ3.seqCoreflectionTop V) := by
  have hcont : ∀ j, @Continuous (A j) V _ (QagtPartQ3.seqCoreflectionTop V) (word j) := by
    intro j
    refine continuous_generateFrom_iff.2 fun U hU ↦ ?_
    refine isClosed_compl_iff.1 (IsSeqClosed.isClosed fun a b ha hab ↦ ?_)
    exact hU (word j ∘ a) (word j b) ha (((continuous_word j).tendsto b).comp hab)
  refine ⟨K, fun j ↦ ?_, iUnion_eq_univ_iff.2 exists_K, fun F hF ↦ ?_⟩
  · rw [← range_word]
    exact @isCompact_range _ _ _ (QagtPartQ3.seqCoreflectionTop V) _ _ (hcont j)
  · refine @IsClosed.mk V (QagtPartQ3.seqCoreflectionTop V) F
      (isOpen_generateFrom_of_mem fun s x hs hx hxF ↦ hxF ?_)
    have hsF : ∀ n, s n ∈ F := fun n ↦ not_not.1 (hs n)
    obtain ⟨j, hj⟩ := eventually_mem_K hx
    obtain ⟨j0, hj0⟩ := exists_K x
    obtain ⟨N, hN⟩ := eventually_atTop.1 hj
    have hu : ∀ n, ∃ a, word (max j j0) a = s (n + N) := by
      intro n
      have : s (n + N) ∈ K (max j j0) := K_mono (le_max_left _ _) (hN _ (Nat.le_add_left _ _))
      rwa [← range_word] at this
    choose a ha using hu
    obtain ⟨b, φ, hφ, hb⟩ := CompactSpace.tendsto_subseq a
    have h1 := ((continuous_word (max j j0)).tendsto b).comp hb
    have h2 : Tendsto (fun n ↦ s (φ n + N)) atTop (𝓝 x) :=
      hx.comp ((tendsto_add_atTop_nat N).comp hφ.tendsto_atTop)
    have hbx : word (max j j0) b = x := tendsto_nhds_unique (h1.congr fun n ↦ ha _) h2
    have hclosed : IsClosed (word (max j j0) ⁻¹' F) := by
      have hc : @Continuous (A (max j j0)) (K (max j j0)) _
          (@instTopologicalSpaceSubtype V _ (QagtPartQ3.seqCoreflectionTop V))
          (fun a ↦ ⟨word _ a, range_word (max j j0) ▸ mem_range_self a⟩) := by
        let _ : TopologicalSpace V := QagtPartQ3.seqCoreflectionTop V
        exact (hcont _).subtype_mk _
      exact @IsClosed.preimage _ _ _
        (@instTopologicalSpaceSubtype V _ (QagtPartQ3.seqCoreflectionTop V)) _ hc _ (hF _)
    rw [← hbx]
    exact hclosed.mem_of_tendsto hb (Eventually.of_forall fun n ↦ by
      change word _ (a (φ n)) ∈ F
      rw [ha]
      exact hsF _)

/-! ### The two catalogue statements -/

/-- TBE-OP-1564: there is a countable remotely sequential non-sequential Hausdorff group whose
sequential coreflection is `k_ω`. -/
theorem proved1564 :
    QagtPartQ3.HrusakShibakovRemotelySeqNonSeqGroupKOmegaCoreflectionZfc :=
  ⟨Multiplicative V, inferInstance, inferInstance,
    inferInstanceAs (Countable V), inferInstance, inferInstanceAs (T2Space V), remotely,
    not_sequential, coreflection⟩

/-- TBE-OP-1560: a countable strongly groomed Hausdorff group need be neither first countable
nor `k_ω`. -/
theorem disproved1560 :
    ¬ QagtPartQ3.HrusakShibakovEveryCountableStronglyGroomedGroupC1OrKOmega := by
  intro h
  have hsg : QagtPartQ3.IsStronglyGroomedSpace V := by
    intro B hB
    by_cases hc : IsClosed B
    · have hu : B = univ := by rw [← hc.closure_eq, hB.closure_eq]
      obtain ⟨s, x, hs, -, hx⟩ := remotely A0 not_isClosed_A0
      exact ⟨s, x, hs, fun n ↦ hu ▸ mem_univ _, hx⟩
    · exact remotely B hc
  rcases h (Multiplicative V) (inferInstanceAs (Countable V)) inferInstance
    (inferInstanceAs (T2Space V)) hsg with h1 | ⟨C, hC, hcov, hdet⟩
  · have : FirstCountableTopology V := h1
    exact not_sequential inferInstance
  · change ℕ → Set V at C
    have hsub : ∀ n, ∃ j, C n ⊆ K j := by
      intro n
      by_contra hn
      have h' : ∀ j, ∃ c ∈ C n, c ∉ K j := fun j ↦ not_subset.1 fun h ↦ hn ⟨j, h⟩
      choose c hcC hcK using h'
      have hfin : ∀ B ⊆ range c, IsClosed B := by
        intro B hB
        refine isClosed_of_finite fun i ↦ ((finite_Iio i).image c).subset ?_
        rintro y ⟨hy, hi⟩
        obtain ⟨j, rfl⟩ := hB hy
        refine ⟨j, ?_, rfl⟩
        by_contra hij
        exact hcK j (K_mono (not_lt.1 hij) hi)
      have hinf : (range c).Infinite := by
        intro hf
        have : ∀ y ∈ range c, ∀ᶠ j in atTop, y ∈ K j := by
          intro y _
          obtain ⟨j0, hj0⟩ := exists_K y
          filter_upwards [eventually_ge_atTop j0] with j hj
          exact K_mono hj hj0
        obtain ⟨j, hj⟩ := ((eventually_all_finite hf).2 this).exists
        exact hcK j (hj _ (mem_range_self j))
      have hcomp : IsCompact (range c) :=
        (hC n : IsCompact (C n)).of_isClosed_subset (hfin _ Subset.rfl)
          (range_subset_iff.2 hcC)
      have hdisc : IsDiscrete (range c) := by
        refine ⟨discreteTopology_iff_forall_isClosed.2 fun B ↦ ?_⟩
        have : B = Subtype.val ⁻¹' (Subtype.val '' B) :=
          (preimage_image_eq _ Subtype.val_injective).symm
        rw [this]
        refine (hfin _ ?_).preimage continuous_subtypeVal
        rintro _ ⟨y, -, rfl⟩
        exact y.property
      exact hinf (hcomp.finite hdisc)
    refine not_isClosed_A0 (hdet A0 fun n ↦ ?_)
    obtain ⟨j, hj⟩ := hsub n
    have : (Subtype.val : C n → V) ⁻¹' A0 = Subtype.val ⁻¹' (A0 ∩ K (j + 1)) := by
      ext y
      exact ⟨fun hy ↦ ⟨hy, K_mono (Nat.le_succ _) (hj y.property)⟩, And.left⟩
    change IsClosed ((Subtype.val : C n → V) ⁻¹' A0)
    rw [this]
    exact (isClosed_A0_inter j).preimage continuous_subtypeVal

end TopologyByExample.OpenProblems.Resolved.TbeOp1564
