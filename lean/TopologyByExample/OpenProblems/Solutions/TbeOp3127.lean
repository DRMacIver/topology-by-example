/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# TBE-OP-3127: Monotone Sokolov property of the `ω`-modification of `α + 1`

We prove `QagtPartQ2.TkachukOrdinalSuccOmegaModMonotonicallySokolov` (Tkachuk, *Sixteen years
of `C_p`-theory*, QAGT 35(1), Problem 54, p. 29): for every ordinal `α : Ordinal.{0}`, the
`ω`-modification `(Set.Iic α, omegaModTopology (Set.Iic α))` is monotonically Sokolov.

## Proof Overview

Let `X = Set.Iic α` with the order subspace topology, and `τ_ω = omegaModTopology X`.
For `lo : Option X` and `hi : X`, define the half-open/closed clopen interval
`ordInt lo hi`: `[0, hi]` when `lo = none` and `(c, hi]` when `lo = some c`.

1. **Local basis of `τ_ω` and `T35Space`:** Every point `p : X` is either isolated in `τ_ω`
   (which occurs when `p = 0`, `p` is a successor, or `p` has countable cofinality) or has
   uncountable cofinality, in which case every `τ_ω`-open neighborhood of `p` contains a clopen
   interval `ordInt (some γ) p` for some `γ < p`. Consequently `(X, τ_ω)` is Hausdorff and
   zero-dimensional, hence `T35Space`.
2. **Well-founded induction on `hi : X`:** For every interval `S = ordInt lo hi`, we construct
   ambient `τ_ω`-continuous retractions `r^S(ℱ)` preserving each `F ∈ ℱ` and a countable,
   monotone, `ω`-continuous range-superset operator `D^S(ℱ)` on countable `τ_ω`-closed families `ℱ`:
   - If `hi ∉ S`, `S = ∅` is trivial.
   - If `{hi}` is `τ_ω`-open:
     - `hi = 0` gives `S = {hi}` (trivial);
     - `hi = δ + 1` splits `S = ordInt lo δ ∪ {hi}`;
     - `hi` limit of countable cofinality splits `S` into `{hi}` plus a fixed countable family
       of disjoint `X`-clopen intervals below `hi` independent of `ℱ`.
   - If `{hi}` is not `τ_ω`-open: fix once for each `τ_ω`-closed `F ∌ hi` an ordinal `b F < hi`
     with `ordInt (some (b F)) hi ⊆ Fᶜ` (with `b F ≥ c` if `lo = some c`). For countable `ℱ`,
     enumerating `{F ∈ ℱ | hi ∉ F}` as `e` and taking running maxima `M j = max_{i ≤ j} b (e i)`
     partitions `S` into the `τ_ω`-open set `G = S ∩ ⋂ j, ordInt (some (b (e j))) hi` (retracted
     to `hi`) and pairwise disjoint `X`-clopen intervals `ordInt lo (M 0)`,
     `ordInt (some (M j)) (M (j + 1))` with endpoints drawn from `{lo} ∪ {some (b F)}` and `{b F}`.
     The union of `D` over all such endpoint pairs is countable, monotone, and `ω`-continuous.
3. Applying the induction to `S = ordInt none ⟨α, le_rfl⟩ = univ` with `N(ℱ) = { {c} | c ∈ D(ℱ) }`
   proves `IsMonotonicallySokolovSpace`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3127

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology Filter

section OrdinalIntervals

variable {α : Ordinal.{0}}

/-- Clopen interval `[0, hi]` (for `lo = none`) or `(c, hi]` (for `lo = some c`) in `Set.Iic α`. -/
def ordInt (lo : Option (Set.Iic α)) (hi : Set.Iic α) : Set (Set.Iic α) :=
  match lo with
  | none => {x | x ≤ hi}
  | some c => {x | c < x ∧ x ≤ hi}

lemma isClopen_Iic_sub (hi : Set.Iic α) : IsClopen {x : Set.Iic α | x ≤ hi} := by
  refine ⟨?_, ?_⟩
  · have heq : {x : Set.Iic α | x ≤ hi} = Subtype.val ⁻¹' Set.Iic hi.val := rfl
    rw [heq]
    exact isClosed_Iic.preimage continuous_subtypeVal
  · have heq : {x : Set.Iic α | x ≤ hi} = Subtype.val ⁻¹' Set.Iio (Order.succ hi.val) := by
      ext x
      exact (Order.lt_succ_iff (a := x.val) (b := hi.val)).symm
    rw [heq]
    exact isOpen_Iio.preimage continuous_subtypeVal

lemma isClopen_ordInt (lo : Option (Set.Iic α)) (hi : Set.Iic α) :
    IsClopen (ordInt lo hi) := by
  cases lo with
  | none => exact isClopen_Iic_sub hi
  | some c =>
    have heq : ordInt (some c) hi = {x : Set.Iic α | x ≤ hi} \ {x : Set.Iic α | x ≤ c} := by
      ext x
      simp only [ordInt, Set.mem_sdiff, mem_ofPred_eq, not_le]
      exact and_comm
    rw [heq]
    exact (isClopen_Iic_sub hi).diff (isClopen_Iic_sub c)

lemma omegaModTopology_le_sub :
    omegaModTopology (Set.Iic α) ≤ (inferInstance : TopologicalSpace (Set.Iic α)) := by
  intro U hU
  exact TopologicalSpace.isOpen_generateFrom_of_mem hU.isGδ

lemma isClopen_omega_iInter_ordInt {I : ℕ → Set (Set.Iic α)} (hI : ∀ n, IsClopen (I n)) :
    @IsClopen (Set.Iic α) (omegaModTopology (Set.Iic α)) (⋂ n, I n) := by
  refine ⟨?_, ?_⟩
  · have hc : IsClosed (⋂ n, I n) := isClosed_iInter fun n ↦ (hI n).isClosed
    exact (@isOpen_compl_iff (Set.Iic α) _ (omegaModTopology (Set.Iic α))).mp
      (omegaModTopology_le_sub _ hc.isOpen_compl)
  · exact TopologicalSpace.isOpen_generateFrom_of_mem
      (IsGδ.iInter_of_isOpen fun n ↦ (hI n).isOpen)

/-- Every open neighborhood of a limit ordinal `p : Set.Iic α` in the order topology contains
some interval `ordInt (some γ) p` with `γ < p`. -/
lemma exists_ordInt_subset_open_of_limit {p : Set.Iic α} (hp : Order.IsSuccLimit p.val)
    {U : Set (Set.Iic α)} (hUo : IsOpen U) (hpU : p ∈ U) :
    ∃ γ : Set.Iic α, γ < p ∧ ordInt (some γ) p ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨V, hVo, rfl⟩ := hUo
  have hVnhds : V ∈ 𝓝 p.val := hVo.mem_nhds hpU
  obtain ⟨a, b, ⟨ha, hb⟩, hIoo⟩ := (mem_nhds_iff_exists_Ioo_subset' ⟨0, hp.bot_lt⟩
    ⟨Order.succ p.val, Order.lt_succ p.val⟩).mp hVnhds
  let γ : Set.Iic α := ⟨a, le_of_lt (lt_of_lt_of_le ha p.prop)⟩
  refine ⟨γ, ha, fun x hx ↦ hIoo ⟨hx.1, lt_of_le_of_lt hx.2 hb⟩⟩

/-- Every `omegaModTopology`-open neighborhood of `p` contains a `G_δ` neighborhood of `p`. -/
lemma exists_isGδ_mem_subset_omegaOpen {U : Set (Set.Iic α)}
    (hU : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) U) {p : Set.Iic α} (hpU : p ∈ U) :
    ∃ G : Set (Set.Iic α), IsGδ G ∧ p ∈ G ∧ G ⊆ U := by
  induction hU with
  | basic s hs => exact ⟨s, hs, hpU, subset_rfl⟩
  | univ => exact ⟨univ, IsGδ.univ, trivial, subset_rfl⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨G₁, hG₁, hp₁, hsub₁⟩ := ihs hpU.1
    obtain ⟨G₂, hG₂, hp₂, hsub₂⟩ := iht hpU.2
    exact ⟨G₁ ∩ G₂, hG₁.inter hG₂, ⟨hp₁, hp₂⟩, inter_subset_inter hsub₁ hsub₂⟩
  | sUnion S _ ih =>
    obtain ⟨s, hsS, hps⟩ := hpU
    obtain ⟨G, hG, hpG, hsub⟩ := ih s hsS hps
    exact ⟨G, hG, hpG, subset_trans hsub (subset_sUnion_of_mem hsS)⟩

/-- If `p : Set.Iic α` is a limit ordinal and `{p}` is open in `omegaModTopology`, then `p` has
a monotone cofinal sequence `d : ℕ → Set.Iic α` strictly below `p`. -/
lemma exists_cofinal_seq_of_isOpen_singleton {p : Set.Iic α} (hp : Order.IsSuccLimit p.val)
    (hopen : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {p}) :
    ∃ c : ℕ → Set.Iic α, (∀ n, c n < p) ∧ Monotone c ∧ ∀ x : Set.Iic α, x < p → ∃ n, x ≤ c n := by
  obtain ⟨G, hG, hpG, hGsub⟩ := exists_isGδ_mem_subset_omegaOpen hopen rfl
  obtain ⟨U, hUo, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hG
  have hex : ∀ n, ∃ γ : Set.Iic α, γ < p ∧ ordInt (some γ) p ⊆ U n :=
    fun n ↦ exists_ordInt_subset_open_of_limit hp (hUo n) (mem_iInter.mp hpG n)
  choose γ hγlt hγsub using hex
  let c : ℕ → Set.Iic α := fun n ↦ Nat.rec (γ 0) (fun k acc ↦ max acc (γ (k + 1))) n
  have hclt : ∀ n, c n < p := by
    intro n
    induction n with
    | zero => exact hγlt 0
    | succ k ih => exact max_lt ih (hγlt (k + 1))
  have hcmono : Monotone c := by
    refine monotone_nat_of_le_succ fun k ↦ ?_
    exact le_max_left (c k) (γ (k + 1))
  have hγle : ∀ n, γ n ≤ c n := by
    intro n
    cases n with
    | zero => exact le_rfl
    | succ k => exact le_max_right (c k) (γ (k + 1))
  refine ⟨c, hclt, hcmono, fun x hxp ↦ ?_⟩
  by_contra hall
  push Not at hall
  have hxG : x ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦
    hγsub n ⟨lt_of_le_of_lt (hγle n) (hall n), le_of_lt hxp⟩
  exact ne_of_lt hxp (hGsub hxG)

/-- If `{p}` is not open in `omegaModTopology`, then `p` is a limit ordinal and every
`omegaModTopology`-open neighborhood of `p` contains `ordInt (some γ) p` for some `γ < p`. -/
lemma exists_ordInt_subset_omegaOpen_of_not_isOpen_singleton {p : Set.Iic α}
    (hnotopen : ¬ @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {p})
    {U : Set (Set.Iic α)} (hU : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) U)
    (hpU : p ∈ U) :
    ∃ γ : Set.Iic α, γ < p ∧ ordInt (some γ) p ⊆ U := by
  have hplim : Order.IsSuccLimit p.val := by
    rcases Ordinal.zero_or_succ_or_isSuccLimit p.val with h0 | ⟨δ, hδ⟩ | hlim
    · exfalso
      have heq : ({p} : Set (Set.Iic α)) = {x | x ≤ p} := by
        ext x
        simp only [mem_singleton_iff, mem_ofPred_eq]
        constructor
        · rintro rfl; exact le_rfl
        · intro hxp
          have hle : x.val ≤ 0 := h0 ▸ (show x.val ≤ p.val from hxp)
          exact Subtype.ext (le_antisymm hle (bot_le : 0 ≤ x.val) |>.trans h0.symm)
      exact hnotopen (omegaModTopology_le_sub _ (heq ▸ (isClopen_Iic_sub p).isOpen))
    · exfalso
      let γ : Set.Iic α := ⟨δ, le_of_lt (lt_of_lt_of_le (hδ ▸ Order.lt_succ δ) p.prop)⟩
      have heq : ({p} : Set (Set.Iic α)) = ordInt (some γ) p := by
        ext x
        simp only [mem_singleton_iff, ordInt, mem_ofPred_eq]
        constructor
        · rintro rfl
          exact ⟨show δ < x.val from hδ ▸ Order.lt_succ δ, le_rfl⟩
        · rintro ⟨h1, h2⟩
          have hge : Order.succ δ ≤ x.val := Order.succ_le_of_lt h1
          exact Subtype.ext (le_antisymm h2 (hδ.symm ▸ hge))
      exact hnotopen (omegaModTopology_le_sub _ (heq ▸ (isClopen_ordInt (some γ) p).isOpen))
    · exact hlim
  obtain ⟨G, hG, hpG, hGsub⟩ := exists_isGδ_mem_subset_omegaOpen hU hpU
  obtain ⟨V, hVo, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hG
  have hex : ∀ n, ∃ γ : Set.Iic α, γ < p ∧ ordInt (some γ) p ⊆ V n :=
    fun n ↦ exists_ordInt_subset_open_of_limit hplim (hVo n) (mem_iInter.mp hpG n)
  choose γ hγlt hγsub using hex
  let g : Ordinal.{0} := ⨆ n : ℕ, (γ n).val
  have hgle : g ≤ p.val := ciSup_le fun n ↦ le_of_lt (hγlt n)
  have hglt : g < p.val := by
    refine lt_of_le_of_ne hgle ?_
    intro hgeq
    have hsing : ({p} : Set (Set.Iic α)) = ⋂ n : ℕ, ordInt (some (γ n)) p := by
      ext x
      simp only [mem_singleton_iff, mem_iInter, ordInt, mem_ofPred_eq]
      constructor
      · rintro rfl n
        exact ⟨hγlt n, le_rfl⟩
      · intro hx
        have hxge : g ≤ x.val := ciSup_le fun n ↦ le_of_lt (hx n).1
        exact Subtype.ext (le_antisymm (hx 0).2 (hgeq ▸ hxge))
    have hopen : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {p} := by
      rw [hsing]
      exact (isClopen_omega_iInter_ordInt fun n ↦ isClopen_ordInt (some (γ n)) p).2
    exact hnotopen hopen
  let γ0 : Set.Iic α := ⟨g, le_of_lt (lt_of_lt_of_le hglt p.prop)⟩
  refine ⟨γ0, hglt, fun x hx ↦ hGsub (mem_iInter.mpr fun n ↦ hγsub n ⟨?_, hx.2⟩)⟩
  have hle : (γ n).val ≤ g := le_ciSup Ordinal.bddAbove_of_small n
  exact lt_of_le_of_lt hle hx.1

/-- `(Set.Iic α, omegaModTopology (Set.Iic α))` is `T35Space`. -/
lemma t35Space_omegaMod_Iic :
    @T35Space (Set.Iic α) (omegaModTopology (Set.Iic α)) := by
  have hT2 : @T2Space (Set.Iic α) (omegaModTopology (Set.Iic α)) :=
    t2Space_antitone omegaModTopology_le_sub inferInstance
  have hT1 : @T1Space (Set.Iic α) (omegaModTopology (Set.Iic α)) :=
    @T2Space.t1Space _ (omegaModTopology (Set.Iic α)) hT2
  have hT0 : @T0Space (Set.Iic α) (omegaModTopology (Set.Iic α)) :=
    @T1Space.t0Space _ (omegaModTopology (Set.Iic α)) hT1
  have hCR : @CompletelyRegularSpace (Set.Iic α) (omegaModTopology (Set.Iic α)) := by
    refine @CompletelyRegularSpace.mk _ (omegaModTopology (Set.Iic α)) ?_
    intro p F hFc hpF
    have hclopen : ∃ H : Set (Set.Iic α),
        @IsClopen (Set.Iic α) (omegaModTopology (Set.Iic α)) H ∧ p ∈ H ∧ H ⊆ Fᶜ := by
      by_cases hopen : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {p}
      · refine ⟨{p}, ⟨@isClosed_singleton _ (omegaModTopology (Set.Iic α)) hT1 p, hopen⟩,
          rfl, singleton_subset_iff.mpr hpF⟩
      · obtain ⟨γ, hγlt, hsub⟩ := exists_ordInt_subset_omegaOpen_of_not_isOpen_singleton hopen
          ((@isOpen_compl_iff _ F (omegaModTopology (Set.Iic α))).mpr hFc) hpF
        have hHcl : IsClopen (ordInt (some γ) p) := isClopen_ordInt (some γ) p
        refine ⟨ordInt (some γ) p, ⟨?_, omegaModTopology_le_sub _ hHcl.isOpen⟩,
          ⟨hγlt, le_rfl⟩, hsub⟩
        exact (@isOpen_compl_iff _ _ (omegaModTopology (Set.Iic α))).mp
          (omegaModTopology_le_sub _ hHcl.isClosed.isOpen_compl)
    obtain ⟨H, hHcl, hpH, hHsub⟩ := hclopen
    classical
    let f : Set.Iic α → unitInterval := fun y ↦ if y ∈ H then 0 else 1
    have hfcont : @Continuous (Set.Iic α) unitInterval (omegaModTopology (Set.Iic α)) _ f := by
      rw [@continuous_def _ unitInterval (omegaModTopology (Set.Iic α)) _]
      intro U _
      have heq : f ⁻¹' U = (if (0 : unitInterval) ∈ U then H else ∅) ∪
          (if (1 : unitInterval) ∈ U then Hᶜ else ∅) := by
        ext y
        by_cases hyH : y ∈ H <;> simp [f, hyH]
      rw [heq]
      refine @IsOpen.union _ _ _ (omegaModTopology (Set.Iic α)) ?_ ?_
      · split_ifs
        · exact hHcl.2
        · exact @isOpen_empty _ (omegaModTopology (Set.Iic α))
      · split_ifs
        · exact (@isOpen_compl_iff _ H (omegaModTopology (Set.Iic α))).mpr hHcl.1
        · exact @isOpen_empty _ (omegaModTopology (Set.Iic α))
    refine ⟨f, hfcont, by simp [f, hpH], fun y hyF ↦ ?_⟩
    have hyH : y ∉ H := fun hy ↦ hHsub hy hyF
    simp [f, hyH]
  exact @T35Space.mk _ (omegaModTopology (Set.Iic α)) hT0 hCR

end OrdinalIntervals

section MonotoneSokolovInduction

variable {α : Ordinal.{0}}

/-- Ambient monotone Sokolov retraction and range-superset data on `S ⊆ Set.Iic α`. -/
def HasMonoSokolovData (S : Set (Set.Iic α)) : Prop :=
  ∃ (r : Set (Set (Set.Iic α)) → Set.Iic α → Set.Iic α)
    (D : Set (Set (Set.Iic α)) → Set (Set.Iic α)),
    (∀ ℱ : Set (Set (Set.Iic α)), ℱ.Countable →
      (∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      (∀ x ∈ S, @ContinuousAt (Set.Iic α) (Set.Iic α)
        (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) (r ℱ) x) ∧
      (∀ x ∈ S, r ℱ x ∈ S) ∧
      (∀ x ∈ S, r ℱ (r ℱ x) = r ℱ x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ S, r ℱ x ∈ F) ∧
      (D ℱ).Countable ∧ (∀ x ∈ S, r ℱ x ∈ D ℱ)) ∧
    (∀ ℱ₁ ℱ₂ : Set (Set (Set.Iic α)), ℱ₁.Countable → ℱ₂.Countable →
      (∀ F ∈ ℱ₁, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      (∀ F ∈ ℱ₂, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      ℱ₁ ⊆ ℱ₂ → D ℱ₁ ⊆ D ℱ₂) ∧
    (∀ ℱ : ℕ → Set (Set (Set.Iic α)), Monotone ℱ →
      (∀ n, (ℱ n).Countable ∧ ∀ F ∈ ℱ n, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      D (⋃ n, ℱ n) = ⋃ n, D (ℱ n))

lemma hasMonoSokolovData_empty : HasMonoSokolovData (∅ : Set (Set.Iic α)) := by
  refine ⟨fun _ x ↦ x, fun _ ↦ ∅, ?_, fun _ _ _ _ _ _ _ ↦ subset_rfl, fun _ _ _ ↦ by simp⟩
  intro _ _ _
  exact ⟨fun _ h ↦ h.elim, fun _ h ↦ h.elim, fun _ h ↦ h.elim,
    fun _ _ _ h ↦ h.2.elim, countable_empty, fun _ h ↦ h.elim⟩

lemma hasMonoSokolovData_singleton (p : Set.Iic α) :
    HasMonoSokolovData ({p} : Set (Set.Iic α)) := by
  refine ⟨fun _ _ ↦ p, fun _ ↦ {p}, ?_, fun _ _ _ _ _ _ _ ↦ subset_rfl, fun _ _ _ ↦ by simp⟩
  intro _ _ _
  refine ⟨fun x _ ↦ @continuousAt_const _ _ (omegaModTopology (Set.Iic α))
      (omegaModTopology (Set.Iic α)) x p,
    fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ _ _ ⟨hxF, hxp⟩ ↦ hxp ▸ hxF,
    countable_singleton p, fun _ _ ↦ rfl⟩

/-- Gluing `HasMonoSokolovData` across a countable pairwise disjoint `τ_ω`-open partition. -/
lemma hasMonoSokolovData_of_countable_open_partition {ι : Type*} [Countable ι]
    {S : Set (Set.Iic α)} {P : ι → Set (Set.Iic α)}
    (hPo : ∀ i, @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) (P i))
    (hPdisj : Pairwise fun i j ↦ Disjoint (P i) (P j))
    (hPcov : ⋃ i, P i = S)
    (hPdata : ∀ i, HasMonoSokolovData (P i)) :
    HasMonoSokolovData S := by
  classical
  choose rP DP hPmain hPmono hPcont using hPdata
  let r : Set (Set (Set.Iic α)) → Set.Iic α → Set.Iic α := fun ℱ x ↦
    if hx : ∃ i, x ∈ P i then rP hx.choose ℱ x else x
  let D : Set (Set (Set.Iic α)) → Set (Set.Iic α) := fun ℱ ↦ ⋃ i, DP i ℱ
  have hr_eq : ∀ (ℱ : Set (Set (Set.Iic α))) (i : ι) {x : Set.Iic α},
      x ∈ P i → r ℱ x = rP i ℱ x := by
    intro ℱ i x hxi
    have hex : ∃ j, x ∈ P j := ⟨i, hxi⟩
    dsimp only [r]
    simp only [hex, ↓reduceDIte]
    have heq : hex.choose = i := by
      by_contra hne
      exact Set.disjoint_left.mp (hPdisj hne) hex.choose_spec hxi
    rw [heq]
  refine ⟨r, D, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      have hev : r ℱ =ᶠ[@nhds _ (omegaModTopology (Set.Iic α)) x] rP i ℱ :=
        Filter.eventually_of_mem
          (@IsOpen.mem_nhds _ (omegaModTopology (Set.Iic α)) _ _ (hPo i) hxi)
          fun y hy ↦ hr_eq ℱ i hy
      exact @ContinuousAt.congr _ _ (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α))
        (rP i ℱ) x (r ℱ) ((hPmain i ℱ hℱcnt hℱcl).1 x hxi) hev.symm
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      rw [hr_eq ℱ i hxi, ← hPcov]
      exact mem_iUnion.mpr ⟨i, (hPmain i ℱ hℱcnt hℱcl).2.1 x hxi⟩
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      have hrx : rP i ℱ x ∈ P i := (hPmain i ℱ hℱcnt hℱcl).2.1 x hxi
      rw [hr_eq ℱ i hxi, hr_eq ℱ i hrx]
      exact (hPmain i ℱ hℱcnt hℱcl).2.2.1 x hxi
    · intro F hFℱ x ⟨hxF, hxS⟩
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      rw [hr_eq ℱ i hxi]
      exact (hPmain i ℱ hℱcnt hℱcl).2.2.2.1 F hFℱ x ⟨hxF, hxi⟩
    · exact countable_iUnion fun i ↦ (hPmain i ℱ hℱcnt hℱcl).2.2.2.2.1
    · intro x hxS
      obtain ⟨i, hxi⟩ := mem_iUnion.mp (hPcov.symm ▸ hxS)
      rw [hr_eq ℱ i hxi]
      exact mem_iUnion.mpr ⟨i, (hPmain i ℱ hℱcnt hℱcl).2.2.2.2.2 x hxi⟩
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    exact iUnion_mono fun i ↦ hPmono i ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
  · intro ℱ hmono hℱ
    ext x
    simp only [D, mem_iUnion]
    constructor
    · rintro ⟨i, hxi⟩
      rw [hPcont i ℱ hmono hℱ] at hxi
      obtain ⟨m, hxm⟩ := mem_iUnion.mp hxi
      exact ⟨m, i, hxm⟩
    · rintro ⟨m, i, hxm⟩
      refine ⟨i, ?_⟩
      rw [hPcont i ℱ hmono hℱ]
      exact mem_iUnion.mpr ⟨m, hxm⟩

/-- Endpoint pairs `(lo', d)` generated by a fixed choice function `b : Set (Set.Iic α) → Set.Iic α`
on a family `ℱ`. -/
def subInts (lo : Option (Set.Iic α)) (hi : Set.Iic α) (b : Set (Set.Iic α) → Set.Iic α)
    (ℱ : Set (Set (Set.Iic α))) : Set (Option (Set.Iic α) × Set.Iic α) :=
  {q | (∃ F ∈ ℱ, hi ∉ F ∧ q.2 = b F) ∧
       (q.1 = lo ∨ ∃ F' ∈ ℱ, hi ∉ F' ∧ q.1 = some (b F'))}

lemma subInts_countable {lo : Option (Set.Iic α)} {hi : Set.Iic α}
    {b : Set (Set.Iic α) → Set.Iic α} {ℱ : Set (Set (Set.Iic α))} (hℱ : ℱ.Countable) :
    (subInts lo hi b ℱ).Countable := by
  have h1 : ({lo} ∪ (fun F ↦ some (b F)) '' ℱ).Countable :=
    (countable_singleton lo).union (hℱ.image _)
  have h2 : (b '' ℱ).Countable := hℱ.image _
  refine (h1.prod h2).mono ?_
  rintro ⟨lo', d⟩ ⟨⟨F, hF, _, rfl⟩, hlo'⟩
  refine Set.mem_prod.mpr ⟨?_, ⟨F, hF, rfl⟩⟩
  rcases hlo' with rfl | ⟨F', hF', _, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨F', hF', rfl⟩

lemma subInts_mono {lo : Option (Set.Iic α)} {hi : Set.Iic α}
    {b : Set (Set.Iic α) → Set.Iic α} {ℱ₁ ℱ₂ : Set (Set (Set.Iic α))} (h12 : ℱ₁ ⊆ ℱ₂) :
    subInts lo hi b ℱ₁ ⊆ subInts lo hi b ℱ₂ := by
  rintro q ⟨⟨F, hF, hhiF, hd⟩, hlo'⟩
  refine ⟨⟨F, h12 hF, hhiF, hd⟩, ?_⟩
  rcases hlo' with h | ⟨F', hF', hhiF', hlo'⟩
  · exact Or.inl h
  · exact Or.inr ⟨F', h12 hF', hhiF', hlo'⟩

lemma subInts_iUnion {lo : Option (Set.Iic α)} {hi : Set.Iic α}
    {b : Set (Set.Iic α) → Set.Iic α} {ℱ : ℕ → Set (Set (Set.Iic α))} (hmono : Monotone ℱ) :
    subInts lo hi b (⋃ n, ℱ n) = ⋃ n, subInts lo hi b (ℱ n) := by
  ext q
  constructor
  · rintro ⟨⟨F, hF, hhiF, hd⟩, hlo'⟩
    obtain ⟨n₁, hn₁⟩ := mem_iUnion.mp hF
    rcases hlo' with h | ⟨F', hF', hhiF', hlo'⟩
    · exact mem_iUnion.mpr ⟨n₁, ⟨F, hn₁, hhiF, hd⟩, Or.inl h⟩
    · obtain ⟨n₂, hn₂⟩ := mem_iUnion.mp hF'
      exact mem_iUnion.mpr ⟨max n₁ n₂,
        ⟨F, hmono (le_max_left _ _) hn₁, hhiF, hd⟩,
        Or.inr ⟨F', hmono (le_max_right _ _) hn₂, hhiF', hlo'⟩⟩
  · intro hq
    obtain ⟨n, hn⟩ := mem_iUnion.mp hq
    exact subInts_mono (subset_iUnion ℱ n) hn

lemma exists_min_nat {p : ℕ → Prop} (h : ∃ n, p n) : ∃ n, p n ∧ ∀ k < n, ¬ p k := by
  classical
  exact ⟨Nat.find h, Nat.find_spec h, fun k hk ↦ Nat.find_min h hk⟩

/-- Construction of a single retraction on `ordInt lo hi` in the uncountable-cofinality case. -/
lemma exists_retraction_uncountable_cf
    {lo : Option (Set.Iic α)} {hi : Set.Iic α} {b : Set (Set.Iic α) → Set.Iic α}
    {rQ : Option (Set.Iic α) × Set.Iic α → Set (Set (Set.Iic α)) → Set.Iic α → Set.Iic α}
    {DQ : Option (Set.Iic α) × Set.Iic α → Set (Set (Set.Iic α)) → Set (Set.Iic α)}
    (hhiS : hi ∈ ordInt lo hi)
    (hb_lt : ∀ F, b F < hi)
    (hb_lo : ∀ c, lo = some c → ∀ F, c ≤ b F)
    (hb_sub : ∀ F, (@IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F ∧ hi ∉ F) →
      ordInt (some (b F)) hi ⊆ Fᶜ)
    (hQspec : ∀ q : Option (Set.Iic α) × Set.Iic α, q.2 < hi →
      ∀ ℱ : Set (Set (Set.Iic α)), ℱ.Countable →
        (∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
        (∀ x ∈ ordInt q.1 q.2, @ContinuousAt (Set.Iic α) (Set.Iic α)
          (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) (rQ q ℱ) x) ∧
        (∀ x ∈ ordInt q.1 q.2, rQ q ℱ x ∈ ordInt q.1 q.2) ∧
        (∀ x ∈ ordInt q.1 q.2, rQ q ℱ (rQ q ℱ x) = rQ q ℱ x) ∧
        (∀ F ∈ ℱ, ∀ x ∈ F ∩ ordInt q.1 q.2, rQ q ℱ x ∈ F) ∧
        (∀ x ∈ ordInt q.1 q.2, rQ q ℱ x ∈ DQ q ℱ))
    {ℱ : Set (Set (Set.Iic α))} (hℱcnt : ℱ.Countable)
    (hℱcl : ∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) :
    ∃ f : Set.Iic α → Set.Iic α,
      (∀ x ∈ ordInt lo hi, @ContinuousAt (Set.Iic α) (Set.Iic α)
        (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) f x) ∧
      (∀ x ∈ ordInt lo hi, f x ∈ ordInt lo hi) ∧
      (∀ x ∈ ordInt lo hi, f (f x) = f x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ ordInt lo hi, f x ∈ F) ∧
      (∀ x ∈ ordInt lo hi, f x ∈ ({hi} ∪ ⋃ q ∈ subInts lo hi b ℱ, DQ q ℱ)) := by
  classical
  let A : Set (Set (Set.Iic α)) := {F ∈ ℱ | hi ∉ F}
  by_cases hAne : A.Nonempty
  · have hAcnt : A.Countable := hℱcnt.mono fun _ h ↦ h.1
    obtain ⟨e, he⟩ := hAcnt.exists_eq_range hAne
    have he_mem : ∀ j, e j ∈ ℱ ∧ hi ∉ e j := fun j ↦ by
      have h1 : e j ∈ A := by rw [he]; exact mem_range_self j
      exact h1
    let M : ℕ → Set.Iic α := fun n ↦ Nat.rec (b (e 0)) (fun k acc ↦ max acc (b (e (k + 1)))) n
    have hM_att : ∀ j, ∃ i ≤ j, M j = b (e i) := by
      intro j
      induction j with
      | zero => exact ⟨0, le_rfl, rfl⟩
      | succ k ih =>
        obtain ⟨i, hik, hiM⟩ := ih
        rcases le_total (M k) (b (e (k + 1))) with hle | hle
        · exact ⟨k + 1, le_rfl, max_eq_right hle⟩
        · exact ⟨i, Nat.le_succ_of_le hik, (max_eq_left hle).trans hiM⟩
    have hM_ge : ∀ j, b (e j) ≤ M j := by
      intro j
      cases j with
      | zero => exact le_rfl
      | succ k => exact le_max_right (M k) (b (e (k + 1)))
    have hM_mono : Monotone M := monotone_nat_of_le_succ fun k ↦ le_max_left (M k) (b (e (k + 1)))
    have hM_lt : ∀ j, M j < hi := fun j ↦ by
      obtain ⟨i, _, hiM⟩ := hM_att j
      exact hiM ▸ hb_lt (e i)
    let Q : ℕ → Option (Set.Iic α) × Set.Iic α := fun j ↦
      match j with
      | 0 => (lo, M 0)
      | k + 1 => (some (M k), M (k + 1))
    let P : ℕ → Set (Set.Iic α) := fun j ↦ ordInt (Q j).1 (Q j).2
    have hQ_mem : ∀ j, Q j ∈ subInts lo hi b ℱ := fun j ↦ by
      cases j with
      | zero => exact ⟨⟨e 0, (he_mem 0).1, (he_mem 0).2, rfl⟩, Or.inl rfl⟩
      | succ k =>
        obtain ⟨i₁, _, hi₁⟩ := hM_att k
        obtain ⟨i₂, _, hi₂⟩ := hM_att (k + 1)
        exact ⟨⟨e i₂, (he_mem i₂).1, (he_mem i₂).2, hi₂⟩,
          Or.inr ⟨e i₁, (he_mem i₁).1, (he_mem i₁).2, congrArg some hi₁⟩⟩
    have hP_sub : ∀ j, P j ⊆ ordInt lo hi := fun j x hx ↦ by
      cases j with
      | zero =>
        cases lo with
        | none => exact le_of_lt (lt_of_le_of_lt hx (hM_lt 0))
        | some c => exact ⟨hx.1, le_of_lt (lt_of_le_of_lt hx.2 (hM_lt 0))⟩
      | succ k =>
        cases lo with
        | none => exact le_of_lt (lt_of_le_of_lt hx.2 (hM_lt (k + 1)))
        | some c =>
          obtain ⟨i, _, hiM⟩ := hM_att k
          have hcM : c ≤ M k := hiM ▸ hb_lo c rfl (e i)
          exact ⟨lt_of_le_of_lt hcM hx.1, le_of_lt (lt_of_le_of_lt hx.2 (hM_lt (k + 1)))⟩
    let G : Set (Set.Iic α) := ordInt lo hi ∩ ⋂ j : ℕ, ordInt (some (b (e j))) hi
    have hG_om : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) G :=
      @IsOpen.inter _ (omegaModTopology (Set.Iic α)) _ _
        (omegaModTopology_le_sub _ (isClopen_ordInt lo hi).isOpen)
        (isClopen_omega_iInter_ordInt fun j ↦ isClopen_ordInt (some (b (e j))) hi).2
    have hP_om : ∀ j, @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) (P j) := fun j ↦
      omegaModTopology_le_sub _ (isClopen_ordInt (Q j).1 (Q j).2).isOpen
    have hG_disj : ∀ j, Disjoint G (P j) := fun j ↦ by
      rw [Set.disjoint_left]
      intro x hxG hxP
      obtain ⟨i, _, hiM⟩ := hM_att j
      have hxle : x ≤ M j := by
        cases j with
        | zero => cases lo with | none => exact hxP | some _ => exact hxP.2
        | succ _ => exact hxP.2
      exact not_lt_of_ge (hiM ▸ hxle) (mem_iInter.mp hxG.2 i).1
    have hP_disj : Pairwise fun j₁ j₂ ↦ Disjoint (P j₁) (P j₂) := by
      intro j₁ j₂ hne
      rw [Set.disjoint_left]
      intro x hx1 hx2
      have hle_of : ∀ j, x ∈ P j → x ≤ M j := fun j hx ↦ by
        cases j with
        | zero => cases lo with | none => exact hx | some _ => exact hx.2
        | succ _ => exact hx.2
      have hlt_imp : ∀ {a₁ a₂}, a₁ < a₂ → x ∈ P a₁ → x ∈ P a₂ → False :=
        fun {a₁ a₂} hab hxa hxb ↦ by
          have hne0 : a₂ ≠ 0 := by omega
          obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hne0
          exact not_lt_of_ge (le_trans (hle_of a₁ hxa) (hM_mono (Nat.lt_succ_iff.mp hab))) hxb.1
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact hlt_imp hlt hx1 hx2
      · exact hlt_imp hgt hx2 hx1
    have hhiG : hi ∈ G := ⟨hhiS, mem_iInter.mpr fun j ↦ ⟨hb_lt (e j), le_rfl⟩⟩
    have hcov : ∀ x ∈ ordInt lo hi, x ∈ G ∨ ∃ j, x ∈ P j := by
      intro x hxS
      by_cases hxG : x ∈ G
      · exact Or.inl hxG
      · refine Or.inr ?_
        have hex : ∃ j, x ≤ M j := Classical.byContradiction fun hall ↦ by
          push Not at hall
          refine hxG ⟨hxS, mem_iInter.mpr fun j ↦ ⟨?_, ?_⟩⟩
          · exact lt_of_le_of_lt (hM_ge j) (hall j)
          · cases lo with | none => exact hxS | some _ => exact hxS.2
        obtain ⟨j, hj, hmin⟩ := exists_min_nat hex
        cases j with
        | zero =>
          refine ⟨0, ?_⟩
          cases lo with
          | none => exact hj
          | some _ => exact ⟨hxS.1, hj⟩
        | succ k =>
          exact ⟨k + 1, lt_of_not_ge (hmin k (Nat.lt_succ_self k)), hj⟩
    let f : Set.Iic α → Set.Iic α := fun x ↦
      if hx : ∃ j, x ∈ P j then rQ (Q hx.choose) ℱ x else hi
    have hf_G : ∀ x ∈ G, f x = hi := fun x hxG ↦ by
      have hnot : ¬ ∃ j, x ∈ P j := fun ⟨j, hxj⟩ ↦ Set.disjoint_left.mp (hG_disj j) hxG hxj
      dsimp only [f]; simp only [hnot, ↓reduceDIte]
    have hf_P : ∀ j {x}, x ∈ P j → f x = rQ (Q j) ℱ x := fun j x hxj ↦ by
      have hex : ∃ i, x ∈ P i := ⟨j, hxj⟩
      dsimp only [f]; simp only [hex, ↓reduceDIte]
      have heq : hex.choose = j := by
        by_contra hne
        exact Set.disjoint_left.mp (hP_disj hne) hex.choose_spec hxj
      rw [heq]
    have hQlt : ∀ j, (Q j).2 < hi := fun j ↦ by
      cases j with
      | zero => exact hM_lt 0
      | succ k => exact hM_lt (k + 1)
    refine ⟨f, ?_, ?_, ?_, ?_, ?_⟩
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · have hev : f =ᶠ[@nhds _ (omegaModTopology (Set.Iic α)) x] fun _ ↦ hi :=
          Filter.eventually_of_mem
            (@IsOpen.mem_nhds _ (omegaModTopology (Set.Iic α)) _ _ hG_om hxG) hf_G
        exact @ContinuousAt.congr _ _ (omegaModTopology (Set.Iic α))
          (omegaModTopology (Set.Iic α)) (fun _ ↦ hi) x f
          (@continuousAt_const _ _ (omegaModTopology (Set.Iic α))
            (omegaModTopology (Set.Iic α)) x hi) hev.symm
      · have hev : f =ᶠ[@nhds _ (omegaModTopology (Set.Iic α)) x] rQ (Q j) ℱ :=
          Filter.eventually_of_mem
            (@IsOpen.mem_nhds _ (omegaModTopology (Set.Iic α)) _ _ (hP_om j) hxj)
            fun y hy ↦ hf_P j hy
        exact @ContinuousAt.congr _ _ (omegaModTopology (Set.Iic α))
          (omegaModTopology (Set.Iic α)) (rQ (Q j) ℱ) x f
          ((hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl).1 x hxj) hev.symm
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]; exact hhiS
      · rw [hf_P j hxj]
        exact hP_sub j ((hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl).2.1 x hxj)
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG, hf_G hi hhiG]
      · have hsp := hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl
        rw [hf_P j hxj, hf_P j (hsp.2.1 x hxj)]
        exact hsp.2.2.1 x hxj
    · intro F hFℱ x ⟨hxF, hxS⟩
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]
        by_contra hhiF
        have hmemA : F ∈ A := ⟨hFℱ, hhiF⟩
        rw [he] at hmemA
        obtain ⟨j, rfl⟩ := hmemA
        exact hb_sub (e j) ⟨hℱcl (e j) hFℱ, hhiF⟩ (mem_iInter.mp hxG.2 j) hxF
      · rw [hf_P j hxj]
        exact (hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl).2.2.2.1 F hFℱ x ⟨hxF, hxj⟩
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]; exact Or.inl rfl
      · rw [hf_P j hxj]
        exact Or.inr (mem_iUnion₂.mpr ⟨Q j, hQ_mem j,
          (hQspec (Q j) (hQlt j) ℱ hℱcnt hℱcl).2.2.2.2 x hxj⟩)
  · refine ⟨fun _ ↦ hi, fun x _ ↦ @continuousAt_const _ _ (omegaModTopology (Set.Iic α))
      (omegaModTopology (Set.Iic α)) x hi, fun _ _ ↦ hhiS, fun _ _ ↦ rfl, ?_,
      fun _ _ ↦ Or.inl rfl⟩
    intro F hFℱ _ _
    by_contra hhiF
    exact hAne ⟨F, hFℱ, hhiF⟩

/-- Uncountable-cofinality induction step on `ordInt lo hi`. -/
lemma hasMonoSokolovData_uncountable_cf
    {lo : Option (Set.Iic α)} {hi : Set.Iic α}
    (hhiS : hi ∈ ordInt lo hi)
    (hnotopen : ¬ @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {hi})
    (hIH : ∀ (lo' : Option (Set.Iic α)) (d : Set.Iic α), d < hi →
      HasMonoSokolovData (ordInt lo' d)) :
    HasMonoSokolovData (ordInt lo hi) := by
  classical
  have h0lt : (0 : Ordinal.{0}) < hi.val := by
    by_contra h0
    have hzero : hi.val = 0 := le_antisymm (not_lt.mp h0) bot_le
    have heq : ({hi} : Set (Set.Iic α)) = {x | x ≤ hi} := by
      ext x
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact le_rfl
      · intro h
        have hle : x.val ≤ 0 := hzero ▸ (show x.val ≤ hi.val from h)
        exact Subtype.ext (le_antisymm hle (bot_le : 0 ≤ x.val) |>.trans hzero.symm)
    exact hnotopen (omegaModTopology_le_sub _ (heq ▸ (isClopen_Iic_sub hi).isOpen))
  have hb_ex : ∀ F : Set (Set.Iic α), ∃ d : Set.Iic α, d < hi ∧
      (∀ c, lo = some c → c ≤ d) ∧
      ((@IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F ∧ hi ∉ F) →
        ordInt (some d) hi ⊆ Fᶜ) := by
    intro F
    by_cases h : @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F ∧ hi ∉ F
    · obtain ⟨γ, hγlt, hsub⟩ := exists_ordInt_subset_omegaOpen_of_not_isOpen_singleton hnotopen
        ((@isOpen_compl_iff _ F (omegaModTopology (Set.Iic α))).mpr h.1) h.2
      cases lo with
      | none => exact ⟨γ, hγlt, (fun _ h' ↦ by cases h'), fun _ ↦ hsub⟩
      | some c =>
        have hclt : c < hi := hhiS.1
        refine ⟨max c γ, max_lt hclt hγlt, fun c' hc' ↦ Option.some.inj hc' ▸ le_max_left c γ,
          fun _ x hx ↦ hsub ⟨lt_of_le_of_lt (le_max_right c γ) hx.1, hx.2⟩⟩
    · cases lo with
      | none =>
        exact ⟨⟨0, Set.mem_Iic.mpr bot_le⟩, h0lt, (fun _ h' ↦ by cases h'), fun h' ↦ absurd h' h⟩
      | some c =>
        exact ⟨c, hhiS.1, fun c' hc' ↦ Option.some.inj hc' ▸ le_rfl, fun h' ↦ absurd h' h⟩
  choose b hb_lt hb_lo hb_sub using hb_ex
  have hQ_ex : ∀ q : Option (Set.Iic α) × Set.Iic α,
      ∃ (rQ : Set (Set (Set.Iic α)) → Set.Iic α → Set.Iic α)
        (DQ : Set (Set (Set.Iic α)) → Set (Set.Iic α)),
        q.2 < hi →
        (∀ ℱ : Set (Set (Set.Iic α)), ℱ.Countable →
          (∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
          (∀ x ∈ ordInt q.1 q.2, @ContinuousAt (Set.Iic α) (Set.Iic α)
            (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) (rQ ℱ) x) ∧
          (∀ x ∈ ordInt q.1 q.2, rQ ℱ x ∈ ordInt q.1 q.2) ∧
          (∀ x ∈ ordInt q.1 q.2, rQ ℱ (rQ ℱ x) = rQ ℱ x) ∧
          (∀ F ∈ ℱ, ∀ x ∈ F ∩ ordInt q.1 q.2, rQ ℱ x ∈ F) ∧
          (DQ ℱ).Countable ∧ (∀ x ∈ ordInt q.1 q.2, rQ ℱ x ∈ DQ ℱ)) ∧
        (∀ ℱ₁ ℱ₂ : Set (Set (Set.Iic α)), ℱ₁.Countable → ℱ₂.Countable →
          (∀ F ∈ ℱ₁, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
          (∀ F ∈ ℱ₂, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
          ℱ₁ ⊆ ℱ₂ → DQ ℱ₁ ⊆ DQ ℱ₂) ∧
        (∀ ℱ : ℕ → Set (Set (Set.Iic α)), Monotone ℱ →
          (∀ n, (ℱ n).Countable ∧
            ∀ F ∈ ℱ n, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
          DQ (⋃ n, ℱ n) = ⋃ n, DQ (ℱ n)) := by
    intro q
    by_cases hlt : q.2 < hi
    · obtain ⟨rQ, DQ, h1, h2, h3⟩ := hIH q.1 q.2 hlt
      exact ⟨rQ, DQ, fun _ ↦ ⟨h1, h2, h3⟩⟩
    · exact ⟨fun _ x ↦ x, fun _ ↦ ∅, fun h' ↦ absurd h' hlt⟩
  choose rQ DQ hQspec using hQ_ex
  let D : Set (Set (Set.Iic α)) → Set (Set.Iic α) :=
    fun ℱ ↦ {hi} ∪ ⋃ q ∈ subInts lo hi b ℱ, DQ q ℱ
  have hr_ex : ∀ ℱ : Set (Set (Set.Iic α)), ∃ f : Set.Iic α → Set.Iic α,
      (ℱ.Countable ∧ ∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F) →
      (∀ x ∈ ordInt lo hi, @ContinuousAt (Set.Iic α) (Set.Iic α)
        (omegaModTopology (Set.Iic α)) (omegaModTopology (Set.Iic α)) f x) ∧
      (∀ x ∈ ordInt lo hi, f x ∈ ordInt lo hi) ∧
      (∀ x ∈ ordInt lo hi, f (f x) = f x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ ordInt lo hi, f x ∈ F) ∧
      (∀ x ∈ ordInt lo hi, f x ∈ D ℱ) := by
    intro ℱ
    by_cases hℱ : ℱ.Countable ∧ ∀ F ∈ ℱ, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F
    · obtain ⟨f, hf⟩ := exists_retraction_uncountable_cf hhiS hb_lt (fun c hc F ↦ hb_lo F c hc)
        hb_sub (fun q hqlt ℱ' h1 h2 ↦ by
          have h := (hQspec q hqlt).1 ℱ' h1 h2
          exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.2⟩) hℱ.1 hℱ.2
      exact ⟨f, fun _ ↦ hf⟩
    · exact ⟨fun x ↦ x, fun h' ↦ absurd h' hℱ⟩
  choose r hr_spec using hr_ex
  have hsub_lt : ∀ ℱ q, q ∈ subInts lo hi b ℱ → q.2 < hi := fun _ _ hq ↦ by
    rcases hq.1 with ⟨F, _, _, hq2⟩
    rw [hq2]
    exact hb_lt F
  refine ⟨r, D, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    have hmain := hr_spec ℱ ⟨hℱcnt, hℱcl⟩
    refine ⟨hmain.1, hmain.2.1, hmain.2.2.1, hmain.2.2.2.1, ?_, hmain.2.2.2.2⟩
    refine (countable_singleton hi).union ((subInts_countable hℱcnt).biUnion fun q hq ↦ ?_)
    exact ((hQspec q (hsub_lt ℱ q hq)).1 ℱ hℱcnt hℱcl).2.2.2.2.1
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    refine union_subset_union_right {hi} ?_
    rintro x hx
    obtain ⟨q, hq1, hxq⟩ := mem_iUnion₂.mp hx
    refine mem_iUnion₂.mpr ⟨q, subInts_mono h12 hq1, ?_⟩
    exact (hQspec q (hsub_lt ℱ₁ q hq1)).2.1 ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12 hxq
  · intro ℱ hmono hℱ
    have hUcnt : (⋃ n, ℱ n).Countable := countable_iUnion fun n ↦ (hℱ n).1
    have hUcl : ∀ F ∈ ⋃ n, ℱ n, @IsClosed (Set.Iic α) (omegaModTopology (Set.Iic α)) F := by
      rintro F hF
      obtain ⟨n, hn⟩ := mem_iUnion.mp hF
      exact (hℱ n).2 F hn
    ext x
    constructor
    · rintro (rfl | hx)
      · exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
      · obtain ⟨q, hq, hxq⟩ := mem_iUnion₂.mp hx
        rw [subInts_iUnion hmono] at hq
        obtain ⟨n₀, hn₀⟩ := mem_iUnion.mp hq
        have hqlt := hsub_lt (ℱ n₀) q hn₀
        rw [(hQspec q hqlt).2.2 ℱ hmono hℱ] at hxq
        obtain ⟨n₁, hn₁⟩ := mem_iUnion.mp hxq
        let n := max n₀ n₁
        refine mem_iUnion.mpr ⟨n, Or.inr (mem_iUnion₂.mpr ⟨q,
          subInts_mono (hmono (le_max_left _ _)) hn₀, ?_⟩)⟩
        exact (hQspec q hqlt).2.1 (ℱ n₁) (ℱ n) (hℱ n₁).1 (hℱ n).1 (hℱ n₁).2 (hℱ n).2
          (hmono (le_max_right _ _)) hn₁
    · intro hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      rcases hn with rfl | hxQ
      · exact Or.inl rfl
      · obtain ⟨q, hqn, hxq⟩ := mem_iUnion₂.mp hxQ
        refine Or.inr (mem_iUnion₂.mpr ⟨q, subInts_mono (subset_iUnion ℱ n) hqn, ?_⟩)
        exact (hQspec q (hsub_lt (ℱ n) q hqn)).2.1 (ℱ n) (⋃ m, ℱ m)
          (hℱ n).1 hUcnt (hℱ n).2 hUcl (subset_iUnion ℱ n) hxq

/-- Well-founded induction on `hi : Set.Iic α` proving `HasMonoSokolovData (ordInt lo hi)`. -/
lemma hasMonoSokolovData_ordInt :
    ∀ (hi : Set.Iic α) (lo : Option (Set.Iic α)), HasMonoSokolovData (ordInt lo hi) := by
  intro hi
  induction hi using WellFoundedLT.induction with
  | ind hi ih =>
    intro lo
    by_cases hhiS : hi ∈ ordInt lo hi
    · by_cases hopen : @IsOpen (Set.Iic α) (omegaModTopology (Set.Iic α)) {hi}
      · rcases Ordinal.zero_or_succ_or_isSuccLimit hi.val with h0 | ⟨δ, hδ⟩ | hlim
        · have heq : ordInt lo hi = {hi} := by
            cases lo with
            | none =>
              ext x
              simp only [ordInt, mem_ofPred_eq, mem_singleton_iff]
              constructor
              · intro h
                have hle : x.val ≤ 0 := h0 ▸ (show x.val ≤ hi.val from h)
                exact Subtype.ext (le_antisymm hle (bot_le : 0 ≤ x.val) |>.trans h0.symm)
              · rintro rfl; exact le_rfl
            | some c =>
              exfalso
              exact not_lt_of_ge (h0.symm ▸ bot_le : hi.val ≤ c.val) hhiS.1
          rw [heq]
          exact hasMonoSokolovData_singleton hi
        · let δ' : Set.Iic α := ⟨δ, le_of_lt (lt_of_lt_of_le (hδ ▸ Order.lt_succ δ) hi.prop)⟩
          have hδlt : δ' < hi := show δ < hi.val from hδ ▸ Order.lt_succ δ
          let P : Bool → Set (Set.Iic α) := fun b ↦ if b then {hi} else ordInt lo δ'
          refine hasMonoSokolovData_of_countable_open_partition (P := P) ?_ ?_ ?_ ?_
          · intro b
            cases b
            · exact omegaModTopology_le_sub _ (isClopen_ordInt lo δ').isOpen
            · exact hopen
          · intro b₁ b₂ hne
            rw [Set.disjoint_left]
            intro x h1 h2
            cases b₁ <;> cases b₂
            · exact hne rfl
            · have hxle : x ≤ δ' := by
                cases lo with | none => exact h1 | some _ => exact h1.2
              exact not_lt_of_ge (h2 ▸ hxle) hδlt
            · have hxle : x ≤ δ' := by
                cases lo with | none => exact h2 | some _ => exact h2.2
              exact not_lt_of_ge (h1 ▸ hxle) hδlt
            · exact hne rfl
          · ext x
            simp only [mem_iUnion, P, Bool.exists_bool, Bool.false_eq_true, ↓reduceIte,
              mem_singleton_iff]
            constructor
            · rintro (hx | rfl)
              · cases lo with
                | none => exact le_of_lt (lt_of_le_of_lt hx hδlt)
                | some _ => exact ⟨hx.1, le_of_lt (lt_of_le_of_lt hx.2 hδlt)⟩
              · exact hhiS
            · intro hx
              by_cases hxhi : x = hi
              · exact Or.inr hxhi
              · refine Or.inl ?_
                have hxlt : x.val < Order.succ δ := by
                  have hle : x ≤ hi := by cases lo with | none => exact hx | some _ => exact hx.2
                  exact hδ ▸ lt_of_le_of_ne hle (fun h ↦ hxhi (Subtype.ext h))
                have hxle : x ≤ δ' := show x.val ≤ δ from Order.le_of_lt_succ hxlt
                cases lo with
                | none => exact hxle
                | some _ => exact ⟨hx.1, hxle⟩
          · intro b
            cases b
            · exact ih δ' hδlt lo
            · exact hasMonoSokolovData_singleton hi
        · obtain ⟨c, hclt, hcmono, hccof⟩ := exists_cofinal_seq_of_isOpen_singleton hlim hopen
          let d : ℕ → Set.Iic α := fun n ↦
            match lo with
            | none => c n
            | some a => max a (c n)
          have hdlt : ∀ n, d n < hi := fun n ↦ by
            cases lo with
            | none => exact hclt n
            | some a => exact max_lt hhiS.1 (hclt n)
          have hdmono : Monotone d := fun m n hmn ↦ by
            cases lo with
            | none => exact hcmono hmn
            | some a => exact max_le_max_left a (hcmono hmn)
          let P : Option ℕ → Set (Set.Iic α) := fun i ↦
            match i with
            | none => {hi}
            | some 0 => ordInt lo (d 0)
            | some (k + 1) => ordInt (some (d k)) (d (k + 1))
          refine hasMonoSokolovData_of_countable_open_partition (P := P) ?_ ?_ ?_ ?_
          · intro i
            rcases i with _ | _ | k
            · exact hopen
            · exact omegaModTopology_le_sub _ (isClopen_ordInt lo (d 0)).isOpen
            · exact omegaModTopology_le_sub _ (isClopen_ordInt (some (d k)) (d (k + 1))).isOpen
          · intro i₁ i₂ hne
            rw [Set.disjoint_left]
            intro x h1 h2
            have hle_some : ∀ n, x ∈ P (some n) → x ≤ d n := fun n hx ↦ by
              cases n with
              | zero => cases lo with | none => exact hx | some _ => exact hx.2
              | succ _ => exact hx.2
            rcases i₁ with _ | n₁ <;> rcases i₂ with _ | n₂
            · exact hne rfl
            · exact not_lt_of_ge (h1 ▸ hle_some n₂ h2) (hdlt n₂)
            · exact not_lt_of_ge (h2 ▸ hle_some n₁ h1) (hdlt n₁)
            · have hne' : n₁ ≠ n₂ := fun h ↦ hne (congrArg some h)
              rcases lt_or_gt_of_ne hne' with hlt | hgt
              · obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero
                  (Nat.ne_of_gt (Nat.zero_le n₁ |>.trans_lt hlt))
                have hle := le_trans (hle_some n₁ h1) (hdmono (Nat.lt_succ_iff.mp hlt))
                exact not_lt_of_ge hle h2.1
              · obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero
                  (Nat.ne_of_gt (Nat.zero_le n₂ |>.trans_lt hgt))
                have hle := le_trans (hle_some n₂ h2) (hdmono (Nat.lt_succ_iff.mp hgt))
                exact not_lt_of_ge hle h1.1
          · ext x
            simp only [mem_iUnion]
            constructor
            · rintro ⟨i, hxi⟩
              rcases i with _ | _ | k
              · exact hxi ▸ hhiS
              · cases lo with
                | none => exact le_of_lt (lt_of_le_of_lt hxi (hdlt 0))
                | some _ => exact ⟨hxi.1, le_of_lt (lt_of_le_of_lt hxi.2 (hdlt 0))⟩
              · cases lo with
                | none => exact le_of_lt (lt_of_le_of_lt hxi.2 (hdlt (k + 1)))
                | some a =>
                  exact ⟨lt_of_le_of_lt (le_max_left a (c k)) hxi.1,
                    le_of_lt (lt_of_le_of_lt hxi.2 (hdlt (k + 1)))⟩
            · intro hx
              by_cases hxhi : x = hi
              · exact ⟨none, hxhi⟩
              · have hxlt : x < hi := by
                  have hle : x ≤ hi := by cases lo with | none => exact hx | some _ => exact hx.2
                  exact lt_of_le_of_ne hle hxhi
                have hex : ∃ n, x ≤ d n := by
                  obtain ⟨n, hn⟩ := hccof x hxlt
                  refine ⟨n, ?_⟩
                  cases lo with
                  | none => exact hn
                  | some a => exact le_trans hn (le_max_right a (c n))
                obtain ⟨n, hn, hmin⟩ := exists_min_nat hex
                cases n with
                | zero =>
                  refine ⟨some 0, ?_⟩
                  cases lo with
                  | none => exact hn
                  | some _ => exact ⟨hx.1, hn⟩
                | succ k =>
                  exact ⟨some (k + 1), lt_of_not_ge (hmin k (Nat.lt_succ_self k)), hn⟩
          · intro i
            rcases i with _ | _ | k
            · exact hasMonoSokolovData_singleton hi
            · exact ih (d 0) (hdlt 0) lo
            · exact ih (d (k + 1)) (hdlt (k + 1)) (some (d k))
      · exact hasMonoSokolovData_uncountable_cf hhiS hopen fun lo' d hdlt ↦ ih d hdlt lo'
    · have hempty : ordInt lo hi = ∅ := by
        cases lo with
        | none => exact absurd (by simp [ordInt] : hi ∈ ordInt none hi) hhiS
        | some c =>
          have hle : hi ≤ c := not_lt.mp fun h ↦ hhiS ⟨h, le_rfl⟩
          ext x
          simp only [ordInt, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
          exact fun hcx hxh ↦ not_lt_of_ge (le_trans hxh hle) hcx
      rw [hempty]
      exact hasMonoSokolovData_empty

end MonotoneSokolovInduction

/-- **TBE-OP-3127** is true: for every ordinal `α : Ordinal.{0}`, the `ω`-modification of
`Set.Iic α` is monotonically Sokolov. -/
theorem proved : QagtPartQ2.TkachukOrdinalSuccOmegaModMonotonicallySokolov := by
  intro α
  refine ⟨t35Space_omegaMod_Iic, ?_⟩
  let top : Set.Iic α := ⟨α, Set.mem_Iic.mpr le_rfl⟩
  have huniv : ordInt (none : Option (Set.Iic α)) top = univ := by
    ext x
    exact ⟨fun _ ↦ trivial, fun _ ↦ x.prop⟩
  obtain ⟨r, D, hmain, hmono, hcont⟩ := hasMonoSokolovData_ordInt top none
  rw [huniv] at hmain
  let N : Set (Set (Set.Iic α)) → Set (Set (Set.Iic α)) :=
    fun ℱ ↦ (fun c : Set.Iic α ↦ ({c} : Set (Set.Iic α))) '' D ℱ
  refine ⟨r, N, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    obtain ⟨hrc, _, hrid, hrF, hDcnt, hrD⟩ := hmain ℱ hℱcnt hℱcl
    refine ⟨?_, fun x ↦ hrid x trivial, ?_, hDcnt.image _, ?_⟩
    · rw [@continuous_iff_continuousAt _ _ (omegaModTopology (Set.Iic α))
        (omegaModTopology (Set.Iic α))]
      exact fun x ↦ hrc x trivial
    · rintro F hF _ ⟨x, hxF, rfl⟩
      exact hrF F hF x ⟨hxF, trivial⟩
    · rintro y ⟨x, rfl⟩ U _ hyU
      exact ⟨{r ℱ x}, ⟨r ℱ x, hrD x trivial, rfl⟩, rfl, singleton_subset_iff.mpr hyU⟩
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    exact image_mono (hmono ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12)
  · intro ℱ hℱmono hℱ
    dsimp only [N]
    rw [hcont ℱ hℱmono hℱ, image_iUnion]

end TopologyByExample.OpenProblems.Solutions.TbeOp3127
