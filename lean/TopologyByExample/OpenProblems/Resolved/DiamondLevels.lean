/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Axioms.Diamond
import TopologyByExample.Spaces.RudinPart03
import TopologyByExample.OpenProblems.Resolved.LadderSystem
import TopologyByExample.OpenProblems.Resolved.CoherentLevels
import TopologyByExample.OpenProblems.Resolved.LevelPartitions

/-!
# A nonorderable space homeomorphic to its closed noncompact subspaces

The ordinal space `ω₁` is homeomorphic to each of its closed noncompact subspaces. E. K. van Douwen
asked for a countably compact regular noncompact space with this property which is not orderable.
Under the diamond principle there is such a space on `ω₁ × ℕ`: it is locally compact and scattered,
the points of rank `α` are those of `{α} × ℕ`, the points of rank `0` are dense, and each closed
noncompact set contains all points of rank at least `α` for some `α < ω₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.DiamondLevels

open LevelTopology CoherentLevels PearlTopologyProceedings1

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The data below `α`, with isolated points from level `α` on. -/
private noncomputable def trunc (f : Ω₁ → Datum) (α β : Ω₁) : Datum :=
  open Classical in if β < α then f β else (fun _ ↦ 0, fun _ ↦ ∅)

private theorem trunc_of_lt {f : Ω₁ → Datum} {α β : Ω₁} (h : β < α) : trunc f α β = f β :=
  ite_eq_left h

/-- Data satisfying the conditions at all levels. -/
private theorem exists_sys (S : Ω₁ → Set (Ω₁ × ℕ)) : ∃ f, Sys S f univ := by
  obtain ⟨f, hf⟩ := LadderSystem.exists_rec (ι := Ω₁) (D := Datum)
    (fun f α d ↦ Gd S (trunc f α) α d) (fun f f' α d h H ↦ H.congr fun β hβ ↦ by
      rw [trunc_of_lt hβ, trunc_of_lt hβ, h β hβ]) fun f α ih ↦ by
      refine Sys.exists_gd ⟨fun β hβ k ↦ ?_, fun β hβ ↦ ?_⟩
      · have : trunc f α β = (fun _ ↦ 0, fun _ ↦ ∅) := ite_eq_right hβ
        rw [this]
      · rw [trunc_of_lt hβ]
        refine (ih β hβ).congr fun γ hγ ↦ ?_
        rw [trunc_of_lt hγ, trunc_of_lt (hγ.trans hβ)]
  exact ⟨f, fun β hβ ↦ (hβ (mem_univ β)).elim, fun β _ ↦ (hf β).congr fun γ hγ ↦ trunc_of_lt hγ⟩

private theorem isClub_closed (φ : Ω₁ → Ω₁) : IsClub {δ : Ω₁ | ∀ t < δ, φ t < δ} := by
  refine IsClub.diag ?_ fun t ↦ isClub_Ioi (φ t)
  rw [RudinDowker.cof_index 0]
  simp

private theorem exists_code : ∃ e : Ω₁ × ℕ → Ω₁, Function.Injective e := by
  have h : Cardinal.mk (Ω₁ × ℕ) ≤ Cardinal.mk Ω₁ := by
    have h1 : Cardinal.aleph0 ≤ Cardinal.mk Ω₁ := by
      change _ ≤ Cardinal.mk (RudinDowker.Index 0)
      rw [RudinDowker.cardinal_index]
      exact Cardinal.aleph0_le_aleph _
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat,
      Cardinal.mul_aleph0_eq h1]
  obtain ⟨e⟩ := h
  exact ⟨e, e.injective⟩

private theorem countable_lt (α : Ω₁) : {x : Ω₁ × ℕ | x.1 < α}.Countable := by
  refine ((to_countable (Iio α)).prod (countable_univ (α := ℕ))).mono ?_
  exact fun x hx ↦ ⟨hx, mem_univ _⟩

/-- A closed noncompact set contains a level. -/
private theorem exists_level (d : OrdinalCombinatorics.DiamondSequence) {e : Ω₁ × ℕ → Ω₁}
    (he : Function.Injective e) {f : Ω₁ → Datum}
    (H : Sys (fun α ↦ {x | e x ∈ d.guess α}) f univ) {F : Set (Sp f)} (hF : IsClosed F)
    (hFc : ¬ IsCompact F) : ∃ α, {x : Ω₁ × ℕ | x.1 = α} ⊆ F := by
  have := H.t2Space
  -- the points of `F` below closure points
  obtain ⟨ψ, μ, hψ⟩ : ∃ (ψ : Ω₁ → Ω₁) (μ : Ω₁), ∀ δ, μ < δ → (∀ t < δ, ψ t < δ) →
      (∀ x ∈ F, (x : Ω₁ × ℕ).1 < δ) ∨
        ∀ ρ < δ, ∃ x ∈ F, ρ < (x : Ω₁ × ℕ).1 ∧ (x : Ω₁ × ℕ).1 < δ := by
    by_cases hb : ∃ μ, ∀ x ∈ F, (x : Ω₁ × ℕ).1 ≤ μ
    · obtain ⟨μ, hμ⟩ := hb
      exact ⟨id, μ, fun δ hδ _ ↦ Or.inl fun x hx ↦ (hμ x hx).trans_lt hδ⟩
    · push Not at hb
      choose x hx hxμ using hb
      exact ⟨fun t ↦ (x t : Ω₁ × ℕ).1, Classical.arbitrary _, fun δ _ h ↦
        Or.inr fun ρ hρ ↦ ⟨x ρ, hx ρ, hxμ ρ, h ρ hρ⟩⟩
  choose φ hφ using fun t : Ω₁ ↦ exists_gt_of_countable
    (((countable_lt t).union ((countable_range (Prod.mk t)))).image e)
  obtain ⟨δ, hδ, ⟨hδφ, hδψ⟩, hδμ⟩ : ∃ δ, d.guess δ = e '' F ∩ Iio δ ∧
      ((∀ t < δ, φ t < δ) ∧ ∀ t < δ, ψ t < δ) ∧ μ < δ := by
    obtain ⟨δ, h1, h2, h3⟩ := d.stationary (e '' F)
      ((isClub_closed fun t ↦ max (φ t) (ψ t)).inter
        (by rw [RudinDowker.cof_index 0]; simp) (isClub_Ioi μ))
    exact ⟨δ, h1, ⟨fun t ht ↦ (le_max_left _ _).trans_lt (h2 t ht),
      fun t ht ↦ (le_max_right _ _).trans_lt (h2 t ht)⟩, h3⟩
  have hS (x : Ω₁ × ℕ) (hx : x.1 < δ) : e x ∈ d.guess δ ↔ x ∈ F := by
    have h1 : e x < δ := (hφ x.1 _ (mem_image_of_mem e (Or.inr ⟨x.2, rfl⟩))).trans (hδφ _ hx)
    rw [hδ]
    refine ⟨?_, fun h ↦ ⟨mem_image_of_mem e h, h1⟩⟩
    rintro ⟨⟨y, hy, hyx⟩, -⟩
    exact he hyx ▸ hy
  have hG := H.good δ (mem_univ δ)
  have hinf : {n | (part (f δ) δ n ∩ {x | e x ∈ d.guess δ}).Nonempty}.Infinite := by
    intro hfin
    have hP := hfin.isCompact_biUnion (X := Sp f) fun n _ ↦ hG.isCompact n
    have hFP (x : Ω₁ × ℕ) (hxF : x ∈ F) (hx : x.1 < δ) :
        x ∈ ⋃ n ∈ {n | (part (f δ) δ n ∩ {x | e x ∈ d.guess δ}).Nonempty}, part (f δ) δ n :=
      mem_iUnion₂.2 ⟨(f δ).1 x, ⟨x, ⟨hx, rfl⟩, (hS x hx).2 hxF⟩, hx, rfl⟩
    rcases hψ δ hδμ hδψ with h | h
    · exact hFc (hP.of_isClosed_subset hF fun x hx ↦ hFP x hx (h x hx))
    · obtain ⟨x, hxF, -, hx⟩ := h μ hδμ
      obtain ⟨z, hzP, hz, -⟩ := exists_top (S := Sp f) (r := fun y ↦ (y : Ω₁ × ℕ).1)
        H.exists_nhds hP ⟨x, hFP x hxF hx⟩
      obtain ⟨n, -, hzn⟩ := mem_iUnion₂.1 hzP
      obtain ⟨y, hyF, hzy, hy⟩ := h _ hzn.1
      exact (hz y (hFP y hyF hy)).not_gt hzy
  refine ⟨δ, ?_⟩
  rintro x rfl
  by_contra hx
  obtain ⟨m, hm⟩ := H.mem_nhds_iff.1 (hF.isOpen_compl.mem_nhds hx)
  obtain ⟨n, ⟨hn, y, hy, hyS⟩, hmn⟩ := (hG.guess x.2 hinf).exists_gt m
  exact hm (mem_nb.2 (Or.inr ⟨n, hn, hmn.le, hy⟩)) ((hS y hy.1).1 hyS)

/-- Under the diamond principle there is a regular countably compact noncompact space which is not
orderable and is homeomorphic to each of its closed noncompact subspaces. -/
theorem op3699_of_diamond (h : OrdinalCombinatorics.Diamond) :
    PearlC41NonOrderableCcHomeoClosedNoncompactSubs := by
  obtain ⟨d⟩ := h
  obtain ⟨e, he⟩ := exists_code
  obtain ⟨f, H⟩ := exists_sys fun α ↦ {x | e x ∈ d.guess α}
  have hmem (α) : α ∈ (univ : Set Ω₁) := mem_univ α
  refine Levels.nonOrderable (X := Sp f) (l := fun x ↦ (x : Ω₁ × ℕ).1)
    (K := fun α n ↦ part (f α) α n) ?_
  exact {
    t2 := H.t2Space
    base := H.base
    ranked := ⟨fun x V hV σ hσ ↦ H.exists_mem (hmem _) hV hσ, H.exists_nhds⟩
    countable := countable_lt
    nonempty := fun α ↦ ⟨(α, 0), rfl⟩
    isCompact := fun α ↦ (H.good α (hmem α)).isCompact
    isOpen := fun α ↦ (H.good α (hmem α)).isOpen
    disjoint := fun α m n hmn ↦ disjoint_left.2 fun y hy hy' ↦ hmn (hy.2.symm.trans hy'.2)
    iUnion := fun α ↦ by
      ext y
      exact ⟨fun hy ↦ (mem_iUnion.1 hy).choose_spec.1, fun hy ↦ mem_iUnion.2 ⟨_, hy, rfl⟩⟩
    coherent := fun α ↦ (H.good α (hmem α)).coherent
    large := fun σ ↦ by
      have hwf := wellFounded_lt (α := Ω₁)
      have hne : (Ioi σ).Nonempty := exists_gt σ
      have h1 : σ < hwf.min _ hne := hwf.min_mem _ hne
      refine ⟨hwf.min _ hne, fun n ↦ ?_⟩
      obtain ⟨x, hx, hxσ⟩ := (H.good _ (hmem _)).top σ h1
        (fun β hβ ↦ not_lt.1 fun h ↦ hwf.not_lt_min _ h hβ) n
      exact ⟨x, hx, hxσ.ge⟩
    nhds := fun x V hV ↦ by
      obtain ⟨m, hm⟩ := H.mem_nhds_iff.1 hV
      exact ⟨_, H.mem_nhds_iff.2 ⟨m, Subset.rfl⟩, hm⟩
    guess := fun F hF hFc ↦ exists_level d he H hF hFc }

end TopologyByExample.OpenProblems.Resolved.DiamondLevels
