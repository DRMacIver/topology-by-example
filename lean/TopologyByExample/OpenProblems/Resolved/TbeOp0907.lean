/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import Mathlib.Analysis.Normed.Lp.lpSpace

/-!
# A metrizable space with no completion preserving the small inductive dimension

There is a metrizable space `X` with a base of clopen sets such that no completely metrizable space
containing `X` densely has a base of clopen sets (TBE-OP-0907, a question of Kulesza, Levy and
Matveev in *Open Problems in Topology II*).

The points of `X` are determined by a real number `x` together with two sequences of labels. The
labels are shown in the topology only through metric hedgehogs, whose spine heights are distances to
the complements of two sequences of open sets. A label is required to lie outside a fixed set `B`
over the `i`-th open set and inside `B` on its boundary. The clopen pieces of the open sets then
give a clopen base. The set `B` is obtained by a diagonal argument on a set of labels of size `κ`
with `2 ^ κ ≤ κ ^ ℵ₀`: given few closed relations whose projections miss `B`, there is a label
outside `B` missed by all the projections. It follows that every countable intersection of open sets
containing `X` contains a whole copy of the line, so every completion of `X` contains a path.

The construction and the argument follow the note of Claude and Cinna Davis, *Metrizable spaces
whose completions all have larger small inductive dimension* (2026),
<https://itsdavis.com/solved-conjectures/results/metric-completions-ind/proof/>,
which credits L. Wiman and Codex for the underlying construction. Here the interval is replaced by
the line and the open sets are complements of finite unions of closed intervals.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Filter Topology Cardinal TopologicalSpace Metric
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ContinuaAndDimension
open scoped ENNReal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp0907

/-- The diagonal set of labels. -/
private theorem exists_diagonal (P : Type) [Nonempty P] :
    ∃ (D : Type) (_ : TopologicalSpace D) (_ : DiscreteTopology D) (B : Set (ℕ → D)),
      B.Nonempty ∧ Bᶜ.Nonempty ∧
      ∀ R : P → Set ((ℕ → D) × (ℕ → ℕ → D)), (∀ p, IsClosed (R p)) →
        (∀ p, ∀ z ∈ R p, z.1 ∉ B) → ∃ c ∉ B, ∀ p t, (c, t) ∉ R p := by
  let lam : ℕ → Cardinal.{0} := fun n ↦ Nat.rec (max ℵ₀ #P) (fun _ c ↦ 2 ^ c) n
  let κ := Cardinal.sum lam
  have h0 : max ℵ₀ #P ≤ κ := le_sum lam 0
  have hinf : ℵ₀ ≤ κ := (le_max_left _ _).trans h0
  have hP : #P ≤ κ := (le_max_right _ _).trans h0
  have hpow : 2 ^ κ ≤ κ ^ ℵ₀ :=
    calc 2 ^ κ = Cardinal.prod fun n ↦ 2 ^ lam n := power_sum _ _
      _ ≤ Cardinal.prod fun _ : ℕ ↦ κ := prod_le_prod _ _ fun n ↦ le_sum lam (n + 1)
      _ = κ ^ ℵ₀ := by simp
  let D := κ.out
  have hD : #D = κ := mk_out κ
  let _ : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have : Infinite D := infinite_iff.2 (hD ▸ hinf)
  let tr : ℕ → (ℕ → D) × (ℕ → ℕ → D) → List (D × List D) := fun n z ↦
    List.ofFn fun i : Fin n ↦ (z.1 i, List.ofFn fun j : Fin n ↦ z.2 i j)
  let Fam := P → {R : Set ((ℕ → D) × (ℕ → ℕ → D)) // IsClosed R}
  have hcl : #{R : Set ((ℕ → D) × (ℕ → ℕ → D)) // IsClosed R} ≤ 2 ^ κ := by
    have hL : #(List (D × List D)) = κ := by
      rw [mk_list_eq_mk, mk_prod]
      simp only [lift_id, mk_list_eq_mk, hD]
      exact mul_eq_self hinf
    let T : {R : Set ((ℕ → D) × (ℕ → ℕ → D)) // IsClosed R} → Set (List (D × List D)) :=
      fun R ↦ {l | ∃ n, ∃ z ∈ R.val, tr n z = l}
    have hmem : ∀ R z, (∀ n, tr n z ∈ T R) → z ∈ R.val := by
      intro R z hz
      have H : ∀ n, ∃ w ∈ R.val, tr n w = tr n z := by
        intro n
        obtain ⟨m, w, hw, h⟩ := hz n
        have hmn : m = n := by simpa [tr] using congrArg List.length h
        subst hmn
        exact ⟨w, hw, h⟩
      choose w hwR hw using H
      have hco : ∀ n i, i < n → (w n).1 i = z.1 i ∧ ∀ j < n, (w n).2 i j = z.2 i j := by
        intro n i hi
        have h := congrFun (List.ofFn_injective (hw n)) ⟨i, hi⟩
        obtain ⟨h1, h2⟩ := Prod.mk.inj h
        exact ⟨h1, fun j hj ↦ congrFun (List.ofFn_injective h2) ⟨j, hj⟩⟩
      refine R.property.mem_of_tendsto (b := atTop) (f := w) ?_ (Eventually.of_forall hwR)
      refine Tendsto.prodMk_nhds (tendsto_pi_nhds.2 fun i ↦ ?_)
        (tendsto_pi_nhds.2 fun i ↦ tendsto_pi_nhds.2 fun j ↦ ?_)
      · refine tendsto_const_nhds.congr' ?_
        filter_upwards [eventually_gt_atTop i] with n hn
        exact (hco n i hn).1.symm
      · refine tendsto_const_nhds.congr' ?_
        filter_upwards [eventually_gt_atTop i, eventually_gt_atTop j] with n hn hn'
        exact ((hco n i hn).2 j hn').symm
    have hT : Injective T := by
      intro R R' h
      refine Subtype.ext (Set.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩)
      · exact hmem R' z fun n ↦ h ▸ ⟨n, z, hz, rfl⟩
      · exact hmem R z fun n ↦ h ▸ ⟨n, z, hz, rfl⟩
    exact (mk_le_of_injective hT).trans_eq (by rw [mk_set, hL])
  have hfam : #Fam ≤ #(ℕ → D) := by
    have h1 : #(ℕ → D) = κ ^ ℵ₀ := by simp [hD]
    have h2 : #Fam = #{R : Set ((ℕ → D) × (ℕ → ℕ → D)) // IsClosed R} ^ #P := by simp [Fam]
    rw [h1, h2]
    refine le_trans ?_ hpow
    refine (power_le_power_right hcl).trans ?_
    rw [← power_mul]
    exact power_le_power_left two_ne_zero
      ((mul_le_mul_right hP κ).trans_eq (mul_eq_self hinf))
  obtain ⟨enc⟩ := (Cardinal.le_def _ _).1 hfam
  let B : Set (ℕ → D) := {c | ∃ R : Fam, enc R = c ∧ ∃ p, ∃ z ∈ (R p).val, z.1 = c}
  refine ⟨D, ⊥, ⟨rfl⟩, B, ?_, ?_, ?_⟩
  · let R : Fam := fun _ ↦ ⟨univ, isClosed_univ⟩
    obtain ⟨p⟩ := ‹Nonempty P›
    exact ⟨enc R, R, rfl, p, (enc R, fun _ ↦ enc R), mem_univ _, rfl⟩
  · let R : Fam := fun _ ↦ ⟨∅, isClosed_empty⟩
    refine ⟨enc R, fun ⟨R', hR', p, z, hz, _⟩ ↦ ?_⟩
    rw [enc.injective hR'] at hz
    exact hz
  · intro R hR hmiss
    let R' : Fam := fun p ↦ ⟨R p, hR p⟩
    refine ⟨enc R', ?_, fun p t h ↦ ?_⟩
    · rintro ⟨R'', hR'', p, z, hz, hzc⟩
      rw [enc.injective hR''] at hz
      exact hmiss p z hz (hzc ▸ ⟨R', rfl, p, z, hz, hzc⟩)
    · exact hmiss p _ h ⟨R', rfl, p, _, h, rfl⟩

/-- One stage of the construction of the two sequences of open sets. -/
private theorem exists_step (E : Fin 2 → Finset ℝ) (hE : Disjoint (E 0) (E 1)) (a b : ℝ)
    (hab : a < b) :
    ∃ (p : Fin 2 → ℝ) (r : ℝ) (E' : Fin 2 → Finset ℝ), Disjoint (E' 0) (E' 1) ∧ 0 < r ∧
      (∀ k, p k ∈ Ioo a b) ∧ (∀ k, E k ⊆ E' k) ∧
      (∀ k x, infDist x ((insert (p k) (E k) : Finset ℝ) : Set ℝ) = r → x ∈ E' k) ∧
      ∀ x, infDist x ((insert (p 0) (E 0) : Finset ℝ) : Set ℝ) ≤ r →
        infDist x ((insert (p 1) (E 1) : Finset ℝ) : Set ℝ) ≤ r → False := by
  obtain ⟨p0, hp0, hp0'⟩ := (Ioo_infinite hab).exists_notMem_finset (E 0 ∪ E 1)
  obtain ⟨p1, hp1, hp1'⟩ := (Ioo_infinite hab).exists_notMem_finset (insert p0 (E 0 ∪ E 1))
  simp only [Finset.mem_insert, Finset.mem_union, not_or] at hp0' hp1'
  let p : Fin 2 → ℝ := ![p0, p1]
  let S : Fin 2 → Finset ℝ := fun k ↦ insert (p k) (E k)
  have hS : ∀ s ∈ S 0, ∀ t ∈ S 1, s ≠ t := by
    intro s hs t ht hst
    subst hst
    rcases Finset.mem_insert.1 hs with h | h <;> rcases Finset.mem_insert.1 ht with h' | h'
    · exact hp1'.1 (h'.symm.trans h)
    · exact hp0'.2 ((show s = p0 from h) ▸ h')
    · exact hp1'.2.1 ((show s = p1 from h') ▸ h)
    · exact Finset.disjoint_left.1 hE h h'
  have hne : (S 0 ×ˢ S 1).Nonempty :=
    (Finset.insert_nonempty _ _).product (Finset.insert_nonempty _ _)
  obtain ⟨m, hm, hmin⟩ := (S 0 ×ˢ S 1).exists_min_image (fun q ↦ |q.1 - q.2|) hne
  rw [Finset.mem_product] at hm
  have hpos : 0 < |m.1 - m.2| := abs_pos.2 (sub_ne_zero.2 (hS _ hm.1 _ hm.2))
  set r := |m.1 - m.2| / 3 with hr
  have hr0 : 0 < r := by positivity
  let E' : Fin 2 → Finset ℝ := fun k ↦
    E k ∪ ((S k).image (· + r) ∪ (S k).image (· - r))
  have hnear : ∀ k, ∀ u ∈ E' k, ∃ s ∈ S k, |u - s| ≤ r := by
    intro k u hu
    simp only [E', Finset.mem_union, Finset.mem_image] at hu
    rcases hu with hu | ⟨s, hs, rfl⟩ | ⟨s, hs, rfl⟩
    · exact ⟨u, Finset.mem_insert_of_mem hu, by simpa using hr0.le⟩
    · exact ⟨s, hs, by simp [abs_of_pos hr0]⟩
    · exact ⟨s, hs, by simp [abs_of_pos hr0]⟩
  have hfar : ∀ u s t, s ∈ S 0 → t ∈ S 1 → |u - s| ≤ r → |u - t| ≤ r → False := by
    intro u s t hs ht h1 h2
    have h3 := hmin (s, t) (Finset.mem_product.2 ⟨hs, ht⟩)
    have h4 := abs_sub_le s u t
    rw [abs_sub_comm s u] at h4
    simp only at h3
    linarith
  refine ⟨p, r, E', ?_, hr0, ?_, fun k ↦ Finset.subset_union_left, ?_, ?_⟩
  · refine Finset.disjoint_left.2 fun u h0 h1 ↦ ?_
    obtain ⟨s, hs, hsu⟩ := hnear 0 u h0
    obtain ⟨t, ht, htu⟩ := hnear 1 u h1
    exact hfar u s t hs ht hsu htu
  · intro k
    fin_cases k
    · exact hp0
    · exact hp1
  · intro k x hx
    obtain ⟨s, hs, hsx⟩ := (S k).finite_toSet.isCompact.exists_infDist_eq_dist
      ⟨p k, Finset.mem_insert_self _ _⟩ x
    have h : |x - s| = r := by rw [← Real.dist_eq, ← hsx]; exact hx
    simp only [E', Finset.mem_union, Finset.mem_image]
    rcases (abs_eq hr0.le).1 h with h | h
    · exact Or.inr (Or.inl ⟨s, hs, by linarith⟩)
    · exact Or.inr (Or.inr ⟨s, hs, by linarith⟩)
  · intro x h0 h1
    have H : ∀ k, infDist x ↑(S k) ≤ r → ∃ s ∈ S k, |x - s| ≤ r := by
      intro k hk
      obtain ⟨s, hs, hsx⟩ := (S k).finite_toSet.isCompact.exists_infDist_eq_dist
        ⟨p k, Finset.mem_insert_self _ _⟩ x
      exact ⟨s, hs, by rw [← Real.dist_eq, ← hsx]; exact hk⟩
    obtain ⟨s, hs, hsx⟩ := H 0 h0
    obtain ⟨t, ht, htx⟩ := H 1 h1
    exact hfar x s t hs ht hsx htx

/-- The two sequences of open sets, given as the positivity sets of the functions `φ k i`. -/
private theorem exists_family :
    ∃ φ : Fin 2 → ℕ → ℝ → ℝ, (∀ k i, Continuous (φ k i)) ∧
      (∀ k m i x, m < i → φ k m x = 0 → φ k i x < 0) ∧
      (∀ i x, 0 < φ 0 i x ∨ 0 < φ 1 i x) ∧
      ∀ l u, l < u → ∃ i, ∀ k, ∃ t ∈ Ioo l u, φ k i t ≤ 0 := by
  obtain ⟨q, hq⟩ := exists_surjective_nat (ℚ × ℚ)
  let a : ℕ → ℝ := fun i ↦ (q i).1
  let b : ℕ → ℝ := fun i ↦ if (q i).1 < (q i).2 then ((q i).2 : ℝ) else (q i).1 + 1
  have hab : ∀ i, a i < b i := by
    intro i
    simp only [a, b]
    split
    · exact_mod_cast ‹(q i).1 < (q i).2›
    · exact lt_add_one _
  let State := {E : Fin 2 → Finset ℝ // Disjoint (E 0) (E 1)}
  choose p r E' hdisj hr hp hsub hlev hfar using
    fun (s : State) (i : ℕ) ↦ exists_step s.val s.property (a i) (b i) (hab i)
  let st : ℕ → State := fun n ↦
    Nat.rec ⟨fun _ ↦ ∅, by simp⟩ (fun i s ↦ ⟨E' s i, hdisj s i⟩) n
  have hmono : ∀ k, Monotone fun n ↦ (st n).val k := fun k ↦
    monotone_nat_of_le_succ fun n ↦ hsub (st n) n k
  refine ⟨fun k i x ↦ infDist x ↑(insert (p (st i) i k) ((st i).val k)) - r (st i) i,
    fun k i ↦ (continuous_infDist_pt _).sub continuous_const, ?_, ?_, ?_⟩
  · intro k m i x hmi hx
    have h1 : x ∈ (st (m + 1)).val k := hlev (st m) m k x (sub_eq_zero.1 hx)
    have h2 : x ∈ (st i).val k := hmono k (Nat.succ_le_of_lt hmi) h1
    change infDist x _ - _ < 0
    rw [infDist_zero_of_mem (Finset.mem_coe.2 (Finset.mem_insert_of_mem h2))]
    simpa using hr (st i) i
  · intro i x
    by_contra h
    rw [not_or, not_lt, not_lt, sub_nonpos, sub_nonpos] at h
    exact hfar (st i) i x h.1 h.2
  · intro l u hlu
    obtain ⟨c, hlc, hcu⟩ := exists_rat_btwn hlu
    obtain ⟨d, hcd, hdu⟩ := exists_rat_btwn hcu
    obtain ⟨i, hi⟩ := hq (c, d)
    have hcd' : c < d := by exact_mod_cast hcd
    have ha : a i = c := by simp [a, hi]
    have hb : b i = d := by simp [b, hi, hcd']
    refine ⟨i, fun k ↦ ⟨p (st i) i k, ?_, ?_⟩⟩
    · have h := hp (st i) i k
      rw [ha, hb] at h
      exact ⟨hlc.trans h.1, h.2.trans hdu⟩
    · change infDist _ _ - _ ≤ 0
      rw [infDist_zero_of_mem (Finset.mem_coe.2 (Finset.mem_insert_self _ _))]
      simpa using (hr (st i) i).le

/-- The metric hedgehog with one spine for every label. -/
private abbrev Hedge (D : Type) := lp (fun _ : ℕ → D ↦ ℝ) ∞

section Sequence

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D]

open scoped Classical in
/-- The hedgehog coordinates of the point over `x` with labels `a`. -/
private noncomputable def hedge (φ : ℕ → ℝ → ℝ) (x : ℝ) (a : ℕ → ℕ → D) : ℕ → Hedge D :=
  fun i ↦ lp.single ∞ (a i) (max 0 (φ i x))

/-- The coordinates coming from one sequence of labels. -/
private noncomputable def coord (φ : ℕ → ℝ → ℝ) (x : ℝ) (a : ℕ → ℕ → D) :
    (ℕ → ℕ → D) × (ℕ → Hedge D) := (a, hedge φ x a)

/-- Labels are outside `B` over the `i`-th open set and inside `B` on its boundary. -/
private def Adm (φ : ℕ → ℝ → ℝ) (B : Set (ℕ → D)) (x : ℝ) (a : ℕ → ℕ → D) : Prop :=
  ∀ i, (0 < φ i x → a i ∉ B) ∧ (φ i x = 0 → a i ∈ B)

omit [TopologicalSpace D] [DiscreteTopology D] in
private theorem hedge_pos (φ : ℕ → ℝ → ℝ) (x : ℝ) (a : ℕ → ℕ → D) (i : ℕ) (c : ℕ → D) :
    0 < hedge φ x a i c ↔ 0 < φ i x ∧ a i = c := by
  classical
  rcases eq_or_ne (a i) c with h | h
  · subst h
    simp [hedge]
  · simp [hedge, h, h.symm]

omit [DiscreteTopology D] in
private theorem continuous_coord {φ : ℕ → ℝ → ℝ} (hφ : ∀ i, Continuous (φ i))
    (a : ℕ → ℕ → D) : Continuous fun x ↦ coord φ x a := by
  classical
  refine continuous_const.prodMk (continuous_pi fun i ↦ ?_)
  exact (lp.isometry_single (a i)).continuous.comp (continuous_const.max (hφ i))

omit [DiscreteTopology D] in
/-- The recursive choice of one sequence of labels. -/
private theorem exists_labels {Q : Type} (φ : ℕ → ℝ → ℝ)
    (hφ : ∀ m i x, m < i → φ m x = 0 → φ i x < 0) (B : Set (ℕ → D)) (hB : Bᶜ.Nonempty)
    (hdiag : ∀ R : Q × ℝ × ℕ → Set ((ℕ → D) × (ℕ → ℕ → D)), (∀ p, IsClosed (R p)) →
      (∀ p, ∀ z ∈ R p, z.1 ∉ B) → ∃ c ∉ B, ∀ p t, (c, t) ∉ R p)
    (F : Q → ℝ → ℕ → Set ((ℕ → ℕ → D) × (ℕ → Hedge D))) (hF : ∀ q x j, IsClosed (F q x j))
    (hadm : ∀ q x j a, Adm φ B x a → coord φ x a ∉ F q x j) :
    ∃ a : ℕ → ℕ → D, (∀ i, a i ∉ B) ∧ ∀ q x j, coord φ x a ∉ F q x j := by
  classical
  obtain ⟨c0, hc0⟩ := hB
  let glue : (ℕ → ℕ → D) → ℕ → (ℕ → D) → (ℕ → ℕ → D) → ℕ → ℕ → D := fun pre i c t m ↦
    if m < i then pre m else if m = i then c else t (m - i - 1)
  have step : ∀ (i : ℕ) (pre : ℕ → ℕ → D), ∃ c ∉ B, (∀ m < i, pre m ∉ B) →
      ∀ q x j t, φ i x = 0 → coord φ x (glue pre i c t) ∉ F q x j := by
    intro i pre
    by_cases hpre : ∀ m < i, pre m ∉ B
    swap
    · exact ⟨c0, hc0, fun h ↦ absurd h hpre⟩
    let R : Q × ℝ × ℕ → Set ((ℕ → D) × (ℕ → ℕ → D)) := fun p ↦
      {z | φ i p.2.1 = 0 ∧ coord φ p.2.1 (glue pre i z.1 z.2) ∈ F p.1 p.2.1 p.2.2}
    have hR : ∀ p, IsClosed (R p) := by
      rintro ⟨q, x, j⟩
      by_cases hx : φ i x = 0
      swap
      · have : R (q, x, j) = ∅ := eq_empty_of_forall_notMem fun z hz ↦ hx hz.1
        rw [this]
        exact isClosed_empty
      have hg : Continuous fun z : (ℕ → D) × (ℕ → ℕ → D) ↦ glue pre i z.1 z.2 := by
        refine continuous_pi fun m ↦ ?_
        by_cases h1 : m < i
        · simp only [glue, ite_eq_left h1]
          exact continuous_const
        by_cases h2 : m = i
        · simp only [glue, ite_eq_right h1, ite_eq_left h2]
          exact continuous_fst
        simp only [glue, ite_eq_right h1, ite_eq_right h2]
        exact (continuous_apply _).comp continuous_snd
      have hh : Continuous fun z : (ℕ → D) × (ℕ → ℕ → D) ↦
          hedge φ x (glue pre i z.1 z.2) := by
        refine continuous_pi fun m ↦ ?_
        by_cases h1 : m < i
        · simp only [hedge, glue, ite_eq_left h1]
          exact continuous_const
        have h2 : φ m x ≤ 0 := by
          rcases eq_or_lt_of_le (not_lt.1 h1) with h | h
          · exact h ▸ hx.le
          · exact (hφ i m x h hx).le
        simp only [hedge, max_eq_left h2, lp.single_zero]
        exact continuous_const
      exact isClosed_const.inter ((hF q x j).preimage (hg.prodMk hh))
    have hmiss : ∀ p, ∀ z ∈ R p, z.1 ∉ B := by
      rintro ⟨q, x, j⟩ z ⟨hx, hz⟩ hzB
      refine hadm q x j _ (fun m ↦ ?_) hz
      rcases lt_trichotomy m i with h | h | h
      · simp only [glue, ite_eq_left h]
        refine ⟨fun _ ↦ hpre m h, fun h0 ↦ ?_⟩
        exact absurd (hφ m i x h h0) (by rw [hx]; exact lt_irrefl 0)
      · subst h
        simp only [glue, lt_irrefl, ite_false, ite_true]
        exact ⟨fun h0 ↦ absurd h0 (by rw [hx]; exact lt_irrefl 0), fun _ ↦ hzB⟩
      · have := hφ i m x h hx
        exact ⟨fun h0 ↦ absurd h0 (not_lt.2 this.le), fun h0 ↦ absurd h0 this.ne⟩
    obtain ⟨c, hc, hct⟩ := hdiag R hR hmiss
    exact ⟨c, hc, fun _ q x j t hx h ↦ hct (q, x, j) t ⟨hx, h⟩⟩
  choose c hcB hc using step
  let pre : ℕ → ℕ → ℕ → D := fun n ↦
    Nat.rec (fun _ ↦ c0) (fun n f ↦ Function.update f n (c n f)) n
  let a : ℕ → ℕ → D := fun n ↦ c n (pre n)
  have hpre : ∀ n m, m < n → pre n m = a m := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      intro m hm
      change Function.update (pre n) n (c n (pre n)) m = a m
      rcases eq_or_lt_of_le (Nat.le_of_lt_succ hm) with h | h
      · subst h
        rw [Function.update_self]
      · rw [Function.update_of_ne h.ne, ih m h]
  have haB : ∀ i, a i ∉ B := fun i ↦ hcB i (pre i)
  refine ⟨a, haB, fun q x j ↦ ?_⟩
  by_cases h : ∃ i, φ i x = 0
  swap
  · exact hadm q x j a fun i ↦ ⟨fun _ ↦ haB i, fun h0 ↦ absurd ⟨i, h0⟩ h⟩
  obtain ⟨i, hi⟩ := h
  have hga : glue (pre i) i (a i) (fun m ↦ a (i + 1 + m)) = a := by
    funext m
    rcases lt_trichotomy m i with h | h | h
    · simp only [glue, ite_eq_left h, hpre i m h]
    · subst h
      simp only [glue, lt_irrefl, ite_false, ite_true]
    · simp only [glue, ite_eq_right h.not_gt, ite_eq_right h.ne']
      congr 1
      omega
  have := hc i (pre i) (fun m hm ↦ hpre i m hm ▸ haB m) q x j (fun m ↦ a (i + 1 + m)) hi
  change coord φ x (glue (pre i) i (a i) fun m ↦ a (i + 1 + m)) ∉ F q x j at this
  rwa [hga] at this

variable {X : Type} [TopologicalSpace X] {φ : ℕ → ℝ → ℝ} {B : Set (ℕ → D)} {f : X → ℝ}
  {a : X → ℕ → ℕ → D}

/-- The clopen sets of points over a clopen piece of the `i`-th open set with a fixed label. -/
private theorem isClopen_piece (hφ : ∀ i, Continuous (φ i)) (hf : Continuous f)
    (ha : ∀ i, Continuous fun p ↦ a p i) (hh : ∀ i, Continuous fun p ↦ hedge φ (f p) (a p) i)
    (hadm : ∀ p, Adm φ B (f p) (a p)) (i : ℕ) {c : ℕ → D} (hc : c ∉ B) {W : Set ℝ}
    (hW : IsOpen W) (hcl : ∀ z ∈ closure W, 0 < φ i z → z ∈ W) :
    IsClopen {p | f p ∈ W ∧ 0 < φ i (f p) ∧ a p i = c} := by
  refine ⟨?_, ?_⟩
  · have : {p | f p ∈ W ∧ 0 < φ i (f p) ∧ a p i = c} =
        f ⁻¹' closure W ∩ {p | 0 ≤ φ i (f p)} ∩ (fun p ↦ a p i) ⁻¹' {c} := by
      ext p
      refine ⟨fun h ↦ ⟨⟨subset_closure h.1, h.2.1.le⟩, h.2.2⟩, fun ⟨⟨h1, h2⟩, h3⟩ ↦ ?_⟩
      have h4 : 0 < φ i (f p) := lt_of_le_of_ne h2 fun h ↦ hc (h3 ▸ (hadm p i).2 h.symm)
      exact ⟨hcl _ h1 h4, h4, h3⟩
    rw [this]
    exact ((isClosed_closure.preimage hf).inter
      (isClosed_le continuous_const ((hφ i).comp hf))).inter (isClosed_singleton.preimage (ha i))
  · have : {p | f p ∈ W ∧ 0 < φ i (f p) ∧ a p i = c} =
        f ⁻¹' W ∩ {p | 0 < hedge φ (f p) (a p) i c} := by
      ext p
      exact and_congr_right fun _ ↦ (hedge_pos _ _ _ _ _).symm
    rw [this]
    have he : Continuous fun p ↦ hedge φ (f p) (a p) i c :=
      (lp.evalCLM ℝ (fun _ : ℕ → D ↦ ℝ) ∞ c).continuous.comp (hh i)
    exact (hW.preimage hf).inter (isOpen_lt continuous_const he)

/-- Clopen neighbourhoods control the label coordinates once they control `x`. -/
private theorem tendsto_coord (hφ : ∀ i, Continuous (φ i)) (hf : Continuous f)
    (ha : ∀ i, Continuous fun p ↦ a p i) (hh : ∀ i, Continuous fun p ↦ hedge φ (f p) (a p) i)
    (hadm : ∀ p, Adm φ B (f p) (a p)) {q : X} {K : Filter X}
    (hK : ∀ V, IsClopen V → q ∈ V → V ∈ K) (hfK : Tendsto f K (𝓝 (f q))) :
    Tendsto (fun p ↦ coord φ (f p) (a p)) K (𝓝 (coord φ (f q) (a q))) := by
  classical
  refine Tendsto.prodMk_nhds (tendsto_pi_nhds.2 fun i ↦ tendsto_pi_nhds.2 fun j ↦ ?_)
    (tendsto_pi_nhds.2 fun i ↦ ?_)
  · have hc : IsClopen ((fun p ↦ a p i j) ⁻¹' {a q i j}) :=
      (isClopen_discrete _).preimage ((continuous_apply j).comp (ha i))
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [hK _ hc rfl] with p hp
    exact (mem_singleton_iff.1 hp).symm
  have hmax : Tendsto (fun p ↦ max 0 (φ i (f p))) K (𝓝 (max 0 (φ i (f q)))) :=
    ((continuous_const.max (hφ i)).tendsto (f q)).comp hfK
  by_cases hq : 0 < φ i (f q)
  · have hc : a q i ∉ B := (hadm q i).1 hq
    have hV := isClopen_piece hφ hf ha hh hadm i hc isOpen_univ fun _ _ _ ↦ mem_univ _
    have h1 := ((lp.isometry_single (E := fun _ : ℕ → D ↦ ℝ) (p := ∞) (a q i)).continuous.tendsto
      _).comp hmax
    refine h1.congr' ?_
    filter_upwards [hK _ hV ⟨mem_univ _, hq, rfl⟩] with p hp
    simp only [comp_apply, hedge, hp.2.2]
  · have h0 : max 0 (φ i (f q)) = 0 := max_eq_left (not_lt.1 hq)
    have h1 : hedge φ (f q) (a q) i = 0 := by simp only [hedge, h0, lp.single_zero]
    rw [h1]
    refine tendsto_zero_iff_norm_tendsto_zero.2 ?_
    have h2 := hmax.norm
    rw [h0, norm_zero] at h2
    refine h2.congr fun p ↦ ?_
    exact (lp.norm_single (E := fun _ : ℕ → D ↦ ℝ) ENNReal.zero_lt_top (a p i)
      (max 0 (φ i (f p)))).symm

end Sequence

/-- Every completion of a subspace `S` of a metrizable space contains a path, as soon as every
countable intersection of open sets containing `S` does. -/
private theorem exists_opens {E Y : Type} [TopologicalSpace E] [MetrizableSpace E]
    [TopologicalSpace Y] [IsCompletelyMetrizableSpace Y] (S : Set E) (π : E → ℝ)
    (hπ : Continuous π) (e : S → Y) (he : IsEmbedding e) :
    ∃ O : ℕ → Set E, (∀ n, IsOpen (O n)) ∧ (∀ n, S ⊆ O n) ∧
      ∀ γ : ℝ → E, Continuous γ → (∀ x n, γ x ∈ O n) → (∀ x, π (γ x) = x) →
        ∃ δ : ℝ → Y, Continuous δ ∧ δ 0 ≠ δ 1 := by
  let _ := metrizableSpaceMetric E
  let _ := upgradeIsCompletelyMetrizable Y
  have hopen : ∀ (s : S) (N : Set S), IsOpen N → s ∈ N →
      ∃ O : Set E, IsOpen O ∧ s.val ∈ O ∧ ∀ t : S, t.val ∈ O → t ∈ N := by
    intro s N hN hs
    obtain ⟨O, hO, hON⟩ := isOpen_induced_iff.1 hN
    refine ⟨O, hO, ?_, fun t ht ↦ ?_⟩
    · rw [← hON] at hs
      exact hs
    · rw [← hON]
      exact ht
  let A : ℕ → Set E := fun n ↦
    ⋃₀ {O | IsOpen O ∧ ∀ s t : S, s.val ∈ O → t.val ∈ O → dist (e s) (e t) ≤ 1 / (n + 1)}
  have hAo : ∀ n, IsOpen (A n) := fun n ↦ isOpen_sUnion fun _ h ↦ h.1
  have hSA : ∀ n, S ⊆ A n := by
    intro n x hx
    have hε : (0 : ℝ) < 1 / (n + 1) / 2 := by positivity
    have hN : IsOpen (e ⁻¹' ball (e ⟨x, hx⟩) (1 / (n + 1) / 2)) :=
      isOpen_ball.preimage he.continuous
    obtain ⟨O, hO, hxO, hON⟩ := hopen ⟨x, hx⟩ _ hN (mem_ball_self hε)
    refine ⟨O, ⟨hO, fun s t hs ht ↦ ?_⟩, hxO⟩
    have h1 : dist (e s) (e ⟨x, hx⟩) < 1 / (n + 1) / 2 := hON s hs
    have h2 : dist (e t) (e ⟨x, hx⟩) < 1 / (n + 1) / 2 := hON t ht
    linarith [dist_triangle_right (e s) (e t) (e ⟨x, hx⟩)]
  obtain ⟨C, hCo, hC⟩ := isClosed_closure.isGδ.eq_iInter_nat (s := closure S)
  let G : Set E := closure S ∩ ⋂ n, A n
  have hSG : ∀ s : S, s.val ∈ G := fun s ↦
    ⟨subset_closure s.property, mem_iInter.2 fun n ↦ hSA n s.property⟩
  let j : S → G := fun s ↦ ⟨s.val, hSG s⟩
  have hjd : DenseRange j := by
    change Dense (range j)
    rw [Subtype.dense_iff]
    intro x hx
    have : (Subtype.val : G → E) '' range j = S := by
      rw [← range_comp]
      exact Subtype.range_coe
    rw [this]
    exact hx.1
  have hj : IsDenseInducing j :=
    ⟨(IsEmbedding.subtypeVal.codRestrict G hSG).isInducing, hjd⟩
  have hlim : ∀ z : G, ∃ y, Tendsto e (comap j (𝓝 z)) (𝓝 y) := by
    intro z
    have := hj.comap_nhds_neBot z
    refine CompleteSpace.complete (Metric.cauchy_iff.2 ⟨map_neBot, fun ε hε ↦ ?_⟩)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨O, ⟨hO, hOd⟩, hzO⟩ := mem_iInter.1 z.property.2 n
    have hmem : j ⁻¹' (Subtype.val ⁻¹' O) ∈ comap j (𝓝 z) :=
      preimage_mem_comap ((hO.preimage continuous_subtypeVal).mem_nhds hzO)
    refine ⟨e '' (j ⁻¹' (Subtype.val ⁻¹' O)), image_mem_map hmem, ?_⟩
    rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩
    exact (hOd s t hs ht).trans_lt hn
  let g : G → Y := hj.extend e
  have hg : Continuous g := hj.continuous_extend hlim
  have hgj : ∀ s, g (j s) = e s := fun s ↦ hj.extend_eq he.continuous s
  let H : Set Y := ⋃₀ {W | IsOpen W ∧ ∀ s t : S, e s ∈ W → e t ∈ W → dist (π s) (π t) ≤ 1 / 3}
  have hHo : IsOpen H := isOpen_sUnion fun _ h ↦ h.1
  have heH : ∀ s, e s ∈ H := by
    intro s
    have hN : IsOpen {t : S | dist (π t) (π s) < 1 / 6} :=
      isOpen_lt ((hπ.comp continuous_subtypeVal).dist continuous_const) continuous_const
    obtain ⟨W, hW, hWN⟩ := he.isInducing.isOpen_iff.1 hN
    have hsW : s ∈ e ⁻¹' W := by
      rw [hWN]
      change dist (π s) (π s) < 1 / 6
      rw [dist_self]
      norm_num
    refine ⟨W, ⟨hW, fun t u ht hu ↦ ?_⟩, hsW⟩
    have ht' : t ∈ e ⁻¹' W := ht
    have hu' : u ∈ e ⁻¹' W := hu
    rw [hWN] at ht' hu'
    have h1 : dist (π t) (π s) < 1 / 6 := ht'
    have h2 : dist (π u) (π s) < 1 / 6 := hu'
    linarith [dist_triangle_right (π t) (π u) (π s)]
  obtain ⟨V, hVo, hV⟩ := isOpen_induced_iff.1 (hHo.preimage hg)
  have hSV : S ⊆ V := by
    intro x hx
    have : j ⟨x, hx⟩ ∈ g ⁻¹' H := by
      rw [mem_preimage, hgj]
      exact heH _
    rw [← hV] at this
    exact this
  refine ⟨fun n ↦ C n ∩ A n ∩ V, fun n ↦ ((hCo n).inter (hAo n)).inter hVo, fun n x hx ↦ ?_,
    fun γ hγ hγO hπγ ↦ ?_⟩
  · have : x ∈ ⋂ n, C n := hC ▸ subset_closure hx
    exact ⟨⟨mem_iInter.1 this n, hSA n hx⟩, hSV hx⟩
  have hγG : ∀ x, γ x ∈ G := by
    intro x
    refine ⟨?_, mem_iInter.2 fun n ↦ (hγO x n).1.2⟩
    rw [hC]
    exact mem_iInter.2 fun n ↦ (hγO x n).1.1
  let γ' : ℝ → G := fun x ↦ ⟨γ x, hγG x⟩
  refine ⟨g ∘ γ', hg.comp (hγ.subtype_mk _), fun heq ↦ ?_⟩
  have h0 : γ' 0 ∈ g ⁻¹' H := by
    rw [← hV]
    exact (hγO 0 0).2
  obtain ⟨W, ⟨hW, hWd⟩, h0W⟩ := h0
  have near : ∀ x : ℝ, g (γ' x) ∈ W → ∃ s : S, e s ∈ W ∧ dist (π s) x < 1 / 4 := by
    intro x hx
    have hN : IsOpen (g ⁻¹' W ∩ {z : G | dist (π z) x < 1 / 4}) :=
      (hW.preimage hg).inter (isOpen_lt
        ((hπ.comp continuous_subtypeVal).dist continuous_const) continuous_const)
    have hx' : γ' x ∈ g ⁻¹' W ∩ {z : G | dist (π z) x < 1 / 4} := by
      refine ⟨hx, ?_⟩
      change dist (π (γ x)) x < 1 / 4
      rw [hπγ, dist_self]
      norm_num
    obtain ⟨s, hs⟩ := hjd.exists_mem_open hN ⟨_, hx'⟩
    exact ⟨s, hgj s ▸ hs.1, hs.2⟩
  obtain ⟨s, hs, hs0⟩ := near 0 h0W
  obtain ⟨t, ht, ht1⟩ := near 1 (by
    change (g ∘ γ') 1 ∈ W
    rw [← heq]
    exact h0W)
  have h1 := hWd s t hs ht
  have h2 := dist_triangle4 (0 : ℝ) (π s) (π t) 1
  rw [dist_comm] at hs0
  rw [dist_comm 0 (π s)] at h2
  rw [dist_comm] at hs0
  have h3 : dist (0 : ℝ) 1 = 1 := by simp
  linarith

theorem proved : MetricSpaceNoIndPreservingCompletion := by
  obtain ⟨φ, hφc, hφ, hcover, hsep⟩ := exists_family
  obtain ⟨D₁, _, _, B₁, _, hB₁, hdiag₁⟩ := exists_diagonal (Unit × ℝ × ℕ)
  have : Nonempty (ℕ → D₁) := ⟨hB₁.some⟩
  obtain ⟨D₂, _, _, B₂, _, hB₂, hdiag₂⟩ := exists_diagonal ((ℕ → ℕ → D₁) × ℝ × ℕ)
  let E := ℝ × ((ℕ → ℕ → D₁) × (ℕ → Hedge D₁)) × ((ℕ → ℕ → D₂) × (ℕ → Hedge D₂))
  let ι : ℝ → (ℕ → ℕ → D₁) → (ℕ → ℕ → D₂) → E := fun x a b ↦
    (x, coord (φ 0) x a, coord (φ 1) x b)
  let S : Set E := {z | ∃ x a b, Adm (φ 0) B₁ x a ∧ Adm (φ 1) B₂ x b ∧ z = ι x a b}
  have hS : ∀ q : S, Adm (φ 0) B₁ q.val.1 q.val.2.1.1 ∧ Adm (φ 1) B₂ q.val.1 q.val.2.2.1 ∧
      q.val = ι q.val.1 q.val.2.1.1 q.val.2.2.1 := by
    rintro ⟨_, x, a, b, ha, hb, rfl⟩
    exact ⟨ha, hb, rfl⟩
  have hX : SmallInductiveDimLe 0 S := by
    intro q U hU hqU
    let T : Set (Set S) := {V | IsClopen V ∧ q ∈ V}
    let K : Filter S := ⨅ V ∈ T, 𝓟 V
    have hbasis : K.HasBasis (fun V ↦ V ∈ T) id :=
      hasBasis_biInf_principal (s := id)
        (fun V hV W hW ↦ ⟨V ∩ W, ⟨hV.1.inter hW.1, hV.2, hW.2⟩, inter_subset_left,
          inter_subset_right⟩) ⟨univ, isClopen_univ, mem_univ _⟩
    have hK : ∀ V : Set S, IsClopen V → q ∈ V → V ∈ K := fun V h h' ↦
      hbasis.mem_of_mem (i := V) ⟨h, h'⟩
    have hf : Continuous fun p : S ↦ p.val.1 := continuous_fst.comp continuous_subtypeVal
    have ha₁ : ∀ i, Continuous fun p : S ↦ p.val.2.1.1 i := fun i ↦
      (continuous_apply i).comp (continuous_fst.comp (continuous_fst.comp
        (continuous_snd.comp continuous_subtypeVal)))
    have ha₂ : ∀ i, Continuous fun p : S ↦ p.val.2.2.1 i := fun i ↦
      (continuous_apply i).comp (continuous_fst.comp (continuous_snd.comp
        (continuous_snd.comp continuous_subtypeVal)))
    have hc₁ : ∀ p : S, p.val.2.1 = coord (φ 0) p.val.1 p.val.2.1.1 := fun p ↦
      congrArg (fun z : E ↦ z.2.1) (hS p).2.2
    have hc₂ : ∀ p : S, p.val.2.2 = coord (φ 1) p.val.1 p.val.2.2.1 := fun p ↦
      congrArg (fun z : E ↦ z.2.2) (hS p).2.2
    have hh₁ : ∀ i, Continuous fun p : S ↦ hedge (φ 0) p.val.1 p.val.2.1.1 i := by
      intro i
      have : Continuous fun p : S ↦ p.val.2.1.2 i :=
        (continuous_apply i).comp (continuous_snd.comp (continuous_fst.comp
          (continuous_snd.comp continuous_subtypeVal)))
      exact this.congr fun p ↦ congrFun (congrArg Prod.snd (hc₁ p)) i
    have hh₂ : ∀ i, Continuous fun p : S ↦ hedge (φ 1) p.val.1 p.val.2.2.1 i := by
      intro i
      have : Continuous fun p : S ↦ p.val.2.2.2 i :=
        (continuous_apply i).comp (continuous_snd.comp (continuous_snd.comp
          (continuous_snd.comp continuous_subtypeVal)))
      exact this.congr fun p ↦ congrFun (congrArg Prod.snd (hc₂ p)) i
    have hfK : Tendsto (fun p : S ↦ p.val.1) K (𝓝 q.val.1) := by
      have key : ∀ l u, l < u → (q.val.1 ≤ l ∨ u ≤ q.val.1) → ∀ W : ℝ → Set ℝ,
          (∀ t ∈ Ioo l u, IsOpen (W t)) → (∀ t ∈ Ioo l u, q.val.1 ∈ W t) →
          (∀ t ∈ Ioo l u, ∀ z ∈ closure (W t), z ≠ t → z ∈ W t) →
          ∃ t ∈ Ioo l u, ∀ᶠ p in K, p.val.1 ∈ W t := by
        intro l u hlu _ W hWo hqW hWc
        obtain ⟨i, hi⟩ := hsep l u hlu
        have hne : ∀ k, ∀ t, φ k i t ≤ 0 → ∀ z, 0 < φ k i z → z ≠ t := by
          intro k t ht z hz h
          exact absurd (h ▸ hz) (not_lt.2 ht)
        rcases hcover i q.val.1 with h | h
        · obtain ⟨t, ht, ht0⟩ := hi 0
          have hV := isClopen_piece (hφc 0) hf ha₁ hh₁ (fun p ↦ (hS p).1) i
            (((hS q).1 i).1 h) (hWo t ht) fun z hz h0 ↦ hWc t ht z hz (hne 0 t ht0 z h0)
          refine ⟨t, ht, mem_of_superset (hK _ hV ⟨hqW t ht, h, rfl⟩) fun p hp ↦ hp.1⟩
        · obtain ⟨t, ht, ht0⟩ := hi 1
          have hV := isClopen_piece (hφc 1) hf ha₂ hh₂ (fun p ↦ (hS p).2.1) i
            (((hS q).2.1 i).1 h) (hWo t ht) fun z hz h0 ↦ hWc t ht z hz (hne 1 t ht0 z h0)
          refine ⟨t, ht, mem_of_superset (hK _ hV ⟨hqW t ht, h, rfl⟩) fun p hp ↦ hp.1⟩
      refine tendsto_order.2 ⟨fun l hl ↦ ?_, fun u hu ↦ ?_⟩
      · obtain ⟨t, ht, h⟩ := key l q.val.1 hl (Or.inr le_rfl) Ioi (fun _ _ ↦ isOpen_Ioi)
          (fun t ht ↦ ht.2) fun t _ z hz hne ↦ by
            rw [closure_Ioi] at hz
            exact lt_of_le_of_ne hz hne.symm
        exact h.mono fun p hp ↦ ht.1.trans hp
      · obtain ⟨t, ht, h⟩ := key q.val.1 u hu (Or.inl le_rfl) Iio (fun _ _ ↦ isOpen_Iio)
          (fun t ht ↦ ht.1) fun t _ z hz hne ↦ by
            rw [closure_Iio] at hz
            exact lt_of_le_of_ne hz hne
        exact h.mono fun p hp ↦ lt_trans hp ht.2
    have h₁ := tendsto_coord (hφc 0) hf ha₁ hh₁ (fun p ↦ (hS p).1) hK hfK
    have h₂ := tendsto_coord (hφc 1) hf ha₂ hh₂ (fun p ↦ (hS p).2.1) hK hfK
    have hval : Tendsto (Subtype.val : S → E) K (𝓝 q.val) := by
      have h := hfK.prodMk_nhds (h₁.prodMk_nhds h₂)
      rw [← hc₁ q, ← hc₂ q] at h
      refine h.congr fun p ↦ ?_
      rw [← hc₁ p, ← hc₂ p]
    have hle : K ≤ 𝓝 q := tendsto_id'.1 (tendsto_subtype_rng.2 hval)
    obtain ⟨V, hV, hVU⟩ := hbasis.mem_iff.1 (hle (hU.mem_nhds hqU))
    exact ⟨V, hV.1.isOpen, hV.2, hVU, hV.1.frontier_eq⟩
  refine ⟨S, inferInstance, inferInstance, fun Y _ hY he ↦ ⟨0, fun hiff ↦ ?_⟩⟩
  obtain ⟨e, he, -⟩ := he
  have hYdim : SmallInductiveDimLe 0 Y := hiff.2 hX
  obtain ⟨O, hOo, hSO, hO⟩ := exists_opens S (fun z : E ↦ z.1) continuous_fst e he
  have hmem : ∀ x a b, Adm (φ 0) B₁ x a → Adm (φ 1) B₂ x b → ∀ n, ι x a b ∈ O n :=
    fun x a b ha hb n ↦ hSO n ⟨x, a, b, ha, hb, rfl⟩
  obtain ⟨b, -, hb⟩ := exists_labels (Q := ℕ → ℕ → D₁) (φ 1) (hφ 1) B₂ hB₂ hdiag₂
    (fun a x n ↦ {c | Adm (φ 0) B₁ x a ∧ (x, coord (φ 0) x a, c) ∈ (O n)ᶜ})
    (fun a x n ↦ isClosed_const.inter ((hOo n).isClosed_compl.preimage
      (continuous_const.prodMk (continuous_const.prodMk continuous_id))))
    fun a x n b hb h ↦ h.2 (hmem x a b h.1 hb n)
  have hb' : ∀ x a, Adm (φ 0) B₁ x a → ∀ n, ι x a b ∈ O n := fun x a ha n ↦
    by_contra fun h ↦ hb a x n ⟨ha, h⟩
  obtain ⟨a, -, ha⟩ := exists_labels (Q := Unit) (φ 0) (hφ 0) B₁ hB₁ hdiag₁
    (fun _ x n ↦ {c | (x, c, coord (φ 1) x b) ∈ (O n)ᶜ})
    (fun _ x n ↦ (hOo n).isClosed_compl.preimage
      (continuous_const.prodMk (continuous_id.prodMk continuous_const)))
    fun _ x n a ha h ↦ h (hb' x a ha n)
  have hγ : Continuous fun x ↦ ι x a b :=
    continuous_id.prodMk ((continuous_coord (hφc 0) a).prodMk (continuous_coord (hφc 1) b))
  obtain ⟨δ, hδ, hne⟩ := hO _ hγ (fun x n ↦ by_contra fun h ↦ ha () x n h) fun _ ↦ rfl
  obtain ⟨V, hVo, h0, hVU, hfr⟩ := hYdim (δ 0) {δ 1}ᶜ isOpen_compl_singleton hne
  have hV : IsClopen (δ ⁻¹' V) :=
    (isClopen_iff_frontier_eq_empty.2 hfr).preimage hδ
  rcases isClopen_iff.1 hV with h | h
  · exact (h ▸ h0 : (0 : ℝ) ∈ (∅ : Set ℝ))
  · have h1 : (1 : ℝ) ∈ δ ⁻¹' V := h ▸ mem_univ _
    exact hVU h1 rfl

end TopologyByExample.OpenProblems.Resolved.TbeOp0907
