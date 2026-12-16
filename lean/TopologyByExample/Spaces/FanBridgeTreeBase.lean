/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanBridgeTree
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# A σ-locally finite base on the tree of fans

Use one shape per block in each layer. Cut the shapes off at distance r from the
attachment point, then expand them by adding the r-balls in all attached rows.
An added point has a unique predecessor, and cannot be a starting point in any
shape of that layer. This makes each layer locally finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.FanBridgeTree

private inductive Reach (r : ℝ) (U : Set FanBridgeTree) : FanBridgeTree → Prop
  | start {x} (h : x ∈ U) : Reach r U x
  | step {w s j t} (h : Reach r U (target w s j)) (ht : dist t.val q < r) :
      Reach r U (port w s j t)

private def expand (r : ℝ) (U : Set FanBridgeTree) := {x | Reach r U x}

private theorem expand_subset {U V : Set FanBridgeTree} {r t : ℝ} (h : U ⊆ V) (hr : r ≤ t)
    (hv : Thick t V) : expand r U ⊆ V := by
  intro x hx
  induction hx with
  | start ha => exact h ha
  | step _ ht ih => exact hv _ _ _ ih _ (ht.trans_le hr)

private theorem open_expand {U : Set FanBridgeTree} {r : ℝ} (hr : 0 < r)
    (hr' : r < dist p q) (hu : BlockOpen U) : IsOpen (expand r U) := by
  apply Good.isOpen
  refine ⟨⟨?_, ?_⟩, r, hr, fun _ _ _ h _ ht ↦ Reach.step h ht⟩
  · intro w s j
    apply isOpen_iff_forall_mem_open.mpr
    intro t ht
    change Reach r U (port w s j t) at ht
    cases ht with
    | start h =>
      exact ⟨port w s j ⁻¹' U, fun _ ha ↦ Reach.start ha, hu.1 w s j, h⟩
    | step h ht =>
      exact ⟨Subtype.val ⁻¹' ball q r, fun _ ha ↦ Reach.step h ha,
        isOpen_ball.preimage continuous_subtypeVal, ht⟩
  · intro w s hh
    change Reach r U (port w s none foot) at hh
    cases hh with
    | start h =>
      obtain ⟨e, he, ht⟩ := hu.2 w s h
      exact ⟨e, he, ht.mono fun _ hn t h ↦ Reach.start (hn t h)⟩
    | step _ ht => exact (hr'.asymm ht).elim

private def block (w : FanBridgeTree) (s : Test) (B : Option ℕ → Set Tip) :
    Set FanBridgeTree :=
  {x | ∃ j t, t ∈ B j ∧ x = port w s j t}

private theorem block_open {w : FanBridgeTree} {s : Test} {B : Option ℕ → Set Tip}
    (ho : ∀ j, IsOpen (B j))
    (ht : foot ∈ B none → ∃ e > 0, ∀ᶠ n in atTop, ball foot e ⊆ B (some n)) :
    BlockOpen (block w s B) := by
  constructor
  · intro u a j
    by_cases he : u = w ∧ a = s
    · obtain ⟨rfl, rfl⟩ := he
      have h : port u a j ⁻¹' block u a B = B j := by
        ext t
        constructor
        · rintro ⟨j', t', ht, he⟩
          cases he
          exact ht
        · exact fun ht ↦ ⟨j, t, ht, rfl⟩
      rw [h]
      exact ho j
    · have h : port u a j ⁻¹' block w s B = ∅ := by
        apply eq_empty_of_forall_notMem
        rintro t ⟨_, _, _, heq⟩
        cases heq
        exact he ⟨rfl, rfl⟩
      rw [h]
      exact isOpen_empty
  · rintro u a ⟨j, t, hm, h⟩
    cases h
    obtain ⟨e, he, hn⟩ := ht hm
    exact ⟨e, he, hn.mono fun n hn z hz ↦ ⟨some n, z, hn hz, rfl⟩⟩

private def seed (B : Option ℕ → Set Tip) (x : FanBridgeTree) : Set FanBridgeTree :=
  match x with
  | port w s _ _ => block w s B
  | _ => {x}

private theorem seed_open {B : Option ℕ → Set Tip}
    (ho : ∀ j, IsOpen (B j))
    (ht : foot ∈ B none → ∃ e > 0, ∀ᶠ n in atTop, ball foot e ⊆ B (some n))
    (x : FanBridgeTree) : BlockOpen (seed B x) := by
  cases x with
  | port w s j t => exact block_open ho ht
  | apex | child => simp [seed, BlockOpen, preimage]

private theorem seed_eq_of_mem {x y : FanBridgeTree} {B : Option ℕ → Set Tip}
    (h : y ∈ seed B x) : seed B x = seed B y := by
  cases x with
  | port w s j t =>
    obtain ⟨k, z, -, rfl⟩ := h
    rfl
  | apex | child => rw [show y = _ from h]

private theorem seed_far {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    {x w : FanBridgeTree} {s : Test} {j : Option ℕ} {t : Tip}
    (hm : port w s j t ∈ seed B x) : r < dist t.val q := by
  cases x with
  | port w s j t =>
    obtain ⟨_, _, ht, he⟩ := hm
    cases he
    exact h _ _ ht
  | apex | child => cases hm

private theorem backtrack {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    {x w : FanBridgeTree} {s : Test} {j : Option ℕ} {t : Tip}
    (ht : dist t.val q < r) (hm : Reach r (seed B x) (port w s j t)) :
    Reach r (seed B x) (target w s j) := by
  cases hm with
  | start ha => exact (ht.asymm (seed_far h ha)).elim
  | step he _ => exact he

private theorem contact {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    {x y : FanBridgeTree} {V : Set FanBridgeTree} (hy : Reach r V y)
    (hx : Reach r (seed B x) y) : (expand r (seed B x) ∩ V).Nonempty := by
  induction hy with
  | start hv => exact ⟨_, hx, hv⟩
  | step _ ht ih => exact ih (backtrack h ht hx)

private def layer (r : ℝ) (B : Option ℕ → Set Tip) : Set (Set FanBridgeTree) :=
  range (fun x ↦ expand r (seed B x))

private theorem unique_at {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    (z : FanBridgeTree) : {A : layer r B | z ∈ A.val}.Subsingleton := by
  rintro ⟨_, i, rfl⟩ hi ⟨_, j, rfl⟩ hj
  obtain ⟨y, hy, hy'⟩ := contact h (show Reach r (seed B j) z from hj)
    (show Reach r (seed B i) z from hi)
  change Reach r (seed B i) y at hy
  apply Subtype.ext
  change expand r (seed B i) = expand r (seed B j)
  cases hy with
  | start hs => rw [seed_eq_of_mem hs, seed_eq_of_mem hy']
  | step _ ht => exact (ht.asymm (seed_far h hy')).elim

private def far (r : ℝ) : Set Tip := {t | r < dist t.val q}

private theorem open_far (r : ℝ) : IsOpen (far r) :=
  isOpen_lt continuous_const (continuous_subtypeVal.dist continuous_const)

private def window (r : ℝ) (x : FanBridgeTree) : Set FanBridgeTree :=
  match x with
  | port w s j _ => block w s fun k ↦ {z | k = j ∨ z ∈ far r}
  | _ => {x}

private theorem window_self (r : ℝ) (x : FanBridgeTree) : x ∈ window r x := by
  cases x with
  | port w s j t => exact ⟨j, t, Or.inl rfl, rfl⟩
  | apex | child => rfl

private theorem window_open {r : ℝ} (hr : r < dist p q) (x : FanBridgeTree) :
    BlockOpen (window r x) := by
  cases x with
  | apex | child => simp [window, BlockOpen, preimage]
  | port w s j t =>
    apply block_open
    · intro k
      by_cases he : k = j
      · simp [he]
      · simpa only [he, false_or, ofPred_mem_eq] using open_far r
    · intro _
      obtain ⟨e, he, hsub⟩ := Metric.isOpen_iff.mp (open_far r) foot hr
      exact ⟨e, he, Eventually.of_forall fun _ _ ht ↦ Or.inr (hsub ht)⟩

private def origin : FanBridgeTree → FanBridgeTree
  | port w s j _ => target w s j
  | x => x

/-- A window meets only its own block's expansion and possibly the expansion at the
attachment point of its row. For the limit foot, the window extends across the other
rows far enough from their attachment points to exclude further expansions. -/
private theorem window_contact {B : Option ℕ → Set Tip} {r : ℝ}
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q)
    {x z : FanBridgeTree} (hz : z ∈ expand r (window r x))
    {A : layer r B} (ha : z ∈ A.val) :
    A.val = expand r (seed B x) ∨ origin x ∈ A.val := by
  obtain ⟨_, i, rfl⟩ := A
  obtain ⟨y, hy, hy'⟩ := contact h hz (show Reach r (seed B i) z from ha)
  change Reach r (seed B i) y at hy
  change expand r (seed B i) = expand r (seed B x) ∨ origin x ∈ expand r (seed B i)
  cases x with
  | apex | child => cases hy'; exact Or.inr hy
  | port w s j t =>
    obtain ⟨k, u, hk, rfl⟩ := hy'
    cases hy with
    | start hs => exact Or.inl (by rw [seed_eq_of_mem hs]; rfl)
    | step ha hu =>
      rcases hk with (rfl | hfar)
      · exact Or.inr ha
      · exact (hu.asymm hfar).elim

private theorem layer_locallyFinite {B : Option ℕ → Set Tip} {r : ℝ}
    (hr : 0 < r) (hr' : r < dist p q)
    (h : ∀ j (t : Tip), t ∈ B j → r < dist t.val q) :
    LocallyFinite (fun A : layer r B ↦ A.val) := by
  intro x
  refine ⟨expand r (window r x), (open_expand hr hr' (window_open hr' x)).mem_nhds
    (Reach.start (window_self r x)), ?_⟩
  let F := {A : layer r B | A.val = expand r (seed B x)}
  have hf : F.Subsingleton := fun _ hi _ hj ↦ Subtype.ext (hi.trans hj.symm)
  apply (hf.finite.union (unique_at h (origin x)).finite).subset
  rintro A ⟨z, hz, hz'⟩
  exact window_contact h hz' hz

/-- Single rows, omitting the exceptional foot, and tails including the limit row. -/
private abbrev Shape := Option ℕ ⊕ ℕ

private def zone : Shape → Option ℕ → Set Tip
  | .inl k, none => if k = none then {foot}ᶜ else ∅
  | .inl k, some n => if k = some n then univ else ∅
  | .inr _, none => univ
  | .inr N, some n => if N ≤ n then univ else ∅

private def strip (a : Shape) (V : Set Tip) (r : ℝ) (j : Option ℕ) : Set Tip :=
  (V ∩ far r) ∩ zone a j

private theorem strip_open {V : Set Tip} (hv : IsOpen V)
    (r : ℝ) (a : Shape) (x : FanBridgeTree) : BlockOpen (seed (strip a V r) x) := by
  apply seed_open
  · intro j
    apply (hv.inter (open_far _)).inter
    cases a <;> cases j <;> simp only [zone] <;>
      first | exact isOpen_univ | split <;>
        first | exact isOpen_empty | exact isOpen_univ | exact isClosed_singleton.isOpen_compl
  · rintro ⟨h, hz⟩
    cases a with
    | inl j => cases j <;> simp [zone] at hz
    | inr N =>
      obtain ⟨e, he, hs⟩ := Metric.isOpen_iff.mp (hv.inter (open_far _)) _ h
      refine ⟨e, he, ?_⟩
      filter_upwards [eventually_ge_atTop N] with n hn
      exact fun t ht ↦ ⟨hs ht, by simp [zone, hn]⟩

private theorem choose_strip {b : ℕ → Set Tip} (hb : IsTopologicalBasis (range b))
    {U : Set FanBridgeTree} (hu : BlockOpen U) {w : FanBridgeTree} {s : Test}
    {j : Option ℕ} {t : Tip} (hx : port w s j t ∈ U) {r : ℝ} (hr : r < dist t.val q) :
    ∃ (a : Shape) (m : ℕ), t ∈ strip a (b m) r j ∧ block w s (strip a (b m) r) ⊆ U := by
  by_cases exceptional : j = none ∧ t = foot
  · obtain ⟨rfl, rfl⟩ := exceptional
    obtain ⟨e, he, ht⟩ := hu.2 w s hx
    obtain ⟨N, hn⟩ := eventually_atTop.mp ht
    obtain ⟨_, ⟨m, rfl⟩, hm, hsub⟩ := hb.exists_subset_of_mem_open
      (show foot ∈ (port w s none ⁻¹' U) ∩ ball foot e from ⟨hx, mem_ball_self he⟩)
      ((hu.1 _ _ _).inter isOpen_ball)
    refine ⟨.inr N, m, ⟨⟨hm, hr⟩, mem_univ _⟩, ?_⟩
    rintro _ ⟨k, u, ⟨⟨hu, -⟩, hz⟩, rfl⟩
    cases k with
    | none => exact (hsub hu).1
    | some n =>
      have h : N ≤ n := by
        by_contra h
        simp [zone, h] at hz
      exact hn n h u (hsub hu).2
  · obtain ⟨_, ⟨m, rfl⟩, hm, hsub⟩ := hb.exists_subset_of_mem_open
      (show t ∈ port w s j ⁻¹' U from hx) (hu.1 _ _ _)
    refine ⟨.inl j, m, ⟨⟨hm, hr⟩, ?_⟩, ?_⟩
    · cases j <;> simp_all [zone]
    · rintro _ ⟨k, u, ⟨⟨hu, -⟩, hz⟩, rfl⟩
      have h : j = k := by
        by_contra h
        cases k <;> simp [zone, h] at hz
      subst k
      exact hsub hu

private def radius (n : ℕ) : ℝ := min (dist p q / 2) (1 / (n + 1 : ℝ))

private theorem radius_pos (n : ℕ) : 0 < radius n :=
  lt_min (half_pos (dist_pos.mpr p_ne_q)) (by positivity)

private theorem radius_lt (n : ℕ) : radius n < dist p q :=
  (min_le_left _ _).trans_lt (half_lt_self (dist_pos.mpr p_ne_q))

private theorem radius_small {e : ℝ} (he : 0 < e) : ∃ n, radius n < e := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt he
  exact ⟨n, (min_le_right _ _).trans_lt hn⟩

private abbrev Params := ℕ × Shape × ℕ

private def startSet (b : ℕ → Set Tip) (k : Params) :=
  strip k.2.1 (b k.2.2) (radius k.1)

private theorem exists_seed {b : ℕ → Set Tip} (hb : IsTopologicalBasis (range b))
    {U : Set FanBridgeTree} (hu : Good U) {x : FanBridgeTree} (hx : x ∈ U) :
    ∃ k : Params, x ∈ expand (radius k.1) (seed (startSet b k) x) ∧
      expand (radius k.1) (seed (startSet b k) x) ⊆ U := by
  obtain ⟨e, he, hth⟩ := hu.2
  obtain ⟨n, hn⟩ := radius_small he
  cases x with
  | apex | child =>
    refine ⟨⟨n, .inr 0, 0⟩, Reach.start rfl, expand_subset ?_ hn.le hth⟩
    exact singleton_subset_iff.mpr hx
  | port w s j t =>
    obtain ⟨k, hk⟩ := radius_small (lt_min he (dist_pos.mpr t.property))
    obtain ⟨a, m, ht, hsub⟩ := choose_strip hb hu.1 hx (lt_min_iff.mp hk).2
    exact ⟨⟨k, a, m⟩, Reach.start ⟨j, t, ht, rfl⟩,
      expand_subset hsub (lt_min_iff.mp hk).1.le hth⟩

/-- The uniformly expanded copies of a countable list of block shapes give a
σ-locally finite base. -/
theorem sigmaLocallyFiniteBase : SigmaLocallyFiniteBase FanBridgeTree := by
  obtain ⟨b, hb⟩ := exists_seq_basis Tip
  obtain ⟨f, hf⟩ := exists_surjective_nat Params
  let L (n : ℕ) := layer (radius (f n).1) (startSet b (f n))
  refine ⟨⟨L, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩⟩
  · intro A ha
    obtain ⟨n, x, rfl⟩ := mem_iUnion.mp ha
    exact open_expand (radius_pos _) (radius_lt _)
      (strip_open (hb.isOpen (mem_range_self _)) _ _ x)
  · intro x V hx hv
    obtain ⟨U, hx, hsub, hu⟩ := isOpen_iff.mp hv x hx
    obtain ⟨k, hm, hs⟩ := exists_seed hb hu hx
    obtain ⟨n, rfl⟩ := hf k
    exact ⟨_, mem_iUnion.mpr ⟨n, x, rfl⟩, hm, hs.trans hsub⟩
  · intro n
    exact layer_locallyFinite (radius_pos _) (radius_lt _) fun _ _ hm ↦ hm.1.2

end TopologyByExample.FanBridgeTree
