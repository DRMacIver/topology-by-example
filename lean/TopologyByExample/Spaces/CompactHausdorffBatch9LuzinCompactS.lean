/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.LuzinSets
import TopologyByExample.Operators.CountablePower
import Mathlib.Tactic.TypeStar

/-!
# Completely normal compact S-space from a Luzin set under `CH`

Under the continuum hypothesis `𝔠 = ℵ₁`, we construct a compact Hausdorff, zero-dimensional,
first-countable, hereditarily separable, completely normal (`T₅`) space
`TopologyByExample.LuzinCompactS.Space hCH` in `Type` that is not hereditarily paracompact
(and hence not perfectly normal, metrizable, scattered, or Corson compact).

## Construction

1. **Dense Luzin subset of Cantor space**: Using `CH` and `LuzinCH`, we obtain an injection
   `π : OmegaOne → (ℕ → Bool)` whose range `P` is both dense and a Luzin subset of the Cantor
   space `C = ℕ → Bool` (every meagre subset of `C` meets `P` in a countable set).
2. **Two-sided Kunen-line refinement on `OmegaOne`**: By well-founded recursion on `α : OmegaOne`,
   we construct a decreasing sequence of countable compact clopen neighbourhoods `nhd α k ⊆ Iic α`
   refining the Cantor cylinder topology via `π`. Enumerating all countable sequences in
   `OmegaOne` under `CH`, whenever `π α` lies in the Cantor closure of `π '' (guess γ ∩ Iio α)`
   with `γ ≤ α`, step `n` chooses two distinct points `p, q ∈ guess γ ∩ Iio α` inside
   disjoint clopen cylinders shrinking to `π α`, placing a compact clopen neighbourhood of `p`
   into `nhd α k` while keeping `q` outside `nhd α 0`.
3. **Compactification `Space hCH = OmegaOne ⊕ C`**: Points of `OmegaOne` carry their locally
   compact, locally countable clopen neighbourhoods `inl '' nhd α k`, while points `inr c` of the
   Cantor remainder carry clopen neighbourhoods
   `(inr '' cylinder c k) ∪ (inl '' (π ⁻¹' cylinder c k \ subtract c))`, where `subtract c` is
   `nhd α 0` if `c = π α` and `∅` otherwise.
4. **Complete normality**: Separated subsets `A, B` decompose along `range inr` and `range inl`
   into four pairs. The `(inr, inr)` pair separates via the metrizable projection
   `proj : Space → C`. The `(inl, inl)` pair separates by countable clopen covers using
   hereditary separability of the refined space and the `p`-side diagonalization. The cross pair
   `(inl, inr)` uses the `q`-side diagonalization to make `B₀ ∩ closure (π '' A₁)` countable and
   the Luzin property of `P` to cover the frontier of the uncovered closed subset of `C` by
   countably many clopen basic neighbourhoods.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.LuzinCompactS

/-! ### Section 1: Cantor space helpers and a dense Luzin subset under `CH` -/

/-- The Cantor space `ℕ → Bool` equipped with the product topology. -/
private abbrev Cantor : Type := ℕ → Bool

private theorem cylinder_anti {c : Cantor} {k₁ k₂ : ℕ} (hle : k₁ ≤ k₂) :
    PiNat.cylinder c k₂ ⊆ PiNat.cylinder c k₁ := fun _ hd ↦
  PiNat.mem_cylinder_iff.2 fun i hi ↦ PiNat.mem_cylinder_iff.1 hd i (hi.trans_le hle)

private theorem isClopen_cylinder (c : Cantor) (k : ℕ) : IsClopen (PiNat.cylinder c k) := by
  refine ⟨?_, PiNat.isOpen_cylinder (fun _ ↦ Bool) c k⟩
  rw [PiNat.cylinder_eq_pi]
  exact isClosed_set_pi fun _ _ ↦ isClosed_discrete _

private theorem disjoint_cylinder_of_ne {c₁ c₂ : Cantor} (hne : c₁ ≠ c₂) {m : ℕ}
    (hm : PiNat.firstDiff c₁ c₂ < m) :
    Disjoint (PiNat.cylinder c₁ m) (PiNat.cylinder c₂ m) := by
  rw [Set.disjoint_left]
  intro d hd₁ hd₂
  have h1 := PiNat.mem_cylinder_iff.1 hd₁ (PiNat.firstDiff c₁ c₂) hm
  have h2 := PiNat.mem_cylinder_iff.1 hd₂ (PiNat.firstDiff c₁ c₂) hm
  exact PiNat.apply_firstDiff_ne hne (h1.symm.trans h2)

private theorem not_mem_cylinder_of_ne {c₁ c₂ : Cantor} (hne : c₁ ≠ c₂) {m : ℕ}
    (hm : PiNat.firstDiff c₁ c₂ < m) : c₂ ∉ PiNat.cylinder c₁ m :=
  fun hc₂ ↦ Set.disjoint_left.1 (disjoint_cylinder_of_ne hne hm) hc₂
    (PiNat.self_mem_cylinder c₂ m)

private theorem cylinder_subset_cylinder_of_mem {c₁ c₂ : Cantor} {m₀ m₁ : ℕ} (hle : m₀ ≤ m₁)
    (hmem : c₂ ∈ PiNat.cylinder c₁ m₀) : PiNat.cylinder c₂ m₁ ⊆ PiNat.cylinder c₁ m₀ := by
  intro d hd
  refine PiNat.mem_cylinder_iff.2 fun i hi ↦ ?_
  have h1 := PiNat.mem_cylinder_iff.1 hd i (hi.trans_le hle)
  have h2 := PiNat.mem_cylinder_iff.1 hmem i hi
  exact h1.trans h2

private theorem exists_cylinder_subset_of_isOpen {U : Set Cantor} (hU : IsOpen U) {c : Cantor}
    (hc : c ∈ U) : ∃ k : ℕ, PiNat.cylinder c k ⊆ U := by
  obtain ⟨_, ⟨d, k, rfl⟩, hck, hkU⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).mem_nhds_iff.1 (hU.mem_nhds hc)
  have hcyl : PiNat.cylinder c k = PiNat.cylinder d k := PiNat.mem_cylinder_iff_eq.1 hck
  exact ⟨k, hcyl ▸ hkU⟩

private theorem perfectSpace_cantor : PerfectSpace Cantor := by
  by_contra h
  obtain ⟨c, hc⟩ := (hasIsolatedPoint_iff_not_perfectSpace.mpr h).exists_isOpen_singleton
  obtain ⟨k, hk⟩ := exists_cylinder_subset_of_isOpen hc (mem_singleton c)
  let c' : Cantor := Function.update c k (!c k)
  have hc' : c' ∈ PiNat.cylinder c k :=
    PiNat.mem_cylinder_iff.2 fun i hi ↦ by simp only [ne_eq, ne_of_lt hi, not_false_eq_true,
        update_of_ne, c']
  have heq : c' = c := mem_singleton_iff.1 (hk hc')
  have hval : c' k = c k := congrFun heq k
  simp only [update_self, Bool.not_eq_eq_eq_not, Bool.eq_not_self, c'] at hval

private theorem cardinal_cantor : #Cantor = 𝔠 := by
  rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.two_power_aleph0]

/-- Countable dense subset of `Cantor` consisting of eventually-false sequences. -/
private def denseCountableCantor : Set Cantor :=
  { c : Cantor | ∃ N : ℕ, ∀ n ≥ N, c n = false }

private theorem countable_denseCountableCantor : denseCountableCantor.Countable := by
  have hsub : denseCountableCantor ⊆
      ⋃ N : ℕ, range (fun f : Fin N → Bool ↦
        fun n : ℕ ↦ if h : n < N then f ⟨n, h⟩ else false) := by
    intro c ⟨N, hN⟩
    refine mem_iUnion.2 ⟨N, fun i : Fin N ↦ c i.val, ?_⟩
    funext n
    by_cases hn : n < N
    · simp only [hn, ↓reduceDIte]
    · simp only [hn, ↓reduceDIte, hN n (not_lt.1 hn)]
  exact (countable_iUnion fun N ↦ countable_range _).mono hsub

private theorem dense_denseCountableCantor : Dense denseCountableCantor := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨c, hcU⟩
  obtain ⟨k, hk⟩ := exists_cylinder_subset_of_isOpen hUo hcU
  let d : Cantor := fun n ↦ if n < k then c n else false
  refine ⟨d, hk (PiNat.mem_cylinder_iff.2 fun i hi ↦ by simp [d, hi]), k, fun n hn ↦ ?_⟩
  simp only [Bool.ite_false_right, not_lt.2 hn, decide_false, Bool.false_and, d]

private theorem exists_dense_luzin_injection (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ π : OmegaOne → Cantor,
      Injective π ∧ IsLuzinSet (range π) ∧ Dense (range π) := by
  let : PerfectSpace Cantor := perfectSpace_cantor
  obtain ⟨L, hL⟩ := LuzinCH.exists_isLuzinSet (X := Cantor) hCH
  let P : Set Cantor := L ∪ denseCountableCantor
  have hPLuz : IsLuzinSet P := by
    refine ⟨fun hc ↦ hL.not_countable (hc.mono subset_union_left), fun M hM ↦ ?_⟩
    rw [union_inter_distrib_right]
    exact (hL.countable_inter M hM).union (countable_denseCountableCantor.mono inter_subset_left)
  have hPDense : Dense P := dense_denseCountableCantor.mono subset_union_right
  have hle : #P ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH, ← cardinal_cantor]
    exact Cardinal.mk_set_le P
  have hge : #OmegaOne ≤ #P := by
    rw [OrdinalCardinalities.omegaOne, Cardinal.aleph_one_le_iff]
    exact lt_of_not_ge fun hle' ↦ hPLuz.not_countable_type (Cardinal.mk_le_aleph0_iff.1 hle')
  obtain ⟨e⟩ := Cardinal.eq.1 (le_antisymm hge hle)
  have hr : range (fun α ↦ (e α).val) = P := by
    ext c
    constructor
    · rintro ⟨α, rfl⟩; exact (e α).property
    · intro hc; exact ⟨e.symm ⟨c, hc⟩, by simp⟩
  exact ⟨fun α ↦ (e α).val, Subtype.val_injective.comp e.injective, hr.symm ▸ hPLuz,
    hr.symm ▸ hPDense⟩

/-- Under `CH`, a fixed injective map `OmegaOne → Cantor` whose range is a dense Luzin set. -/
private def luzinMap (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : OmegaOne → Cantor :=
  (exists_dense_luzin_injection hCH).choose

private theorem luzinMap_injective (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Injective (luzinMap hCH) :=
  (exists_dense_luzin_injection hCH).choose_spec.1

private theorem isLuzinSet_range_luzinMap (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    IsLuzinSet (range (luzinMap hCH)) :=
  (exists_dense_luzin_injection hCH).choose_spec.2.1

private theorem countable_preimage_of_isMeagre (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {M : Set Cantor} (hM : IsMeagre M) : (luzinMap hCH ⁻¹' M).Countable := by
  have hc := (isLuzinSet_range_luzinMap hCH).countable_inter M hM
  refine countable_of_injective_of_countable_image (luzinMap_injective hCH).injOn (hc.mono ?_)
  rintro _ ⟨α, hα, rfl⟩
  exact ⟨⟨α, rfl⟩, hα⟩

/-! ### Section 2: Two-sided Kunen-line refinement on `OmegaOne` -/

private theorem exists_bound_of_countable {A : Set OmegaOne} (hA : A.Countable) :
    ∃ β : OmegaOne, A ⊆ Iio β := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hA
  obtain ⟨β, hβ⟩ := exists_gt b
  exact ⟨β, fun x hx ↦ mem_Iio.2 (lt_of_le_of_lt (hb hx) hβ)⟩

/-- Under `CH`, a bijection enumerating all sequences `ℕ → OmegaOne`. -/
private def seqEquiv (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    OmegaOne ≃ (ℕ → OmegaOne) :=
  Classical.choice (Cardinal.eq.1 (by
    rw [OrdinalCardinalities.omegaOne, Cardinal.mk_arrow, Cardinal.mk_nat,
      OrdinalCardinalities.omegaOne, Cardinal.lift_id, Cardinal.lift_aleph0, ← hCH,
      Cardinal.continuum_power_aleph0]))

/-- The `γ`-th enumerated countable subset of `OmegaOne`. -/
private def guess (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (γ : OmegaOne) : Set OmegaOne :=
  range (seqEquiv hCH γ)

private theorem exists_guess (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A : Set OmegaOne} (hA : A.Countable) (hAn : A.Nonempty) :
    ∃ γ : OmegaOne, guess hCH γ = A := by
  obtain ⟨g, hg⟩ := hA.exists_eq_range hAn
  exact ⟨(seqEquiv hCH).symm g, by simp [guess, hg]⟩

/-- A fixed surjection `ℕ → Iic α` for every `α : OmegaOne`. -/
private def enumLe (α : OmegaOne) : ℕ → Iic α := by
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  have : Nonempty (Iic α) := ⟨⟨α, mem_Iic.2 le_rfl⟩⟩
  exact Classical.choose (exists_surjective_nat (Iic α))

private theorem enumLe_surjective (α : OmegaOne) : Surjective (enumLe α) := by
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  have : Nonempty (Iic α) := ⟨⟨α, mem_Iic.2 le_rfl⟩⟩
  exact Classical.choose_spec (exists_surjective_nat (Iic α))

/-- Restrict a neighbourhood family `N` to `Iio α`, assigning `{β}` elsewhere. -/
private def restrictBelow (α : OmegaOne) (N : OmegaOne → ℕ → Set OmegaOne)
    (β : OmegaOne) (k : ℕ) : Set OmegaOne :=
  if β < α then N β k else {β}

private theorem restrictBelow_of_lt {α : OmegaOne} {N : OmegaOne → ℕ → Set OmegaOne}
    {β : OmegaOne} (hβ : β < α) (k : ℕ) : restrictBelow α N β k = N β k := by
  simp only [restrictBelow, hβ, ↓reduceIte]

private theorem restrictBelow_congr {α : OmegaOne} {N₁ N₂ : OmegaOne → ℕ → Set OmegaOne}
    (heq : ∀ β < α, ∀ k, N₁ β k = N₂ β k) :
    restrictBelow α N₁ = restrictBelow α N₂ := by
  funext β k
  unfold restrictBelow
  split_ifs with hβ
  · exact heq β hβ k
  · rfl

/-- Validity of a neighbourhood family `N` on `Iio α`. -/
private structure ValidBelow (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (N : OmegaOne → ℕ → Set OmegaOne) (α : OmegaOne) : Prop where
  mem : ∀ β < α, ∀ k, β ∈ N β k
  anti : ∀ β < α, ∀ {k₁ k₂}, k₁ ≤ k₂ → N β k₂ ⊆ N β k₁
  sub_Iic : ∀ β < α, ∀ k, N β k ⊆ Iic β
  proj_cyl : ∀ β < α, ∀ k, ∀ γ ∈ N β k,
    luzinMap hCH γ ∈ PiNat.cylinder (luzinMap hCH β) k
  open_like : ∀ β < α, ∀ k, ∀ γ ∈ N β k, ∃ m, N γ m ⊆ N β k
  closed_like : ∀ β < α, ∀ k, ∀ γ < α, γ ∉ N β k → ∃ m, Disjoint (N γ m) (N β k)
  closed_image : ∀ β < α, ∀ k, IsClosed (luzinMap hCH '' N β k)

/-- Validity of a neighbourhood family `N` on `Iic α`. -/
private structure ValidLe (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (N : OmegaOne → ℕ → Set OmegaOne) (α : OmegaOne) : Prop where
  mem : ∀ β ≤ α, ∀ k, β ∈ N β k
  anti : ∀ β ≤ α, ∀ {k₁ k₂}, k₁ ≤ k₂ → N β k₂ ⊆ N β k₁
  sub_Iic : ∀ β ≤ α, ∀ k, N β k ⊆ Iic β
  proj_cyl : ∀ β ≤ α, ∀ k, ∀ γ ∈ N β k,
    luzinMap hCH γ ∈ PiNat.cylinder (luzinMap hCH β) k
  open_like : ∀ β ≤ α, ∀ k, ∀ γ ∈ N β k, ∃ m, N γ m ⊆ N β k
  closed_like : ∀ β ≤ α, ∀ k, ∀ γ ≤ α, γ ∉ N β k → ∃ m, Disjoint (N γ m) (N β k)
  closed_image : ∀ β ≤ α, ∀ k, IsClosed (luzinMap hCH '' N β k)

private theorem validBelow_of_forall_validLe {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    {N : OmegaOne → ℕ → Set OmegaOne} {α : OmegaOne}
    (h : ∀ β < α, ValidLe hCH N β) : ValidBelow hCH N α where
  mem β hβ k := (h β hβ).mem β le_rfl k
  anti β hβ _ _ hle := (h β hβ).anti β le_rfl hle
  sub_Iic β hβ k := (h β hβ).sub_Iic β le_rfl k
  proj_cyl β hβ k γ hγ := (h β hβ).proj_cyl β le_rfl k γ hγ
  open_like β hβ k γ hγ := (h β hβ).open_like β le_rfl k γ hγ
  closed_like β hβ k γ hγ hnot :=
    (h (max β γ) (max_lt hβ hγ)).closed_like β (le_max_left _ _) k γ (le_max_right _ _) hnot
  closed_image β hβ k := (h β hβ).closed_image β le_rfl k

private theorem validBelow_restrictBelow_iff {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    {N : OmegaOne → ℕ → Set OmegaOne} {α : OmegaOne} :
    ValidBelow hCH (restrictBelow α N) α ↔ ValidBelow hCH N α := by
  constructor <;> intro hv
  · refine ⟨fun β hβ k ↦ by have h := hv.mem β hβ k; rwa [restrictBelow_of_lt hβ k] at h,
      fun β hβ _ _ hle ↦ by
        have h := hv.anti β hβ hle
        rwa [restrictBelow_of_lt hβ, restrictBelow_of_lt hβ] at h,
      fun β hβ k ↦ by have h := hv.sub_Iic β hβ k; rwa [restrictBelow_of_lt hβ k] at h,
      fun β hβ k γ hγ ↦ hv.proj_cyl β hβ k γ (by rwa [restrictBelow_of_lt hβ k]),
      fun β hβ k γ hγ ↦ ?_,
      fun β hβ k γ hγ hnot ↦ ?_,
      fun β hβ k ↦ by have h := hv.closed_image β hβ k; rwa [restrictBelow_of_lt hβ k] at h⟩
    · have hγR : γ ∈ restrictBelow α N β k := by rwa [restrictBelow_of_lt hβ k]
      have hγlt : γ < α := lt_of_le_of_lt (mem_Iic.1 (hv.sub_Iic β hβ k hγR)) hβ
      obtain ⟨m, hm⟩ := hv.open_like β hβ k γ hγR
      exact ⟨m, by rwa [restrictBelow_of_lt hγlt m, restrictBelow_of_lt hβ k] at hm⟩
    · have hnotR : γ ∉ restrictBelow α N β k := by rwa [restrictBelow_of_lt hβ k]
      obtain ⟨m, hm⟩ := hv.closed_like β hβ k γ hγ hnotR
      exact ⟨m, by rwa [restrictBelow_of_lt hγ m, restrictBelow_of_lt hβ k] at hm⟩
  · refine ⟨fun β hβ k ↦ by rw [restrictBelow_of_lt hβ k]; exact hv.mem β hβ k,
      fun β hβ _ _ hle ↦ by
        rw [restrictBelow_of_lt hβ, restrictBelow_of_lt hβ]; exact hv.anti β hβ hle,
      fun β hβ k ↦ by rw [restrictBelow_of_lt hβ k]; exact hv.sub_Iic β hβ k,
      fun β hβ k γ hγ ↦ hv.proj_cyl β hβ k γ (by rwa [restrictBelow_of_lt hβ k] at hγ),
      fun β hβ k γ hγ ↦ ?_,
      fun β hβ k γ hγ hnot ↦ ?_,
      fun β hβ k ↦ by rw [restrictBelow_of_lt hβ k]; exact hv.closed_image β hβ k⟩
    · rw [restrictBelow_of_lt hβ k] at hγ
      have hγlt : γ < α := lt_of_le_of_lt (mem_Iic.1 (hv.sub_Iic β hβ k hγ)) hβ
      obtain ⟨m, hm⟩ := hv.open_like β hβ k γ hγ
      exact ⟨m, by rw [restrictBelow_of_lt hγlt m, restrictBelow_of_lt hβ k]; exact hm⟩
    · rw [restrictBelow_of_lt hβ k] at hnot
      obtain ⟨m, hm⟩ := hv.closed_like β hβ k γ hγ hnot
      exact ⟨m, by rw [restrictBelow_of_lt hγ m, restrictBelow_of_lt hβ k]; exact hm⟩

/-- The two-point picking condition at stage `α`, task `γ`, and cylinder radius `m₀`. -/
private def CanPick (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α γ : OmegaOne) (m₀ : ℕ) : Prop :=
  ∃ p ∈ guess hCH γ ∩ Iio α, ∃ q ∈ guess hCH γ ∩ Iio α,
    p ≠ q ∧
    luzinMap hCH p ∈ PiNat.cylinder (luzinMap hCH α) m₀ ∧
    luzinMap hCH q ∈ PiNat.cylinder (luzinMap hCH α) m₀

private theorem canPick_of_mem_closure (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {α γ : OmegaOne} (hcl : luzinMap hCH α ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio α)))
    (m₀ : ℕ) : CanPick hCH α γ m₀ := by
  let π := luzinMap hCH
  obtain ⟨_, hpCyl, p, hpR, rfl⟩ := mem_closure_iff.1 hcl (PiNat.cylinder (π α) m₀)
    (PiNat.isOpen_cylinder (fun _ ↦ Bool) (π α) m₀) (PiNat.self_mem_cylinder (π α) m₀)
  have hp_ne : p ≠ α := ne_of_lt (mem_Iio.1 hpR.2)
  have hπp_ne : π α ≠ π p := fun h ↦ hp_ne (luzinMap_injective hCH h.symm)
  let m' : ℕ := max m₀ (PiNat.firstDiff (π α) (π p) + 1)
  obtain ⟨_, hqCyl, q, hqR, rfl⟩ := mem_closure_iff.1 hcl (PiNat.cylinder (π α) m')
    (PiNat.isOpen_cylinder (fun _ ↦ Bool) (π α) m') (PiNat.self_mem_cylinder (π α) m')
  have hp_not : π p ∉ PiNat.cylinder (π α) m' :=
    not_mem_cylinder_of_ne hπp_ne (lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _))
  have hpq : p ≠ q := fun h ↦ hp_not (h ▸ hqCyl)
  exact ⟨p, hpR, q, hqR, hpq, hpCyl, cylinder_anti (le_max_left _ _) hqCyl⟩

/-- One step of the `ℕ`-recursion at stage `α`, returning `(nextRadius, chosenPiece)`. -/
private def stageStep (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n m₀ : ℕ) : ℕ × Option (OmegaOne × ℕ × OmegaOne) := by
  classical
  let π := luzinMap hCH
  let γ : OmegaOne := (enumLe α (Nat.unpair n).1).val
  exact if h : CanPick hCH α γ m₀ then
    let p : OmegaOne := Classical.choose h
    have hpSpec := Classical.choose_spec h
    let q : OmegaOne := Classical.choose hpSpec.2
    let m₁ : ℕ :=
      max (max (m₀ + 1) (PiNat.firstDiff (π α) (π p) + 1))
        (max (PiNat.firstDiff (π α) (π q) + 1) (PiNat.firstDiff (π p) (π q) + 1))
    (m₁, some (p, m₁, q))
  else
    (m₀ + 1, none)

/-- The `ℕ`-recursion at stage `α`, returning `(rad n, choice (n - 1))`. -/
private def stageRec (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    ℕ → ℕ × Option (OmegaOne × ℕ × OmegaOne)
  | 0 => (0, none)
  | n + 1 => stageStep hCH α n (stageRec hCH α n).1

/-- The shrinking cylinder radius at step `n` of stage `α`. -/
private def stageRad (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) (n : ℕ) :
    ℕ :=
  (stageRec hCH α n).1

/-- The chosen `(p, m₁, q)` at step `n` of stage `α`, if any. -/
private def stageChoice (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) (n : ℕ) :
    Option (OmegaOne × ℕ × OmegaOne) :=
  (stageRec hCH α (n + 1)).2

/-- The `n`-th piece set at stage `α` built from an earlier neighbourhood family `N_lt`. -/
private def stagePiece (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (N_lt : OmegaOne → ℕ → Set OmegaOne) (α : OmegaOne) (n : ℕ) : Set OmegaOne :=
  match stageChoice hCH α n with
  | none => ∅
  | some (p, m₁, _) => N_lt p m₁

private theorem stageRad_strictMono (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) : StrictMono (stageRad hCH α) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  change (stageRec hCH α n).1 < (stageStep hCH α n (stageRec hCH α n).1).1
  unfold stageStep
  dsimp only
  split_ifs
  · exact Nat.lt_of_succ_le ((le_max_left _ _).trans (le_max_left _ _))
  · exact Nat.lt_succ_self _

private theorem stageRad_ge (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n : ℕ) : n ≤ stageRad hCH α n := by
  induction n with
  | zero => exact Nat.zero_le _
  | succ n ih =>
    exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (stageRad_strictMono hCH α (Nat.lt_succ_self n)))

private theorem stageChoice_spec (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n : ℕ) :
    let π := luzinMap hCH
    let γ : OmegaOne := (enumLe α (Nat.unpair n).1).val
    let m₀ := stageRad hCH α n
    let m₁ := stageRad hCH α (n + 1)
    (∀ p r q, stageChoice hCH α n = some (p, r, q) →
      r = m₁ ∧
      p ∈ guess hCH γ ∩ Iio α ∧
      q ∈ guess hCH γ ∩ Iio α ∧
      p ≠ q ∧
      π p ∈ PiNat.cylinder (π α) m₀ ∧
      π q ∈ PiNat.cylinder (π α) m₀ ∧
      PiNat.firstDiff (π α) (π p) < m₁ ∧
      PiNat.firstDiff (π α) (π q) < m₁ ∧
      PiNat.firstDiff (π p) (π q) < m₁) ∧
    (CanPick hCH α γ m₀ → ∃ p r q, stageChoice hCH α n = some (p, r, q)) := by
  classical
  dsimp only [stageChoice, stageRad, stageRec, stageStep]
  set π := luzinMap hCH
  set γ : OmegaOne := (enumLe α (Nat.unpair n).1).val
  set m₀ := (stageRec hCH α n).1
  split_ifs with h
  · set p := Classical.choose h
    have hpSpec := Classical.choose_spec h
    set q := Classical.choose hpSpec.2
    have hqSpec := Classical.choose_spec hpSpec.2
    set m₁ :=
      max (max (m₀ + 1) (PiNat.firstDiff (π α) (π p) + 1))
        (max (PiNat.firstDiff (π α) (π q) + 1) (PiNat.firstDiff (π p) (π q) + 1))
    constructor
    · intro p' r' q' hEq
      have htuple : (p, m₁, q) = (p', r', q') := Option.some.inj hEq
      have hp' : p = p' := congrArg Prod.fst htuple
      have hr' : m₁ = r' := congrArg (fun t ↦ t.2.1) htuple
      have hq' : q = q' := congrArg (fun t ↦ t.2.2) htuple
      subst hp'; subst hr'; subst hq'
      refine ⟨rfl, hpSpec.1, hqSpec.1, hqSpec.2.1, hqSpec.2.2.1, hqSpec.2.2.2, ?_, ?_, ?_⟩
      · exact Nat.lt_of_succ_le ((le_max_right _ _).trans (le_max_left _ _))
      · exact Nat.lt_of_succ_le ((le_max_left _ _).trans (le_max_right _ _))
      · exact Nat.lt_of_succ_le ((le_max_right _ _).trans (le_max_right _ _))
    · intro _
      exact ⟨p, m₁, q, rfl⟩
  · constructor
    · intro p r q hEq; cases hEq
    · intro hc; exact (h hc).elim

private theorem stagePiece_proj_ring (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {N_lt : OmegaOne → ℕ → Set OmegaOne} {α : OmegaOne} (hv : ValidBelow hCH N_lt α) (n : ℕ) :
    luzinMap hCH '' stagePiece hCH N_lt α n ⊆
      PiNat.cylinder (luzinMap hCH α) (stageRad hCH α n) \
      PiNat.cylinder (luzinMap hCH α) (stageRad hCH α (n + 1)) := by
  unfold stagePiece
  rcases hc : stageChoice hCH α n with _ | ⟨p, r, q⟩
  · simp only [image_empty, empty_subset]
  · have hs := (stageChoice_spec hCH α n).1 p r q hc
    rcases hs with ⟨rfl, hpR, -, -, hpCyl, -, hdiff_p, -, -⟩
    have hplt : p < α := mem_Iio.1 hpR.2
    have hlt : stageRad hCH α n ≤ stageRad hCH α (n + 1) :=
      (stageRad_strictMono hCH α (Nat.lt_succ_self n)).le
    have hπp_ne : luzinMap hCH α ≠ luzinMap hCH p :=
      fun h ↦ (ne_of_lt hplt) (luzinMap_injective hCH h.symm)
    rintro _ ⟨u, hu, rfl⟩
    have huCyl : luzinMap hCH u ∈ PiNat.cylinder (luzinMap hCH p) (stageRad hCH α (n + 1)) :=
      hv.proj_cyl p hplt (stageRad hCH α (n + 1)) u hu
    refine ⟨cylinder_subset_cylinder_of_mem hlt hpCyl huCyl, fun huNext ↦ ?_⟩
    exact Set.disjoint_left.1 (disjoint_cylinder_of_ne hπp_ne hdiff_p) huNext huCyl

/-- Stage-`α` neighbourhood definition normalized to depend only on `Iio α`. -/
private def stageNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (N_raw : OmegaOne → ℕ → Set OmegaOne) (α : OmegaOne) (k : ℕ) : Set OmegaOne :=
  {α} ∪ ⋃ n ≥ k, stagePiece hCH (restrictBelow α N_raw) α n

/-- Well-founded recursion defining the basic neighbourhoods `nhd hCH α k` on `OmegaOne`. -/
private def nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    OmegaOne → ℕ → Set OmegaOne :=
  wellFounded_lt.fix fun α prev ↦
    let N_lt : OmegaOne → ℕ → Set OmegaOne := fun β k ↦
      if h : β < α then prev β h k else {β}
    stageNhd hCH N_lt α

private theorem nhd_eq_stageNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) :
    nhd hCH α k = stageNhd hCH (nhd hCH) α k := by
  have hfix : nhd hCH α k =
      stageNhd hCH (fun β m ↦ if β < α then nhd hCH β m else {β}) α k := by
    conv_lhs => unfold nhd
    rw [WellFounded.fix_eq]
    rfl
  rw [hfix]
  unfold stageNhd
  have hres : restrictBelow α (fun β m ↦ if β < α then nhd hCH β m else {β}) =
      restrictBelow α (nhd hCH) :=
    restrictBelow_congr fun β hβ m ↦ by simp only [hβ, ↓reduceIte]
  rw [hres]

private theorem stagePiece_nhd_eq (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n : ℕ) :
    stagePiece hCH (restrictBelow α (nhd hCH)) α n =
      match stageChoice hCH α n with
      | none => ∅
      | some (p, r, _) => nhd hCH p r := by
  unfold stagePiece
  rcases hc : stageChoice hCH α n with _ | ⟨p, r, q⟩
  · rfl
  · have hs := (stageChoice_spec hCH α n).1 p r q hc
    exact restrictBelow_of_lt (mem_Iio.1 hs.2.1.2) r

/-- All seven neighbourhood invariants hold at every ordinal `α : OmegaOne`. -/
private theorem validLe_all (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    ValidLe hCH (nhd hCH) α := by
  refine wellFounded_lt.induction α fun α ih ↦ ?_
  have hv : ValidBelow hCH (nhd hCH) α := validBelow_of_forall_validLe ih
  have hvR : ValidBelow hCH (restrictBelow α (nhd hCH)) α := validBelow_restrictBelow_iff.2 hv
  have hpiece_sub_Iio : ∀ n : ℕ, stagePiece hCH (restrictBelow α (nhd hCH)) α n ⊆ Iio α := by
    intro n
    rw [stagePiece_nhd_eq]
    rcases hc : stageChoice hCH α n with _ | ⟨p, r, q⟩
    · exact empty_subset _
    · have hs := (stageChoice_spec hCH α n).1 p r q hc
      have hplt : p < α := mem_Iio.1 hs.2.1.2
      exact (hv.sub_Iic p hplt r).trans (Iic_subset_Iio.2 hplt)
  have hpiece_closed : ∀ n : ℕ,
      IsClosed (luzinMap hCH '' stagePiece hCH (restrictBelow α (nhd hCH)) α n) := by
    intro n
    rw [stagePiece_nhd_eq]
    rcases hc : stageChoice hCH α n with _ | ⟨p, r, q⟩
    · simp only [image_empty, finite_empty, Finite.isClosed]
    · have hs := (stageChoice_spec hCH α n).1 p r q hc
      exact hv.closed_image p (mem_Iio.1 hs.2.1.2) r
  have hproj_α : ∀ k, ∀ γ ∈ nhd hCH α k,
      luzinMap hCH γ ∈ PiNat.cylinder (luzinMap hCH α) k := by
    intro k γ hγ
    rw [nhd_eq_stageNhd, stageNhd] at hγ
    rcases hγ with rfl | hγ
    · exact PiNat.self_mem_cylinder _ k
    · obtain ⟨n, hnk, hγn⟩ := mem_iUnion₂.1 hγ
      have hring := stagePiece_proj_ring hCH hvR n (mem_image_of_mem _ hγn)
      exact cylinder_anti (hnk.trans (stageRad_ge hCH α n)) hring.1
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- mem
    intro β hβ k
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.mem β hlt k
    · rw [hβeq, nhd_eq_stageNhd, stageNhd]; exact Or.inl rfl
  · -- anti
    intro β hβ k₁ k₂ hle
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.anti β hlt hle
    · rw [hβeq, nhd_eq_stageNhd, nhd_eq_stageNhd, stageNhd, stageNhd]
      exact union_subset_union_right _
        (iUnion₂_subset fun n hn ↦ subset_iUnion₂_of_subset n (hle.trans hn) Subset.rfl)
  · -- sub_Iic
    intro β hβ k
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.sub_Iic β hlt k
    · rw [hβeq, nhd_eq_stageNhd, stageNhd]
      rintro γ (rfl | hγ)
      · exact mem_Iic.2 le_rfl
      · obtain ⟨n, -, hγn⟩ := mem_iUnion₂.1 hγ
        exact mem_Iic.2 (mem_Iio.1 (hpiece_sub_Iio n hγn)).le
  · -- proj_cyl
    intro β hβ k γ hγ
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.proj_cyl β hlt k γ hγ
    · rw [hβeq] at hγ ⊢
      exact hproj_α k γ hγ
  · -- open_like
    intro β hβ k γ hγ
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.open_like β hlt k γ hγ
    · rw [hβeq] at hγ ⊢
      rw [nhd_eq_stageNhd, stageNhd] at hγ
      rcases hγ with rfl | hγ
      · exact ⟨k, Subset.rfl⟩
      · obtain ⟨n, hnk, hγn⟩ := mem_iUnion₂.1 hγ
        rw [stagePiece_nhd_eq] at hγn
        rcases hc : stageChoice hCH α n with _ | ⟨p, r, q⟩
        · rw [hc] at hγn; exact hγn.elim
        · rw [hc] at hγn
          have hs := (stageChoice_spec hCH α n).1 p r q hc
          obtain ⟨m, hm⟩ := hv.open_like p (mem_Iio.1 hs.2.1.2) r γ hγn
          refine ⟨m, hm.trans fun u hu ↦ ?_⟩
          rw [nhd_eq_stageNhd, stageNhd]
          refine Or.inr (mem_iUnion₂.2 ⟨n, hnk, ?_⟩)
          rw [stagePiece_nhd_eq, hc]
          exact hu
  · -- closed_like
    intro β hβ k γ hγ hnot
    rcases lt_or_eq_of_le hβ with hβlt | hβeq <;> rcases lt_or_eq_of_le hγ with hγlt | hγeq
    · exact hv.closed_like β hβlt k γ hγlt hnot
    · -- β < α, γ = α
      rw [hγeq] at hnot ⊢
      have hαNotImg : luzinMap hCH α ∉ luzinMap hCH '' nhd hCH β k := by
        rintro ⟨u, hu, heq⟩
        have huEq : u = α := luzinMap_injective hCH heq
        subst huEq
        exact not_lt_of_ge (mem_Iic.1 (hv.sub_Iic β hβlt k hu)) hβlt
      obtain ⟨m, hm⟩ := exists_cylinder_subset_of_isOpen
        (hv.closed_image β hβlt k).isOpen_compl hαNotImg
      refine ⟨m, Set.disjoint_left.2 fun u huα huβ ↦ ?_⟩
      exact hm (hproj_α m u huα) (mem_image_of_mem _ huβ)
    · -- β = α, γ < α
      rw [hβeq] at hnot ⊢
      have hne : luzinMap hCH γ ≠ luzinMap hCH α :=
        fun h ↦ (ne_of_lt hγlt) (luzinMap_injective hCH h)
      let M : ℕ := PiNat.firstDiff (luzinMap hCH γ) (luzinMap hCH α) + 1
      have hfin : ∀ n : Fin M, ∃ mn : ℕ, n.val ≥ k →
          Disjoint (nhd hCH γ mn)
            (stagePiece hCH (restrictBelow α (nhd hCH)) α n.val) := by
        intro n
        by_cases hnk : n.val ≥ k
        · rw [stagePiece_nhd_eq]
          rcases hc : stageChoice hCH α n.val with _ | ⟨p, r, q⟩
          · exact ⟨0, fun _ ↦ disjoint_empty _⟩
          · have hs := (stageChoice_spec hCH α n.val).1 p r q hc
            have hγ_not : γ ∉ nhd hCH p r := fun hmem ↦ by
              apply hnot
              rw [nhd_eq_stageNhd, stageNhd]
              refine Or.inr (mem_iUnion₂.2 ⟨n.val, hnk, ?_⟩)
              rw [stagePiece_nhd_eq, hc]
              exact hmem
            obtain ⟨mn, hmn⟩ := hv.closed_like p (mem_Iio.1 hs.2.1.2) r γ hγlt hγ_not
            exact ⟨mn, fun _ ↦ hmn⟩
        · exact ⟨0, fun h ↦ (hnk h).elim⟩
      choose mn hmn using hfin
      let m : ℕ := max M (Finset.univ.sup mn)
      refine ⟨m, Set.disjoint_left.2 fun u huγ huα ↦ ?_⟩
      rw [nhd_eq_stageNhd, stageNhd] at huα
      have huCylγ : luzinMap hCH u ∈ PiNat.cylinder (luzinMap hCH γ) M :=
        hv.proj_cyl γ hγlt M u (hv.anti γ hγlt (le_max_left _ _) huγ)
      have hdisjM : Disjoint (PiNat.cylinder (luzinMap hCH γ) M)
          (PiNat.cylinder (luzinMap hCH α) M) :=
        disjoint_cylinder_of_ne hne (Nat.lt_succ_self _)
      rcases huα with rfl | huα
      · exact Set.disjoint_left.1 hdisjM huCylγ (PiNat.self_mem_cylinder _ M)
      · obtain ⟨n, hnk, hun⟩ := mem_iUnion₂.1 huα
        by_cases hnM : n < M
        · have hle : mn ⟨n, hnM⟩ ≤ m :=
            (Finset.le_sup (f := mn) (Finset.mem_univ ⟨n, hnM⟩)).trans (le_max_right _ _)
          exact Set.disjoint_left.1 (hmn ⟨n, hnM⟩ hnk) (hv.anti γ hγlt hle huγ) hun
        · have hMn : M ≤ n := not_lt.1 hnM
          have hring := stagePiece_proj_ring hCH hvR n (mem_image_of_mem _ hun)
          have huCylα : luzinMap hCH u ∈ PiNat.cylinder (luzinMap hCH α) M :=
            cylinder_anti (hMn.trans (stageRad_ge hCH α n)) hring.1
          exact Set.disjoint_left.1 hdisjM huCylγ huCylα
    · -- β = α, γ = α
      exfalso
      rw [hβeq, hγeq, nhd_eq_stageNhd, stageNhd] at hnot
      exact hnot (Or.inl rfl)
  · -- closed_image
    intro β hβ k
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.closed_image β hlt k
    · rw [hβeq, ← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro c hc
      have hcne : c ≠ luzinMap hCH α := fun h ↦
        hc ⟨α, by rw [nhd_eq_stageNhd, stageNhd]; exact Or.inl rfl, h.symm⟩
      let M : ℕ := PiNat.firstDiff c (luzinMap hCH α) + 1
      let F : Set Cantor :=
        ⋃ n ∈ Finset.Ico k M, luzinMap hCH '' stagePiece hCH (restrictBelow α (nhd hCH)) α n
      have hFcl : IsClosed F :=
        (Finset.finite_toSet _).isClosed_biUnion fun n _ ↦ hpiece_closed n
      have hcNotF : c ∉ F := by
        intro hcF
        obtain ⟨n, hn, u, hun, rfl⟩ := mem_iUnion₂.1 hcF
        apply hc
        refine ⟨u, ?_, rfl⟩
        rw [nhd_eq_stageNhd, stageNhd]
        exact Or.inr (mem_iUnion₂.2 ⟨n, (Finset.mem_Ico.1 hn).1, hun⟩)
      refine ⟨PiNat.cylinder c M \ F, ?_,
        (PiNat.isOpen_cylinder (fun _ ↦ Bool) c M).sdiff hFcl,
        ⟨PiNat.self_mem_cylinder c M, hcNotF⟩⟩
      rintro d ⟨hdCyl, hdNotF⟩ ⟨u, hu, rfl⟩
      rw [nhd_eq_stageNhd, stageNhd] at hu
      have hdisjM : Disjoint (PiNat.cylinder c M) (PiNat.cylinder (luzinMap hCH α) M) :=
        disjoint_cylinder_of_ne hcne (Nat.lt_succ_self _)
      rcases hu with rfl | hu
      · exact Set.disjoint_left.1 hdisjM hdCyl (PiNat.self_mem_cylinder _ M)
      · obtain ⟨n, hnk, hun⟩ := mem_iUnion₂.1 hu
        by_cases hnM : n < M
        · exact hdNotF (mem_iUnion₂.2 ⟨n, Finset.mem_Ico.2 ⟨hnk, hnM⟩, mem_image_of_mem _ hun⟩)
        · have hring := stagePiece_proj_ring hCH hvR n (mem_image_of_mem _ hun)
          have huCylα : luzinMap hCH u ∈ PiNat.cylinder (luzinMap hCH α) M :=
            cylinder_anti ((not_lt.1 hnM).trans (stageRad_ge hCH α n)) hring.1
          exact Set.disjoint_left.1 hdisjM hdCyl huCylα

private theorem validBelow_all (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    ValidBelow hCH (nhd hCH) α :=
  validBelow_of_forall_validLe fun β _ ↦ validLe_all hCH β

private theorem mem_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) (k : ℕ) :
    α ∈ nhd hCH α k := (validLe_all hCH α).mem α le_rfl k

private theorem anti_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne)
    {k₁ k₂ : ℕ} (h : k₁ ≤ k₂) : nhd hCH α k₂ ⊆ nhd hCH α k₁ :=
  (validLe_all hCH α).anti α le_rfl h

private theorem sub_Iic_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) : nhd hCH α k ⊆ Iic α :=
  (validLe_all hCH α).sub_Iic α le_rfl k

private theorem proj_cyl_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) {β : OmegaOne} (hβ : β ∈ nhd hCH α k) :
    luzinMap hCH β ∈ PiNat.cylinder (luzinMap hCH α) k :=
  (validLe_all hCH α).proj_cyl α le_rfl k β hβ

private theorem open_like_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) {β : OmegaOne} (hβ : β ∈ nhd hCH α k) :
    ∃ m : ℕ, nhd hCH β m ⊆ nhd hCH α k :=
  (validLe_all hCH α).open_like α le_rfl k β hβ

private theorem closed_like_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) {β : OmegaOne} (hβ : β ∉ nhd hCH α k) :
    ∃ m : ℕ, Disjoint (nhd hCH β m) (nhd hCH α k) :=
  (validLe_all hCH (max α β)).closed_like α (le_max_left _ _) k β (le_max_right _ _) hβ

/-- The two-sided diagonalization lemma: if `γ ≤ α` and `π α ∈ closure (π '' (guess γ ∩ Iio α))`,
then for every `k : ℕ` there exist `p, q ∈ guess γ ∩ Iio α` such that `p ∈ nhd α k`,
`π q ∈ cylinder (π α) k`, and `q ∉ nhd α 0`. -/
private theorem two_sided_hit (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {α γ : OmegaOne} (hγα : γ ≤ α)
    (hcl : luzinMap hCH α ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio α))) (k : ℕ) :
    (∃ p ∈ guess hCH γ ∩ Iio α, p ∈ nhd hCH α k) ∧
    (∃ q ∈ guess hCH γ ∩ Iio α,
      luzinMap hCH q ∈ PiNat.cylinder (luzinMap hCH α) k ∧ q ∉ nhd hCH α 0) := by
  obtain ⟨j, hj⟩ := enumLe_surjective α ⟨γ, mem_Iic.2 hγα⟩
  let n : ℕ := Nat.pair j k
  have hkn : k ≤ n := Nat.right_le_pair j k
  have hunp : (Nat.unpair n).1 = j := by simp only [Nat.unpair_pair, n]
  have hγeq : (enumLe α (Nat.unpair n).1).val = γ := by rw [hunp, hj]
  have hcan : CanPick hCH α (enumLe α (Nat.unpair n).1).val (stageRad hCH α n) := by
    rw [hγeq]
    exact canPick_of_mem_closure hCH hcl (stageRad hCH α n)
  obtain ⟨p, r, q, hc⟩ := (stageChoice_spec hCH α n).2 hcan
  have hs := (stageChoice_spec hCH α n).1 p r q hc
  rw [hγeq] at hs
  rcases hs with ⟨rfl, hpR, hqR, hpq, -, hqCyl, -, hdiff_αq, hdiff_pq⟩
  constructor
  · refine ⟨p, hpR, ?_⟩
    rw [nhd_eq_stageNhd, stageNhd]
    refine Or.inr (mem_iUnion₂.2 ⟨n, hkn, ?_⟩)
    rw [stagePiece_nhd_eq, hc]
    exact mem_nhd hCH p _
  · refine ⟨q, hqR, cylinder_anti (hkn.trans (stageRad_ge hCH α n)) hqCyl, ?_⟩
    rw [nhd_eq_stageNhd, stageNhd]
    rintro (rfl | hqU)
    · exact lt_irrefl _ (mem_Iio.1 hqR.2)
    · obtain ⟨n', -, hqn'⟩ := mem_iUnion₂.1 hqU
      have hvR : ValidBelow hCH (restrictBelow α (nhd hCH)) α :=
        validBelow_restrictBelow_iff.2 (validBelow_all hCH α)
      rcases lt_trichotomy n' n with hlt | rfl | hgt
      · have hring := stagePiece_proj_ring hCH hvR n' (mem_image_of_mem _ hqn')
        have hle : stageRad hCH α (n' + 1) ≤ stageRad hCH α n :=
          (stageRad_strictMono hCH α).monotone (Nat.succ_le_of_lt hlt)
        exact hring.2 (cylinder_anti hle hqCyl)
      · rw [stagePiece_nhd_eq, hc] at hqn'
        have hqCylP := proj_cyl_nhd hCH p (stageRad hCH α (n + 1)) hqn'
        have hπpq : luzinMap hCH p ≠ luzinMap hCH q := fun h ↦ hpq (luzinMap_injective hCH h)
        exact not_mem_cylinder_of_ne hπpq hdiff_pq hqCylP
      · have hring := stagePiece_proj_ring hCH hvR n' (mem_image_of_mem _ hqn')
        have hle : stageRad hCH α (n + 1) ≤ stageRad hCH α n' :=
          (stageRad_strictMono hCH α).monotone (Nat.succ_le_of_lt hgt)
        have hπ_αq : luzinMap hCH α ≠ luzinMap hCH q :=
          fun h ↦ (ne_of_lt (mem_Iio.1 hqR.2)) (luzinMap_injective hCH h.symm)
        exact not_mem_cylinder_of_ne hπ_αq hdiff_αq (cylinder_anti hle hring.1)

/-- The refined locally compact, locally countable, hereditarily separable space on `OmegaOne`. -/
@[ext]
private structure Base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type where
  idx : OmegaOne

private def nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : Set (Base hCH) :=
  Base.mk '' nhd hCH x.idx k

private def projBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (x : Base hCH) : Cantor :=
  luzinMap hCH x.idx

private theorem projBase_injective (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Injective (projBase hCH) := fun _ _ h ↦ Base.ext (luzinMap_injective hCH h)

private instance instTopologicalSpaceBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (Base hCH) where
  IsOpen U := ∀ x ∈ U, ∃ k : ℕ, nhdBase hCH x k ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter s t hs ht := fun x ⟨hxs, hxt⟩ ↦ by
    obtain ⟨k₁, hk₁⟩ := hs x hxs
    obtain ⟨k₂, hk₂⟩ := ht x hxt
    refine ⟨max k₁ k₂, fun y hy ↦ ?_⟩
    obtain ⟨β, hβ, rfl⟩ := hy
    exact ⟨hk₁ ⟨β, anti_nhd hCH x.idx (le_max_left _ _) hβ, rfl⟩,
      hk₂ ⟨β, anti_nhd hCH x.idx (le_max_right _ _) hβ, rfl⟩⟩
  isOpen_sUnion S hS := fun x ⟨s, hsS, hxs⟩ ↦ by
    obtain ⟨k, hk⟩ := hS s hsS x hxs
    exact ⟨k, hk.trans (subset_sUnion_of_mem hsS)⟩

private theorem mem_nhdBase_self (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : x ∈ nhdBase hCH x k :=
  ⟨x.idx, mem_nhd hCH x.idx k, rfl⟩

private theorem isOpen_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : IsOpen (nhdBase hCH x k) := by
  rintro ⟨β⟩ ⟨α, hα, heq⟩
  cases heq
  obtain ⟨m, hm⟩ := open_like_nhd hCH x.idx k hα
  exact ⟨m, image_mono hm⟩

private theorem isClosed_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : IsClosed (nhdBase hCH x k) := by
  rw [← isOpen_compl_iff]
  intro y hy
  have hyNot : y.idx ∉ nhd hCH x.idx k := fun hm ↦ hy ⟨y.idx, hm, rfl⟩
  obtain ⟨m, hm⟩ := closed_like_nhd hCH x.idx k hyNot
  refine ⟨m, fun z hz hmem ↦ ?_⟩
  obtain ⟨γ, hγ, rfl⟩ := hz
  obtain ⟨γ', hγ', heq⟩ := hmem
  cases heq
  exact Set.disjoint_left.1 hm hγ hγ'

private theorem isClopen_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : IsClopen (nhdBase hCH x k) :=
  ⟨isClosed_nhdBase hCH x k, isOpen_nhdBase hCH x k⟩

private theorem nhds_hasBasis_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (nhdBase hCH x) := by
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, ?_⟩⟩
  · obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
    obtain ⟨k, hk⟩ := hUo x hxU
    exact ⟨k, trivial, hk.trans hUs⟩
  · rintro ⟨k, -, hks⟩
    exact Filter.mem_of_superset ((isOpen_nhdBase hCH x k).mem_nhds (mem_nhdBase_self hCH x k)) hks

private theorem continuous_projBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Continuous (projBase hCH) := by
  rw [continuous_def]
  intro U hUo x hx
  obtain ⟨k, hk⟩ := exists_cylinder_subset_of_isOpen hUo hx
  refine ⟨k, fun y hy ↦ ?_⟩
  obtain ⟨β, hβ, rfl⟩ := hy
  exact hk (proj_cyl_nhd hCH x.idx k hβ)

private theorem isCompact_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : IsCompact (nhdBase hCH x k) := by
  suffices h : ∀ α : OmegaOne, ∀ k : ℕ, IsCompact (nhdBase hCH ⟨α⟩ k) from h x.idx k
  intro α
  refine wellFounded_lt.induction (C := fun α ↦ ∀ k : ℕ, IsCompact (nhdBase hCH ⟨α⟩ k)) α
    fun α ih k ↦ ?_
  refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
  have hαU : (⟨α⟩ : Base hCH) ∈ ⋃ i, U i := hcov (mem_nhdBase_self hCH ⟨α⟩ k)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hαU
  obtain ⟨m, hm⟩ := hUo i₀ ⟨α⟩ hi₀
  let piece (n : ℕ) : Set (Base hCH) :=
    Base.mk '' stagePiece hCH (restrictBelow α (nhd hCH)) α n
  have hcomp_piece : ∀ n : ℕ, IsCompact (piece n) := fun n ↦ by
    dsimp only [piece]
    rw [stagePiece_nhd_eq]
    rcases hc : stageChoice hCH α n with _ | ⟨p, r, q⟩
    · simp only [image_empty, finite_empty, Finite.isCompact]
    · have hs := (stageChoice_spec hCH α n).1 p r q hc
      exact ih p (mem_Iio.1 hs.2.1.2) r
  have hfin_union : IsCompact (⋃ n ∈ Finset.Ico k (max k m), piece n) :=
    (Finset.finite_toSet _).isCompact_biUnion fun n _ ↦ hcomp_piece n
  have hsub_cov : (⋃ n ∈ Finset.Ico k (max k m), piece n) ⊆ ⋃ i, U i := by
    intro y hy
    obtain ⟨n, hn, β, hβn, rfl⟩ := mem_iUnion₂.1 hy
    refine hcov ⟨β, ?_, rfl⟩
    rw [nhd_eq_stageNhd, stageNhd]
    exact Or.inr (mem_iUnion₂.2 ⟨n, (Finset.mem_Ico.1 hn).1, hβn⟩)
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hfin_union U hUo hsub_cov
  classical
  refine ⟨insert i₀ t, fun y hy ↦ ?_⟩
  obtain ⟨β, hβ, rfl⟩ := hy
  rw [nhd_eq_stageNhd, stageNhd] at hβ
  rcases hβ with rfl | hβ
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ t, hi₀⟩
  · obtain ⟨n, hnk, hβn⟩ := mem_iUnion₂.1 hβ
    by_cases hnm : n < max k m
    · obtain ⟨i, hit, hiβ⟩ := mem_iUnion₂.1
        (ht (mem_iUnion₂.2 ⟨n, Finset.mem_Ico.2 ⟨hnk, hnm⟩, ⟨β, hβn, rfl⟩⟩))
      exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hit, hiβ⟩
    · have hmn : m ≤ n := (le_max_right k m).trans (not_lt.1 hnm)
      have hmem : (⟨β⟩ : Base hCH) ∈ nhdBase hCH ⟨α⟩ m := by
        refine ⟨β, ?_, rfl⟩
        rw [nhd_eq_stageNhd, stageNhd]
        exact Or.inr (mem_iUnion₂.2 ⟨n, hmn, hβn⟩)
      exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ t, hm hmem⟩

private theorem t2Space_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    T2Space (Base hCH) := by
  refine ⟨fun x y hne ↦ ?_⟩
  have hnot : y.idx ∉ nhd hCH x.idx 0 ∨ x.idx ∉ nhd hCH y.idx 0 := by
    by_contra h
    push Not at h
    exact hne (Base.ext (le_antisymm (mem_Iic.1 (sub_Iic_nhd hCH y.idx 0 h.2))
      (mem_Iic.1 (sub_Iic_nhd hCH x.idx 0 h.1))))
  rcases hnot with hy | hx
  · obtain ⟨m, hm⟩ := closed_like_nhd hCH x.idx 0 hy
    refine ⟨nhdBase hCH x 0, nhdBase hCH y m, isOpen_nhdBase hCH x 0, isOpen_nhdBase hCH y m,
      mem_nhdBase_self hCH x 0, mem_nhdBase_self hCH y m, Set.disjoint_left.2 ?_⟩
    rintro _ ⟨α, hα, rfl⟩ ⟨β, hβ, heq⟩
    cases heq
    exact Set.disjoint_left.1 hm hβ hα
  · obtain ⟨m, hm⟩ := closed_like_nhd hCH y.idx 0 hx
    refine ⟨nhdBase hCH x m, nhdBase hCH y 0, isOpen_nhdBase hCH x m, isOpen_nhdBase hCH y 0,
      mem_nhdBase_self hCH x m, mem_nhdBase_self hCH y 0, Set.disjoint_left.2 ?_⟩
    rintro _ ⟨α, hα, rfl⟩ ⟨β, hβ, heq⟩
    cases heq
    exact Set.disjoint_left.1 hm hα hβ

private theorem hereditarilySeparableSpace_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HereditarilySeparableSpace (Base hCH) := by
  refine ⟨fun S ↦ ?_⟩
  let f := projBase hCH
  have hinj := projBase_injective hCH
  obtain ⟨T, hTc, hTS, hST⟩ := exists_countable_dense_subset (f '' S)
  let A : Set (Base hCH) := f ⁻¹' T
  have hAc : A.Countable := hTc.preimage hinj
  have hAS : A ⊆ S := fun x hx ↦ hinj.mem_set_image.1 (hTS hx)
  have himg : f '' A = T := by
    ext c
    constructor
    · rintro ⟨x, hx, rfl⟩; exact hx
    · intro hc
      obtain ⟨x, hxS, rfl⟩ := hTS hc
      exact ⟨x, hc, rfl⟩
  rcases A.eq_empty_or_nonempty with hA | hA
  · have hSemp : S = ∅ := by
      rw [eq_empty_iff_forall_notMem]
      intro x hxS
      have hcl : f x ∈ closure (f '' A) := by rw [himg]; exact hST (mem_image_of_mem f hxS)
      rw [hA, image_empty, closure_empty] at hcl
      exact hcl
    have : IsEmpty S := by rw [hSemp]; infer_instance
    infer_instance
  let A₀ : Set OmegaOne := Base.idx '' A
  have hA₀c : A₀.Countable := hAc.image Base.idx
  have hA₀n : A₀.Nonempty := hA.image Base.idx
  obtain ⟨γ, hγ⟩ := exists_guess hCH hA₀c hA₀n
  obtain ⟨β, hβ⟩ := exists_bound_of_countable hA₀c
  let δ : OmegaOne := max γ β
  let D : Set (Base hCH) := A ∪ (S ∩ (Base.mk '' Iio δ))
  have hDS : D ⊆ S := union_subset hAS inter_subset_left
  have hDc : D.Countable :=
    hAc.union (((OmegaOne.countable_Iio δ).image Base.mk).mono inter_subset_right)
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨⟨x, hxS⟩, hxU⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  by_cases hlt : x.idx < δ
  · exact ⟨⟨x, hxS⟩, hxU, Or.inr ⟨hxS, ⟨x.idx, mem_Iio.2 hlt, rfl⟩⟩⟩
  · have hδx : δ ≤ x.idx := not_lt.1 hlt
    have hγx : γ ≤ x.idx := (le_max_left γ β).trans hδx
    have hβx : β ≤ x.idx := (le_max_right γ β).trans hδx
    have hEq : guess hCH γ ∩ Iio x.idx = A₀ := by
      rw [hγ, inter_eq_left]
      exact hβ.trans (Iio_subset_Iio hβx)
    have hImgEq : luzinMap hCH '' (guess hCH γ ∩ Iio x.idx) = f '' A := by
      rw [hEq]
      ext c
      simp only [mem_image, exists_exists_and_eq_and, projBase, A₀, f]
    have hcl : luzinMap hCH x.idx ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio x.idx)) := by
      rw [hImgEq, himg]
      exact hST (mem_image_of_mem f hxS)
    obtain ⟨k, hk⟩ := hVo x hxU
    obtain ⟨p, hpR, hpN⟩ := (two_sided_hit hCH hγx hcl k).1
    have hpA₀ : p ∈ A₀ := hEq ▸ hpR
    obtain ⟨y, hyA, rfl⟩ := hpA₀
    exact ⟨⟨y, hAS hyA⟩, hk ⟨y.idx, hpN, rfl⟩, Or.inl hyA⟩

private theorem not_lindelofSpace_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬LindelofSpace (Base hCH) := by
  intro _
  obtain ⟨I, hIc, hIcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun x : Base hCH ↦ nhdBase hCH x 0)
    (fun x ↦ isOpen_nhdBase hCH x 0)
    (fun x _ ↦ mem_iUnion.2 ⟨x, mem_nhdBase_self hCH x 0⟩)
  obtain ⟨β, hβ⟩ := exists_bound_of_countable (hIc.image Base.idx)
  obtain ⟨x, hxI, hβx⟩ := mem_iUnion₂.1 (hIcov (mem_univ ⟨β⟩))
  obtain ⟨γ, hγ, heq⟩ := hβx
  have hγβ : γ = β := congrArg Base.idx heq
  subst hγβ
  have hle : γ ≤ x.idx := mem_Iic.1 (sub_Iic_nhd hCH x.idx 0 hγ)
  have hlt : x.idx < γ := mem_Iio.1 (hβ (mem_image_of_mem Base.idx hxI))
  exact not_lt_of_ge hle hlt

/-! ### Section 3: The compactification `Space hCH = OmegaOne ⊕ Cantor` -/

/-- The compactified completely normal first-countable S-space `P ∪ C` (`Type 0`) under `CH`. -/
@[ext]
structure Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type where
  /-- The underlying point in `OmegaOne ⊕ (ℕ → Bool)`. -/
  toSum : OmegaOne ⊕ (ℕ → Bool)

private def inlPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} (x : Base hCH) : Space hCH :=
  ⟨Sum.inl x.idx⟩

private def inrPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} (c : Cantor) : Space hCH :=
  ⟨Sum.inr c⟩

private theorem inlPt_injective {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Injective (inlPt (hCH := hCH)) := fun _ _ h ↦
  Base.ext (Sum.inl_injective (congrArg Space.toSum h))

private theorem inrPt_injective {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Injective (inrPt (hCH := hCH)) := fun _ _ h ↦
  Sum.inr_injective (congrArg Space.toSum h)

private theorem inlPt_ne_inrPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    (x : Base hCH) (c : Cantor) : inlPt x ≠ inrPt c := fun h ↦
  Sum.inl_ne_inr (congrArg Space.toSum h)

/-- Projection `Space hCH → Cantor` mapping `inlPt x ↦ π x.idx` and `inrPt c ↦ c`. -/
private def proj (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Space hCH → Cantor
  | ⟨Sum.inl α⟩ => luzinMap hCH α
  | ⟨Sum.inr c⟩ => c

/-- The basic neighbourhood subtracted from `remNhd c k`: `nhdBase x 0` if `projBase x = c`,
else `∅`. -/
private def subtract (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (c : Cantor) :
    Set (Base hCH) := by
  classical
  exact if h : ∃ x : Base hCH, projBase hCH x = c then nhdBase hCH h.choose 0 else ∅

private theorem subtract_eq_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) : subtract hCH (projBase hCH x) = nhdBase hCH x 0 := by
  classical
  have hex : ∃ y : Base hCH, projBase hCH y = projBase hCH x := ⟨x, rfl⟩
  simp only [subtract, dite_eq_left hex]
  have heq : hex.choose = x := projBase_injective hCH hex.choose_spec
  rw [heq]

private theorem subtract_eq_empty (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {c : Cantor} (hc : c ∉ range (projBase hCH)) : subtract hCH c = ∅ := by
  classical
  have hne : ¬∃ x : Base hCH, projBase hCH x = c := hc
  simp only [subtract, hne, ↓reduceDIte]

private theorem isClopen_subtract (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (c : Cantor) :
    IsClopen (subtract hCH c) := by
  classical
  unfold subtract
  split_ifs
  · exact isClopen_nhdBase hCH _ 0
  · exact isClopen_empty

private theorem isCompact_subtract (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (c : Cantor) :
    IsCompact (subtract hCH c) := by
  classical
  unfold subtract
  split_ifs
  · exact isCompact_nhdBase hCH _ 0
  · exact isCompact_empty

private theorem mem_subtract_of_projBase_eq (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {c : Cantor} {w : Base hCH} (hw : projBase hCH w = c) : w ∈ subtract hCH c := by
  rw [← hw, subtract_eq_nhdBase]
  exact mem_nhdBase_self hCH w 0

private def baseNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (x : Base hCH) (k : ℕ) :
    Set (Space hCH) :=
  inlPt '' nhdBase hCH x k

private def remNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (c : Cantor) (k : ℕ) :
    Set (Space hCH) :=
  (inrPt '' PiNat.cylinder c k) ∪
    (inlPt '' (projBase hCH ⁻¹' PiNat.cylinder c k \ subtract hCH c))

private theorem mem_baseNhd_self (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : inlPt x ∈ baseNhd hCH x k :=
  ⟨x, mem_nhdBase_self hCH x k, rfl⟩

private theorem mem_remNhd_self (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : Cantor) (k : ℕ) : inrPt c ∈ remNhd hCH c k :=
  Or.inl ⟨c, PiNat.self_mem_cylinder c k, rfl⟩

private theorem remNhd_anti (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {c : Cantor} {k₁ k₂ : ℕ} (hle : k₁ ≤ k₂) :
    remNhd hCH c k₂ ⊆ remNhd hCH c k₁ :=
  union_subset_union (image_mono (cylinder_anti hle))
    (image_mono (sdiff_subset_sdiff_left (preimage_mono (cylinder_anti hle))))

/-- The completely normal first-countable compact Hausdorff S-space topology on `Space hCH`. -/
@[instance_reducible]
def spaceTopology (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (Space hCH) where
  IsOpen U :=
    (∀ x : Base hCH, inlPt x ∈ U → ∃ k : ℕ, baseNhd hCH x k ⊆ U) ∧
    (∀ c : Cantor, inrPt c ∈ U → ∃ k : ℕ, remNhd hCH c k ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨0, subset_univ _⟩, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun x hx ↦ ?_, fun c hc ↦ ?_⟩
    · obtain ⟨k₁, hk₁⟩ := hs.1 x hx.1
      obtain ⟨k₂, hk₂⟩ := ht.1 x hx.2
      refine ⟨max k₁ k₂, fun z hz ↦ ?_⟩
      obtain ⟨y, ⟨β, hβ, rfl⟩, rfl⟩ := hz
      exact ⟨hk₁ ⟨⟨β⟩, ⟨β, anti_nhd hCH x.idx (le_max_left _ _) hβ, rfl⟩, rfl⟩,
        hk₂ ⟨⟨β⟩, ⟨β, anti_nhd hCH x.idx (le_max_right _ _) hβ, rfl⟩, rfl⟩⟩
    · obtain ⟨k₁, hk₁⟩ := hs.2 c hc.1
      obtain ⟨k₂, hk₂⟩ := ht.2 c hc.2
      exact ⟨max k₁ k₂, subset_inter ((remNhd_anti hCH (le_max_left _ _)).trans hk₁)
        ((remNhd_anti hCH (le_max_right _ _)).trans hk₂)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun x ⟨U, hUS, hxU⟩ ↦ ?_, fun c ⟨U, hUS, hcU⟩ ↦ ?_⟩
    · obtain ⟨k, hk⟩ := (hS U hUS).1 x hxU
      exact ⟨k, hk.trans (subset_sUnion_of_mem hUS)⟩
    · obtain ⟨k, hk⟩ := (hS U hUS).2 c hcU
      exact ⟨k, hk.trans (subset_sUnion_of_mem hUS)⟩

/-- The `TopologicalSpace` instance on `Space hCH`. -/
instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (Space hCH) :=
  spaceTopology hCH

private theorem isClopen_baseNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : IsClopen (baseNhd hCH x k) := by
  constructor
  · rw [← isOpen_compl_iff]
    refine ⟨fun y hy ↦ ?_, fun c _ ↦ ?_⟩
    · have hyNot : y ∉ nhdBase hCH x k := fun hm ↦ hy ⟨y, hm, rfl⟩
      obtain ⟨m, -, hm⟩ := (nhds_hasBasis_nhdBase hCH y).mem_iff.1
        ((isClosed_nhdBase hCH x k).isOpen_compl.mem_nhds hyNot)
      refine ⟨m, fun z hz hmem ↦ ?_⟩
      obtain ⟨w, hwm, rfl⟩ := hz
      obtain ⟨w', hw'k, heq⟩ := hmem
      exact hm hwm (inlPt_injective heq ▸ hw'k)
    · let A : Set (Base hCH) := nhdBase hCH x k \ subtract hCH c
      have hAcomp : IsCompact A :=
        (isCompact_nhdBase hCH x k).diff (isClopen_subtract hCH c).isOpen
      have hAcl : IsClosed (projBase hCH '' A) :=
        (hAcomp.image (continuous_projBase hCH)).isClosed
      have hcNot : c ∉ projBase hCH '' A := by
        rintro ⟨w, hwA, hwc⟩
        exact hwA.2 (mem_subtract_of_projBase_eq hCH hwc)
      obtain ⟨m, hm⟩ := exists_cylinder_subset_of_isOpen hAcl.isOpen_compl hcNot
      refine ⟨m, fun z hz hmem ↦ ?_⟩
      obtain ⟨w, hwk, rfl⟩ := hmem
      rcases hz with ⟨e, -, hne⟩ | ⟨w', ⟨hw'cyl, hw'not⟩, heq⟩
      · exact inlPt_ne_inrPt w e hne.symm
      · have hwEq : w' = w := inlPt_injective heq
        subst hwEq
        exact hm hw'cyl ⟨w', ⟨hwk, hw'not⟩, rfl⟩
  · refine ⟨fun y hy ↦ ?_, fun c hc ↦ ?_⟩
    · obtain ⟨w, hwk, heq⟩ := hy
      have hwy : w = y := inlPt_injective heq
      subst hwy
      obtain ⟨m, -, hm⟩ := (nhds_hasBasis_nhdBase hCH w).mem_iff.1
        ((isOpen_nhdBase hCH x k).mem_nhds hwk)
      exact ⟨m, image_mono hm⟩
    · obtain ⟨w, -, heq⟩ := hc
      exact False.elim (inlPt_ne_inrPt w c heq)

private theorem isClopen_inl_subtract (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : Cantor) : IsClopen (inlPt '' subtract hCH c) := by
  classical
  unfold subtract
  split_ifs
  · exact isClopen_baseNhd hCH _ 0
  · simp only [image_empty, isClopen_empty]

private theorem isClopen_remNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : Cantor) (k : ℕ) : IsClopen (remNhd hCH c k) := by
  have hCylClopen : IsClopen (PiNat.cylinder c k) := isClopen_cylinder c k
  have hBaseClopen : IsClopen (projBase hCH ⁻¹' PiNat.cylinder c k \ subtract hCH c) :=
    (hCylClopen.preimage (continuous_projBase hCH)).diff (isClopen_subtract hCH c)
  constructor
  · rw [← isOpen_compl_iff]
    refine ⟨fun y hy ↦ ?_, fun d hd ↦ ?_⟩
    · have hyNot : y ∉ projBase hCH ⁻¹' PiNat.cylinder c k \ subtract hCH c :=
        fun hm ↦ hy (Or.inr ⟨y, hm, rfl⟩)
      obtain ⟨m, -, hm⟩ := (nhds_hasBasis_nhdBase hCH y).mem_iff.1
        (hBaseClopen.isClosed.isOpen_compl.mem_nhds hyNot)
      refine ⟨m, fun z hz hmem ↦ ?_⟩
      obtain ⟨w, hwm, rfl⟩ := hz
      rcases hmem with ⟨e, -, heq⟩ | ⟨w', hw', heq⟩
      · exact inlPt_ne_inrPt w e heq.symm
      · exact hm hwm (inlPt_injective heq ▸ hw')
    · have hdNot : d ∉ PiNat.cylinder c k := fun hm ↦ hd (Or.inl ⟨d, hm, rfl⟩)
      obtain ⟨m, hm⟩ := exists_cylinder_subset_of_isOpen hCylClopen.isClosed.isOpen_compl hdNot
      refine ⟨m, fun z hz hmem ↦ ?_⟩
      rcases hz with ⟨d', hd', rfl⟩ | ⟨w, ⟨hwm, -⟩, rfl⟩
      · rcases hmem with ⟨c', hc', heq⟩ | ⟨w, -, heq⟩
        · exact hm hd' (inrPt_injective heq ▸ hc')
        · exact inlPt_ne_inrPt w d' heq
      · rcases hmem with ⟨c', -, heq⟩ | ⟨w', ⟨hw'c, -⟩, heq⟩
        · exact inlPt_ne_inrPt w c' heq.symm
        · exact hm hwm (inlPt_injective heq ▸ hw'c)
  · refine ⟨fun y hy ↦ ?_, fun d hd ↦ ?_⟩
    · rcases hy with ⟨e, -, heq⟩ | ⟨w, hw, heq⟩
      · exact False.elim (inlPt_ne_inrPt y e heq.symm)
      · have hwy : w = y := inlPt_injective heq
        subst hwy
        obtain ⟨m, -, hm⟩ := (nhds_hasBasis_nhdBase hCH w).mem_iff.1
          (hBaseClopen.isOpen.mem_nhds hw)
        exact ⟨m, (image_mono hm).trans subset_union_right⟩
    · rcases hd with ⟨e, he, heq⟩ | ⟨w, -, heq⟩
      · have hed : e = d := inrPt_injective heq
        subst hed
        let A : Set (Base hCH) := subtract hCH c \ subtract hCH e
        have hAcomp : IsCompact A :=
          (isCompact_subtract hCH c).diff (isClopen_subtract hCH e).isOpen
        have hAcl : IsClosed (projBase hCH '' A) :=
          (hAcomp.image (continuous_projBase hCH)).isClosed
        have heNot : e ∉ projBase hCH '' A := by
          rintro ⟨w, hwA, hwe⟩
          exact hwA.2 (mem_subtract_of_projBase_eq hCH hwe)
        obtain ⟨m, hm⟩ := exists_cylinder_subset_of_isOpen
          (hCylClopen.isOpen.inter hAcl.isOpen_compl) ⟨he, heNot⟩
        refine ⟨m, ?_⟩
        rintro z (⟨d', hd', rfl⟩ | ⟨w, ⟨hwm, hwnot⟩, rfl⟩)
        · exact Or.inl ⟨d', (hm hd').1, rfl⟩
        · refine Or.inr ⟨w, ⟨(hm hwm).1, fun hwc ↦ ?_⟩, rfl⟩
          exact (hm hwm).2 ⟨w, ⟨hwc, hwnot⟩, rfl⟩
      · exact False.elim (inlPt_ne_inrPt w d heq)

private theorem continuous_proj (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Continuous (proj hCH) := by
  rw [continuous_def]
  intro U hUo
  refine ⟨fun x hx ↦ ?_, fun c hc ↦ ?_⟩
  · obtain ⟨k, hk⟩ := exists_cylinder_subset_of_isOpen hUo hx
    refine ⟨k, fun z hz ↦ ?_⟩
    obtain ⟨y, ⟨β, hβ, rfl⟩, rfl⟩ := hz
    exact hk (proj_cyl_nhd hCH x.idx k hβ)
  · obtain ⟨k, hk⟩ := exists_cylinder_subset_of_isOpen hUo hc
    refine ⟨k, ?_⟩
    rintro z (⟨d, hd, rfl⟩ | ⟨w, ⟨hw, -⟩, rfl⟩)
    · exact hk hd
    · exact hk hw

private theorem nhds_hasBasis_baseNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) : (𝓝 (inlPt x : Space hCH)).HasBasis (fun _ : ℕ ↦ True) (baseNhd hCH x) := by
  rw [Filter.hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
    obtain ⟨k, hk⟩ := hVo.1 x hxV
    exact ⟨k, trivial, hk.trans hVU⟩
  · rintro ⟨k, -, hk⟩
    exact mem_nhds_iff.2 ⟨baseNhd hCH x k, hk, (isClopen_baseNhd hCH x k).isOpen,
      mem_baseNhd_self hCH x k⟩

private theorem nhds_hasBasis_remNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : Cantor) : (𝓝 (inrPt c : Space hCH)).HasBasis (fun _ : ℕ ↦ True) (remNhd hCH c) := by
  rw [Filter.hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨V, hVU, hVo, hcV⟩ := mem_nhds_iff.1 hU
    obtain ⟨k, hk⟩ := hVo.2 c hcV
    exact ⟨k, trivial, hk.trans hVU⟩
  · rintro ⟨k, -, hk⟩
    exact mem_nhds_iff.2 ⟨remNhd hCH c k, hk, (isClopen_remNhd hCH c k).isOpen,
      mem_remNhd_self hCH c k⟩

/-- `Space hCH` is first countable. -/
theorem firstCountableTopology {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    FirstCountableTopology (Space hCH) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with ⟨α | c⟩
  · exact (nhds_hasBasis_baseNhd hCH ⟨α⟩).isCountablyGenerated
  · exact (nhds_hasBasis_remNhd hCH c).isCountablyGenerated

/-- `Space hCH` is Hausdorff. -/
instance instT2Space {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    T2Space (Space hCH) := by
  let : T2Space (Base hCH) := t2Space_base hCH
  refine ⟨fun z₁ z₂ hne ↦ ?_⟩
  rcases z₁ with ⟨α₁ | c₁⟩ <;> rcases z₂ with ⟨α₂ | c₂⟩
  · have hx : (⟨α₁⟩ : Base hCH) ≠ ⟨α₂⟩ := fun h ↦ hne (congrArg inlPt h)
    obtain ⟨U, V, hUo, hVo, hx₁U, hx₂V, hUV⟩ := t2_separation hx
    obtain ⟨k₁, -, hk₁⟩ := (nhds_hasBasis_nhdBase hCH ⟨α₁⟩).mem_iff.1 (hUo.mem_nhds hx₁U)
    obtain ⟨k₂, -, hk₂⟩ := (nhds_hasBasis_nhdBase hCH ⟨α₂⟩).mem_iff.1 (hVo.mem_nhds hx₂V)
    refine ⟨baseNhd hCH ⟨α₁⟩ k₁, baseNhd hCH ⟨α₂⟩ k₂, (isClopen_baseNhd hCH ⟨α₁⟩ k₁).isOpen,
      (isClopen_baseNhd hCH ⟨α₂⟩ k₂).isOpen, mem_baseNhd_self hCH ⟨α₁⟩ k₁,
      mem_baseNhd_self hCH ⟨α₂⟩ k₂, Set.disjoint_left.2 ?_⟩
    rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, heq⟩
    exact Set.disjoint_left.1 hUV (hk₁ hw₁) (hk₂ (inlPt_injective heq ▸ hw₂))
  · refine ⟨baseNhd hCH ⟨α₁⟩ 0, (baseNhd hCH ⟨α₁⟩ 0)ᶜ, (isClopen_baseNhd hCH ⟨α₁⟩ 0).isOpen,
      (isClopen_baseNhd hCH ⟨α₁⟩ 0).isClosed.isOpen_compl, mem_baseNhd_self hCH ⟨α₁⟩ 0, ?_,
      disjoint_compl_right⟩
    rintro ⟨w, -, heq⟩
    exact inlPt_ne_inrPt w c₂ heq
  · refine ⟨(baseNhd hCH ⟨α₂⟩ 0)ᶜ, baseNhd hCH ⟨α₂⟩ 0,
      (isClopen_baseNhd hCH ⟨α₂⟩ 0).isClosed.isOpen_compl, (isClopen_baseNhd hCH ⟨α₂⟩ 0).isOpen,
      ?_, mem_baseNhd_self hCH ⟨α₂⟩ 0, disjoint_compl_left⟩
    rintro ⟨w, -, heq⟩
    exact inlPt_ne_inrPt w c₁ heq
  · have hc : c₁ ≠ c₂ := fun h ↦ hne (congrArg inrPt h)
    let k := PiNat.firstDiff c₁ c₂ + 1
    have hdisj : Disjoint (PiNat.cylinder c₁ k) (PiNat.cylinder c₂ k) :=
      disjoint_cylinder_of_ne hc (Nat.lt_succ_self _)
    refine ⟨remNhd hCH c₁ k, remNhd hCH c₂ k, (isClopen_remNhd hCH c₁ k).isOpen,
      (isClopen_remNhd hCH c₂ k).isOpen, mem_remNhd_self hCH c₁ k, mem_remNhd_self hCH c₂ k,
      Set.disjoint_left.2 ?_⟩
    rintro z (⟨d₁, hd₁, rfl⟩ | ⟨w₁, ⟨hw₁, -⟩, rfl⟩) (⟨d₂, hd₂, heq⟩ | ⟨w₂, ⟨hw₂, -⟩, heq⟩)
    · exact Set.disjoint_left.1 hdisj hd₁ (inrPt_injective heq ▸ hd₂)
    · exact inlPt_ne_inrPt w₂ d₁ heq
    · exact inlPt_ne_inrPt w₁ d₂ heq.symm
    · exact Set.disjoint_left.1 hdisj hw₁ (inlPt_injective heq ▸ hw₂)

/-- `Space hCH` is Hausdorff. -/
theorem t2Space {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} : T2Space (Space hCH) :=
  instT2Space

/-- `Space hCH` is zero-dimensional. -/
theorem zeroDimensionalSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ZeroDimensionalSpace (Space hCH) := by
  let B : Set (Set (Space hCH)) :=
    (range fun p : Base hCH × ℕ ↦ baseNhd hCH p.1 p.2) ∪
      (range fun p : Cantor × ℕ ↦ remNhd hCH p.1 p.2)
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := B) ?_
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_)
  · rintro U (⟨⟨x, k⟩, rfl⟩ | ⟨⟨c, k⟩, rfl⟩)
    · exact isClopen_baseNhd hCH x k
    · exact isClopen_remNhd hCH c k
  · rintro U (⟨⟨x, k⟩, rfl⟩ | ⟨⟨c, k⟩, rfl⟩)
    · exact (isClopen_baseNhd hCH x k).isOpen
    · exact (isClopen_remNhd hCH c k).isOpen
  · intro z U hzU hUo
    rcases z with ⟨α | c⟩
    · obtain ⟨k, hk⟩ := hUo.1 ⟨α⟩ hzU
      exact ⟨baseNhd hCH ⟨α⟩ k, Or.inl ⟨(⟨α⟩, k), rfl⟩, mem_baseNhd_self hCH ⟨α⟩ k, hk⟩
    · obtain ⟨k, hk⟩ := hUo.2 c hzU
      exact ⟨remNhd hCH c k, Or.inr ⟨(c, k), rfl⟩, mem_remNhd_self hCH c k, hk⟩

private theorem isOpenEmbedding_inlPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    IsOpenEmbedding (inlPt (hCH := hCH)) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ inlPt_injective ?_
  · rw [continuous_def]
    intro U hUo
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨k, hk⟩ := hUo.1 x hx
    exact ⟨nhdBase hCH x k, fun y hy ↦ hk ⟨y, hy, rfl⟩,
      isOpen_nhdBase hCH x k, mem_nhdBase_self hCH x k⟩
  · intro U hUo
    refine ⟨fun x hx ↦ ?_, fun c hc ↦ ?_⟩
    · obtain ⟨w, hwU, heq⟩ := hx
      have hwx : w = x := inlPt_injective heq
      subst hwx
      obtain ⟨k, -, hk⟩ := (nhds_hasBasis_nhdBase hCH w).mem_iff.1 (hUo.mem_nhds hwU)
      exact ⟨k, image_mono hk⟩
    · obtain ⟨w, -, heq⟩ := hc
      exact False.elim (inlPt_ne_inrPt w c heq)

private theorem isEmbedding_inrPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    IsEmbedding (inrPt (hCH := hCH)) := by
  refine ⟨⟨?_⟩, inrPt_injective⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro hUo
    refine ⟨proj hCH ⁻¹' U, hUo.preimage (continuous_proj hCH), ?_⟩
    ext c; rfl
  · rintro ⟨V, hVo, rfl⟩
    rw [isOpen_iff_forall_mem_open]
    intro c hc
    obtain ⟨k, hk⟩ := hVo.2 c hc
    exact ⟨PiNat.cylinder c k, fun d hd ↦ hk (Or.inl ⟨d, hd, rfl⟩),
      PiNat.isOpen_cylinder (fun _ ↦ Bool) c k, PiNat.self_mem_cylinder c k⟩

/-- `Space hCH` is compact. -/
instance instCompactSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    CompactSpace (Space hCH) := by
  classical
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  have hpick : ∀ c : Cantor, ∃ (i : ι) (k : ℕ), remNhd hCH c k ⊆ U i := fun c ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (inrPt c)))
    obtain ⟨k, hk⟩ := (hUo i).2 c hi
    exact ⟨i, k, hk⟩
  choose ic kc hkc using hpick
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover
    (fun c : Cantor ↦ PiNat.cylinder c (kc c))
    (fun c ↦ PiNat.isOpen_cylinder (fun _ ↦ Bool) c (kc c))
    (fun c _ ↦ mem_iUnion.2 ⟨c, PiNat.self_mem_cylinder c (kc c)⟩)
  let K : Set (Space hCH) := ⋃ c ∈ F, inlPt '' subtract hCH c
  have hKcomp : IsCompact K := (Finset.finite_toSet F).isCompact_biUnion fun c _ ↦
    (isCompact_subtract hCH c).image isOpenEmbedding_inlPt.continuous
  obtain ⟨G, hG⟩ := hKcomp.elim_finite_subcover U hUo (fun z _ ↦ hcov (mem_univ z))
  refine ⟨F.image ic ∪ G, fun z _ ↦ ?_⟩
  rcases z with ⟨α | d⟩
  · let x : Base hCH := ⟨α⟩
    obtain ⟨c, hcF, hxc⟩ := mem_iUnion₂.1 (hF (mem_univ (projBase hCH x)))
    by_cases hmem : x ∈ subtract hCH c
    · have hzK : inlPt x ∈ K := mem_iUnion₂.2 ⟨c, hcF, ⟨x, hmem, rfl⟩⟩
      obtain ⟨i, hiG, hzi⟩ := mem_iUnion₂.1 (hG hzK)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hiG, hzi⟩
    · refine mem_iUnion₂.2 ⟨ic c, Finset.mem_union_left _ (Finset.mem_image_of_mem ic hcF), ?_⟩
      exact hkc c (Or.inr ⟨x, ⟨hxc, hmem⟩, rfl⟩)
  · obtain ⟨c, hcF, hdc⟩ := mem_iUnion₂.1 (hF (mem_univ d))
    refine mem_iUnion₂.2 ⟨ic c, Finset.mem_union_left _ (Finset.mem_image_of_mem ic hcF), ?_⟩
    exact hkc c (Or.inl ⟨d, hdc, rfl⟩)

/-- `Space hCH` is compact. -/
theorem compactSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    CompactSpace (Space hCH) :=
  instCompactSpace

/-- `Space hCH` is hereditarily separable. -/
theorem hereditarilySeparableSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    HereditarilySeparableSpace (Space hCH) := by
  refine ⟨fun S ↦ ?_⟩
  have hX : HereditarilySeparableSpace (Base hCH) := hereditarilySeparableSpace_base hCH
  have h1 : SeparableSpace (inlPt ⁻¹' S : Set (Base hCH)) := hX.out _
  have h2 : SeparableSpace (inrPt ⁻¹' S : Set Cantor) := inferInstance
  obtain ⟨D₁, hD₁c, hD₁d⟩ := exists_countable_dense (inlPt ⁻¹' S : Set (Base hCH))
  obtain ⟨D₂, hD₂c, hD₂d⟩ := exists_countable_dense (inrPt ⁻¹' S : Set Cantor)
  let D : Set (Space hCH) :=
    ((fun p : (inlPt ⁻¹' S : Set (Base hCH)) ↦ inlPt p.val) '' D₁) ∪
      ((fun q : (inrPt ⁻¹' S : Set Cantor) ↦ inrPt q.val) '' D₂)
  have hDS : D ⊆ S := by
    rintro _ (⟨p, -, rfl⟩ | ⟨q, -, rfl⟩)
    · exact p.property
    · exact q.property
  have hDc : D.Countable := (hD₁c.image _).union (hD₂c.image _)
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨⟨z, hzS⟩, hzU⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  rcases z with ⟨α | c⟩
  · have hV1 : IsOpen (Subtype.val ⁻¹' (inlPt ⁻¹' V) : Set (inlPt ⁻¹' S : Set (Base hCH))) :=
      (hVo.preimage isOpenEmbedding_inlPt.continuous).preimage continuous_subtypeVal
    obtain ⟨p, hpV, hpD⟩ := dense_iff_inter_open.1 hD₁d _ hV1 ⟨⟨⟨α⟩, hzS⟩, hzU⟩
    exact ⟨⟨inlPt p.val, p.property⟩, hpV, Or.inl ⟨p, hpD, rfl⟩⟩
  · have hV2 : IsOpen (Subtype.val ⁻¹' (inrPt ⁻¹' V) : Set (inrPt ⁻¹' S : Set Cantor)) :=
      (hVo.preimage isEmbedding_inrPt.continuous).preimage continuous_subtypeVal
    obtain ⟨q, hqV, hqD⟩ := dense_iff_inter_open.1 hD₂d _ hV2 ⟨⟨c, hzS⟩, hzU⟩
    exact ⟨⟨inrPt q.val, q.property⟩, hqV, Or.inr ⟨q, hqD, rfl⟩⟩

/-! ### Section 4: Complete normality (`T₅`) -/

/-- Two sets are separated by disjoint open neighbourhoods. -/
private def OpenSeparated {X : Type*} [TopologicalSpace X] (A B : Set X) : Prop :=
  ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V

private theorem openSeparated_symm {X : Type*} [TopologicalSpace X] {A B : Set X}
    (h : OpenSeparated A B) : OpenSeparated B A := by
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := h
  exact ⟨V, U, hVo, hUo, hBV, hAU, hUV.symm⟩

private theorem openSeparated_union {X : Type*} [TopologicalSpace X] {A₀ A₁ B₀ B₁ : Set X}
    (h00 : OpenSeparated A₀ B₀) (h11 : OpenSeparated A₁ B₁)
    (h10 : OpenSeparated A₁ B₀) (h01 : OpenSeparated A₀ B₁) :
    OpenSeparated (A₀ ∪ A₁) (B₀ ∪ B₁) := by
  obtain ⟨U00, V00, hU00, hV00, hA00, hB00, hD00⟩ := h00
  obtain ⟨U11, V11, hU11, hV11, hA11, hB11, hD11⟩ := h11
  obtain ⟨U10, V10, hU10, hV10, hA10, hB10, hD10⟩ := h10
  obtain ⟨U01, V01, hU01, hV01, hA01, hB01, hD01⟩ := h01
  refine ⟨(U00 ∩ U01) ∪ (U10 ∩ U11), (V00 ∩ V10) ∪ (V01 ∩ V11),
    (hU00.inter hU01).union (hU10.inter hU11),
    (hV00.inter hV10).union (hV01.inter hV11),
    union_subset ((subset_inter hA00 hA01).trans subset_union_left)
      ((subset_inter hA10 hA11).trans subset_union_right),
    union_subset ((subset_inter hB00 hB10).trans subset_union_left)
      ((subset_inter hB01 hB11).trans subset_union_right), ?_⟩
  rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
  exact ⟨⟨hD00.mono inter_subset_left inter_subset_left,
      hD01.mono inter_subset_right inter_subset_left⟩,
    ⟨hD10.mono inter_subset_left inter_subset_right,
      hD11.mono inter_subset_right inter_subset_right⟩⟩

/-- Countable clopen cover separation (`F_σ` separation lemma). -/
private theorem openSeparated_of_countable_clopen_covers {X : Type*} [TopologicalSpace X]
    {A B : Set X} {𝒰 𝒱 : Set (Set X)}
    (h𝒰c : 𝒰.Countable) (h𝒰cl : ∀ U ∈ 𝒰, IsClopen U ∧ Disjoint U B) (hA : A ⊆ ⋃₀ 𝒰)
    (h𝒱c : 𝒱.Countable) (h𝒱cl : ∀ V ∈ 𝒱, IsClopen V ∧ Disjoint V A) (hB : B ⊆ ⋃₀ 𝒱) :
    OpenSeparated A B := by
  rcases 𝒰.eq_empty_or_nonempty with rfl | h𝒰n
  · rw [sUnion_empty, subset_empty_iff] at hA
    subst hA
    exact ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint _⟩
  rcases 𝒱.eq_empty_or_nonempty with rfl | h𝒱n
  · rw [sUnion_empty, subset_empty_iff] at hB
    subst hB
    exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, disjoint_empty _⟩
  obtain ⟨U, hU⟩ := h𝒰c.exists_eq_range h𝒰n
  obtain ⟨V, hV⟩ := h𝒱c.exists_eq_range h𝒱n
  have hUcl : ∀ n, IsClopen (U n) ∧ Disjoint (U n) B := fun n ↦ h𝒰cl (U n) (hU ▸ mem_range_self n)
  have hVcl : ∀ n, IsClopen (V n) ∧ Disjoint (V n) A := fun n ↦ h𝒱cl (V n) (hV ▸ mem_range_self n)
  let U' : ℕ → Set X := fun n ↦ U n \ ⋃ k ∈ Finset.range (n + 1), V k
  let V' : ℕ → Set X := fun n ↦ V n \ ⋃ k ∈ Finset.range (n + 1), U k
  refine ⟨⋃ n, U' n, ⋃ n, V' n,
    isOpen_iUnion fun n ↦ (hUcl n).1.isOpen.sdiff
      ((Finset.finite_toSet _).isClosed_biUnion fun k _ ↦ (hVcl k).1.isClosed),
    isOpen_iUnion fun n ↦ (hVcl n).1.isOpen.sdiff
      ((Finset.finite_toSet _).isClosed_biUnion fun k _ ↦ (hUcl k).1.isClosed), ?_, ?_, ?_⟩
  · intro x hxA
    obtain ⟨S, hS𝒰, hxS⟩ := hA hxA
    rw [hU] at hS𝒰
    obtain ⟨n, rfl⟩ := hS𝒰
    refine mem_iUnion.2 ⟨n, hxS, fun hxV ↦ ?_⟩
    obtain ⟨k, -, hxk⟩ := mem_iUnion₂.1 hxV
    exact Set.disjoint_left.1 (hVcl k).2 hxk hxA
  · intro x hxB
    obtain ⟨S, hS𝒱, hxS⟩ := hB hxB
    rw [hV] at hS𝒱
    obtain ⟨n, rfl⟩ := hS𝒱
    refine mem_iUnion.2 ⟨n, hxS, fun hxU ↦ ?_⟩
    obtain ⟨k, -, hxk⟩ := mem_iUnion₂.1 hxU
    exact Set.disjoint_left.1 (hUcl k).2 hxk hxB
  · rw [Set.disjoint_left]
    intro x hxU hxV
    obtain ⟨n, hxn, hxnNot⟩ := mem_iUnion.1 hxU
    obtain ⟨m, hxm, hxmNot⟩ := mem_iUnion.1 hxV
    rcases le_total n m with hnm | hmn
    · exact hxmNot (mem_iUnion₂.2 ⟨n, Finset.mem_range.2 (Nat.lt_succ_of_le hnm), hxn⟩)
    · exact hxnNot (mem_iUnion₂.2 ⟨m, Finset.mem_range.2 (Nat.lt_succ_of_le hmn), hxm⟩)

/-- Finite-prefix cylinder in `Cantor` indexed by `(k : ℕ) × (Fin k → Bool)`. -/
private def finCyl (p : (k : ℕ) × (Fin k → Bool)) : Set Cantor :=
  { d : Cantor | ∀ i : Fin p.1, d i.val = p.2 i }

private theorem finCyl_eq_cylinder (c : Cantor) (k : ℕ) :
    finCyl ⟨k, fun i : Fin k ↦ c i.val⟩ = PiNat.cylinder c k := by
  ext d
  simp only [finCyl, mem_ofPred_eq, PiNat.mem_cylinder_iff]
  exact ⟨fun h i hi ↦ h ⟨i, hi⟩, fun h i ↦ h i.val i.isLt⟩

private theorem isClopen_finCyl (p : (k : ℕ) × (Fin k → Bool)) : IsClopen (finCyl p) := by
  rcases p with ⟨k, f⟩
  let c : Cantor := fun n ↦ if h : n < k then f ⟨n, h⟩ else false
  have heq : finCyl ⟨k, f⟩ = PiNat.cylinder c k := by
    ext d
    simp only [finCyl, mem_ofPred_eq, PiNat.mem_cylinder_iff]
    constructor
    · intro h i hi; simpa [c, hi] using h ⟨i, hi⟩
    · intro h i; simpa [c, i.isLt] using h i.val i.isLt
  rw [heq]
  exact isClopen_cylinder c k

/-- Every open subset `O` of `Cantor` is a countable union of clopen subsets of `O`. -/
private theorem exists_countable_clopen_cover_cantor {O : Set Cantor} (hO : IsOpen O) :
    ∃ 𝒞 : Set (Set Cantor), 𝒞.Countable ∧ (∀ S ∈ 𝒞, IsClopen S ∧ S ⊆ O) ∧ O ⊆ ⋃₀ 𝒞 := by
  let 𝒞 : Set (Set Cantor) := { S | ∃ p : (k : ℕ) × (Fin k → Bool), S = finCyl p ∧ S ⊆ O }
  refine ⟨𝒞, ?_, ?_, ?_⟩
  · refine (countable_range finCyl).mono ?_
    rintro S ⟨p, hSp, -⟩
    exact ⟨p, hSp.symm⟩
  · rintro S ⟨p, rfl, hSO⟩
    exact ⟨isClopen_finCyl p, hSO⟩
  · intro c hcO
    obtain ⟨k, hk⟩ := exists_cylinder_subset_of_isOpen hO hcO
    let p : (k : ℕ) × (Fin k → Bool) := ⟨k, fun i ↦ c i.val⟩
    refine ⟨finCyl p, ⟨p, rfl, (finCyl_eq_cylinder c k).symm ▸ hk⟩, ?_⟩
    rw [finCyl_eq_cylinder]
    exact PiNat.self_mem_cylinder c k

/-- Pair `(A₀, B₀)`: separated subsets of `range inrPt` are separated by disjoint open sets. -/
private theorem openSeparated_inr_inr (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A₀ B₀ : Set (Space hCH)} (hA₀ : A₀ ⊆ range inrPt) (hB₀ : B₀ ⊆ range inrPt)
    (hAB : Disjoint (closure A₀) B₀) (hBA : Disjoint A₀ (closure B₀)) :
    OpenSeparated A₀ B₀ := by
  let : MetricSpace Cantor := PiNat.metricSpace
  let S : Set Cantor := inrPt ⁻¹' A₀
  let T : Set Cantor := inrPt ⁻¹' B₀
  have hST : Disjoint (closure S) T := by
    rw [Set.disjoint_left]
    intro c hcS hcT
    have hcl : inrPt (hCH := hCH) c ∈ closure A₀ := by
      have h1 : inrPt (hCH := hCH) c ∈ inrPt (hCH := hCH) '' closure S := ⟨c, hcS, rfl⟩
      have h2 := image_closure_subset_closure_image (isEmbedding_inrPt (hCH := hCH)).continuous h1
      exact closure_mono (image_preimage_subset (inrPt (hCH := hCH)) A₀) h2
    exact Set.disjoint_left.1 hAB hcl hcT
  have hTS : Disjoint S (closure T) := by
    rw [Set.disjoint_left]
    intro c hcS hcT
    have hcl : inrPt (hCH := hCH) c ∈ closure B₀ := by
      have h1 : inrPt (hCH := hCH) c ∈ inrPt (hCH := hCH) '' closure T := ⟨c, hcT, rfl⟩
      have h2 := image_closure_subset_closure_image (isEmbedding_inrPt (hCH := hCH)).continuous h1
      exact closure_mono (image_preimage_subset (inrPt (hCH := hCH)) B₀) h2
    exact Set.disjoint_left.1 hBA hcS hcl
  obtain ⟨U₀, hU₀, V₀, hV₀, hD₀⟩ :=
    Filter.disjoint_iff.1 (CompletelyNormalSpace.completely_normal hST hTS)
  obtain ⟨U, hUo, hSU, hUU₀⟩ := mem_nhdsSet_iff_exists.1 hU₀
  obtain ⟨V, hVo, hTV, hVV₀⟩ := mem_nhdsSet_iff_exists.1 hV₀
  refine ⟨proj hCH ⁻¹' U, proj hCH ⁻¹' V,
    hUo.preimage (continuous_proj hCH), hVo.preimage (continuous_proj hCH), ?_, ?_,
    (hD₀.mono hUU₀ hVV₀).preimage (proj hCH)⟩
  · intro z hzA
    obtain ⟨c, rfl⟩ := hA₀ hzA
    exact hSU hzA
  · intro z hzB
    obtain ⟨c, rfl⟩ := hB₀ hzB
    exact hTV hzB

/-- Asymmetric countable clopen cover for two separated subsets of `Base hCH`. -/
private theorem exists_countable_clopen_cover_inl_inl
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A' B' : Set (Base hCH)} (hAB : Disjoint A' (closure B')) :
    ∃ 𝒰 : Set (Set (Space hCH)), 𝒰.Countable ∧
      (∀ U ∈ 𝒰, IsClopen U ∧ Disjoint U (inlPt '' B')) ∧ inlPt '' A' ⊆ ⋃₀ 𝒰 := by
  classical
  rcases B'.eq_empty_or_nonempty with rfl | hBn
  · exact ⟨{univ}, countable_singleton _, fun U hU ↦ by
      rw [mem_singleton_iff.1 hU]; simp [isClopen_univ], fun _ _ ↦ ⟨univ, rfl, mem_univ _⟩⟩
  have hBsep : SeparableSpace B' := (hereditarilySeparableSpace_base hCH).out B'
  obtain ⟨E₀, hE₀c, hE₀d⟩ := exists_countable_dense B'
  let E : Set (Base hCH) := Subtype.val '' E₀
  have hEc : E.Countable := hE₀c.image Subtype.val
  have hEB : E ⊆ B' := by rintro _ ⟨b, -, rfl⟩; exact b.property
  have hB_sub_clE : B' ⊆ closure E := by
    intro b hb
    rw [mem_closure_iff]
    intro U hUo hbU
    obtain ⟨e, heU, heE⟩ := dense_iff_inter_open.1 hE₀d (Subtype.val ⁻¹' U)
      (hUo.preimage continuous_subtypeVal) ⟨⟨b, hb⟩, hbU⟩
    exact ⟨e.val, heU, ⟨e, heE, rfl⟩⟩
  have hEn : E.Nonempty := by
    obtain ⟨b, hb⟩ := hBn
    by_contra hEmp
    rw [Set.not_nonempty_iff_eq_empty] at hEmp
    have hcl := hB_sub_clE hb
    rw [hEmp, closure_empty] at hcl
    exact hcl
  let F : Set Cantor := closure (projBase hCH '' E)
  have hFcl : IsClosed F := isClosed_closure
  have hB_img_F : projBase hCH '' B' ⊆ F :=
    (image_mono hB_sub_clE).trans (image_closure_subset_closure_image (continuous_projBase hCH))
  let E_idx : Set OmegaOne := Base.idx '' E
  obtain ⟨γ, hγ⟩ := exists_guess hCH (hEc.image Base.idx) (hEn.image Base.idx)
  obtain ⟨β, hβ⟩ := exists_bound_of_countable (hEc.image Base.idx)
  let δ : OmegaOne := max γ β
  have hsmall_pick : ∀ x : (A' : Set (Base hCH)), ∃ k : ℕ, Disjoint (nhdBase hCH x.val k) B' := by
    intro x
    have hxNot : x.val ∉ closure B' := fun hc ↦ Set.disjoint_left.1 hAB x.property hc
    obtain ⟨k, -, hk⟩ := (nhds_hasBasis_nhdBase hCH x.val).mem_iff.1
      (isClosed_closure.isOpen_compl.mem_nhds hxNot)
    exact ⟨k, Set.disjoint_left.2 fun w hwk hwB ↦ hk hwk (subset_closure hwB)⟩
  choose k hk using hsmall_pick
  let 𝒰₁ : Set (Set (Space hCH)) :=
    range (fun x : { x : A' | x.val.idx < δ } ↦ baseNhd hCH x.val.val (k x.val))
  have h𝒰₁c : 𝒰₁.Countable := by
    have hinj : Injective (fun x : A' ↦ x.val.idx) := fun x y h ↦ Subtype.ext (Base.ext h)
    have hsub : ({ x : A' | x.val.idx < δ } : Set A').Countable := by
      refine countable_of_injective_of_countable_image hinj.injOn
        ((OmegaOne.countable_Iio δ).mono ?_)
      rintro _ ⟨x, hx, rfl⟩
      exact mem_Iio.2 hx
    let : Countable { x : A' | x.val.idx < δ } := hsub.to_subtype
    exact countable_range _
  obtain ⟨𝒞, h𝒞c, h𝒞cl, h𝒞cov⟩ := exists_countable_clopen_cover_cantor hFcl.isOpen_compl
  let 𝒰₂ : Set (Set (Space hCH)) := (fun S ↦ proj hCH ⁻¹' S) '' 𝒞
  refine ⟨𝒰₁ ∪ 𝒰₂, h𝒰₁c.union (h𝒞c.image _), ?_, ?_⟩
  · rintro U (⟨⟨x, -⟩, rfl⟩ | ⟨S, hS𝒞, rfl⟩)
    · refine ⟨isClopen_baseNhd hCH x.val (k x), Set.disjoint_left.2 ?_⟩
      rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, heq⟩
      exact Set.disjoint_left.1 (hk x) hw₁ (inlPt_injective heq ▸ hw₂)
    · refine ⟨(h𝒞cl S hS𝒞).1.preimage (continuous_proj hCH), Set.disjoint_left.2 ?_⟩
      rintro _ hwS ⟨b, hbB, rfl⟩
      exact (h𝒞cl S hS𝒞).2 hwS (hB_img_F (mem_image_of_mem _ hbB))
  · rintro _ ⟨x, hxA, rfl⟩
    by_cases hlt : x.idx < δ
    · exact ⟨baseNhd hCH x (k ⟨x, hxA⟩), Or.inl ⟨⟨⟨x, hxA⟩, hlt⟩, rfl⟩,
        mem_baseNhd_self hCH x _⟩
    · have hδx : δ ≤ x.idx := not_lt.1 hlt
      have hγx : γ ≤ x.idx := (le_max_left γ β).trans hδx
      have hβx : β ≤ x.idx := (le_max_right γ β).trans hδx
      have hxNotF : projBase hCH x ∉ F := by
        intro hxF
        have hEq : guess hCH γ ∩ Iio x.idx = E_idx := by
          rw [hγ, inter_eq_left]
          exact hβ.trans (Iio_subset_Iio hβx)
        have hImgEq : luzinMap hCH '' (guess hCH γ ∩ Iio x.idx) = projBase hCH '' E := by
          rw [hEq]
          ext c; simp only [mem_image, exists_exists_and_eq_and, projBase, E_idx]
        have hcl : luzinMap hCH x.idx ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio x.idx)) := by
          rwa [hImgEq]
        have hxclE : x ∈ closure E := by
          rw [mem_closure_iff_nhds_basis (nhds_hasBasis_nhdBase hCH x)]
          intro m _
          obtain ⟨p, hpR, hpN⟩ := (two_sided_hit hCH hγx hcl m).1
          obtain ⟨e, heE, rfl⟩ : p ∈ E_idx := hEq ▸ hpR
          exact ⟨e, heE, ⟨e.idx, hpN, rfl⟩⟩
        exact Set.disjoint_left.1 hAB hxA (closure_mono hEB hxclE)
      obtain ⟨S, hS𝒞, hxS⟩ := h𝒞cov hxNotF
      exact ⟨proj hCH ⁻¹' S, Or.inr ⟨S, hS𝒞, rfl⟩, hxS⟩

/-- Pair `(A₁, B₁)`: separated subsets of `range inlPt` are separated by disjoint open sets. -/
private theorem openSeparated_inl_inl (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A₁ B₁ : Set (Space hCH)} (hA₁ : A₁ ⊆ range inlPt) (hB₁ : B₁ ⊆ range inlPt)
    (hAB : Disjoint (closure A₁) B₁) (hBA : Disjoint A₁ (closure B₁)) :
    OpenSeparated A₁ B₁ := by
  let A' : Set (Base hCH) := inlPt ⁻¹' A₁
  let B' : Set (Base hCH) := inlPt ⁻¹' B₁
  have hAeq : inlPt '' A' = A₁ := image_preimage_eq_iff.2 hA₁
  have hBeq : inlPt '' B' = B₁ := image_preimage_eq_iff.2 hB₁
  have hAB' : Disjoint A' (closure B') := by
    rw [Set.disjoint_left]
    intro x hxA hxB
    have hcl : inlPt x ∈ closure B₁ := by
      have h1 := image_closure_subset_closure_image isOpenEmbedding_inlPt.continuous ⟨x, hxB, rfl⟩
      rwa [hBeq] at h1
    exact Set.disjoint_left.1 hBA hxA hcl
  have hBA' : Disjoint B' (closure A') := by
    rw [Set.disjoint_left]
    intro x hxB hxA
    have hcl : inlPt x ∈ closure A₁ := by
      have h1 := image_closure_subset_closure_image isOpenEmbedding_inlPt.continuous ⟨x, hxA, rfl⟩
      rwa [hAeq] at h1
    exact Set.disjoint_left.1 hAB hcl hxB
  obtain ⟨𝒰, h𝒰c, h𝒰cl, h𝒰cov⟩ := exists_countable_clopen_cover_inl_inl hCH hAB'
  obtain ⟨𝒱, h𝒱c, h𝒱cl, h𝒱cov⟩ := exists_countable_clopen_cover_inl_inl hCH hBA'
  rw [hBeq] at h𝒰cl h𝒱cov
  rw [hAeq] at h𝒰cov h𝒱cl
  exact openSeparated_of_countable_clopen_covers h𝒰c h𝒰cl h𝒰cov h𝒱c h𝒱cl h𝒱cov

/-- Cross pair `(A₁, B₀)`: separated subsets with `A₁ ⊆ range inlPt` and `B₀ ⊆ range inrPt`
are separated by disjoint open sets (using the `q`-side diagonalization and Luzin property). -/
private theorem openSeparated_inl_inr (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A₁ B₀ : Set (Space hCH)} (hA₁ : A₁ ⊆ range inlPt) (hB₀ : B₀ ⊆ range inrPt)
    (hAB : Disjoint (closure A₁) B₀) :
    OpenSeparated A₁ B₀ := by
  classical
  let A' : Set (Base hCH) := inlPt ⁻¹' A₁
  let B' : Set Cantor := inrPt ⁻¹' B₀
  have hAeq : inlPt '' A' = A₁ := image_preimage_eq_iff.2 hA₁
  have hBeq : inrPt '' B' = B₀ := image_preimage_eq_iff.2 hB₀
  rcases A'.eq_empty_or_nonempty with hAemp | hAn
  · have hA₁emp : A₁ = ∅ := by rw [← hAeq, hAemp, image_empty]
    subst hA₁emp
    exact ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint _⟩
  have hAsep : SeparableSpace A' := (hereditarilySeparableSpace_base hCH).out A'
  obtain ⟨E₀, hE₀c, hE₀d⟩ := exists_countable_dense A'
  let E : Set (Base hCH) := Subtype.val '' E₀
  have hEc : E.Countable := hE₀c.image Subtype.val
  have hEA : E ⊆ A' := by rintro _ ⟨a, -, rfl⟩; exact a.property
  have hA_sub_clE : A' ⊆ closure E := by
    intro a ha
    rw [mem_closure_iff]
    intro U hUo haU
    obtain ⟨e, heU, heE⟩ := dense_iff_inter_open.1 hE₀d (Subtype.val ⁻¹' U)
      (hUo.preimage continuous_subtypeVal) ⟨⟨a, ha⟩, haU⟩
    exact ⟨e.val, heU, ⟨e, heE, rfl⟩⟩
  have hEn : E.Nonempty := by
    obtain ⟨a, ha⟩ := hAn
    by_contra hEmp
    rw [Set.not_nonempty_iff_eq_empty] at hEmp
    have hcl := hA_sub_clE ha
    rw [hEmp, closure_empty] at hcl
    exact hcl
  let F₀ : Set Cantor := closure (projBase hCH '' E)
  have hF₀cl : IsClosed F₀ := isClosed_closure
  have hA_img_F₀ : projBase hCH '' A' ⊆ F₀ :=
    (image_mono hA_sub_clE).trans (image_closure_subset_closure_image (continuous_projBase hCH))
  let E_idx : Set OmegaOne := Base.idx '' E
  obtain ⟨γ, hγ⟩ := exists_guess hCH (hEc.image Base.idx) (hEn.image Base.idx)
  obtain ⟨β, hβ⟩ := exists_bound_of_countable (hEc.image Base.idx)
  let δ : OmegaOne := max γ β
  -- Step 1: `B' ∩ F₀ ⊆ luzinMap '' Iio δ`, hence `B' ∩ F₀` is countable.
  have hBF_sub : B' ∩ F₀ ⊆ luzinMap hCH '' Iio δ := by
    rintro c ⟨hcB, hcF⟩
    by_cases hcr : c ∈ range (projBase hCH)
    · obtain ⟨⟨α⟩, rfl⟩ := hcr
      refine ⟨α, ?_, rfl⟩
      by_contra hge
      have hδα : δ ≤ α := not_lt.1 (fun hlt ↦ hge (mem_Iio.2 hlt))
      have hγα : γ ≤ α := (le_max_left γ β).trans hδα
      have hβα : β ≤ α := (le_max_right γ β).trans hδα
      have hEq : guess hCH γ ∩ Iio α = E_idx := by
        rw [hγ, inter_eq_left]
        exact hβ.trans (Iio_subset_Iio hβα)
      have hImgEq : luzinMap hCH '' (guess hCH γ ∩ Iio α) = projBase hCH '' E := by
        rw [hEq]
        ext d; simp only [mem_image, exists_exists_and_eq_and, projBase, E_idx]
      have hcl : luzinMap hCH α ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio α)) := by
        rwa [hImgEq]
      have hInCl : inrPt (projBase hCH ⟨α⟩) ∈ closure A₁ := by
        rw [mem_closure_iff_nhds_basis (nhds_hasBasis_remNhd hCH (projBase hCH ⟨α⟩))]
        intro k _
        obtain ⟨q, hqR, hqCyl, hqNot⟩ := (two_sided_hit hCH hγα hcl k).2
        obtain ⟨e, heE, rfl⟩ : q ∈ E_idx := hEq ▸ hqR
        refine ⟨inlPt e, hAeq ▸ mem_image_of_mem inlPt (hEA heE), Or.inr ⟨e, ⟨hqCyl, ?_⟩, rfl⟩⟩
        rw [subtract_eq_nhdBase]
        rintro ⟨η, hη, heq⟩
        have hηe : η = e.idx := congrArg Base.idx heq
        exact hqNot (hηe ▸ hη)
      exact Set.disjoint_left.1 hAB hInCl hcB
    · exfalso
      have hInCl : inrPt c ∈ closure A₁ := by
        rw [mem_closure_iff_nhds_basis (nhds_hasBasis_remNhd hCH c)]
        intro k _
        obtain ⟨_, hcyl, e, heE, rfl⟩ := mem_closure_iff.1 hcF (PiNat.cylinder c k)
          (PiNat.isOpen_cylinder (fun _ ↦ Bool) c k) (PiNat.self_mem_cylinder c k)
        refine ⟨inlPt e, hAeq ▸ mem_image_of_mem inlPt (hEA heE), Or.inr ⟨e, ⟨hcyl, ?_⟩, rfl⟩⟩
        rw [subtract_eq_empty hCH hcr]
        exact notMem_empty e
      exact Set.disjoint_left.1 hAB hInCl hcB
  have hBF_cnt : (B' ∩ F₀).Countable := ((OmegaOne.countable_Iio δ).image _).mono hBF_sub
  -- Step 2: for each `c ∈ B' ∩ F₀`, choose `nc c` with `Disjoint (remNhd c (nc c)) A₁`.
  have hpick : ∀ c : (B' ∩ F₀ : Set Cantor), ∃ k : ℕ, Disjoint (remNhd hCH c.val k) A₁ := by
    intro c
    have hcNot : inrPt c.val ∉ closure A₁ := fun hcl ↦ Set.disjoint_left.1 hAB hcl c.property.1
    obtain ⟨k, -, hk⟩ := (nhds_hasBasis_remNhd hCH c.val).mem_iff.1
      (isClosed_closure.isOpen_compl.mem_nhds hcNot)
    exact ⟨k, Set.disjoint_left.2 fun z hzk hzA ↦ hk hzk (subset_closure hzA)⟩
  choose nc hnc using hpick
  -- Step 3: countable clopen cover `𝒱` of `B₀` disjoint from `A₁`.
  obtain ⟨𝒞₁, h𝒞₁c, h𝒞₁cl, h𝒞₁cov⟩ := exists_countable_clopen_cover_cantor hF₀cl.isOpen_compl
  let : Countable (B' ∩ F₀ : Set Cantor) := hBF_cnt.to_subtype
  let 𝒱 : Set (Set (Space hCH)) :=
    ((fun S ↦ proj hCH ⁻¹' S) '' 𝒞₁) ∪
      range (fun c : (B' ∩ F₀ : Set Cantor) ↦ remNhd hCH c.val (nc c))
  have h𝒱c : 𝒱.Countable := (h𝒞₁c.image _).union (countable_range _)
  have h𝒱cl : ∀ V ∈ 𝒱, IsClopen V ∧ Disjoint V A₁ := by
    rintro V (⟨S, hS, rfl⟩ | ⟨c, rfl⟩)
    · refine ⟨(h𝒞₁cl S hS).1.preimage (continuous_proj hCH), Set.disjoint_left.2 ?_⟩
      intro z hzS hzA
      rw [← hAeq] at hzA
      obtain ⟨a, haA, rfl⟩ := hzA
      exact (h𝒞₁cl S hS).2 hzS (hA_img_F₀ (mem_image_of_mem _ haA))
    · exact ⟨isClopen_remNhd hCH c.val (nc c), hnc c⟩
  have h𝒱cov : B₀ ⊆ ⋃₀ 𝒱 := by
    intro z hzB
    rw [← hBeq] at hzB
    obtain ⟨c, hcB, rfl⟩ := hzB
    by_cases hcF : c ∈ F₀
    · exact ⟨remNhd hCH c (nc ⟨c, hcB, hcF⟩), Or.inr ⟨⟨c, hcB, hcF⟩, rfl⟩,
        mem_remNhd_self hCH c _⟩
    · obtain ⟨S, hS, hcS⟩ := h𝒞₁cov hcF
      exact ⟨proj hCH ⁻¹' S, Or.inl ⟨S, hS, rfl⟩, hcS⟩
  -- Step 4: countable clopen cover `𝒰` of `A₁` disjoint from `B₀`.
  let O : Set Cantor := ⋃ c : (B' ∩ F₀ : Set Cantor), PiNat.cylinder c.val (nc c)
  have hOo : IsOpen O := isOpen_iUnion fun c ↦ PiNat.isOpen_cylinder (fun _ ↦ Bool) c.val (nc c)
  let J : Set Cantor := F₀ \ O
  have hJcl : IsClosed J := hF₀cl.sdiff hOo
  have hJB_disj : Disjoint J B' := by
    rw [Set.disjoint_left]
    rintro c ⟨hcF, hcNotO⟩ hcB
    exact hcNotO (mem_iUnion.2 ⟨⟨c, hcB, hcF⟩, PiNat.self_mem_cylinder c _⟩)
  let K : Set Cantor := J \ interior J
  have hKcl : IsClosed K := hJcl.sdiff isOpen_interior
  have hKint : interior K = ∅ := by
    rw [eq_empty_iff_forall_notMem]
    intro c hc
    have h1 : c ∈ interior J := interior_mono sdiff_subset hc
    have h2 : c ∈ J \ interior J := interior_subset hc
    exact h2.2 h1
  have hKmeagre : IsMeagre K := (hKcl.isNowhereDense_iff.2 hKint).isMeagre
  have hKpre_cnt : (luzinMap hCH ⁻¹' K).Countable := countable_preimage_of_isMeagre hCH hKmeagre
  obtain ⟨𝒞₂, h𝒞₂c, h𝒞₂cl, h𝒞₂cov⟩ :=
    exists_countable_clopen_cover_cantor (isOpen_interior (s := J))
  let 𝒰₁ : Set (Set (Space hCH)) :=
    range (fun c : (B' ∩ F₀ : Set Cantor) ↦ inlPt '' subtract hCH c.val)
  let 𝒰₂ : Set (Set (Space hCH)) := (fun S ↦ proj hCH ⁻¹' S) '' 𝒞₂
  let 𝒰₃ : Set (Set (Space hCH)) := (fun α ↦ baseNhd hCH ⟨α⟩ 0) '' (luzinMap hCH ⁻¹' K)
  let 𝒰 : Set (Set (Space hCH)) := 𝒰₁ ∪ 𝒰₂ ∪ 𝒰₃
  have h𝒰c : 𝒰.Countable := ((countable_range _).union (h𝒞₂c.image _)).union (hKpre_cnt.image _)
  have h𝒰cl : ∀ U ∈ 𝒰, IsClopen U ∧ Disjoint U B₀ := by
    rintro U ((⟨c, rfl⟩ | ⟨S, hS, rfl⟩) | ⟨α, -, rfl⟩)
    · refine ⟨isClopen_inl_subtract hCH c.val, Set.disjoint_left.2 ?_⟩
      rintro _ ⟨w, -, rfl⟩ hzB
      obtain ⟨d, heq⟩ := hB₀ hzB
      exact inlPt_ne_inrPt w d heq.symm
    · refine ⟨(h𝒞₂cl S hS).1.preimage (continuous_proj hCH), Set.disjoint_left.2 ?_⟩
      intro z hzS hzB
      rw [← hBeq] at hzB
      obtain ⟨c, hcB, rfl⟩ := hzB
      exact Set.disjoint_left.1 hJB_disj (interior_subset ((h𝒞₂cl S hS).2 hzS)) hcB
    · refine ⟨isClopen_baseNhd hCH ⟨α⟩ 0, Set.disjoint_left.2 ?_⟩
      rintro _ ⟨w, -, rfl⟩ hzB
      obtain ⟨d, heq⟩ := hB₀ hzB
      exact inlPt_ne_inrPt w d heq.symm
  have h𝒰cov : A₁ ⊆ ⋃₀ 𝒰 := by
    intro z hzA
    rw [← hAeq] at hzA
    obtain ⟨a, haA, rfl⟩ := hzA
    have haF : projBase hCH a ∈ F₀ := hA_img_F₀ (mem_image_of_mem _ haA)
    by_cases haO : projBase hCH a ∈ O
    · obtain ⟨c, hcCyl⟩ := mem_iUnion.1 haO
      have haSub : a ∈ subtract hCH c.val := by
        by_contra haNot
        have hinRem : inlPt a ∈ remNhd hCH c.val (nc c) := Or.inr ⟨a, ⟨hcCyl, haNot⟩, rfl⟩
        exact Set.disjoint_left.1 (hnc c) hinRem (hAeq ▸ mem_image_of_mem inlPt haA)
      exact ⟨inlPt '' subtract hCH c.val, Or.inl (Or.inl ⟨c, rfl⟩), ⟨a, haSub, rfl⟩⟩
    · have haJ : projBase hCH a ∈ J := ⟨haF, haO⟩
      by_cases haInt : projBase hCH a ∈ interior J
      · obtain ⟨S, hS, haS⟩ := h𝒞₂cov haInt
        exact ⟨proj hCH ⁻¹' S, Or.inl (Or.inr ⟨S, hS, rfl⟩), haS⟩
      · have haK : a.idx ∈ luzinMap hCH ⁻¹' K := ⟨haJ, haInt⟩
        exact ⟨baseNhd hCH a 0, Or.inr ⟨a.idx, haK, rfl⟩, mem_baseNhd_self hCH a 0⟩
  exact openSeparated_of_countable_clopen_covers h𝒰c h𝒰cl h𝒰cov h𝒱c h𝒱cl h𝒱cov

/-- `Space hCH` is completely normal (`T₅`). -/
theorem completelyNormalSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    CompletelyNormalSpace (Space hCH) := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  let A₀ : Set (Space hCH) := A ∩ range inrPt
  let A₁ : Set (Space hCH) := A ∩ range inlPt
  let B₀ : Set (Space hCH) := B ∩ range inrPt
  let B₁ : Set (Space hCH) := B ∩ range inlPt
  have hAeq : A = A₀ ∪ A₁ := by
    ext ⟨α | c⟩
    · simp only [mem_union, mem_inter_iff, mem_range, inrPt, Space.mk.injEq, reduceCtorEq,
        exists_const, and_false, inlPt, Sum.inl.injEq, exists_apply_eq_apply, and_true, false_or,
        A₀, A₁]
    · simp only [mem_union, mem_inter_iff, mem_range, inrPt, Space.mk.injEq, Sum.inr.injEq,
        exists_eq, and_true, inlPt, reduceCtorEq, exists_false, and_false, or_false, A₀, A₁]
  have hBeq : B = B₀ ∪ B₁ := by
    ext ⟨α | c⟩
    · simp only [mem_union, mem_inter_iff, mem_range, inrPt, Space.mk.injEq, reduceCtorEq,
        exists_const, and_false, inlPt, Sum.inl.injEq, exists_apply_eq_apply, and_true, false_or,
        B₀, B₁]
    · simp only [mem_union, mem_inter_iff, mem_range, inrPt, Space.mk.injEq, Sum.inr.injEq,
        exists_eq, and_true, inlPt, reduceCtorEq, exists_false, and_false, or_false, B₀, B₁]
  have h00 : OpenSeparated A₀ B₀ :=
    openSeparated_inr_inr hCH inter_subset_right inter_subset_right
      (hAB.mono (closure_mono inter_subset_left) inter_subset_left)
      (hBA.mono inter_subset_left (closure_mono inter_subset_left))
  have h11 : OpenSeparated A₁ B₁ :=
    openSeparated_inl_inl hCH inter_subset_right inter_subset_right
      (hAB.mono (closure_mono inter_subset_left) inter_subset_left)
      (hBA.mono inter_subset_left (closure_mono inter_subset_left))
  have h10 : OpenSeparated A₁ B₀ :=
    openSeparated_inl_inr hCH inter_subset_right inter_subset_right
      (hAB.mono (closure_mono inter_subset_left) inter_subset_left)
  have h01 : OpenSeparated A₀ B₁ :=
    openSeparated_symm (openSeparated_inl_inr hCH inter_subset_right inter_subset_right
      (hBA.symm.mono (closure_mono inter_subset_left) inter_subset_left))
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := openSeparated_union h00 h11 h10 h01
  rw [← hAeq] at hAU
  rw [← hBeq] at hBV
  exact Filter.disjoint_iff.2 ⟨U, hUo.mem_nhdsSet.2 hAU, V, hVo.mem_nhdsSet.2 hBV, hUV⟩

/-! ### Section 5: Remaining topological properties -/

/-- `Space hCH` is nontrivial. -/
theorem nontrivial {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Nontrivial (Space hCH) :=
  ⟨⟨inlPt ⟨Classical.arbitrary OmegaOne⟩, inrPt (fun _ ↦ false), inlPt_ne_inrPt _ _⟩⟩

/-- `Space hCH` is nonempty. -/
theorem nonempty {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Nonempty (Space hCH) :=
  letI := nontrivial (hCH := hCH); inferInstance

/-- `Space hCH` is separable. -/
theorem separableSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    SeparableSpace (Space hCH) :=
  have : HereditarilySeparableSpace (Space hCH) := hereditarilySeparableSpace
  CompactHausdorff.hereditarilySeparable_separable

/-- `Space hCH` satisfies the countable chain condition. -/
theorem ccc {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ∀ S : Set (Set (Space hCH)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have : SeparableSpace (Space hCH) := separableSpace
  countableChainCondition_of_separableSpace

/-- `Space hCH` has cardinality at most continuum. -/
theorem cardinalityAtMostContinuum {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    CardinalityAtMostContinuum (Space hCH) := by
  have : FirstCountableTopology (Space hCH) := firstCountableTopology
  exact CompactHausdorff.arhangelskii_firstCountable_compact_t2

/-- `Space hCH` has weight at most continuum. -/
theorem weightAtMostContinuum {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    WeightAtMostContinuum (Space hCH) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

private theorem not_hereditarilyLindelofSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬HereditarilyLindelofSpace (Space hCH) := fun hHL ↦ by
  have hSub : LindelofSpace (range (inlPt (hCH := hCH)) : Set (Space hCH)) :=
    isLindelof_iff_lindelofSpace.1 (hHL.isLindelof _)
  let e : Base hCH ≃ₜ (range (inlPt (hCH := hCH)) : Set (Space hCH)) :=
    isOpenEmbedding_inlPt.isEmbedding.toHomeomorph
  exact not_lindelofSpace_base hCH ((Homeomorph.lindelofSpace_iff e).2 hSub)

/-- `Space hCH` is not hereditarily paracompact: its open subspace `Base hCH` is separable
(hence ccc) and not Lindelöf, hence not paracompact. -/
theorem not_hereditarilyParacompactSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬HereditarilyParacompactSpace (Space hCH) := fun hHP ↦ by
  have hSub : ParacompactSpace (range (inlPt (hCH := hCH)) : Set (Space hCH)) := hHP.out _
  let e : Base hCH ≃ₜ (range (inlPt (hCH := hCH)) : Set (Space hCH)) :=
    isOpenEmbedding_inlPt.isEmbedding.toHomeomorph
  have : ParacompactSpace (Base hCH) := (Homeomorph.paracompactSpace_iff e).2 hSub
  have : HereditarilySeparableSpace (Base hCH) := hereditarilySeparableSpace_base hCH
  have : SeparableSpace (Base hCH) := CompactHausdorff.hereditarilySeparable_separable
  exact not_lindelofSpace_base hCH
    (lindelofSpace_of_paracompactSpace_of_ccc countableChainCondition_of_separableSpace)

/-- `Space hCH` is not perfectly normal. -/
theorem not_perfectlyNormalSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬PerfectlyNormalSpace (Space hCH) := fun _ ↦
  not_hereditarilyLindelofSpace hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

/-- `Space hCH` is not metrizable. -/
theorem not_metrizableSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬MetrizableSpace (Space hCH) := fun _ ↦
  not_perfectlyNormalSpace inferInstance

/-- `Space hCH` is not scattered. -/
theorem not_scatteredSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬ScatteredSpace (Space hCH) := fun _ ↦ by
  have : FirstCountableTopology (Space hCH) := firstCountableTopology
  have : Countable (Space hCH) := CompactHausdorff.compact_t2_scattered_firstCountable_countable
  have : HereditarilyLindelofSpace (Space hCH) :=
    ⟨fun S _ ↦ (Set.to_countable S).isLindelof⟩
  exact not_hereditarilyLindelofSpace this

/-- `Space hCH` is not preconnected. -/
theorem not_preconnectedSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬PreconnectedSpace (Space hCH) := by
  have : ZeroDimensionalSpace (Space hCH) := zeroDimensionalSpace
  have : Nontrivial (Space hCH) := nontrivial
  exact not_preconnectedSpace_of_nontrivial

/-- `Space hCH` is not Corson compact. -/
theorem not_corsonCompactSpace {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    ¬CorsonCompactSpace (Space hCH) := fun _ ↦ by
  have : SeparableSpace (Space hCH) := separableSpace
  exact not_metrizableSpace CompactHausdorff.corsonCompact_separable_metrizable

end TopologyByExample.LuzinCompactS
