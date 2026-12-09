/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# Resolution of TBE-OP-0941

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Cardinal TopologyByExample.SetTheory TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0941

/-- Band lemma: a strictly increasing chain of filters, witnessed by a decreasing sequence
`D k ∈ G (k+1) \ G k`, cannot have an ultrafilter as union (or contain one). -/
theorem band (U : Ultrafilter ℕ) (G : ℕ → Filter ℕ) (hmono : ∀ k, ∀ s ∈ G k, s ∈ G (k + 1))
    (hcov : ∀ s ∈ U, ∃ k, s ∈ G k) (D : ℕ → Set ℕ) (hD : Antitone D) (hD0 : D 0 ∈ U)
    (hin : ∀ k, D k ∈ G (k + 1)) (hout : ∀ k, D k ∉ G k) : False := by
  have mono' : ∀ j k, j ≤ k → ∀ s ∈ G j, s ∈ G k := by
    intro j k hjk
    induction k, hjk using Nat.le_induction with
    | base => exact fun s hs => hs
    | succ k _ ih => exact fun s hs => hmono k s (ih s hs)
  let X : Set ℕ := {x | ∃ k, x ∈ D (2 * k) ∧ x ∉ D (2 * k + 1)}
  let Y : Set ℕ := {x | ∃ k, x ∈ D (2 * k + 1) ∧ x ∉ D (2 * k + 2)}
  by_cases hX : X ∈ U
  · obtain ⟨m, hm⟩ := hcov X hX
    have h1 : X ∈ G (2 * m + 2) := mono' m _ (by omega) X hm
    have h2 : X ∩ D (2 * m + 1) ∈ G (2 * m + 2) := inter_mem h1 (hin _)
    apply hout (2 * m + 2)
    refine mem_of_superset h2 ?_
    rintro x ⟨⟨k, hk1, hk2⟩, hx⟩
    have : m + 1 ≤ k := by
      by_contra hc
      exact hk2 (hD (show 2 * k + 1 ≤ 2 * m + 1 by omega) hx)
    exact hD (show 2 * m + 2 ≤ 2 * k by omega) hk1
  by_cases hY : Y ∈ U
  · obtain ⟨m, hm⟩ := hcov Y hY
    have h1 : Y ∈ G (2 * m + 1) := mono' m _ (by omega) Y hm
    have h2 : Y ∩ D (2 * m) ∈ G (2 * m + 1) := inter_mem h1 (hin _)
    apply hout (2 * m + 1)
    refine mem_of_superset h2 ?_
    rintro x ⟨⟨k, hk1, hk2⟩, hx⟩
    have : m ≤ k := by
      by_contra hc
      exact hk2 (hD (show 2 * k + 2 ≤ 2 * m by omega) hx)
    exact hD (show 2 * m + 1 ≤ 2 * k + 1 by omega) hk1
  have hXc : Xᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.2 hX
  have hYc : Yᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.2 hY
  have hZ : Xᶜ ∩ Yᶜ ∩ D 0 ∈ U := inter_mem (inter_mem hXc hYc) hD0
  obtain ⟨m, hm⟩ := hcov _ hZ
  apply hout m
  refine mem_of_superset hm ?_
  rintro x ⟨⟨hxX, hxY⟩, hx0⟩
  have key : ∀ j, x ∈ D j := by
    intro j
    induction j with
    | zero => exact hx0
    | succ j ih =>
      by_contra hc
      obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' j
      · exact hxX ⟨k, ih, hc⟩
      · exact hxY ⟨k, ih, by simpa [Nat.add_assoc] using hc⟩
  exact key m

/-- Running maximum of a sequence. -/
noncomputable def runMax {α : Type*} [LinearOrder α] (s : ℕ → α) : ℕ → α
  | 0 => s 0
  | n + 1 => max (runMax s n) (s (n + 1))

theorem runMax_mono {α : Type*} [LinearOrder α] (s : ℕ → α) : Monotone (runMax s) :=
  monotone_nat_of_le_succ fun _ => le_max_left _ _

theorem le_runMax {α : Type*} [LinearOrder α] (s : ℕ → α) (n : ℕ) : s n ≤ runMax s n := by
  cases n with
  | zero => exact le_rfl
  | succ n => exact le_max_right _ _

/-- An ultrafilter is not the increasing union of a chain of proper subfilters. -/
theorem no_chain (U : Ultrafilter ℕ) (F : ℕ → Filter ℕ) (hmono : ∀ n, ∀ s ∈ F n, s ∈ F (n + 1))
    (hcov : ∀ s ∈ U, ∃ n, s ∈ F n)
    (hne : ∀ n, ∃ a ∈ U, a ∉ F n) : False := by
  have mono' : ∀ j k, j ≤ k → ∀ s ∈ F j, s ∈ F k := by
    intro j k hjk
    induction k, hjk using Nat.le_induction with
    | base => exact fun s hs => hs
    | succ k _ ih => exact fun s hs => hmono k s (ih s hs)
  choose a haU haF using hne
  let c : ℕ → Set ℕ := fun n => ⋂ i ∈ Finset.range (n + 1), a i
  have hcU : ∀ n, c n ∈ U := fun n =>
    (Filter.biInter_finset_mem _).2 fun i _ => haU i
  have hcF : ∀ n, c n ∉ F n := fun n hc =>
    haF n (mem_of_superset hc (biInter_subset_of_mem (Finset.mem_range.2 (by omega))))
  have hcA : Antitone c := by
    intro i j hij
    exact biInter_subset_biInter_left (fun k hk => by
      simp only [Finset.coe_range, mem_Iio] at hk ⊢; omega)
  choose m hm using fun n => hcov (c n) (hcU n)
  let nk : ℕ → ℕ := fun k => Nat.rec 0 (fun _ p => max (m p) (p + 1)) k
  have hnk_succ : ∀ k, nk (k + 1) = max (m (nk k)) (nk k + 1) := fun _ => rfl
  have hnk_mono : Monotone nk :=
    monotone_nat_of_le_succ fun k => by rw [hnk_succ]; omega
  have hnk_ge : ∀ k, k ≤ nk k := by
    intro k
    induction k with
    | zero => exact Nat.zero_le _
    | succ k ih => rw [hnk_succ]; omega
  refine band U (fun k => F (nk k)) (fun k s hs => mono' _ _ (hnk_mono (Nat.le_succ k)) s hs)
    (fun s hs => ?_) (fun k => c (nk k)) (hcA.comp_monotone hnk_mono) (hcU _)
    (fun k => ?_) (fun k => hcF _)
  · obtain ⟨j, hj⟩ := hcov s hs
    exact ⟨j, mono' _ _ (hnk_ge j) s hj⟩
  · show c (nk k) ∈ F (nk (k + 1))
    rw [hnk_succ]
    exact mono' _ _ (le_max_left _ _) _ (hm _)

/-- A free ultrafilter on `ℕ` has no countable base. -/
theorem aleph0_lt_of_base (U : Ultrafilter ℕ) (hfree : IsFreeUltrafilter U) (B : Set (Set ℕ))
    (hBU : ∀ b ∈ B, b ∈ U) (hbase : ∀ a ∈ U, ∃ b ∈ B, b ⊆ a) : ℵ₀ < #B := by
  by_contra hle
  push Not at hle
  have hBc : B.Countable := Cardinal.mk_le_aleph0_iff.1 hle
  have hBne : B.Nonempty := by
    obtain ⟨b, hb, _⟩ := hbase univ univ_mem
    exact ⟨b, hb⟩
  obtain ⟨f, rfl⟩ := hBc.exists_eq_range hBne
  let c : ℕ → Set ℕ := fun n => ⋂ i ∈ Finset.range (n + 1), f i
  have hcU : ∀ n, c n ∈ U := fun n =>
    (Filter.biInter_finset_mem _).2 fun i _ => hBU _ ⟨i, rfl⟩
  have hcA : Antitone c := by
    intro i j hij
    exact biInter_subset_biInter_left (fun k hk => by
      simp only [Finset.coe_range, mem_Iio] at hk ⊢; omega)
  refine no_chain U (fun n => 𝓟 (c n)) (fun n s hs => ?_) (fun s hs => ?_) (fun n => ?_)
  · exact mem_principal.2 ((hcA (Nat.le_succ n)).trans (mem_principal.1 hs))
  · obtain ⟨b, ⟨i, rfl⟩, hb⟩ := hbase s hs
    exact ⟨i, mem_principal.2 ((biInter_subset_of_mem (Finset.mem_range.2 (by omega))).trans hb)⟩
  · obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem (hcU n)
    refine ⟨c n ∩ {x}ᶜ, inter_mem (hcU n) (hfree ?_), fun h => ?_⟩
    · simp [Filter.mem_cofinite]
    · exact (mem_principal.1 h hx).2 rfl

theorem setNonempty : {κ : Cardinal.{0} | ∃ (U : Ultrafilter ℕ) (B : Set (Set ℕ)),
    IsFreeUltrafilter U ∧ #B = κ ∧ (∀ b ∈ B, b ∈ U) ∧ ∀ a ∈ U, ∃ b ∈ B, b ⊆ a}.Nonempty :=
  ⟨_, Ultrafilter.of Filter.cofinite, {s | s ∈ Ultrafilter.of Filter.cofinite},
    Ultrafilter.of_le _, rfl, fun _ hb => hb, fun a ha => ⟨a, ha, subset_rfl⟩⟩

/-- Verified resolution of TBE-OP-0941. -/
public theorem disproved : ¬ CofUltrafilterNumberCountableConsistent := by
  intro h
  unfold CofUltrafilterNumberCountableConsistent at h
  obtain ⟨U, B, hfree, hcard, hBU, hbase⟩ := csInf_mem setNonempty
  set κ := ultrafilterNumber with hκ
  change #B = κ at hcard
  have hκ0 : ℵ₀ < κ := hcard ▸ aleph0_lt_of_base U hfree B hBU hbase
  -- a countable cofinal subset of `κ.ord.ToType`
  have hcof : Order.cof κ.ord.ToType = ℵ₀ := by rw [Ordinal.cof_toType]; exact h
  obtain ⟨S, hS, hSc⟩ := Order.exists_cof_eq κ.ord.ToType
  rw [hcof] at hSc
  obtain ⟨e⟩ : Nonempty (B ≃ κ.ord.ToType) := Cardinal.eq.1 (by rw [hcard, mk_ord_toType])
  have hSne : S.Nonempty := by
    obtain ⟨b, hb, _⟩ := hbase univ univ_mem
    obtain ⟨y, hy, _⟩ := hS (e ⟨b, hb⟩)
    exact ⟨y, hy⟩
  have hScount : S.Countable := Cardinal.mk_le_aleph0_iff.1 hSc.le
  obtain ⟨s, hs⟩ := hScount.exists_eq_range hSne
  let t := runMax s
  let Bn : ℕ → Set (Set ℕ) := fun n => {b | ∃ hb : b ∈ B, e ⟨b, hb⟩ ≤ t n}
  have hBnB : ∀ n, Bn n ⊆ B := fun n b ⟨hb, _⟩ => hb
  -- each piece is small
  have hBn_lt : ∀ n, #(Bn n) < κ := by
    intro n
    have h1 : #(Bn n) ≤ #(Iic (t n)) := by
      refine Cardinal.mk_le_of_injective
        (f := fun x : Bn n => (⟨e ⟨x.val, x.property.1⟩, x.property.2⟩ : Iic (t n)))
        ?_
      intro x y hxy
      simp only [Subtype.mk.injEq] at hxy
      have := e.injective hxy
      exact Subtype.ext (Subtype.mk.inj this)
    have h2 : #(Iic (t n)) ≤ #(Iio (t n)) + 1 := by
      rw [← Set.insert_Iio]; exact Cardinal.mk_insert_le
    have h3 : #(Iio (t n)) < κ := by
      have := mk_Iio_lt (α := κ.ord.ToType) (t n) (by rw [mk_ord_toType, Ordinal.type_toType])
      rwa [mk_ord_toType] at this
    exact h1.trans_lt (h2.trans_lt (Cardinal.add_lt_of_lt hκ0.le h3
      (one_lt_aleph0.trans hκ0)))
  let F : ℕ → Filter ℕ := fun n => Filter.generate (Bn n)
  refine no_chain U F (fun n x hx => ?_) (fun x hx => ?_) (fun n => ?_)
  · have hle : F (n + 1) ≤ F n := by
      refine Filter.le_generate_iff.2 fun b ⟨hb, hbt⟩ => Filter.mem_generate_of_mem
        ⟨hb, hbt.trans (runMax_mono s (Nat.le_succ n))⟩
    exact hle hx
  · obtain ⟨b, hb, hbx⟩ := hbase x hx
    obtain ⟨y, hyS, hy⟩ := hS (e ⟨b, hb⟩)
    rw [hs] at hyS
    obtain ⟨i, rfl⟩ := hyS
    exact ⟨i, mem_of_superset (Filter.mem_generate_of_mem ⟨hb, hy.trans (le_runMax s i)⟩) hbx⟩
  · by_contra hall
    push Not at hall
    -- then `U` has a small base: finite intersections of members of `Bn n`
    let B' : Set (Set ℕ) := range (fun T : Finset (Bn n) => ⋂ x ∈ T, (x : Set ℕ))
    have hB'U : ∀ b ∈ B', b ∈ U := by
      rintro _ ⟨T, rfl⟩
      exact (Filter.biInter_finset_mem _).2 fun x _ => hBU _ (hBnB n x.property)
    have hB'base : ∀ a ∈ U, ∃ b ∈ B', b ⊆ a := by
      intro a ha
      obtain ⟨T, hT, hTf, hTa⟩ := Filter.mem_generate_iff.1 (hall a ha)
      refine ⟨_, ⟨(hTf.preimage Subtype.val_injective.injOn).toFinset, rfl⟩, ?_⟩
      refine Subset.trans ?_ hTa
      intro x hx
      simp only [mem_iInter, Set.Finite.mem_toFinset, mem_preimage] at hx
      simp only [mem_sInter]
      intro u hu
      exact hx ⟨u, hT hu⟩ hu
    have hle : κ ≤ #B' := csInf_le' ⟨U, B', hfree, rfl, hB'U, hB'base⟩
    have hlt : #B' < κ := by
      refine (Cardinal.mk_range_le).trans_lt ?_
      have h1 : #(Finset (Bn n)) ≤ #(Finset (Bn n ⊕ ℕ)) :=
        Cardinal.mk_le_of_injective (f := fun T => T.map Function.Embedding.inl)
          (Finset.map_injective _)
      rw [Cardinal.mk_finset_of_infinite (Bn n ⊕ ℕ), Cardinal.mk_sum, lift_id, lift_id,
        Cardinal.mk_nat] at h1
      exact h1.trans_lt (Cardinal.add_lt_of_lt hκ0.le (hBn_lt n) hκ0)
    exact absurd hle (not_le.2 hlt)

end TopologyByExample.OpenProblems.Solutions.TbeOp0941
