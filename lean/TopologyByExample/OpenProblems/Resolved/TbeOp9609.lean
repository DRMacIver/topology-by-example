/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.Spaces.LeafBundle021
public import TopologyByExample.Theorems.SubmetrizableMaps
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Axioms.Independence.Diamond

/-!
# A completely normal submetrizable space which is not countably metacompact

Assume the diamond principle. We answer TBE-OP-9609 positively, so a positive answer is
consistent with ZFC. The question in ZFC alone is not settled here.

The points have a countable ordinal rank, a finite height and a distinct real label; the labels
meet every closed nowhere dense set in countably many points (as in
`TopologyByExample.LuzinLevels`, whose points and labels are reused). Every point is the limit of
sequences of points of lower rank and not larger height whose labels converge: one for each
height below its own, running cofinally up the ranks, and one inside the set guessed by diamond.
The guessed sequence captures a set at one stage, and the sequences of fixed height then carry
this capture to all later ranks. Hence two separated sets cannot condense on the same open set of
labels. For the countably many remaining points one uses that a sequence at a rank above `α`
eventually has rank at least `α`, so that a countable set of rank below `α` has an open
neighbourhood whose closure adds nothing new above `α` outside the closure of the set.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology TopologicalSpace Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp9609

open TopologyByExample TopologyByExample.OrdinalCombinatorics
open TopologyByExample.LuzinLevels (Stage B basis_exists code labels)

public noncomputable section

/-- The points: a rank, a height and a number, with a topology to be defined below. -/
structure Pt (h : Diamond) where
  /-- The underlying point of the Luzin levels. -/
  p : TopologyByExample.LuzinLevels.Space h

variable {h : Diamond}

/-- The countable ordinal rank. -/
def rk (x : Pt h) : Stage := x.p.rank

/-- The finite height. -/
def ht (x : Pt h) : ℕ := x.p.ht

/-- The real label. -/
def lab (x : Pt h) : ℝ := TopologyByExample.LuzinLevels.label h x.p

theorem lab_injective : Injective (lab (h := h)) := by
  rintro ⟨x⟩ ⟨y⟩ hxy
  exact congrArg Pt.mk ((labels h).inj hxy)

theorem exists_point (a : Stage) (n : ℕ) (t : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ y : Pt h, rk y = a ∧ ht y = n ∧ dist (lab y) t < ε := by
  obtain ⟨k, hk⟩ := Metric.denseRange_iff.mp ((labels h).dense a n) t ε hε
  exact ⟨⟨⟨a, n, k⟩⟩, rfl, rfl, by rw [dist_comm]; exact hk⟩

theorem countable_initial (a : Stage) : {x : Pt h | rk x ≤ a}.Countable := by
  apply MapsTo.countable_of_injOn (f := fun x : Pt h ↦ (x.p.rank, x.p.ht, x.p.num))
    (t := Iic a ×ˢ (univ : Set (ℕ × ℕ))) (fun x hx ↦ ⟨hx, trivial⟩)
  · rintro ⟨⟨u, v, w⟩⟩ _ ⟨⟨u', v', w'⟩⟩ _ he
    simp only [Prod.mk.injEq] at he
    obtain ⟨rfl, rfl, rfl⟩ := he
    rfl
  have hcf : Order.cof Stage ≠ Cardinal.aleph0 := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  obtain ⟨b, hb⟩ : ∃ b : Stage, a < b := by
    obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_singleton a)
    exact ⟨b, hb rfl⟩
  exact ((to_countable (Iio b)).mono (Iic_subset_Iio.mpr hb)).prod (to_countable _)

theorem bounded (A : Set (Pt h)) (hA : A.Countable) : ∃ a, ∀ x ∈ A, rk x < a := by
  obtain ⟨a, ha⟩ := exists_bound_of_countable (hA.image rk)
  exact ⟨a, fun x hx ↦ ha (mem_image_of_mem _ hx)⟩

/-! ### The sequences -/

/-- An admissible sequence converging to `x`. -/
def Good (x : Pt h) (u : ℕ → Pt h) : Prop :=
  Tendsto (lab ∘ u) atTop (𝓝 (lab x)) ∧
    (∀ k, (u k = x ∨ rk (u k) < rk x) ∧ ht (u k) ≤ ht x) ∧
    ∀ b < rk x, ∀ᶠ k in atTop, b ≤ rk (u k)

/-- What the sequence number `j` at `x` tries to run through. -/
def Aim (x : Pt h) : Option ℕ → Pt h → Prop
  | none, y => rk y < rk x ∧ code h (true, y.p) ∈ h.some.guess (rk x)
  | some n, y => ht y = n ∧ rk y < rk x

theorem exists_good (x : Pt h) (Q : Pt h → Prop) (hne : ∃ a, a < rk x)
    (hQ : ∀ a < rk x, ∀ ε > (0 : ℝ), ∃ y : Pt h,
      Q y ∧ a ≤ rk y ∧ rk y < rk x ∧ ht y ≤ ht x ∧ dist (lab y) (lab x) < ε) :
    ∃ u, Good x u ∧ ∀ k, Q (u k) := by
  obtain ⟨e, he⟩ := (to_countable (Iio (rk x))).exists_eq_range hne
  let r (k : ℕ) := (Finset.range (k + 1)).sup' Finset.nonempty_range_add_one e
  have hr (k) : r k < rk x := (Finset.sup'_lt_iff _).mpr fun i _ ↦
    show e i ∈ Iio (rk x) from he ▸ mem_range_self i
  choose u hu ha hlt hh hd using fun k : ℕ ↦
    hQ (r k) (hr k) (1 / (k + 1)) (by positivity)
  refine ⟨u, ⟨?_, fun k ↦ ⟨Or.inr (hlt k), hh k⟩, fun b hb ↦ ?_⟩, hu⟩
  · rw [tendsto_iff_dist_tendsto_zero]
    exact squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ (hd k).le)
      tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨i, rfl⟩ : b ∈ range e := he ▸ (show b ∈ Iio (rk x) from hb)
  filter_upwards [eventually_ge_atTop i] with k hk
  exact (Finset.le_sup' e (Finset.mem_range.mpr (by omega))).trans (ha k)

theorem seq_exists (x : Pt h) (j : Option ℕ) :
    ∃ u, Good x u ∧ ((∃ v, Good x v ∧ ∀ k, Aim x j (v k)) → ∀ k, Aim x j (u k)) := by
  by_cases he : ∃ v, Good x v ∧ ∀ k, Aim x j (v k)
  · exact ⟨_, he.choose_spec.1, fun _ ↦ he.choose_spec.2⟩
  exact ⟨fun _ ↦ x, ⟨tendsto_const_nhds, fun _ ↦ ⟨Or.inl rfl, le_rfl⟩,
    fun _ hb ↦ Eventually.of_forall fun _ ↦ hb.le⟩, fun hh ↦ (he hh).elim⟩

/-- The chosen sequences. -/
def strand (x : Pt h) (j : Option ℕ) : ℕ → Pt h := (seq_exists x j).choose

theorem good (x : Pt h) (j : Option ℕ) : Good x (strand x j) := (seq_exists x j).choose_spec.1

theorem aim (x : Pt h) (j : Option ℕ) (he : ∃ v, Good x v ∧ ∀ k, Aim x j (v k)) (k : ℕ) :
    Aim x j (strand x j k) :=
  (seq_exists x j).choose_spec.2 he k

theorem rk_strand_le (x : Pt h) (j : Option ℕ) (k : ℕ) : rk (strand x j k) ≤ rk x :=
  ((good x j).2.1 k).1.elim (fun he ↦ (congrArg rk he).le) le_of_lt

instance : TopologicalSpace (Pt h) where
  IsOpen S := ∀ x ∈ S, ∀ j, ∀ᶠ i in atTop, strand x j i ∈ S
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx j := (hu x hx.1 j).and (hv x hx.2 j)
  isOpen_sUnion S hs x hx j := by
    obtain ⟨U, hu, hx⟩ := hx
    exact (hs U hu x hx j).mono fun _ hi ↦ mem_sUnion_of_mem hi hu

theorem conv (x : Pt h) (j : Option ℕ) : Tendsto (strand x j) atTop (𝓝 x) :=
  tendsto_nhds.mpr fun _ hu hx ↦ hu x hx j

theorem closed_of (S : Set (Pt h))
    (hS : ∀ x j, (∃ᶠ i in atTop, strand x j i ∈ S) → x ∈ S) : IsClosed S := by
  refine isOpen_compl_iff.mp fun x hx j ↦ ?_
  exact not_frequently.mp fun hf ↦ hx (hS x j hf)

theorem lab_continuous : Continuous (lab (h := h)) :=
  continuous_def.mpr fun _ ho x hx j ↦ (good x j).1 (ho.mem_nhds hx)

instance : T2Space (Pt h) := T2Space.of_injective_continuous lab_injective lab_continuous

theorem open_le (a : Stage) : IsOpen {x : Pt h | rk x ≤ a} := fun x hx j ↦
  Eventually.of_forall fun i ↦ (rk_strand_le x j i).trans hx

theorem open_lt (a : Stage) : IsOpen {x : Pt h | rk x < a} := fun x hx j ↦
  Eventually.of_forall fun i ↦ (rk_strand_le x j i).trans_lt hx

/-! ### Separating separated sets on bounded ranks -/

/-- Two separated subsets, each disjoint from the closure of the other. -/
structure Pair (h : Diamond) where
  /-- The first set to be enclosed in an open neighbourhood. -/
  left : Set (Pt h)
  /-- The second set to be enclosed in a disjoint open neighbourhood. -/
  right : Set (Pt h)
  lr : Disjoint (closure left) right
  rl : Disjoint left (closure right)

theorem extend_side (L R : Set (Pt h)) (lr : Disjoint (closure L) R)
    (rl : Disjoint L (closure R)) (x : Pt h) (j : Option ℕ) (hx : x ∈ L) :
    ∃ L', L ⊆ L' ∧ Disjoint (closure L') R ∧ Disjoint L' (closure R) ∧
      ∀ᶠ i in atTop, strand x j i ∈ L' := by
  classical
  have hxR : x ∉ closure R := disjoint_left.mp rl hx
  let v (i) := if strand x j i ∈ closure R then x else strand x j i
  have hev : ∀ᶠ i in atTop, strand x j i ∉ closure R :=
    (conv x j).eventually (isClosed_closure.isOpen_compl.mem_nhds hxR)
  have he : Tendsto v atTop (𝓝 x) :=
    (conv x j).congr' (hev.mono fun i hi ↦ (ite_eq_right hi).symm)
  have hd : Disjoint (insert x (range v)) (closure R) := by
    apply disjoint_left.mpr
    rintro _ (rfl | ⟨i, rfl⟩) hy
    · exact hxR hy
    unfold v at hy
    split at hy
    · exact hxR hy
    contradiction
  have hc : IsClosed (insert x (range v)) := he.isCompact_insert_range.isClosed
  refine ⟨L ∪ insert x (range v), subset_union_left, ?_,
    disjoint_union_left.mpr ⟨rl, hd⟩, ?_⟩
  · rw [closure_union, hc.closure_eq]
    exact disjoint_union_left.mpr ⟨lr, hd.mono_right subset_closure⟩
  exact hev.mono fun i hi ↦ Or.inr (Or.inr ⟨i, ite_eq_right hi⟩)

theorem extend (P : Pair h) (x : Pt h) (j : Option ℕ) :
    ∃ Q : Pair h, P.left ⊆ Q.left ∧ P.right ⊆ Q.right ∧
      (x ∈ P.left → ∀ᶠ i in atTop, strand x j i ∈ Q.left) ∧
      (x ∈ P.right → ∀ᶠ i in atTop, strand x j i ∈ Q.right) := by
  by_cases hl : x ∈ P.left
  · obtain ⟨L, hs, h1, h2, he⟩ := extend_side P.left P.right P.lr P.rl x j hl
    refine ⟨⟨L, P.right, h1, h2⟩, hs, subset_rfl, fun _ ↦ he, fun hr ↦ ?_⟩
    exact (disjoint_left.mp P.rl hl (subset_closure hr)).elim
  by_cases hr : x ∈ P.right
  · obtain ⟨R, hs, h1, h2, he⟩ :=
      extend_side P.right P.left P.rl.symm P.lr.symm x j hr
    exact ⟨⟨P.left, R, h2.symm, h1.symm⟩, subset_rfl, hs, fun hh ↦ (hl hh).elim, fun _ ↦ he⟩
  exact ⟨P, subset_rfl, subset_rfl, fun hh ↦ (hl hh).elim, fun hh ↦ (hr hh).elim⟩

theorem separate_initial (a : Stage) (E F : Set (Pt h)) (h1 : Disjoint (closure E) F)
    (h2 : Disjoint E (closure F)) :
    ∃ U V : Set (Pt h), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
      (∀ x, rk x ≤ a → x ∈ E → x ∈ U) ∧ (∀ x, rk x ≤ a → x ∈ F → x ∈ V) := by
  let D := {x : Pt h | rk x ≤ a}
  have hc : (D ×ˢ (univ : Set (Option ℕ))).Countable :=
    (countable_initial a).prod (to_countable _)
  obtain ⟨y, hy, -⟩ := exists_point (h := h) a 0 0 one_pos
  obtain ⟨f, hf⟩ := hc.exists_eq_range ⟨(y, none), (show rk y ≤ a from hy.le), trivial⟩
  choose g hl hr gl gr using fun (n : ℕ) (Q : Pair h) ↦
    extend Q (f n.unpair.1).1 (f n.unpair.1).2
  let p (n : ℕ) : Pair h := Nat.rec ⟨E, F, h1, h2⟩ g n
  have hL : Monotone fun n ↦ (p n).left := monotone_nat_of_le_succ fun i ↦ hl i _
  have hR : Monotone fun n ↦ (p n).right := monotone_nat_of_le_succ fun i ↦ hr i _
  let U := ⋃ n, (p n).left
  let V := ⋃ n, (p n).right
  have hd : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hx hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨k, hk⟩ := mem_iUnion.mp hz
    exact disjoint_left.mp (p (max i k)).rl (hL (le_max_left _ _) hi)
      (subset_closure (hR (le_max_right _ _) hk))
  have visit (x : Pt h) (hx : x ∈ D) (j) (m : ℕ) :
      ∃ n, m ≤ n ∧ f n.unpair.1 = (x, j) := by
    obtain ⟨i, hi⟩ : (x, j) ∈ range f :=
      hf ▸ (show (x, j) ∈ D ×ˢ univ from ⟨hx, trivial⟩)
    exact ⟨Nat.pair i m, Nat.right_le_pair _ _, by rw [Nat.unpair_pair]; exact hi⟩
  refine ⟨D ∩ U, D ∩ V, ?_, ?_, hd.mono inter_subset_right inter_subset_right,
    fun x hx hh ↦ ⟨hx, mem_iUnion.mpr ⟨0, hh⟩⟩, fun x hx hh ↦ ⟨hx, mem_iUnion.mpr ⟨0, hh⟩⟩⟩
  · intro x hx j
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx.2
    obtain ⟨n, hn, he⟩ := visit x hx.1 j m
    have := gl n (p n)
    rw [he] at this
    filter_upwards [this (hL hn hm)] with i hi
    exact ⟨(rk_strand_le x j i).trans hx.1, mem_iUnion.mpr ⟨n + 1, hi⟩⟩
  · intro x hx j
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx.2
    obtain ⟨n, hn, he⟩ := visit x hx.1 j m
    have := gr n (p n)
    rw [he] at this
    filter_upwards [this (hR hn hm)] with i hi
    exact ⟨(rk_strand_le x j i).trans hx.1, mem_iUnion.mpr ⟨n + 1, hi⟩⟩

/-! ### Condensation -/

/-- The points of `A` of height `n` with labels in `U`. -/
def part (A : Set (Pt h)) (n : ℕ) (U : Set ℝ) := {x ∈ A | ht x = n ∧ lab x ∈ U}

/-- The union of the basic sets over which `A` has countably many points of height `n`. -/
def small (A : Set (Pt h)) (n : ℕ) := ⋃ i : ℕ, ⋃ (_ : (part A n (B i)).Countable), B i

/-- The open region of condensation of `A` at height `n`. -/
def region (A : Set (Pt h)) (n : ℕ) := (closure (small A n))ᶜ

theorem few (A : Set (Pt h)) (n : ℕ) : (part A n (region A n)ᶜ).Countable := by
  let F := small A n
  have ho : IsOpen F := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
    basis_exists.choose_spec.1 i
  have hf : IsClosed (closure F \ F) := isClosed_closure.sdiff ho
  have hd : IsNowhereDense (closure F \ F) := by
    rw [IsNowhereDense, hf.closure_eq]
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨y, hy, hyf⟩ := mem_closure_iff.mp (interior_subset hx).1 _
      isOpen_interior hx
    exact (interior_subset hy).2 hyf
  have hc : (part A n F).Countable := by
    apply (countable_iUnion fun i : ℕ ↦ countable_iUnion
      fun hi : (part A n (B i)).Countable ↦ hi).mono
    rintro x ⟨hx, hn, ht⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp ht
    exact mem_iUnion₂.mpr ⟨i, hi, hx, hn, hxi⟩
  apply (hc.union (((labels h).luzin _ hf hd).preimage
    (f := Pt.p (h := h)) (fun _ _ he ↦ congrArg Pt.mk he))).mono
  rintro x ⟨hx, hn, he⟩
  by_cases hF : lab x ∈ F
  · exact Or.inl ⟨hx, hn, hF⟩
  exact Or.inr ⟨not_not.mp he, hF⟩

theorem hit (A : Set (Pt h)) (n : ℕ) (W : Set ℝ) (hW : W ⊆ region A n)
    (i : ℕ) (hi : B i ⊆ W) : ¬ (part A n (B i)).Countable := by
  intro hc
  obtain ⟨x, hx⟩ := basis_exists.choose_spec.2.1 i
  exact hW (hi hx) (subset_closure (mem_iUnion₂.mpr ⟨i, hc, hx⟩))

theorem exists_basic {W : Set ℝ} (ho : IsOpen W) {t : ℝ} (ht : t ∈ W) :
    ∃ i, t ∈ B i ∧ B i ⊆ W :=
  basis_exists.choose_spec.2.2 t W ho ht

theorem witnesses (A : Set (Pt h)) (n : ℕ) (W : Set ℝ)
    (hs : ∀ i, B i ⊆ W → ¬ (part A n (B i)).Countable) (b : Stage) :
    ∃ f : Stage, ∀ i, B i ⊆ W → ∃ y ∈ part A n (B i),
      b < rk y ∧ rk y < f ∧ code h (true, y.p) < f := by
  have he (p : {i : ℕ // B i ⊆ W}) : ∃ y ∈ part A n (B p.val), b < rk y := by
    by_contra! hn
    exact hs _ p.property ((countable_initial b).mono fun _ hx ↦ hn _ hx)
  choose y hy hb using he
  obtain ⟨c, hc⟩ := exists_bound_of_countable
    ((countable_range fun p ↦ rk (y p)).union
      (countable_range fun p ↦ code h (true, (y p).p)))
  refine ⟨c, fun i hi ↦ ⟨y ⟨i, hi⟩, hy _, hb _, ?_, ?_⟩⟩
  · exact hc (Or.inl (mem_range_self (⟨i, hi⟩ : {i : ℕ // B i ⊆ W})))
  · exact hc (Or.inr (mem_range_self (⟨i, hi⟩ : {i : ℕ // B i ⊆ W})))

/-- A set condensing on `W` at height `n` has all late points over `W`, of height at least `n`,
in its closure. -/
theorem capture (A : Set (Pt h)) (n : ℕ) (W : Set ℝ) (ho : IsOpen W)
    (hs : ∀ i, B i ⊆ W → ¬ (part A n (B i)).Countable) :
    ∃ a : Stage, ∀ x : Pt h, a ≤ rk x → n ≤ ht x → lab x ∈ W → x ∈ closure A := by
  choose f hf using witnesses A n W hs
  have hcf : Order.cof Stage ≠ Cardinal.aleph0 := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hC : IsClub {a : Stage | ∀ b < a, f b < a} :=
    IsClub.diag hcf fun b ↦ isClub_Ioi (f b)
  let D := (fun y : Pt h ↦ code h (true, y.p)) '' A
  have inj : Injective (fun y : Pt h ↦ code h (true, y.p)) := by
    rintro ⟨y⟩ ⟨z⟩ he
    exact congrArg Pt.mk (Prod.mk.inj ((code h).injective he)).2
  obtain ⟨a, ha, hc, hal⟩ := h.some.stationary D (hC.inter hcf isClub_limitStages)
  have hmin : ∃ b, b < a := not_isMin_iff.mp hal.not_isMin
  have base (x : Pt h) (hx : rk x = a) (hn : n ≤ ht x) (hw : lab x ∈ W) : x ∈ closure A := by
    have he : ∃ v, Good x v ∧ ∀ k, Aim x none (v k) := by
      apply exists_good x _ (hx ▸ hmin)
      intro b hb ε hε
      obtain ⟨i, _, hi⟩ := exists_basic (ho.inter (Metric.isOpen_ball (x := lab x) (ε := ε)))
        ⟨hw, Metric.mem_ball_self hε⟩
      obtain ⟨y, hy, hb', hr, hco⟩ := hf b i (hi.trans inter_subset_left)
      have hfb : f b < a := hc b (hx ▸ hb)
      have hya : rk y < rk x := hx ▸ hr.trans hfb
      refine ⟨y, ⟨hya, ?_⟩, hb'.le, hya, hy.2.1.le.trans hn, (hi hy.2.2).2⟩
      rw [hx, ha]
      exact ⟨mem_image_of_mem _ hy.1, hco.trans hfb⟩
    refine mem_closure_of_tendsto (conv x none) (Eventually.of_forall fun k ↦ ?_)
    have hm := (aim x none he k).2
    rw [hx, ha] at hm
    exact inj.mem_set_image.mp hm.1
  refine ⟨a, fun x ↦ ?_⟩
  induction hr : rk x using WellFoundedLT.induction generalizing x with
  | _ r ih =>
    subst hr
    intro hax hn hw
    rcases hax.eq_or_lt with hx | hx
    · exact base x hx.symm hn hw
    have he : ∃ v, Good x v ∧ ∀ k, Aim x (some n) (v k) := by
      apply exists_good x _ ⟨a, hx⟩
      intro b hb ε hε
      obtain ⟨y, hy, hh, hd⟩ := exists_point (h := h) b n (lab x) hε
      exact ⟨y, ⟨hh, hy ▸ hb⟩, hy.ge, hy ▸ hb, hh.le.trans hn, hd⟩
    have hl : ∀ᶠ k in atTop, lab (strand x (some n) k) ∈ W :=
      (good x (some n)).1 (ho.mem_nhds hw)
    rw [← closure_closure]
    refine mem_closure_of_tendsto (conv x (some n)) ?_
    filter_upwards [(good x (some n)).2.2 a hx, hl] with k hk hkw
    have hm := aim x (some n) he k
    exact ih _ hm.2 _ rfl hk hm.1.ge hkw

/-- The union of the regions of condensation. -/
def side (A : Set (Pt h)) := ⋃ n, region A n

theorem open_side (A : Set (Pt h)) : IsOpen (side A) :=
  isOpen_iUnion fun _ ↦ isClosed_closure.isOpen_compl

theorem outside (A : Set (Pt h)) : (A \ lab ⁻¹' side A).Countable := by
  apply (countable_iUnion (few A)).mono
  rintro x ⟨hx, hn⟩
  exact mem_iUnion.mpr ⟨ht x, hx, rfl, fun hc ↦ hn (mem_iUnion.mpr ⟨ht x, hc⟩)⟩

theorem no_common {E F : Set (Pt h)} (hd : Disjoint (closure E) F) {n m : ℕ} (hnm : n ≤ m)
    {t : ℝ} (hn : t ∈ region E n) (hm : t ∈ region F m) : False := by
  let W := region E n ∩ region F m
  have ho : IsOpen W := isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl
  obtain ⟨a, ha⟩ := capture E n W ho fun i hi ↦
    hit E n _ Subset.rfl i (hi.trans inter_subset_left)
  obtain ⟨i, _, hi⟩ := exists_basic ho (show t ∈ W from ⟨hn, hm⟩)
  obtain ⟨y, hy, hay⟩ : ∃ y ∈ part F m (B i), a < rk y := by
    by_contra! hc
    exact hit F m _ Subset.rfl i (hi.trans inter_subset_right)
      ((countable_initial a).mono fun _ hx ↦ hc _ hx)
  exact disjoint_left.mp hd (ha y hay.le (hnm.trans hy.2.1.ge) (hi hy.2.2)) hy.1

theorem side_disjoint {E F : Set (Pt h)} (h1 : Disjoint (closure E) F)
    (h2 : Disjoint E (closure F)) : Disjoint (side E) (side F) := by
  apply disjoint_left.mpr
  intro t hx hy
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  obtain ⟨m, hm⟩ := mem_iUnion.mp hy
  rcases le_total n m with hnm | hmn
  · exact no_common h1 hnm hn hm
  · exact no_common h2.symm hmn hm hn

/-! ### Complete normality -/

theorem protect (C : Set (Pt h)) (a : Stage) (hC : ∀ x ∈ C, rk x < a) :
    ∃ W : Set (Pt h), IsOpen W ∧ C ⊆ W ∧ ∀ x ∈ closure W, a ≤ rk x → x ∈ closure C := by
  let P := {x | x ∈ closure C ∧ rk x ≤ a}
  let Q := {x | rk x = a ∧ x ∉ closure C}
  have hQ : IsClosed (Q ∪ {x | a < rk x}) := by
    refine isOpen_compl_iff.mp fun x hx j ↦ ?_
    have hxa : rk x ≤ a := le_of_not_gt fun hh ↦ hx (Or.inr hh)
    refine Eventually.of_forall fun i hi ↦ ?_
    rcases ((good x j).2.1 i).1 with he | hlt
    · rw [he] at hi
      exact hx hi
    have := hlt.trans_le hxa
    exact hi.elim (fun hh ↦ this.ne hh.1) fun hh ↦ lt_asymm this hh
  have h1 : Disjoint (closure P) Q := by
    apply disjoint_left.mpr
    intro x hx hq
    exact hq.2 (closure_minimal (show P ⊆ closure C from fun _ hz ↦ hz.1) isClosed_closure hx)
  have h2 : Disjoint P (closure Q) := by
    apply disjoint_left.mpr
    intro x hx hq
    rcases closure_minimal subset_union_left hQ hq with hh | hh
    · exact hh.2 hx.1
    · exact hx.2.not_gt hh
  obtain ⟨U, V, hU, hV, hUV, hP, hVQ⟩ := separate_initial a P Q h1 h2
  let W := U ∩ {x | rk x < a}
  have hW : IsOpen W := hU.inter (open_lt a)
  let Z := closure C ∪ (closure W ∩ {x | rk x < a})
  have hZ : IsClosed Z := by
    refine closed_of Z fun x j hx ↦ ?_
    rcases frequently_or_distrib.mp hx with hx | hx
    · exact Or.inl (isClosed_closure.mem_of_frequently_of_tendsto hx (conv x j))
    rcases lt_trichotomy (rk x) a with hxa | hxa | hxa
    · exact Or.inr ⟨isClosed_closure.mem_of_frequently_of_tendsto
        (hx.mono fun _ hi ↦ hi.1) (conv x j), hxa⟩
    · by_cases hxC : x ∈ closure C
      · exact Or.inl hxC
      have hxV : x ∈ V := hVQ x hxa.le ⟨hxa, hxC⟩
      obtain ⟨i, hi, hiV⟩ := (hx.and_eventually (hV x hxV j)).exists
      obtain ⟨z, hzV, hzW⟩ := mem_closure_iff.mp hi.1 V hV hiV
      exact (disjoint_left.mp hUV hzW.1 hzV).elim
    · obtain ⟨i, hi, hia⟩ := (hx.and_eventually ((good x j).2.2 a hxa)).exists
      exact (hia.not_gt hi.2).elim
  have hCW : C ⊆ W := fun x hx ↦
    ⟨hP x (hC x hx).le ⟨subset_closure hx, (hC x hx).le⟩, hC x hx⟩
  refine ⟨W, hW, hCW, fun x hx hax ↦ ?_⟩
  have hWZ : W ⊆ Z := fun z hz ↦ Or.inr ⟨subset_closure hz, hz.2⟩
  exact (closure_minimal hWZ hZ hx).elim id fun hh ↦ (hax.not_gt hh.2).elim

instance : CompletelyNormalSpace (Pt h) := by
  refine ⟨fun s t h1 h2 ↦ SeparatedNhds.disjoint_nhdsSet ?_⟩
  obtain ⟨a, ha⟩ := bounded _ ((outside s).union (outside t))
  obtain ⟨Ws, hWs, hsW, hsc⟩ := protect (s \ lab ⁻¹' side s) a fun x hx ↦ ha x (Or.inl hx)
  obtain ⟨Wt, hWt, htW, htc⟩ := protect (t \ lab ⁻¹' side t) a fun x hx ↦ ha x (Or.inr hx)
  obtain ⟨U, V, hU, hV, hUV, hsU, htV⟩ := separate_initial a s t h1 h2
  let U₀ := U ∩ Ws
  let V₀ := V ∩ Wt
  have key₁ : ∀ x ∈ t, x ∉ closure U₀ := by
    intro x hx hc
    rcases le_or_gt a (rk x) with hax | hax
    · exact disjoint_left.mp h1
        (closure_mono sdiff_subset (hsc x (closure_mono inter_subset_right hc) hax)) hx
    obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.mp hc V hV (htV x hax.le hx)
    exact disjoint_left.mp hUV hzU.1 hzV
  have key₂ : ∀ x ∈ s, x ∉ closure V₀ := by
    intro x hx hc
    rcases le_or_gt a (rk x) with hax | hax
    · exact disjoint_left.mp h2 hx
        (closure_mono sdiff_subset (htc x (closure_mono inter_subset_right hc) hax))
    obtain ⟨z, hzU, hzV⟩ := mem_closure_iff.mp hc U hU (hsU x hax.le hx)
    exact disjoint_left.mp hUV hzU hzV.1
  refine ⟨(U₀ ∪ lab ⁻¹' side s) \ closure V₀, (V₀ ∪ lab ⁻¹' side t) \ closure U₀,
    ((hU.inter hWs).union ((open_side s).preimage lab_continuous)).sdiff isClosed_closure,
    ((hV.inter hWt).union ((open_side t).preimage lab_continuous)).sdiff isClosed_closure,
    fun x hx ↦ ⟨?_, key₂ x hx⟩, fun x hx ↦ ⟨?_, key₁ x hx⟩, ?_⟩
  · by_cases hxs : x ∈ lab ⁻¹' side s
    · exact Or.inr hxs
    have hxa : rk x < a := ha x (Or.inl ⟨hx, hxs⟩)
    exact Or.inl ⟨hsU x hxa.le hx, hsW ⟨hx, hxs⟩⟩
  · by_cases hxt : x ∈ lab ⁻¹' side t
    · exact Or.inr hxt
    have hxa : rk x < a := ha x (Or.inr ⟨hx, hxt⟩)
    exact Or.inl ⟨htV x hxa.le hx, htW ⟨hx, hxt⟩⟩
  apply disjoint_left.mpr
  rintro x ⟨hx | hx, hxV⟩ ⟨hy | hy, hyU⟩
  · exact disjoint_left.mp hUV hx.1 hy.1
  · exact hyU (subset_closure hx)
  · exact hxV (subset_closure hy)
  · exact disjoint_left.mp (side_disjoint h1 h2) hx hy

/-! ### The covering property fails -/

theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace (Pt h) := by
  intro hc
  let F (n : ℕ) := {x : Pt h | n ≤ ht x}
  have hf (n) : IsClosed (F n) := by
    refine closed_of _ fun x j hx ↦ ?_
    obtain ⟨i, hi⟩ := hx.exists
    exact hi.trans ((good x j).2.1 i).2
  have he : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun x hx ↦
    Nat.not_succ_le_self _ (mem_iInter.mp hx (ht x + 1))
  obtain ⟨U, hu, htU, hn⟩ := exists_open_supersets_of_countablyMetacompactSpace F hf
    (fun _ _ hle _ hx ↦ hle.trans hx) he
  have countable (n : ℕ) : (U n)ᶜ.Countable := by
    have part_countable (k : ℕ) : (part (U n)ᶜ k univ).Countable := by
      by_cases hw : (region (U n)ᶜ k).Nonempty
      swap
      · rw [not_nonempty_iff_eq_empty] at hw
        have := few (U n)ᶜ k
        rwa [hw, compl_empty] at this
      obtain ⟨t, htw⟩ := hw
      obtain ⟨a, ha⟩ := capture (U n)ᶜ k (region (U n)ᶜ k) isClosed_closure.isOpen_compl
        (hit _ _ _ Subset.rfl)
      obtain ⟨d, hd⟩ := Metric.isOpen_iff.mp
        (isClosed_closure.isOpen_compl : IsOpen (region (U n)ᶜ k)) t htw
      obtain ⟨y, hy, hh, hl⟩ := exists_point (h := h) a (max n k) t hd.1
      have hm := ha y hy.ge (hh ▸ le_max_right _ _) (hd.2 hl)
      rw [(hu n).isClosed_compl.closure_eq] at hm
      exact (hm (htU n (show n ≤ ht y from hh ▸ le_max_left _ _))).elim
    apply (countable_iUnion part_countable).mono
    exact fun x hx ↦ mem_iUnion.mpr ⟨ht x, hx, rfl, trivial⟩
  obtain ⟨a, ha⟩ := bounded _ (countable_iUnion countable)
  obtain ⟨y, hy, -⟩ := exists_point (h := h) a 0 0 one_pos
  apply eq_empty_iff_forall_notMem.mp hn y
  exact mem_iInter.mpr fun i ↦ by_contra fun hi ↦ (ha y (mem_iUnion.mpr ⟨i, hi⟩)).ne hy

/-- TBE-OP-9609 under diamond: there is a completely normal submetrizable space which is not
countably metacompact. -/
theorem proved (h : Diamond) :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9609 :=
  ⟨Pt h, inferInstance, inferInstance,
    TopologyByExample.SubmetrizableSpace.of_injection lab_continuous lab_injective,
    not_countablyMetacompact⟩

/-- The diamond principle holds in a model of ZFC. -/
@[expose] def diamondConsistent9609 :
    TopologyByExample.Forcing.ConsistentWithZFC Diamond :=
  TopologyByExample.Forcing.diamondIndependentOfZFC.toConsistentWithZFC

end

end TopologyByExample.OpenProblems.Resolved.TbeOp9609
