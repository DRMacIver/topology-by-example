/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Axioms.Independence.Constructibility
import TopologyByExample.Axioms.Independence.Diamond
import all TopologyByExample.OpenProblems.Resolved.EventuallyDifferent
import TopologyByExample.OpenProblems.Resolved.Frames

/-!
# Separating the vertex of a fan square times ω₁

In the constructible universe, use diamond-star to compress branches of the
binary tree of height ω₁ to countably many classes at each stage, as in
`EventuallyDifferent`. Diamond chooses a height for the fan rectangle at
each splitting stage and predicts the traces of a putative separation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Function Set Order Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2988

open Forcing EventuallyDifferent RecentProgress2

private abbrev Ω := TopologyByExample.OmegaOne
private abbrev I := Set Ω

private theorem card : #(Ω) = ℵ₁ := by
  change #((ω₁ : Ordinal.{0}).ToType) = ℵ₁
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem cofΩ : cof Ω = ℵ₁ := by
  rw [spaceOmegaOneEquivComb.cof_congr]
  simpa only [Nat.cast_zero, zero_add] using RudinDowker.cof_index 0

private theorem reg : cof Ω ≠ ℵ₀ := cofΩ.trans_ne Cardinal.aleph0_lt_aleph_one.ne'

private instance : IsRegularCardinalOrder Ω where
  type_lt_le_ord_cof := by
    rw [cofΩ]
    change typeLT ((ω₁ : Ordinal.{0}).ToType) ≤ _
    simp

private theorem guess (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ d : Ω → I, ∀ X : I, ∀ C : Set Ω, IsClub C → ∃ a ∈ C, d a = X ∩ Iio a := by
  obtain ⟨d⟩ := diamond_of_satisfies_axL_univ hL
  let e := spaceOmegaOneEquivComb
  refine ⟨fun a ↦ e ⁻¹' d.guess (e a), fun X C hc ↦ ?_⟩
  have hi : IsClub (e '' C) := isClubIn_univ_iff.mp (isClubIn_univ_codeSpaceClub_iff.mpr hc)
  obtain ⟨_, ha, a, h, rfl⟩ := d.stationary (e '' X) hi
  change d.guess (e a) = e '' X ∩ Iio (e a) at ha
  refine ⟨a, h, ?_⟩
  ext
  simp [ha]

private theorem coding : Nonempty ((Ω × ℕ) ↪ Ω) := by
  apply (Cardinal.le_def _ _).mp
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, card, Cardinal.mk_nat,
    Cardinal.mul_aleph0_eq Cardinal.aleph0_lt_aleph_one.le]

private theorem predict (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ (A D : Ω → I) (m : Ω → ℕ), ∀ (X S C : I) (n : ℕ), IsClub C → ¬ BddAbove S →
      ∃ a ∈ C, A a = X ∩ Iio a ∧ D a = S ∩ Iio a ∧ m a = n ∧ a ∈ closure (D a) := by
  classical
  obtain ⟨d, hd⟩ := guess hL
  obtain ⟨e⟩ := coding
  let m (a : Ω) := Classical.epsilon fun n ↦ e (⊥, n + 2) ∈ d a
  let g (a : Ω) (j : ℕ) := {b | b < a ∧ e (b, j) ∈ d a}
  refine ⟨fun a ↦ g a 0, fun a ↦ g a 1, m, fun X S C n hc hs ↦ ?_⟩
  let U := {z : Ω × ℕ | (z.2 = 0 ∧ z.1 ∈ X) ∨ (z.2 = 1 ∧ z.1 ∈ S) ∨ z.2 = n + 2}
  choose t ht hgt using not_bddAbove_iff.mp hs
  let f (b : Ω) := max (t b) (max (e (b, 0)) (e (b, 1)))
  have h : IsClub {a : Ω | ∀ b < a, f b < a} := IsClub.diag reg fun b ↦ isClub_Ioi (f b)
  obtain ⟨a, ⟨ha, hfa, hna⟩, hd⟩ := hd (e '' U)
    (C ∩ ({a | ∀ b < a, f b < a} ∩ Ioi (e (⊥, n + 2))))
    (hc.inter reg (h.inter reg (isClub_Ioi _)))
  have mem (b j) : e (b, j) ∈ d a ↔ (b, j) ∈ U ∧ e (b, j) < a := by
    rw [hd, mem_inter_iff, e.injective.mem_set_image, mem_Iio]
  have hx : g a 0 = X ∩ Iio a := by
    ext b
    by_cases hb : b < a
    · have he := (max_lt_iff.mp (max_lt_iff.mp (hfa b hb)).2).1
      simp [g, mem, U, he, hb]
    simp [g, hb]
  have hd' : g a 1 = S ∩ Iio a := by
    ext b
    by_cases hb : b < a
    · have he := (max_lt_iff.mp (max_lt_iff.mp (hfa b hb)).2).2
      simp [g, mem, U, he, hb]
    simp [g, hb]
  refine ⟨a, ha, hx, hd', ?_, ?_⟩
  · have hm : e (⊥, m a + 2) ∈ d a :=
      Classical.epsilon_spec (p := fun k ↦ e (⊥, k + 2) ∈ d a)
        ⟨n, (mem _ _).mpr ⟨Or.inr (Or.inr rfl), hna⟩⟩
    simpa [U] using ((mem _ _).mp hm).1
  change a ∈ closure (g a 1)
  rw [hd']
  have ht' (b) (hb : b < a) : t b < a := (max_lt_iff.mp (hfa b hb)).1
  have hbot : ⊥ < a := bot_le.trans_lt hna
  refine IsLUB.mem_closure ⟨fun _ hb ↦ le_of_lt hb.2, fun b hb ↦ le_of_not_gt ?_⟩
    ⟨t ⊥, ht _, ht' _ hbot⟩
  exact fun h ↦ (hgt b).not_ge (hb ⟨ht b, ht' b h⟩)

private theorem compress (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ (C : I → I) (r : Ω → I → ℕ), (∀ X, IsClub (C X)) ∧
      ∀ a X Y, r a X = r a Y → ∀ b ∈ C X, b ≤ a → X ∩ Iic b = Y ∩ Iic b := by
  classical
  obtain ⟨G, hG⟩ := guesses_of_axL hL
  choose C hc h using hG
  choose! k hk using h
  choose f hf using exists_injOn_Iic
  have hs (a : Ω) (X : I) :
      ∃ c ≤ a, (∀ b ∈ C X, b ≤ a → b ≤ c) ∧
        ((∃ b ∈ C X, b ≤ a) → c ∈ C X) := by
    by_cases he : ∃ b ∈ C X, b ≤ a
    · obtain ⟨b, hb, hba⟩ := he
      obtain ⟨c, hc', hca, hm⟩ := exists_last (hc X) hb hba
      exact ⟨c, hca, hm, fun _ ↦ hc'⟩
    exact ⟨a, le_rfl, fun _ _ h ↦ h, fun h ↦ (he h).elim⟩
  choose c hca hmax hmem using hs
  let R (a : Ω) (X : I) := (f a (c a X), decide (c a X ∈ C X), k X (c a X), decide (c a X ∈ X))
  obtain ⟨g, hg⟩ := exists_injective_nat (ℕ × Bool × ℕ × Bool)
  refine ⟨C, fun a X ↦ g (R a X), hc, fun a X Y he b hb hba ↦ ?_⟩
  have h' := hg he
  simp only [R, Prod.mk.injEq, decide_eq_decide] at h'
  have hxy := hf a (hca a X) (hca a Y) h'.1
  have hx := hmem a X ⟨b, hb, hba⟩
  have hy := h'.2.1.mp hx
  have hsub : X ∩ Iio (c a X) = Y ∩ Iio (c a Y) := by
    rw [← hk _ _ hx, ← hk _ _ hy, h'.2.2.1, hxy]
  have hbit := h'.2.2.2
  rw [← hxy] at hsub hbit
  ext u
  by_cases hu : u ≤ b
  · rcases (hu.trans (hmax a X b hb hba)).eq_or_lt with h | h
    · subst u
      simp [hbit]
    simpa [h, hu] using Set.ext_iff.mp hsub u
  simp [hu]

private def Split (C : I → I) (X Y : I) (b : Ω) : Prop :=
  b ∈ C X ∧ b ∈ C Y ∧ X ∩ Iio b = Y ∩ Iio b ∧ ¬ (b ∈ X ↔ b ∈ Y)

private theorem Split.rev {C : I → I} {X Y : I} {b : Ω} (h : Split C X Y b) :
    Split C Y X b :=
  ⟨h.2.1, h.1, h.2.2.1.symm, fun e ↦ h.2.2.2 e.symm⟩

private theorem Split.not_lt {C : I → I} {X Y Z : I} {b d : Ω} (h : Split C X Y b)
    (h' : Split C X Z d) (he : Y ∩ Iic b = Z ∩ Iic b) : ¬ b < d := by
  intro hlt
  have e : b ∈ Y ↔ b ∈ Z := by simpa using Set.ext_iff.mp he b
  have e' : b ∈ X ↔ b ∈ Z := by simpa [hlt] using Set.ext_iff.mp h'.2.2.1 b
  exact h.2.2.2 (e'.trans e.symm)

private theorem pad (C : I → I) (r : Ω → I → ℕ)
    (hr : ∀ a X Y, r a X = r a Y → ∀ b ∈ C X, b ≤ a → X ∩ Iic b = Y ∩ Iic b)
    (m : Ω → ℕ) (a : Ω) :
    ∃ p : I → ℕ, ∀ X Y b, Split C X Y b → b ≤ a → m b < max (p X) (p Y) := by
  let S (X : I) (n : ℕ) := {b | b ≤ a ∧ ∃ Y, r a Y = n ∧ Split C X Y b}
  have hf (X : I) (n : ℕ) : (S X n).Finite := by
    apply Set.Subsingleton.finite
    rintro b ⟨hb, Y, hy, hs⟩ d ⟨hd, Z, hz, ht⟩
    exact le_antisymm (not_lt.mp (ht.not_lt hs (hr a Z Y (hz.trans hy.symm) d ht.2.1 hd)))
      (not_lt.mp (hs.not_lt ht (hr a Y Z (hy.trans hz.symm) b hs.2.1 hb)))
  choose p hp using fun X ↦ (((finite_Iic (r a X)).biUnion fun n _ ↦ hf X n).image m).bddAbove
  have h (X Y : I) (b : Ω) (hs : Split C X Y b) (hb : b ≤ a) (he : r a Y ≤ r a X) :
      m b < p X + 1 :=
    Nat.lt_succ_of_le (hp X ⟨b, mem_iUnion₂.mpr ⟨r a Y, he, hb, Y, rfl, hs⟩, rfl⟩)
  refine ⟨fun X ↦ p X + 1, fun X Y b hs hb ↦ ?_⟩
  rcases le_total (r a Y) (r a X) with hl | hl
  · exact (h X Y b hs hb hl).trans_le (le_max_left _ _)
  exact (h Y X b hs.rev hb hl).trans_le (le_max_right _ _)

private theorem cofinal_value (q : Ω → ℕ) : ∃ n, ¬ BddAbove {a | q a = n} := by
  by_contra! h
  choose b hb using h
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  obtain ⟨a, ha⟩ := exists_gt c
  exact ha.not_ge ((hb (q a) (show a ∈ {s | q s = q a} from rfl)).trans (hc (mem_range_self _)))

private abbrev J := Set ℝ

private theorem matrix (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ∃ p : Ω → J → ℕ, ∀ q : Ω → J → ℕ, ∃ (i j : J) (n : ℕ) (b : Ω),
      (∀ a ≥ b, n < max (p a i) (p a j)) ∧
      b ∈ closure {a | q a i = n ∧ q a j = n} := by
  classical
  obtain ⟨C, r, hc, hr⟩ := compress hL
  obtain ⟨A, D, m, hD⟩ := predict hL
  choose p hp using pad C r hr m
  obtain ⟨e⟩ := (Cardinal.le_def Ω ℝ).mp
    (card.trans_le (Cardinal.aleph_one_le_continuum.trans_eq Cardinal.mk_real.symm))
  let f (X : I) := e '' X
  refine ⟨fun a i ↦ p a (e ⁻¹' i), fun q ↦ ?_⟩
  let S (X : I) (n : ℕ) := {a | q a (f X) = n}
  let P (a : Ω) (X : I) := a ∈ C X ∧ A a = X ∩ Iio a ∧ D a = S X (m a) ∩ Iio a
  let Y : I := {a | ¬ ∃ X, P a X ∧ a ∈ X}
  obtain ⟨n, hn⟩ := cofinal_value (fun a ↦ q a (f Y))
  obtain ⟨b, hb, hA, hS, hm, hcl⟩ := hD Y (S Y n) (C Y) n (hc Y) hn
  rw [← hm] at hS
  have hy : P b Y := ⟨hb, hA, hS⟩
  have hny : b ∉ Y := fun hi ↦ hi ⟨Y, hy, hi⟩
  obtain ⟨X, ⟨hx, hax, hsx⟩, hbx⟩ := not_not.mp hny
  have hs : Split C X Y b := ⟨hx, hb, hax.symm.trans hA, fun h ↦ hny (h.mp hbx)⟩
  refine ⟨f X, f Y, m b, b, fun a ha ↦ ?_, closure_mono ?_ hcl⟩
  · simpa only [f, preimage_image_eq _ e.injective] using hp a X Y b hs ha
  intro z hz
  exact ⟨((hsx ▸ hz : z ∈ S X (m b) ∩ Iio b)).1, ((hS ▸ hz : z ∈ S Y (m b) ∩ Iio b)).1⟩

private abbrev F := SeqFanType J

private instance : TopologicalSpace F := seqFanTop J

private def apex : F := .inr ()

private def atLevel (i : J) (n : ℕ) : F := .inl (i, n)

private def tail (p : J → ℕ) : Set F :=
  {z | match z with
     | .inl (i, n) => p i ≤ n
     | .inr _ => True}

private theorem tail_open (p : J → ℕ) : IsOpen (tail p) :=
  fun _ i ↦ ⟨p i, fun _ h ↦ h⟩

private theorem level_open (i : J) (n : ℕ) : IsOpen ({atLevel i n} : Set F) := by
  intro h
  cases (show apex = atLevel i n from h)

private instance : T1Space F where
  t1 z := by
    apply isOpen_compl_iff.mp
    intro h i
    rcases z with ⟨j, m⟩ | ⟨⟩
    · exact ⟨m + 1, fun n hn e ↦ hn.not_gt (by
        cases (show atLevel i n = atLevel j m from e)
        exact Nat.lt_succ_self _)⟩
    exact (h rfl).elim

private def bad (p : Ω → J → ℕ) : Set ((F × F) × Ω) :=
  {z | ∃ (i j : J) (n : ℕ), z.1 = (atLevel i n, atLevel j n) ∧
    ∀ a ≥ z.2, n < max (p a i) (p a j)}

private theorem bad_closed (p : Ω → J → ℕ) : IsClosed (bad p) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  rintro ⟨⟨⟨i, n⟩ | ⟨⟩, ⟨j, k⟩ | ⟨⟩⟩, b⟩ hz
  · have he : ∃ c ≥ b, k = n → max (p c i) (p c j) ≤ n := by
      by_cases h : k = n
      · subst k
        by_contra! h'
        exact hz ⟨i, j, n, rfl, fun a ha ↦ (h' a ha).2⟩
      exact ⟨b, le_rfl, fun h' ↦ (h h').elim⟩
    obtain ⟨a, ha, h⟩ := he
    refine ⟨_, ?_, ((level_open i n).prod (level_open j k)).prod (OmegaOne.isOpen_Iic a),
      ⟨⟨rfl, rfl⟩, ha⟩⟩
    rintro ⟨⟨_, _⟩, c⟩ ⟨⟨rfl, rfl⟩, hc⟩ ⟨s, t, l, e, hh⟩
    simp only [atLevel, Prod.mk.injEq, Sum.inl.injEq] at e
    obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := e
    exact (hh a hc).not_ge (h rfl)
  · refine ⟨_, ?_, ((level_open i n).prod (tail_open fun _ ↦ n + 1)).prod isOpen_univ,
      ⟨⟨rfl, trivial⟩, trivial⟩⟩
    rintro ⟨⟨_, y⟩, c⟩ ⟨⟨rfl, hy⟩, _⟩ ⟨s, t, l, e, _⟩
    simp only [atLevel, Prod.mk.injEq, Sum.inl.injEq] at e
    obtain ⟨⟨rfl, rfl⟩, rfl⟩ := e
    exact Nat.not_succ_le_self _ hy
  · refine ⟨_, ?_, ((tail_open fun _ ↦ k + 1).prod (level_open j k)).prod isOpen_univ,
      ⟨⟨trivial, rfl⟩, trivial⟩⟩
    rintro ⟨⟨x, _⟩, c⟩ ⟨⟨hx, rfl⟩, _⟩ ⟨s, t, l, e, _⟩
    simp only [atLevel, Prod.mk.injEq, Sum.inl.injEq] at e
    obtain ⟨rfl, rfl, rfl⟩ := e
    exact Nat.not_succ_le_self _ hx
  refine ⟨_, ?_, ((tail_open (p b)).prod (tail_open (p b))).prod (OmegaOne.isOpen_Iic b),
    ⟨⟨trivial, trivial⟩, (show b ≤ b from le_rfl)⟩⟩
  rintro ⟨z, c⟩ ⟨⟨hx, hy⟩, hc⟩ ⟨s, t, l, e, hh⟩
  change z = _ at e
  subst z
  exact (hh b hc).not_ge (max_le hx hy)

private theorem nonnormal (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    ¬ NormalSpace ((F × F) × Ω) := by
  intro h
  obtain ⟨p, hp⟩ := matrix hL
  have hc : IsClosed ({(apex, apex)} ×ˢ (univ : Set Ω)) :=
    isClosed_singleton.prod isClosed_univ
  obtain ⟨U, hu, hsub, hcl⟩ := normal_exists_closure_subset hc (bad_closed p).isOpen_compl
    (by rintro ⟨z, b⟩ ⟨rfl, _⟩ ⟨i, j, n, e, _⟩; cases e)
  have hs (a : Ω) : ∃ q : J → ℕ, ∀ i j n, q i ≤ n → q j ≤ n →
      ((atLevel i n, atLevel j n), a) ∈ U := by
    obtain ⟨V, W, hv, _, hV, hW, hw⟩ := isOpen_prod_iff.mp hu (apex, apex) a (hsub ⟨rfl, trivial⟩)
    obtain ⟨S, T, hs, ht, hS, hT, hst⟩ := isOpen_prod_iff.mp hv apex apex hV
    choose s hs' using hs hS
    choose t ht' using ht hT
    refine ⟨fun i ↦ max (s i) (t i), fun i j n hi hj ↦ hw ⟨hst ⟨?_, ?_⟩, hW⟩⟩
    · exact hs' i n (max_le_iff.mp hi).1
    exact ht' j n (max_le_iff.mp hj).2
  choose q hq using hs
  obtain ⟨i, j, n, b, hbad, hb⟩ := hp q
  let f (a : Ω) := ((atLevel i n, atLevel j n), a)
  have hf : Continuous f := continuous_const.prodMk continuous_id
  apply hcl (show f b ∈ closure U from ?_) ⟨i, j, n, rfl, hbad⟩
  refine closure_mono ?_ (image_closure_subset_closure_image hf (mem_image_of_mem f hb))
  rintro _ ⟨a, ⟨ha, ha'⟩, rfl⟩
  exact hq _ _ _ _ ha.le ha'.le

/-- In the constructible universe the square of the stated fan times ω₁ is nonnormal. -/
public theorem proved2988 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    KoszmiderZfcSequentialFanTwoPowCSquareTimesOmegaOneNonNormal := by
  let Ω' := OrdinalCombinatorics.OmegaOne
  let _ : TopologicalSpace Ω' := Preorder.topology Ω'
  let _ : OrderTopology Ω' := ⟨rfl⟩
  intro h
  exact nonnormal hL ((Homeomorph.refl (F × F)).prodCongr
    (show Ω ≃ₜ Ω' from spaceOmegaOneEquivComb.toHomeomorph).symm).normalSpace


private abbrev M := Σ _ : J, OnePoint ℕ

private def quotient (z : M) : F := z.2.elim apex (atLevel z.1)

private theorem lasnev : IsLasnevSpace F := by
  have hm : MetrizableSpace M := by
    have := Frames.metrizableSpace_sequence
    let _ := metrizableSpaceMetric (OnePoint ℕ)
    let m : MetricSpace M := Metric.Sigma.metricSpace
    exact @EMetricSpace.metrizableSpace _ (@MetricSpace.toEMetricSpace _ m)
  refine ⟨inferInstance, M, inferInstance, quotient, hm, ?_, ?_, ?_⟩
  · apply continuous_sigma_iff.mpr
    intro i
    apply (OnePoint.continuous_iff_from_nat _).mpr
    exact tendsto_nhds.mpr fun s hs ha ↦ mem_atTop_sets.mpr (hs ha i)
  · intro s hs
    apply isOpen_compl_iff.mp
    intro ha i
    have hi : (⟨i, OnePoint.infty⟩ : M) ∉ s :=
      fun h ↦ ha ⟨⟨i, OnePoint.infty⟩, h, rfl⟩
    have ht : Tendsto (fun n : ℕ ↦ (⟨i, (n : OnePoint ℕ)⟩ : M)) atTop
        (𝓝 ⟨i, OnePoint.infty⟩) :=
      (OnePoint.continuous_iff_from_nat (fun z ↦ (⟨i, z⟩ : M))).mp
        (continuous_sigmaMk (σ := fun _ : J ↦ OnePoint ℕ) (i := i))
    obtain ⟨N, hN⟩ := mem_atTop_sets.mp (ht (hs.isOpen_compl.mem_nhds hi))
    refine ⟨N, fun n hn ↦ ?_⟩
    rintro ⟨⟨j, z⟩, hz, he⟩
    induction z using OnePoint.rec with
    | infty => cases he
    | coe m =>
      change Sum.inl (j, m) = (Sum.inl (i, n) : F) at he
      cases he
      exact hN _ hn hz
  · rintro (⟨i, n⟩ | ⟨⟩)
    · exact ⟨⟨i, n⟩, rfl⟩
    exact ⟨⟨∅, OnePoint.infty⟩, rfl⟩

private abbrev K := Option (Option Ω)

private abbrev SigmaFan := {x : K → F // {i | x i ≠ apex}.Countable}

private def idx (a : Ω) : K := some (some a)

private def one : F := atLevel ∅ 0

private theorem ne : one ≠ apex := by intro h; cases h

private noncomputable def code (z : (F × F) × Ω) (i : K) : F :=
  match i with
  | none => z.1.1
  | some none => z.1.2
  | some (some a) => if a < z.2 then one else apex

private noncomputable def embed (z : (F × F) × Ω) : SigmaFan := by
  refine ⟨code z, ?_⟩
  apply (((OmegaOne.countable_Iio z.2).image idx).insert (some none) |>.insert none).mono
  rintro (_ | (_ | a)) ha
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  refine Or.inr (Or.inr ⟨a, ?_, rfl⟩)
  exact lt_of_not_ge fun h ↦ ha (ite_eq_right h.not_gt)

private theorem test (z : (F × F) × Ω) (a : Ω) :
    (embed z).val (idx a) = if a < z.2 then one else apex := rfl

private theorem before (z : (F × F) × Ω) (a : Ω) :
    (embed z).val (idx a) ≠ apex ↔ a < z.2 := by
  simp [test, ne]

private theorem after (z : (F × F) × Ω) (a : Ω) :
    (embed z).val (idx a) ≠ one ↔ z.2 ≤ a := by
  simp [test, ne.symm]

private theorem cont_embed : Continuous embed := by
  apply Continuous.subtype_mk
  apply continuous_pi
  rintro (_ | (_ | a))
  · exact continuous_fst.fst
  · exact continuous_fst.snd
  have h : IsClopen {z : (F × F) × Ω | a < z.2} :=
    ⟨isOpen_compl_iff.mp (by
      convert (OmegaOne.isOpen_Iic a).preimage (continuous_snd (X := F × F)) using 1
      ext z
      simp), isOpen_lt continuous_const continuous_snd⟩
  apply continuous_if _ continuous_const.continuousOn continuous_const.continuousOn
  exact fun z hz ↦ (notMem_empty z (h.frontier_eq ▸ hz)).elim

private theorem inj_embed : Injective embed := by
  intro x y he
  have h (a : Ω) : a < x.2 ↔ a < y.2 := by rw [← before, ← before, he]
  exact Prod.ext (Prod.ext (congrArg (fun z : SigmaFan ↦ z.val none) he)
    (congrArg (fun z : SigmaFan ↦ z.val (some none)) he))
    (le_antisymm (not_lt.mp fun hl ↦ lt_irrefl _ ((h _).mp hl))
      (not_lt.mp fun hl ↦ lt_irrefl _ ((h _).mpr hl)))

private def first (w : SigmaFan) : F × F := (w.val none, w.val (some none))

private theorem ev_cont (i : K) : Continuous (fun w : SigmaFan ↦ w.val i) :=
  (continuous_apply i).comp continuous_subtypeVal

private theorem cont_first : Continuous first :=
  (ev_cont none).prodMk (ev_cont (some none))

private theorem open_test (a : Ω) (x : F) : IsOpen {w : SigmaFan | w.val (idx a) ≠ x} :=
  isOpen_compl_singleton.preimage (ev_cont (idx a))

private theorem closed_embed : IsClosedMap embed := by
  intro S hs
  apply isClosed_of_closure_subset
  intro w hw
  have hex : ∃ a : Ω, w.val (idx a) = apex := by
    by_contra! h
    have hi : Injective idx := fun _ _ he ↦ Option.some.inj (Option.some.inj he)
    exact not_countable_univ ((w.property.preimage hi).mono (fun a _ ↦ h a))
  obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min {a | w.val (idx a) = apex} hex
  have active (a) (ha : a < b) : w.val (idx a) ≠ apex := fun he ↦ hmin a he ha
  have stop : w.val (idx b) ≠ one := fun h ↦ ne (h.symm.trans hb)
  have he : embed (first w, b) = w := by
    apply Subtype.ext
    funext i
    rcases i with _ | (_ | a)
    · rfl
    · rfl
    change (embed (first w, b)).val (idx a) = w.val (idx a)
    rw [test]
    split_ifs with ha
    · by_contra h
      obtain ⟨_, ⟨h1, h2⟩, z, _, rfl⟩ := mem_closure_iff.mp hw _
        ((open_test a apex).inter (open_test a one)) ⟨active a ha, Ne.symm h⟩
      exact ((before z a).mp h1).not_ge ((after z a).mp h2)
    by_contra h
    obtain ⟨_, ⟨h1, h2⟩, z, _, rfl⟩ := mem_closure_iff.mp hw _
      ((open_test a apex).inter (open_test b one)) ⟨Ne.symm h, stop⟩
    exact ha (((before z a).mp h1).trans_le ((after z b).mp h2))
  refine ⟨(first w, b), hs.closure_subset (mem_closure_iff.mpr ?_), he⟩
  intro U hu hmem
  obtain ⟨V, W, hv, hw', hvw, hbw, hsub⟩ := isOpen_prod_iff.mp hu _ _ hmem
  have haux : ∃ T : Set SigmaFan, IsOpen T ∧ w ∈ T ∧ ∀ z, embed z ∈ T → z.2 ≤ b → z.2 ∈ W := by
    by_cases h : ∃ a, a < b
    · obtain ⟨a, ha, h⟩ := exists_Ioc_subset_of_mem_nhds (hw'.mem_nhds hbw) h
      exact ⟨_, open_test a apex, active a ha, fun z hz hzb ↦ h ⟨(before z a).mp hz, hzb⟩⟩
    exact ⟨univ, isOpen_univ, trivial, fun z _ hzb ↦ (hzb.eq_or_lt.elim
      (fun he ↦ he.symm ▸ hbw) (fun hl ↦ (h ⟨_, hl⟩).elim))⟩
  obtain ⟨T, ht, htw, hT⟩ := haux
  obtain ⟨_, ⟨⟨htz, hvz⟩, hbz⟩, z, hz, rfl⟩ := mem_closure_iff.mp hw _
    ((ht.inter (hv.preimage cont_first)).inter (open_test b one)) ⟨⟨htw, hvw⟩, stop⟩
  exact ⟨z, hsub ⟨hvz, hT z htz ((after z b).mp hbz)⟩, hz⟩

/-- In the constructible universe a Σ-product of Lašnev spaces is nonnormal.
Every factor can be taken to be the same fan. -/
public theorem proved1721 (hL : Satisfies (univ : Set ZFSet.{0}) axL.{0}) :
    GruenhageKodamaZfcNonNormalSigmaProductLasnevSpaces := by
  refine ⟨K, fun _ ↦ F, fun _ ↦ inferInstance, fun _ ↦ apex, fun _ ↦ lasnev, ?_⟩
  intro h
  have he := IsClosedEmbedding.of_continuous_injective_isClosedMap cont_embed inj_embed closed_embed
  exact nonnormal hL he.normalSpace

end TopologyByExample.OpenProblems.Resolved.TbeOp2988
