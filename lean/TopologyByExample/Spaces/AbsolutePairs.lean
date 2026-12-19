/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IliadisAbsolute
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Topology.Sequences

/-!
# Singletons and countably many pairs in the absolute of Cantor space

Each nonempty open set meets infinitely many pairs. Along a subsequence of any
infinite family of pairs the two projected endpoints converge to the same point
of Cantor space. Complete normality there and extremal disconnectedness upstairs
separate the two sequences of endpoints by a clopen set, after finitely many
exceptions. This prevents a compact subset from containing infinitely many pairs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AbsolutePairs

open IliadisAbsolute (proj proj_surjective continuous_proj)

/-- The Cantor space. -/
abbrev K := ℕ → Bool

/-- Its Iliadis absolute. -/
abbrev C := IliadisAbsolute.Space K

/-- The projection has compact inverse images of compact sets. -/
local instance : CompactSpace C := by
  constructor
  simpa only [preimage_univ] using
    (IliadisAbsolute.isCompact_preimage_proj (Y := K) isCompact_univ)

/-- The absolute of the Cantor space is extremally disconnected. -/
local instance : ExtremallyDisconnected C := IliadisAbsolute.extremallyDisconnected

private theorem refine_open {W : Set C} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ V : Set K, IsOpen V ∧ V.Nonempty ∧ proj ⁻¹' V ⊆ W := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨_, ⟨a, rfl⟩, ha, hs⟩ :=
    IliadisAbsolute.isTopologicalBasis_preimage_clopen.exists_subset_of_mem_open hx ho
  exact ⟨a.val, a.property.isOpen,
    (IliadisAbsolute.preimage_clopen_nonempty_iff a).mp ⟨x, ha⟩,
    (IliadisAbsolute.preimage_proj_subset_preimage_clopen a).trans hs⟩

/-- Use the first n bits of a recurrent dense sequence, followed by the bit b
and then a final true bit. -/
def code (b : Bool) (n : ℕ) : K := fun i ↦
  if i < n then denseSeq K (Nat.unpair n).1 i
  else if i = n then b else decide (i = n + 1)

private theorem code_eq {b c : Bool} {m n : ℕ} (h : code b m = code c n) :
    b = c ∧ m = n := by
  have aux {v w : Bool} {i j : ℕ} (he : code v i = code w j) : i ≤ j := by
    by_contra! hji
    have hh := congrFun he (i + 1)
    apply hji.ne'
    simpa [code, show ¬i + 1 < j by omega, show i + 1 ≠ j by omega] using hh
  obtain rfl := le_antisymm (aux h) (aux h.symm)
  exact ⟨by simpa [code] using congrFun h m, rfl⟩

private theorem recurrent (b : Bool) (j : ℕ) :
    Tendsto (fun k ↦ code b (Nat.pair j k)) atTop (𝓝 (denseSeq K j)) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop i] with k hk
  have h : i < Nat.pair j k := hk.trans_le (Nat.right_le_pair j k)
  simp [code, h]

private theorem common_limit {f : ℕ → ℕ} {x : K} (hf : StrictMono f)
    (h : Tendsto (fun n ↦ code false (f n)) atTop (𝓝 x)) :
    Tendsto (fun n ↦ code true (f n)) atTop (𝓝 x) := by
  refine tendsto_pi_nhds.mpr fun i ↦ (tendsto_pi_nhds.mp h i).congr' ?_
  filter_upwards [eventually_gt_atTop i] with n hn
  have hi : i < f n := hn.trans_le (hf.id_le _)
  simp [code, hi]

/-- Lift the two coded points to the absolute. -/
def endpoint (b : Bool) (n : ℕ) : C := (proj_surjective (code b n)).choose

private theorem proj_endpoint (b : Bool) (n : ℕ) :
    proj (endpoint b n) = code b n := (proj_surjective (code b n)).choose_spec

private theorem separate_ranges {u v : ℕ → K} {x : K}
    (hu : Tendsto u atTop (𝓝 x)) (hv : Tendsto v atTop (𝓝 x))
    (hd : ∀ m n, u m ≠ v n) :
    SeparatedNhds (range u \ {x}) (range v \ {x}) := by
  apply separatedNhds_iff_disjoint.mpr
  apply completely_normal
  · have hsub : closure (range u \ {x}) ⊆ insert x (range u) :=
      closure_minimal (sdiff_subset.trans (subset_insert _ _)) hu.isCompact_insert_range.isClosed
    refine disjoint_left.mpr ?_
    rintro _ h ⟨⟨n, rfl⟩, hn⟩
    rcases hsub h with he|⟨m, he⟩
    · exact hn he
    exact hd m n he
  have hsub : closure (range v \ {x}) ⊆ insert x (range v) :=
    closure_minimal (sdiff_subset.trans (subset_insert _ _)) hv.isCompact_insert_range.isClosed
  refine disjoint_left.mpr ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩ h
  rcases hsub h with he|⟨n, he⟩
  · exact hm he
  exact hd m n he.symm

private theorem partition {f : ℕ → ℕ} {x : K} (hf : StrictMono f)
    (h : ∀ b, Tendsto (fun n ↦ code b (f n)) atTop (𝓝 x)) :
    ∃ H : Set C, IsClopen H ∧
      ∀ᶠ n in atTop, endpoint false (f n) ∈ H ∧ endpoint true (f n) ∉ H := by
  obtain ⟨U, V, hu, hv, hu', hv', hd⟩ := separate_ranges (h false) (h true)
    (fun _ _ he ↦ Bool.false_ne_true (code_eq he).1)
  let W : Set C := proj ⁻¹' U
  have hw : IsOpen W := hu.preimage continuous_proj
  have he (b : Bool) : ∀ᶠ n in atTop, code b (f n) ≠ x := by
    have hin : Function.Injective (fun n ↦ code b (f n)) := fun _ _ e ↦ hf.injective (code_eq e).2
    have ht := hin.tendsto_cofinite
    rw [Nat.cofinite_eq_atTop] at ht
    exact ht.eventually (finite_singleton x).eventually_cofinite_notMem
  refine ⟨closure W, ⟨isClosed_closure, ExtremallyDisconnected.open_closure W hw⟩, ?_⟩
  filter_upwards [he false, he true] with n h₀ h₁
  constructor
  · apply subset_closure
    change proj (endpoint false (f n)) ∈ U
    rw [proj_endpoint]
    exact hu' ⟨⟨n, rfl⟩, h₀⟩
  have hy : endpoint true (f n) ∈ proj ⁻¹' V := by
    rw [mem_preimage, proj_endpoint]
    exact hv' ⟨⟨n, rfl⟩, h₁⟩
  intro hc
  obtain ⟨p, hp, hw⟩ := mem_closure_iff.mp hc _ (hv.preimage continuous_proj) hy
  exact disjoint_left.mp hd hw hp

/-- Singletons in the absolute with one additional point for each coded pair. -/
inductive Space
  /-- The singleton at a point of the absolute. -/
  | single (y : C)
  /-- The pair with index `n`. -/
  | pair (n : ℕ)

open Space

instance : Nontrivial Space := ⟨pair 0, pair 1, by simp⟩

/-- The represented finite subset of the absolute. -/
def points : Space → Set C
  | single y => {y}
  | pair n => {endpoint false n, endpoint true n}

private theorem finite_points (p : Space) : (points p).Finite := by
  cases p <;> simp [points]

private theorem nonempty_points (p : Space) : (points p).Nonempty := by
  cases p <;> simp [points]

private theorem proj_injOn (p : Space) : InjOn proj (points p) := by
  cases p with
  | single y => exact injOn_singleton _ _
  | pair n =>
    rintro _ (rfl|rfl) _ (rfl|rfl) he
    · rfl
    · rw [proj_endpoint, proj_endpoint] at he
      exact absurd (code_eq he).1 Bool.false_ne_true
    · rw [proj_endpoint, proj_endpoint] at he
      exact absurd (code_eq he.symm).1 Bool.false_ne_true
    rfl

/-- The basic set of points representing subsets of `V`. -/
def basic (V : Set C) : Set Space := {p | points p ⊆ V}

private theorem mono {V W : Set C} (h : V ⊆ W) : basic V ⊆ basic W :=
  fun _ hp ↦ Subset.trans hp h

private theorem mem_single {x : C} {V : Set C} : single x ∈ basic V ↔ x ∈ V :=
  singleton_subset_iff

private theorem mem_pair {n : ℕ} {V : Set C} :
    pair n ∈ basic V ↔ endpoint false n ∈ V ∧ endpoint true n ∈ V := by
  simp [basic, points, insert_subset_iff]

instance : TopologicalSpace Space where
  IsOpen U := ∀ p ∈ U, ∃ V, IsOpen V ∧ p ∈ basic V ∧ basic V ⊆ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, subset_univ _, subset_univ _⟩
  isOpen_inter _ _ hu hv p hp := by
    obtain ⟨V, ho, hx, hs⟩ := hu p hp.1
    obtain ⟨W, ho', hx', hs'⟩ := hv p hp.2
    exact ⟨V ∩ W, ho.inter ho', subset_inter hx hx',
      subset_inter ((mono inter_subset_left).trans hs) ((mono inter_subset_right).trans hs')⟩
  isOpen_sUnion S hs p hp := by
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    obtain ⟨V, ho, hx, hV⟩ := hs U hu p hp
    exact ⟨V, ho, hx, hV.trans (subset_sUnion_of_mem hu)⟩

private theorem open_basic {V : Set C} (hv : IsOpen V) : IsOpen (basic V) :=
  fun _ hp ↦ ⟨V, hv, hp, Subset.rfl⟩

private theorem continuous_single : Continuous single := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨V, ho, h, hs⟩ := hu (single x) hx
  exact ⟨V, fun _ hy ↦ hs (mem_single.mpr hy), ho, mem_single.mp h⟩

private theorem singleton_mem {p : Space} {U : Set Space} (hu : IsOpen U) (hp : p ∈ U)
    {x : C} (hx : x ∈ points p) : single x ∈ U := by
  obtain ⟨V, _, h, hs⟩ := hu p hp
  exact hs (mem_single.mpr (h hx))

private theorem points_mono {p q : Space} (h : p ⤳ q) : points p ⊆ points q := by
  intro x hx
  by_contra hn
  have hq : q ∈ basic ({x} : Set C)ᶜ := by
    rintro _ hy rfl
    exact hn hy
  exact specializes_iff_forall_open.mp h _ (open_basic isClosed_singleton.isOpen_compl) hq hx rfl

private theorem pair_not_subset_single (n : ℕ) (x : C) :
    ¬points (pair n) ⊆ points (single x) := by
  intro h
  have h₀ : endpoint false n = x := h (mem_insert _ _)
  have h₁ : endpoint true n = x := h (mem_insert_of_mem _ rfl)
  have he := congrArg proj (h₀.trans h₁.symm)
  rw [proj_endpoint, proj_endpoint] at he
  exact Bool.false_ne_true (code_eq he).1

instance : T0Space Space where
  t0 := by
    rintro (x|m) (y|n) h
    · exact congrArg single (show x = y from points_mono h.specializes rfl)
    · exact (pair_not_subset_single n x (points_mono h.specializes')).elim
    · exact (pair_not_subset_single m y (points_mono h.specializes)).elim
    have he := points_mono h.specializes (show endpoint false m ∈ points (pair m)
      from mem_insert _ _)
    have aux (b : Bool) (e : endpoint false m = endpoint b n) : pair m = pair n := by
      have hh := congrArg proj e
      rw [proj_endpoint, proj_endpoint] at hh
      exact congrArg pair (code_eq hh).2
    exact he.elim (aux false) (aux true)

/-- A singleton specializes to a pair containing it, with no converse specialization. -/
theorem not_r0 : ¬R0Space Space := by
  intro h
  have hs : single (endpoint false 0) ⤳ pair 0 :=
    specializes_iff_forall_open.mpr fun _ hu hp ↦ singleton_mem hu hp (mem_insert _ _)
  exact pair_not_subset_single _ _ (points_mono hs.symm)

instance : BaireSpace Space where
  baire_property f ho hd := by
    have hg (n : ℕ) : IsOpen (single ⁻¹' f n) := (ho n).preimage continuous_single
    have hgd (n : ℕ) : Dense (single ⁻¹' f n) := by
      refine dense_iff_inter_open.mpr ?_
      rintro V hv ⟨x, hx⟩
      obtain ⟨p, hp, hf⟩ := dense_iff_inter_open.mp (hd n) _ (open_basic hv)
        ⟨single x, mem_single.mpr hx⟩
      obtain ⟨y, hy⟩ := nonempty_points p
      exact ⟨y, hp hy, singleton_mem (ho n) hf hy⟩
    refine dense_iff_inter_open.mpr ?_
    rintro U hu ⟨p, hp⟩
    obtain ⟨V, hv, h, hs⟩ := hu p hp
    obtain ⟨x, hx, hm⟩ := dense_iff_inter_open.mp (dense_iInter_of_isOpen_nat hg hgd)
      V hv ((nonempty_points p).mono h)
    exact ⟨single x, hs (mem_single.mpr hx), mem_iInter.mpr fun n ↦ mem_iInter.mp hm n⟩

instance : CountablePiWeight Space := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := (CountablePiWeight.of_second (X := K)).out
  refine ⟨_, ⟨?_, ?_⟩, hn.image (fun V ↦ basic (proj ⁻¹' V))⟩
  · rintro _ ⟨V, hv, rfl⟩
    obtain ⟨x, hx⟩ := (hb V hv).2
    obtain ⟨y, rfl⟩ := proj_surjective x
    exact ⟨open_basic ((hb V hv).1.preimage continuous_proj), single y, mem_single.mpr hx⟩
  rintro U hu ⟨p, hp⟩
  obtain ⟨W, hw, h, hs⟩ := hu p hp
  obtain ⟨V, ho, hv, hsub⟩ := refine_open hw ((nonempty_points p).mono h)
  obtain ⟨A, ha, hav⟩ := hr V ho hv
  exact ⟨_, mem_image_of_mem _ ha, (mono ((preimage_mono hav).trans hsub)).trans hs⟩

private theorem regular_basic {V : Set C} (hv : IsClopen V) : IsRegularOpen (basic V) := by
  refine Subset.antisymm ?_ (open_basic hv.isOpen).subset_interior_closure
  intro p hp x hx
  by_contra hn
  have hc := interior_subset (singleton_mem isOpen_interior hp hx)
  obtain ⟨q, hq, hq'⟩ := mem_closure_iff.mp hc _ (open_basic hv.isClosed.isOpen_compl)
    (mem_single.mpr hn)
  obtain ⟨y, hy⟩ := nonempty_points q
  exact hq hy (hq' hy)

instance : SemiregularSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds
    (fun _ h ↦ (show IsRegularOpen _ from h).isOpen) ?_⟩
  intro p U hp hu
  obtain ⟨V, ho, hv, hs⟩ := hu p hp
  obtain ⟨W, hw, hb, hsub⟩ := exists_clopen_of_closed_subset_open (finite_points p).isClosed ho hv
  exact ⟨_, regular_basic hw, hb, (mono hsub).trans hs⟩

/-- Every nonempty open set contains pairs of arbitrarily large index. -/
theorem many_pairs {U : Set Space} (hu : IsOpen U) (hn : U.Nonempty) (N : ℕ) :
    ∃ n > N, pair n ∈ U := by
  obtain ⟨p, hp⟩ := hn
  obtain ⟨W, hw, h, hs⟩ := hu p hp
  obtain ⟨V, ho, hv, hsub⟩ := refine_open hw ((nonempty_points p).mono h)
  obtain ⟨j, hj⟩ := (denseRange_denseSeq K).exists_mem_open ho hv
  have he (b : Bool) := (recurrent b j).eventually (ho.eventually_mem hj)
  obtain ⟨k, hk, h₀, h₁⟩ := ((eventually_gt_atTop N).and ((he false).and (he true))).exists
  refine ⟨Nat.pair j k, hk.trans_le (Nat.right_le_pair _ _), hs (mem_pair.mpr ?_)⟩
  constructor
  · exact hsub (by rw [mem_preimage, proj_endpoint]; exact h₀)
  exact hsub (by rw [mem_preimage, proj_endpoint]; exact h₁)

private theorem local_avoidance {f : ℕ → ℕ} {x : K} {H : Set C}
    (h : ∀ b, Tendsto (fun n ↦ code b (f n)) atTop (𝓝 x))
    (ho : IsClopen H) (he : ∀ᶠ n in atTop, endpoint false (f n) ∈ H ∧ endpoint true (f n) ∉ H)
    (p : Space) : ∃ U, IsOpen U ∧ p ∈ U ∧ ∀ᶠ n in atTop, pair (f n) ∉ U := by
  have cell : ∃ G : Set C, IsOpen G ∧ (∀ y ∈ points p, proj y = x → y ∈ G) ∧
      ∀ᶠ n in atTop, pair (f n) ∉ basic G := by
    by_cases hp : ∃ y ∈ points p, proj y = x ∧ y ∈ H
    · obtain ⟨y, hy, hx, hm⟩ := hp
      exact ⟨H, ho.isOpen, fun z hz hzx ↦ (proj_injOn p hy hz (hx.trans hzx.symm)) ▸ hm,
        he.mono fun _ hn hp ↦ hn.2 (mem_pair.mp hp).2⟩
    exact ⟨Hᶜ, ho.isClosed.isOpen_compl, fun z hz hzx hzH ↦ hp ⟨z, hz, hzx, hzH⟩,
      he.mono fun _ hn hp ↦ (mem_pair.mp hp).1 hn.1⟩
  obtain ⟨G, hg, hgx, hge⟩ := cell
  have hf : (proj '' points p \ {x}).Finite :=
    ((finite_points p).image proj).subset sdiff_subset
  obtain ⟨V, W, hv, hw, hV, hW, hd⟩ := normal_separation hf.isClosed
    isClosed_singleton (disjoint_left.mpr (fun _ h₁ h₂ ↦ h₁.2 h₂))
  have away (b : Bool) : ∀ᶠ n in atTop, endpoint b (f n) ∉ proj ⁻¹' V := by
    filter_upwards [(h b).eventually (hw.eventually_mem (hW rfl))] with n hn
    rw [mem_preimage, proj_endpoint]
    exact fun hmem ↦ disjoint_left.mp hd hmem hn
  refine ⟨_, open_basic (hg.union (hv.preimage continuous_proj)), ?_, ?_⟩
  · intro y hy
    by_cases hxy : proj y = x
    · exact Or.inl (hgx y hy hxy)
    exact Or.inr (hV ⟨mem_image_of_mem _ hy, hxy⟩)
  filter_upwards [hge, away false, away true] with n hn h₀ h₁
  intro hp
  obtain ⟨ha, hb⟩ := mem_pair.mp hp
  exact hn (mem_pair.mpr ⟨ha.resolve_right h₀, hb.resolve_right h₁⟩)

/-- Only finitely many pair points belong to a given compact set. -/
theorem bounded_pairs {A : Set Space} (ha : IsCompact A) : ∃ m, ∀ n, pair n ∈ A → n ≤ m := by
  by_contra! h
  have hlarge (m : ℕ) : ∃ n > m, pair n ∈ A := by
    obtain ⟨n, hn, hmn⟩ := h m
    exact ⟨n, hmn, hn⟩
  obtain ⟨g, hg, hm⟩ := Nat.exists_strictMono_subsequence hlarge
  obtain ⟨x, s, hs, ht⟩ := CompactSpace.tendsto_subseq fun i ↦ code false (g i)
  let f := g ∘ s
  have hf : StrictMono f := hg.comp hs
  have hall (b : Bool) : Tendsto (fun n ↦ code b (f n)) atTop (𝓝 x) := by
    cases b
    · exact ht
    exact common_limit hf ht
  obtain ⟨H, ho, he⟩ := partition hf hall
  choose U hu hp hu' using local_avoidance hall ho he
  obtain ⟨F, hF⟩ := ha.elim_finite_subcover U hu (fun p _ ↦ mem_iUnion.mpr ⟨p, hp p⟩)
  obtain ⟨n, hn⟩ := ((eventually_all_finite F.finite_toSet).mpr fun p _ ↦ hu' p).exists
  obtain ⟨p, hpf, hpu⟩ := mem_iUnion₂.mp (hF (hm (s n)))
  exact hn p hpf hpu

instance : CompactTests.Hemicompact Space := by
  refine ⟨fun m ↦ range single ∪ pair '' Iic m, fun m ↦
    (isCompact_range continuous_single).union ((finite_Iic m).image pair).isCompact, ?_⟩
  intro A ha
  obtain ⟨m, hm⟩ := bounded_pairs ha
  refine ⟨m, ?_⟩
  rintro (x|n) hp
  · exact Or.inl (mem_range_self _)
  exact Or.inr (mem_image_of_mem pair (hm n hp))

instance : NowhereLocallyCompactSpace Space where
  out A ha := by
    by_contra h
    obtain ⟨m, hm⟩ := bounded_pairs ha
    obtain ⟨n, hn, hp⟩ := many_pairs isOpen_interior (ne_empty_iff_nonempty.mp h) m
    exact hn.not_ge (hm n (interior_subset hp))

end TopologyByExample.AbsolutePairs
