/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Axioms.ClubGuessingStar
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# A separable Moore space with Lindelöf pointwise function space under diamond

Use countably many isolated nodes and an uncountable family of branches. Each
branch is the limit of its initial segments. Diamond lets us choose the branches
so any cover of the function space by finite evaluation tests has a countable
subcover. At a correct guess, a function escaping the initial tests will be
continuous on later branches even as a function of the branch parameter. Tests
using later branches then reflect to earlier tests, a contradiction.

The example and the outline of the proof are due to A. Dow and P. Simon (*Spaces of
continuous functions over a Ψ-space*, Topology Appl. 153 (2006), 2260–2271, Theorem 5),
who use binary strings.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.MooreCp

open OrdinalCombinatorics TkachukCpOpenProblems

private abbrev I := OrdinalCombinatorics.OmegaOne
private abbrev Z := ℕ → ℕ
private abbrev D := Σ n : ℕ, Fin n → ℕ

private def node (x : Z) (n : ℕ) : D := ⟨n, fun i ↦ x i.val⟩

private def vals (g : D → ℝ) (x : Z) (n : ℕ) := g (node x n)

private theorem cont_vals (g : D → ℝ) (n : ℕ) : Continuous fun x ↦ vals g x n := by
  let f (s : Fin n → ℕ) : ℝ := g ⟨n, s⟩
  exact (continuous_of_discreteTopology (f := f)).comp
    (continuous_pi (fun i : Fin n ↦ continuous_apply i.val))

private noncomputable def valAt (g : D → ℝ) (x : Z) := limUnder atTop (vals g x)

private def Converges (g : D → ℝ) (x : Z) :=
  Tendsto (vals g x) atTop (𝓝 (valAt g x))

private def small (g : D → ℝ) (k n : ℕ) : Set Z :=
  {x | ∀ m ≥ n, dist (vals g x m) (vals g x n) ≤ 1 / ((k : ℝ) + 1)}

private theorem closed_small (g : D → ℝ) (k n : ℕ) : IsClosed (small g k n) := by
  rw [show small g k n = ⋂ m ≥ n,
    {x | dist (vals g x m) (vals g x n) ≤ 1 / ((k : ℝ) + 1)} from by ext; simp [small]]
  exact isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
    isClosed_le ((cont_vals g m).dist (cont_vals g n)) continuous_const

private def stable (g : D → ℝ) (k : ℕ) : Set Z := ⋃ n, interior (small g k n)

private def Good (g : D → ℝ) := ∀ k, Dense (stable g k)

private theorem open_stable (g : D → ℝ) (k : ℕ) : IsOpen (stable g k) :=
  isOpen_iUnion fun _ ↦ isOpen_interior

private theorem stable_converges {g : D → ℝ} {x : Z} (h : ∀ k, x ∈ stable g k) :
    Converges g x := by
  refine tendsto_nhds_limUnder (cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff'.mpr ?_))
  intro ε hε
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
  obtain ⟨n, hn⟩ := mem_iUnion.mp (h k)
  exact ⟨n, fun m hm ↦ lt_of_le_of_lt (interior_subset hn m hm) hk⟩

private theorem small_lim {g : D → ℝ} {x : Z} (hx : Converges g x) {k n : ℕ}
    (h : x ∈ small g k n) : dist (valAt g x) (vals g x n) ≤ 1 / ((k : ℝ) + 1) :=
  le_of_tendsto (hx.dist tendsto_const_nhds) (eventually_atTop.mpr ⟨n, h⟩)

private theorem stable_open {g : D → ℝ} {x : Z} (h : ∀ k, x ∈ stable g k)
    {V : Set ℝ} (hv : IsOpen V) (hx : valAt g x ∈ V) :
    ∃ W : Set Z, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, Converges g y → valAt g y ∈ V := by
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp hv _ hx
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < ε / 3 from by positivity)
  obtain ⟨n, hn⟩ := mem_iUnion.mp (h k)
  refine ⟨interior (small g k n) ∩ (fun z ↦ vals g z n) ⁻¹'
    Metric.ball (vals g x n) (ε / 3),
    isOpen_interior.inter (Metric.isOpen_ball.preimage (cont_vals g n)),
    ⟨hn, Metric.mem_ball_self (by positivity)⟩, fun y hy hyc ↦ hb ?_⟩
  have h1 := (small_lim hyc (interior_subset hy.1)).trans_lt hk
  have h2 : dist (vals g y n) (vals g x n) < ε / 3 := hy.2
  have h3 := (small_lim (stable_converges h) (interior_subset hn)).trans_lt hk
  rw [dist_comm] at h3
  rw [Metric.mem_ball]
  exact (dist_triangle4 _ _ _ _).trans_lt (show dist (valAt g y) (vals g y n) +
    dist (vals g y n) (vals g x n) + dist (vals g x n) (valAt g x) < ε from by linarith)

private theorem dense_decide {A : Set Z} (_h : IsClosed A) : Dense (Aᶜ ∪ interior A) := by
  refine dense_iff_inter_open.mpr fun U hu ⟨x, hx⟩ ↦ ?_
  by_cases hs : U ⊆ A
  · exact ⟨x, hx, Or.inr (interior_maximal hs hu hx)⟩
  obtain ⟨y, hy, hyn⟩ := not_subset.mp hs
  exact ⟨y, hy, Or.inl hyn⟩

private theorem dense_compl (x : Z) : Dense ({x}ᶜ : Set Z) := by
  intro y
  by_cases h : y = x
  · subst y
    let w (n : ℕ) := Function.update x n (x n + 1)
    have ht : Tendsto w atTop (𝓝 x) := by
      refine tendsto_pi_nhds.mpr fun i ↦ tendsto_nhds_of_eventually_eq ?_
      filter_upwards [eventually_gt_atTop i] with n hn
      exact Function.update_of_ne hn.ne _ _
    refine mem_closure_of_tendsto ht (Eventually.of_forall fun n hn ↦ ?_)
    have he : w n = x := hn
    have hbad := congrFun he n
    simp [w] at hbad
  exact subset_closure h

private theorem select_branch {J : Type} [Countable J] (t : J → Z)
    (v : J → D → ℝ) (hv : ∀ i, Good (v i))
    (g u : D → ℝ) (hg : Good g) :
    ∃ x : Z, (∀ i, x ≠ t i) ∧ (∀ i k, x ∈ stable (v i) k) ∧ (∀ k, x ∈ stable g k) ∧
      (Converges u x → Good u) := by
  let S : (J ⊕ (J × ℕ) ⊕ ℕ ⊕ (ℕ × ℕ)) → Set Z := fun j ↦ match j with
    | .inl i => {t i}ᶜ
    | .inr (.inl (i,k)) => stable (v i) k
    | .inr (.inr (.inl k)) => stable g k
    | .inr (.inr (.inr (k,n))) => (small u k n)ᶜ ∪ interior (small u k n)
  have ho (j) : IsOpen (S j) := by
    rcases j with i | ⟨i, k⟩ | k | ⟨k, n⟩
    · exact isClosed_singleton.isOpen_compl
    · exact open_stable _ _
    · exact open_stable _ _
    exact (closed_small _ _ _).isOpen_compl.union isOpen_interior
  have hd (j) : Dense (S j) := by
    rcases j with i | ⟨i, k⟩ | k | ⟨k, n⟩
    · exact dense_compl (t i)
    · exact hv i k
    · exact hg k
    exact dense_decide (closed_small _ _ _)
  have hd' := dense_iInter_of_isOpen ho hd
  have claim : ∃ x ∈ ⋂ j, S j, Converges u x → Good u := by
    by_contra! h
    obtain ⟨x, hx⟩ := hd'.nonempty
    obtain ⟨_, hu⟩ := h x hx
    unfold Good at hu
    push Not at hu
    obtain ⟨k, hk⟩ := hu
    apply hk
    refine hd'.mono fun z hz ↦ ?_
    obtain ⟨n, hn⟩ := Metric.cauchySeq_iff'.mp (h z hz).1.cauchySeq _ Nat.one_div_pos_of_nat
    have hm : z ∈ small u k n := fun m hmn ↦ (hn m hmn).le
    exact mem_iUnion.mpr ⟨n, (show z ∈ (small u k n)ᶜ ∪ interior (small u k n) from
      mem_iInter.mp hz (.inr (.inr (.inr (k, n))))).resolve_left (fun hn ↦ hn hm)⟩
  obtain ⟨x, hx, hg⟩ := claim
  exact ⟨x, fun i ↦ mem_iInter.mp hx (.inl i),
    fun i k ↦ mem_iInter.mp hx (.inr (.inl (i, k))),
    fun k ↦ mem_iInter.mp hx (.inr (.inr (.inl k))), hg⟩

private abbrev Coord := D ⊕ I
private abbrev Box := ↥(countableBasis ℝ)
private abbrev Patch := ↥(countableBasis Z)
private abbrev Test := Finset (Coord × Box)

private instance : Countable Box := (countable_countableBasis ℝ).to_subtype
private instance : Countable Patch := (countable_countableBasis Z).to_subtype

section Cardinality

open Cardinal

private theorem card_i : #I = ℵ₁ := by simp [I]

private theorem code_exists : Nonempty (Test ↪ I) := by
  classical
  rw [← Cardinal.le_def, card_i]
  refine (mk_le_of_surjective List.toFinset_surjective).trans
    ((mk_list_le_max _).trans (max_le aleph0_lt_aleph_one.le ?_))
  rw [mk_prod, mk_sum, lift_id, lift_id, lift_id, lift_id, card_i]
  have h₁ : #D ≤ ℵ₁ := mk_le_aleph0.trans aleph0_lt_aleph_one.le
  have h₂ : #Box ≤ ℵ₁ := mk_le_aleph0.trans aleph0_lt_aleph_one.le
  exact (mul_le_mul' ((add_le_add h₁ le_rfl).trans_eq
    (add_eq_self aleph0_lt_aleph_one.le)) h₂).trans_eq (mul_eq_self aleph0_lt_aleph_one.le)

private theorem enumerate (h : Diamond) : ∃ u : I → D → ℝ, Surjective u := by
  classical
  have hcard : #(D → ℝ) ≤ #I := by
    rw [mk_arrow, lift_id, lift_id, card_i, ← h.continuum_hypothesis, mk_real]
    exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0
  rw [Cardinal.le_def] at hcard
  obtain ⟨e⟩ := hcard
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

end Cardinality

private noncomputable def read (p : I → Z) (g : D → ℝ) : Coord → ℝ
  | .inl s => g s
  | .inr i => valAt g (p i)

private def Hits (t : Test) (f : Coord → ℝ) := ∀ a ∈ t, f a.1 ∈ a.2.val

private def Early (i : I) (t : Test) :=
  ∀ j b, (Sum.inr j, b) ∈ t → j < i

private def Avoids (R : Set Test) (i : I) (p : I → Z) (g : D → ℝ) :=
  (∀ j < i, Converges g (p j)) ∧ ∀ t ∈ R, Early i t → ¬ Hits t (read p g)

private theorem avoids_of_eq {R : Set Test} {i : I} {p q : I → Z} {g : D → ℝ}
    (he : ∀ j < i, p j = q j) (ha : Avoids R i p g) : Avoids R i q g := by
  refine ⟨fun j hj ↦ by rw [← he j hj]; exact ha.1 _ hj, fun t ht hte h ↦ ?_⟩
  apply ha.2 t ht hte
  rintro ⟨s | j,b⟩ hm
  · exact h _ hm
  change valAt g (p j) ∈ b.val
  rw [he j (hte _ _ hm)]
  exact h _ hm

private structure Mark where
  pt : Z
  sample : D → ℝ
  good : Good sample

private noncomputable def prior (i : I) (s : ∀ j : I, j < i → Mark) (j : I) : Z :=
  if h : j < i then (s j h).pt else 0

private def Step (u : I → D → ℝ) (R : I → Set Test)
    (i : I) (s : ∀ j : I, j < i → Mark) (r : Mark) :=
  (∀ j, ∀ h : j < i, r.pt ≠ (s j h).pt) ∧
  (∀ j, ∀ h : j < i, ∀ k, r.pt ∈ stable (s j h).sample k) ∧
  (∀ k, r.pt ∈ stable r.sample k) ∧
  (Converges (u i) r.pt → Good (u i)) ∧
  ((∃ g, Good g ∧ Avoids (R i) i (prior i s) g) →
    Avoids (R i) i (prior i s) r.sample)

private theorem step_exists (u : I → D → ℝ) (R : I → Set Test) (i : I)
    (s : ∀ j : I, j < i → Mark) : ∃ r, Step u R i s r := by
  classical
  have key : ∃ g, Good g ∧ ((∃ g, Good g ∧ Avoids (R i) i (prior i s) g) →
      Avoids (R i) i (prior i s) g) := by
    by_cases h : ∃ g, Good g ∧ Avoids (R i) i (prior i s) g
    · obtain ⟨g, hg, ha⟩ := h
      exact ⟨g, hg, fun _ ↦ ha⟩
    refine ⟨0, fun k ↦ ?_, fun he ↦ (h he).elim⟩
    refine dense_univ.mono (fun x _ ↦ mem_iUnion.mpr ⟨0, ?_⟩)
    rw [show small 0 k 0 = univ from eq_univ_of_forall fun y m _ ↦ by
      exact le_trans (le_of_eq (dist_self (0 : ℝ))) Nat.one_div_pos_of_nat.le, interior_univ]
    trivial
  obtain ⟨g, hg, ha⟩ := key
  obtain ⟨x, hx, he, hst, hu⟩ := select_branch
    (fun j : Iio i ↦ (s j j.property).pt) (fun j ↦ (s j j.property).sample)
    (fun j ↦ (s j j.property).good) g (u i) hg
  exact ⟨⟨x, g, hg⟩, fun j hj ↦ hx ⟨j, hj⟩, fun j hj ↦ he ⟨j, hj⟩, hst, hu, ha⟩

private theorem branches (hd : Diamond) (R : I → Set Test) :
    ∃ p : I → Z, Injective p ∧ ∀ i,
    (∃ g, (∀ j, Converges g (p j)) ∧ Avoids (R i) i p g) →
      ∃ g, (∀ j, Converges g (p j)) ∧ Avoids (R i) i p g ∧
        ∀ j, i ≤ j → ∀ k, p j ∈ stable g k := by
  classical
  obtain ⟨u, hu⟩ := enumerate hd
  choose step hstep using step_exists u R
  let t : I → Mark := wellFounded_lt.fix step
  have hs (i : I) : Step u R i (fun j _ ↦ t j) (t i) := by
    have ht : t i = step i (fun j _ ↦ t j) := WellFounded.fix_eq _ _ _
    exact ht.symm ▸ hstep i (fun j _ ↦ t j)
  let p (i : I) := (t i).pt
  refine ⟨p, fun i j he ↦ ?_, ?_⟩
  · exact le_antisymm (le_of_not_gt fun h ↦ (hs i).1 j h he)
      (le_of_not_gt fun h ↦ (hs j).1 i h he.symm)
  rintro i ⟨g, hconv, havoid⟩
  have hg : Good g := by
    obtain ⟨j, rfl⟩ := hu g
    exact (hs j).2.2.2.1 (hconv j)
  have he (j : I) (hj : j < i) : prior i (fun k _ ↦ t k) j = p j := by
    simp [prior, hj, p]
  have ha : Avoids (R i) i p (t i).sample := avoids_of_eq he
    ((hs i).2.2.2.2 ⟨g, hg, avoids_of_eq (fun j hj ↦ (he j hj).symm) havoid⟩)
  have hl (j : I) (h : i ≤ j) : ∀ k, p j ∈ stable (t i).sample k := by
    rcases h.eq_or_lt with rfl | h
    · exact (hs i).2.2.1
    exact (hs j).2.1 i h
  exact ⟨_, fun j ↦ if h : j < i then ha.1 j h else stable_converges (hl j (le_of_not_gt h)),
    ha, hl⟩

private abbrev Pattern := Test × Finset (Patch × Box)

private def Fits (p : I → Z) (q : Pattern) (t : Test) :=
  ∀ a ∈ t, a ∈ q.1 ∨ ∃ j W, a.1 = Sum.inr j ∧ (W, a.2) ∈ q.2 ∧ p j ∈ W.val

private theorem pattern_of_hit {p : I → Z} {g : D → ℝ} {i : I}
    (hcv : ∀ j, Converges g (p j)) (hl : ∀ j, i ≤ j → ∀ k, p j ∈ stable g k)
    {t : Test} (ht : Hits t (read p g)) :
    ∃ q : Pattern, Early i q.1 ∧ Fits p q t ∧ ∀ u, Fits p q u → Hits u (read p g) := by
  classical
  let s (a : Coord × Box) := ∀ j, a.1 = Sum.inr j → j < i
  let E := t.filter s
  let L := t.filter (fun a ↦ ¬ s a)
  have new (a : L) :
      ∃ W : Patch, (∃ j, a.val.1 = Sum.inr j ∧ p j ∈ W.val) ∧
        ∀ j, p j ∈ W.val → valAt g (p j) ∈ a.val.2.val := by
    obtain ⟨ha, hnot⟩ := Finset.mem_filter.mp a.property
    unfold s at hnot
    push Not at hnot
    obtain ⟨j, he, hle⟩ := hnot
    have hj : valAt g (p j) ∈ a.val.2.val := by
      have hh := ht a.val ha
      rwa [he, read] at hh
    obtain ⟨W, hw, hmem, hsub⟩ := stable_open (hl j hle)
      ((isBasis_countableBasis ℝ).isOpen a.val.2.property) hj
    obtain ⟨V, hv, hV, hVW⟩ := (isBasis_countableBasis Z).exists_subset_of_mem_open hmem hw
    exact ⟨⟨V, hv⟩, ⟨j, he, hV⟩, fun k hk ↦ hsub _ (hVW hk) (hcv k)⟩
  choose W hw hsub using new
  refine ⟨⟨E, L.attach.image (fun a ↦ (W a, a.val.2))⟩, fun j b hb ↦ ?_,
    fun a ha ↦ ?_, fun u hu a ha ↦ ?_⟩
  · exact (Finset.mem_filter.mp hb).2 j rfl
  · by_cases hs : s a
    · exact Or.inl (Finset.mem_filter.mpr ⟨ha, hs⟩)
    let b : L := ⟨a, Finset.mem_filter.mpr ⟨ha, hs⟩⟩
    obtain ⟨j, hj, h⟩ := hw b
    exact Or.inr ⟨j, W b, hj, Finset.mem_image.mpr ⟨b, L.mem_attach b, rfl⟩, h⟩
  rcases hu a ha with h | ⟨j, V, hj, hv, hmem⟩
  · exact ht _ (Finset.mem_filter.mp h).1
  obtain ⟨b, _, he⟩ := Finset.mem_image.mp hv
  rw [hj, read, ← (Prod.mk.inj he).2]
  exact hsub b j ((Prod.mk.inj he).1.symm ▸ hmem)

private noncomputable local instance : OrderBot I := WellFoundedLT.toOrderBot I

private noncomputable def tag : Coord × Box → I
  | (.inl _, _) => ⊥
  | (.inr i, _) => i

private theorem patterns_countable (a : I) :
    {q : Pattern | ∀ b ∈ q.1, tag b ≤ a}.Countable := by
  have ha : (Iic a).Countable := (show (Iio a).Countable from countable_coe_iff.mp
    inferInstance).insert a |>.mono fun j hj ↦
      (show j ≤ a from hj).eq_or_lt.elim (fun h ↦ Or.inl h) Or.inr
  let P : Set Coord := range Sum.inl ∪ Sum.inr '' Iic a
  have hp : P.Countable := (countable_range _).union (ha.image _)
  have hc : {T : Test | ↑T ⊆ P ×ˢ (univ : Set Box)}.Countable := by
    have ht := (countable_ofPred_finite_subset (hp.prod (countable_univ (α := Box))))
      |>.preimage_of_injOn
      (f := fun T : Test ↦ (T : Set (Coord × Box))) Finset.coe_injective.injOn
    refine ht.mono ?_
    exact fun T hT ↦ ⟨T.finite_toSet, hT⟩
  have H := hc.prod (countable_univ (α := Finset (Patch × Box)))
  refine H.mono ?_
  intro q hq
  refine ⟨?_, trivial⟩
  rintro ⟨s | i,b⟩ h
  · exact ⟨Or.inl (mem_range_self _), trivial⟩
  exact ⟨Or.inr ⟨i, hq _ h, rfl⟩, trivial⟩

private theorem guess (d : DiamondSequence) (c : Test ↪ I) (p : I → Z) (𝒯 : Set Test) :
    ∃ i : I, c ⁻¹' d.guess i ⊆ 𝒯 ∧
      ∀ q : Pattern, Early i q.1 → (∃ t ∈ 𝒯, Fits p q t) →
        ∃ u ∈ c ⁻¹' d.guess i, Early i u ∧ Fits p q u := by
  classical
  choose! w hw using fun q : Pattern ↦
    show (∃ t ∈ 𝒯, Fits p q t) → ∃ t, t ∈ 𝒯 ∧ Fits p q t from id
  let rank (q : Pattern) := max (c (w q)) ((w q).sup tag)
  obtain ⟨bound, hbound⟩ := Classical.axiomOfChoice fun a : I ↦
    exists_bound_of_countable ((patterns_countable a).image rank)
  have hC : IsClub {i : I | ∀ a < i, bound a < i} :=
    IsClub.diag omegaOne_cof_ne_aleph0 fun a ↦ isClub_Ioi (bound a)
  obtain ⟨i, hi, hi₀, hc⟩ := d.stationary (c '' 𝒯)
    ((isClub_Ioi (⊥ : I)).inter omegaOne_cof_ne_aleph0 hC)
  refine ⟨i, fun u hu ↦ ?_, fun q hq h ↦ ?_⟩
  · change c u ∈ d.guess i at hu
    rw [hi] at hu
    obtain ⟨t, ht, he⟩ := hu.1
    exact c.injective he ▸ ht
  have hlt : q.1.sup tag < i := by
    rw [Finset.sup_lt_iff hi₀]
    rintro ⟨s | j,b⟩ hm
    · exact hi₀
    exact hq j b hm
  have hreq : rank q < bound (q.1.sup tag) :=
    hbound _ (mem_image_of_mem _ (show q ∈ {r : Pattern | ∀ b ∈ r.1, tag b ≤ q.1.sup tag}
      from fun _ hb ↦ Finset.le_sup hb))
  obtain ⟨hcode, ht⟩ := max_lt_iff.mp (show max (c (w q)) ((w q).sup tag) < i from
    hreq.trans (hc _ hlt))
  refine ⟨w q, ?_, fun j b hb ↦ ?_, (hw q h).2⟩
  · rw [mem_preimage, hi]
    exact ⟨mem_image_of_mem _ (hw q h).1, hcode⟩
  exact lt_of_le_of_lt (Finset.le_sup (f := tag) hb) ht

private theorem chosen (hd : Diamond) :
    ∃ p : I → Z, Injective p ∧
      ∀ 𝒯 : Set Test, (∀ g, (∀ j, Converges g (p j)) → ∃ t ∈ 𝒯, Hits t (read p g)) →
      ∃ 𝒮 ⊆ 𝒯, 𝒮.Countable ∧
        ∀ g, (∀ j, Converges g (p j)) → ∃ t ∈ 𝒮, Hits t (read p g) := by
  classical
  obtain ⟨d⟩ := hd
  obtain ⟨c⟩ := code_exists
  obtain ⟨p, hp, resp⟩ := branches ⟨d⟩ (fun i ↦ c ⁻¹' d.guess i)
  refine ⟨p, hp, fun 𝒯 hcov ↦ ?_⟩
  obtain ⟨i, hsub, hub⟩ := guess d c p 𝒯
  have hc : (Iio i).Countable := countable_coe_iff.mp inferInstance
  refine ⟨c ⁻¹' d.guess i, hsub, (hc.mono (d.below i)).preimage c.injective, ?_⟩
  by_contra! hn
  obtain ⟨g, hg, hn⟩ := hn
  obtain ⟨f, hf, ha, hl⟩ := resp i
    ⟨g, hg, fun j _ ↦ hg j, fun t ht _ ↦ hn t ht⟩
  obtain ⟨t, ht, hft⟩ := hcov f hf
  obtain ⟨q, hq, hqt, hforce⟩ := pattern_of_hit hf hl hft
  obtain ⟨u, hu, he, hfit⟩ := hub q hq ⟨t, ht, hqt⟩
  exact ha.2 u hu he (hforce u hfit)

private structure X (p : I → Z) where
  code : Coord

variable {p : I → Z}

private def leaf (p : I → Z) (s : D) : X p := ⟨.inl s⟩

private def tip (p : I → Z) (i : I) : X p := ⟨.inr i⟩

private def arm (p : I → Z) (i : I) (n : ℕ) := leaf p (node (p i) n)

private instance (p : I → Z) : TopologicalSpace (X p) where
  IsOpen U := ∀ i, tip p i ∈ U → ∀ᶠ n in atTop, arm p i n ∈ U
  isOpen_univ := fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hu hv := fun i hi ↦ (hu i hi.1).and (hv i hi.2)
  isOpen_sUnion 𝒮 h := by
    intro i hi
    obtain ⟨U, hu, hiu⟩ := mem_sUnion.mp hi
    exact ((h U hu) i hiu).mono fun n hn ↦ mem_sUnion.mpr ⟨U, hu, hn⟩

private theorem open_tip {U : Set (X p)} (hu : IsOpen U) (i : I) (hi : tip p i ∈ U) :
    ∀ᶠ n in atTop, arm p i n ∈ U := hu i hi

private theorem leaf_clopen (p : I → Z) (s : D) : IsClopen {leaf p s} := by
  refine ⟨isOpen_compl_iff.mp ?_, ?_⟩
  · intro i _
    filter_upwards [eventually_gt_atTop s.1] with n hn he
    exact hn.ne (congrArg Sigma.fst (Sum.inl.inj (congrArg X.code he))).symm
  exact fun i hi ↦ by cases hi

private def fan (p : I → Z) (i : I) (n : ℕ) :=
  insert (tip p i) (arm p i '' Ici n)

private theorem tip_fan {i j : I} {n : ℕ} : tip p j ∈ fan p i n ↔ j = i := by
  simp [fan, tip, arm, leaf]

private theorem open_fan (p : I → Z) (i : I) (n : ℕ) : IsOpen (fan p i n) := by
  intro j hj
  rw [tip_fan] at hj
  subst j
  exact (eventually_ge_atTop n).mono fun _ h ↦ Or.inr (mem_image_of_mem _ (mem_Ici.mpr h))

private theorem clopen_fan (hp : Injective p) (i : I) (n : ℕ) :
    IsClopen (fan p i n) := by
  refine ⟨isOpen_compl_iff.mp ?_, open_fan p i n⟩
  intro j hj
  have hn : p j ≠ p i := fun h ↦ hj (tip_fan.mpr (hp h))
  obtain ⟨k, hk⟩ := Function.ne_iff.mp hn
  filter_upwards [eventually_gt_atTop k] with m hm
  rintro (h | ⟨l, _, h⟩)
  · cases h
  have hh : node (p i) l = node (p j) m := Sum.inl.inj (congrArg X.code h)
  have hl : l = m := congrArg Sigma.fst hh
  subst l
  have he : (fun a : Fin m ↦ p i a.val) = (fun a : Fin m ↦ p j a.val) :=
    eq_of_heq (Sigma.mk.inj hh).2
  exact hk (congrFun he ⟨k, hm⟩).symm

private theorem small_fan {U : Set (X p)} (h : IsOpen U) (i : I) (hi : tip p i ∈ U) :
    ∃ n, fan p i n ⊆ U := by
  obtain ⟨n, hn⟩ := eventually_atTop.mp (open_tip h i hi)
  exact ⟨n, insert_subset hi (image_subset_iff.mpr fun m hm ↦ hn m hm)⟩

private theorem t35 (hp : Injective p) : T35Space (X p) := by
  have : T1Space (X p) := by
    refine ⟨?_⟩
    rintro ⟨s | i⟩
    · exact (leaf_clopen p s).isClosed
    exact isOpen_compl_iff.mp (fun _ _ ↦ Eventually.of_forall fun _ h ↦ by cases h)
  have : ZeroDimensionalSpace (X p) := by
    refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
      (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
    rintro ⟨s | i⟩ U hx hu
    · exact ⟨_, leaf_clopen p s, rfl, singleton_subset_iff.mpr hx⟩
    obtain ⟨n, hn⟩ := small_fan hu i hx
    exact ⟨_, clopen_fan hp i n, tip_fan.mpr rfl, hn⟩
  constructor

private theorem separable (p : I → Z) : SeparableSpace (X p) := by
  refine ⟨_, countable_range (leaf p), ?_⟩
  rintro ⟨s | i⟩
  · exact subset_closure (mem_range_self s)
  refine mem_closure_iff.mpr fun U hu hi ↦ ?_
  obtain ⟨n, hn⟩ := (open_tip hu i hi).exists
  exact ⟨_, hn, mem_range_self (node (p i) n)⟩

private theorem nonmetric (p : I → Z) : ¬MetrizableSpace (X p) := by
  intro hm
  have := separable p
  let := metrizableSpaceMetric (X p)
  have : SecondCountableTopology (X p) := UniformSpace.secondCountable_of_separable _
  choose W hw hi hs using fun i ↦ (isBasis_countableBasis (X p)).exists_subset_of_mem_open
    (tip_fan.mpr (rfl : i = i)) (open_fan p i 0)
  let f (i : I) : countableBasis (X p) := ⟨W i, hw i⟩
  have hf : Injective f := by
    intro i j hh
    have he : W i = W j := congrArg Subtype.val hh
    exact tip_fan.mp (hs j (he ▸ hi i))
  have := (countable_countableBasis (X p)).to_subtype
  exact Cardinal.aleph0_lt_aleph_one.not_ge
    (card_i ▸ (Cardinal.mk_le_aleph0_iff.mpr hf.countable))

private theorem moore (hp : Injective p) : IsMooreSpace (X p) := by
  have := t35 hp
  let A (n : ℕ) : Set (Set (X p)) :=
    {U | (∃ s, U = {leaf p s}) ∨ ∃ i, U = fan p i n}
  refine ⟨inferInstance, inferInstance, A, fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ (⟨s, rfl⟩ | ⟨i, rfl⟩)
    · exact (leaf_clopen p s).isOpen
    exact open_fan _ _ _
  · refine eq_univ_of_forall ?_
    rintro ⟨s | i⟩
    · exact mem_sUnion.mpr ⟨_, Or.inl ⟨s, rfl⟩, rfl⟩
    exact mem_sUnion.mpr ⟨_, Or.inr ⟨i, rfl⟩, tip_fan.mpr rfl⟩
  rintro ⟨s | i⟩ U hu hx
  · refine ⟨s.1 + 1, fun y hy ↦ ?_⟩
    obtain ⟨V, ⟨hV, h⟩, hv⟩ := mem_sUnion.mp hy
    rcases hV with ⟨t, rfl⟩ | ⟨i, rfl⟩
    · exact (show y = X.mk (p := p) (.inl s) from
        (show y = leaf p t from hv).trans (show leaf p s = leaf p t from h).symm).symm ▸ hx
    rcases h with h | ⟨n, hn, he⟩
    · cases h
    have he' : n = s.1 := congrArg Sigma.fst (Sum.inl.inj (congrArg X.code he))
    exact (Nat.not_succ_le_self _ (he' ▸ (show s.1 + 1 ≤ n from hn))).elim
  obtain ⟨n, hn⟩ := small_fan hu i hx
  refine ⟨n, fun y hy ↦ ?_⟩
  obtain ⟨V, ⟨hV, h⟩, hv⟩ := mem_sUnion.mp hy
  rcases hV with ⟨t, rfl⟩ | ⟨j, rfl⟩
  · cases h
  have he : i = j := tip_fan.mp h
  subst j
  exact hn hv

private theorem continuous_read {g : D → ℝ} (h : ∀ i, Converges g (p i)) :
    Continuous (fun x : X p ↦ read p g x.code) := by
  refine continuous_def.mpr fun V hv i hi ↦ ?_
  exact (h i).eventually (hv.mem_nhds hi)

private theorem restrict (f : CpSpace (X p)) :
    ∃ g, (∀ j, Converges g (p j)) ∧ ∀ a, read p g a = f.val ⟨a⟩ := by
  let g (s : D) := f.val (leaf p s)
  have h (i : I) : Tendsto (vals g (p i)) atTop (𝓝 (f.val (tip p i))) := by
    refine tendsto_nhds.mpr fun V hv hi ↦ ?_
    exact open_tip (hv.preimage f.property) i hi
  refine ⟨g, fun i ↦ tendsto_nhds_limUnder ⟨_, h i⟩, ?_⟩
  rintro (s | i)
  · rfl
  exact (h i).limUnder_eq

private def InTest (t : Test) (f : CpSpace (X p)) := Hits t fun a ↦ f.val ⟨a⟩

private theorem test_basis {U : Set (CpSpace (X p))} (hu : IsOpen U)
    {f : CpSpace (X p)} (hf : f ∈ U) : ∃ t, InTest t f ∧ ∀ g, InTest t g → g ∈ U := by
  classical
  have h := isTopologicalBasis_subtype (isTopologicalBasis_pi
    (fun _ : X p ↦ isBasis_countableBasis ℝ)) (fun f ↦ Continuous f)
  obtain ⟨_, ⟨_, ⟨V, F, hv, rfl⟩, rfl⟩, hF, hsub⟩ := h.exists_subset_of_mem_open hf hu
  let a (x : F) : Coord × Box := (x.val.code, ⟨V x.val, hv _ x.property⟩)
  refine ⟨F.attach.image a, ?_, fun g hg ↦ hsub ?_⟩
  · intro b hb
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hb
    exact hF x.val x.property
  intro x hx
  exact hg _ (Finset.mem_image.mpr ⟨⟨x, hx⟩, F.mem_attach _, rfl⟩)

private theorem example_space (hd : Diamond) :
    ∃ p : I → Z, Injective p ∧ LindelofSpace (CpSpace (X p)) := by
  classical
  obtain ⟨p, hp, select⟩ := chosen hd
  refine ⟨p, hp, ⟨isLindelof_iff_countable_subcover.mpr ?_⟩⟩
  intro J U hu hc
  let 𝒯 := {t : Test | ∃ j, ∀ f : CpSpace (X p), InTest t f → f ∈ U j}
  have hcov (g : D → ℝ) (hg : ∀ j, Converges g (p j)) :
      ∃ t ∈ 𝒯, Hits t (read p g) := by
    let f : CpSpace (X p) := ⟨fun x ↦ read p g x.code, continuous_read hg⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (mem_univ f))
    obtain ⟨t, hf, ht⟩ := test_basis (hu j) hj
    exact ⟨t, ⟨j, ht⟩, hf⟩
  obtain ⟨𝒮, hst, hs, h⟩ := select 𝒯 hcov
  choose j hj using fun t : 𝒮 ↦ (show ∃ j, ∀ f : CpSpace (X p), InTest t.val f → f ∈ U j
    from hst t.property)
  have := hs.to_subtype
  refine ⟨range j, countable_range _, fun f _ ↦ ?_⟩
  obtain ⟨g, hg, heq⟩ := restrict f
  obtain ⟨t, ht, htg⟩ := h g hg
  refine mem_iUnion₂.mpr ⟨_, mem_range_self ⟨t, ht⟩, hj ⟨t, ht⟩ f ?_⟩
  intro a ha
  change f.val ⟨a.1⟩ ∈ a.2.val
  rw [← heq]
  exact htg a ha

/-- Under diamond a separable Moore space can have Lindelöf pointwise function space
without being metrizable. -/
public theorem not_op1108 (hd : Diamond) : ¬ SeparableMooreSpaceCpLindelofImpliesMetrizable := by
  obtain ⟨p, hp, hl⟩ := example_space hd
  exact fun h ↦ nonmetric p (h _ (t35 hp) (separable p) (moore hp) hl)

/-- The same counterexample applies to the general Moore-space question. -/
public theorem not_op0844 (hd : Diamond) : ¬ MooreSpaceCpLindelofImpliesMetrizable :=
  fun h ↦ not_op1108 hd (fun X _ ht _ hm hl ↦ h X ht hm hl)

end TopologyByExample.OpenProblems.Resolved.MooreCp
