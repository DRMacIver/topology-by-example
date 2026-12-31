/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.CellularCoarseCH
import TopologyByExample.OpenProblems.Resolved.RemainderStars

/-!
# Compact metric spaces as cellular Higson coronas

Start with an inseparated cellular finitary coarse structure. Take a map from the natural
numbers to a compact metric space which repeats a countable dense sequence infinitely often.
Keep the entourages on which the lengths of the edges tend to zero. The new coarse structure
is cellular, since a uniform bound on the sizes of the equivalence classes bounds the number
of steps needed to generate an equivalence relation.

The limit map on free ultrafilters gives the corona. In fact, any two sequences tending to
the same point still admit infinitely many edges of one entourage between their ranges. This
prevents slowly oscillating functions from separating two such limits.

The result under CH is due to T. Banakh and I. Protasov, *Constructing a coarse space with a given
Higson or binary corona*, Corollaries 9.6 and 9.9. The inseparated structure under CH is
Deklan Webster's, from `CellularCoarseCH`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CellularHigson

open QagtPartQ3 RemainderStars

private abbrev Edge := Set (ℕ × ℕ)

private def diagonal : Edge := {p | p.1 = p.2}

private def flip (E : Edge) : Edge := {p | (p.2, p.1) ∈ E}

private def comp (E F : Edge) : Edge := {p | ∃ z, (p.1, z) ∈ E ∧ (z, p.2) ∈ F}

variable {𝒞 𝒟 : Set Edge}

/-- Every coarse substructure of a cellular finitary one is cellular. -/
private theorem cellular (hf : IsFinitaryCoarseNat 𝒞) (hc : IsCellularCoarseNat 𝒞)
    (hd : IsCoarseStructureOn ℕ 𝒟) (hs : 𝒟 ⊆ 𝒞) : IsCellularCoarseNat 𝒟 := by
  intro E he
  let R := diagonal ∪ (E ∪ flip E)
  have hr : R ∈ 𝒟 :=
    hd.2.2.1 _ hd.1 _ (hd.2.2.1 _ he _ (hd.2.2.2.1 _ he))
  obtain ⟨F, hF, hrf, hcell⟩ := hc _ (hs hr)
  obtain ⟨k, hk⟩ := hf.2 _ hF
  let P (n : ℕ) := (fun A ↦ comp A R)^[n] diagonal
  have step (n : ℕ) : P (n + 1) = comp (P n) R :=
    Function.iterate_succ_apply' _ _ _
  have hp (n : ℕ) : P n ∈ 𝒟 ∧ P n ⊆ F := by
    induction n with
    | zero =>
      refine ⟨hd.1, ?_⟩
      rintro ⟨x, y⟩ (h : x = y)
      exact hrf (Or.inl h)
    | succ n ih =>
      rw [step]
      refine ⟨hd.2.2.2.2.1 _ ih.1 _ hr, ?_⟩
      rintro ⟨x, y⟩ ⟨z, hx, hy⟩
      exact hcell.2.2 _ _ _ (ih.2 hx) (hrf hy)
  let B (x n : ℕ) := {y | (x, y) ∈ P n}
  have hb (x n : ℕ) : (B x n).Finite := (hk x).1.subset fun _ h ↦ (hp n).2 h
  have more (x n : ℕ) : B x n ⊆ B x (n + 1) := by
    intro y hy
    change (x, y) ∈ P (n + 1)
    rw [step]
    exact ⟨y, hy, Or.inl rfl⟩
  have hx (x n : ℕ) : x ∈ B x n := by
    induction n with
    | zero => exact rfl
    | succ n ih => exact more x n ih
  let G : Edge := {p | ∀ A : Set ℕ, (∀ i j, (i, j) ∈ E → (i ∈ A ↔ j ∈ A)) →
    (p.1 ∈ A ↔ p.2 ∈ A)}
  have reach (x n : ℕ) : {y | (x, y) ∈ G} ⊆ B x n ∨ n < (B x n).ncard := by
    induction n with
    | zero => exact Or.inr ((ncard_pos (hb x 0)).mpr ⟨_, hx x 0⟩)
    | succ n ih =>
      by_cases h : B x (n + 1) ⊆ B x n
      · have next (i j : ℕ) (hi : i ∈ B x n) (hr' : (i, j) ∈ R) : j ∈ B x n := by
          apply h
          change (x, j) ∈ P (n + 1)
          rw [step]
          exact ⟨i, hi, hr'⟩
        refine Or.inl fun y hy ↦ more x n ((hy (B x n) ?_).mp (hx x n))
        exact fun i j hij ↦ ⟨fun h' ↦ next i j h' (Or.inr (Or.inl hij)),
          fun h' ↦ next j i h' (Or.inr (Or.inr hij))⟩
      rcases ih with ih | ih
      · exact Or.inl (ih.trans (more x n))
      exact Or.inr (lt_of_le_of_lt ih
        (ncard_lt_ncard ⟨more x n, h⟩ (hb x (n + 1))))
  have hg : G ⊆ P k := by
    rintro ⟨x, y⟩ hy
    have hle : (B x k).ncard ≤ k :=
      (ncard_le_ncard (show B x k ⊆ {y | (x, y) ∈ F} from fun _ h ↦ (hp k).2 h)
        (hk x).1).trans (hk x).2.1
    exact ((reach x k).resolve_right hle.not_gt) hy
  exact ⟨G, hd.2.1 _ (hp k).1 _ hg, fun _ h _ ha ↦ ha _ _ h, fun _ _ _ ↦ Iff.rfl,
    fun _ _ h A ha ↦ (h A ha).symm, fun _ _ _ h k A ha ↦ (h A ha).trans (k A ha)⟩

variable {K : Type} [MetricSpace K] {f : ℕ → K}

private def Short (f : ℕ → K) (E : Edge) : Prop :=
  ∀ ε : ℝ, 0 < ε → {p ∈ E | ε ≤ dist (f p.1) (f p.2)}.Finite

private theorem fin_rows {E : Edge} (he : IsFinitaryEntourage E) {A : Set ℕ} (ha : A.Finite) :
    {p ∈ E | p.1 ∈ A}.Finite := by
  obtain ⟨_, h⟩ := he
  refine (ha.biUnion fun a _ ↦ ((h a).1.image (Prod.mk a))).subset ?_
  rintro ⟨x, y⟩ ⟨hxy, hx⟩
  exact mem_iUnion₂.mpr ⟨x, hx, y, hxy, rfl⟩

private theorem fin_cols {E : Edge} (he : IsFinitaryEntourage E) {A : Set ℕ} (ha : A.Finite) :
    {p ∈ E | p.2 ∈ A}.Finite := by
  obtain ⟨_, h⟩ := he
  refine (ha.biUnion fun a _ ↦ ((h a).2.2.1.image (fun b ↦ (b, a)))).subset ?_
  rintro ⟨x, y⟩ ⟨hxy, hy⟩
  exact mem_iUnion₂.mpr ⟨y, hy, x, hxy, rfl⟩

private def restrict (𝒞 : Set Edge) (f : ℕ → K) : Set Edge := {E ∈ 𝒞 | Short f E}

private theorem finitary (hf : IsFinitaryCoarseNat 𝒞) (f : ℕ → K) :
    IsFinitaryCoarseNat (restrict 𝒞 f) := by
  obtain ⟨⟨hd, hs, hu, hi, hc, hp⟩, h⟩ := hf
  refine ⟨⟨⟨hd, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩, fun E he ↦ h E he.1⟩
  · intro ε hε
    refine finite_empty.subset ?_
    rintro ⟨x, y⟩ ⟨(hxy : x = y), hy⟩
    exact (hε.not_ge (by simpa only [hxy, dist_self] using hy)).elim
  · exact fun E he F hF ↦ ⟨hs _ he.1 _ hF, fun ε hε ↦
      (he.2 ε hε).subset fun _ h' ↦ ⟨hF h'.1, h'.2⟩⟩
  · intro E he F hF
    refine ⟨hu _ he.1 _ hF.1, fun ε hε ↦ ((he.2 ε hε).union (hF.2 ε hε)).subset ?_⟩
    rintro p ⟨hp | hp, hdist⟩
    · exact Or.inl ⟨hp, hdist⟩
    exact Or.inr ⟨hp, hdist⟩
  · intro E he
    refine ⟨hi _ he.1, fun ε hε ↦ ((he.2 ε hε).image Prod.swap).subset ?_⟩
    rintro ⟨x, y⟩ ⟨hxy, hy⟩
    exact ⟨(y, x), ⟨hxy, by rwa [dist_comm]⟩, rfl⟩
  · intro E he F hF
    have hc' : comp E F ∈ 𝒞 := hc _ he.1 _ hF.1
    refine ⟨hc', fun ε hε ↦ ?_⟩
    have hr := fin_rows (h _ hc') ((he.2 _ (half_pos hε)).image Prod.fst)
    have hs := fin_cols (h _ hc') ((hF.2 _ (half_pos hε)).image Prod.snd)
    refine (hr.union hs).subset ?_
    rintro ⟨x, y⟩ ⟨⟨z, hx, hy⟩, hxy⟩
    change ε ≤ dist (f x) (f y) at hxy
    have hor : ε / 2 ≤ dist (f x) (f z) ∨ ε / 2 ≤ dist (f z) (f y) := by
      by_contra! hn
      linarith [dist_triangle (f x) (f z) (f y)]
    rcases hor with h' | h'
    · exact Or.inl ⟨⟨z, hx, hy⟩, (x, z), ⟨hx, h'⟩, rfl⟩
    exact Or.inr ⟨⟨z, hx, hy⟩, (z, y), ⟨hy, h'⟩, rfl⟩
  exact fun x y ↦ ⟨hp x y, fun _ _ ↦ (finite_singleton (x, y)).subset (sep_subset _ _)⟩

private def Near (f : ℕ → K) (a : K) (A : Set ℕ) : Prop :=
  ∀ ε : ℝ, 0 < ε → {n ∈ A | ε ≤ dist (f n) a}.Finite

private theorem thin {p : BetaNatRemainder} {a : K} (hp : Tendsto f (p.val : Filter ℕ) (𝓝 a))
    {A : Set ℕ} (ha : A ∈ p.val) : ∃ B ⊆ A, B.Infinite ∧ Near f a B := by
  have pick (n : ℕ) : ∃ m > n, m ∈ A ∧ dist (f m) a < 1 / ((n : ℝ) + 1) := by
    have he := hp (Metric.ball_mem_nhds a
      (show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity))
    obtain ⟨m, ⟨hm, hm'⟩, hmn⟩ :=
      (infinite_of_mem (u := p) (inter_mem ha he)).exists_notMem_finite (finite_Iic n)
    exact ⟨m, lt_of_not_ge hmn, hm, hm'⟩
  choose m hm ha' hd using pick
  refine ⟨range m, range_subset_iff.mpr ha', ?_, fun ε hε ↦ ?_⟩
  · intro h
    obtain ⟨b, hb⟩ := h.bddAbove
    exact (hm b).not_ge (hb (mem_range_self _))
  obtain ⟨N, hn⟩ := eventually_atTop.mp
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε)
  refine ((finite_lt_nat N).image m).subset ?_
  rintro _ ⟨⟨n, rfl⟩, h⟩
  exact ⟨n, lt_of_not_ge fun hn' ↦ h.not_gt ((hd n).trans (hn n hn')), rfl⟩

private theorem connects (hf : IsFinitaryCoarseNat 𝒞) (hi : IsInseparatedCoarseNat 𝒞)
    {a : K} {A B : Set ℕ} (ha : A.Infinite) (hb : B.Infinite)
    (ha' : Near f a A) (hb' : Near f a B) :
    ∃ E ∈ restrict 𝒞 f, ¬ IsESeparatedNat E A B := by
  obtain ⟨E, he, hn⟩ := hi A B ha hb
  let D := E ∩ (A ×ˢ B)
  refine ⟨D, ⟨hf.1.2.1 _ he _ inter_subset_left, ?_⟩, ?_⟩
  · intro ε hε
    have hr := fin_rows (hf.2 _ he) (ha' _ (half_pos hε))
    have hc := fin_cols (hf.2 _ he) (hb' _ (half_pos hε))
    refine (hr.union hc).subset ?_
    rintro ⟨x, y⟩ ⟨⟨hxy, hx, hy⟩, hd⟩
    change ε ≤ dist (f x) (f y) at hd
    by_cases hx' : ε / 2 ≤ dist (f x) a
    · exact Or.inl ⟨hxy, hx, hx'⟩
    refine Or.inr ⟨hxy, hy, ?_⟩
    change ε / 2 ≤ dist (f y) a
    linarith [dist_triangle_right (f x) (f y) a]
  intro h
  apply hn
  refine ⟨h.1.subset ?_, h.2.subset ?_⟩
  · rintro x ⟨hx, y, hy, hxy⟩
    exact ⟨hx, y, hy, hxy, hx, hy⟩
  rintro y ⟨hy, x, hx, hxy⟩
  exact ⟨hy, x, hx, hxy, hx, hy⟩

private theorem same_limit (hf : IsFinitaryCoarseNat 𝒞) (hi : IsInseparatedCoarseNat 𝒞)
    {a : K} {p q : BetaNatRemainder} (hp : Tendsto f (p.val : Filter ℕ) (𝓝 a))
    (hq : Tendsto f (q.val : Filter ℕ) (𝓝 a)) {g : ℕ → ℝ}
    (hg : IsSlowlyOscillatingNat (restrict 𝒞 f) g) {r s : ℝ}
    (hr : Tendsto g (p.val : Filter ℕ) (𝓝 r)) (hs : Tendsto g (q.val : Filter ℕ) (𝓝 s)) :
    ¬ r < s := by
  intro h
  obtain ⟨u, hru, hus⟩ := exists_between h
  obtain ⟨v, huv, hvs⟩ := exists_between hus
  obtain ⟨A, hA, ha, ha'⟩ := thin hp (hr (isOpen_Iio.mem_nhds hru))
  obtain ⟨B, hB, hb, hb'⟩ := thin hq (hs (isOpen_Ioi.mem_nhds hvs))
  obtain ⟨E, he, hn⟩ := connects hf hi ha hb ha' hb'
  have hd := (finitary hf f).1
  have hE : diagonal ∪ (E ∪ flip E) ∈ restrict 𝒞 f :=
    hd.2.2.1 _ hd.1 _ (hd.2.2.1 _ he _ (hd.2.2.2.1 _ he))
  obtain ⟨M, hm⟩ := hg.2 _ (sub_pos.mpr huv) _ hE
  have both (x y : ℕ) (hx : x ∈ A) (hy : y ∈ B) (hxy : (x, y) ∈ E) :
      x ∈ M ∧ y ∈ M := by
    have hx' : g x < u := hA hx
    have hy' : v < g y := hB hy
    have hg' : ¬ |g x - g y| < v - u := by
      intro h'
      linarith [(abs_lt.mp h').1]
    constructor
    · by_contra h'
      exact hg' (hm x h' x y (Or.inl rfl) (Or.inr (Or.inl hxy)))
    by_contra h'
    exact hg' (hm y h' x y (Or.inr (Or.inr hxy)) (Or.inl rfl))
  apply hn
  refine ⟨M.finite_toSet.subset ?_, M.finite_toSet.subset ?_⟩
  · rintro x ⟨hx, y, hy, hxy⟩
    exact (both x y hx hy hxy).1
  rintro y ⟨hy, x, hx, hxy⟩
  exact (both x y hx hy hxy).2

variable [CompactSpace K]

private theorem slow_dist (𝒞 : Set Edge) (f : ℕ → K) (a : K) :
    IsSlowlyOscillatingNat (restrict 𝒞 f) (fun n ↦ dist (f n) a) := by
  refine ⟨⟨Metric.diam (Set.univ : Set K), fun n ↦ ?_⟩, fun ε hε E he ↦ ?_⟩
  · rw [abs_of_nonneg dist_nonneg]
    exact Metric.dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ _) (mem_univ _)
  have hb := (he.2 _ (half_pos hε)).image Prod.fst
  refine ⟨hb.toFinset, fun x hx y z hy hz ↦ ?_⟩
  have near (w : ℕ) (hw : (x, w) ∈ E) : dist (f x) (f w) < ε / 2 := by
    by_contra! h
    exact hx (hb.mem_toFinset.mpr ⟨(x, w), ⟨hw, h⟩, rfl⟩)
  apply lt_of_le_of_lt (abs_dist_sub_le _ _ _)
  exact (dist_triangle_left _ _ _).trans_lt
    ((add_lt_add (near y hy) (near z hz)).trans_eq (add_halves ε))

private theorem quotient (K : Type) [MetricSpace K] [CompactSpace K] [Nonempty K] :
    ∃ (f : ℕ → K) (q : BetaNatRemainder → K), Continuous q ∧ Function.Surjective q ∧
      ∀ p : BetaNatRemainder, Tendsto f (p.val : Filter ℕ) (𝓝 (q p)) := by
  let f (n : ℕ) := denseSeq K (Nat.unpair n).1
  let q (p : BetaNatRemainder) := Ultrafilter.extend f p.val
  have hq : Continuous q := (continuous_ultrafilter_extend f).comp continuous_subtypeVal
  have ht (p : BetaNatRemainder) : Tendsto f (p.val : Filter ℕ) (𝓝 (q p)) := by
    rw [Tendsto, ← Ultrafilter.coe_map]
    exact ultrafilter_extend_eq_iff.mp rfl
  have hsub : range (denseSeq K) ⊆ range q := by
    rintro _ ⟨n, rfl⟩
    have hinj : Function.Injective (Nat.pair n) := fun _ _ h ↦ (Nat.pair_eq_pair.mp h).2
    obtain ⟨p, hp⟩ := star_nonempty (infinite_range_of_injective hinj)
    refine ⟨p, tendsto_nhds_unique (ht p) ?_⟩
    refine tendsto_const_nhds.congr' (mem_of_superset hp ?_)
    rintro _ ⟨m, rfl⟩
    change denseSeq K n = f (Nat.pair n m)
    simp only [f, Nat.unpair_pair]
  have hd : DenseRange q := (denseRange_denseSeq K).mono hsub
  exact ⟨f, q, hq,
    fun k ↦ (isCompact_range hq).isClosed.closure_subset (hd k), ht⟩

/-- An inseparated cellular finitary coarse structure suffices for every compact metric space. -/
public theorem of_inseparated (h : BanakhProtasovInseparatedCellularFinitaryCoarseZfc) :
    BanakhProtasovCompactMetrizableCellularHigsonCorona := by
  obtain ⟨𝒞, hf, hc, hi⟩ := h
  intro K t hn hk hm
  let _ := metrizableSpaceMetric K
  obtain ⟨f, q, hq, hs, ht⟩ := quotient K
  refine ⟨restrict 𝒞 f, q, finitary hf f, cellular hf hc (finitary hf f).1 (fun _ h ↦ h.1),
    hk, inferInstance, hq, hs, fun p r ↦ ⟨fun he g hg a b ha hb ↦ ?_, fun he ↦ ?_⟩⟩
  · have hp := ht p
    rw [he] at hp
    exact le_antisymm (not_lt.mp (same_limit hf hi (ht r) hp hg hb ha))
      (not_lt.mp (same_limit hf hi hp (ht r) hg ha hb))
  have eq := he _ (slow_dist 𝒞 f (q r)) _ _ ((ht p).dist tendsto_const_nhds)
    ((ht r).dist tendsto_const_nhds)
  exact dist_eq_zero.mp (eq.trans (dist_self _))

/-- The positive consistency direction of TBE-OP-1311. -/
public theorem of_ch (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    BanakhProtasovCompactMetrizableCellularHigsonCorona :=
  of_inseparated (CellularCoarseCH.op1684 ch)

end TopologyByExample.OpenProblems.Resolved.CellularHigson
