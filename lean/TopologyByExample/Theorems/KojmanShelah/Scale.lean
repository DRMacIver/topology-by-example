/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KojmanShelah.Exact
import TopologyByExample.Theorems.KojmanShelah.Club
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Shelah's scale theorem at the first singular cardinal

Impose the designated predecessor conditions on an increasing chain and transfer the
chain down to a product of cofinalities of an exact upper bound. The resulting family
is strictly cofinal. We then construct a normalized scale and translate it to the
product formulation of Theorem 1 in Kojman and Shelah, *A ZFC Dowker space in ℵ_(ω+1)*
(arXiv:math/9512202). We retain the actual infinite set of indices throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

/-! ## A chain with long pointwise increasing subsequences -/

open Cardinal Filter Order Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah

private theorem predecessors (m : ℕ) :
    ∃ A : Rank → Level m → Rank, ∀ b : Rank → Rank, ∃ a : Level m → Rank,
      StrictMono a ∧ ∀ i j, i < j → b (a i) < a j ∧ A (a j) i = a i := by
  have hkj : #(Level m) < cof (Level ↑(m + 1)) := by
    rw [mk_level, cof_level]
    apply aleph.strictMono
    exact_mod_cast Nat.lt_succ_self (m + 1)
  have hjt : #(Level ↑(m + 1)) < cof (Level ↑(m + 2)) := by
    rw [mk_level, cof_level]
    apply aleph.strictMono
    exact_mod_cast Nat.lt_succ_self (m + 2)
  have hkt := (hkj.trans_le (cof_le_cardinalMk _)).trans (hjt.trans_le (cof_le_cardinalMk _))
  have htl : #(Level ↑(m + 2)) < #Rank := by
    rw [mk_level]
    exact (aleph_lt_mu _).trans mu_lt_rank
  have ht : ℵ₀ < #(Level ↑(m + 2)) := by
    rw [mk_level, aleph0_lt_aleph]
    exact zero_le.trans_lt (lt_add_one _)
  exact exists_predecessors hkt.le htl ht (club_guessing hkj hjt)

private abbrev Point := {f : ℕ → Ordinal.{0} // InProduct f}

/-- At each coordinate we can also dominate all designated predecessors for the earlier
levels. There are finitely many such levels and each supplies at most `ℵ_n` requirements. -/
private theorem stage (A : ∀ m : ℕ, Rank → Level m → Rank) (α : Rank)
    (p : ∀ β, β < α → Point) :
    ∃ x : Point, (∀ β (h : β < α), ∀ᶠ n in atTop, (p β h).val n < x.val n) ∧
      ∀ m i (h : A m α i < α) n, m < n → (p (A m α i) h).val n < x.val n := by
  obtain ⟨g, hg, hpg⟩ := product_bound (mk_initial_rank α)
    (fun i ↦ (p i.val i.property).val) (fun i ↦ (p i.val i.property).property)
  let I (m : ℕ) := {i : Level m // A m α i < α}
  let u (m : ℕ) (i : I m) (n : ℕ) := (p (A m α i.val) i.property).val n
  let v (n : ℕ) (m : Fin n) := ⨆ i : I m.val, u m.val i n + 1
  have hv (n : ℕ) (m : Fin n) : v n m < endpoint n := by
    apply Ordinal.iSup_add_one_lt_of_lt_cof
    · rw [endpoint, cof_omega_add_one]
      apply (mk_set_le {i : Level m.val | A m.val α i < α}).trans_lt
      rw [mk_level]
      exact aleph.strictMono (by exact_mod_cast Nat.add_lt_add_right m.isLt 1)
    · intro i
      exact (p _ i.property).property n
  let x (n : ℕ) := max (g n) (⨆ m : Fin n, v n m)
  have hx : InProduct x := by
    intro n
    apply max_lt (hg n)
    apply Ordinal.iSup_lt_of_lt_cof _ (hv n)
    rw [endpoint, cof_omega_add_one]
    exact mk_lt_aleph0.trans_le (aleph0_le_aleph _)
  refine ⟨⟨x, hx⟩, fun β h ↦ ?_, fun m i h n hmn ↦ ?_⟩
  · filter_upwards [hpg ⟨β, h⟩] with n hn
    exact hn.trans_le (le_max_left _ _)
  · have h₁ : (p (A m α i) h).val n < v n ⟨m, hmn⟩ :=
      (lt_add_one _).trans_le (le_ciSup (f := fun j : I m ↦ u m j n + 1)
        Ordinal.bddAbove_of_small ⟨i, h⟩)
    exact h₁.trans_le ((le_ciSup (f := v n) Ordinal.bddAbove_of_small ⟨m, hmn⟩).trans
      (le_max_right _ _))

/-- A special increasing chain exists in ZFC. -/
public theorem exists_fastChain : Nonempty FastChain := by
  choose A hA using predecessors
  let f : Rank → Point := wellFounded_lt.fix fun α p ↦ (stage A α p).choose
  have hf (α : Rank) :
      (∀ β, β < α → ∀ᶠ n in atTop, (f β).val n < (f α).val n) ∧
        ∀ m i, A m α i < α → ∀ n, m < n → (f (A m α i)).val n < (f α).val n := by
    have he : f α = (stage A α (fun β _ ↦ f β)).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (stage A α (fun β _ ↦ f β)).choose_spec
  refine ⟨⟨fun α ↦ (f α).val, fun α ↦ (f α).property, fun h ↦ (hf _).1 _ h, ?_⟩⟩
  intro m b
  obtain ⟨a, ha, hb⟩ := hA m b
  refine ⟨a, ha, fun i j hij ↦ ⟨(hb i j hij).1, ?_⟩⟩
  simpa only [(hb i j hij).2] using
    (hf (a j)).2 m i (by rw [(hb i j hij).2]; exact ha hij)

end TopologyByExample.KojmanShelah

/-! ## From exact upper bounds to a cofinal family -/

namespace TopologyByExample.KojmanShelah

private theorem transfer (F : FastChain) {g : ℕ → Ordinal.{0}} (hg : F.Least g)
    {n k : ℕ → ℕ} (hn : StrictMono n) (hk : StrictMono k) (hp : ∀ i, 0 < k i)
    (he : ∀ i, (g (n i)).cof = ℵ_ (k i + 1 : Ordinal)) :
    ∃ (D : Coordinates) (v : Rank → ℕ → Ordinal.{0}), (∀ α, InProduct (v α)) ∧
      ∀ x, InProduct x → ∃ α, ∀ᶠ j in D.tail, x j < v α j := by
  classical
  let D : Coordinates :=
    ⟨range k, by rintro _ ⟨i, rfl⟩; exact hp i, fun N ↦ ⟨k N, mem_range_self _, hk.id_le N⟩⟩
  have hf (i : ℕ) : ∃ e : Iio (endpoint (k i)) → Iio (g (n i)), Ordinal.IsFundamentalSeq e :=
    Ordinal.exists_isFundamentalSeq (by rw [he, ord_aleph, endpoint])
  choose e he' using hf
  have hw (α : Rank) (i : ℕ) : ∃ j : Iio (endpoint (k i)),
      F.val α (n i) < g (n i) → F.val α (n i) ≤ (e i j).val := by
    by_cases h : F.val α (n i) < g (n i)
    · obtain ⟨_, ⟨j, rfl⟩, hj⟩ := (he' i).isCofinal_range ⟨_, h⟩
      exact ⟨j, fun _ ↦ hj⟩
    · exact ⟨⟨0, Ordinal.omega_pos _⟩, fun h' ↦ (h h').elim⟩
  choose w hw using hw
  let v (α : Rank) := Function.extend k (fun i ↦ (w α i).val) (fun _ ↦ 0)
  have hv (α : Rank) (i : ℕ) : v α (k i) = (w α i).val :=
    hk.injective.extend_apply _ _ i
  refine ⟨D, v, fun α j ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases h : ∃ i, k i = j
    · obtain ⟨i, rfl⟩ := h
      rw [hv]
      exact (w α i).property
    · dsimp only [v]
      rw [Function.extend_apply' _ _ _ h]
      exact Ordinal.omega_pos _
  · let y (i : ℕ) := (e i ⟨x (k i), hx _⟩).val
    let z := Function.extend n y (fun _ ↦ 0)
    have hz (i : ℕ) : z (n i) = y i := hn.injective.extend_apply _ _ i
    have hlt : ∀ᶠ j in atTop, z j < g j := by
      filter_upwards [hg.1 (Classical.arbitrary _)] with j hj
      by_cases h : ∃ i, n i = j
      · obtain ⟨i, rfl⟩ := h
        rw [hz]
        exact (e i _).property
      · dsimp only [z]
        rw [Function.extend_apply' _ _ _ h]
        exact zero_le.trans_lt hj
    obtain ⟨α, hα⟩ := hg.exact_bound z hlt
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hα.and (hg.1 α))
    refine ⟨α, Coordinates.eventually_tail.2 ⟨k N, ?_⟩⟩
    rintro _ hm ⟨i, rfl⟩
    have hNi := (hk.le_iff_le.1 hm).trans (hn.id_le i)
    obtain ⟨h₁, h₂⟩ := hN (n i) hNi
    rw [hv]
    rw [hz] at h₁
    exact (he' i).strictMono.lt_iff_lt.1
      (show e i ⟨x (k i), hx _⟩ < e i (w α i) from h₁.trans_le (hw α i h₂))

/-- In ZFC a product on some unbounded set of finite successor alephs has a strictly
cofinal family of length `ℵ_(ω+1)` modulo finite sets. -/
public theorem exists_cofinal_family :
    ∃ (D : Coordinates) (v : Rank → ℕ → Ordinal.{0}), (∀ α, InProduct (v α)) ∧
      ∀ x, InProduct x → ∃ α, ∀ᶠ j in D.tail, x j < v α j := by
  obtain ⟨F⟩ := exists_fastChain
  obtain ⟨g, hg, hb⟩ := F.exists_bounded_least
  obtain ⟨n, k, hn, hk, hp, he⟩ := hg.subsequence hb
  exact transfer F hg hn hk hp he

end TopologyByExample.KojmanShelah

/-! ## Normalizing the scale -/

namespace TopologyByExample.KojmanShelah

private abbrev Entry := {f : ℕ → Ordinal.{0} // InProduct f}

/-- Make a strict bound realizable in the Dowker space at the selected coordinates. -/
private theorem realize (D : Coordinates) (g : ℕ → Ordinal.{0}) (hg : InProduct g) :
    ∃ x : Entry, (∀ᶠ n in D.tail, g n < x.val n) ∧
      ∀ n ∈ D.support, (x.val n).cof = ℵ₁ := by
  let x (n : ℕ) := if 0 < n then g n + ω₁ else 0
  have hx : InProduct x := by
    intro n
    by_cases hn : 0 < n
    · simp only [x, ite_eq_left hn]
      apply Ordinal.isPrincipal_add_omega _ (hg n)
      apply Ordinal.omega_strictMono
      exact_mod_cast (show 1 < n + 1 by omega)
    · simp only [x, ite_eq_right hn]
      exact Ordinal.omega_pos _
  refine ⟨⟨x, hx⟩, ?_, fun n hn ↦ ?_⟩
  · filter_upwards [D.eventually_mem] with n hn
    simp only [x, ite_eq_left (D.pos n hn)]
    exact lt_add_of_pos_right _ (Ordinal.omega_pos _)
  · change (x n).cof = ℵ₁
    simp only [x, ite_eq_left (D.pos n hn), Ordinal.cof_add _ (Ordinal.omega_pos _).ne',
      cof_omega_one]

private theorem extend (D : Coordinates) (v : Rank → ℕ → Ordinal.{0})
    (hv : ∀ α, InProduct (v α)) (δ : Rank) (p : Iio δ → Entry) :
    ∃ x : Entry,
      Upper D (fun β ↦ (p β).val) x.val ∧
      (¬ LimitStage δ → Upper D (fun β : Iio δ ↦ v β.val) x.val ∧
        ∀ n ∈ D.support, (x.val n).cof = ℵ₁) ∧
      (LimitStage δ → ∀ y, InProduct y → LeastUpper D (fun β ↦ (p β).val) y →
        ∀ᶠ n in D.tail, x.val n = y n) := by
  by_cases h : LimitStage δ ∧ ∃ y, InProduct y ∧ LeastUpper D (fun β ↦ (p β).val) y
  · obtain ⟨hl, y, hy, hleast⟩ := h
    refine ⟨⟨y, hy⟩, hleast.1, fun h ↦ (h hl).elim, fun _ z _ hz ↦ ?_⟩
    filter_upwards [hleast.2 z hz.1, hz.2 y hleast.1] with n hn hn'
    exact hn.antisymm hn'
  · obtain ⟨g, hg, hpg⟩ := product_bound (mk_initial_rank δ)
      (fun β n ↦ max ((p β).val n) (v β.val n))
      (fun β n ↦ max_lt ((p β).property n) (hv β.val n))
    obtain ⟨x, hx, hx'⟩ := realize D g hg
    refine ⟨x, fun β ↦ ?_, fun _ ↦ ⟨fun β ↦ ?_, hx'⟩, fun hl y hy hu ↦ ?_⟩
    · filter_upwards [D.eventually_of_atTop (hpg β), hx] with n hn hn'
      exact (le_max_left _ _).trans_lt (hn.trans hn')
    · filter_upwards [D.eventually_of_atTop (hpg β), hx] with n hn hn'
      exact (le_max_right _ _).trans_lt (hn.trans hn')
    · exact (h ⟨hl, y, hy, hu⟩).elim

/-- Existence of the normalized scale, without cardinal arithmetic assumptions. -/
public theorem exists_scale : Nonempty Scale := by
  obtain ⟨D, v, hv, hcof⟩ := exists_cofinal_family
  let f : Rank → Entry := wellFounded_lt.fix fun δ p ↦
    (extend D v hv δ (fun β ↦ p β.val β.property)).choose
  have hf (δ : Rank) :
      Upper D (fun β : Iio δ ↦ (f β.val).val) (f δ).val ∧
      (¬ LimitStage δ → Upper D (fun β : Iio δ ↦ v β.val) (f δ).val ∧
        ∀ n ∈ D.support, ((f δ).val n).cof = ℵ₁) ∧
      (LimitStage δ → ∀ y, InProduct y → LeastUpper D (fun β : Iio δ ↦ (f β.val).val) y →
        ∀ᶠ n in D.tail, (f δ).val n = y n) := by
    have he : f δ = (extend D v hv δ (fun β ↦ f β.val)).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (extend D v hv δ (fun β ↦ f β.val)).choose_spec
  refine ⟨⟨D, fun δ ↦ (f δ).val, fun δ ↦ (f δ).property, fun h ↦ (hf _).1 ⟨_, h⟩,
    ?_, fun {δ} ↦ (hf δ).2.2⟩⟩
  intro x hx
  obtain ⟨β, hβ⟩ := hcof x hx
  obtain ⟨δ, hδ, hmin⟩ := wellFounded_lt.has_min (Ioi β) (nonempty_Ioi)
  have h : ¬ LimitStage δ := by
    intro h
    obtain ⟨γ, hγ, hγ'⟩ := h β hδ
    exact hmin γ hγ hγ'
  obtain ⟨h₁, h₂⟩ := (hf δ).2.1 h
  refine ⟨δ, ?_, h₂⟩
  filter_upwards [hβ, h₁ ⟨β, hδ⟩] with n hn hn'
  exact hn.trans hn'

end TopologyByExample.KojmanShelah

/-! ## The product indexed by the actual aleph subscripts -/

open Set

namespace TopologyByExample.KojmanShelah

/-- There is an infinite set `B` of integers greater than one such that the product
of the initial ordinals `ω_n`, `n ∈ B`, admits a strictly increasing cofinal sequence
of length `ℵ_(ω+1)` modulo finite sets. -/
public theorem shelah_scale :
    ∃ B : Set ℕ, B.Infinite ∧ (∀ n ∈ B, 1 < n) ∧
      ∃ f : Rank → ∀ n : B, (Ordinal.omega.{0} n.val).ToType,
        (∀ α β, α < β → {n : B | ¬ f α n < f β n}.Finite) ∧
        ∀ g : ∀ n : B, (Ordinal.omega.{0} n.val).ToType, ∃ α, {n : B | ¬ g n < f α n}.Finite := by
  classical
  obtain ⟨s⟩ := exists_scale
  let B := Nat.succ '' s.D.support
  have pos (n : ℕ) (h : n ∈ B) : 1 < n := by
    obtain ⟨i, hi, rfl⟩ := h
    exact Nat.succ_lt_succ (s.D.pos i hi)
  have hB : B.Infinite := by
    apply infinite_of_not_bddAbove
    rintro ⟨M, hM⟩
    obtain ⟨n, hn, h⟩ := s.D.unbounded M
    exact (Nat.lt_succ_of_le h).not_ge (hM (show n + 1 ∈ B from ⟨n, hn, rfl⟩))
  have bound (α : Rank) (n : B) : s.val α (n.val - 1) < Ordinal.omega n.val := by
    obtain ⟨n, ⟨i, hi, rfl⟩⟩ := n
    simpa only [Nat.succ_sub_one, Nat.cast_succ, endpoint] using s.mem α i
  let f (α : Rank) (n : B) : (Ordinal.omega.{0} n.val).ToType :=
    Ordinal.ToType.mk ⟨s.val α (n.val - 1), bound α n⟩
  let b (i : ℕ) (hi : i ∈ s.D.support) : B := ⟨i + 1, i, hi, rfl⟩
  have finite_bad (p : B → Prop) (h : ∃ N, ∀ i, N ≤ i → ∀ hi, p (b i hi)) :
      {n : B | ¬ p n}.Finite := by
    obtain ⟨N, hN⟩ := h
    refine ((finite_Iic N).preimage (f := (Subtype.val : B → ℕ))
      Subtype.val_injective.injOn).subset ?_
    rintro ⟨n, ⟨i, hi, rfl⟩⟩ hn
    change i + 1 ≤ N
    exact Nat.succ_le_of_lt (not_le.mp (fun h ↦ hn (hN i h hi)))
  refine ⟨B, hB, pos, f, fun α β hab ↦ ?_, fun g ↦ ?_⟩
  · apply finite_bad (fun n ↦ f α n < f β n)
    obtain ⟨N, hN⟩ := Coordinates.eventually_tail.1 (s.step hab)
    exact ⟨N, fun i h hi ↦ Ordinal.ToType.mk.lt_iff_lt.2 (hN i h hi)⟩
  · let x (i : ℕ) : Ordinal.{0} :=
      if hi : i ∈ s.D.support then (g (b i hi)).toOrd.val else 0
    have hx : InProduct x := by
      intro i
      dsimp only [x]
      split
      next hi =>
        have h := (g (b i hi)).toOrd.property
        simpa only [b, mem_Iio, Nat.cast_add, Nat.cast_one, endpoint] using h
      next => exact Ordinal.omega_pos _
    obtain ⟨α, hα, _⟩ := s.cofinal x hx
    refine ⟨α, finite_bad (fun n ↦ g n < f α n) ?_⟩
    obtain ⟨N, hN⟩ := Coordinates.eventually_tail.1 hα
    refine ⟨N, fun i h hi ↦ ?_⟩
    have hlt := hN i h hi
    simp only [x, dite_eq_left hi] at hlt
    apply Ordinal.ToType.mk.symm.lt_iff_lt.1
    simp only [f, OrderIso.symm_apply_apply]
    exact hlt

end TopologyByExample.KojmanShelah
