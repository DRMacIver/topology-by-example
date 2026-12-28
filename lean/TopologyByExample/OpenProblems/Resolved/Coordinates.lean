/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.TietzeExtension

/-!
# Coordinates on a compactum with a dense `ω₁`-sequence of isolated points

Let `y` be a sequence of isolated points of a countably tight compact Hausdorff space `X`, indexed
by the countable ordinals and with dense range, and suppose that the closure `K β` of each initial
segment `{y α : α < β}` is second countable. Then `X` is the union of the sets `K β`, and there are
continuous real functions `e β n`, `n ∈ ℕ`, separating the points of `K β`, one of them
distinguishing `y β` from all other points. We compare points by their coordinates with index below
a given ordinal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.Coordinates

variable {X : Type} [TopologicalSpace X] {y : OmegaOne → X}

/-- The closure of an initial segment of the sequence. -/
noncomputable def K (y : OmegaOne → X) (β : OmegaOne) : Set X := closure (y '' Iio β)

theorem isClosed_K (β : OmegaOne) : IsClosed (K y β) := isClosed_closure

theorem K_mono {β γ : OmegaOne} (h : β ≤ γ) : K y β ⊆ K y γ :=
  closure_mono (image_mono (Iio_subset_Iio h))

theorem mem_K {α β : OmegaOne} (h : α < β) : y α ∈ K y β := subset_closure ⟨α, h, rfl⟩

/-- Every point lies in the closure of an initial segment. -/
theorem exists_mem_K [CountablyTightSpace X] (hd : DenseRange y) (x : X) : ∃ β, x ∈ K y β := by
  obtain ⟨C, hC, hCc, hx⟩ := CountablyTightSpace.out _ _ (hd x)
  have hC' : ∀ c ∈ C, ∃ a, y a = c := fun c hc ↦ hC hc
  choose! a ha using hC'
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hCc.image a)
  obtain ⟨β, hβ⟩ := exists_gt b
  refine ⟨β, closure_mono (fun c hc ↦ ?_) hx⟩
  exact ⟨a c, (hb ⟨c, hc, rfl⟩).trans_lt hβ, ha c hc⟩

/-- A system of coordinates: for every `β` countably many continuous functions separating the
points of `K β`, one of which distinguishes `y β` from all other points. -/
structure System (y : OmegaOne → X) where
  /-- The coordinates. -/
  e : OmegaOne → ℕ → X → ℝ
  continuous (β : OmegaOne) (n : ℕ) : Continuous (e β n)
  separates (β : OmegaOne) : ∀ x ∈ K y β, ∀ x' ∈ K y β, x ≠ x' → ∃ n, e β n x ≠ e β n x'
  isolates (β : OmegaOne) : ∃ n, ∀ x, e β n x = e β n (y β) → x = y β

/-- Countably many continuous functions separate the points of a second countable closed subset of
a compact Hausdorff space. -/
theorem exists_separating [CompactSpace X] [T2Space X] {L : Set X} (hL : IsClosed L)
    [SecondCountableTopology L] :
    ∃ g : ℕ → C(X, ℝ), ∀ x ∈ L, ∀ x' ∈ L, x ≠ x' → ∃ n, g n x ≠ g n x' := by
  rcases isEmpty_or_nonempty L with hE | hN
  · exact ⟨fun _ ↦ 0, fun x hx ↦ (hE.false ⟨x, hx⟩).elim⟩
  have : MetrizableSpace L := metrizableSpace_of_t3_secondCountable L
  let := metrizableSpaceMetric L
  choose g hg using fun n ↦ ContinuousMap.exists_restrict_eq hL
    (⟨fun x ↦ dist x (denseSeq L n), by fun_prop⟩ : C(L, ℝ))
  have hg' (n) (x : L) : g n x = dist x (denseSeq L n) := DFunLike.congr_fun (hg n) x
  refine ⟨g, fun x hx x' hx' hne ↦ ?_⟩
  by_contra! h
  have hd : (fun a : L ↦ dist (⟨x, hx⟩ : L) a) = fun a ↦ dist (⟨x', hx'⟩ : L) a := by
    refine Continuous.ext_on (denseRange_denseSeq L) (by fun_prop) (by fun_prop) ?_
    rintro _ ⟨n, rfl⟩
    have := h n
    rwa [hg' n ⟨x, hx⟩, hg' n ⟨x', hx'⟩] at this
  have := congrFun hd ⟨x', hx'⟩
  simp only [dist_self] at this
  exact hne (congrArg Subtype.val (dist_eq_zero.1 this))

/-- Systems of coordinates exist. -/
theorem exists_system [CompactSpace X] [T2Space X] (hy : ∀ α, IsOpen {y α})
    (hK : ∀ β, SecondCountableTopology (K y β)) : Nonempty (System y) := by
  choose g hg using fun β ↦ exists_separating (isClosed_K (y := y) β)
  have hf (β) : ∃ f : C(X, ℝ), ∀ x, f x = f (y β) → x = y β := by
    obtain ⟨f, hf₀, hf₁, -⟩ := exists_continuous_zero_one_of_isClosed
      (hy β).isClosed_compl (isClosed_singleton (x := y β)) (disjoint_compl_left)
    refine ⟨f, fun x hx ↦ ?_⟩
    by_contra hne
    have h₀ : f x = 0 := hf₀ hne
    have h₁ : f (y β) = 1 := hf₁ rfl
    rw [h₀, h₁] at hx
    exact zero_ne_one hx
  choose f hf using hf
  refine ⟨⟨fun β n ↦ n.casesOn (f β) fun n ↦ g β n, fun β n ↦ ?_, fun β x hx x' hx' hne ↦ ?_,
    fun β ↦ ⟨0, hf β⟩⟩⟩
  · cases n
    · exact (f β).continuous
    · exact (g β _).continuous
  · obtain ⟨n, hn⟩ := hg β x hx x' hx' hne
    exact ⟨n + 1, hn⟩

namespace System

variable (s : System y)

/-- Two points have the same coordinates of index below `β`. -/
def Sim (β : OmegaOne) (x x' : X) : Prop := ∀ γ < β, ∀ n, s.e γ n x = s.e γ n x'

theorem exists_ne [CountablyTightSpace X] (hd : DenseRange y) {x x' : X} (h : x ≠ x') :
    ∃ γ n, s.e γ n x ≠ s.e γ n x' := by
  obtain ⟨β, hβ⟩ := exists_mem_K hd x
  obtain ⟨β', hβ'⟩ := exists_mem_K hd x'
  exact ⟨_, s.separates (max β β') x (K_mono (le_max_left _ _) hβ) x'
    (K_mono (le_max_right _ _) hβ') h⟩

/-- Finitely many coordinates determine a neighbourhood of a point in a compact set. -/
theorem exists_box {Q V : Set X} (hQ : IsCompact Q) (hV : IsOpen V) {l : X}
    {J : Set (OmegaOne × ℕ)} (h : ∀ x ∈ Q, x ∉ V → ∃ p ∈ J, s.e p.1 p.2 x ≠ s.e p.1 p.2 l) :
    ∃ H : Finset (OmegaOne × ℕ), ↑H ⊆ J ∧ ∃ ε > 0, ∀ x ∈ Q,
      (∀ p ∈ H, |s.e p.1 p.2 x - s.e p.1 p.2 l| ≤ ε) → x ∈ V := by
  classical
  let U (i : J × ℕ) : Set X :=
    {x | 1 / ((i.2 : ℝ) + 1) < |s.e i.1.val.1 i.1.val.2 x - s.e i.1.val.1 i.1.val.2 l|}
  have hU (i) : IsOpen (U i) :=
    isOpen_lt continuous_const (((s.continuous _ _).sub continuous_const).abs)
  obtain ⟨t, ht⟩ := (hQ.diff hV).elim_finite_subcover U hU (by
    rintro x ⟨hx, hxV⟩
    obtain ⟨p, hp, hne⟩ := h x hx hxV
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 (sub_ne_zero.2 hne))
    exact mem_iUnion.2 ⟨(⟨p, hp⟩, n), hn⟩)
  let m := t.sup Prod.snd
  refine ⟨t.image fun i ↦ i.1.val, ?_, 1 / ((m : ℝ) + 1), by positivity, fun x hx hbox ↦ ?_⟩
  · intro p hp
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hp)
    exact i.1.property
  · by_contra hxV
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht ⟨hx, hxV⟩)
    have h₁ := hbox i.1.val (Finset.mem_image.2 ⟨i, hi, rfl⟩)
    have h₂ : (i.2 : ℝ) ≤ m := by exact_mod_cast Finset.le_sup (f := Prod.snd) hi
    have h₃ : 1 / ((m : ℝ) + 1) ≤ 1 / ((i.2 : ℝ) + 1) := by gcongr
    exact (h₁.trans h₃).not_gt hxi

/-- For all `β` in a closed unbounded set, every point of the sequence has the same coordinates of
index below `β` as some point of `K β`. -/
theorem exists_sim [CompactSpace X] :
    ∃ h : OmegaOne → OmegaOne, ∀ β, ⊥ < β → (∀ δ < β, Order.succ δ < β ∧ h δ < β) →
      ∀ α, ∃ l ∈ K y β, s.Sim β l (y α) := by
  let Φ (δ : OmegaOne) (x : X) (p : Iio δ × ℕ) : ℝ := s.e p.1 p.2 x
  have hΦ (δ) : Continuous (Φ δ) := continuous_pi fun p ↦ s.continuous _ _
  have hex (δ : OmegaOne) : ∃ b, ∀ α, Φ δ (y α) ∈ closure (Φ δ '' (y '' Iio b)) := by
    have : Countable (Iio δ) := (OmegaOne.countable_Iio δ).to_subtype
    obtain ⟨t, ht, htc, htd⟩ := (IsSeparable.of_separableSpace
      (range fun α ↦ Φ δ (y α))).exists_countable_dense_subset
    have ht' : ∀ z ∈ t, ∃ a, Φ δ (y a) = z := fun z hz ↦ ht hz
    choose! a ha using ht'
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (htc.image a)
    obtain ⟨c, hc⟩ := exists_gt b
    refine ⟨c, fun α ↦ closure_mono (fun z hz ↦ ?_) (htd ⟨α, rfl⟩)⟩
    exact ⟨_, ⟨a z, (hb ⟨z, hz, rfl⟩).trans_lt hc, rfl⟩, ha z hz⟩
  choose h hh using hex
  refine ⟨h, fun β hβ hcl α ↦ ?_⟩
  let L (δ : Iio β) : Set X := K y β ∩ {l | Φ δ l = Φ δ (y α)}
  have hLc (δ) : IsClosed (L δ) :=
    (isClosed_K β).inter (isClosed_eq (hΦ δ) continuous_const)
  have hne (δ) : (L δ).Nonempty := by
    have hc : IsClosed (Φ δ '' K y β) := ((isClosed_K β).isCompact.image (hΦ δ)).isClosed
    have hsub : Φ δ '' (y '' Iio (h δ)) ⊆ Φ δ '' K y β :=
      image_mono ((image_mono (Iio_subset_Iio (hcl δ δ.property).2.le)).trans subset_closure)
    obtain ⟨l, hl, hlα⟩ := closure_minimal hsub hc (hh δ α)
    exact ⟨l, hl, hlα⟩
  have hmono {δ δ' : Iio β} (hle : δ ≤ δ') : L δ' ⊆ L δ := by
    rintro l ⟨hl, hlα⟩
    refine ⟨hl, funext fun p ↦ ?_⟩
    exact congrFun hlα ⟨⟨p.1, mem_Iio.2 (lt_of_lt_of_le (mem_Iio.1 p.1.property) hle)⟩, p.2⟩
  have : Nonempty (Iio β) := ⟨⟨⊥, hβ⟩⟩
  obtain ⟨l, hl⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed L
    (fun δ δ' ↦ ⟨max δ δ', hmono (le_max_left _ _), hmono (le_max_right _ _)⟩) hne
    (fun δ ↦ (hLc δ).isCompact) hLc
  rw [mem_iInter] at hl
  refine ⟨l, (hl ⟨⊥, hβ⟩).1, fun γ hγ n ↦ ?_⟩
  exact congrFun (hl ⟨Order.succ γ, (hcl γ hγ).1⟩).2 ⟨⟨γ, Order.lt_succ γ⟩, n⟩

end System

end TopologyByExample.OpenProblems.Resolved.Coordinates
