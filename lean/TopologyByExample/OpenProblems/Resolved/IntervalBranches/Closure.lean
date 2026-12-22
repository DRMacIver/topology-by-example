/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Rows

/-!
# Countable selections for the interval-valued branch space

Code branches, rational observations and the pools of rows by reals. Close a countable
set of codes under the rational observations at its nodes and their ancestors, under
the nodes owning its rows, under first differences of its branches, and under
representatives for all finite combinations of observations. The selected branches and
the coded nodes then satisfy the hypotheses of the splitting argument, and the
remaining branches of each family accumulate at the selected ones along the coded nodes.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.IntervalSplitting

open BinarySplitting (Code numbers SplitsImage Rows)

/-- The branch bound for any such construction. -/
theorem card_branch : #Branch = 2 ^ ℵ₁ := by
  let e : Branch ≃ (OmegaOne → unitInterval) :=
    ⟨Branch.val, Branch.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have h : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hI : #unitInterval = 2 ^ ℵ₀ := by
    rw [mk_unitInterval, two_power_aleph0]
  rw [Cardinal.mk_congr e, Cardinal.mk_arrow, h, hI, lift_id, lift_id, ← power_mul,
    Cardinal.aleph0_mul_eq (aleph0_le_aleph 1)]

/-- Real codes for the branches, the observations and the pools of rows. -/
theorem exists_codes (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) :
    Nonempty (Branch ↪ Code) ∧ Nonempty Label ∧
      Nonempty ((Node × ℕ × OmegaOne) ↪ Code) := by
  have hb : #Branch = 𝔠 := card_branch.trans hc
  have ho : #OmegaOne ≤ 𝔠 := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) ≤ 𝔠
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  have hn : #Node ≤ 𝔠 := by
    have hs : Surjective (fun p : Branch × OmegaOne ↦ path p.1 p.2) := by
      rintro ⟨i, s⟩
      refine ⟨(⟨fun j ↦ if h : j < i then s ⟨j, h⟩ else 0⟩, i), ?_⟩
      exact congrArg (Sigma.mk i) (funext fun j ↦ dite_eq_left (mem_Iio.mp j.property))
    apply (mk_le_of_surjective hs).trans
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum hb.le ho
  have hq : #ℚ ≤ 𝔠 := (Cardinal.mk_le_aleph0).trans aleph0_le_continuum
  have hN : #ℕ ≤ 𝔠 := (Cardinal.mk_le_aleph0).trans aleph0_le_continuum
  have hcode : #Code = 𝔠 := by rw [mk_set_nat]
  refine ⟨(le_def _ _).mp ?_, (le_def _ _).mp ?_, (le_def _ _).mp ?_⟩
  · rw [hb, hcode]
  · rw [hcode, mk_prod, mk_prod]
    simp only [lift_id]
    exact mul_le_of_le aleph0_le_continuum hn (mul_le_of_le aleph0_le_continuum hq hq)
  · rw [hcode, mk_prod, mk_prod]
    simp only [lift_id]
    exact mul_le_of_le aleph0_le_continuum hn (mul_le_of_le aleph0_le_continuum hN ho)

/-- Coded observations realised in a family. -/
def observed (e : Label) (A : Set Branch) : Set Code :=
  {c | ∃ q : Obs, e q = c ∧ ∃ y ∈ A, Realises y q}

/-- Nodes with some coded observation. -/
def nodes (e : Label) (L : Set Code) : Set Node :=
  {t | ∃ a b : ℚ, e (t, a, b) ∈ L}

theorem nodes_countable (e : Label) {L : Set Code} (h : L.Countable) :
    (nodes e L).Countable := by
  apply ((h.preimage e.injective).image fun q : Obs ↦ q.1).mono
  rintro t ⟨a, b, hab⟩
  exact ⟨(t, a, b), hab, rfl⟩

/-- Selected branches from a family. -/
def selected (bc : Branch ↪ Code) (A : Set Branch) (L : Set Code) : Set Branch :=
  {x ∈ A | bc x ∈ L}

private theorem first_difference (x y : Branch) (h : x ≠ y) :
    ∃ i, path x i = path y i ∧ x.val i ≠ y.val i := by
  let J := {i | x.val i ≠ y.val i}
  have hj : J.Nonempty := by
    by_contra hn
    have he : x.val = y.val := funext fun i ↦ by_contra fun hi ↦ hn ⟨i, hi⟩
    cases x
    cases y
    exact h (congrArg Branch.mk he)
  let i := wellFounded_lt.min J hj
  refine ⟨i, congrArg (Sigma.mk i) (funext fun k ↦ ?_), wellFounded_lt.min_mem J hj⟩
  exact by_contra fun hk ↦ wellFounded_lt.not_lt_min J (show k.val ∈ J from hk) k.property

variable (e : Label) (bc : Branch ↪ Code) (pool : (Node × ℕ × OmegaOne) ↪ Code)

/-- A finite request retains representatives realising the same coded observations
and avoiding the same finite set of branches. -/
private def Represents (F W : Set Code) (Y : Set Branch) : Prop :=
  ∀ x ∈ Y, ∃ y ∈ Y, bc y ∈ W ∧ (bc y ∈ F ↔ bc x ∈ F) ∧
    ∀ q : Obs, e q ∈ F → (Realises y q ↔ Realises x q)

private theorem representatives (F : Finset Code) (Y : Set Branch) :
    ∃ W : Set Code, W.Countable ∧ Represents e bc F W Y := by
  classical
  let T := e ⁻¹' (↑F : Set Code)
  have ht : T.Finite := F.finite_toSet.preimage_embedding e
  let _ : Fintype T := ht.fintype
  let view (x : Branch) : Prop × (T → Prop) :=
    (bc x ∈ F, fun q ↦ Realises x q.val)
  let g (x : Y) := view x.val
  let pick (p : range g) := (rangeFactorization_surjective p).choose
  refine ⟨range fun p ↦ bc (pick p).val, countable_range _, fun x hx ↦ ?_⟩
  let p := rangeFactorization g ⟨x, hx⟩
  have hp : view (pick p).val = view x :=
    congrArg Subtype.val (rangeFactorization_surjective p).choose_spec
  refine ⟨(pick p).val, (pick p).property, mem_range_self p,
    iff_of_eq (congrArg Prod.fst hp), fun q hq ↦ ?_⟩
  exact iff_of_eq (congrFun (congrArg Prod.snd hp) (⟨q, hq⟩ : T))

private theorem structural (F : Finset Code) :
    ∃ U : Set Code, U.Countable ∧
    (∀ t m j, pool (t, m, j) ∈ F → ∀ a b : ℚ, e (t, a, b) ∈ U) ∧
    (∀ t ∈ nodes e F, ∀ a b : ℚ, e (t, a, b) ∈ U) ∧
    (∀ t ∈ nodes e F, ∀ k : Iio t.1, ∀ a b : ℚ, e (ancestor t k, a, b) ∈ U) ∧
    (∀ x, bc x ∈ F → ∀ y, bc y ∈ F → x ≠ y →
      ∃ i, path x i ∈ nodes e U ∧ path x i = path y i ∧ x.val i ≠ y.val i) := by
  classical
  let X := bc ⁻¹' (↑F : Set Code)
  let T := nodes e F
  let I := pool ⁻¹' (↑F : Set Code)
  have : Countable X := (F.finite_toSet.preimage_embedding bc).countable.to_subtype
  have : Countable T := (nodes_countable e F.finite_toSet.countable).to_subtype
  have : Countable I := (F.finite_toSet.preimage_embedding pool).countable.to_subtype
  have : ∀ t : T, Countable (Iio t.val.1) := fun _ ↦ (OmegaOne.countable_Iio _).to_subtype
  let diff (x y : X) :=
    if h : x.val ≠ y.val then (first_difference x.val y.val h).choose else ⊥
  let U₁ := range fun p : I × ℚ × ℚ ↦ e (p.1.val.1, p.2.1, p.2.2)
  let U₂ := range fun p : T × ℚ × ℚ ↦ e (p.1.val, p.2.1, p.2.2)
  let U₃ := ⋃ t : T, range fun p : Iio t.val.1 × ℚ × ℚ ↦ e (ancestor t.val p.1, p.2.1, p.2.2)
  let U₄ := range fun p : X × X ↦ e (path p.1.val (diff p.1 p.2), 0, 0)
  refine ⟨U₁ ∪ U₂ ∪ U₃ ∪ U₄, ?_, ?_, ?_, ?_, ?_⟩
  · exact (((countable_range _).union (countable_range _)).union
      (countable_iUnion fun _ ↦ countable_range _)).union (countable_range _)
  · intro t m j h a b
    exact Or.inl (Or.inl (Or.inl ⟨(⟨(t, m, j), h⟩, a, b), rfl⟩))
  · intro t ht a b
    exact Or.inl (Or.inl (Or.inr ⟨(⟨t, ht⟩, a, b), rfl⟩))
  · intro t ht k a b
    exact Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨t, ht⟩, ⟨(k, a, b), rfl⟩⟩))
  · intro x hx y hy hne
    let z : X := ⟨x, hx⟩
    let w : X := ⟨y, hy⟩
    refine ⟨diff z w, ⟨0, 0, Or.inr ⟨(z, w), rfl⟩⟩, ?_⟩
    have he : diff z w = (first_difference x y hne).choose := dite_eq_left hne
    rw [he]
    exact (first_difference x y hne).choose_spec

private structure ClosedCodes (L : Set Code) : Prop where
  small : L.Countable
  inv : ∀ t m j, pool (t, m, j) ∈ L → t ∈ nodes e L
  all : ∀ t ∈ nodes e L, ∀ a b : ℚ, e (t, a, b) ∈ L
  down : ∀ t ∈ nodes e L, ∀ k : Iio t.1, ancestor t k ∈ nodes e L
  diff : ∀ x, bc x ∈ L → ∀ y, bc y ∈ L → x ≠ y →
    ∃ i, path x i ∈ nodes e L ∧ path x i = path y i ∧ x.val i ≠ y.val i

private theorem nodes_mono {U L : Set Code} (hu : U ⊆ L) : nodes e U ⊆ nodes e L := by
  rintro t ⟨a, b, h⟩
  exact ⟨a, b, hu h⟩

private def Repeats (L : Set Code) (A : Set Branch) : Prop :=
  ∀ F : Finset Code, (↑F : Set Code) ⊆ L → Represents e bc F L A

private theorem closed_codes (S : Rows) (hs : S.Splitting) (A B : Set Branch) :
    ∃ L : Set Code, ClosedCodes e bc pool L ∧ Repeats e bc L A ∧ Repeats e bc L B ∧
      ∀ R : Set (Code × ℕ), R.Countable → ∀ i ∉ L, i ∉ S.bad R →
        SplitsImage (S.row i) R (observed e A ∩ L) ∧
        SplitsImage (S.row i) R (observed e B ∩ L) := by
  classical
  choose U hu hinv hall hdown hdiff using structural e bc pool
  choose V hv hA using fun F ↦ representatives e bc F A
  choose W hw hB using fun F ↦ representatives e bc F B
  obtain ⟨L, hl, hclosed, hsplit⟩ := hs (observed e A) (observed e B)
    (fun F ↦ U F ∪ V F ∪ W F) (fun F ↦ ((hu F).union (hv F)).union (hw F))
  have hU (F : Finset Code) (hF : (↑F : Set Code) ⊆ L) : U F ⊆ L :=
    fun _ h ↦ hclosed F hF (Or.inl (Or.inl h))
  refine ⟨L, ⟨hl, ?_, ?_, ?_, ?_⟩, ?_, ?_, hsplit⟩
  · intro t m j h
    exact ⟨0, 0, hU {pool (t, m, j)} (by simpa) (hinv _ t m j (by simp) 0 0)⟩
  · rintro t ⟨a, b, hab⟩ a' b'
    exact hU {e (t, a, b)} (by simpa) (hall _ t ⟨a, b, by simp⟩ a' b')
  · rintro t ⟨a, b, hab⟩ k
    exact ⟨0, 0, hU {e (t, a, b)} (by simpa) (hdown _ t ⟨a, b, by simp⟩ k 0 0)⟩
  · intro x hx y hy hne
    obtain ⟨i, hi, hip⟩ := hdiff {bc x, bc y} x (by simp) y (by simp) hne
    exact ⟨i, nodes_mono e (hU _ (by simp [Set.insert_subset_iff, hx, hy])) hi, hip⟩
  · intro F hF x hx
    obtain ⟨y, hy, hyV, h⟩ := hA F x hx
    exact ⟨y, hy, hclosed F hF (Or.inl (Or.inr hyV)), h⟩
  · intro F hF x hx
    obtain ⟨y, hy, hyW, h⟩ := hB F x hx
    exact ⟨y, hy, hclosed F hF (Or.inr hyW), h⟩

variable {e bc pool}

private theorem recurrent (D : Colouring) {L : Set Code} {A : Set Branch}
    (hc : ClosedCodes e bc pool L) (hr : Repeats e bc L A) (x : Branch) (hx : x ∈ A)
    (hn : x ∉ selected bc A L) : D.chart.Accumulates (selected bc A L) (nodes e L) x := by
  classical
  intro F δ hF hδ hfin
  have hrat (i : OmegaOne) : ∃ ab : ℚ × ℚ, (x.val i : ℝ) - δ / 2 < ab.1 ∧
      (ab.1 : ℝ) < x.val i ∧ (x.val i : ℝ) < ab.2 ∧ (ab.2 : ℝ) < x.val i + δ / 2 := by
    obtain ⟨a, ha₁, ha₂⟩ := exists_rat_btwn (show (x.val i : ℝ) - δ / 2 < x.val i by linarith)
    obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (show (x.val i : ℝ) < x.val i + δ / 2 by linarith)
    exact ⟨(a, b), ha₁, ha₂, hb₁, hb₂⟩
  choose ab hab using hrat
  let codes := F.image fun i ↦ e (path x i, (ab i).1, (ab i).2)
  let Q := codes ∪ hfin.toFinset.image bc
  have hQ : (↑Q : Set Code) ⊆ L := by
    intro c hc'
    rcases Finset.mem_union.mp hc' with h | h
    · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp h
      exact hc.all _ (hF i hi) _ _
    · obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp h
      exact (hfin.mem_toFinset.mp hy).1.2
  obtain ⟨y, hy, hyl, hyQ, hv⟩ := hr Q hQ x hx
  have hyT : y ∈ D.chart.trace (selected bc A L) x F δ := by
    refine ⟨⟨hy, hyl⟩, fun i hi ↦ ?_⟩
    have hreal : Realises y (path x i, (ab i).1, (ab i).2) := by
      refine (hv _ (Finset.mem_union_left _ (Finset.mem_image_of_mem _ hi))).mpr
        ⟨rfl, (hab i).2.1, (hab i).2.2.1⟩
    obtain ⟨hp, h₁, h₂⟩ := hreal
    have hp' : path y i = path x i := hp
    have h₁' : ((ab i).1 : ℝ) < y.val i := h₁
    have h₂' : (y.val i : ℝ) < (ab i).2 := h₂
    change dist (D.read y (path x i)) (x.val i) < δ
    rw [← hp', D.along, Subtype.dist_eq, Real.dist_eq, abs_lt]
    obtain ⟨k₁, _, _, k₄⟩ := hab i
    constructor <;> linarith
  have hxQ : bc x ∉ Q := fun h ↦ hn ⟨hx, hQ h⟩
  exact hxQ (hyQ.mp (Finset.mem_union_right _
    (Finset.mem_image_of_mem bc (hfin.mem_toFinset.mpr hyT))))

private theorem splitter (S : Rows) (D : Colouring) (r : Node → ℕ → OmegaOne)
    (hlab : ∀ t n, D.lab t n = labOf (fun m ↦ S.row (pool (t, m, r t m))) n)
    (hfresh : ∀ t m (σ : Fin m → Bool), pool (t, m, r t m) ∉
      S.bad (derived (D.relation e t) (fun k ↦ S.row (pool (t, k, r t k))) m σ))
    {L : Set Code} {A : Set Branch} (hc : ClosedCodes e bc pool L) (hr : Repeats e bc L A)
    (hsplit : ∀ R : Set (Code × ℕ), R.Countable → ∀ i ∉ L, i ∉ S.bad R →
      SplitsImage (S.row i) R (observed e A ∩ L)) :
    D.Splitter e (selected bc A L) (nodes e L) (observed e A ∩ L) where
  down x i j hi hj := hc.down (path x i) hi ⟨j, hj⟩
  meet y hy y' hy' hne := hc.diff y hy.2 y' hy'.2 hne
  coded s hs a b y hy hreal := ⟨⟨(s, a, b), rfl, y, hy.1, hreal⟩, hc.all s hs a b⟩
  witness q hq := by
    obtain ⟨⟨q', hq', y', hy', hr'⟩, hL⟩ := hq
    obtain rfl := e.injective hq'
    obtain ⟨y, hy, hyL, _, hv⟩ := hr {e q'} (by simpa using hL) y' hy'
    exact ⟨y, ⟨hy, hyL⟩, (hv q' (Finset.mem_singleton_self _)).mpr hr'⟩
  plateaus t ht hN e' ε hε := by
    have hl : D.lab t = labOf (fun m ↦ S.row (pool (t, m, r t m))) := funext (hlab t)
    simp only [hl]
    apply plateaus_of_rows _ hN e' hε
    intro m σ
    exact hsplit _ (countable_derived (D.countable_relation e t) _ m σ) _
      (fun h ↦ ht (hc.inv t m _ h)) (hfresh t m σ)

/-- Splitting images of countable relations on two sets of reals gives the
interval-valued branch space with simultaneous countable reflection. -/
theorem reflection_of_rows (S : Rows) (hs : S.Splitting)
    (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : ∃ D : Colouring, D.chart.Reflection := by
  obtain ⟨⟨bc⟩, ⟨e⟩, ⟨pool⟩⟩ := exists_codes hc
  obtain ⟨D, r, hlab, hfresh⟩ := assign S e pool
  refine ⟨D, fun A B ↦ ?_⟩
  obtain ⟨L, hl, hA, hB, hsplit⟩ := closed_codes e bc pool S hs A B
  have cap (Y : Set Branch) (hY : Repeats e bc L Y)
      (hsY : ∀ R : Set (Code × ℕ), R.Countable → ∀ i ∉ L, i ∉ S.bad R →
        SplitsImage (S.row i) R (observed e Y ∩ L)) :
      D.chart.Captures Y (selected bc Y L) (nodes e L) :=
    ⟨(hl.small.preimage bc.injective).mono (fun _ h ↦ h.2), fun _ h ↦ h.1,
      Colouring.splits (splitter S D r hlab hfresh hl hY hsY), recurrent D hl hY⟩
  refine ⟨selected bc A L, selected bc B L, nodes e L, nodes_countable e hl.small,
    fun x i j hi hj ↦ hl.down (path x i) hi ⟨j, hj⟩,
    cap A hA (fun R hR i hi h ↦ (hsplit R hR i hi h).1),
    cap B hB (fun R hR i hi h ↦ (hsplit R hR i hi h).2), ?_⟩
  rintro x ⟨_, hx⟩ y ⟨_, hy⟩ heq
  by_contra hn
  obtain ⟨i, hi, he, hne⟩ := hl.diff x hx y hy hn
  apply hne
  have h := heq (path x i) hi
  change D.read x (path x i) = D.read y (path x i) at h
  rw [D.along, he, D.along] at h
  exact h

end TopologyByExample.IntervalSplitting
