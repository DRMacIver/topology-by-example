/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.OpenProblems.Resolved.ConeSystem
import TopologyByExample.OpenProblems.Resolved.CoherentFinite

/-!
# Extending countable cone systems under CH

Assume CH. Every countable cone system can be extended by `ℵ₁` new points to a cone system in which
every infinite set whose ranks converge to `ε` from below has infinitely many points in the cone of
some point of rank `ε + 1`. The new points are added one by one, and all countable sets are treated.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Codex (OpenAI's AI model) separated the reusable insertion and
completion steps under the direction of David R. MacIver.
-/


public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ConeSystem

namespace Recursion

variable {T : Type}

/-- The points: the points of the given system and the new points. -/
abbrev Pt (T : Type) : Type := T ⊕ OmegaOne

/-- The data of a new point: the older points whose cones contain it, its cone and its rank. -/
abbrev Datum (T : Type) : Type 1 := Set (Pt T) × Set (Pt T) × Ordinal.{0}

/-- The relation given by the data. -/
def rel (B : T → T → Prop) (D : OmegaOne → Datum T) : Pt T → Pt T → Prop
  | .inl a, .inl b => B a b
  | .inl a, .inr ξ => .inl a ∈ (D ξ).2.1
  | .inr ξ, .inl b => .inl b ∈ (D ξ).1
  | .inr η, .inr ξ => η = ξ ∨ (η < ξ ∧ .inr η ∈ (D ξ).2.1) ∨ (ξ < η ∧ .inr ξ ∈ (D η).1)

/-- The rank given by the data. -/
def rank (ρ : T → Ordinal.{0}) (D : OmegaOne → Datum T) : Pt T → Ordinal.{0}
  | .inl a => ρ a
  | .inr ξ => (D ξ).2.2

/-- The given points and the new points with an index in `J`. -/
def part (T : Type) (J : Set OmegaOne) : Set (Pt T) := range Sum.inl ∪ Sum.inr '' J

theorem inl_mem_part {J : Set OmegaOne} (a : T) : (.inl a : Pt T) ∈ part T J :=
  Or.inl (mem_range_self a)

theorem inr_mem_part {J : Set OmegaOne} {ξ : OmegaOne} : (.inr ξ : Pt T) ∈ part T J ↔ ξ ∈ J := by
  constructor
  · rintro (⟨a, ha⟩ | ⟨η, hη, h⟩)
    · cases ha
    · exact Sum.inr_injective h ▸ hη
  · exact fun h ↦ Or.inr (mem_image_of_mem _ h)

theorem part_mono {I J : Set OmegaOne} (h : I ⊆ J) : part T I ⊆ part T J :=
  union_subset_union_right _ (image_mono h)

theorem part_Iic (ξ : OmegaOne) : part T (Iic ξ) = insert (.inr ξ) (part T (Iio ξ)) := by
  ext (a | η)
  · exact iff_of_true (inl_mem_part a) (Or.inr (inl_mem_part a))
  · rw [mem_insert_iff, inr_mem_part, inr_mem_part, mem_Iic, mem_Iio, le_iff_eq_or_lt]
    exact or_congr_left Sum.inr_injective.eq_iff.symm

variable {B : T → T → Prop} {ρ : T → Ordinal.{0}} {D D' : OmegaOne → Datum T}

theorem rel_congr {J : Set OmegaOne} (h : ∀ c ∈ J, D c = D' c) {y p : Pt T} (hy : y ∈ part T J)
    (hp : p ∈ part T J) : rel B D y p ↔ rel B D' y p := by
  rcases y with a | η <;> rcases p with b | ξ
  · exact Iff.rfl
  · simp only [rel, h ξ (inr_mem_part.1 hp)]
  · simp only [rel, h η (inr_mem_part.1 hy)]
  · simp only [rel, h ξ (inr_mem_part.1 hp), h η (inr_mem_part.1 hy)]

theorem rank_congr {J : Set OmegaOne} (h : ∀ c ∈ J, D c = D' c) {y : Pt T} (hy : y ∈ part T J) :
    rank ρ D y = rank ρ D' y := by
  rcases y with a | η
  · rfl
  · simp only [rank, h η (inr_mem_part.1 hy)]

theorem rankLim_congr {J : Set OmegaOne} (h : ∀ c ∈ J, D c = D' c) {S : Set (Pt T)}
    (hS : S ⊆ part T J) {ε : Ordinal.{0}} (hl : RankLim (rank ρ D) S ε) :
    RankLim (rank ρ D') S ε := by
  refine ⟨hl.1, fun y hy ↦ rank_congr h (hS hy) ▸ hl.2.1 y hy, fun γ hγ ↦
    (hl.2.2 γ hγ).subset fun y hy ↦ ⟨hy.1, ?_⟩⟩
  rw [rank_congr h (hS hy.1)]
  exact hy.2

/-- The set `S` has a limit of the right rank. -/
def Hit (B : T → T → Prop) (ρ : T → Ordinal.{0}) (D : OmegaOne → Datum T) (X S : Set (Pt T)) :
    Prop :=
  ∀ ε, RankLim (rank ρ D) S ε →
    ∃ z ∈ X, rank ρ D z = ε + 1 ∧ {y ∈ S | rel B D y z}.Infinite

/-- The properties of the data up to `ξ`. -/
structure Good (B : T → T → Prop) (ρ : T → Ordinal.{0}) (S : OmegaOne → Set (Pt T))
    (D : OmegaOne → Datum T) (ξ : OmegaOne) : Prop where
  cones : Cones (part T (Iic ξ)) (rel B D) (rank ρ D)
  retract : ∃ x ∈ part T (Iio ξ), ∀ p ∈ part T (Iio ξ), (rel B D (.inr ξ) p ↔ rel B D x p)
  hit : S ξ ⊆ part T (Iio ξ) → Hit B ρ D (part T (Iic ξ)) (S ξ)

theorem Good.congr {S : OmegaOne → Set (Pt T)} {ξ : OmegaOne} (h : ∀ c ≤ ξ, D c = D' c)
    (hD : Good B ρ S D ξ) : Good B ρ S D' ξ := by
  have hsub : part T (Iio ξ) ⊆ part T (Iic ξ) := part_mono Iio_subset_Iic_self
  have hξ : (.inr ξ : Pt T) ∈ part T (Iic ξ) := inr_mem_part.2 self_mem_Iic
  have h' : ∀ c ∈ Iic ξ, D c = D' c := h
  refine ⟨?_, ?_, fun hS ε hε ↦ ?_⟩
  · rw [← image_id (part T (Iic ξ))]
    exact hD.cones.map (injOn_id _) (fun y hy p hp ↦ (rel_congr h' hy hp).symm)
      fun y hy ↦ (rank_congr h' hy).symm
  · obtain ⟨x, hx, hxp⟩ := hD.retract
    refine ⟨x, hx, fun p hp ↦ ?_⟩
    rw [← rel_congr h' hξ (hsub hp), ← rel_congr h' (hsub hx) (hsub hp)]
    exact hxp p hp
  · obtain ⟨z, hz, hzε, hinf⟩ := hD.hit hS ε (rankLim_congr (fun c hc ↦ (h' c hc).symm)
      (hS.trans hsub) hε)
    refine ⟨z, hz, (rank_congr h' hz) ▸ hzε, hinf.mono ?_⟩
    exact fun y hy ↦ ⟨hy.1, (rel_congr h' (hsub (hS hy.1)) hz).1 hy.2⟩

/-- The union of the systems. -/
theorem cones_part (hB : Cones (univ : Set T) B ρ) {S : OmegaOne → Set (Pt T)} {J : Set OmegaOne}
    (hJ : ∀ c ∈ J, ∀ d ≤ c, d ∈ J) (h : ∀ c ∈ J, Good B ρ S D c) :
    Cones (part T J) (rel B D) (rank ρ D) := by
  have hbase : Cones (range Sum.inl) (rel B D) (rank ρ D) := by
    rw [← image_univ]
    exact hB.map Sum.inl_injective.injOn (fun _ _ _ _ ↦ Iff.rfl) fun _ _ ↦ rfl
  -- the retractions
  have hret (A : Set (Pt T)) (hA0 : range Sum.inl ⊆ A)
      (hA : ∀ c ∈ J, .inr c ∉ A → A ⊆ part T (Iio c)) :
      ∀ y ∈ part T J, ∃ y' ∈ A, ∀ r ∈ A, (rel B D y r ↔ rel B D y' r) := by
    have key (c : OmegaOne) : c ∈ J → ∃ y' ∈ A, ∀ r ∈ A, (rel B D (.inr c) r ↔ rel B D y' r) := by
      induction c using (wellFounded_lt (α := OmegaOne)).induction with
      | _ c ih =>
        intro hc
        by_cases hcA : (.inr c : Pt T) ∈ A
        · exact ⟨_, hcA, fun _ _ ↦ Iff.rfl⟩
        obtain ⟨x, hx, hxr⟩ := (h c hc).retract
        rcases x with a | d
        · exact ⟨_, hA0 (mem_range_self a), fun r hr ↦ hxr r (hA c hc hcA hr)⟩
        · have hd : d < c := inr_mem_part.1 hx
          obtain ⟨y', hy', hyr⟩ := ih d hd (hJ c hc d hd.le)
          exact ⟨y', hy', fun r hr ↦ (hxr r (hA c hc hcA hr)).trans (hyr r hr)⟩
    rintro (a | c) hy
    exacts [⟨_, hA0 (mem_range_self a), fun _ _ ↦ Iff.rfl⟩, key c (inr_mem_part.1 hy)]
  refine Cones.of_retract (𝒜 := insert (range Sum.inl) ((fun c ↦ part T (Iic c)) '' J)) ?_ ?_ ?_
  · rintro _ (rfl | ⟨c, hc, rfl⟩)
    · exact ⟨hbase, subset_union_left, hret _ Subset.rfl fun c _ _ ↦ subset_union_left⟩
    · refine ⟨(h c hc).cones, part_mono fun d hd ↦ hJ c hc d hd, hret _ subset_union_left ?_⟩
      intro d hd hdc
      rw [inr_mem_part, mem_Iic, not_le] at hdc
      exact part_mono fun e he ↦ (mem_Iic.1 he).trans_lt hdc
  · rintro (a | c) hp (b | d) hq
    · exact ⟨_, mem_insert _ _, mem_range_self a, mem_range_self b⟩
    · exact ⟨_, Or.inr (mem_image_of_mem _ (inr_mem_part.1 hq)), inl_mem_part a,
        inr_mem_part.2 self_mem_Iic⟩
    · exact ⟨_, Or.inr (mem_image_of_mem _ (inr_mem_part.1 hp)), inr_mem_part.2 self_mem_Iic,
        inl_mem_part b⟩
    · rcases le_total c d with hcd | hcd
      · exact ⟨_, Or.inr (mem_image_of_mem _ (inr_mem_part.1 hq)), inr_mem_part.2 hcd,
          inr_mem_part.2 self_mem_Iic⟩
      · exact ⟨_, Or.inr (mem_image_of_mem _ (inr_mem_part.1 hp)), inr_mem_part.2 self_mem_Iic,
          inr_mem_part.2 hcd⟩
  · obtain ⟨t, -⟩ := hB.top
    exact ⟨_, inl_mem_part t⟩

/-- Install an admissible point while retaining its cone and rank in the data. -/
theorem exists_datum_for {ξ : OmegaOne} {S : OmegaOne → Set (Pt T)}
    (hX : Cones (part T (Iio ξ)) (rel B D) (rank ρ D)) {x W μ}
    (ha : Adm (part T (Iio ξ)) (rel B D) (rank ρ D) x W μ)
    (hhit : S ξ ⊆ part T (Iio ξ) → ∀ ε, RankLim (rank ρ D) (S ξ) ε →
      (∃ z ∈ part T (Iio ξ), rank ρ D z = ε + 1 ∧ {y ∈ S ξ | rel B D y z}.Infinite) ∨
        μ = ε + 1 ∧ (S ξ ∩ W).Infinite) :
    ∃ t, Good B ρ S (Function.update D ξ t) ξ ∧ t.2 = (W, μ) := by
  classical
  let t : Datum T := ({p ∈ part T (Iio ξ) | rel B D x p}, W, μ)
  refine ⟨t, ?_, rfl⟩
  let D' := Function.update D ξ t
  have hD' : ∀ c ∈ Iio ξ, D c = D' c := fun c hc ↦ (Function.update_of_ne (ne_of_lt hc) _ _).symm
  have hξ : D' ξ = t := Function.update_self _ _ _
  have hnew : (.inr ξ : Pt T) ∉ part T (Iio ξ) := fun h ↦ lt_irrefl ξ (inr_mem_part.1 h)
  have h1 : ∀ p ∈ part T (Iio ξ), (rel B D' (.inr ξ) p ↔ rel B D x p) := by
    have h2 : ∀ p ∈ part T (Iio ξ), (rel B D' (.inr ξ) p ↔ p ∈ (D' ξ).1) := by
      rintro (a | η) hp
      · exact Iff.rfl
      · have hη : η < ξ := inr_mem_part.1 hp
        simp [rel, hη, hη.ne', hη.not_gt]
    intro p hp
    rw [h2 p hp, hξ]
    exact and_iff_right hp
  have h2 : ∀ y ∈ part T (Iio ξ), (rel B D' y (.inr ξ) ↔ y ∈ W) := by
    rintro (a | η) hy
    · simp only [rel, hξ, t]
    · have hη : η < ξ := inr_mem_part.1 hy
      simp [rel, hη, hη.ne, hη.not_gt, hξ, t]
  have h3 : rank ρ D' (.inr ξ) = μ := by simp only [rank, hξ, t]
  have hcon : Cones (part T (Iic ξ)) (rel B D') (rank ρ D') := by
    rw [part_Iic]
    exact hX.insert_point ha hnew (fun y hy p hp ↦ (rel_congr hD' hy hp).symm)
      (fun y hy ↦ (rank_congr hD' hy).symm) h3 h1 h2 (Or.inl rfl)
  refine ⟨hcon, ⟨x, ha.mem, fun p hp ↦ (h1 p hp).trans (rel_congr hD' ha.mem hp)⟩, ?_⟩
  intro hS ε hε
  rcases hhit hS ε (rankLim_congr (fun c hc ↦ (hD' c hc).symm) hS hε) with
    ⟨z, hz, hzε, hinf⟩ | ⟨hμ, hinf⟩
  · refine ⟨z, part_mono Iio_subset_Iic_self hz, (rank_congr hD' hz) ▸ hzε, hinf.mono ?_⟩
    exact fun y hy ↦ ⟨hy.1, (rel_congr hD' (hS hy.1) hz).1 hy.2⟩
  · refine ⟨.inr ξ, inr_mem_part.2 self_mem_Iic, h3.trans hμ, hinf.mono ?_⟩
    exact fun y hy ↦ ⟨hy.1, (h2 y (hS hy.1)).2 hy.2⟩

/-- The step of the recursion. -/
theorem exists_datum [Countable T] (hB : Cones (univ : Set T) B ρ) (S : OmegaOne → Set (Pt T))
    (ξ : OmegaOne) (D : OmegaOne → Datum T) (h : ∀ c < ξ, Good B ρ S D c) :
    ∃ t, Good B ρ S (Function.update D ξ t) ξ := by
  classical
  have hX : Cones (part T (Iio ξ)) (rel B D) (rank ρ D) :=
    cones_part hB (fun c hc d hd ↦ hd.trans_lt hc) h
  have hXc : (part T (Iio ξ)).Countable :=
    (countable_range _).union ((OmegaOne.countable_Iio ξ).image _)
  obtain ⟨x, W, μ, ha, hhit⟩ : ∃ x W μ, Adm (part T (Iio ξ)) (rel B D) (rank ρ D) x W μ ∧
      (S ξ ⊆ part T (Iio ξ) → ∀ ε, RankLim (rank ρ D) (S ξ) ε →
        (∃ z ∈ part T (Iio ξ), rank ρ D z = ε + 1 ∧ {y ∈ S ξ | rel B D y z}.Infinite) ∨
          μ = ε + 1 ∧ (S ξ ∩ W).Infinite) := by
    by_cases hS : S ξ ⊆ part T (Iio ξ) ∧ ∃ ε, RankLim (rank ρ D) (S ξ) ε
    · obtain ⟨hS, ε, hε⟩ := hS
      obtain ⟨x, W, μ, ha, h1⟩ := hX.exists_step hXc hS hε
      refine ⟨x, W, μ, ha, fun _ ε' hε' ↦ ?_⟩
      obtain rfl : ε' = ε := by
        have key {a b : Ordinal.{0}} (h1 : RankLim (rank ρ D) (S ξ) a)
            (h2 : RankLim (rank ρ D) (S ξ) b) : ¬ a < b := fun hab ↦
          h1.1 ((h2.2.2 a hab).subset fun y hy ↦ ⟨hy, h1.2.1 y hy⟩)
        exact le_antisymm (not_lt.1 (key hε hε')) (not_lt.1 (key hε' hε))
      exact h1
    · obtain ⟨x, hx⟩ := hX.exists_adm
      exact ⟨x, ∅, 0, hx, fun h1 ε h2 ↦ (hS ⟨h1, ε, h2⟩).elim⟩
  obtain ⟨t, ht, -⟩ := exists_datum_for (S := S) hX ha hhit
  exact ⟨t, ht⟩

/-- Under CH the countable sets can be enumerated so that each appears after its elements. -/
theorem exists_enumeration [Countable T] (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ S : OmegaOne → Set (Pt T), ∀ A : Set (Pt T), A.Countable →
      ∃ ξ, S ξ = A ∧ A ⊆ part T (Iio ξ) := by
  have hΩ : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hP : #(Option (Pt T)) ≤ 𝔠 := by
    rw [mk_option, mk_sum, lift_id, lift_id, hΩ, ← hCH]
    exact add_le_of_le aleph0_le_continuum (add_le_of_le aleph0_le_continuum
      ((mk_le_aleph0).trans aleph0_le_continuum) le_rfl) (one_le_aleph0.trans aleph0_le_continuum)
  have h1 : #((ℕ → Option (Pt T)) × OmegaOne) ≤ #OmegaOne := by
    rw [mk_prod, lift_id, lift_id, hΩ, ← hCH]
    refine mul_le_of_le aleph0_le_continuum ?_ le_rfl
    rw [← power_def, mk_nat]
    exact (power_le_power_right hP).trans continuum_power_aleph0.le
  obtain ⟨g⟩ := h1
  obtain ⟨f, hf⟩ : ∃ f : OmegaOne → (ℕ → Option (Pt T)) × OmegaOne, Function.Surjective f :=
    ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  refine ⟨fun ξ ↦ some ⁻¹' range (f ξ).1, fun A hA ↦ ?_⟩
  obtain ⟨s, hs⟩ : ∃ s : ℕ → Option (Pt T), some ⁻¹' range s = A := by
    obtain ⟨s, hs⟩ := ((hA.image some).insert none).exists_eq_range (insert_nonempty _ _)
    refine ⟨s, ?_⟩
    rw [← hs]
    ext p
    simp
  have h2 : (Sum.inr ⁻¹' A : Set OmegaOne).Countable :=
    hA.preimage Sum.inr_injective
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable h2
  obtain ⟨ξ, hξ, hξα⟩ : ∃ ξ, (f ξ).1 = s ∧ α < ξ := by
    by_contra! h3
    have h4 : (Set.univ : Set OmegaOne) ⊆ (fun ξ ↦ (f ξ).2) '' Iic α := by
      intro β _
      obtain ⟨ξ, hξ⟩ := hf (s, β)
      exact ⟨ξ, h3 ξ (by rw [hξ]), by simp only [hξ]⟩
    exact Set.not_countable_univ (((OmegaOne.countable_Iic α).image _).mono h4)
  refine ⟨ξ, by simp only [hξ, hs], ?_⟩
  rintro (a | η) hy
  exacts [inl_mem_part a, inr_mem_part.2 ((hα hy).trans_lt hξα)]

/-- A recursion with the stated retractions preserves the original greatest cone. -/
theorem complete {S : OmegaOne → Set (Pt T)} (hB : Cones Set.univ B ρ)
    (hD : ∀ ξ, Good B ρ S D ξ) :
    Cones Set.univ (rel B D) (rank ρ D) ∧
      ∀ t, (∀ a, B a t) → ∀ y, rel B D y (.inl t) := by
  have huniv : part T Set.univ = Set.univ := by
    ext (a | c)
    exacts [iff_of_true (inl_mem_part a) trivial, iff_of_true (inr_mem_part.2 trivial) trivial]
  have hcon : Cones Set.univ (rel B D) (rank ρ D) :=
    huniv ▸ cones_part (J := Set.univ) hB (fun _ _ _ _ ↦ trivial) fun c _ ↦ hD c
  refine ⟨hcon, fun t ht ↦ ?_⟩
  rintro (a | c)
  · exact ht a
  · induction c using (wellFounded_lt (α := OmegaOne)).induction with
    | _ c ih =>
      obtain ⟨x, hx, hxp⟩ := (hD c).retract
      refine (hxp _ (inl_mem_part t)).2 ?_
      rcases x with a | d
      exacts [ht a, ih d (inr_mem_part.1 hx)]

end Recursion

open Recursion

/-- Under CH every countable cone system can be extended to a cone system in which all infinite sets
with a limit of ranks have a limit of the right rank. -/
theorem exists_extension {T : Type} [Countable T] (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {B : T → T → Prop} {ρ : T → Ordinal.{0}} (hB : Cones Set.univ B ρ) :
    ∃ (R : T ⊕ OmegaOne → T ⊕ OmegaOne → Prop) (rk : T ⊕ OmegaOne → Ordinal.{0}),
      Cones Set.univ R rk ∧ (∀ a, rk (.inl a) = ρ a) ∧
      (∀ t, (∀ a, B a t) → ∀ y, R y (.inl t)) ∧
      ∀ S : Set (T ⊕ OmegaOne), ∀ ε, RankLim rk S ε →
        ∃ z, rk z = ε + 1 ∧ {y ∈ S | R y z}.Infinite := by
  obtain ⟨S, hS⟩ := exists_enumeration (T := T) hCH
  have : Nonempty (Datum T) := ⟨(∅, ∅, 0)⟩
  obtain ⟨D, hD⟩ := CoherentFinite.exists_rec (fun ξ D ↦ Good B ρ S D ξ)
    (fun _ _ _ h hD ↦ hD.congr h) fun ξ D h ↦ exists_datum hB S ξ D h
  obtain ⟨hcon, htop⟩ := complete hB hD
  refine ⟨rel B D, rank ρ D, hcon, fun _ ↦ rfl, htop, fun A ε hA ↦ ?_⟩
  · let s := hA.1.natEmbedding A
    have hA' : range (fun n ↦ (s n).val) ⊆ A := range_subset_iff.2 fun n ↦ (s n).property
    obtain ⟨ξ, hξ, hξp⟩ := hS _ (countable_range fun n ↦ (s n).val)
    obtain ⟨z, -, hz, hinf⟩ := (hD ξ).hit (hξ ▸ hξp) ε (hξ ▸ hA.subset hA'
      (infinite_range_of_injective (Subtype.val_injective.comp s.injective)))
    refine ⟨z, hz, hinf.mono ?_⟩
    exact fun y hy ↦ ⟨hA' (hξ ▸ hy.1), hy.2⟩

end TopologyByExample.OpenProblems.Resolved.ConeSystem

end
