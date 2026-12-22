/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.CompactnessVariants

/-!
# Long dispersion cone

A long-ray analogue of `CompactDispersionCantor`: we replace the vertical Cantor copy mapping
onto `[0, 1]` by a totally disconnected space `LongCantor` (built on `ω₁ × (ℕ → Bool)`) mapping
continuously onto the long ray `LongRay`, form the fibre topology on `(ℕ → Bool) × LongCantor`,
and collapse the height-`⊥` fibre to a single apex.

The resulting space `LongDispersionCone` is in ZFC:
* connected with a dispersion point (the apex), hence biconnected;
* locally relatively compact (every point has an open neighbourhood whose closure lies in a
  compact initial slab);
* countably compact (every sequence stays inside a compact initial slab);
* not compact (the open initial slabs `{height < (α, 0)}` have no finite subcover).

From countably compact + not compact it automatically follows that `LongDispersionCone` is
neither Lindelöf, metacompact, paracompact, σ-compact, nor σ-locally compact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Prod.Lex

namespace TopologyByExample

/-! ### Helper lemmas -/

private theorem cantorToUnit_eq_zero_iff {c : ℕ → Bool} : cantorToUnit c = 0 ↔ c = cantorBot := by
  constructor
  · intro hc
    funext k
    by_contra hck
    have htrue : c k = true := by cases h : c k <;> simp_all [cantorBot]
    have hsum : Summable (fun n : ℕ ↦ if c n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
      Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> positivity)
        (fun n ↦ by split_ifs <;> [exact le_rfl; positivity])
        (by
          have h0 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ n) 2 := by
            simpa [one_div] using hasSum_geometric_two
          have h1 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) * ((1 : ℝ) / 2) ^ n) ((1 / 2) * 2) :=
            h0.mul_left (1 / 2)
          exact (by simpa [pow_succ', mul_comm] using h1 :
            HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) 1).summable)
    have hpos : (0 : ℝ) < cantorToUnit c := by
      have hterm : ((1 : ℝ) / 2) ^ (k + 1) ≤ cantorToUnit c := by
        simpa [cantorToUnit, htrue] using hsum.le_tsum k (fun n _ ↦ by split_ifs <;> positivity)
      linarith [show (0 : ℝ) < ((1 : ℝ) / 2) ^ (k + 1) by positivity]
    linarith
  · rintro rfl
    exact cantorToUnit_bot

private theorem isPreconnected_preimage_of_isInducing {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsInducing f) {S : Set Y} (hS : IsPreconnected S)
    (hsub : S ⊆ range f) : IsPreconnected (f ⁻¹' S) := by
  intro U V hUo hVo hcov ⟨x, hxf, hxU⟩ ⟨y, hyf, hyV⟩
  obtain ⟨U', hU'o, rfl⟩ := hf.isOpen_iff.mp hUo
  obtain ⟨V', hV'o, rfl⟩ := hf.isOpen_iff.mp hVo
  have hcov' : S ⊆ U' ∪ V' := fun z hz ↦ by
    obtain ⟨w, rfl⟩ := hsub hz
    exact hcov hz
  obtain ⟨z, hzS, hzU', hzV'⟩ := hS U' V' hU'o hV'o hcov' ⟨f x, hxf, hxU⟩ ⟨f y, hyf, hyV⟩
  obtain ⟨w, rfl⟩ := hsub hzS
  exact ⟨w, hzS, hzU', hzV'⟩

/-! ### Auxiliary totally disconnected space `LongCantor` over `LongRay` -/

/-- `ω₁ × (ℕ → Bool)` endowed with a locally compact, totally disconnected topology admitting a
continuous surjection onto `LongRay`. -/
structure LongCantor : Type where
  /-- Countable ordinal index. -/
  ord : OmegaOne
  /-- Cantor coordinate in the `ord`-th block. -/
  cantor : ℕ → Bool

namespace LongCantor

/-- Topology on `LongCantor`: each slice `{α} × C` carries the Cantor topology, and basic
neighbourhoods of `(α, cantorBot)` (`α > ⊥`) also contain all slices `(γ, c)` with `β < γ < α`. -/
instance instTopologicalSpace : TopologicalSpace LongCantor where
  IsOpen U :=
    ∀ y ∈ U,
      (∃ W : Set (ℕ → Bool), IsOpen W ∧ y.cantor ∈ W ∧
        ∀ c ∈ W, (⟨y.ord, c⟩ : LongCantor) ∈ U) ∧
      (y.cantor = cantorBot → ⊥ < y.ord →
        ∃ β < y.ord, ∀ γ, β < γ → γ < y.ord → ∀ c, (⟨γ, c⟩ : LongCantor) ∈ U)
  isOpen_univ _ _ :=
    ⟨⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩,
      fun _ hα ↦ ⟨⊥, hα, fun _ _ _ _ ↦ mem_univ _⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ y hy := by
    obtain ⟨⟨W₁, hW₁o, hyW₁, hsub₁⟩, hlim₁⟩ := h₁ y hy.1
    obtain ⟨⟨W₂, hW₂o, hyW₂, hsub₂⟩, hlim₂⟩ := h₂ y hy.2
    refine ⟨⟨W₁ ∩ W₂, hW₁o.inter hW₂o, ⟨hyW₁, hyW₂⟩, fun c hc ↦ ⟨hsub₁ c hc.1, hsub₂ c hc.2⟩⟩,
      fun hbot hα ↦ ?_⟩
    obtain ⟨β₁, hβ₁, h1⟩ := hlim₁ hbot hα
    obtain ⟨β₂, hβ₂, h2⟩ := hlim₂ hbot hα
    exact ⟨max β₁ β₂, max_lt hβ₁ hβ₂, fun γ hγ1 hγ2 c ↦
      ⟨h1 γ (lt_of_le_of_lt (le_max_left _ _) hγ1) hγ2 c,
       h2 γ (lt_of_le_of_lt (le_max_right _ _) hγ1) hγ2 c⟩⟩
  isOpen_sUnion S hS y hy := by
    obtain ⟨U, hUS, hyU⟩ := hy
    obtain ⟨⟨W, hWo, hyW, hsub⟩, hlim⟩ := hS U hUS y hyU
    refine ⟨⟨W, hWo, hyW, fun c hc ↦ ⟨U, hUS, hsub c hc⟩⟩, fun hbot hα ↦ ?_⟩
    obtain ⟨β, hβ, h1⟩ := hlim hbot hα
    exact ⟨β, hβ, fun γ h1' h2' c ↦ ⟨U, hUS, h1 γ h1' h2' c⟩⟩

/-- Embedding of the `α`-th Cantor slice. -/
def slice (α : OmegaOne) (c : ℕ → Bool) : LongCantor := ⟨α, c⟩

theorem continuous_slice (α : OmegaOne) : Continuous (slice α) := by
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_forall_mem_open]
  intro c hc
  obtain ⟨⟨W, hWo, hcW, hsub⟩, _⟩ := hUo ⟨α, c⟩ hc
  exact ⟨W, hsub, hWo, hcW⟩

theorem isEmbedding_slice (α : OmegaOne) : IsEmbedding (slice α) := by
  refine IsEmbedding.mk (isInducing_iff_nhds.mpr fun c ↦ le_antisymm ?_ ?_)
    fun _ _ h ↦ by cases h; rfl
  · exact (continuous_slice α).continuousAt.tendsto.le_comap
  · intro s hs
    obtain ⟨W, hWs, hWo, hcW⟩ := mem_nhds_iff.mp hs
    let U : Set LongCantor := {y | y.ord = α → y.cantor ∈ W}
    have hUo : IsOpen U := by
      intro y hy
      by_cases hα : y.ord = α
      · refine ⟨⟨W, hWo, hy hα, fun c' hc' _ ↦ hc'⟩, fun _ hpos ↦ ?_⟩
        exact ⟨⊥, hpos, fun γ _ hγα _ hEq ↦ (ne_of_lt (hα ▸ hγα) hEq).elim⟩
      · refine ⟨⟨univ, isOpen_univ, mem_univ _, fun _ _ hEq ↦ (hα hEq).elim⟩, fun _ hpos ↦ ?_⟩
        by_cases hlt : α < y.ord
        · exact ⟨α, hlt, fun γ hαγ _ _ hEq ↦ (ne_of_gt hαγ hEq).elim⟩
        · exact ⟨⊥, hpos, fun γ _ hγy _ hEq ↦ (hlt (hEq ▸ hγy)).elim⟩
    refine Filter.mem_comap.mpr ⟨U, hUo.mem_nhds (fun _ ↦ hcW), fun c' hc' ↦ hWs (hc' rfl)⟩

theorem isClopen_slab (α : OmegaOne) : IsClopen {y : LongCantor | y.ord ≤ α} := by
  refine ⟨isOpen_compl_iff.mp ?_, ?_⟩
  · intro y hy
    have hlt : α < y.ord := lt_of_not_ge hy
    refine ⟨⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ not_le_of_gt hlt⟩,
      fun _ _ ↦ ⟨α, hlt, fun γ hαγ _ _ ↦ not_le_of_gt hαγ⟩⟩
  · intro y hy
    refine ⟨⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ hy⟩,
      fun _ hpos ↦ ⟨⊥, hpos, fun γ _ hγy _ ↦ le_of_lt (lt_of_lt_of_le hγy hy)⟩⟩

/-- `LongCantor` is totally disconnected. -/
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace LongCantor := by
  refine ⟨fun S _ hS y₁ hy₁ y₂ hy₂ ↦ ?_⟩
  have hord : y₁.ord = y₂.ord := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have hcl := isClopen_slab y₁.ord
      obtain ⟨z, _, hz1, hz2⟩ := hS _ _ hcl.isOpen hcl.compl.isOpen
        (fun z _ ↦ em _) ⟨y₁, hy₁, show y₁.ord ≤ y₁.ord from le_rfl⟩ ⟨y₂, hy₂, not_le_of_gt h⟩
      exact hz2 hz1
    · have hcl := isClopen_slab y₂.ord
      obtain ⟨z, _, hz1, hz2⟩ := hS _ _ hcl.isOpen hcl.compl.isOpen
        (fun z _ ↦ em _) ⟨y₂, hy₂, show y₂.ord ≤ y₂.ord from le_rfl⟩ ⟨y₁, hy₁, not_le_of_gt h⟩
      exact hz2 hz1
  have hsub : S ⊆ range (slice y₁.ord) := fun z hz ↦ by
    have hzeq : z.ord = y₁.ord := by
      by_contra hne
      rcases lt_or_gt_of_ne hne with h | h
      · have hcl := isClopen_slab z.ord
        obtain ⟨w, _, hw1, hw2⟩ := hS _ _ hcl.isOpen hcl.compl.isOpen
          (fun w _ ↦ em _) ⟨z, hz, show z.ord ≤ z.ord from le_rfl⟩ ⟨y₁, hy₁, not_le_of_gt h⟩
        exact hw2 hw1
      · have hcl := isClopen_slab y₁.ord
        obtain ⟨w, _, hw1, hw2⟩ := hS _ _ hcl.isOpen hcl.compl.isOpen
          (fun w _ ↦ em _) ⟨y₁, hy₁, show y₁.ord ≤ y₁.ord from le_rfl⟩ ⟨z, hz, not_le_of_gt h⟩
        exact hw2 hw1
    exact ⟨z.cantor, by
      cases z; simp only [slice] at *; exact congrArg (LongCantor.mk · _) hzeq.symm⟩
  have hpre : IsPreconnected (slice y₁.ord ⁻¹' S) :=
    isPreconnected_preimage_of_isInducing (isEmbedding_slice y₁.ord).isInducing hS hsub
  have hc : y₁.cantor = y₂.cantor :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ (slice y₁.ord ⁻¹' S) (subset_univ _) hpre
      (show slice y₁.ord y₁.cantor ∈ S from hy₁)
      (show slice y₁.ord y₂.cantor ∈ S from by
        cases y₂ with | mk o c => dsimp only [slice] at hord ⊢; rw [hord]; exact hy₂)
  cases y₁; cases y₂; congr

/-- Every initial slab `{y | y.ord ≤ α}` of `LongCantor` is compact. -/
theorem isCompact_slab (α : OmegaOne) : IsCompact {y : LongCantor | y.ord ≤ α} := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    have hsliceComp : IsCompact (range (slice α)) := by
      rw [← image_univ]
      exact isCompact_univ.image (continuous_slice α)
    obtain ⟨s₁, hs₁⟩ := hsliceComp.elim_finite_subcover U hUo fun y hy ↦ by
      obtain ⟨c, rfl⟩ := hy
      exact hcov (show (slice α c).ord ≤ α from le_rfl)
    by_cases hbot : α = ⊥
    · refine ⟨s₁, fun y hy ↦ ?_⟩
      have hyeq : y.ord = α := le_antisymm hy (hbot ▸ bot_le)
      exact hs₁ ⟨y.cantor, by
        cases y; simp only [slice] at *; exact congrArg (LongCantor.mk · _) hyeq.symm⟩
    · have hpos : ⊥ < α := bot_lt_iff_ne_bot.mpr hbot
      obtain ⟨i₀, hi₀s₁, hi₀mem⟩ := mem_iUnion₂.mp (hs₁ ⟨cantorBot, rfl⟩)
      obtain ⟨_, hlim⟩ := hUo i₀ ⟨α, cantorBot⟩ hi₀mem
      obtain ⟨β, hβα, hmid⟩ := hlim rfl hpos
      have hcovβ : {y : LongCantor | y.ord ≤ β} ⊆ ⋃ i, U i :=
        fun y hy ↦ hcov (le_trans hy hβα.le)
      classical
      obtain ⟨s₂, hs₂⟩ := (ih β hβα).elim_finite_subcover U hUo hcovβ
      refine ⟨s₁ ∪ s₂, fun y hy ↦ ?_⟩
      have hy' : y.ord ≤ α := hy
      rcases lt_or_eq_of_le hy' with hlt | heq
      · by_cases hle : y.ord ≤ β
        · obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs₂ hle)
          exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hyi⟩
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_union_left _ hi₀s₁,
            hmid y.ord (lt_of_not_ge hle) hlt y.cantor⟩
      · cases y with
        | mk o c =>
          dsimp at heq
          subst heq
          obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs₁ ⟨c, rfl⟩)
          exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hyi⟩

/-- Continuous surjection `LongCantor → LongRay`. -/
def toLongRay (y : LongCantor) : LongRay :=
  if h : cantorToUnit y.cantor < 1 then
    toLex (y.ord, ⟨cantorToUnit y.cantor, cantorToUnit_nonneg y.cantor, h⟩)
  else
    toLex (Order.succ y.ord, icoZero)

theorem toLongRay_eq_bot_iff {y : LongCantor} : toLongRay y = ⊥ ↔ y = ⟨⊥, cantorBot⟩ := by
  constructor
  · intro h
    by_cases h1 : cantorToUnit y.cantor < 1
    · simp only [toLongRay, h1, ↓reduceDIte, LongRay.bot_eq] at h
      have hpair := toLex.injective h
      have hord : y.ord = ⊥ := (Prod.mk.inj hpair).1
      have hval : cantorToUnit y.cantor = 0 := congrArg Subtype.val (Prod.mk.inj hpair).2
      have hc : y.cantor = cantorBot := cantorToUnit_eq_zero_iff.mp hval
      cases y; congr
    · simp only [toLongRay, h1, ↓reduceDIte, LongRay.bot_eq] at h
      have hord : Order.succ y.ord = ⊥ := (Prod.mk.inj (toLex.injective h)).1
      exact (not_lt_of_ge (bot_le : ⊥ ≤ y.ord) (hord ▸ Order.lt_succ y.ord)).elim
  · rintro rfl
    simp [toLongRay, cantorToUnit_bot, LongRay.bot_eq, icoZero]

private theorem toLongRay_le_succ (y : LongCantor) :
    toLongRay y ≤ toLex (Order.succ y.ord, icoZero) := by
  by_cases h1 : cantorToUnit y.cantor < 1
  · simp only [toLongRay, h1, ↓reduceDIte]
    exact (LongRay.lt_toLex_succ _).le
  · simp only [toLongRay, h1, ↓reduceDIte]
    exact le_rfl

private theorem toLex_le_toLongRay (y : LongCantor) :
    toLex (y.ord, icoZero) ≤ toLongRay y := by
  by_cases h1 : cantorToUnit y.cantor < 1
  · simp only [toLongRay, h1, ↓reduceDIte]
    exact toLex_le_toLex'.mpr ⟨le_rfl, fun _ ↦ cantorToUnit_nonneg y.cantor⟩
  · simp only [toLongRay, h1, ↓reduceDIte]
    exact (toLex_lt_toLex.mpr (Or.inl (Order.lt_succ y.ord))).le

theorem continuous_toLongRay : Continuous toLongRay := by
  rw [OrderTopology.topology_eq_generate_intervals (α := LongRay), continuous_generateFrom_iff]
  rintro _ ⟨q, rfl | rfl⟩
  · obtain ⟨⟨α, t⟩, rfl⟩ := toLex.surjective q
    intro y hy
    change toLex (α, t) < toLongRay y at hy
    by_cases h1 : cantorToUnit y.cantor < 1
    · simp only [toLongRay, h1, ↓reduceDIte] at hy
      rcases toLex_lt_toLex.mp hy with hαγ | ⟨rfl, htc⟩
      · refine ⟨⟨univ, isOpen_univ, mem_univ _, fun c _ ↦ ?_⟩, fun _ _ ↦ ?_⟩
        · exact (toLex_lt_toLex.mpr (Or.inl hαγ) :
            toLex (α, t) < toLex (y.ord, icoZero)).trans_le (toLex_le_toLongRay ⟨y.ord, c⟩)
        · exact ⟨α, hαγ, fun γ hαγ' _ c ↦
            (toLex_lt_toLex.mpr (Or.inl hαγ') :
              toLex (α, t) < toLex (γ, icoZero)).trans_le (toLex_le_toLongRay ⟨γ, c⟩)⟩
      · have hgt : (t : ℝ) < cantorToUnit y.cantor := htc
        refine ⟨⟨cantorToUnit ⁻¹' Ioi (t : ℝ), isOpen_Ioi.preimage continuous_cantorToUnit, hgt,
          fun c hc ↦ ?_⟩, fun hbot _ ↦ ?_⟩
        · by_cases hc1 : cantorToUnit c < 1
          · simp only [mem_preimage, mem_Ioi, toLongRay, hc1, ↓reduceDIte]
            exact toLex_lt_toLex.mpr (Or.inr ⟨rfl, hc⟩)
          · simp only [mem_preimage, mem_Ioi, toLongRay, hc1, ↓reduceDIte]
            exact toLex_lt_toLex.mpr (Or.inl (Order.lt_succ y.ord))
        · exfalso
          rw [hbot, cantorToUnit_bot] at hgt
          linarith [t.property.1]
    · simp only [toLongRay, h1, ↓reduceDIte] at hy
      have hαle : α ≤ y.ord := by
        rcases toLex_lt_toLex.mp hy with hlt | ⟨_, hlt⟩
        · exact Order.le_of_lt_succ hlt
        · exact (not_lt_of_ge t.property.1 hlt).elim
      have hcne : y.cantor ≠ cantorBot := fun hbot ↦ by
        apply h1; rw [hbot, cantorToUnit_bot]; exact zero_lt_one
      have hgt : (t : ℝ) < cantorToUnit y.cantor :=
        lt_of_lt_of_le t.property.2 (le_of_not_gt h1)
      refine ⟨⟨cantorToUnit ⁻¹' Ioi (t : ℝ), isOpen_Ioi.preimage continuous_cantorToUnit, hgt,
        fun c hc ↦ ?_⟩, fun hbot _ ↦ (hcne hbot).elim⟩
      rcases lt_or_eq_of_le hαle with hαγ | rfl
      · exact (toLex_lt_toLex.mpr (Or.inl hαγ)).trans_le (toLex_le_toLongRay ⟨y.ord, c⟩)
      · by_cases hc1 : cantorToUnit c < 1
        · simp only [mem_preimage, mem_Ioi, toLongRay, hc1, ↓reduceDIte]
          exact toLex_lt_toLex.mpr (Or.inr ⟨rfl, hc⟩)
        · simp only [mem_preimage, mem_Ioi, toLongRay, hc1, ↓reduceDIte]
          exact toLex_lt_toLex.mpr (Or.inl (Order.lt_succ y.ord))
  · obtain ⟨⟨α, t⟩, rfl⟩ := toLex.surjective q
    intro y hy
    change toLongRay y < toLex (α, t) at hy
    by_cases h1 : cantorToUnit y.cantor < 1
    · simp only [toLongRay, h1, ↓reduceDIte] at hy
      rcases toLex_lt_toLex.mp hy with hγα | ⟨rfl, hct⟩
      · refine ⟨⟨cantorToUnit ⁻¹' Iio (1 : ℝ), isOpen_Iio.preimage continuous_cantorToUnit, h1,
          fun c hc ↦ ?_⟩, fun _ hpos ↦ ⟨⊥, hpos, fun γ _ hγy c ↦ ?_⟩⟩
        · have hc' : cantorToUnit c < 1 := hc
          simp only [mem_preimage, mem_Iio, toLongRay, hc', ↓reduceDIte]
          exact toLex_lt_toLex.mpr (Or.inl hγα)
        · exact (toLongRay_le_succ ⟨γ, c⟩).trans_lt
            (toLex_lt_toLex.mpr (Or.inl (lt_of_le_of_lt (Order.succ_le_of_lt hγy) hγα)))
      · have hlt : cantorToUnit y.cantor < (t : ℝ) := hct
        have htpos : (0 : ℝ) < (t : ℝ) := (cantorToUnit_nonneg y.cantor).trans_lt hlt
        refine ⟨⟨cantorToUnit ⁻¹' Iio (t : ℝ), isOpen_Iio.preimage continuous_cantorToUnit, hlt,
          fun c hc ↦ ?_⟩, fun _ hpos ↦ ⟨⊥, hpos, fun γ _ hγy c ↦ ?_⟩⟩
        · have hc1 : cantorToUnit c < 1 := lt_trans hc t.property.2
          simp only [mem_preimage, mem_Iio, toLongRay, hc1, ↓reduceDIte]
          exact toLex_lt_toLex.mpr (Or.inr ⟨rfl, hc⟩)
        · refine (toLongRay_le_succ ⟨γ, c⟩).trans_lt ?_
          rcases lt_or_eq_of_le (Order.succ_le_of_lt hγy) with hlt' | heq'
          · exact toLex_lt_toLex.mpr (Or.inl hlt')
          · exact toLex_lt_toLex.mpr (Or.inr ⟨heq', htpos⟩)
    · simp only [toLongRay, h1, ↓reduceDIte] at hy
      have hcne : y.cantor ≠ cantorBot := fun hbot ↦ by
        apply h1; rw [hbot, cantorToUnit_bot]; exact zero_lt_one
      refine ⟨⟨univ, isOpen_univ, mem_univ _, fun c _ ↦ ?_⟩, fun hbot _ ↦ (hcne hbot).elim⟩
      exact (toLongRay_le_succ ⟨y.ord, c⟩).trans_lt hy

theorem exists_in_slab_toLongRay (q : LongRay) :
    ∃ y : LongCantor, y.ord = (ofLex q).1 ∧ toLongRay y = q := by
  obtain ⟨⟨α, t⟩, rfl⟩ := toLex.surjective q
  obtain ⟨c, hc⟩ : (t : ℝ) ∈ range cantorToUnit :=
    range_cantorToUnit.symm ▸ ⟨t.property.1, t.property.2.le⟩
  refine ⟨⟨α, c⟩, rfl, ?_⟩
  have h1 : cantorToUnit c < 1 := hc ▸ t.property.2
  simp only [toLongRay, h1, ↓reduceDIte]
  exact congrArg toLex (Prod.ext rfl (Subtype.ext hc))

end LongCantor

/-! ### Fibre space `LongFiberSpace` -/

/-- `(ℕ → Bool) × LongCantor` with the Cantor-fibre topology over `LongRay`. -/
structure LongFiberSpace : Type where
  /-- Horizontal Cantor coordinate. -/
  fst : ℕ → Bool
  /-- Vertical `LongCantor` coordinate. -/
  snd : LongCantor

namespace LongFiberSpace

/-- Topology on `LongFiberSpace`. -/
instance instTopologicalSpace : TopologicalSpace LongFiberSpace where
  IsOpen U :=
    ∀ p ∈ U,
      ∃ (A : Set (ℕ → Bool)) (B : Set LongCantor) (J : Set LongRay),
        IsOpen A ∧ p.fst ∈ A ∧
        IsOpen B ∧ p.snd ∈ B ∧
        IsOpen J ∧ LongCantor.toLongRay p.snd ∈ J ∧
        (∀ y' ∈ B, (⟨p.fst, y'⟩ : LongFiberSpace) ∈ U) ∧
        (∀ x' ∈ A, x' ≠ p.fst → ∀ y' : LongCantor,
          LongCantor.toLongRay y' ∈ J → (⟨x', y'⟩ : LongFiberSpace) ∈ U)
  isOpen_univ _ _ :=
    ⟨univ, univ, univ, isOpen_univ, mem_univ _, isOpen_univ, mem_univ _, isOpen_univ, mem_univ _,
      fun _ _ ↦ mem_univ _, fun _ _ _ _ _ ↦ mem_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ p hp := by
    obtain ⟨A₁, B₁, J₁, hA₁o, hpA₁, hB₁o, hpB₁, hJ₁o, hpJ₁, hV₁, hH₁⟩ := h₁ p hp.1
    obtain ⟨A₂, B₂, J₂, hA₂o, hpA₂, hB₂o, hpB₂, hJ₂o, hpJ₂, hV₂, hH₂⟩ := h₂ p hp.2
    exact ⟨A₁ ∩ A₂, B₁ ∩ B₂, J₁ ∩ J₂,
      hA₁o.inter hA₂o, ⟨hpA₁, hpA₂⟩,
      hB₁o.inter hB₂o, ⟨hpB₁, hpB₂⟩,
      hJ₁o.inter hJ₂o, ⟨hpJ₁, hpJ₂⟩,
      fun y' hy' ↦ ⟨hV₁ y' hy'.1, hV₂ y' hy'.2⟩,
      fun x' hx' hne y' hy' ↦ ⟨hH₁ x' hx'.1 hne y' hy'.1, hH₂ x' hx'.2 hne y' hy'.2⟩⟩
  isOpen_sUnion S hS p hp := by
    obtain ⟨U, hUS, hpU⟩ := hp
    obtain ⟨A, B, J, hAo, hpA, hBo, hpB, hJo, hpJ, hV, hH⟩ := hS U hUS p hpU
    exact ⟨A, B, J, hAo, hpA, hBo, hpB, hJo, hpJ,
      fun y' hy' ↦ ⟨U, hUS, hV y' hy'⟩,
      fun x' hx' hne y' hy' ↦ ⟨U, hUS, hH x' hx' hne y' hy'⟩⟩

theorem continuous_ofProd :
    Continuous (fun p : (ℕ → Bool) × LongCantor ↦ (⟨p.1, p.2⟩ : LongFiberSpace)) := by
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  obtain ⟨A, B, J, hAo, hpA, hBo, hpB, hJo, hpJ, hV, hH⟩ := hUo ⟨p.1, p.2⟩ hp
  refine ⟨A ×ˢ (B ∩ LongCantor.toLongRay ⁻¹' J), ?_,
    hAo.prod (hBo.inter (hJo.preimage LongCantor.continuous_toLongRay)), ⟨hpA, hpB, hpJ⟩⟩
  rintro ⟨x', y'⟩ ⟨hx'A, hy'B, hy'J⟩
  by_cases hxx : x' = p.1
  · subst hxx; exact hV y' hy'B
  · exact hH x' hx'A hxx y' hy'J

theorem continuous_fst : Continuous (fun p : LongFiberSpace ↦ p.fst) := by
  rw [continuous_def]
  intro A hAo p hpA
  exact ⟨A, univ, univ, hAo, hpA, isOpen_univ, mem_univ _, isOpen_univ, mem_univ _,
    fun _ _ ↦ hpA, fun _ hx' _ _ _ ↦ hx'⟩

theorem continuous_height : Continuous (fun p : LongFiberSpace ↦ LongCantor.toLongRay p.snd) := by
  rw [continuous_def]
  intro J hJo p hpJ
  exact ⟨univ, LongCantor.toLongRay ⁻¹' J, J, isOpen_univ, mem_univ _,
    hJo.preimage LongCantor.continuous_toLongRay, hpJ, hJo, hpJ,
    fun _ hy' ↦ hy', fun _ _ _ _ hy' ↦ hy'⟩

private theorem isOpen_slice_imp (x : ℕ → Bool) {B : Set LongCantor} (hBo : IsOpen B) :
    IsOpen {p : LongFiberSpace | p.fst = x → p.snd ∈ B} := by
  intro p hp
  by_cases hpx : p.fst = x
  · subst hpx
    exact ⟨univ, B, univ, isOpen_univ, mem_univ _, hBo, hp rfl, isOpen_univ, mem_univ _,
      fun _ hy' _ ↦ hy', fun _ _ hne _ _ hEq ↦ (hne hEq).elim⟩
  · exact ⟨{x}ᶜ, univ, univ, isClosed_singleton.isOpen_compl, hpx, isOpen_univ, mem_univ _,
      isOpen_univ, mem_univ _, fun _ _ hEq ↦ (hpx hEq).elim,
      fun _ hx' _ _ _ hEq ↦ (hx' hEq).elim⟩

private theorem isEmbedding_vertical (x : ℕ → Bool) :
    IsEmbedding (fun y : LongCantor ↦ (⟨x, y⟩ : LongFiberSpace)) := by
  refine IsEmbedding.mk (isInducing_iff_nhds.mpr fun y ↦ le_antisymm ?_ ?_)
    fun _ _ h ↦ by cases h; rfl
  · exact (continuous_ofProd.comp
      (continuous_const.prodMk continuous_id)).continuousAt.tendsto.le_comap
  · intro s hs
    obtain ⟨B, hBs, hBo, hyB⟩ := mem_nhds_iff.mp hs
    exact Filter.mem_comap.mpr ⟨{p : LongFiberSpace | p.fst = x → p.snd ∈ B},
      (isOpen_slice_imp x hBo).mem_nhds (fun _ ↦ hyB), fun y' hy' ↦ hBs (hy' rfl)⟩

theorem totallyDisconnectedSpace : TotallyDisconnectedSpace LongFiberSpace := by
  refine ⟨fun S _ hS p hp q hq ↦ ?_⟩
  have hfst : p.fst = q.fst :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hS.image _ continuous_fst.continuousOn) ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
  have hsub : S ⊆ range (fun y : LongCantor ↦ (⟨p.fst, y⟩ : LongFiberSpace)) := fun r hr ↦ by
    have hrfst : r.fst = p.fst :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        (hS.image _ continuous_fst.continuousOn) ⟨r, hr, rfl⟩ ⟨p, hp, rfl⟩
    exact ⟨r.snd, by cases r; exact congrArg (LongFiberSpace.mk · _) hrfst.symm⟩
  have hpre : IsPreconnected ((fun y : LongCantor ↦ (⟨p.fst, y⟩ : LongFiberSpace)) ⁻¹' S) :=
    isPreconnected_preimage_of_isInducing (isEmbedding_vertical p.fst).isInducing hS hsub
  have hsnd : p.snd = q.snd :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hp
      (by cases q with | mk q1 q2 => dsimp at hfst ⊢; rw [hfst]; exact hq)
  cases p; cases q; congr

private theorem cantor_exists_ne_of_isOpen {W : Set (ℕ → Bool)} (hWo : IsOpen W)
    {c : ℕ → Bool} (hcW : c ∈ W) : ∃ c' ∈ W, c' ≠ c := by
  obtain ⟨I, U, hUo, hsub⟩ := isOpen_pi_iff.mp hWo c hcW
  let N : ℕ := I.sup id + 1
  have hN : N ∉ I := fun h ↦ by
    have : N ≤ I.sup id := Finset.le_sup (f := id) h
    omega
  let c' : ℕ → Bool := Function.update c N (!c N)
  refine ⟨c', hsub ?_, fun h ↦ ?_⟩
  · intro i hi
    have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
    simpa [c', hiN] using (hUo i hi).2
  · have := congrFun h N
    simp [c'] at this

theorem not_disjoint_open_of_height_eq {x : ℕ → Bool} {y₁ y₂ : LongCantor}
    (heq : LongCantor.toLongRay y₁ = LongCantor.toLongRay y₂) {U₁ U₂ : Set LongFiberSpace}
    (h₁ : IsOpen U₁) (h₂ : IsOpen U₂) (hp₁ : (⟨x, y₁⟩ : LongFiberSpace) ∈ U₁)
    (hp₂ : (⟨x, y₂⟩ : LongFiberSpace) ∈ U₂) : (U₁ ∩ U₂).Nonempty := by
  obtain ⟨A₁, _, J₁, hA₁o, hxA₁, _, _, hJ₁o, hyJ₁, _, hH₁⟩ := h₁ ⟨x, y₁⟩ hp₁
  obtain ⟨A₂, _, J₂, hA₂o, hxA₂, _, _, hJ₂o, hyJ₂, _, hH₂⟩ := h₂ ⟨x, y₂⟩ hp₂
  obtain ⟨x', hx'A, hx'ne⟩ := cantor_exists_ne_of_isOpen (hA₁o.inter hA₂o) ⟨hxA₁, hxA₂⟩
  exact ⟨⟨x', y₁⟩, hH₁ x' hx'A.1 hx'ne y₁ hyJ₁, hH₂ x' hx'A.2 hx'ne y₁ (heq ▸ hyJ₂)⟩

end LongFiberSpace

/-! ### The quotient `LongDispersionCone` -/

/-- Equivalence relation on `LongFiberSpace` identifying all points of height `⊥`. -/
def longDispersionSetoid : Setoid LongFiberSpace where
  r p q := p = q ∨ (LongCantor.toLongRay p.snd = ⊥ ∧ LongCantor.toLongRay q.snd = ⊥)
  iseqv := ⟨fun _ ↦ Or.inl rfl,
    fun h ↦ h.elim (fun h ↦ Or.inl h.symm) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h2, h1⟩),
    fun h1 h2 ↦ by
      rcases h1 with rfl | ⟨ha, hb⟩
      · exact h2
      · rcases h2 with rfl | ⟨_, hc⟩
        · exact Or.inr ⟨ha, hb⟩
        · exact Or.inr ⟨ha, hc⟩⟩

/-- The quotient of `LongFiberSpace` collapsing the height-`⊥` fibre to a single apex. -/
def LongDispersionCone : Type := Quotient longDispersionSetoid

namespace LongDispersionCone

instance instTopologicalSpace : TopologicalSpace LongDispersionCone :=
  instTopologicalSpaceQuotient

/-- Quotient map `LongFiberSpace → LongDispersionCone`. -/
def mk : LongFiberSpace → LongDispersionCone := Quotient.mk longDispersionSetoid

/-- The apex, of height `⊥`. -/
def apex : LongDispersionCone := mk ⟨cantorBot, ⟨⊥, cantorBot⟩⟩

instance instNonempty : Nonempty LongDispersionCone := ⟨apex⟩

theorem continuous_mk : Continuous mk := continuous_quotient_mk'

/-- The height map `LongDispersionCone → LongRay`. -/
def height : LongDispersionCone → LongRay :=
  Quotient.lift (fun p : LongFiberSpace ↦ LongCantor.toLongRay p.snd) fun _ _ h ↦ by
    rcases h with rfl | ⟨h1, h2⟩
    · rfl
    · exact h1.trans h2.symm

theorem height_mk (p : LongFiberSpace) : height (mk p) = LongCantor.toLongRay p.snd := rfl

theorem height_apex : height apex = ⊥ :=
  LongCantor.toLongRay_eq_bot_iff.mpr rfl

theorem continuous_height : Continuous height :=
  continuous_quot_lift _ LongFiberSpace.continuous_height

theorem mk_eq_apex_iff (p : LongFiberSpace) : mk p = apex ↔ LongCantor.toLongRay p.snd = ⊥ := by
  constructor
  · intro h
    have := congrArg height h
    simpa [height_mk, height_apex] using this
  · intro hp
    exact Quotient.sound (Or.inr ⟨hp, LongCantor.toLongRay_eq_bot_iff.mpr rfl⟩)

private theorem isOpen_mk_image_of_not_apex {U : Set LongFiberSpace} (hUo : IsOpen U)
    (hU : ∀ p ∈ U, LongCantor.toLongRay p.snd ≠ ⊥) : IsOpen (mk '' U) := by
  change IsOpen (mk ⁻¹' (mk '' U))
  have heq : mk ⁻¹' (mk '' U) = U := by
    ext p
    constructor
    · rintro ⟨q, hqU, hqp⟩
      rcases Quotient.exact hqp with rfl | ⟨hq0, _⟩
      · exact hqU
      · exact (hU q hqU hq0).elim
    · exact fun hp ↦ ⟨p, hp, rfl⟩
  rw [heq]
  exact hUo

/-- The complement of `apex` is totally disconnected. -/
theorem isTotallyDisconnected_compl_apex :
    IsTotallyDisconnected ({apex}ᶜ : Set LongDispersionCone) := by
  intro s hs hsc a ha b hb
  obtain ⟨pa, rfl⟩ := Quotient.exists_rep a
  obtain ⟨pb, rfl⟩ := Quotient.exists_rep b
  let t : Set LongFiberSpace := mk ⁻¹' s
  have ht_pre : IsPreconnected t := by
    intro U V hUo hVo hcov ⟨x, hxt, hxU⟩ ⟨y, hyt, hyV⟩
    let U' := U ∩ {p | LongCantor.toLongRay p.snd ≠ ⊥}
    let V' := V ∩ {p | LongCantor.toLongRay p.snd ≠ ⊥}
    have hne0 : IsOpen {p : LongFiberSpace | LongCantor.toLongRay p.snd ≠ ⊥} :=
      isClosed_singleton.isOpen_compl.preimage LongFiberSpace.continuous_height
    have hU'o : IsOpen (mk '' U') :=
      isOpen_mk_image_of_not_apex (hUo.inter hne0) fun _ hp ↦ hp.2
    have hV'o : IsOpen (mk '' V') :=
      isOpen_mk_image_of_not_apex (hVo.inter hne0) fun _ hp ↦ hp.2
    have hcov' : s ⊆ mk '' U' ∪ mk '' V' := by
      intro q hqs
      obtain ⟨p, rfl⟩ := Quotient.exists_rep q
      have hp0 : LongCantor.toLongRay p.snd ≠ ⊥ := fun h ↦ hs hqs ((mk_eq_apex_iff p).mpr h)
      rcases hcov hqs with hpU | hpV
      · exact Or.inl ⟨p, ⟨hpU, hp0⟩, rfl⟩
      · exact Or.inr ⟨p, ⟨hpV, hp0⟩, rfl⟩
    have hx0 : LongCantor.toLongRay x.snd ≠ ⊥ := fun h ↦ hs hxt ((mk_eq_apex_iff x).mpr h)
    have hy0 : LongCantor.toLongRay y.snd ≠ ⊥ := fun h ↦ hs hyt ((mk_eq_apex_iff y).mpr h)
    obtain ⟨q, hqs, ⟨p₁, ⟨hp₁U, _⟩, rfl⟩, ⟨p₂, ⟨hp₂V, hp₂0⟩, hp21⟩⟩ :=
      hsc _ _ hU'o hV'o hcov' ⟨mk x, hxt, ⟨x, ⟨hxU, hx0⟩, rfl⟩⟩ ⟨mk y, hyt, ⟨y, ⟨hyV, hy0⟩, rfl⟩⟩
    have hpeq : p₂ = p₁ := by
      rcases Quotient.exact hp21 with rfl | ⟨h0, _⟩
      · rfl
      · exact (hp₂0 h0).elim
    exact ⟨p₁, hqs, hp₁U, hpeq ▸ hp₂V⟩
  have hpeq : pa = pb :=
    LongFiberSpace.totallyDisconnectedSpace.isTotallyDisconnected_univ t (subset_univ _) ht_pre
      ha hb
  exact congrArg mk hpeq

private theorem fiber_bot_of_open_cover {U₁ U₂ : Set LongFiberSpace} (h₁ : IsOpen U₁)
    (h₂ : IsOpen U₂) (hd : Disjoint U₁ U₂) (hcov : ∀ p : LongFiberSpace, p ∈ U₁ ∪ U₂)
    {x : ℕ → Bool} {y : LongCantor} (hxy : (⟨x, y⟩ : LongFiberSpace) ∈ U₁) :
    (⟨x, ⟨⊥, cantorBot⟩⟩ : LongFiberSpace) ∈ U₁ := by
  let α : OmegaOne := y.ord
  let ι : LongCantor → LongFiberSpace := fun z ↦ ⟨x, z⟩
  have hι : Continuous ι :=
    LongFiberSpace.continuous_ofProd.comp (continuous_const.prodMk continuous_id)
  let T : Set LongCantor := {z | z.ord ≤ α}
  have hyT : y ∈ T := show y.ord ≤ α from le_rfl
  have hTcomp : IsCompact T := LongCantor.isCompact_slab α
  have hTclosed : IsClosed T := (LongCantor.isClopen_slab α).isClosed
  have hS : ∀ {V W : Set LongFiberSpace}, IsOpen W → Disjoint V W →
      (∀ z ∈ T, ι z ∈ V ∪ W) → IsClosed (T ∩ ι ⁻¹' V) := fun {V W} hW hVW hTVW ↦ by
    have heq : T ∩ ι ⁻¹' V = T ∩ (ι ⁻¹' W)ᶜ := by
      ext z
      exact ⟨fun ⟨hz, h1⟩ ↦ ⟨hz, fun h2 ↦ hVW.ne_of_mem h1 h2 rfl⟩,
        fun ⟨hz, h2⟩ ↦ ⟨hz, (hTVW z hz).resolve_right h2⟩⟩
    rw [heq]
    exact hTclosed.inter (hW.preimage hι).isClosed_compl
  have hS₁ : IsClosed (T ∩ ι ⁻¹' U₁) := hS h₂ hd fun z _ ↦ hcov _
  have hS₂ : IsClosed (T ∩ ι ⁻¹' U₂) := hS h₁ hd.symm fun z _ ↦ (hcov _).symm
  have hK₁ : IsClosed (LongCantor.toLongRay '' (T ∩ ι ⁻¹' U₁)) :=
    ((hTcomp.of_isClosed_subset hS₁ inter_subset_left).image
      LongCantor.continuous_toLongRay).isClosed
  have hK₂ : IsClosed (LongCantor.toLongRay '' (T ∩ ι ⁻¹' U₂)) :=
    ((hTcomp.of_isClosed_subset hS₂ inter_subset_left).image
      LongCantor.continuous_toLongRay).isClosed
  have hsep : ∀ y₁ ∈ T ∩ ι ⁻¹' U₁, ∀ y₂ ∈ T ∩ ι ⁻¹' U₂,
      LongCantor.toLongRay y₁ ≠ LongCantor.toLongRay y₂ := fun y₁ hy₁ y₂ hy₂ heq ↦ by
    obtain ⟨p, hp1, hp2⟩ :=
      LongFiberSpace.not_disjoint_open_of_height_eq heq h₁ h₂ hy₁.2 hy₂.2
    exact hd.ne_of_mem hp1 hp2 rfl
  let q : LongRay := LongCantor.toLongRay y
  have hcovI : Icc (⊥ : LongRay) q ⊆
      LongCantor.toLongRay '' (T ∩ ι ⁻¹' U₁) ∪ LongCantor.toLongRay '' (T ∩ ι ⁻¹' U₂) := by
    intro r hr
    by_cases hrq : r = q
    · subst hrq
      rcases hcov (ι y) with h1 | h2
      · exact Or.inl ⟨y, ⟨hyT, h1⟩, rfl⟩
      · exact Or.inr ⟨y, ⟨hyT, h2⟩, rfl⟩
    · obtain ⟨z, hzord, hzr⟩ := LongCantor.exists_in_slab_toLongRay r
      have hzT : z ∈ T := by
        change z.ord ≤ α
        rw [hzord]
        obtain ⟨⟨r1, r2⟩, rfl⟩ := toLex.surjective r
        change r1 ≤ α
        by_cases h1 : cantorToUnit y.cantor < 1
        · have hle : toLex (r1, r2) ≤
              toLex (α, ⟨cantorToUnit y.cantor, cantorToUnit_nonneg y.cantor, h1⟩) := by
            simpa [q, LongCantor.toLongRay, h1] using hr.2
          exact (toLex_le_toLex'.mp hle).1
        · have hlt : toLex (r1, r2) < toLex (Order.succ α, icoZero) := by
            have hle : toLex (r1, r2) ≤ toLex (Order.succ α, icoZero) := by
              simpa [q, LongCantor.toLongRay, h1] using hr.2
            exact lt_of_le_of_ne hle (by simpa [q, LongCantor.toLongRay, h1] using hrq)
          rcases toLex_lt_toLex.mp hlt with h1' | ⟨_, h2'⟩
          · exact Order.le_of_lt_succ h1'
          · exact (not_lt_of_ge r2.property.1 h2').elim
      rcases hcov (ι z) with h1 | h2
      · exact Or.inl ⟨z, ⟨hzT, h1⟩, hzr⟩
      · exact Or.inr ⟨z, ⟨hzT, h2⟩, hzr⟩
  have hdisj : Icc (⊥ : LongRay) q ∩
      (LongCantor.toLongRay '' (T ∩ ι ⁻¹' U₁) ∩ LongCantor.toLongRay '' (T ∩ ι ⁻¹' U₂)) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr ?_
    rintro r ⟨_, ⟨y₁, hy₁, rfl⟩, ⟨y₂, hy₂, heq⟩⟩
    exact hsep y₁ hy₁ y₂ hy₂ heq.symm
  rcases isPreconnected_iff_subset_of_disjoint_closed.mp isPreconnected_Icc _ _ hK₁ hK₂ hcovI
      hdisj with hsub | hsub
  · obtain ⟨z, hz, hz0⟩ := hsub (left_mem_Icc.mpr bot_le)
    rw [LongCantor.toLongRay_eq_bot_iff.mp hz0] at hz
    exact hz.2
  · exfalso
    obtain ⟨y₂, hy₂, heq⟩ := hsub (right_mem_Icc.mpr bot_le)
    exact hsep y ⟨hyT, hxy⟩ y₂ hy₂ heq.symm

/-- `LongDispersionCone` is connected. -/
theorem preconnectedSpace : PreconnectedSpace LongDispersionCone := by
  refine preconnectedSpace_iff_clopen.mpr fun U hU ↦ ?_
  have h1 : IsOpen (mk ⁻¹' U) := hU.isOpen.preimage continuous_mk
  have h2 : IsOpen (mk ⁻¹' Uᶜ) := hU.isClosed.isOpen_compl.preimage continuous_mk
  have hd : Disjoint (mk ⁻¹' U) (mk ⁻¹' Uᶜ) := disjoint_compl_right.preimage mk
  by_cases ha : apex ∈ U
  · right
    refine eq_univ_of_forall fun q ↦ ?_
    by_contra hq
    obtain ⟨p, rfl⟩ := Quotient.exists_rep q
    have hbot := fiber_bot_of_open_cover h2 h1 hd.symm (fun r ↦ (em (mk r ∈ U)).symm) hq
    have hmem : apex ∈ Uᶜ := by
      have : mk ⟨p.fst, ⟨⊥, cantorBot⟩⟩ = apex :=
        (mk_eq_apex_iff _).mpr (LongCantor.toLongRay_eq_bot_iff.mpr rfl)
      exact this ▸ hbot
    exact hmem ha
  · left
    refine eq_empty_iff_forall_notMem.mpr fun q hq ↦ ?_
    obtain ⟨p, rfl⟩ := Quotient.exists_rep q
    have hbot := fiber_bot_of_open_cover h1 h2 hd (fun r ↦ em (mk r ∈ U)) hq
    have hmem : apex ∈ U := by
      have : mk ⟨p.fst, ⟨⊥, cantorBot⟩⟩ = apex :=
        (mk_eq_apex_iff _).mpr (LongCantor.toLongRay_eq_bot_iff.mpr rfl)
      exact this ▸ hbot
    exact ha hmem

/-- `LongDispersionCone` has a dispersion point (`apex`). -/
theorem hasDispersionPoint : HasDispersionPoint LongDispersionCone where
  toPreconnectedSpace := preconnectedSpace
  exists_point := ⟨apex, isTotallyDisconnected_compl_apex⟩

/-- Each initial slab `mk '' (univ ×ˢ {y | y.ord ≤ α})` is compact. -/
theorem isCompact_slab (α : OmegaOne) :
    IsCompact (mk '' ((fun p : (ℕ → Bool) × LongCantor ↦ (⟨p.1, p.2⟩ : LongFiberSpace)) ''
      ((univ : Set (ℕ → Bool)) ×ˢ {y : LongCantor | y.ord ≤ α}))) :=
  ((isCompact_univ.prod (LongCantor.isCompact_slab α)).image
    LongFiberSpace.continuous_ofProd).image continuous_mk

/-- Every point of height `≤ (α, 0)` lies in the `α`-th compact slab. -/
private theorem mem_slab_of_height_le {α : OmegaOne} {q : LongDispersionCone}
    (hq : height q ≤ toLex (α, icoZero)) :
    q ∈ mk '' ((fun p : (ℕ → Bool) × LongCantor ↦ (⟨p.1, p.2⟩ : LongFiberSpace)) ''
      ((univ : Set (ℕ → Bool)) ×ˢ {y : LongCantor | y.ord ≤ α})) := by
  obtain ⟨p, rfl⟩ := Quotient.exists_rep q
  have hpord : p.snd.ord ≤ α := by
    have hle : toLex (p.snd.ord, icoZero) ≤ toLex (α, icoZero) :=
      (LongCantor.toLex_le_toLongRay p.snd).trans hq
    exact (toLex_le_toLex'.mp hle).1
  exact ⟨p, ⟨(p.fst, p.snd), ⟨trivial, hpord⟩, rfl⟩, rfl⟩

/-- `LongDispersionCone` is locally relatively compact. -/
theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace LongDispersionCone := by
  refine ⟨fun q ↦ ?_⟩
  let α : OmegaOne := Order.succ (ofLex (height q)).1
  let U : Set LongDispersionCone := {r | height r < toLex (α, icoZero)}
  have hUo : IsOpen U := isOpen_Iio.preimage continuous_height
  have hqU : q ∈ U := LongRay.lt_toLex_succ (height q)
  have hcl : closure U ⊆ {r | height r ≤ toLex (α, icoZero)} :=
    closure_minimal (fun _ (hr : height _ < toLex (α, icoZero)) ↦ le_of_lt hr)
      (isClosed_Iic.preimage continuous_height)
  refine ⟨U, hUo, hqU, (isCompact_slab α).of_isClosed_subset isClosed_closure
    (hcl.trans fun _ hr ↦ mem_slab_of_height_le hr)⟩

/-- `LongDispersionCone` is countably compact. -/
theorem countablyCompactSpace : CountablyCompactSpace LongDispersionCone := by
  refine ⟨isCountablyCompact_iff_seq_clusterPt.mpr fun u _ ↦ ?_⟩
  obtain ⟨α, hα⟩ :=
    OmegaOne.bddAbove_of_countable (countable_range fun n ↦ (ofLex (height (u n))).1)
  have hsub : ∀ n, u n ∈ mk '' ((fun p : (ℕ → Bool) × LongCantor ↦
      (⟨p.1, p.2⟩ : LongFiberSpace)) ''
      ((univ : Set (ℕ → Bool)) ×ˢ {y : LongCantor | y.ord ≤ Order.succ α})) := fun n ↦ by
    refine mem_slab_of_height_le ?_
    have hle : (ofLex (height (u n))).1 ≤ α := hα ⟨n, rfl⟩
    exact (LongRay.lt_toLex_succ (height (u n))).le.trans
      (toLex_le_toLex'.mpr ⟨Order.succ_le_succ hle, fun _ ↦ le_rfl⟩)
  have hle : map u atTop ≤ 𝓟 (mk '' ((fun p : (ℕ → Bool) × LongCantor ↦
      (⟨p.1, p.2⟩ : LongFiberSpace)) ''
      ((univ : Set (ℕ → Bool)) ×ˢ {y : LongCantor | y.ord ≤ Order.succ α}))) :=
    tendsto_principal.mpr (Eventually.of_forall hsub)
  obtain ⟨q, _, hq⟩ := (isCompact_slab (Order.succ α)) hle
  exact ⟨q, mem_univ q, hq⟩

/-- `LongDispersionCone` is not compact. -/
theorem not_compactSpace : ¬CompactSpace LongDispersionCone := by
  intro hc
  let U : OmegaOne → Set LongDispersionCone := fun α ↦ {r | height r < toLex (α, icoZero)}
  have hUo : ∀ α, IsOpen (U α) := fun _ ↦ isOpen_Iio.preimage continuous_height
  have hcov : (univ : Set LongDispersionCone) ⊆ ⋃ α, U α := fun q _ ↦
    mem_iUnion.mpr ⟨Order.succ (ofLex (height q)).1, LongRay.lt_toLex_succ (height q)⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U hUo hcov
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable s.countable_toSet
  let q : LongDispersionCone := mk ⟨cantorBot, ⟨α, cantorBot⟩⟩
  obtain ⟨β, hβs, hqβ⟩ := mem_iUnion₂.mp (hs (mem_univ q))
  have hβle : β ≤ α := hα hβs
  have hge : toLex (α, icoZero) ≤ height q := LongCantor.toLex_le_toLongRay ⟨α, cantorBot⟩
  have hlt : toLex (α, icoZero) < toLex (β, icoZero) := lt_of_le_of_lt hge hqβ
  rcases toLex_lt_toLex.mp hlt with h1 | ⟨_, h2⟩
  · exact not_lt_of_ge hβle h1
  · exact lt_irrefl _ h2

end LongDispersionCone

end TopologyByExample
