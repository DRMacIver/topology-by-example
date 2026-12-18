/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChenDcpo
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OmegaOneTopNoetherian
public import TopologyByExample.Theorems.FiniteHomotopyExamples
import all TopologyByExample.Theorems.PairLoops
import Mathlib.Tactic.Lemma

/-!
# `TopologyByExample.Spaces.LeafBundle007`

Sparse DAG bundle of 7 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.DomainFullT4
section _Consolidated_001

/-!
# Intersecting closed and open sets in domains

The least point, when present, witnesses ultraconnectedness. When there
are two minimal points on separate branches, testing hyperconnectedness
and normality distinguishes the resulting spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem least_point (p : X) (h : ∀ x, SpecLE p x) : UltraconnectedSpace X :=
  ⟨fun x y ↦ ⟨p, h x, h y⟩⟩

private theorem directed_points (h : ∀ x y : X, ∃ z, SpecLE x z ∧ SpecLE y z) :
    PreirreducibleSpace X := by
  constructor
  rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
  obtain ⟨z, ha, hb⟩ := h x y
  exact ⟨z, trivial, specLE_iff_forall_isOpen.mp ha U hu hx,
    specLE_iff_forall_isOpen.mp hb V hv hy⟩

private theorem greatest_point (p : X) (h : ∀ x, SpecLE x p) : PreirreducibleSpace X :=
  directed_points fun x y ↦ ⟨p, h x, h y⟩

/-- The point omitting all letters at height zero lies below every point. -/
theorem ChenDcpo.ultraconnectedSpace : UltraconnectedSpace ChenDcpo :=
  least_point (ground fun _ ↦ Finset.univ) fun x ↦
    spec_iff.mpr ⟨x.val.low, fun _ ↦ Finset.subset_univ _⟩

/-- Zero lies in all singleton closures. -/
theorem NatUpperSpace.ultraconnectedSpace : UltraconnectedSpace NatUpperSpace :=
  least_point ⟨0⟩ fun _ ↦ specLE_iff.mpr (Nat.zero_le _)

/-- Intersect two rays by taking a maximum. -/
theorem NatUpperSpace.preirreducibleSpace : PreirreducibleSpace NatUpperSpace :=
  directed_points fun x y ↦ ⟨⟨max x.val y.val⟩, specLE_iff.mpr (le_max_left _ _),
    specLE_iff.mpr (le_max_right _ _)⟩

/-- Zero lies in all singleton closures. -/
theorem NatTopScottSpace.ultraconnectedSpace : UltraconnectedSpace NatTopScottSpace :=
  least_point ⟨⊥⟩ fun _ ↦ specLE_iff.mpr bot_le

/-- The top belongs to every nonempty open. -/
theorem NatTopScottSpace.preirreducibleSpace : PreirreducibleSpace NatTopScottSpace :=
  greatest_point ⟨⊤⟩ fun _ ↦ specLE_iff.mpr le_top

/-- Zero lies in all singleton closures. -/
theorem NatTwoTopsAlexSpace.ultraconnectedSpace : UltraconnectedSpace NatTwoTopsAlexSpace := by
  apply least_point ⟨Sum.inl 0⟩
  rintro ⟨n | b⟩
  · exact specLE_iff.mpr (Or.inr (Or.inr ⟨0, n, rfl, rfl, Nat.zero_le _⟩))
  · exact specLE_iff.mpr (Or.inr (Or.inl ⟨rfl, rfl⟩))

/-- Zero lies in all singleton closures. -/
theorem OmegaOneSuccScottSpace.ultraconnectedSpace : UltraconnectedSpace OmegaOneSuccScottSpace :=
  least_point ⟨⊥⟩ fun _ ↦ specLE_iff.mpr bot_le

/-- The top belongs to every nonempty open. -/
theorem OmegaOneSuccScottSpace.preirreducibleSpace : PreirreducibleSpace OmegaOneSuccScottSpace :=
  greatest_point ⟨⊤⟩ fun _ ↦ specLE_iff.mpr le_top

/-- The empty set lies in all singleton closures. -/
theorem PowerNatScottSpace.ultraconnectedSpace : UltraconnectedSpace PowerNatScottSpace :=
  least_point ⟨∅⟩ fun _ ↦ specLE_iff.mpr (empty_subset _)

/-- The full set belongs to every nonempty open. -/
theorem PowerNatScottSpace.preirreducibleSpace : PreirreducibleSpace PowerNatScottSpace :=
  greatest_point ⟨univ⟩ fun _ ↦ specLE_iff.mpr (subset_univ _)

/-- Zero lies in all singleton closures. -/
theorem UnitIntervalScottSpace.ultraconnectedSpace : UltraconnectedSpace UnitIntervalScottSpace :=
  least_point zero fun x ↦ specLE_iff.mpr x.val.property.1

/-- One belongs to every nonempty open. -/
theorem UnitIntervalScottSpace.preirreducibleSpace : PreirreducibleSpace UnitIntervalScottSpace :=
  greatest_point one fun x ↦ specLE_iff.mpr x.val.property.2

namespace SierpinskiCube

private theorem spec {x y : SierpinskiCube} (h : ∀ i, x i → y i) : SpecLE x y := by
  rw [specLE_iff_forall_isOpen]
  intro U hu hx
  obtain ⟨I, u, hh, hsub⟩ := isOpen_pi_iff.mp hu x hx
  exact hsub fun i hi ↦ IsUpper.isUpperSet_of_isOpen (hh i hi).1 (h i) (hh i hi).2

/-- The all-false point lies in all singleton closures. -/
theorem ultraconnectedSpace : UltraconnectedSpace SierpinskiCube :=
  least_point (fun _ ↦ False) fun _ ↦ spec fun _ ↦ False.elim

/-- The all-true point belongs to every nonempty open. -/
theorem preirreducibleSpace : PreirreducibleSpace SierpinskiCube :=
  greatest_point (fun _ ↦ True) fun _ ↦ spec fun _ _ ↦ trivial

end SierpinskiCube

namespace SpecRealSpace

/-- The generic point belongs to every nonempty open. -/
theorem preirreducibleSpace : PreirreducibleSpace SpecRealSpace :=
  greatest_point ⟨none⟩ fun _ ↦ specLE_iff.mpr (Or.inr rfl)

/-- Two distinct reals give disjoint singleton closures. -/
theorem not_ultraconnectedSpace : ¬ UltraconnectedSpace SpecRealSpace := by
  intro h
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty ⟨some 0⟩ ⟨some 1⟩
  have a := (specLE_iff.mp ha).resolve_right (by simp)
  have b := (specLE_iff.mp hb).resolve_right (by simp)
  simpa only [mk.injEq, Option.some.injEq, zero_ne_one] using a.symm.trans b

end SpecRealSpace

namespace OmegaOneTwoCopiesAlexSpace

/-- A point of strictly larger height lies above both given points. -/
theorem preirreducibleSpace : PreirreducibleSpace OmegaOneTwoCopiesAlexSpace := by
  apply directed_points
  intro x y
  let α := max x.val.1 y.val.1
  exact ⟨⟨Order.succ α, false⟩, specLE_iff.mpr (Or.inr
    (lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ _))),
    specLE_iff.mpr (Or.inr (lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _)))⟩

/-- No point lies below both copies of zero. -/
theorem not_ultraconnectedSpace : ¬ UltraconnectedSpace OmegaOneTwoCopiesAlexSpace := by
  intro h
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty ⟨⊥, false⟩ ⟨⊥, true⟩
  have a := (specLE_iff.mp ha).resolve_right (not_lt.mpr bot_le)
  have b := (specLE_iff.mp hb).resolve_right (not_lt.mpr bot_le)
  cases a.symm.trans b

end OmegaOneTwoCopiesAlexSpace

namespace TwoChainsTopScottSpace

/-- The common top belongs to every nonempty open. -/
theorem preirreducibleSpace : PreirreducibleSpace TwoChainsTopScottSpace :=
  greatest_point ⟨Sum.inr ()⟩ fun _ ↦ specLE_iff.mpr (Or.inl rfl)

/-- The two chains have no common lower bound. -/
theorem not_ultraconnectedSpace : ¬ UltraconnectedSpace TwoChainsTopScottSpace := by
  intro h
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty
    ⟨Sum.inl (0, false)⟩ ⟨Sum.inl (0, true)⟩
  obtain ⟨_, _, _, hz, he, -⟩ := (specLE_iff.mp ha).resolve_left (by simp)
  obtain ⟨_, _, _, hz', he', -⟩ := (specLE_iff.mp hb).resolve_left (by simp)
  simp only [Sum.inl.injEq, Prod.mk.injEq] at he he'
  have hd := hz.symm.trans hz'
  simp only [← he.2, ← he'.2, Sum.inl.injEq, Prod.mk.injEq, Bool.false_eq_true, and_false] at hd

end TwoChainsTopScottSpace

namespace TwoOmegaOneTopScottSpace

/-- The common top belongs to every nonempty open. -/
theorem preirreducibleSpace : PreirreducibleSpace TwoOmegaOneTopScottSpace :=
  greatest_point ⟨Sum.inr ()⟩ fun _ ↦ specLE_iff.mpr (Or.inl rfl)

/-- The two chains have no common lower bound. -/
theorem not_ultraconnectedSpace : ¬ UltraconnectedSpace TwoOmegaOneTopScottSpace := by
  intro h
  obtain ⟨z, ha, hb⟩ := h.closure_inter_closure_nonempty
    ⟨Sum.inl (⊥, false)⟩ ⟨Sum.inl (⊥, true)⟩
  obtain ⟨_, _, _, hz, he, -⟩ := (specLE_iff.mp ha).resolve_left (by simp)
  obtain ⟨_, _, _, hz', he', -⟩ := (specLE_iff.mp hb).resolve_left (by simp)
  simp only [Sum.inl.injEq, Prod.mk.injEq] at he he'
  have hd := hz.symm.trans hz'
  simp only [← he.2, ← he'.2, Sum.inl.injEq, Prod.mk.injEq, Bool.false_eq_true, and_false] at hd

end TwoOmegaOneTopScottSpace

namespace NonCoherentAlexandrovSpace

/-- The two minimal points are closed, but their neighbourhoods share every natural. -/
theorem not_normalSpace : ¬ NormalSpace NonCoherentAlexandrovSpace := by
  intro h
  let p (b : Bool) : NonCoherentAlexandrovSpace := ⟨Sum.inl b⟩
  have cl (b) : IsClosed ({p b} : Set NonCoherentAlexandrovSpace) := by
    apply isClosed_of_closure_subset
    intro x hx
    exact (specLE_iff.mp hx).resolve_right (by simp [p])
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ :=
    normal_separation (cl false) (cl true) (by simp [p])
  have below (b) : SpecLE (p b) ⟨Sum.inr 0⟩ := specLE_iff.mpr (Or.inr ⟨rfl, rfl⟩)
  exact disjoint_left.mp hd
    (specLE_iff_forall_isOpen.mp (below false) U hu (ha rfl))
    (specLE_iff_forall_isOpen.mp (below true) V hv (hb rfl))

/-- Each natural number is isolated. -/
theorem isolated (n : ℕ) : IsOpen ({⟨Sum.inr n⟩} : Set NonCoherentAlexandrovSpace) := by
  apply isOpen_iff.mpr
  rintro x rfl y (rfl | h)
  · rfl
  · simp only [Sum.isLeft_inr, Bool.false_eq_true, false_and] at h

/-- A maximal point is isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint NonCoherentAlexandrovSpace :=
  ⟨_, isolated 0⟩

/-- Distinct natural numbers have disjoint singleton neighbourhoods. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace NonCoherentAlexandrovSpace := by
  intro h
  obtain ⟨z, -, rfl, hz⟩ := h.isPreirreducible_univ _ _ (isolated 0) (isolated 1)
    ⟨_, trivial, rfl⟩ ⟨_, trivial, rfl⟩
  cases hz

/-- Join all points to the natural number zero by paths through a minimal point. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace NonCoherentAlexandrovSpace := by
  let p : NonCoherentAlexandrovSpace := ⟨Sum.inr 0⟩
  have aux (x : NonCoherentAlexandrovSpace) : Joined x p := by
    obtain ⟨b, hb⟩ : ∃ b : Bool, SpecLE ⟨Sum.inl b⟩ x := by
      rcases x with ⟨b | n⟩
      · exact ⟨b, specLE_iff.mpr (Or.inl rfl)⟩
      · exact ⟨false, specLE_iff.mpr (Or.inr ⟨rfl, rfl⟩)⟩
    have hp : SpecLE ⟨Sum.inl b⟩ p := specLE_iff.mpr (Or.inr ⟨rfl, rfl⟩)
    exact ((specLE_iff_specializes.mp hb).joinedIn (F := univ) trivial trivial).joined.trans
      ((specLE_iff_specializes.mp hp).joinedIn (F := univ) trivial trivial).joined.symm
  exact ⟨fun x y ↦ (aux x).trans (aux y).symm⟩

end NonCoherentAlexandrovSpace

namespace NatTwoTopsAlexSpace

/-- Each top point is isolated. -/
theorem isolated (b : Bool) : IsOpen ({⟨Sum.inr b⟩} : Set NatTwoTopsAlexSpace) := by
  apply isOpen_iff.mpr
  rintro x rfl y (rfl | h | ⟨_, _, h, -⟩)
  · rfl
  · simp only [Sum.isLeft_inr, Bool.false_eq_true, false_and] at h
  · cases h

/-- A top point is isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint NatTwoTopsAlexSpace :=
  ⟨_, isolated false⟩

/-- The two top points have disjoint singleton neighbourhoods. -/
theorem not_preirreducibleSpace : ¬ PreirreducibleSpace NatTwoTopsAlexSpace := by
  intro h
  obtain ⟨z, -, rfl, hz⟩ := h.isPreirreducible_univ _ _ (isolated false) (isolated true)
    ⟨_, trivial, rfl⟩ ⟨_, trivial, rfl⟩
  cases hz

end NatTwoTopsAlexSpace

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.KhalimskyFan
section _Consolidated_002

/-!
# The Khalimsky fan

The *Khalimsky fan* consists of countably many copies of the Khalimsky ray `ℕ` (where even points
are open singletons and odd points `n` have minimal neighbourhood `{n - 1, n, n + 1}`) together with
a common limit point `top`, whose neighbourhoods contain a tail `[N_i, ∞)` of each ray `i`.

## Main results

* `KhalimskyFan.instCountable`: countable.
* `KhalimskyFan.instScatteredSpace`: scattered.
* `KhalimskyFan.not_firstCountableTopology`: not first countable (by diagonalisation at `top`).
* `KhalimskyFan.instLocallyPathConnectedSpace`: locally path connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- The Khalimsky fan: a limit point `top` together with countably many Khalimsky rays `ray i n`
(`i, n : ℕ`), where even `n` are open singletons and odd `n` have minimal neighbourhood
`{n - 1, n, n + 1}`. -/
inductive KhalimskyFan : Type
  | top
  | ray (i n : ℕ)
  deriving DecidableEq

namespace KhalimskyFan

/-- The topology on the Khalimsky fan: on each ray, any open set containing an odd point contains
its two neighbours; any open set containing `top` contains a tail of every ray. -/
instance instTopologicalSpace : TopologicalSpace KhalimskyFan where
  IsOpen U :=
    (∀ i n, n % 2 = 1 → ray i n ∈ U → ray i (n - 1) ∈ U ∧ ray i (n + 1) ∈ U) ∧
    (top ∈ U → ∀ i, ∃ N, ∀ n, N ≤ n → ray i n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ ⟨trivial, trivial⟩, fun _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht :=
    ⟨fun i n hn hst ↦
      ⟨⟨(hs.1 i n hn hst.1).1, (ht.1 i n hn hst.2).1⟩,
       ⟨(hs.1 i n hn hst.1).2, (ht.1 i n hn hst.2).2⟩⟩,
     fun htop i ↦ by
      obtain ⟨N₁, hN₁⟩ := hs.2 htop.1 i
      obtain ⟨N₂, hN₂⟩ := ht.2 htop.2 i
      exact ⟨max N₁ N₂, fun n hn ↦ ⟨hN₁ n (le_of_max_le_left hn), hN₂ n (le_of_max_le_right hn)⟩⟩⟩
  isOpen_sUnion S hS :=
    ⟨fun i n hn ⟨t, htS, hnt⟩ ↦
      ⟨⟨t, htS, ((hS t htS).1 i n hn hnt).1⟩, ⟨t, htS, ((hS t htS).1 i n hn hnt).2⟩⟩,
     fun ⟨t, htS, htop⟩ i ↦ by
      obtain ⟨N, hN⟩ := (hS t htS).2 htop i
      exact ⟨N, fun n hn ↦ ⟨t, htS, hN n hn⟩⟩⟩

/-- The Khalimsky fan is nonempty. -/
instance instNonempty : Nonempty KhalimskyFan := ⟨top⟩

/-- The Khalimsky fan has at least two points. -/
instance instNontrivial : Nontrivial KhalimskyFan := ⟨⟨top, ray 0 0, by simp⟩⟩

/-- The Khalimsky fan is countable. -/
instance instCountable : Countable KhalimskyFan := by
  let f : KhalimskyFan → Option (ℕ × ℕ)
    | top => none
    | ray i n => some (i, n)
  have hf : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> simp_all [f]
  exact hf.countable

/-! ### Basic open sets -/

/-- Even ray points are isolated. -/
lemma isOpen_singleton_even (i n : ℕ) (hn : n % 2 = 0) :
    IsOpen ({ray i n} : Set KhalimskyFan) := by
  refine ⟨fun j m hm hmem ↦ ?_, fun htop ↦ ?_⟩
  · simp only [mem_singleton_iff, ray.injEq] at hmem
    omega
  · simp only [mem_singleton_iff, reduceCtorEq] at htop

/-- The minimal open neighbourhood `{ray i (n - 1), ray i n, ray i (n + 1)}` of an odd ray point. -/
def oddNbhd (i n : ℕ) : Set KhalimskyFan := {ray i (n - 1), ray i n, ray i (n + 1)}

lemma isOpen_oddNbhd (i n : ℕ) (hn : n % 2 = 1) : IsOpen (oddNbhd i n) := by
  refine ⟨fun j m hm hmem ↦ ?_, fun htop ↦ ?_⟩
  · simp only [oddNbhd, mem_insert_iff, mem_singleton_iff, ray.injEq] at hmem
    rcases hmem with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · omega
    · exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
    · omega
  · simp only [oddNbhd, mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self] at htop

/-- The basic open neighbourhood of `top` determined by `f : ℕ → ℕ`: `top` together with the tail
`[2 * f i, ∞)` of each ray `i`. -/
def topNbhd (f : ℕ → ℕ) : Set KhalimskyFan :=
  {x | x = top ∨ ∃ i n, x = ray i n ∧ 2 * f i ≤ n}

lemma top_mem_topNbhd (f : ℕ → ℕ) : top ∈ topNbhd f := Or.inl rfl

lemma isOpen_topNbhd (f : ℕ → ℕ) : IsOpen (topNbhd f) := by
  refine ⟨fun i n hn hmem ↦ ?_, fun _ i ↦ ⟨2 * f i, fun n hn ↦ Or.inr ⟨i, n, rfl, hn⟩⟩⟩
  rcases hmem with htop | ⟨j, m, heq, hle⟩
  · simp only [reduceCtorEq] at htop
  · simp only [ray.injEq] at heq
    obtain ⟨rfl, rfl⟩ := heq
    exact ⟨Or.inr ⟨i, n - 1, rfl, by omega⟩, Or.inr ⟨i, n + 1, rfl, by omega⟩⟩

/-! ### Scattered -/

/-- The Khalimsky fan is scattered. -/
instance instScatteredSpace : ScatteredSpace KhalimskyFan := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  have hno_even : ∀ i n, n % 2 = 0 → ray i n ∉ s := by
    intro i n hn hmem
    have hacc := hs (ray i n) hmem
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨hyU, _⟩, hyne⟩ := hacc {ray i n} ((isOpen_singleton_even i n hn).mem_nhds rfl)
    exact hyne hyU
  have hno_odd : ∀ i n, n % 2 = 1 → ray i n ∉ s := by
    intro i n hn hmem
    have hacc := hs (ray i n) hmem
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨hyU, hys⟩, hyne⟩ :=
      hacc (oddNbhd i n) ((isOpen_oddNbhd i n hn).mem_nhds (Or.inr (Or.inl rfl)))
    rcases hyU with rfl | rfl | rfl
    · exact hno_even i (n - 1) (by omega) hys
    · exact hyne rfl
    · exact hno_even i (n + 1) (by omega) hys
  obtain ⟨x, hxs⟩ := ne_empty_iff_nonempty.1 hne
  cases x with
  | ray i n =>
    rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
    · exact hno_even i n h0 hxs
    · exact hno_odd i n h1 hxs
  | top =>
    have hacc := hs top hxs
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨_, hys⟩, hyne⟩ := hacc univ univ_mem
    cases y with
    | top => exact hyne rfl
    | ray i n =>
      rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
      · exact hno_even i n h0 hys
      · exact hno_odd i n h1 hys

/-! ### Not first countable -/

/-- The Khalimsky fan is not first countable, by diagonalisation at `top`. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology KhalimskyFan := by
  intro hfc
  obtain ⟨U, hU⟩ := (𝓝 (top : KhalimskyFan)).exists_antitone_basis
  have hU_tail : ∀ i, ∃ N, ∀ n, N ≤ n → ray i n ∈ U i := fun i ↦ by
    obtain ⟨V, hVU, hVopen, hVtop⟩ := mem_nhds_iff.1 (hU.mem i)
    obtain ⟨N, hN⟩ := hVopen.2 hVtop i
    exact ⟨N, fun n hn ↦ hVU (hN n hn)⟩
  choose N hN using hU_tail
  let f : ℕ → ℕ := fun i ↦ N i + 1
  have hf_nhds : topNbhd f ∈ 𝓝 (top : KhalimskyFan) :=
    (isOpen_topNbhd f).mem_nhds (top_mem_topNbhd f)
  obtain ⟨i, hi⟩ := hU.mem_iff.1 hf_nhds
  have hmem : ray i (N i) ∈ topNbhd f := hi (hN i (N i) le_rfl)
  rcases hmem with htop | ⟨j, m, heq, hle⟩
  · simp only [reduceCtorEq] at htop
  · simp only [ray.injEq] at heq
    obtain ⟨rfl, rfl⟩ := heq
    simp only [f] at hle
    omega

/-! ### Locally path connected -/

section LocallyPathConnected

/-- The discrete Khalimsky map `κ : ℝ → ℕ`: maps positive integers `k` to the odd integer
`2 * k - 1` and all other nonnegative reals `x` to the even integer `2 * ⌊x⌋₊`. -/
private def kappa (x : ℝ) : ℕ :=
  if x = (⌊x⌋₊ : ℝ) ∧ 0 < ⌊x⌋₊ then 2 * ⌊x⌋₊ - 1 else 2 * ⌊x⌋₊

private lemma kappa_ge {x : ℝ} {k : ℕ} (hx : (k : ℝ) < x) : 2 * k ≤ kappa x := by
  have hfl : k ≤ ⌊x⌋₊ := Nat.le_floor hx.le
  unfold kappa
  split_ifs with h
  · have hlt : k < ⌊x⌋₊ := by
      have : (k : ℝ) < (⌊x⌋₊ : ℝ) := h.1 ▸ hx
      exact_mod_cast this
    omega
  · omega

private lemma kappa_of_nonneg_int_add_half (k : ℕ) : kappa ((k : ℝ) + 1 / 2) = 2 * k := by
  have hfl : ⌊(k : ℝ) + 1 / 2⌋₊ = k := by
    rw [Nat.floor_eq_iff (by positivity)]
    constructor <;> linarith
  have hne : (k : ℝ) + 1 / 2 ≠ (⌊(k : ℝ) + 1 / 2⌋₊ : ℝ) := by
    rw [hfl]; linarith
  unfold kappa
  rw [hfl]
  simp only [one_div, add_eq_left, inv_eq_zero, OfNat.ofNat_ne_zero, false_and, ↓reduceIte]

private lemma kappa_of_pos_nat (k : ℕ) : kappa ((k + 1 : ℕ) : ℝ) = 2 * k + 1 := by
  have hfl : ⌊((k + 1 : ℕ) : ℝ)⌋₊ = k + 1 := Nat.floor_natCast (k + 1)
  unfold kappa
  rw [hfl]
  have hcond : ((k + 1 : ℕ) : ℝ) = ((k + 1 : ℕ) : ℝ) ∧ 0 < k + 1 := ⟨rfl, Nat.succ_pos k⟩
  rw [ite_eq_left hcond]
  omega

/-- For each ray `i`, `x ↦ ray i (kappa x)` is continuous on `[0, ∞)`. -/
private lemma continuousOn_ray_kappa (i : ℕ) :
    ContinuousOn (fun x : ℝ ↦ ray i (kappa x)) (Ici 0) := by
  intro x hx
  rw [ContinuousWithinAt, tendsto_nhds]
  intro U hU hmem
  by_cases hcond : x = (⌊x⌋₊ : ℝ) ∧ 0 < ⌊x⌋₊
  · have hk : kappa x = 2 * ⌊x⌋₊ - 1 := by unfold kappa; exact ite_eq_left hcond
    have hodd : (2 * ⌊x⌋₊ - 1) % 2 = 1 := by omega
    have hmem' : ray i (2 * ⌊x⌋₊ - 1) ∈ U := hk ▸ hmem
    have hnb := hU.1 i (2 * ⌊x⌋₊ - 1) hodd hmem'
    have hlt1 : ((⌊x⌋₊ - 1 : ℕ) : ℝ) < x := by
      conv_rhs => rw [hcond.1]
      exact_mod_cast Nat.sub_lt hcond.2 Nat.one_pos
    have hlt2 : x < ((⌊x⌋₊ + 1 : ℕ) : ℝ) := by
      conv_lhs => rw [hcond.1]
      exact_mod_cast Nat.lt_succ_self ⌊x⌋₊
    refine mem_nhdsWithin_of_mem_nhds (mem_of_superset (Ioo_mem_nhds hlt1 hlt2) fun y hy ↦ ?_)
    have hy0 : 0 ≤ y := le_trans (Nat.cast_nonneg _) hy.1.le
    rcases lt_trichotomy y x with hyx | rfl | hxy
    · have hfly : ⌊y⌋₊ = ⌊x⌋₊ - 1 := by
        rw [Nat.floor_eq_iff hy0]
        refine ⟨hy.1.le, ?_⟩
        have : (((⌊x⌋₊ - 1 : ℕ) : ℝ) + 1) = (⌊x⌋₊ : ℝ) := by
          have := hcond.2
          exact_mod_cast Nat.sub_add_cancel this
        rw [this, ← hcond.1]
        exact hyx
      have hne : y ≠ (⌊y⌋₊ : ℝ) := by rw [hfly]; exact ne_of_gt hy.1
      have hky : kappa y = 2 * ⌊x⌋₊ - 1 - 1 := by
        unfold kappa
        rw [ite_eq_right (fun h ↦ hne h.1), hfly]
        omega
      change ray i (kappa y) ∈ U
      rw [hky]
      exact hnb.1
    · exact hmem
    · have hfly : ⌊y⌋₊ = ⌊x⌋₊ := by
        rw [Nat.floor_eq_iff hy0]
        refine ⟨hcond.1 ▸ hxy.le, ?_⟩
        exact_mod_cast hy.2
      have hne : y ≠ (⌊y⌋₊ : ℝ) := by rw [hfly, ← hcond.1]; exact ne_of_gt hxy
      have hky : kappa y = 2 * ⌊x⌋₊ - 1 + 1 := by
        unfold kappa
        rw [ite_eq_right (fun h ↦ hne h.1), hfly]
        omega
      change ray i (kappa y) ∈ U
      rw [hky]
      exact hnb.2
  · have hlt2 : x < ((⌊x⌋₊ + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.lt_floor_add_one x
    by_cases hx0 : x = 0
    · subst hx0
      refine mem_nhdsWithin.2 ⟨Iio 1, isOpen_Iio, by norm_num, fun y ⟨hy1, hy0⟩ ↦ ?_⟩
      have hfly : ⌊y⌋₊ = 0 := Nat.floor_eq_zero.2 hy1
      have hky : kappa y = kappa 0 := by
        unfold kappa
        simp only [hfly, CharP.cast_eq_zero, lt_self_iff_false, and_false, ↓reduceIte, mul_zero,
            Nat.floor_zero]
      change ray i (kappa y) ∈ U
      rw [hky]
      exact hmem
    · have hgt : (⌊x⌋₊ : ℝ) < x := by
        rcases lt_or_eq_of_le (Nat.floor_le hx) with hlt | heq
        · exact hlt
        · have hfl0 : ⌊x⌋₊ = 0 := by
            by_contra hpos
            exact hcond ⟨heq.symm, Nat.pos_of_ne_zero hpos⟩
          rw [hfl0] at heq
          exact absurd heq.symm (by simpa using hx0)
      refine mem_nhdsWithin_of_mem_nhds (mem_of_superset (Ioo_mem_nhds hgt hlt2) fun y hy ↦ ?_)
      have hy0 : 0 ≤ y := le_trans (Nat.cast_nonneg _) hy.1.le
      have hfly : ⌊y⌋₊ = ⌊x⌋₊ := by
        rw [Nat.floor_eq_iff hy0]
        exact ⟨hy.1.le, by exact_mod_cast hy.2⟩
      have hne : y ≠ (⌊y⌋₊ : ℝ) := by rw [hfly]; exact ne_of_gt hy.1
      have hky : kappa y = kappa x := by
        unfold kappa
        rw [ite_eq_right (fun h ↦ hne h.1), ite_eq_right hcond, hfly]
      change ray i (kappa y) ∈ U
      rw [hky]
      exact hmem

/-- A step path from an odd ray point `ray i n` to its neighbour `ray i m` (where `m = n - 1` or
`m = n + 1`), staying inside `oddNbhd i n`. -/
private lemma joinedIn_oddNbhd (i n : ℕ) (hn : n % 2 = 1) (m : ℕ)
    (hm : m = n - 1 ∨ m = n + 1) : JoinedIn (oddNbhd i n) (ray i n) (ray i m) := by
  let γ : unitInterval → KhalimskyFan := fun t ↦ if t = 0 then ray i n else ray i m
  have hcont : Continuous γ := by
    rw [continuous_def]
    intro U hU
    by_cases h1 : ray i n ∈ U
    · have h2 : ray i m ∈ U := by
        rcases hm with rfl | rfl
        · exact (hU.1 i n hn h1).1
        · exact (hU.1 i n hn h1).2
      have : γ ⁻¹' U = univ := by
        ext t; simp only [mem_preimage, mem_univ, iff_true, γ]
        split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · by_cases h2 : ray i m ∈ U
      · have : γ ⁻¹' U = ({0} : Set unitInterval)ᶜ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, γ]
          by_cases ht : t = 0
          · simp only [ht, ↓reduceIte, h1, not_true_eq_false]
          · simp only [ht, ↓reduceIte, h2, not_false_eq_true]
        rw [this]; exact isClosed_singleton.isOpen_compl
      · have : γ ⁻¹' U = ∅ := by
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false, γ]
          split_ifs <;> assumption
        rw [this]; exact isOpen_empty
  refine ⟨⟨⟨γ, hcont⟩, by simp [γ], by simp [γ]⟩, fun t ↦ ?_⟩
  simp only [Path.coe_mk_mk, γ]
  split_ifs
  · exact Or.inr (Or.inl rfl)
  · rcases hm with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inr rfl)

/-- Every `oddNbhd i n` (for `n` odd) is path-connected. -/
private lemma isPathConnected_oddNbhd (i n : ℕ) (hn : n % 2 = 1) :
    IsPathConnected (oddNbhd i n) := by
  refine ⟨ray i n, Or.inr (Or.inl rfl), fun y hy ↦ ?_⟩
  rcases hy with rfl | rfl | rfl
  · exact joinedIn_oddNbhd i n hn (n - 1) (Or.inl rfl)
  · exact JoinedIn.refl (Or.inr (Or.inl rfl))
  · exact joinedIn_oddNbhd i n hn (n + 1) (Or.inr rfl)

/-- Every basic open neighbourhood `topNbhd f` of `top` is path-connected. -/
private lemma isPathConnected_topNbhd (f : ℕ → ℕ) : IsPathConnected (topNbhd f) := by
  refine ⟨top, top_mem_topNbhd f, fun y hy ↦ ?_⟩
  rcases hy with rfl | ⟨i, m, rfl, hle⟩
  · exact JoinedIn.refl (top_mem_topNbhd f)
  · -- Choose `x₀ > f i` with `kappa x₀ = m`.
    have hex : ∃ x₀ : ℝ, (f i : ℝ) < x₀ ∧ kappa x₀ = m := by
      rcases Nat.mod_two_eq_zero_or_one m with hm0 | hm1
      · refine ⟨((m / 2 : ℕ) : ℝ) + 1 / 2, ?_, ?_⟩
        · have : (f i : ℝ) ≤ ((m / 2 : ℕ) : ℝ) := by
            exact_mod_cast (show f i ≤ m / 2 by omega)
          linarith
        · rw [kappa_of_nonneg_int_add_half]; omega
      · refine ⟨(((m / 2) + 1 : ℕ) : ℝ), ?_, ?_⟩
        · have : f i < m / 2 + 1 := by omega
          exact_mod_cast this
        · rw [kappa_of_pos_nat]; omega
    obtain ⟨x₀, hx₀_gt, hx₀_eq⟩ := hex
    let g : ℝ → ℝ := fun t ↦ x₀ + (1 / t - 1)
    let γ : unitInterval → KhalimskyFan := fun t ↦
      if t.val = 0 then top else ray i (kappa (g t.val))
    have hcont : Continuous γ := by
      rw [continuous_iff_continuousAt]
      intro t
      by_cases ht : t.val = 0
      · rw [ContinuousAt, tendsto_nhds]
        intro U hU hmem
        have htop : top ∈ U := by
          have : γ t = top := ite_eq_left ht
          rwa [this] at hmem
        obtain ⟨N, hN⟩ := hU.2 htop i
        let δ : ℝ := 1 / ((N + 3 : ℕ) : ℝ)
        have hδpos : 0 < δ := by positivity
        have hopen : IsOpen {s : unitInterval | s.val < δ} :=
          isOpen_Iio.preimage continuous_subtypeVal
        refine mem_of_superset (hopen.mem_nhds (by simpa [ht] using hδpos)) fun s hs ↦ ?_
        change γ s ∈ U
        by_cases hs0 : s.val = 0
        · rw [show γ s = top from ite_eq_left hs0]; exact htop
        · rw [show γ s = ray i (kappa (g s.val)) from ite_eq_right hs0]
          have hspos : 0 < s.val := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
          have hinv : ((N + 3 : ℕ) : ℝ) < 1 / s.val := by
            rw [lt_div_iff₀ hspos]
            have hlt : s.val < 1 / ((N + 3 : ℕ) : ℝ) := hs
            have h1 := (lt_div_iff₀ (by positivity : (0 : ℝ) < ((N + 3 : ℕ) : ℝ))).1 hlt
            linarith
          have hgx : ((N + 1 : ℕ) : ℝ) < g s.val := by
            have hx0_nonneg : (0 : ℝ) ≤ x₀ := le_trans (Nat.cast_nonneg _) hx₀_gt.le
            simp only [g]
            push_cast at hinv ⊢
            linarith
          have hkN : N ≤ kappa (g s.val) := by
            have := kappa_ge hgx
            omega
          exact hN _ hkN
      · have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht)
        have hg_cont : ContinuousAt (fun s : unitInterval ↦ g s.val) t := by
          have h1 : ContinuousAt (fun r : ℝ ↦ x₀ + (1 / r - 1)) t.val :=
            continuousAt_const.add
              ((continuousAt_const.div continuousAt_id ht).sub continuousAt_const)
          exact h1.comp continuous_subtypeVal.continuousAt
        have hg_nonneg : 0 ≤ g t.val := by
          have h1 : 1 ≤ 1 / t.val := one_le_one_div htpos t.property.2
          have hx0_nonneg : (0 : ℝ) ≤ x₀ := le_trans (Nat.cast_nonneg _) hx₀_gt.le
          simp only [g]; linarith
        have hopen_pos : IsOpen {s : unitInterval | 0 < s.val} :=
          isOpen_Ioi.preimage continuous_subtypeVal
        have hmaps : MapsTo (fun s : unitInterval ↦ g s.val) {s : unitInterval | 0 < s.val}
            (Ici 0) := fun s hs ↦ by
          have h1 : 1 ≤ 1 / s.val := one_le_one_div hs s.property.2
          have hx0_nonneg : (0 : ℝ) ≤ x₀ := le_trans (Nat.cast_nonneg _) hx₀_gt.le
          simp only [g, mem_Ici]; linarith
        have hcomp_within : ContinuousWithinAt
            ((fun r : ℝ ↦ ray i (kappa r)) ∘ (fun s : unitInterval ↦ g s.val))
            {s : unitInterval | 0 < s.val} t :=
          ContinuousWithinAt.comp (g := fun r : ℝ ↦ ray i (kappa r))
            ((continuousOn_ray_kappa i).continuousWithinAt hg_nonneg)
            (hg_cont.continuousWithinAt (s := {s : unitInterval | 0 < s.val})) hmaps
        have hcomp : ContinuousAt (fun s : unitInterval ↦ ray i (kappa (g s.val))) t :=
          hcomp_within.continuousAt (hopen_pos.mem_nhds htpos)
        refine hcomp.congr ?_
        filter_upwards [hopen_pos.mem_nhds htpos] with s hs
        simp only [γ, ite_eq_right (ne_of_gt hs)]
    refine ⟨⟨⟨γ, hcont⟩, by simp [γ], by
      simp only [γ, Set.Icc.coe_one, one_ne_zero, ↓reduceIte, g, div_one, sub_self, add_zero,
        hx₀_eq]⟩, fun t ↦ ?_⟩
    simp only [Path.coe_mk_mk, γ]
    by_cases ht : t.val = 0
    · simp only [ht, ↓reduceIte, top_mem_topNbhd]
    · simp only [ite_eq_right ht]
      have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht)
      have h1 : 1 ≤ 1 / t.val := one_le_one_div htpos t.property.2
      have hgt : (f i : ℝ) < g t.val := by simp only [g]; linarith
      exact Or.inr ⟨i, kappa (g t.val), rfl, kappa_ge hgt⟩

/-- The Khalimsky fan is locally path connected. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace KhalimskyFan := by
  refine ⟨fun x ↦ ?_⟩
  refine ⟨fun s ↦ ?_⟩
  constructor
  · intro hs
    obtain ⟨U, hUs, hUopen, hxU⟩ := mem_nhds_iff.1 hs
    cases x with
    | ray i n =>
      rcases Nat.mod_two_eq_zero_or_one n with hn0 | hn1
      · refine ⟨{ray i n}, ⟨(isOpen_singleton_even i n hn0).mem_nhds rfl,
          isPathConnected_singleton _⟩, singleton_subset_iff.2 (hUs hxU)⟩
      · refine ⟨oddNbhd i n, ⟨(isOpen_oddNbhd i n hn1).mem_nhds (Or.inr (Or.inl rfl)),
          isPathConnected_oddNbhd i n hn1⟩, ?_⟩
        intro y hy
        have hnb := hUopen.1 i n hn1 hxU
        rcases hy with rfl | rfl | rfl
        · exact hUs hnb.1
        · exact hUs hxU
        · exact hUs hnb.2
    | top =>
      choose N hN using hUopen.2 hxU
      let f : ℕ → ℕ := N
      refine ⟨topNbhd f, ⟨(isOpen_topNbhd f).mem_nhds (top_mem_topNbhd f),
        isPathConnected_topNbhd f⟩, ?_⟩
      intro y hy
      rcases hy with rfl | ⟨i, n, rfl, hle⟩
      · exact hUs hxU
      · exact hUs (hN i n (by simp only [f] at hle; omega))
  · rintro ⟨t, ⟨ht, _⟩, hts⟩
    exact mem_of_superset ht hts

end LocallyPathConnected

end KhalimskyFan

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.KhalimskyHedgehogOmegaOne
section _Consolidated_003

/-!
# The Khalimsky hedgehog of size `ℵ₁`

The *Khalimsky hedgehog* `H_{ω₁}` is formed from `ℵ₁` disjoint copies of the Khalimsky ray `ℕ`
(where odd points are open singletons and even points `n` have minimal neighbourhood
`{n - 1, n, n + 1} ∩ ℕ`) joined at a common point `center` whose neighbourhoods contain a tail of
every ray, with the tails chosen independently.

## Main results

* `KhalimskyHedgehogOmegaOne.instT0Space`: T₀.
* `KhalimskyHedgehogOmegaOne.not_t1Space`: not T₁.
* `KhalimskyHedgehogOmegaOne.instStronglyConnectedSpace`: strongly connected.
* `KhalimskyHedgehogOmegaOne.instHereditarilyParacompactSpace`: hereditarily paracompact.
* `KhalimskyHedgehogOmegaOne.not_lindelofSpace`: not Lindelöf.
* `KhalimskyHedgehogOmegaOne.not_countableChainCondition`: not ccc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- The Khalimsky hedgehog `H_{ω₁}`: a common point `center` together with `ω₁` disjoint copies of
the Khalimsky ray `ℕ`. -/
inductive KhalimskyHedgehogOmegaOne : Type
  | center
  | ray (i : OmegaOne) (n : ℕ)

namespace KhalimskyHedgehogOmegaOne

/-- The topology on `H_{ω₁}`: on each ray, an open set containing an even point contains its
immediate neighbours in `ℕ` (note `0 - 1 = 0` in `ℕ`); an open set containing `center` contains a
tail of every ray. -/
instance instTopologicalSpace : TopologicalSpace KhalimskyHedgehogOmegaOne where
  IsOpen U :=
    (∀ i n, n % 2 = 0 → ray i n ∈ U → ray i (n - 1) ∈ U ∧ ray i (n + 1) ∈ U) ∧
    (center ∈ U → ∀ i, ∃ N, ∀ n, N ≤ n → ray i n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ ⟨trivial, trivial⟩, fun _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht :=
    ⟨fun i n hn hst ↦
      ⟨⟨(hs.1 i n hn hst.1).1, (ht.1 i n hn hst.2).1⟩,
       ⟨(hs.1 i n hn hst.1).2, (ht.1 i n hn hst.2).2⟩⟩,
     fun hc i ↦ by
      obtain ⟨N₁, hN₁⟩ := hs.2 hc.1 i
      obtain ⟨N₂, hN₂⟩ := ht.2 hc.2 i
      exact ⟨max N₁ N₂, fun n hn ↦ ⟨hN₁ n (le_of_max_le_left hn), hN₂ n (le_of_max_le_right hn)⟩⟩⟩
  isOpen_sUnion S hS :=
    ⟨fun i n hn ⟨t, htS, hnt⟩ ↦
      ⟨⟨t, htS, ((hS t htS).1 i n hn hnt).1⟩, ⟨t, htS, ((hS t htS).1 i n hn hnt).2⟩⟩,
     fun ⟨t, htS, hc⟩ i ↦ by
      obtain ⟨N, hN⟩ := (hS t htS).2 hc i
      exact ⟨N, fun n hn ↦ ⟨t, htS, hN n hn⟩⟩⟩

/-- `H_{ω₁}` is nonempty. -/
instance instNonempty : Nonempty KhalimskyHedgehogOmegaOne := ⟨center⟩

/-- `H_{ω₁}` has at least two points. -/
instance instNontrivial : Nontrivial KhalimskyHedgehogOmegaOne :=
  ⟨⟨center, ray (Classical.arbitrary OmegaOne) 0, by simp⟩⟩

/-! ### Basic open sets -/

/-- The minimal open neighbourhood of a ray point `ray i n`: `{ray i n}` if `n` is odd, and
`{ray i (n - 1), ray i n, ray i (n + 1)}` if `n` is even. -/
def minNbhd (i : OmegaOne) (n : ℕ) : Set KhalimskyHedgehogOmegaOne :=
  if n % 2 = 1 then {ray i n} else {ray i (n - 1), ray i n, ray i (n + 1)}

lemma mem_minNbhd (i : OmegaOne) (n : ℕ) : ray i n ∈ minNbhd i n := by
  unfold minNbhd
  split_ifs
  · exact mem_singleton _
  · exact Or.inr (Or.inl rfl)

lemma isOpen_minNbhd (i : OmegaOne) (n : ℕ) : IsOpen (minNbhd i n) := by
  unfold minNbhd
  split_ifs with hodd
  · refine ⟨fun j m hm hmem ↦ ?_, fun hc ↦ by simp at hc⟩
    simp only [mem_singleton_iff, ray.injEq] at hmem
    omega
  · refine ⟨fun j m hm hmem ↦ ?_, fun hc ↦ by simp at hc⟩
    simp only [mem_insert_iff, mem_singleton_iff, ray.injEq] at hmem
    rcases hmem with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · by_cases hn0 : n = 0
      · subst hn0
        exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
      · omega
    · exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
    · omega

lemma minNbhd_subset_of_isOpen {U : Set KhalimskyHedgehogOmegaOne} (hU : IsOpen U)
    {i : OmegaOne} {n : ℕ} (hmem : ray i n ∈ U) : minNbhd i n ⊆ U := by
  unfold minNbhd
  split_ifs with hodd
  · exact singleton_subset_iff.2 hmem
  · have heven : n % 2 = 0 := by omega
    have hnb := hU.1 i n heven hmem
    intro x hx
    rcases hx with rfl | rfl | rfl
    · exact hnb.1
    · exact hmem
    · exact hnb.2

lemma minNbhd_ray_mem {i j : OmegaOne} {n m : ℕ} (h : ray j m ∈ minNbhd i n) :
    j = i ∧ m ≤ n + 1 ∧ n ≤ m + 1 := by
  unfold minNbhd at h
  split_ifs at h
  · simp only [mem_singleton_iff, ray.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    exact ⟨rfl, by omega, by omega⟩
  · simp only [mem_insert_iff, mem_singleton_iff, ray.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> exact ⟨rfl, by omega, by omega⟩

lemma center_notMem_minNbhd (i : OmegaOne) (n : ℕ) : center ∉ minNbhd i n := by
  unfold minNbhd
  split_ifs <;> simp

/-- The basic open neighbourhood of `center` determined by `g : OmegaOne → ℕ`: `center` together
with the odd-starting tail `[2 * g i + 1, ∞)` of each ray `i`. -/
def centerNbhd (g : OmegaOne → ℕ) : Set KhalimskyHedgehogOmegaOne :=
  {x | x = center ∨ ∃ i n, x = ray i n ∧ 2 * g i + 1 ≤ n}

lemma center_mem_centerNbhd (g : OmegaOne → ℕ) : center ∈ centerNbhd g := Or.inl rfl

lemma isOpen_centerNbhd (g : OmegaOne → ℕ) : IsOpen (centerNbhd g) := by
  refine ⟨fun i n hn hmem ↦ ?_, fun _ i ↦ ⟨2 * g i + 1, fun n hle ↦ Or.inr ⟨i, n, rfl, hle⟩⟩⟩
  rcases hmem with hc | ⟨j, m, heq, hle⟩
  · simp only [reduceCtorEq] at hc
  · simp only [ray.injEq] at heq
    obtain ⟨rfl, rfl⟩ := heq
    exact ⟨Or.inr ⟨i, n - 1, rfl, by omega⟩, Or.inr ⟨i, n + 1, rfl, by omega⟩⟩

/-! ### Separation axioms -/

/-- `H_{ω₁}` is T₀. -/
instance instT0Space : T0Space KhalimskyHedgehogOmegaOne := by
  rw [t0Space_iff_inseparable]
  intro x y hxy
  cases x with
  | center =>
    cases y with
    | center => rfl
    | ray j m =>
      have := (hxy.mem_open_iff (isOpen_minNbhd j m)).2 (mem_minNbhd j m)
      exact (center_notMem_minNbhd j m this).elim
  | ray i n =>
    cases y with
    | center =>
      have := (hxy.mem_open_iff (isOpen_minNbhd i n)).1 (mem_minNbhd i n)
      exact (center_notMem_minNbhd i n this).elim
    | ray j m =>
      have h1 := (hxy.mem_open_iff (isOpen_minNbhd i n)).1 (mem_minNbhd i n)
      have h2 := (hxy.mem_open_iff (isOpen_minNbhd j m)).2 (mem_minNbhd j m)
      obtain ⟨rfl, hle1, hle2⟩ := minNbhd_ray_mem h1
      by_cases hnm : n = m
      · rw [hnm]
      · rcases Nat.mod_two_eq_zero_or_one n with hn0 | hn1
        · rcases Nat.mod_two_eq_zero_or_one m with hm0 | hm1
          · omega
          · simp only [minNbhd, hm1, ↓reduceIte, mem_singleton_iff, ray.injEq] at h2
            exact (hnm h2.2).elim
        · simp only [minNbhd, hn1, ↓reduceIte, mem_singleton_iff, ray.injEq] at h1
          exact (hnm h1.2.symm).elim

/-- `H_{ω₁}` is not T₁: `ray i 0` lies in the closure of `{ray i 1}`. -/
theorem not_t1Space : ¬ T1Space KhalimskyHedgehogOmegaOne := by
  intro hT1
  let i₀ := Classical.arbitrary OmegaOne
  have hopen : IsOpen ({ray i₀ 1}ᶜ : Set KhalimskyHedgehogOmegaOne) :=
    (isClosed_singleton (x := ray i₀ 1)).isOpen_compl
  have h0 : ray i₀ 0 ∈ ({ray i₀ 1}ᶜ : Set KhalimskyHedgehogOmegaOne) := by simp only [
      mem_compl_iff, mem_singleton_iff, ray.injEq, zero_ne_one, and_false, not_false_eq_true]
  have h1 := (hopen.1 i₀ 0 (by omega) h0).2
  exact h1 rfl

/-! ### Strongly connected -/

/-- `H_{ω₁}` is strongly connected: every continuous real-valued function is constant. -/
instance instStronglyConnectedSpace : StronglyConnectedSpace KhalimskyHedgehogOmegaOne where
  apply_eq_apply f x y := by
    have hspec : ∀ a b : KhalimskyHedgehogOmegaOne,
        (∀ U, IsOpen U → a ∈ U → b ∈ U) → f a = f b := by
      intro a b hab
      by_contra hne
      have hopen : IsOpen (f ⁻¹' ({f b}ᶜ : Set ℝ)) :=
        isClosed_singleton.isOpen_compl.preimage f.continuous
      exact hab _ hopen hne rfl
    have hray : ∀ i n, f (ray i n) = f (ray i 0) := by
      intro i n
      induction n with
      | zero => rfl
      | succ k ih =>
        rw [← ih]
        rcases Nat.mod_two_eq_zero_or_one k with hk0 | hk1
        · exact (hspec (ray i k) (ray i (k + 1)) fun U hU hkU ↦ (hU.1 i k hk0 hkU).2).symm
        · exact hspec (ray i (k + 1)) (ray i k) fun U hU hkU ↦ (hU.1 i (k + 1) (by omega) hkU).1
    have hcenter : ∀ i, f (ray i 0) = f center := by
      intro i
      by_contra hne
      have hopen : IsOpen (f ⁻¹' ({f (ray i 0)}ᶜ : Set ℝ)) :=
        isClosed_singleton.isOpen_compl.preimage f.continuous
      obtain ⟨N, hN⟩ := hopen.2 (Ne.symm hne) i
      exact hN N le_rfl (hray i N)
    have hval : ∀ z, f z = f center := by
      intro z
      cases z with
      | center => rfl
      | ray i n => rw [hray i n, hcenter i]
    rw [hval x, hval y]

/-! ### Hereditarily paracompact -/

/-- `H_{ω₁}` is hereditarily paracompact. -/
instance instHereditarilyParacompactSpace :
    HereditarilyParacompactSpace KhalimskyHedgehogOmegaOne where
  out S := by
    classical
    refine ⟨fun {ι} u hu hcov ↦ ?_⟩
    by_cases hcS : center ∈ S
    · obtain ⟨k₀, hk₀⟩ := mem_iUnion.1 (hcov.symm ▸ mem_univ (⟨center, hcS⟩ : S))
      obtain ⟨U₀, hU₀_open, hU₀_eq⟩ := isOpen_induced_iff.1 (hu k₀)
      have hcU₀ : center ∈ U₀ := by
        have : (⟨center, hcS⟩ : S) ∈ Subtype.val ⁻¹' U₀ := hU₀_eq.symm ▸ hk₀
        exact this
      choose N hN using hU₀_open.2 hcU₀
      let g : OmegaOne → ℕ := N
      have hcg_sub : centerNbhd g ⊆ U₀ := by
        rintro x (rfl | ⟨i, n, rfl, hle⟩)
        · exact hcU₀
        · exact hN i n (by dsimp [g] at hle; omega)
      let t : S → Set S := fun x ↦
        match x.val with
        | center => Subtype.val ⁻¹' centerNbhd g
        | ray i n => if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅
      refine ⟨S, t, ?_, ?_, ?_, ?_⟩
      · rintro ⟨x, hx⟩
        cases x with
        | center => exact (isOpen_centerNbhd g).preimage continuous_subtypeVal
        | ray i n =>
          change IsOpen (if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅)
          split_ifs
          · exact (isOpen_minNbhd i n).preimage continuous_subtypeVal
          · exact isOpen_empty
      · refine eq_univ_of_forall fun ⟨x, hx⟩ ↦ mem_iUnion.2 ?_
        cases x with
        | center =>
          exact ⟨⟨center, hcS⟩, center_mem_centerNbhd g⟩
        | ray i n =>
          by_cases hlt : n < 2 * g i + 1
          · refine ⟨⟨ray i n, hx⟩, ?_⟩
            change (⟨ray i n, hx⟩ : S) ∈
              if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅
            rw [ite_eq_left hlt]
            exact mem_minNbhd i n
          · exact ⟨⟨center, hcS⟩, Or.inr ⟨i, n, rfl, by omega⟩⟩
      · rintro ⟨y, hy⟩
        cases y with
        | center =>
          let V : Set S := Subtype.val ⁻¹' centerNbhd (fun i ↦ g i + 1)
          refine ⟨V, ((isOpen_centerNbhd _).preimage continuous_subtypeVal).mem_nhds
            (center_mem_centerNbhd _), ?_⟩
          refine (finite_singleton (⟨center, hcS⟩ : S)).subset fun ⟨x, hx⟩ hmeet ↦ ?_
          obtain ⟨⟨z, hz⟩, hzt, hzV⟩ := hmeet
          cases x with
          | center => exact mem_singleton_iff.2 rfl
          | ray i n =>
            change (⟨z, hz⟩ : S) ∈
              (if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅) at hzt
            split_ifs at hzt with hlt
            · rcases hzV with rfl | ⟨j, m, rfl, hle⟩
              · exact (center_notMem_minNbhd i n hzt).elim
              · obtain ⟨rfl, hle1, _⟩ := minNbhd_ray_mem hzt
                dsimp only at hle
                omega
            · exact hzt.elim
        | ray j m =>
          let V : Set S := Subtype.val ⁻¹' minNbhd j m
          refine ⟨V, ((isOpen_minNbhd j m).preimage continuous_subtypeVal).mem_nhds
            (mem_minNbhd j m), ?_⟩
          have hfin :
              (Subtype.val ⁻¹' ({center} ∪ (fun n ↦ ray j n) '' Iic (m + 2)) : Set S).Finite :=
            ((finite_singleton center).union ((finite_Iic (m + 2)).image _)).preimage
              Subtype.val_injective.injOn
          refine hfin.subset fun ⟨x, hx⟩ hmeet ↦ ?_
          obtain ⟨⟨z, hz⟩, hzt, hzV⟩ := hmeet
          cases x with
          | center => exact Or.inl rfl
          | ray i n =>
            change (⟨z, hz⟩ : S) ∈
              (if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅) at hzt
            split_ifs at hzt with hlt
            · cases z with
              | center => exact (center_notMem_minNbhd j m hzV).elim
              | ray k l =>
                obtain ⟨rfl, hle1, _⟩ := minNbhd_ray_mem hzV
                obtain ⟨rfl, _, hle2⟩ := minNbhd_ray_mem hzt
                exact Or.inr ⟨n, by change n ≤ m + 2; omega, rfl⟩
            · exact hzt.elim
      · rintro ⟨x, hx⟩
        cases x with
        | center =>
          refine ⟨k₀, ?_⟩
          change Subtype.val ⁻¹' centerNbhd g ⊆ u k₀
          rw [← hU₀_eq]
          exact preimage_mono hcg_sub
        | ray i n =>
          change ∃ k, (if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅) ⊆ u k
          split_ifs with hlt
          · obtain ⟨k, hk⟩ := mem_iUnion.1 (hcov.symm ▸ mem_univ (⟨ray i n, hx⟩ : S))
            obtain ⟨U, hU_open, hU_eq⟩ := isOpen_induced_iff.1 (hu k)
            have hxU : ray i n ∈ U := by
              have : (⟨ray i n, hx⟩ : S) ∈ Subtype.val ⁻¹' U := hU_eq.symm ▸ hk
              exact this
            exact ⟨k, hU_eq ▸ preimage_mono (minNbhd_subset_of_isOpen hU_open hxU)⟩
          · exact ⟨k₀, empty_subset _⟩
    · let t : S → Set S := fun x ↦
        match x.val with
        | center => ∅
        | ray i n => Subtype.val ⁻¹' minNbhd i n
      refine ⟨S, t, ?_, ?_, ?_, ?_⟩
      · rintro ⟨x, hx⟩
        cases x with
        | center => exact (hcS hx).elim
        | ray i n => exact (isOpen_minNbhd i n).preimage continuous_subtypeVal
      · refine eq_univ_of_forall fun ⟨x, hx⟩ ↦ mem_iUnion.2 ?_
        cases x with
        | center => exact (hcS hx).elim
        | ray i n => exact ⟨⟨ray i n, hx⟩, mem_minNbhd i n⟩
      · rintro ⟨y, hy⟩
        cases y with
        | center => exact (hcS hy).elim
        | ray j m =>
          let V : Set S := Subtype.val ⁻¹' minNbhd j m
          refine ⟨V, ((isOpen_minNbhd j m).preimage continuous_subtypeVal).mem_nhds
            (mem_minNbhd j m), ?_⟩
          have hfin : (Subtype.val ⁻¹' ((fun n ↦ ray j n) '' Iic (m + 2)) : Set S).Finite :=
            ((finite_Iic (m + 2)).image _).preimage Subtype.val_injective.injOn
          refine hfin.subset fun ⟨x, hx⟩ hmeet ↦ ?_
          obtain ⟨⟨z, hz⟩, hzt, hzV⟩ := hmeet
          cases x with
          | center => exact (hcS hx).elim
          | ray i n =>
            change z ∈ minNbhd i n at hzt
            cases z with
            | center => exact (center_notMem_minNbhd j m hzV).elim
            | ray k l =>
              obtain ⟨rfl, hle1, _⟩ := minNbhd_ray_mem hzV
              obtain ⟨rfl, _, hle2⟩ := minNbhd_ray_mem hzt
              exact ⟨n, by change n ≤ m + 2; omega, rfl⟩
      · rintro ⟨x, hx⟩
        cases x with
        | center => exact (hcS hx).elim
        | ray i n =>
          obtain ⟨k, hk⟩ := mem_iUnion.1 (hcov.symm ▸ mem_univ (⟨ray i n, hx⟩ : S))
          obtain ⟨U, hU_open, hU_eq⟩ := isOpen_induced_iff.1 (hu k)
          have hxU : ray i n ∈ U := by
            have : (⟨ray i n, hx⟩ : S) ∈ Subtype.val ⁻¹' U := hU_eq.symm ▸ hk
            exact this
          exact ⟨k, hU_eq ▸ preimage_mono (minNbhd_subset_of_isOpen hU_open hxU)⟩

/-! ### Not Lindelöf and not ccc -/

/-- `H_{ω₁}` is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace KhalimskyHedgehogOmegaOne := by
  intro hL
  let U : Option OmegaOne → Set KhalimskyHedgehogOmegaOne
    | none => centerNbhd (fun _ ↦ 0)
    | some i => minNbhd i 0
  have hU_open : ∀ a, IsOpen (U a)
    | none => isOpen_centerNbhd _
    | some i => isOpen_minNbhd i 0
  have hcov : univ ⊆ ⋃ a, U a := by
    intro x _
    cases x with
    | center => exact mem_iUnion.2 ⟨none, center_mem_centerNbhd _⟩
    | ray i n =>
      cases n with
      | zero => exact mem_iUnion.2 ⟨some i, mem_minNbhd i 0⟩
      | succ k => exact mem_iUnion.2 ⟨none, Or.inr ⟨i, k + 1, rfl, by dsimp; omega⟩⟩
  obtain ⟨t, ht_count, htcov⟩ := hL.isLindelof_univ.elim_countable_subcover U hU_open hcov
  have hsub : range (Option.some : OmegaOne → Option OmegaOne) ⊆ t := by
    rintro _ ⟨i, rfl⟩
    obtain ⟨a, hat, ha⟩ := mem_iUnion₂.1 (htcov (mem_univ (ray i 0)))
    cases a with
    | none =>
      rcases ha with hc | ⟨j, m, heq, hle⟩
      · simp only [reduceCtorEq] at hc
      · simp only [ray.injEq] at heq
        omega
    | some j =>
      obtain ⟨rfl, _, _⟩ := minNbhd_ray_mem ha
      exact hat
  have : Countable (range (Option.some : OmegaOne → Option OmegaOne)) :=
    (ht_count.mono hsub).to_subtype
  have hcount : Countable OmegaOne :=
    Countable.of_equiv _ (Equiv.ofInjective Option.some (Option.some_injective OmegaOne)).symm
  exact not_countable hcount

/-- `H_{ω₁}` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬ (∀ S : Set (Set KhalimskyHedgehogOmegaOne),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let f : OmegaOne → Set KhalimskyHedgehogOmegaOne := fun i ↦ {ray i 1}
  have hf_inj : Injective f := by
    intro i j h
    have hmem : ray i 1 ∈ ({ray j 1} : Set KhalimskyHedgehogOmegaOne) := by
      change ray i 1 ∈ f j
      rw [← h]
      exact mem_singleton _
    simpa only [mem_singleton_iff, ray.injEq, and_true] using hmem
  have hS_open : ∀ s ∈ range f, IsOpen s ∧ s.Nonempty := by
    rintro _ ⟨i, rfl⟩
    refine ⟨?_, singleton_nonempty _⟩
    have heq : f i = minNbhd i 1 := by simp only [minNbhd, Nat.mod_succ, ↓reduceIte, f]
    rw [heq]
    exact isOpen_minNbhd i 1
  have hS_disj : (range f).PairwiseDisjoint id := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    have hij : i ≠ j := fun h ↦ hne (congrArg f h)
    exact disjoint_singleton.2 (by simpa [ray.injEq] using hij)
  have : Countable (range f) := (hccc (range f) hS_open hS_disj).to_subtype
  have hω : Countable OmegaOne :=
    Countable.of_equiv _ (Equiv.ofInjective f hf_inj).symm
  exact not_countable hω

end KhalimskyHedgehogOmegaOne

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.KhalimskyRank
section _Consolidated_004

/-!
# The two levels of the Khalimsky line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.KhalimskyLine

private theorem successor_in {x : KhalimskyLine} {s : Set KhalimskyLine}
    (hx : x ∈ cbDerivedSet s) : ∃ y ∈ s, x < y := by
  obtain ⟨y, hy, hys, hne⟩ := mem_closure_iff.mp hx.2 (Ici x) (isOpen_Ici x) self_mem_Ici
  exact ⟨y, hys, lt_of_le_of_ne hy (Ne.symm hne)⟩

/-- No two successive strict steps exist in the zigzag order. -/
theorem finiteRank : FiniteCantorBendixsonRankSpace KhalimskyLine := by
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  obtain ⟨y, hy, hxy⟩ := successor_in hx
  obtain ⟨z, _, hyz⟩ := successor_in hy
  rw [lt_def] at hxy hyz
  omega

end TopologyByExample.KhalimskyLine

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.NoetherianTests
section _Consolidated_005

/-!
# Compact Hausdorff tests on the upper-ray ordinal space

The singleton consisting of the endpoint is not open. But every map from
a compact Hausdorff space pulls it back to an open set, by a sequence of
successively stronger lower bounds near any preimage of the endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OmegaOneTopNoetherian

private theorem coe_ne_top (a : OmegaOne) : coe a ≠ ⊤ := WithTop.coe_ne_top

instance : Nontrivial OmegaOneTopNoetherian := ⟨coe ⊥, ⊤, coe_ne_top _⟩

/-- The open sets are upper sets in a linear order. -/
theorem hereditarilyConnected : HereditarilyConnectedSpace OmegaOneTopNoetherian := by
  apply hereditarilyConnectedSpace_iff_isChain_isOpen.mpr
  intro U hu V hv _
  exact (show IsOpen U from hu).1.total (show IsOpen V from hv).1

private theorem preimage_top {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    (f : K → OmegaOneTopNoetherian) (hf : Continuous f) : IsOpen (f ⁻¹' {⊤}) := by
  classical
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  change f x = ⊤ at hx
  by_contra hn
  choose L hl hc hs using fun a : OmegaOne ↦ exists_mem_nhds_isClosed_subset
    (((isOpen_Ici_coe a).preimage hf).mem_nhds
      (show coe a ≤ f x by rw [hx]; exact le_top))
  have aux (F : Finset OmegaOne) :
      ∃ z ∈ ⋂ i ∈ F, L i, ∃ a : OmegaOne, f z = coe a := by
    by_contra! h
    apply hn
    refine mem_of_superset ((biInter_finset_mem F).mpr fun i _ ↦ hl i) fun z hz ↦ ?_
    exact (eq_top_or_exists_coe (f z)).resolve_right fun ⟨a, he⟩ ↦ h z hz a he
  choose z hz a he using aux
  choose b hb using fun F ↦ exists_gt (a F)
  let B : ℕ → Finset OmegaOne := fun n ↦ Nat.rec ∅ (fun _ F ↦ insert (b F) F) n
  have hm : Monotone B := monotone_nat_of_le_succ fun n ↦ Finset.subset_insert _ _
  obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace (map (z ∘ B) atTop)
  have hcl : MapClusterPt y atTop (z ∘ B) := hy
  have hall (n : ℕ) : coe (b (B n)) ≤ f y := by
    apply hs _
    apply (hc _).mem_of_mapClusterPt hcl
    filter_upwards [eventually_ge_atTop (n+1)] with i hi
    exact mem_iInter₂.mp (hz (B i)) _ (hm hi (Finset.mem_insert_self _ _))
  obtain ⟨u, hu, hlt⟩ : ∃ u : OmegaOne, coe u ≤ f y ∧ ∀ n, a (B n) < u := by
    rcases eq_top_or_exists_coe (f y) with hy | ⟨u, hu⟩
    · obtain ⟨r, hr⟩ := OmegaOne.bddAbove_of_countable (countable_range (a ∘ B))
      obtain ⟨u, hu⟩ := exists_gt r
      exact ⟨u, hy.symm ▸ le_top, fun n ↦ lt_of_le_of_lt (hr (mem_range_self n)) hu⟩
    refine ⟨u, hu.ge, fun n ↦ (hb _).trans_le (coe_le_coe.mp ?_)⟩
    exact (hall n).trans hu.le
  obtain ⟨n, hn⟩ := (mapClusterPt_iff_frequently.mp hcl _
    (((isOpen_Ici_coe u).preimage hf).mem_nhds hu)).exists
  exact (hlt n).not_ge (coe_le_coe.mp ((show coe u ≤ f (z (B n)) from hn).trans (he _).le))

/-- The endpoint singleton passes the tests for openness but is not open. -/
theorem not_k2 : ¬CompactlyGeneratedSpace OmegaOneTopNoetherian := by
  intro _
  have ho := CompactlyGeneratedSpace.isOpen' (s := ({⊤} : Set OmegaOneTopNoetherian))
    (fun _ _ _ _ f hf ↦ preimage_top f hf)
  obtain ⟨a, ha⟩ := ho.2 rfl
  exact coe_ne_top a ha

end TopologyByExample.OmegaOneTopNoetherian

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.ScottCircles
section _Consolidated_006

/-!
# A Scott space containing small essential circles

Two increasing chains have a common supremum and additional maximal points above
successive initial segments. Each level carries a retract homeomorphic to the
four-point circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ScottCircles

/-- The labels of the two chains. -/
abbrev Label := Multiplicative (ZMod 2)

/-- The maximal points and the two chains of ordinary points. -/
inductive Point
  | tip (i : Option ℕ)
  | pt (s : Label) (n : ℕ)

open Point

instance : Countable Point := by
  let f : Point → Option ℕ ⊕ (Label × ℕ)
    | tip i => .inl i
    | pt s n => .inr (s, n)
  exact Function.Injective.countable (f := f) (by
    rintro (_ | _) (_ | _) <;> simp [f])

instance : Nontrivial Point := ⟨tip none, pt 1 0, by simp⟩

/-- A chain point precedes the common supremum and all tips at its own or later levels. -/
def rel : Point → Point → Prop
  | tip i, tip j => i = j
  | tip _, pt _ _ => False
  | pt s n, pt t m => s = t ∧ n ≤ m
  | pt _ _, tip none => True
  | pt _ n, tip (some m) => n ≤ m

variable {s t : Label} {n m : ℕ} {x y z : Point}

private theorem rel_self (x : Point) : rel x x := by cases x <;> simp [rel]

private theorem rel_trans (h : rel x y) (g : rel y z) : rel x z := by
  cases y with
  | tip i =>
    cases z with
    | pt _ _ => contradiction
    | tip j => rw [← show i = j from g]; exact h
  | pt t m =>
    cases x with
    | tip _ => contradiction
    | pt s n =>
      cases z with
      | tip i => cases i with
        | none => trivial
        | some k => exact h.2.trans g
      | pt u k => exact ⟨h.1.trans g.1, h.2.trans g.2⟩

private theorem rel_antisymm (h : rel x y) (g : rel y x) : x = y := by
  cases x <;> cases y <;> simp only [rel] at *
  · exact congrArg tip h
  · rw [h.1, le_antisymm h.2 g.2]

private theorem rel_all (h : ∀ n, rel (pt s n) x) : rel (tip none) x := by
  cases x with
  | pt t m => exact (Nat.not_succ_le_self m (h (m + 1)).2).elim
  | tip i => cases i with
    | none => rfl
    | some m => exact (Nat.not_succ_le_self m (h (m + 1))).elim

instance : TopologicalSpace Point where
  IsOpen U := (∀ x ∈ U, ∀ y, rel x y → y ∈ U) ∧ (∀ s, tip none ∈ U → ∃ n, pt s n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨0, trivial⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun _ hx _ h ↦ ⟨hu.1 _ hx.1 _ h, hv.1 _ hx.2 _ h⟩, fun s hs ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.2 s hs.1
    obtain ⟨m, hm⟩ := hv.2 s hs.2
    exact ⟨max n m, hu.1 _ hn _ ⟨rfl, le_max_left _ _⟩, hv.1 _ hm _ ⟨rfl, le_max_right _ _⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun _ ⟨u, hu, hx⟩ _ h ↦ ⟨u, hu, (hs u hu).1 _ hx _ h⟩, ?_⟩
    rintro s ⟨u, hu, hx⟩
    obtain ⟨n, hn⟩ := (hs u hu).2 s hx
    exact ⟨n, u, hu, hn⟩

private theorem spec_iff : SpecLE x y ↔ rel x y := by
  rw [specLE_iff_forall_isOpen]
  refine ⟨fun h ↦ ?_, fun g _ ho hx ↦ ho.1 _ hx _ g⟩
  have ho : IsOpen {z | ¬rel z y} := by
    refine ⟨fun a ha b hab hby ↦ ha (rel_trans hab hby), fun s hs ↦ ?_⟩
    exact not_forall.mp (fun g ↦ hs (rel_all g))
  by_contra hn
  exact h _ ho hn (rel_self y)

instance : T0Space Point := (t0Space_iff_inseparable _).mpr fun _ _ h ↦
  rel_antisymm (spec_iff.mp (specLE_iff_specializes.mpr h.symm.specializes))
    (spec_iff.mp (specLE_iff_specializes.mpr h.specializes))

private theorem directed_cases {D : Set Point} (hne : D.Nonempty) (hd : DirectedOn SpecLE D) :
    (∃ x ∈ D, IsSpecLUB D x) ∨
    (IsSpecLUB D (tip none) ∧ ∃ s, ∀ n, ∃ m ≥ n, pt s m ∈ D) := by
  by_cases hg : ∃ x ∈ D, IsSpecLUB D x
  · exact .inl hg
  right
  have no (i) : tip i ∉ D := by
    intro hi
    refine hg ⟨_, hi, fun x hx ↦ ?_, fun y h ↦ h _ hi⟩
    obtain ⟨y, _, h, g⟩ := hd _ hi _ hx
    have e : y = tip i := by
      have hy := spec_iff.mp h
      cases y with
      | pt _ _ => contradiction
      | tip j => exact congrArg tip (Eq.symm hy)
    exact e ▸ g
  obtain ⟨a, ha⟩ := hne
  cases a with
  | tip i => exact (no i ha).elim
  | pt s k =>
    have sub (d) (h : d ∈ D) : ∃ j, d = pt s j := by
      obtain ⟨b, hb, h₁, h₂⟩ := hd _ ha _ h
      cases b with
      | tip i => exact (no i hb).elim
      | pt t m =>
        have h₃ : s = t := (spec_iff.mp h₁).1
        subst t
        cases d with
        | tip i => exact (no i h).elim
        | pt t n => exact ⟨n, by rw [(show t = s from (spec_iff.mp h₂).1)]⟩
    have late (n) : ∃ m ≥ n, pt s m ∈ D := by
      by_contra! g
      have hf : {j | pt s j ∈ D}.Finite := (finite_lt_nat n).subset fun j hj ↦
        lt_of_not_ge fun h ↦ g j h hj
      obtain ⟨l, hl, hmax⟩ := hf.exists_maximal ⟨k, ha⟩
      refine hg ⟨pt s l, hl, fun d h ↦ ?_, fun _ h ↦ h _ hl⟩
      obtain ⟨j, rfl⟩ := sub d h
      exact spec_iff.mpr ⟨rfl, le_of_not_gt fun h' ↦ h'.not_ge (hmax h h'.le)⟩
    refine ⟨⟨fun d h ↦ ?_, fun y hy ↦ spec_iff.mpr (rel_all (s := s) ?_)⟩, s, late⟩
    · obtain ⟨j, rfl⟩ := sub d h
      exact spec_iff.mpr trivial
    · intro n
      obtain ⟨m, hm, h⟩ := late n
      exact rel_trans (y := pt s m) ⟨rfl, hm⟩ (spec_iff.mp (hy _ h))

instance : ScottTopologySpace Point where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      refine ⟨IsOpen.isSaturated ho, fun D hn hd a ha hu ↦ ?_⟩
      rcases directed_cases hn hd with ⟨x, hx, hl⟩ | ⟨hl, s, hs⟩
      · exact ⟨_, hx, ho.1 _ hu _ (spec_iff.mp (ha.2 _ hl.1))⟩
      obtain ⟨n, hn⟩ := ho.2 s (ho.1 _ hu _ (spec_iff.mp (ha.2 _ hl.1)))
      obtain ⟨m, hm, hD⟩ := hs n
      exact ⟨_, hD, ho.1 _ hn _ ⟨rfl, hm⟩⟩
    · rintro ⟨hu, hd⟩
      refine ⟨fun _ hx _ h ↦ isSaturated_iff_forall_specLE.mp hu _ hx _ (spec_iff.mpr h),
        fun s hs ↦ ?_⟩
      have hdir : DirectedOn SpecLE (range (pt s)) := by
        rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
        exact ⟨_, mem_range_self (max i j), spec_iff.mpr ⟨rfl, le_max_left _ _⟩,
          spec_iff.mpr ⟨rfl, le_max_right _ _⟩⟩
      have hl : IsSpecLUB (range (pt s)) (tip none) := by
        constructor
        · rintro _ ⟨n, rfl⟩
          exact spec_iff.mpr trivial
        · exact fun _ h ↦ spec_iff.mpr (rel_all fun n ↦ spec_iff.mp (h _ (mem_range_self n)))
      obtain ⟨_, ⟨n, rfl⟩, hh⟩ := hd _ (range_nonempty _) hdir _ hl hs
      exact ⟨n, hh⟩

instance : DSpace Point where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨x, hx⟩ : ∃ x, IsSpecLUB D x := by
      rcases directed_cases hn hd with ⟨x, _, h⟩ | ⟨h, _⟩
      · exact ⟨x, h⟩
      exact ⟨_, h⟩
    refine ⟨x, hx, mem_closure_iff.mpr fun U hu h ↦ ?_⟩
    obtain ⟨d, hd, hU⟩ := ((ScottTopologySpace.isOpen_iff_isScottOpenSpec U).mp hu).2 D hn hd x hx h
    exact ⟨d, hU, hd⟩

/-- The two least chain points already force a subcover. -/
theorem compact : CompactSpace Point := by
  classical
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_⟩
  obtain ⟨t, ht⟩ := (finite_range (fun s ↦ pt s 0)).isCompact.elim_finite_subcover U hu
    ((subset_univ _).trans hcov)
  refine ⟨t, fun x _ ↦ ?_⟩
  obtain ⟨s, hs⟩ : ∃ s, rel (pt s 0) x := by
    cases x with
    | tip i => exact ⟨1, by cases i <;> simp [rel]⟩
    | pt s n => exact ⟨s, rfl, Nat.zero_le n⟩
  obtain ⟨i, hi, hu'⟩ := mem_iUnion₂.mp (ht (mem_range_self s))
  exact mem_biUnion hi ((hu i).1 _ hu' x hs)

open TwoTops

private def branch (n : ℕ) : TwoTops Label → Point
  | a => tip none
  | b => tip (some n)
  | TwoTops.lower s => pt s n

private def collapse (n : ℕ) : Point → TwoTops Label
  | tip none => a
  | tip (some m) => if m = n then b else a
  | pt s m => if m ≤ n then lower s else a

private theorem retract (n : ℕ) : Function.LeftInverse (collapse n) (branch n) := by
  rintro (_ | _ | s) <;> simp [branch, collapse]

private theorem continuous_branch (n : ℕ) : Continuous (branch n) := by
  apply continuous_def.mpr
  intro U hu s hs
  exact ⟨hu.1 (pt s n) hs (tip none) trivial, hu.1 (pt s n) hs (tip (some n)) le_rfl⟩

private theorem continuous_collapse (n : ℕ) : Continuous (collapse n) := by
  apply continuous_def.mpr
  intro U hu
  constructor
  · intro x hx y hy
    change collapse n x ∈ U at hx
    change collapse n y ∈ U
    cases x with
    | tip i =>
      cases y with
      | pt _ _ => contradiction
      | tip j => exact (show i = j from hy) ▸ hx
    | pt s m =>
      have ha : a ∈ U := by
        by_cases hm : m ≤ n
        · exact (hu s (by simpa [collapse, hm] using hx)).1
        simpa only [collapse, hm, ↓reduceIte] using hx
      cases y with
      | tip i =>
        cases i with
        | none => exact ha
        | some j =>
          by_cases h : j = n
          · subst j
            have hm : m ≤ n := hy
            simpa [collapse] using (hu s (by simpa [collapse, hm] using hx)).2
          simpa only [collapse, h, ↓reduceIte] using ha
      | pt t j =>
        obtain ⟨rfl, hm⟩ : s = t ∧ m ≤ j := hy
        by_cases h : j ≤ n
        · simpa only [collapse, h, ↓reduceIte, hm.trans h] using hx
        simpa only [collapse, h, ↓reduceIte] using ha
  intro s h
  exact ⟨n + 1, by simpa [mem_preimage, collapse] using h⟩

/-- Each level and the common supremum carry a retract homeomorphic to the pseudocircle. -/
theorem circle_retract (n : ℕ) :
    ∃ i : C(TwoTops Label, Point), ∃ r : C(Point, TwoTops Label), Function.LeftInverse r i ∧
      i a = tip none ∧ i b = tip (some n) ∧ ∀ s, i (lower s) = pt s n :=
  ⟨⟨branch n, continuous_branch n⟩, ⟨collapse n, continuous_collapse n⟩,
    retract n, rfl, rfl, fun _ ↦ rfl⟩

/-- Every point belongs to a path connected four-point subspace through the common tip. -/
theorem pathConnected : PathPreconnectedSpace Point := by
  have h : PathPreconnectedSpace (TwoTops Label) := TwoTops.pathConnected
  have hj (n : ℕ) (x : TwoTops Label) : Joined (tip none) (branch n x) :=
    (h.joined a x).map (continuous_branch n)
  have hh (v : Point) : Joined (tip none) v := by
    cases v with
    | tip i => cases i with
      | none => exact Joined.refl _
      | some n => exact hj n b
    | pt s n => exact hj n (lower s)
  exact ⟨fun x y ↦ (hh x).symm.trans (hh y)⟩

/-- Every neighbourhood of the common tip contains a retract carrying an essential loop. -/
theorem not_semiSimple : ¬LocalHomotopy.SemiSimple Point := by
  intro h
  obtain ⟨V, hv, hc⟩ := h (tip none)
  obtain ⟨U, hu, ho, hh⟩ := mem_nhds_iff.mp hv
  have hlate : ∀ᶠ n : ℕ in Filter.atTop, ∀ s, pt s n ∈ U := by
    rw [Filter.eventually_all]
    intro s
    obtain ⟨m, hm⟩ := ho.2 s hh
    exact (Filter.eventually_ge_atTop m).mono fun n hn ↦ ho.1 _ hm _ ⟨rfl, hn⟩
  obtain ⟨n, hn⟩ := hlate.exists
  have hi : ∀ v, branch n v ∈ V := by
    rintro (_ | _ | s)
    · exact hu hh
    · exact hu (ho.1 _ (hn 1) (tip (some n)) le_rfl)
    exact hu (hn s)
  have hs : Subsingleton (FundamentalGroup (TwoTops Label) a) := by
    apply LocalHomotopy.subsingleton_of_loops
    intro p
    exact LocalHomotopy.contract_section ⟨branch n, continuous_branch n⟩
      ⟨collapse n, continuous_collapse n⟩ (retract n) a V hc p (fun _ ↦ hi _)
  obtain ⟨f, hf⟩ := TwoTops.quotient (G := Label)
  exact not_subsingleton Label hf.subsingleton

end TopologyByExample.ScottCircles

end
end _Consolidated_006

-- Source: TopologyByExample.Spaces.ScottPowerSetOmegaOne
section _Consolidated_007

/-!
# The Scott topology on the power set of `ω₁`

`TopologyByExample.ScottPowerSetOmegaOne` is the power set of `ω₁` ordered by inclusion with its
Scott topology, whose basic open sets are the principal upper sets `{A | F ⊆ A}` for finite
`F ⊆ ω₁`.

It is a $B$-space and a $d$-space, compact, connected and $T_0$ but not $T_1$. It is not radial:
the finite sets accumulate at the whole of `ω₁`, but no well-ordered family of finite sets converges
to it. If a family `(s t)` of finite sets converges to `ω₁`, every point `ξ` lies in all terms
beyond some `β ξ`, so the finite sets `G t = {ξ | β ξ ≤ t}` increase with `t` and exhaust `ω₁`;
the union of those of size at most `n` has at most `n` points, so `ω₁` would be a countable union
of finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The power set of `ω₁` with the Scott topology of inclusion: `U` is open when every member of
`U` contains a finite set all of whose supersets are in `U`. -/
@[ext]
structure ScottPowerSetOmegaOne : Type where
  /-- The underlying set of countable ordinals. -/
  val : Set OmegaOne

namespace ScottPowerSetOmegaOne

instance : TopologicalSpace ScottPowerSetOmegaOne where
  IsOpen U :=
    ∀ A ∈ U, ∃ F : Finset OmegaOne, (F : Set OmegaOne) ⊆ A.val ∧
      ∀ B : ScottPowerSetOmegaOne, (F : Set OmegaOne) ⊆ B.val → B ∈ U
  isOpen_univ _ _ := ⟨∅, by simp, fun _ _ ↦ trivial⟩
  isOpen_inter s t hs ht A hA := by
    classical
    obtain ⟨F₁, hF₁A, hF₁s⟩ := hs A hA.1
    obtain ⟨F₂, hF₂A, hF₂t⟩ := ht A hA.2
    refine ⟨F₁ ∪ F₂, ?_, fun B hB ↦ ?_⟩
    · rw [Finset.coe_union]
      exact union_subset hF₁A hF₂A
    · rw [Finset.coe_union] at hB
      exact ⟨hF₁s B (subset_union_left.trans hB), hF₂t B (subset_union_right.trans hB)⟩
  isOpen_sUnion S hS A hA := by
    obtain ⟨U, hUS, hAU⟩ := hA
    obtain ⟨F, hFA, hFU⟩ := hS U hUS A hAU
    exact ⟨F, hFA, fun B hB ↦ ⟨U, hUS, hFU B hB⟩⟩

instance : Nonempty ScottPowerSetOmegaOne := ⟨⟨∅⟩⟩

/-- Every basic upper set `{B | F ⊆ B.val}` is open. -/
theorem isOpen_finset_upper (F : Finset OmegaOne) :
    IsOpen {B : ScottPowerSetOmegaOne | (F : Set OmegaOne) ⊆ B.val} :=
  fun _ hA ↦ ⟨F, hA, fun _ hB ↦ hB⟩

/-- The specialisation order is inclusion. -/
theorem specLE_iff {A B : ScottPowerSetOmegaOne} : SpecLE A B ↔ A.val ⊆ B.val := by
  rw [specLE_iff_forall_isOpen]
  constructor
  · intro h n hnA
    have hmem := h {C | (({n} : Finset OmegaOne) : Set OmegaOne) ⊆ C.val}
      (isOpen_finset_upper {n}) (by simpa using hnA)
    simpa only [Finset.coe_singleton, singleton_subset_iff, mem_ofPred_eq] using hmem
  · intro hAB U hU hAU
    obtain ⟨F, hFA, hFU⟩ := hU A hAU
    exact hFU B (hFA.trans hAB)

/-- The space is $T_0$. -/
instance instT0Space : T0Space ScottPowerSetOmegaOne :=
  (t0Space_iff_inseparable ScottPowerSetOmegaOne).2 fun A B hAB ↦ by
    have h1 : A.val ⊆ B.val := specLE_iff.1 (specLE_iff_specializes.2 hAB.symm.specializes)
    have h2 : B.val ⊆ A.val := specLE_iff.1 (specLE_iff_specializes.2 hAB.specializes)
    exact ScottPowerSetOmegaOne.ext (Subset.antisymm h1 h2)

/-- The space is not $T_1$: the empty set specialises to the whole set. -/
theorem not_t1Space : ¬ T1Space ScottPowerSetOmegaOne := by
  intro h
  have h1 : SpecLE (⟨∅⟩ : ScottPowerSetOmegaOne) ⟨univ⟩ := specLE_iff.2 (empty_subset _)
  have h2 := (specLE_iff_specializes.1 h1).eq
  exact absurd (congrArg ScottPowerSetOmegaOne.val h2) (by simp)

/-- The space is a $B$-space. -/
instance instBSpace : BSpace ScottPowerSetOmegaOne where
  exists_open_saturation U hU A hAU := by
    obtain ⟨F, hFA, hFU⟩ := hU A hAU
    have hsat : saturation ({⟨(F : Set OmegaOne)⟩} : Set ScottPowerSetOmegaOne) =
        {B : ScottPowerSetOmegaOne | (F : Set OmegaOne) ⊆ B.val} := by
      ext B
      simp only [saturation_singleton_eq, specLE_iff, mem_ofPred_eq]
    refine ⟨⟨(F : Set OmegaOne)⟩, hFU ⟨(F : Set OmegaOne)⟩ Subset.rfl, ?_, ?_⟩
    · rw [hsat]; exact isOpen_finset_upper F
    · rw [hsat]; exact hFA

/-- The space is a $d$-space. -/
instance instDSpace : DSpace ScottPowerSetOmegaOne where
  t0 := inferInstance
  exists_lub_and_mem_closure D hDne hDdir := by
    let S : ScottPowerSetOmegaOne := ⟨⋃ A ∈ D, A.val⟩
    refine ⟨S, ⟨fun A hAD ↦ specLE_iff.2 (subset_biUnion_of_mem hAD),
      fun u hu ↦ specLE_iff.2 (iUnion₂_subset fun A hAD ↦ specLE_iff.1 (hu A hAD))⟩, ?_⟩
    rw [mem_closure_iff]
    intro U hU hSU
    obtain ⟨F, hFS, hFU⟩ := hU S hSU
    have hbound : ∀ s : Finset OmegaOne, (s : Set OmegaOne) ⊆ S.val →
        ∃ B ∈ D, (s : Set OmegaOne) ⊆ B.val := by
      intro s
      classical
      induction s using Finset.induction_on with
      | empty =>
        intro _
        obtain ⟨A₀, hA₀⟩ := hDne
        exact ⟨A₀, hA₀, by simp⟩
      | @insert n s _ ih =>
        intro hs
        have hns : n ∈ S.val := hs (Finset.mem_coe.2 (Finset.mem_insert_self n s))
        obtain ⟨A₁, hA₁D, hnA₁⟩ := mem_iUnion₂.1 hns
        obtain ⟨A₂, hA₂D, hsA₂⟩ := ih ((Finset.coe_subset.2 (Finset.subset_insert n s)).trans hs)
        obtain ⟨B, hBD, h1B, h2B⟩ := hDdir A₁ hA₁D A₂ hA₂D
        refine ⟨B, hBD, ?_⟩
        rw [Finset.coe_insert]
        exact insert_subset (specLE_iff.1 h1B hnA₁) (hsA₂.trans (specLE_iff.1 h2B))
    obtain ⟨B, hBD, hFB⟩ := hbound F hFS
    exact ⟨B, hFU B hFB, hBD⟩

/-- The space is compact: the only open set containing `∅` is the whole space. -/
instance instCompactSpace : CompactSpace ScottPowerSetOmegaOne where
  isCompact_univ := by
    have hsat : saturation ({⟨∅⟩} : Set ScottPowerSetOmegaOne) = univ := by
      ext B
      simp only [saturation_singleton_eq, specLE_iff, empty_subset, ofPred_true, mem_univ]
    rw [← hsat]
    exact isCompact_saturation_singleton (⟨∅⟩ : ScottPowerSetOmegaOne)

/-- Every nonempty open set contains the whole set `ω₁`. -/
theorem top_mem_of_nonempty {U : Set ScottPowerSetOmegaOne} (hU : IsOpen U) (hne : U.Nonempty) :
    (⟨univ⟩ : ScottPowerSetOmegaOne) ∈ U := by
  obtain ⟨A, hA⟩ := hne
  obtain ⟨F, _, hF⟩ := hU A hA
  exact hF _ (subset_univ _)

/-- The space is connected: any two nonempty open sets meet at the whole set. -/
instance instConnectedSpace : ConnectedSpace ScottPowerSetOmegaOne where
  isPreconnected_univ := by
    refine (IsPreirreducible.isPreconnected ?_)
    intro u v hu hv ⟨a, _, ha⟩ ⟨b, _, hb⟩
    exact ⟨⟨univ⟩, trivial, top_mem_of_nonempty hu ⟨a, ha⟩, top_mem_of_nonempty hv ⟨b, hb⟩⟩
  toNonempty := inferInstance

/-- If a net of finite sets converges to `ω₁`, then it has a tail containing each given point. -/
private theorem exists_tail {S : Type} [LinearOrder S] [Nonempty S] {s : S → Set OmegaOne}
    (h : Tendsto (fun t ↦ (⟨s t⟩ : ScottPowerSetOmegaOne)) atTop (𝓝 ⟨univ⟩)) (ξ : OmegaOne) :
    ∃ b : S, ∀ t, b ≤ t → ξ ∈ s t := by
  have hopen := isOpen_finset_upper {ξ}
  have hmem : (⟨univ⟩ : ScottPowerSetOmegaOne) ∈
      {B : ScottPowerSetOmegaOne | (({ξ} : Finset OmegaOne) : Set OmegaOne) ⊆ B.val} := by
    simp only [Finset.coe_singleton, singleton_subset_iff, mem_ofPred_eq, mem_univ]
  have := h (hopen.mem_nhds hmem)
  simpa only [Finset.coe_singleton, singleton_subset_iff, mem_map, preimage_ofPred_eq,
      mem_atTop_sets, mem_ofPred_eq] using this

/-- The space is not radial: the finite sets accumulate at `ω₁`, but no net of finite sets
converges to it. -/
theorem not_radialSpace : ¬ RadialSpace ScottPowerSetOmegaOne := by
  intro hR
  obtain ⟨S, hne, hlin, -, hSA, hlim⟩ := hR.out
    {A : ScottPowerSetOmegaOne | A.val.Finite} ⟨univ⟩ (by
      rw [mem_closure_iff]
      intro U hU hx
      obtain ⟨F, -, hF⟩ := hU _ hx
      exact ⟨⟨(F : Set OmegaOne)⟩, hF _ (by simp), F.finite_toSet⟩)
  classical
  let s : S → Set OmegaOne := fun t ↦ t.val.val
  have hfin : ∀ t : S, (s t).Finite := fun t ↦ hSA t.property
  have htend : Tendsto (fun t : S ↦ (⟨s t⟩ : ScottPowerSetOmegaOne)) atTop (𝓝 ⟨univ⟩) := by
    simpa only using hlim
  choose β hβ using exists_tail htend
  let G : S → Set OmegaOne := fun t ↦ {ξ | β ξ ≤ t}
  have hGs : ∀ t, G t ⊆ s t := fun t ξ hξ ↦ hβ ξ t hξ
  have hGfin : ∀ t, (G t).Finite := fun t ↦ (hfin t).subset (hGs t)
  have hGmono : ∀ {t t'}, t ≤ t' → G t ⊆ G t' := fun h ξ hξ ↦ le_trans hξ h
  let H : ℕ → Set OmegaOne := fun n ↦ {ξ | ∃ t, β ξ ≤ t ∧ (G t).ncard ≤ n}
  have hH : ∀ n, (H n).Finite := by
    intro n
    by_contra hinf
    obtain ⟨T, hTsub, hTcard⟩ := Set.Infinite.exists_subset_card_eq hinf (n + 1)
    have hex : ∀ ξ ∈ T, ∃ t, β ξ ≤ t ∧ (G t).ncard ≤ n := fun ξ hξ ↦ hTsub hξ
    choose! t ht using hex
    have hTne : T.Nonempty := by
      rw [← Finset.card_pos, hTcard]; omega
    obtain ⟨x, hxT, hxmax⟩ := Finset.exists_max_image T t hTne
    have hsub : (T : Set OmegaOne) ⊆ G (t x) := fun ξ hξ ↦
      le_trans (ht ξ hξ).1 (hxmax ξ hξ)
    have := Set.ncard_le_ncard hsub (hGfin _)
    rw [Set.ncard_coe_finset, hTcard] at this
    have := (ht x hxT).2
    omega
  have hcover : (univ : Set OmegaOne) ⊆ ⋃ n, H n := by
    intro ξ _
    exact mem_iUnion.2 ⟨(G (β ξ)).ncard, β ξ, le_rfl, le_rfl⟩
  have hcount : (univ : Set OmegaOne).Countable :=
    (countable_iUnion fun n ↦ (hH n).countable).mono hcover
  exact not_countable_univ hcount

end ScottPowerSetOmegaOne

end TopologyByExample

end
end _Consolidated_007
