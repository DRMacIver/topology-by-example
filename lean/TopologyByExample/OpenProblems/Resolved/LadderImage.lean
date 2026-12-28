/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Theorems.DiamondLadders
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A height-three obstruction to finite-valued upper semicontinuous images

Diamond supplies a system of ladders meeting any countable list of uncountable
sets simultaneously. On compactifying the associated Ψ-space, their compact
blocks obstruct a countable network for any cover by finite sets. This gives
a consistent counterexample to the unconditional statement of TBE-OP-3073.

The example is due to W. Kubiś, O. Okunev and P. Szeptycki.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Order Filter Topology TopologicalSpace Cardinal
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Resolved.LadderImage

open OrdinalCombinatorics Opit2Ch01To17
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

private theorem card : #Ω₁ = ℵ₁ := by
  rw [RudinDowker.cardinal_index]
  simp

private structure Meeting where
  step : LimitStage → ℕ → Ω₁
  below : ∀ a n, step a n < a.val
  high : ∀ a t, t < a.val → ∀ᶠ n in atTop, t < step a n
  meet : ∀ N : ℕ → Set Ω₁, (∀ n, ¬(N n).Countable) →
    ∀ b : Ω₁, ∃ a : LimitStage, b < a.val ∧ ∀ n, step a n ∈ N n

private theorem system_of_diamond (h : Diamond) : Nonempty Meeting := by
  classical
  obtain ⟨d⟩ := h
  obtain ⟨e⟩ : #(Ω₁ × ℕ) ≤ #Ω₁ := by
    rw [mk_prod, mk_nat, card, lift_id, lift_id, mul_aleph0_eq (aleph0_le_aleph _)]
  let L (a : LimitStage) := Classical.choice (exists_ladder a)
  let P (a : LimitStage) (n : ℕ) (x : Ω₁) :=
    (L a).point n ≤ x ∧ x < a.val ∧ e (x, n) ∈ d.guess a
  have hex (a : LimitStage) (n : ℕ) : ∃ x, ((L a).point n ≤ x ∧ x < a.val) ∧
      ((∃ y, P a n y) → P a n x) := by
    by_cases hp : ∃ y, P a n y
    · obtain ⟨y, h₁, h₂, h₃⟩ := hp
      exact ⟨y, ⟨h₁, h₂⟩, fun _ ↦ ⟨h₁, h₂, h₃⟩⟩
    · exact ⟨_, ⟨le_rfl, (L a).below n⟩, fun hh ↦ (hp hh).elim⟩
  choose f hf using hex
  refine ⟨⟨f, fun a n ↦ (hf a n).1.2, ?_, ?_⟩⟩
  · intro a t ht
    obtain ⟨k, hk⟩ := (L a).cofinal t ht
    exact (eventually_ge_atTop k).mono fun n hn ↦
      hk.trans_le (((L a).strictMono.monotone hn).trans (hf a n).1.1)
  intro N hN b
  choose g hg using fun (t : Ω₁) (n : ℕ) ↦ isCofinal_of_uncountable (hN n) t
  let A := e '' {p : Ω₁ × ℕ | p.1 ∈ N p.2}
  choose u hu using fun t : Ω₁ ↦ exists_bound_of_countable
    ((countable_range (g t)).union (countable_range fun n ↦ e (g t n, n)))
  have hcf : Order.cof Ω₁ ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using aleph0_lt_aleph_one.ne'
  have hC : IsClub {a : Ω₁ | ∀ t < a, u t < a} :=
    IsClub.diag hcf fun t ↦ isClub_Ioi (u t)
  obtain ⟨a, ha, hlim, hc, hb⟩ := d.stationary A
    (isClub_limitStages.inter hcf (hC.inter hcf (isClub_Ioi b)))
  let i : LimitStage := ⟨a, hlim⟩
  refine ⟨i, hb, fun n ↦ ?_⟩
  let t := (L i).point n
  have hup := (hu t).trans (Iio_subset_Iio (hc t ((L i).below n)).le)
  have hp : P i n (g t n) := by
    refine ⟨(hg t n).2, hup (Or.inl (mem_range_self n)), ?_⟩
    change e _ ∈ d.guess a
    rw [ha]
    exact ⟨mem_image_of_mem e (show (g t n, n) ∈ _ from (hg t n).1),
      hup (Or.inr (mem_range_self n))⟩
  have hx : e (f i n, n) ∈ d.guess a := ((hf i n).2 ⟨_, hp⟩).2.2
  rw [ha] at hx
  obtain ⟨q, hq, hq'⟩ := hx.1
  obtain rfl := e.injective hq'
  exact hq

private def Space (_ : Meeting) := Ω₁ ⊕ LimitStage

namespace Meeting

variable (s : Meeting)

private def pt (x : Ω₁) : Space s := Sum.inl x
private def lim (a : LimitStage) : Space s := Sum.inr a
private def seq (a : LimitStage) (n : ℕ) : Space s := s.pt (s.step a n)

private instance : TopologicalSpace (Space s) where
  IsOpen U := ∀ a, s.lim a ∈ U → ∀ᶠ n in atTop, s.seq a n ∈ U
  isOpen_univ _ _ := Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hU hV a h := (hU a h.1).and (hV a h.2)
  isOpen_sUnion C hC a h := by
    obtain ⟨U, hU, ha⟩ := h
    exact (hC U hU a ha).mono fun _ hn ↦ mem_sUnion_of_mem hn hU

private def block (a : LimitStage) : Set (Space s) := insert (s.lim a) (range (s.seq a))

private theorem open_pt (x : Ω₁) : IsOpen ({s.pt x} : Set (Space s)) := by
  intro a ha
  exact (Sum.inr_ne_inl ha).elim

private theorem closed_pt (x : Ω₁) : IsClosed ({s.pt x} : Set (Space s)) := by
  apply isOpen_compl_iff.mp
  intro a _
  by_cases h : x < a.val
  · exact (s.high a x h).mono fun _ hn he ↦ hn.ne' (Sum.inl.inj he)
  · exact Eventually.of_forall fun n he ↦ h ((Sum.inl.inj he : s.step a n = x) ▸ s.below a n)

private theorem open_block (a : LimitStage) : IsOpen (s.block a) := by
  rintro b (h | ⟨n, hn⟩)
  · obtain rfl := Sum.inr.inj h
    exact Eventually.of_forall fun n ↦ Or.inr (mem_range_self n)
  · exact (Sum.inl_ne_inr hn).elim

private theorem closed_block (a : LimitStage) : IsClosed (s.block a) := by
  apply isOpen_compl_iff.mp
  intro b hb
  have hne : b.val ≠ a.val := fun h ↦ hb (Or.inl (congrArg s.lim (Subtype.ext h)))
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨k, hk⟩ := eventually_atTop.1 (s.high a b.val h)
    have ha : (range fun i : Fin k ↦ s.step a i).Finite := finite_range _
    have H : IsOpen (⋂ x ∈ range (fun i : Fin k ↦ s.step a i), ({s.pt x} : Set (Space s))ᶜ) :=
      ha.isOpen_biInter fun x _ ↦ (s.closed_pt x).isOpen_compl
    have H' := H b (mem_iInter₂.mpr fun _ _ e ↦ Sum.inr_ne_inl e)
    refine H'.mono fun n hn hmem ↦ ?_
    rcases hmem with e | ⟨m, hm⟩
    · exact Sum.inl_ne_inr e
    · by_cases hmk : m < k
      · exact (mem_iInter₂.mp hn _ (mem_range_self (⟨m, hmk⟩ : Fin k))) hm.symm
      · exact (hk m (le_of_not_gt hmk)).not_ge
          ((Sum.inl.inj hm : s.step a m = s.step b n).symm ▸ (s.below b n).le)
  · refine (s.high b a.val h).mono fun n hn hmem ↦ ?_
    rcases hmem with e | ⟨m, hm⟩
    · exact Sum.inl_ne_inr e
    · exact hn.not_ge ((Sum.inl.inj hm : s.step a m = s.step b n) ▸ (s.below a m).le)

private instance : T2Space (Space s) where
  t2 x y h := by
    suffices ∃ U, IsClopen U ∧ x ∈ U ∧ y ∉ U by
      obtain ⟨U, hU, hx, hy⟩ := this
      exact ⟨U, Uᶜ, hU.2, hU.1.isOpen_compl, hx, hy, disjoint_compl_right⟩
    cases x with
    | inl x => exact ⟨_, ⟨s.closed_pt x, s.open_pt x⟩, rfl, fun e ↦ h (Eq.symm e)⟩
    | inr a =>
      cases y with
      | inl y => exact ⟨_, (show IsClopen _ from ⟨s.closed_pt y, s.open_pt y⟩).compl,
          fun e ↦ h e, fun he ↦ he rfl⟩
      | inr b =>
        refine ⟨_, ⟨s.closed_block a, s.open_block a⟩, Or.inl rfl, ?_⟩
        rintro (e | ⟨n, hn⟩)
        · exact h (Eq.symm e)
        · exact Sum.inl_ne_inr hn

private theorem compact_block (a : LimitStage) : IsCompact (s.block a) := by
  have h : Tendsto (s.seq a) atTop (𝓝 (s.lim a)) := by
    rw [tendsto_nhds]
    exact fun _ hu ha ↦ hu a ha
  exact h.isCompact_insert_range

private instance : WeaklyLocallyCompactSpace (Space s) where
  exists_compact_mem_nhds x := by
    cases x with
    | inl x => exact ⟨_, isCompact_singleton, (s.open_pt x).mem_nhds rfl⟩
    | inr a => exact ⟨_, s.compact_block a, (s.open_block a).mem_nhds (Or.inl rfl)⟩


private theorem size : #(OnePoint (Space s)) = ℵ₁ := by
  change #(Option (Ω₁ ⊕ LimitStage)) = ℵ₁
  rw [mk_option, mk_sum, lift_id, lift_id, card,
    add_eq_left (aleph0_le_aleph _) ((mk_le_of_injective
      (Subtype.val_injective (p := fun x : Ω₁ ↦ IsSuccLimit x))).trans_eq card),
    add_one_eq (aleph0_le_aleph _)]

private theorem height :
    relDerivedSet (relDerivedSet (relDerivedSet (univ : Set (OnePoint (Space s))))) = ∅ := by
  have h₁ (x : Ω₁) : (↑(s.pt x) : OnePoint (Space s)) ∉ relDerivedSet univ := by
    have hx := OnePoint.isOpen_image_coe.mpr (s.open_pt x)
    rw [Set.image_singleton] at hx
    intro h
    obtain ⟨y, ⟨hy, -⟩, hy'⟩ := accPt_iff_nhds.mp h.1 _ (hx.mem_nhds rfl)
    exact hy' hy
  have h₂ (x : OnePoint (Space s)) (h : x ∈ relDerivedSet (relDerivedSet univ)) : x = ∞ := by
    induction x using OnePoint.rec with
    | infty => rfl
    | coe y =>
      cases y with
      | inl y => exact (h₁ y h.2).elim
      | inr a =>
        have hx := OnePoint.isOpen_image_coe.mpr (s.open_block a)
        obtain ⟨z, ⟨⟨w, hw, rfl⟩, hz⟩, hz'⟩ := accPt_iff_nhds.mp h.1 _
          (hx.mem_nhds ⟨_, Or.inl rfl, rfl⟩)
        rcases hw with rfl | ⟨m, rfl⟩
        · exact (hz' rfl).elim
        · exact (h₁ _ hz).elim
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨y, ⟨-, hy⟩, hy'⟩ := accPt_iff_nhds.mp hx.1 _ univ_mem
  exact hy' ((h₂ _ hy).trans (h₂ _ hx.2).symm)

private theorem scattered : ScatteredSpace (OnePoint (Space s)) := by
  refine ⟨fun A hA ↦ ?_⟩
  have h : A ⊆ relDerivedSet A := fun x hx ↦ ⟨hA x hx, hx⟩
  exact subset_empty_iff.mp (s.height ▸
    h.trans (relDerivedSet.monotone (h.trans (relDerivedSet.monotone
      (h.trans (relDerivedSet.monotone (subset_univ A)))))))

private theorem not_image (k : ℕ) : ¬ IsLSigmaLeFin (OnePoint (Space s)) k := by
  classical
  rintro ⟨M, t, ht, Φ, hcov, hfin, husc⟩
  let e : Ω₁ → OnePoint (Space s) := fun x ↦ ↑(s.pt x)
  let p : LimitStage → OnePoint (Space s) := fun a ↦ ↑(s.lim a)
  let N (U : Set M) := {x : Ω₁ | ∃ m ∈ U, e x ∈ Φ m}
  let B := {U ∈ countableBasis M | (N U).Countable}
  have hB : B.Countable := (countable_countableBasis M).mono (sep_subset _ _)
  obtain ⟨x, hx⟩ := exists_bound_of_countable (hB.biUnion fun U hU ↦ hU.2)
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ (e x) : e x ∈ ⋃ m, Φ m)
  let C := {U ∈ countableBasis M | m ∈ U}
  have hC : C.Countable := (countable_countableBasis M).mono (sep_subset _ _)
  have hC' : C.Nonempty := by
    obtain ⟨U, hU, hmU, -⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open
      (mem_univ m) isOpen_univ
    exact ⟨U, hU, hmU⟩
  obtain ⟨V, hV⟩ := hC.exists_surjective hC'
  have he : Function.Injective e := fun _ _ h ↦ Sum.inl.inj (OnePoint.coe_injective h)
  have hp : Function.Injective p := fun _ _ h ↦ Sum.inr.inj (OnePoint.coe_injective h)
  have hN (n : ℕ) : ¬ (N (V n) \ (e ⁻¹' Φ m)).Countable := by
    intro hc
    have hc' : (N (V n)).Countable :=
      (hc.union (((hfin m).2.1.preimage he.injOn).countable)).mono
        (fun y hy ↦ or_iff_not_imp_right.mpr fun h ↦ ⟨hy, h⟩)
    exact lt_irrefl x (hx (mem_biUnion ⟨(V n).property.1, hc'⟩ ⟨m, (V n).property.2, hm⟩))
  obtain ⟨b, hb⟩ := exists_bound_of_countable
    ((((hfin m).2.1.preimage hp.injOn).image Subtype.val).countable)
  obtain ⟨a, ha, h⟩ := s.meet _ hN b
  let K := OnePoint.some '' s.block a
  have hK : IsClosed K := ((s.compact_block a).image OnePoint.continuous_coe).isClosed
  have hdis : Φ m ⊆ Kᶜ := by
    rintro y hy ⟨z, hza, rfl⟩
    rcases hza with e | ⟨n, rfl⟩
    · subst z
      exact (not_lt_of_ge ha.le) (hb (mem_image_of_mem Subtype.val (show a ∈ p ⁻¹' Φ m from hy)))
    · exact (h n).2 hy
  obtain ⟨U, hU, hmU, hsub⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open
    (show m ∈ {z | Φ z ⊆ Kᶜ} from hdis) (husc Kᶜ hK.isOpen_compl)
  obtain ⟨n, hn⟩ := hV ⟨U, hU, hmU⟩
  obtain ⟨w, hw, hw'⟩ := (h n).1
  rw [hn] at hw
  exact hsub hw hw' ⟨s.seq a n, Or.inr (mem_range_self n), rfl⟩

end Meeting

/-- Under diamond a compact scattered space of height at most three and size
`ℵ₁` has no such parametrization, even with an arbitrary fixed finite bound. -/
public theorem op3073 (h : Diamond) : ¬ OkunevMaOmegaOneScatteredCompactHeightNLSigma := by
  obtain ⟨s⟩ := system_of_diamond h
  intro H
  refine s.not_image 4 (H 3 _ inferInstance inferInstance s.scattered s.size ?_)
  change iteratedDerivedSet _ (((0 : Ordinal.{0}) + 1) + 1 + 1) = ∅
  rw [iteratedDerivedSet_succ, iteratedDerivedSet_succ, iteratedDerivedSet_succ,
    iteratedDerivedSet_zero, s.height]

end TopologyByExample.OpenProblems.Resolved.LadderImage
