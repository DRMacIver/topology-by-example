/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# TBE-OP-5126: a first-countable Scott space that is neither core-compact nor well-filtered

We prove `proved :`
`NonHausdorffDomainTheoryRowMUA4x007NotWellFilteredAndScottAndNotCoreCompaHECCBE8`.

The witness is `IntSeqUpper := ℕ → IntUpper`, the countable product of `IntUpper` (`ℤ` with its
upper-set / Alexandrov topology):
* `IntUpper` is $T_0$ and second countable (its upper rays `Ici k` form a countable basis), so the
  countable product `IntSeqUpper` is $T_0$ and second countable (hence first countable).
* Its specialisation order is the pointwise order on `ℕ → ℤ`, and its product topology coincides
  with the Scott topology of the pointwise order:
  - Every basic product-open set `{g | ∀ i ∈ F, f i ≤ g i}` is Scott-open.
  - Conversely, if a Scott-open set $U$ contains $f$ yet contains no `{g | ∀ i < k, f i ≤ g i}`,
    picking witnesses $g_k \notin U$ with $f(i) \le g_k(i)$ for $i < k$ and setting
    $h_k(n) = f(n)$ for $n < k$ and $h_k(n) = \min(f(n), \min_{j \le n} g_j(n))$ for $n \ge k$
    produces an increasing chain with least upper bound $f \in U$ and $h_k \le g_k \notin U$, a
    contradiction.
* It is not core-compact: no nonempty open set $V$ is way-below `univ`, because $V$ contains a
  cylinder constraining only finitely many coordinates, leaving some coordinate $m$ unconstrained;
  the open cover `{g | k ≤ g m}` ($k \in \mathbb{Z}$) of `univ` admits no finite subcover of $V$.
* It is not well-filtered: the principal upper sets `saturation {c m}` of the points
  `c m = (m, 0, 0, ...)` form a descending chain of compact saturated sets with empty intersection,
  yet none of them is empty.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5126

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- `ℤ` equipped with the upper-set (Alexandrov) topology. -/
@[ext]
public structure IntUpper : Type where
  /-- The underlying integer. -/
  val : ℤ

namespace IntUpper

public instance : TopologicalSpace IntUpper where
  IsOpen U := ∀ x ∈ U, ∀ y : IntUpper, x.val ≤ y.val → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hs ht x hx y hxy := ⟨hs x hx.1 y hxy, ht x hx.2 y hxy⟩
  isOpen_sUnion _ hS x hx y hxy := by
    obtain ⟨U, hUS, hxU⟩ := hx
    exact ⟨U, hUS, hS U hUS x hxU y hxy⟩

private theorem isOpen_Ici (k : ℤ) : IsOpen {x : IntUpper | k ≤ x.val} :=
  fun _ hx _ hxy ↦ le_trans hx hxy

public instance : T0Space IntUpper :=
  (t0Space_iff_inseparable IntUpper).2 fun x y hxy ↦ by
    have h1 : x.val ≤ y.val :=
      specLE_iff_forall_isOpen.1 (specLE_iff_specializes.2 hxy.symm.specializes)
        {z : IntUpper | x.val ≤ z.val} (isOpen_Ici x.val) (show x.val ≤ x.val from le_rfl)
    have h2 : y.val ≤ x.val :=
      specLE_iff_forall_isOpen.1 (specLE_iff_specializes.2 hxy.specializes)
        {z : IntUpper | y.val ≤ z.val} (isOpen_Ici y.val) (show y.val ≤ y.val from le_rfl)
    exact IntUpper.ext (le_antisymm h1 h2)

public instance : SecondCountableTopology IntUpper := by
  let ℬ : Set (Set IntUpper) := range fun k : ℤ ↦ {x : IntUpper | k ≤ x.val}
  have hbasis : IsTopologicalBasis ℬ :=
    isTopologicalBasis_of_isOpen_of_nhds
      (by rintro _ ⟨k, rfl⟩; exact isOpen_Ici k)
      (fun x U hxU hU ↦
        ⟨{y | x.val ≤ y.val}, ⟨x.val, rfl⟩, show x.val ≤ x.val from le_rfl,
          fun y hy ↦ hU x hxU y hy⟩)
  exact ⟨⟨ℬ, countable_range _, hbasis.eq_generateFrom⟩⟩

private theorem specLE_iff {x y : IntUpper} : SpecLE x y ↔ x.val ≤ y.val := by
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun h ↦ h {z | x.val ≤ z.val} (isOpen_Ici x.val) (show x.val ≤ x.val from le_rfl),
    fun hxy U hU hxU ↦ hU x hxU y hxy⟩

end IntUpper

/-- The countable product `ℕ → IntUpper` with the product topology. -/
public abbrev IntSeqUpper : Type := ℕ → IntUpper

namespace IntSeqUpper

private theorem specLE_iff {f g : IntSeqUpper} : SpecLE f g ↔ ∀ n, (f n).val ≤ (g n).val := by
  rw [specLE_iff_specializes, specializes_pi]
  exact forall_congr' fun n ↦ (specLE_iff_specializes.symm).trans IntUpper.specLE_iff

private theorem isOpen_cyl (f : IntSeqUpper) (N : ℕ) :
    IsOpen {g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val} := by
  have hEq : {g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val} =
      ⋂ i ∈ Finset.range N,
        (fun g : IntSeqUpper ↦ g i) ⁻¹' {x : IntUpper | (f i).val ≤ x.val} := by
    ext g
    simp [Finset.mem_range]
  rw [hEq]
  exact isOpen_biInter_finset fun i _ ↦
    (IntUpper.isOpen_Ici (f i).val).preimage (continuous_apply i)

private theorem isOpen_coord_ge (m : ℕ) (k : ℤ) :
    IsOpen {g : IntSeqUpper | k ≤ (g m).val} := by
  have hcont : Continuous (fun g : IntSeqUpper ↦ g m) := continuous_apply m
  exact (IntUpper.isOpen_Ici k).preimage hcont

private theorem exists_cyl_of_isOpen {U : Set IntSeqUpper} (hU : IsOpen U) {f : IntSeqUpper}
    (hfU : f ∈ U) : ∃ N : ℕ, {g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val} ⊆ U := by
  rw [isOpen_pi_iff] at hU
  obtain ⟨I, V, hV, hIV⟩ := hU f hfU
  let N : ℕ := I.sup (fun i ↦ i + 1)
  refine ⟨N, fun g hg ↦ hIV fun i hi ↦ ?_⟩
  have hiN : i < N :=
    Nat.lt_of_lt_of_le (Nat.lt_succ_self i) (Finset.le_sup (f := fun j ↦ j + 1) hi)
  exact (hV i hi).1 (f i) (hV i hi).2 (g i) (hg i hiN)

private theorem exists_cyl_of_isScottOpenSpec {U : Set IntSeqUpper} (hU : IsScottOpenSpec U)
    {f : IntSeqUpper} (hfU : f ∈ U) :
    ∃ N : ℕ, {g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val} ⊆ U := by
  by_contra hno
  push Not at hno
  have hpick : ∀ k : ℕ, ∃ g : IntSeqUpper, (∀ i < k, (f i).val ≤ (g i).val) ∧ g ∉ U := fun k ↦ by
    obtain ⟨g, hg, hgU⟩ := not_subset.mp (hno k)
    exact ⟨g, hg, hgU⟩
  choose g hg_cyl hgU using hpick
  let minPrefix (n : ℕ) : ℤ :=
    (Finset.range (n + 1)).fold min (f n).val (fun j ↦ (g j n).val)
  have hmin_le_f : ∀ n : ℕ, minPrefix n ≤ (f n).val := by
    intro n
    dsimp [minPrefix]
    induction (Finset.range (n + 1)) using Finset.induction_on with
    | empty => exact le_rfl
    | @insert a s _ ih =>
      rw [Finset.fold_insert_idem]
      exact (min_le_right _ _).trans ih
  have hmin_le_g : ∀ {j n : ℕ}, j ≤ n → minPrefix n ≤ (g j n).val := by
    intro j n hjn
    have hmem : j ∈ Finset.range (n + 1) := Finset.mem_range.2 (Nat.lt_succ_of_le hjn)
    dsimp [minPrefix]
    revert hmem
    induction (Finset.range (n + 1)) using Finset.induction_on with
    | empty => intro h; exact (Finset.notMem_empty j h).elim
    | @insert a s _ ih =>
      intro hmem
      rw [Finset.fold_insert_idem]
      rcases Finset.mem_insert.1 hmem with rfl | hs
      · exact min_le_left _ _
      · exact (min_le_right _ _).trans (ih hs)
  let h : ℕ → IntSeqUpper := fun k n ↦ ⟨if n < k then (f n).val else minPrefix n⟩
  have hh_mono : ∀ {k₁ k₂ : ℕ}, k₁ ≤ k₂ → SpecLE (h k₁) (h k₂) := by
    intro k₁ k₂ hk
    rw [specLE_iff]
    intro n
    dsimp [h]
    split_ifs with h1 h2 h2
    · exact le_rfl
    · exact (h2 (lt_of_lt_of_le h1 hk)).elim
    · exact hmin_le_f n
    · exact le_rfl
  have hh_le_f : ∀ k : ℕ, SpecLE (h k) f := by
    intro k
    rw [specLE_iff]
    intro n
    dsimp [h]
    split_ifs
    · exact le_rfl
    · exact hmin_le_f n
  have hh_le_g : ∀ k : ℕ, SpecLE (h k) (g k) := by
    intro k
    rw [specLE_iff]
    intro n
    dsimp [h]
    split_ifs with hnk
    · exact hg_cyl k n hnk
    · exact hmin_le_g (Nat.le_of_not_lt hnk)
  have hf_lub : IsSpecLUB (range h) f := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨k, rfl⟩; exact hh_le_f k
    · intro u hu
      rw [specLE_iff]
      intro n
      have hle := specLE_iff.1 (hu (h (n + 1)) ⟨n + 1, rfl⟩) n
      simpa [h] using hle
  have hdir : DirectedOn SpecLE (range h) := by
    rintro _ ⟨k₁, rfl⟩ _ ⟨k₂, rfl⟩
    exact ⟨h (max k₁ k₂), ⟨max k₁ k₂, rfl⟩, hh_mono (le_max_left k₁ k₂),
      hh_mono (le_max_right k₁ k₂)⟩
  obtain ⟨_, ⟨k, rfl⟩, hkU⟩ := hU.2 (range h) ⟨h 0, 0, rfl⟩ hdir f hf_lub hfU
  exact hgU k (isSaturated_iff_forall_specLE.1 hU.1 (h k) hkU (g k) (hh_le_g k))

/-- `IntSeqUpper` carries the Scott topology of its specialisation order. -/
public instance instScottTopologySpace : ScottTopologySpace IntSeqUpper where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hU
      refine ⟨hU.isSaturated, fun D hDne hDdir s hs hsU ↦ ?_⟩
      obtain ⟨N, hN⟩ := exists_cyl_of_isOpen hU hsU
      have hcoord : ∀ i < N, ∃ d ∈ D, (s i).val ≤ (d i).val := by
        intro i _
        by_contra hlt
        push Not at hlt
        let u : IntSeqUpper := fun j ↦ if j = i then ⟨(s i).val - 1⟩ else s j
        have hu_ub : ∀ d ∈ D, SpecLE d u := by
          intro d hd
          rw [specLE_iff]
          intro j
          by_cases hji : j = i
          · subst hji
            have hds : (d j).val < (s j).val := hlt d hd
            simp only [u, ↓reduceIte]
            omega
          · simpa [u, hji] using specLE_iff.1 (hs.1 d hd) j
        have hs_le_u := specLE_iff.1 (hs.2 u hu_ub) i
        simp [u] at hs_le_u
      have hfin : ∀ k : ℕ, k ≤ N → ∃ d ∈ D, ∀ i < k, (s i).val ≤ (d i).val := by
        intro k
        induction k with
        | zero =>
          intro _
          obtain ⟨d₀, hd₀⟩ := hDne
          exact ⟨d₀, hd₀, fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
        | succ k ih =>
          intro hk
          obtain ⟨d₁, hd₁, h1⟩ := ih (Nat.le_of_succ_le hk)
          obtain ⟨d₂, hd₂, h2⟩ := hcoord k hk
          obtain ⟨d, hd, h1d, h2d⟩ := hDdir d₁ hd₁ d₂ hd₂
          refine ⟨d, hd, fun i hi ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hlt | rfl
          · exact le_trans (h1 i hlt) (specLE_iff.1 h1d i)
          · exact le_trans h2 (specLE_iff.1 h2d i)
      obtain ⟨d, hd, hds⟩ := hfin N le_rfl
      exact ⟨d, hd, hN hds⟩
    · intro hU
      rw [isOpen_iff_forall_mem_open]
      intro f hfU
      obtain ⟨N, hN⟩ := exists_cyl_of_isScottOpenSpec hU hfU
      exact ⟨{g : IntSeqUpper | ∀ i < N, (f i).val ≤ (g i).val}, hN, isOpen_cyl f N,
        fun _ _ ↦ le_rfl⟩

/-- `IntSeqUpper` is not core-compact. -/
public theorem not_coreCompactSpace : ¬CoreCompactSpace IntSeqUpper := fun hcc ↦ by
  let f₀ : IntSeqUpper := fun _ ↦ ⟨0⟩
  obtain ⟨V, hVopen, hf₀V, _, hVwb⟩ := hcc.exists_wayBelowOpen univ isOpen_univ f₀ trivial
  obtain ⟨N, hNV⟩ := exists_cyl_of_isOpen hVopen hf₀V
  let 𝒰 : Set (Set IntSeqUpper) := range fun k : ℤ ↦ {g : IntSeqUpper | k ≤ (g N).val}
  have h𝒰open : ∀ W ∈ 𝒰, IsOpen W := by
    rintro _ ⟨k, rfl⟩
    exact isOpen_coord_ge N k
  have hcov : (univ : Set IntSeqUpper) ⊆ ⋃₀ 𝒰 := fun g _ ↦
    mem_sUnion.2 ⟨{h | (g N).val ≤ (h N).val}, ⟨(g N).val, rfl⟩,
      show (g N).val ≤ (g N).val from le_rfl⟩
  obtain ⟨ℱ, hℱsub, hℱfin, hVcov⟩ := hVwb 𝒰 h𝒰open hcov
  classical
  have hpick : ∀ W : ℱ, ∃ k : ℤ, {g : IntSeqUpper | k ≤ (g N).val} = W.val := fun W ↦
    hℱsub W.property
  choose idx hidx using hpick
  let K : Finset ℤ := hℱfin.toFinset.attach.image
    fun W ↦ idx ⟨W.val, hℱfin.mem_toFinset.1 W.property⟩
  let m : ℤ := if hK : K.Nonempty then K.min' hK - 1 else 0
  let g : IntSeqUpper := fun i ↦ if i = N then ⟨m⟩ else f₀ i
  have hgV : g ∈ V := hNV fun i hi ↦ by
    have hne : i ≠ N := ne_of_lt hi
    simp [g, hne]
  obtain ⟨W, hWℱ, hgW⟩ := mem_sUnion.1 (hVcov hgV)
  have hmemK : idx ⟨W, hWℱ⟩ ∈ K :=
    Finset.mem_image.2 ⟨⟨W, hℱfin.mem_toFinset.2 hWℱ⟩, Finset.mem_attach _ _, rfl⟩
  have hKne : K.Nonempty := ⟨idx ⟨W, hWℱ⟩, hmemK⟩
  have hle : idx ⟨W, hWℱ⟩ ≤ (g N).val := by
    have : g ∈ {h : IntSeqUpper | idx ⟨W, hWℱ⟩ ≤ (h N).val} := by
      rwa [hidx ⟨W, hWℱ⟩]
    exact this
  have hm_eq : (g N).val = K.min' hKne - 1 := by simp [g, m, hKne]
  have hmin_le : K.min' hKne ≤ idx ⟨W, hWℱ⟩ := Finset.min'_le K _ hmemK
  omega

/-- `IntSeqUpper` is not well-filtered. -/
public theorem not_wellFilteredSpace : ¬WellFilteredSpace IntSeqUpper := fun hwf ↦ by
  let c : ℕ → IntSeqUpper := fun m i ↦ if i = 0 then ⟨(m : ℤ)⟩ else ⟨0⟩
  let K : ℕ → Set IntSeqUpper := fun m ↦ saturation ({c m} : Set IntSeqUpper)
  let 𝒦 : Set (Set IntSeqUpper) := range K
  have hKanti : Antitone K := fun m n hmn g hg ↦ by
    dsimp only [K] at hg ⊢
    rw [saturation_singleton_eq] at hg ⊢
    refine (specLE_iff.2 fun i ↦ ?_).trans hg
    by_cases hi : i = 0
    · subst hi; simpa [c] using Int.ofNat_le.2 hmn
    · simp [c, hi]
  have hdir : DirectedOn (· ⊇ ·) 𝒦 := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨K (max m n), ⟨max m n, rfl⟩, hKanti (le_max_left m n), hKanti (le_max_right m n)⟩
  have hprop : ∀ C ∈ 𝒦, IsCompact C ∧ IsSaturated C := by
    rintro _ ⟨m, rfl⟩
    exact ⟨isCompact_saturation_singleton (c m), isSaturated_saturation {c m}⟩
  have hinter : ⋂₀ 𝒦 ⊆ ∅ := by
    intro g hg
    have hall : ∀ m : ℕ, (m : ℤ) ≤ (g 0).val := fun m ↦ by
      have hgm : g ∈ K m := hg (K m) ⟨m, rfl⟩
      dsimp only [K] at hgm
      rw [saturation_singleton_eq] at hgm
      simpa [c] using specLE_iff.1 hgm 0
    have h1 := hall ((g 0).val.toNat + 1)
    omega
  obtain ⟨_, ⟨m, rfl⟩, hmEmpty⟩ :=
    hwf.exists_subset_of_sInter_subset 𝒦 ⟨K 0, 0, rfl⟩ hdir hprop ∅ isOpen_empty hinter
  exact hmEmpty (mem_saturation_singleton (c m))

end IntSeqUpper

/-- TBE-OP-5126: there is a first-countable $T_0$ Scott space that is neither core-compact nor
well-filtered. -/
public theorem proved :
    NonHausdorffDomainTheoryRowMUA4x007NotWellFilteredAndScottAndNotCoreCompaHECCBE8 :=
  ⟨IntSeqUpper, inferInstance, IntSeqUpper.not_coreCompactSpace, inferInstance, inferInstance,
    inferInstance, IntSeqUpper.not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5126
