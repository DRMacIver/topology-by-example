/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Recursion

/-!
# Transitive closure and rank

The transitive closure of a set and its rank, both obtained by recursion on `∈`. They stay in every
transitive model, and the rank is definable there.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Transitive closure of `x`: `tc x = x ∪ ⋃_{y ∈ x} tc y` (defined via `wfRec`). -/
def tc (x : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (fun x r => x ∪ ZFSet.sUnion (ran r)) x

theorem tc_eq (x : ZFSet.{u}) :
    tc x = x ∪ ZFSet.sUnion (ran (wfRecGraph (fun x r => x ∪ ZFSet.sUnion (ran r)) x)) :=
  wfRec_eq _ x

theorem mem_tc_iff {x z : ZFSet.{u}} : z ∈ tc x ↔ z ∈ x ∨ ∃ y ∈ x, z ∈ tc y := by
  rw [tc_eq, ZFSet.mem_union, ZFSet.mem_sUnion]
  refine or_congr_right ?_
  constructor
  · rintro ⟨t, ht, hzt⟩
    obtain ⟨y, hy⟩ := mem_ran.mp ht
    obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    exact ⟨y, hy'x, hzt⟩
  · rintro ⟨y, hyx, hzy⟩
    refine ⟨tc y, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩, hzy⟩

theorem subset_tc (x : ZFSet.{u}) : x ⊆ tc x :=
  fun _ hz => mem_tc_iff.mpr (Or.inl hz)

theorem isTransitive_tc (x : ZFSet.{u}) : (tc x).IsTransitive := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro z hz w hwz
    rcases mem_tc_iff.mp hz with hzx | ⟨y, hyx, hzy⟩
    · exact mem_tc_iff.mpr (Or.inr ⟨z, hzx, subset_tc z hwz⟩)
    · exact mem_tc_iff.mpr (Or.inr ⟨y, hyx, (ih y hyx).mem_trans hwz hzy⟩)

theorem tc_subset_of_isTransitive {x t : ZFSet.{u}} (hxt : x ⊆ t) (ht : t.IsTransitive) :
    tc x ⊆ t := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro z hz
    rcases mem_tc_iff.mp hz with hzx | ⟨y, hyx, hzy⟩
    · exact hxt hzx
    · exact ih y hyx (ht.subset_of_mem (hxt hyx)) hzy

private theorem definable3_tcStep {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable3 M (fun x r y => y = x ∪ ZFSet.sUnion (ran r)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `y = x ∪ ⋃₀ (ran r)` ↔
  --   `(∀ z ∈ y, z ∈ x ∨ ∃ p ∈ r, ∃ v ∈ p, ∃ t ∈ v, (∃ u ∈ p, ∃ a ∈ u, p = pair a t) ∧ z ∈ t)`
  --   `∧ x ⊆ y ∧ ∀ p ∈ r, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v, p = pair a t → t ⊆ y`
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 2, z ∈ ρ 0 ∨
        ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v, p = ZFSet.pair a t ∧ z ∈ t) :=
    (Delta0Pred.ball hTrans 2
      ((Delta0Pred.mem hNe 0 1).or
        (Delta0Pred.bex hTrans 2
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0
              (Delta0Pred.bex hTrans 2
                (Delta0Pred.bex hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                    (Delta0Pred.mem hNe 5 0))))))))).toDefinable
  have h2 : DefinablePred M (fun ρ => ρ 0 ⊆ ρ 2) :=
    (Delta0Pred.subset hTrans hNe 0 2).toDefinable
  have h3 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v, p = ZFSet.pair a t → t ⊆ ρ 2) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 2
            (Delta0Pred.ball hTrans 0
              ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                (Delta0Pred.subset hTrans hNe 0 7))))))).toDefinable
  refine (h1.and (h2.and h3)).of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hfwd, hsubx, hsubr⟩
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · intro hzy
      rcases hfwd z hzy with hzx | ⟨p, hpr, _, _, a, _, _, _, t, _, hpeq, hzt⟩
      · exact Or.inl hzx
      · exact Or.inr ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩
    · rintro (hzx | ⟨t, htr, hzt⟩)
      · exact hsubx hzx
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact hsubr (ZFSet.pair a t) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, t} (ZFSet.mem_pair.mpr (Or.inr rfl)) t
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl hzt
  · intro heq
    refine ⟨fun z hzy => ?_, fun z hzx => heq ▸ ZFSet.mem_union.mpr (Or.inl hzx),
      fun p hpr _ _ a _ _ _ t _ hpeq z hzt => ?_⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_sUnion] at hzy
      rcases hzy with hzx | ⟨t, htr, hzt⟩
      · exact Or.inl hzx
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact Or.inr ⟨ZFSet.pair a t, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, t}, ZFSet.mem_pair.mpr (Or.inr rfl), t,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hzt⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_sUnion]
      exact Or.inr ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩

/-- The transitive closure of any `x ∈ M` belongs to `M`. -/
theorem tc_mem {M : Set ZFSet.{u}} [TransitiveModel M] {x : ZFSet.{u}} (hx : x ∈ M) :
    tc x ∈ M :=
  wfRec_mem (fun _ ha _ hr =>
    TransitiveModel.union_mem ha (TransitiveModel.sUnion_mem (ran_mem hr)))
    definable3_tcStep hx

/-- The rank step operation: `⋃_{t ∈ ran r} insert t t`. -/
def rankStep (_x r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ran r) ∪ ran r

theorem wfRec_rankStep_eq (x : ZFSet.{u}) :
    wfRec rankStep x = x.rank.toZFSet := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    rw [wfRec_eq, rankStep]
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sUnion, Ordinal.mem_toZFSet_iff]
    constructor
    · rintro (⟨t, htr, hzt⟩ | hzr)
      · obtain ⟨y, hy⟩ := mem_ran.mp htr
        obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        rw [ih y hy'x] at hzt
        obtain ⟨a, ha, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hzt
        exact ⟨a, ha.trans (ZFSet.rank_lt_of_mem hy'x), rfl⟩
      · obtain ⟨y, hy⟩ := mem_ran.mp hzr
        obtain ⟨y', hy'x, hpair⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        exact ⟨y.rank, ZFSet.rank_lt_of_mem hy'x, (ih y hy'x).symm⟩
    · rintro ⟨a, ha, rfl⟩
      obtain ⟨y, hyx, hay⟩ := ZFSet.lt_rank_iff.mp ha
      rcases hay.eq_or_lt with rfl | hlt
      · right
        rw [← ih y hyx]
        exact mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩
      · left
        refine ⟨wfRec rankStep y, mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hyx, rfl⟩⟩, ?_⟩
        rw [ih y hyx]
        exact Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt

private theorem definable3_rankStep {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable3 M (fun x r y => y = rankStep x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- `y = ⋃₀ (ran r) ∪ ran r` ↔
  --   `(∀ z ∈ y, ∃ p ∈ r, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v, p = pair a t ∧ (z ∈ t ∨ z = t))`
  --   `∧ ∀ p ∈ r, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v, p = pair a t → (t ⊆ y ∧ t ∈ y)`
  have h1 : DefinablePred M (fun ρ =>
      ∀ z ∈ ρ 2, ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ t ∈ v,
        p = ZFSet.pair a t ∧ (z ∈ t ∨ z = t)) :=
    (Delta0Pred.ball hTrans 2
      (Delta0Pred.bex hTrans 2
        (Delta0Pred.bex hTrans 0
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 2
              (Delta0Pred.bex hTrans 0
                ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                  ((Delta0Pred.mem hNe 5 0).or (Delta0Pred.eq hNe 5 0))))))))).toDefinable
  have h2 : DefinablePred M (fun ρ =>
      ∀ p ∈ ρ 1, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ t ∈ v,
        p = ZFSet.pair a t → (t ⊆ ρ 2 ∧ t ∈ ρ 2)) :=
    (Delta0Pred.ball hTrans 1
      (Delta0Pred.ball hTrans 0
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 2
            (Delta0Pred.ball hTrans 0
              ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                ((Delta0Pred.subset hTrans hNe 0 7).and (Delta0Pred.mem hNe 0 7)))))))).toDefinable
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold rankStep
  constructor
  · rintro ⟨hfwd, hbwd⟩
    ext z
    rw [ZFSet.mem_union, ZFSet.mem_sUnion]
    constructor
    · intro hzy
      obtain ⟨p, hpr, _, _, a, _, _, _, t, _, hpeq, hzt | rfl⟩ := hfwd z hzy
      · exact Or.inl ⟨t, mem_ran.mpr ⟨a, hpeq ▸ hpr⟩, hzt⟩
      · exact Or.inr (mem_ran.mpr ⟨a, hpeq ▸ hpr⟩)
    · rintro (⟨t, htr, hzt⟩ | hzr)
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact (hbwd (ZFSet.pair a t) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, t} (ZFSet.mem_pair.mpr (Or.inr rfl)) t
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).1 hzt
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact (hbwd (ZFSet.pair a z) ha {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
          (ZFSet.mem_singleton.mpr rfl) {a, z} (ZFSet.mem_pair.mpr (Or.inr rfl)) z
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl).2
  · intro heq
    refine ⟨fun z hzy => ?_, fun p hpr _ _ a _ _ _ t _ hpeq => ?_⟩
    · rw [heq, ZFSet.mem_union, ZFSet.mem_sUnion] at hzy
      rcases hzy with ⟨t, htr, hzt⟩ | hzr
      · obtain ⟨a, ha⟩ := mem_ran.mp htr
        exact ⟨ZFSet.pair a t, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, t}, ZFSet.mem_pair.mpr (Or.inr rfl), t,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inl hzt⟩
      · obtain ⟨a, ha⟩ := mem_ran.mp hzr
        exact ⟨ZFSet.pair a z, ha, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
          ZFSet.mem_singleton.mpr rfl, {a, z}, ZFSet.mem_pair.mpr (Or.inr rfl), z,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, Or.inr rfl⟩
    · have htr : t ∈ ran (ρ 1) := mem_ran.mpr ⟨a, hpeq ▸ hpr⟩
      rw [heq]
      exact ⟨fun z hzt => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sUnion.mpr ⟨t, htr, hzt⟩)),
        ZFSet.mem_union.mpr (Or.inr htr)⟩

/-- The von Neumann ordinal rank `x.rank.toZFSet` of any `x ∈ M` belongs to `M`. -/
theorem rank_toZFSet_mem {M : Set ZFSet.{u}} [TransitiveModel M] {x : ZFSet.{u}} (hx : x ∈ M) :
    x.rank.toZFSet ∈ M := by
  rw [← wfRec_rankStep_eq]
  exact wfRec_mem (fun _ _ r hr => TransitiveModel.union_mem
    (TransitiveModel.sUnion_mem (ran_mem hr)) (ran_mem hr)) definable3_rankStep hx

/-- The rank relation `α = x.rank.toZFSet` is definable in `M`. -/
theorem definable2_rank {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M (fun x α => α = x.rank.toZFSet) := by
  have h := wfRec_definable (M := M) (G := rankStep)
    (fun _ _ _ hr => TransitiveModel.union_mem
      (TransitiveModel.sUnion_mem (ran_mem hr)) (ran_mem hr))
    definable3_rankStep
  exact h.of_iff fun ρ _ => by dsimp only; rw [wfRec_rankStep_eq]

end TopologyByExample.Forcing
