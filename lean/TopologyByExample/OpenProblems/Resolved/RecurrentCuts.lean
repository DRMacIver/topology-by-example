/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Data.Nat.ModEq
import Mathlib.Order.Interval.Set.Nat
import Mathlib.Topology.Compactification.StoneCech

/-!
# Close pairs and cuts of the natural numbers

Start with the ordinary metric coarse structure. Restrict to entourages
respecting the cut after m for a large set of m, measured by an ultrafilter
in a minimal subsystem of the shift. Uniform recurrence lets us redirect
short edges across a cut to nearby edges on the same side. Thus the close
pairs stay the same, while the restricted structure has no countable base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.RecurrentCuts

open QagtPartQ3

private abbrev U := Ultrafilter ℕ
private abbrev Rel := Set (ℕ × ℕ)

private def shift (p : U) (n : ℕ) : U := p.map (· + n)

private def systems : Set (Set U) :=
  {K | K.Nonempty ∧ IsClosed K ∧ ∀ p ∈ K, ∀ n, shift p n ∈ K}

private theorem minimal_system : ∃ K, Minimal (· ∈ systems) K := by
  have hu : (univ : Set U) ∈ systems :=
    ⟨⟨pure 0, trivial⟩, isClosed_univ, fun _ _ _ ↦ trivial⟩
  refine zorn_superset systems fun c hc hchain ↦ ?_
  rcases c.eq_empty_or_nonempty with rfl | hne
  · exact ⟨_, hu, by simp⟩
  have : Nonempty c := hne.to_subtype
  have hcl : ∀ V ∈ c, IsClosed V := fun _ hv ↦ (hc hv).2.1
  have hd : DirectedOn (· ⊇ ·) c := by
    intro A ha B hb
    rcases hchain.total ha hb with h | h
    · exact ⟨A, ha, Subset.rfl, h⟩
    exact ⟨B, hb, h, Subset.rfl⟩
  have hn := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
    hd (fun _ hv ↦ (hc hv).1) (fun _ hv ↦ (hcl _ hv).isCompact) hcl
  refine ⟨⋂₀ c, ⟨hn, isClosed_sInter hcl, ?_⟩, fun _ hv ↦ sInter_subset_of_mem hv⟩
  intro p hp n
  exact mem_sInter.mpr fun V hv ↦ (hc hv).2.2 p (mem_sInter.mp hp V hv) n

private def recurrent (p : U) : Prop :=
  (∀ n : ℕ, ∀ᶠ m in p, n ≤ m) ∧ ∀ S ∈ p, ∀ n : ℕ, ∃ R : ℕ, ∀ᶠ m in p,
    (∃ b ∈ S, b + n < m ∧ m ≤ b + R) ∧ (∃ b ∈ S, m + n < b ∧ b ≤ m + R)

private theorem exists_recurrent : ∃ p, recurrent p := by
  obtain ⟨K, ⟨⟨p, hp⟩, hcl, hsh⟩, hmin⟩ := minimal_system
  have hfree (r : ℕ) : ∀ᶠ m in p, r ≤ m := by
    let J := K ∩ {q : U | {m : ℕ | r ≤ m} ∈ q}
    have hj : J ∈ systems := by
      refine ⟨⟨shift p r, hsh p hp r, Eventually.of_forall (fun m ↦ Nat.le_add_left _ _)⟩,
        hcl.inter (ultrafilter_isClosed_basic _), ?_⟩
      rintro q ⟨hq, h⟩ n
      exact ⟨hsh q hq n, mem_of_superset h fun m hm ↦ hm.trans (Nat.le_add_right _ _)⟩
    exact (hmin hj inter_subset_left hp).2
  refine ⟨p, hfree, ?_⟩
  intro S hs n
  let O (i : ℕ) := {q : U | {m : ℕ | m + i ∈ S} ∈ q}
  have ho (i : ℕ) : IsOpen (O i) := ultrafilter_isOpen_basic _
  have hcov : K ⊆ ⋃ i, O i := by
    intro q hq
    by_contra h
    have hj : K \ (⋃ i, O i) ∈ systems := by
      refine ⟨⟨q, hq, h⟩, hcl.sdiff (isOpen_iUnion ho), ?_⟩
      rintro u ⟨hu, h⟩ j
      refine ⟨hsh u hu j, ?_⟩
      intro hj
      obtain ⟨i, hi⟩ := mem_iUnion.mp hj
      change {m : ℕ | m + j + i ∈ S} ∈ u at hi
      apply h
      refine mem_iUnion.mpr ⟨j + i, ?_⟩
      simpa only [O, mem_ofPred_eq, add_assoc] using hi
    have hp' : p ∈ K \ (⋃ i, O i) := hmin hj sdiff_subset hp
    exact hp'.2 (mem_iUnion.mpr ⟨0, by simpa [O] using hs⟩)
  obtain ⟨F, hf⟩ := hcl.isCompact.elim_finite_subcover O ho hcov
  let N := F.sup id
  let W := {m : ℕ | ∃ i ≤ N, m + i ∈ S}
  have hw (q : U) (hq : q ∈ K) : W ∈ q := by
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hf hq)
    exact mem_of_superset hm fun m hm ↦ ⟨i, Finset.le_sup (f := id) hi, hm⟩
  let r := N + n + 1
  let J := K ∩ ⋂ i : ℕ, {q : U | {m : ℕ | m + i - r ∈ W} ∈ q}
  have hj : J ∈ systems := by
    refine ⟨⟨shift p r, hsh p hp r, mem_iInter.mpr fun i ↦ ?_⟩,
      hcl.inter (isClosed_iInter fun _ ↦ ultrafilter_isClosed_basic _), ?_⟩
    · change {m | m + r + i - r ∈ W} ∈ p
      have h : {m | m + i ∈ W} ∈ p := hw _ (hsh p hp i)
      simpa only [Nat.add_right_comm _ r i, Nat.add_sub_cancel] using h
    rintro q ⟨hq, h⟩ j
    refine ⟨hsh _ hq j, mem_iInter.mpr fun i ↦ ?_⟩
    change {m | m + j + i - r ∈ W} ∈ q
    simp only [add_assoc]
    exact mem_iInter.mp h (j + i)
  have hl : ∀ᶠ m in p, m - r ∈ W :=
    mem_iInter.mp (hmin hj inter_subset_left hp).2 0
  have hr : ∀ᶠ m in p, m + (n + 1) ∈ W := hw _ (hsh _ hp (n + 1))
  refine ⟨r, ?_⟩
  filter_upwards [hl, hr, hfree r] with m hm hm' hmr
  obtain ⟨i, hi, h⟩ := hm
  obtain ⟨j, hj, h'⟩ := hm'
  exact ⟨⟨_, h, by omega, by omega⟩, ⟨_, h', by omega, by omega⟩⟩

private def near (n x y : ℕ) : Prop := x ≤ y + n ∧ y ≤ x + n

private def ordinary : Set Rel :=
  {E | ∃ n, ∀ x y, (x, y) ∈ E → near n x y}

private def respects (E : Rel) (m : ℕ) : Prop :=
  ∀ x y, (x, y) ∈ E → (x ≤ m ↔ y ≤ m)

private def restricted (p : U) : Set Rel :=
  {E | E ∈ ordinary ∧ ∀ᶠ m in p, respects E m}

private theorem ordinary_fin : IsFinitaryCoarseNat ordinary := by
  refine ⟨⟨⟨0, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro x y (h : x = y)
    exact ⟨h.le, h.ge⟩
  · rintro E ⟨n, hn⟩ F hf
    exact ⟨n, fun _ _ h ↦ hn _ _ (hf h)⟩
  · rintro E ⟨n, hn⟩ F ⟨k, hk⟩
    refine ⟨n + k, ?_⟩
    rintro x y (h | h)
    · obtain ⟨h₁, h₂⟩ := hn x y h
      unfold near
      omega
    obtain ⟨h₁, h₂⟩ := hk x y h
    unfold near
    omega
  · rintro E ⟨n, hn⟩
    exact ⟨n, fun x y h ↦ (hn y x h).symm⟩
  · rintro E ⟨n, hn⟩ F ⟨k, hk⟩
    refine ⟨n + k, ?_⟩
    rintro x y ⟨z, hx, hy⟩
    obtain ⟨h₁, h₂⟩ := hn x z hx
    obtain ⟨h₃, h₄⟩ := hk z y hy
    unfold near
    omega
  · intro x y
    refine ⟨x + y, ?_⟩
    rintro a b (h : (a, b) = (x, y))
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    unfold near
    omega
  rintro E ⟨n, hn⟩
  refine ⟨n + n + 1, fun x ↦ ?_⟩
  have h (S : Set ℕ) (hs : ∀ y ∈ S, near n x y) :
      S.Finite ∧ S.ncard ≤ n + n + 1 := by
    have hsub : S ⊆ Icc (x - n) (x + n) := by
      intro y hy
      obtain ⟨h₁, h₂⟩ := hs y hy
      exact ⟨by omega, h₂⟩
    refine ⟨(finite_Icc _ _).subset hsub, (ncard_le_ncard hsub (finite_Icc _ _)).trans ?_⟩
    rw [ncard_Icc_nat]
    omega
  have hr := h {y | (x, y) ∈ E} (hn x)
  exact ⟨hr.1, hr.2, h _ (fun y hy ↦ (hn y x hy).symm)⟩

private theorem ordinary_metric : IsMetrizableCoarseNat ordinary := by
  let D (n : ℕ) : Rel := {p | near n p.1 p.2}
  refine ⟨range D, ?_, countable_range _, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨n, fun _ _ h ↦ h⟩
  rintro E ⟨n, hn⟩
  exact ⟨_, mem_range_self n, fun _ h ↦ hn _ _ h⟩

private theorem restricted_fin {p : U} (hp : recurrent p) :
    IsFinitaryCoarseNat (restricted p) := by
  obtain ⟨⟨hd, hs, hu, hi, hc, hz⟩, hf⟩ := ordinary_fin
  refine ⟨⟨⟨hd, Eventually.of_forall ?_⟩, ?_, ?_, ?_, ?_, ?_⟩, fun _ h ↦ hf _ h.1⟩
  · rintro m x y (h : x = y)
    rw [h]
  · rintro E ⟨he, h⟩ F hsub
    exact ⟨hs E he F hsub, h.mono fun m hm _ _ hf ↦ hm _ _ (hsub hf)⟩
  · rintro E ⟨he, h⟩ F ⟨hf, k⟩
    refine ⟨hu E he F hf, ?_⟩
    filter_upwards [h, k] with m hm km
    exact fun x y h ↦ h.elim (hm x y) (km x y)
  · rintro E ⟨he, h⟩
    exact ⟨hi E he, h.mono fun m hm x y h ↦ (hm y x h).symm⟩
  · rintro E ⟨he, h⟩ F ⟨hf, k⟩
    refine ⟨hc E he F hf, ?_⟩
    filter_upwards [h, k] with m hm km
    rintro x y ⟨z, hx, hy⟩
    exact (hm x z hx).trans (km z y hy)
  intro x y
  refine ⟨hz x y, ?_⟩
  filter_upwards [hp.1 x, hp.1 y] with m hx hy
  rintro a b (h : (a, b) = (x, y))
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
  exact iff_of_true hx hy

private theorem not_metric {p : U} (hp : recurrent p) :
    ¬ IsMetrizableCoarseNat (restricted p) := by
  rintro ⟨𝓑, hs, hc, hb⟩
  obtain ⟨E, he, _⟩ := hb _ (restricted_fin hp).1.1
  obtain ⟨F, rfl⟩ := hc.exists_eq_range ⟨E, he⟩
  have hbase (S : Set ℕ) (hS : S ∈ p) : ∃ i, ∀ m, respects (F i) m → m ∈ S := by
    let R : Rel := {q | q.1 ∉ S ∧ q.2 = q.1 + 1}
    have hr : R ∈ restricted p := by
      refine ⟨⟨1, ?_⟩, ?_⟩
      · rintro x y ⟨_, (h : y = x + 1)⟩
        unfold near
        omega
      filter_upwards [show ∀ᶠ m in p, m ∈ S from hS] with m hm
      rintro a b ⟨ha, (h : b = a + 1)⟩
      have : a ≠ m := fun h ↦ ha (h.symm ▸ hm)
      omega
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hb R hr
    refine ⟨i, fun m h ↦ ?_⟩
    by_contra hm
    exact (Nat.not_succ_le_self m) ((h m (m + 1) (hi ⟨hm, rfl⟩)).mp le_rfl)
  have hstep (n r : ℕ) : ∃ m, r < m ∧ respects (F (n / 2)) m :=
    ((hp.1 (r + 1)).and (hs (mem_range_self (n / 2))).2).exists
  choose next hn using hstep
  let f (n : ℕ) : ℕ := Nat.rec 0 next n
  have hmono : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ (hn n (f n)).1
  let A := range fun i ↦ f (2 * i + 1)
  rcases p.mem_or_compl_mem A with ha | ha
  · obtain ⟨i, hi⟩ := hbase A ha
    have hr := (hn (2 * i + 1) (f (2 * i + 1))).2
    rw [show (2 * i + 1) / 2 = i by omega] at hr
    obtain ⟨j, hj⟩ := hi (f (2 * i + 1 + 1)) hr
    have : 2 * j + 1 = 2 * i + 1 + 1 := hmono.injective hj
    omega
  obtain ⟨i, hi⟩ := hbase Aᶜ ha
  have hr := (hn (2 * i) (f (2 * i))).2
  rw [show 2 * i / 2 = i by omega] at hr
  exact hi (f (2 * i + 1)) hr ⟨i, rfl⟩

private theorem returns {p : U} (hp : recurrent p) (B : Set ℕ) (n : ℕ) :
    ∃ R, n ≤ R ∧ ∀ᶠ m in p, (∃ b ∈ B, near n m b) →
      (∃ b ∈ B, b ≤ m ∧ m ≤ b + R) ∧ (∃ b ∈ B, m < b ∧ b ≤ m + R) := by
  let S := {m | ∃ b ∈ B, near n m b}
  rcases p.mem_or_compl_mem S with h | h
  · obtain ⟨R, hr⟩ := hp.2 S h n
    refine ⟨R + n, by omega, ?_⟩
    filter_upwards [hr] with m hm
    obtain ⟨⟨a, ⟨b, hb, h₁, h₂⟩, h₃, h₄⟩, ⟨c, ⟨d, hd, h₅, h₆⟩, h₇, h₈⟩⟩ := hm
    exact fun _ ↦ ⟨⟨b, hb, by omega, by omega⟩, ⟨d, hd, by omega, by omega⟩⟩
  refine ⟨n, le_rfl, ?_⟩
  filter_upwards [show ∀ᶠ m in p, m ∉ S from h] with m hm
  exact fun h ↦ (hm h).elim

private theorem spaced (p : U) (R : ℕ) :
    ∃ M ∈ p, ∀ m ∈ M, ∀ k ∈ M, m = k ∨ m + R < k ∨ k + R < m := by
  have ht : ∀ᶠ m in p, ∃ t ∈ Iio (R + 1), m % (R + 1) = t :=
    Eventually.of_forall fun m ↦ ⟨_, Nat.mod_lt m (Nat.succ_pos _), rfl⟩
  obtain ⟨t, _, h⟩ := (Ultrafilter.eventually_exists_mem_iff (finite_Iio _)).mp ht
  refine ⟨{m | m % (R + 1) = t}, h, ?_⟩
  intro m hm k hk
  by_cases h : m + R < k ∨ k + R < m
  · exact Or.inr h
  have heq : m ≡ k [MOD R + 1] := Eq.trans hm (Eq.symm hk)
  exact Or.inl (heq.eq_of_abs_lt (abs_lt.mpr ⟨by omega, by omega⟩))

/-- Redirect every short edge starting in B to avoid the selected cuts. -/
private theorem redirect {p : U} (hp : recurrent p) (B : Set ℕ) (n : ℕ) :
    ∃ E ∈ restricted p, ∀ x, (∃ b ∈ B, near n x b) → ∃ b ∈ B, (b, x) ∈ E := by
  obtain ⟨R, hn, hr⟩ := returns hp B n
  obtain ⟨M, hm, hs⟩ := spaced p R
  let L := {m ∈ M | (∃ b ∈ B, near n m b) →
    (∃ b ∈ B, b ≤ m ∧ m ≤ b + R) ∧ (∃ b ∈ B, m < b ∧ b ≤ m + R)}
  have hl : L ∈ p := inter_mem hm hr
  let E : Rel := {q | near (n + R) q.1 q.2 ∧ ∀ m ∈ L, (q.1 ≤ m ↔ q.2 ≤ m)}
  refine ⟨E, ⟨⟨n + R, fun _ _ h ↦ h.1⟩, ?_⟩, ?_⟩
  · filter_upwards [show ∀ᶠ m in p, m ∈ L from hl] with m h
    exact fun a b hab ↦ hab.2 m h
  rintro x ⟨b, hb, hx, hx'⟩
  by_cases h : ∀ m ∈ L, b ≤ m ↔ x ≤ m
  · exact ⟨b, hb, ⟨by unfold near; dsimp; omega, h⟩⟩
  push Not at h
  obtain ⟨m, hm, hcut⟩ := h
  have hnear : near n m b := by unfold near; omega
  obtain ⟨⟨c, hc, hc₁, hc₂⟩, ⟨d, hd, hd₁, hd₂⟩⟩ := hm.2 ⟨b, hb, hnear⟩
  obtain ⟨a, ha, ha₁, ha₂, heq⟩ :
      ∃ a ∈ B, m ≤ a + R ∧ a ≤ m + R ∧ (a ≤ m ↔ x ≤ m) := by
    by_cases h : x ≤ m
    · exact ⟨c, hc, hc₂, by omega, iff_of_true hc₁ h⟩
    exact ⟨d, hd, by omega, hd₂, iff_of_false (by omega) h⟩
  refine ⟨a, ha, ?_, ?_⟩
  · change near (n + R) a x
    unfold near
    omega
  intro k hk
  change a ≤ k ↔ x ≤ k
  rcases hs m hm.1 k hk.1 with rfl | hl | hr
  · exact heq
  · omega
  omega

private theorem same {p : U} (hp : recurrent p) :
    AreDeltaEquivCoarseNat (restricted p) ordinary := by
  intro A B
  constructor
  · rintro ⟨E, he, h⟩
    exact ⟨E, he.1, h⟩
  rintro ⟨E, ⟨n, hn⟩, ha, hb⟩
  obtain ⟨F, hf, h₁⟩ := redirect hp B n
  obtain ⟨G, hg, h₂⟩ := redirect hp A n
  refine ⟨_, (restricted_fin hp).1.2.2.1 F hf G hg, ?_, ?_⟩
  · intro a h
    obtain ⟨b, hb, he⟩ := ha a h
    obtain ⟨b', hb', hf⟩ := h₁ a ⟨b, hb, (hn b a he).symm⟩
    exact ⟨b', hb', Or.inl hf⟩
  intro b h
  obtain ⟨a, ha, he⟩ := hb b h
  obtain ⟨a', ha', hg⟩ := h₂ b ⟨a, ha, (hn a b he).symm⟩
  exact ⟨a', ha', Or.inr hg⟩

/-- TBE-OP-3398. Metrizability is not determined by the close pairs. -/
public theorem disproved : ¬ BanakhProtasovDeltaEquivPreservesMetrizability := by
  obtain ⟨p, hp⟩ := exists_recurrent
  exact fun h ↦ not_metric hp (h _ _ (restricted_fin hp) ordinary_fin (same hp) ordinary_metric)

end TopologyByExample.OpenProblems.Resolved.RecurrentCuts
