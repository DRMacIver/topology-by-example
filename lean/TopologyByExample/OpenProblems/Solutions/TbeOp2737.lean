/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# TBE-OP-2737: Monotone Sokolov property of the `ω`-modification of a scattered compactum

We prove `QagtPartQ2.TkachukScatteredCompactOmegaModMonotonicallySokolov` (Tkachuk, *Sixteen years
of `C_p`-theory*, QAGT 35(1), Problem 51, p. 29): for every compact Hausdorff scattered space `K`,
its `ω`-modification `(K, omegaModTopology K)` is monotonically Sokolov.

## Proof Overview

1. **Zero-dimensionality and `T35Space`:** Every compact Hausdorff scattered space `K` is totally
   disconnected (any preconnected subset with ≥ 2 points has a relatively isolated point whose
   regular neighborhood splits it), hence has a basis of clopen sets. Therefore `omegaModTopology K`
   has a clopen basis of countable intersections of `K`-clopen sets, making it Hausdorff and
   zero-dimensional, hence `T35Space`.
2. **Cantor–Bendixson rank:** Define `cbDeriv S : Ordinal.{0} → Set K` on `K`-clopen subsets `S`
   by transfinite recursion (`S`, `{x ∈ A | AccPt x (𝓟 A)}`, and intersections at limits). By
   `ScatteredSpace K`, `cbRank S := sInf {β | cbDeriv S β = ∅}` exists; for nonempty `K`-clopen
   `S`, compactness forces `cbRank S = α + 1` with `cbDeriv S α` finite and nonempty, and any
   `K`-clopen `T ⊆ S` avoiding `cbDeriv S α` satisfies `cbRank T < cbRank S`.
3. **Well-founded induction on `cbRank S`:** On every `K`-clopen `S`, construct an ambient
   retraction operator `r^S` and countable monotone `ω`-continuous range-superset operator `D^S`
   for countable `τ_ω`-closed families `ℱ`. Splitting `S` into a finite `K`-clopen partition
   isolating each point of `cbDeriv S α` reduces to `cbDeriv S α = {p}`. Fixing once for each
   `τ_ω`-closed `F ∌ p` a sequence `W_k(F)` of `K`-clopen neighborhoods of `p` with
   `⋂ k, W_k(F) ⊆ Fᶜ`, we partition `S` into `G = S ∩ ⋂_{F ∈ ℱ, p ∉ F, k} W_k(F)` (retracted to
   `p`) and countably many pairwise disjoint `K`-clopen slices `S_j ⊆ S \ {p}` belonging to the
   monotone `ω`-continuous family `𝒮(ℱ)` of finite differences of `S \ W_k(F)`. Setting
   `D^S(ℱ) = {p} ∪ ⋃_{T ∈ 𝒮(ℱ)} D^T(ℱ)` and `N(ℱ) = { {c} | c ∈ D^{univ}(ℱ) }` proves
   `IsMonotonicallySokolovSpace`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2737

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ2
open Set Topology Filter Cardinal

section ZeroDimAndOmegaMod

variable {K : Type} [tK : TopologicalSpace K]

/-- Every compact Hausdorff scattered space is totally disconnected. -/
lemma totallyDisconnected_of_compact_t2_scattered [CompactSpace K] [T2Space K]
    [ScatteredSpace K] : TotallyDisconnectedSpace K := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hne
  have hnotpp : ¬ Preperfect s := fun hpp ↦ by
    have hempty := ScatteredSpace.eq_empty_of_preperfect s hpp
    rw [hempty] at hx
    exact hx
  have hex_iso : ∃ a ∈ s, ¬ AccPt a (𝓟 s) := by
    by_contra hall
    push Not at hall
    exact hnotpp hall
  obtain ⟨a, has, ha_notacc⟩ := hex_iso
  rw [accPt_iff_nhds] at ha_notacc
  push Not at ha_notacc
  obtain ⟨U, hU_nhds, hU_only⟩ := ha_notacc
  obtain ⟨V, hV_nhds, hV_closed, hV_sub⟩ := exists_mem_nhds_isClosed_subset hU_nhds
  obtain ⟨W, hW_sub, hW_open, haW⟩ := mem_nhds_iff.mp hV_nhds
  let B : Set K := (closure W)ᶜ
  have hB_open : IsOpen B := isClosed_closure.isOpen_compl
  have hclW_sub : closure W ⊆ U :=
    subset_trans (closure_minimal hW_sub hV_closed) hV_sub
  have hcov : s ⊆ W ∪ B := by
    intro z hzs
    by_cases hza : z = a
    · exact Or.inl (hza ▸ haW)
    · refine Or.inr ?_
      intro hzcl
      exact hza (hU_only z ⟨hclW_sub hzcl, hzs⟩)
  have hb_ex : ∃ b ∈ s, b ≠ a := by
    by_cases hxa : x = a
    · exact ⟨y, hy, fun hya ↦ hne (hxa.trans hya.symm)⟩
    · exact ⟨x, hx, hxa⟩
  obtain ⟨b, hbs, hba⟩ := hb_ex
  have hbB : b ∈ B := fun hbcl ↦ hba (hU_only b ⟨hclW_sub hbcl, hbs⟩)
  obtain ⟨z, hzs, hzW, hzB⟩ := hs W B hW_open hB_open hcov ⟨a, has, haW⟩ ⟨b, hbs, hbB⟩
  exact hzB (subset_closure hzW)

/-- Every point of a compact Hausdorff scattered space has a clopen neighborhood base. -/
lemma exists_isClopen_mem_subset [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {x : K} {U : Set K} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ W : Set K, IsClopen W ∧ x ∈ W ∧ W ⊆ U := by
  have : TotallyDisconnectedSpace K := totallyDisconnected_of_compact_t2_scattered
  have hcc : connectedComponent x = {x} := connectedComponent_eq_singleton x
  let C : Set (Set K) := {W : Set K | IsClopen W ∧ x ∈ W}
  have hinter : ⋂₀ C = {x} := by
    rw [← hcc, connectedComponent_eq_iInter_isClopen x]
    ext y
    simp only [mem_sInter, mem_ofPred_eq, mem_iInter, C]
    exact ⟨fun h ⟨W, hW⟩ ↦ h W hW, fun h W hW ↦ h ⟨W, hW⟩⟩
  have hcov : Uᶜ ⊆ ⋃ W : C, (W.val)ᶜ := by
    intro y hy
    have hyx : y ≠ x := fun h ↦ hy (h ▸ hxU)
    have hnot : y ∉ ⋂₀ C := by rw [hinter]; exact hyx
    rw [mem_sInter] at hnot
    push Not at hnot
    obtain ⟨W, hWC, hyW⟩ := hnot
    exact mem_iUnion.mpr ⟨⟨W, hWC⟩, hyW⟩
  obtain ⟨F, hFcov⟩ := hU.isClosed_compl.isCompact.elim_finite_subcover
    (fun W : C ↦ (W.val)ᶜ) (fun W ↦ W.prop.1.isClosed.isOpen_compl) hcov
  let W : Set K := ⋂ V ∈ F, V.val
  refine ⟨W, ?_, ?_, ?_⟩
  · exact isClopen_biInter_finset fun V _ ↦ V.prop.1
  · simp only [W, mem_iInter]
    intro V _
    exact V.prop.2
  · intro y hyW
    by_contra hyU
    obtain ⟨V, hVF, hyV⟩ := mem_iUnion₂.mp (hFcov hyU)
    exact hyV (mem_iInter₂.mp hyW V hVF)

/-- Every `G_δ` neighborhood of `x` in a compact Hausdorff scattered space contains a countable
intersection of `K`-clopen neighborhoods of `x`. -/
lemma exists_iInter_isClopen_subset_isGδ [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {x : K} {G : Set K} (hG : IsGδ G) (hxG : x ∈ G) :
    ∃ W : ℕ → Set K, (∀ n, IsClopen (W n) ∧ x ∈ W n) ∧ (⋂ n, W n) ⊆ G := by
  obtain ⟨f, hfo, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hG
  have hchoose : ∀ n : ℕ, ∃ W : Set K, IsClopen W ∧ x ∈ W ∧ W ⊆ f n := fun n ↦
    exists_isClopen_mem_subset (hfo n) (mem_iInter.mp hxG n)
  choose W hWcl hWx hWsub using hchoose
  exact ⟨W, fun n ↦ ⟨hWcl n, hWx n⟩, iInter_mono hWsub⟩

/-- Every `omegaModTopology K`-open neighborhood of `x` contains a countable intersection of
`K`-clopen neighborhoods of `x`. -/
lemma exists_iInter_isClopen_subset_omegaOpen [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {x : K} {U : Set K} (hU : @IsOpen K (omegaModTopology K) U) (hxU : x ∈ U) :
    ∃ W : ℕ → Set K, (∀ n, IsClopen (W n) ∧ x ∈ W n) ∧ (⋂ n, W n) ⊆ U := by
  induction hU with
  | basic G hG =>
    exact exists_iInter_isClopen_subset_isGδ hG hxU
  | univ =>
    exact ⟨fun _ ↦ univ, fun _ ↦ ⟨isClopen_univ, trivial⟩, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨W₁, hW₁, hsub₁⟩ := ihs hxU.1
    obtain ⟨W₂, hW₂, hsub₂⟩ := iht hxU.2
    refine ⟨fun n ↦ W₁ n ∩ W₂ n,
      fun n ↦ ⟨(hW₁ n).1.inter (hW₂ n).1, (hW₁ n).2, (hW₂ n).2⟩, ?_⟩
    intro y hy
    exact ⟨hsub₁ (mem_iInter.mpr fun n ↦ (mem_iInter.mp hy n).1),
      hsub₂ (mem_iInter.mpr fun n ↦ (mem_iInter.mp hy n).2)⟩
  | sUnion S _ ih =>
    obtain ⟨s, hsS, hxs⟩ := hxU
    obtain ⟨W, hW, hsub⟩ := ih s hsS hxs
    exact ⟨W, hW, subset_trans hsub (subset_sUnion_of_mem hsS)⟩

/-- `omegaModTopology K` is finer than the original topology on `K`. -/
lemma omegaModTopology_le : omegaModTopology K ≤ tK := by
  intro U hU
  exact TopologicalSpace.isOpen_generateFrom_of_mem hU.isGδ

/-- Every countable intersection of `K`-clopen sets is clopen in `omegaModTopology K`. -/
lemma isClopen_omega_iInter_isClopen {W : ℕ → Set K} (hW : ∀ n, IsClopen (W n)) :
    @IsClopen K (omegaModTopology K) (⋂ n, W n) := by
  refine ⟨?_, ?_⟩
  · have hc : IsClosed (⋂ n, W n) := isClosed_iInter fun n ↦ (hW n).isClosed
    exact (@isOpen_compl_iff K _ (omegaModTopology K)).mp
      (omegaModTopology_le _ hc.isOpen_compl)
  · exact TopologicalSpace.isOpen_generateFrom_of_mem
      (IsGδ.iInter_of_isOpen fun n ↦ (hW n).isOpen)

/-- `(K, omegaModTopology K)` is Tychonoff (`T35Space`) whenever `K` is compact Hausdorff
scattered. -/
lemma t35Space_omegaMod [CompactSpace K] [T2Space K] [ScatteredSpace K] :
    @T35Space K (omegaModTopology K) := by
  have hT2 : @T2Space K (omegaModTopology K) := t2Space_antitone omegaModTopology_le inferInstance
  have hT0 : @T0Space K (omegaModTopology K) :=
    @T1Space.t0Space K (omegaModTopology K) (@T2Space.t1Space K (omegaModTopology K) hT2)
  have hCR : @CompletelyRegularSpace K (omegaModTopology K) := by
    refine @CompletelyRegularSpace.mk K (omegaModTopology K) ?_
    intro x F hFc hxF
    obtain ⟨W, hW, hsub⟩ := exists_iInter_isClopen_subset_omegaOpen
      ((@isOpen_compl_iff K F (omegaModTopology K)).mpr hFc) hxF
    let H : Set K := ⋂ n, W n
    have hHcl : @IsClopen K (omegaModTopology K) H :=
      isClopen_omega_iInter_isClopen fun n ↦ (hW n).1
    have hxH : x ∈ H := mem_iInter.mpr fun n ↦ (hW n).2
    classical
    let f : K → unitInterval := fun y ↦ if y ∈ H then 0 else 1
    have hfcont : @Continuous K unitInterval (omegaModTopology K) _ f := by
      rw [@continuous_def K unitInterval (omegaModTopology K) _]
      intro U _
      have heq : f ⁻¹' U = (if (0 : unitInterval) ∈ U then H else ∅) ∪
          (if (1 : unitInterval) ∈ U then Hᶜ else ∅) := by
        ext y
        by_cases hyH : y ∈ H <;> simp [f, hyH]
      rw [heq]
      refine @IsOpen.union K _ _ (omegaModTopology K) ?_ ?_
      · split_ifs
        · exact hHcl.2
        · exact @isOpen_empty K (omegaModTopology K)
      · split_ifs
        · exact (@isOpen_compl_iff K H (omegaModTopology K)).mpr hHcl.1
        · exact @isOpen_empty K (omegaModTopology K)
    refine ⟨f, hfcont, by simp [f, hxH], fun y hyF ↦ ?_⟩
    have hyH : y ∉ H := fun hy ↦ hsub hy hyF
    simp [f, hyH]
  exact @T35Space.mk K (omegaModTopology K) hT0 hCR

end ZeroDimAndOmegaMod

section CantorBendixson

variable {K : Type} [tK : TopologicalSpace K]

/-- Transfinite Cantor–Bendixson derivatives of a subset `S ⊆ K`. -/
noncomputable def cbDeriv (S : Set K) (β : Ordinal.{0}) : Set K :=
  Ordinal.limitRecOn β S
    (fun _ A ↦ {x ∈ A | AccPt x (𝓟 A)})
    (fun α _ f ↦ ⋂ γ : Set.Iio α, f γ.val γ.prop)

lemma cbDeriv_zero (S : Set K) : cbDeriv S 0 = S :=
  Ordinal.limitRecOn_zero _ _ _

lemma cbDeriv_add_one (S : Set K) (β : Ordinal.{0}) :
    cbDeriv S (β + 1) = {x ∈ cbDeriv S β | AccPt x (𝓟 (cbDeriv S β))} :=
  Ordinal.limitRecOn_add_one β _ _ _

lemma cbDeriv_limit (S : Set K) {α : Ordinal.{0}} (hα : Order.IsSuccLimit α) :
    cbDeriv S α = ⋂ γ : Set.Iio α, cbDeriv S γ.val :=
  Ordinal.limitRecOn_limit α _ _ _ hα

lemma cbDeriv_antitone (S : Set K) : Antitone (cbDeriv S) := by
  intro β γ hβγ
  induction γ using Ordinal.limitRecOn generalizing β with
  | zero =>
    have hβ0 : β = 0 := le_antisymm hβγ (bot_le : 0 ≤ β)
    rw [hβ0]
  | add_one δ ih =>
    rcases eq_or_lt_of_le hβγ with rfl | hlt
    · exact subset_rfl
    · have hle : β ≤ δ := Order.le_of_lt_succ (by simpa [Order.succ_eq_add_one] using hlt)
      rw [cbDeriv_add_one]
      exact subset_trans (fun _ hx ↦ hx.1) (ih hle)
  | limit α hα ih =>
    rcases eq_or_lt_of_le hβγ with rfl | hlt
    · exact subset_rfl
    · rw [cbDeriv_limit S hα]
      exact iInter_subset (fun γ : Set.Iio α ↦ cbDeriv S γ.val) ⟨β, hlt⟩

lemma isClosed_cbDeriv {S : Set K} (hS : IsClosed S) (β : Ordinal.{0}) :
    IsClosed (cbDeriv S β) := by
  induction β using Ordinal.limitRecOn with
  | zero => rw [cbDeriv_zero]; exact hS
  | add_one δ ih =>
    rw [cbDeriv_add_one, ← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    by_cases hxA : x ∈ cbDeriv S δ
    · have hnotacc' : ¬ AccPt x (𝓟 (cbDeriv S δ)) := fun h ↦ hx ⟨hxA, h⟩
      have hnotacc : ¬ AccPt x (𝓟 (cbDeriv S δ)) := hnotacc'
      rw [accPt_iff_nhds] at hnotacc
      push Not at hnotacc
      obtain ⟨U, hU_nhds, hU_only⟩ := hnotacc
      refine mem_of_superset hU_nhds fun y hyU hy ↦ ?_
      have hyx : y = x := hU_only y ⟨hyU, hy.1⟩
      exact hnotacc' (by rw [← hyx]; exact hy.2)
    · exact mem_of_superset (ih.isOpen_compl.mem_nhds hxA) fun y hyA hy ↦ hyA hy.1
  | limit α hα ih =>
    rw [cbDeriv_limit S hα]
    exact isClosed_iInter fun γ ↦ ih γ.val γ.prop

lemma cbDeriv_inter_of_isOpen {T S : Set K} (hT : IsOpen T) (hTS : T ⊆ S) (β : Ordinal.{0}) :
    cbDeriv T β = T ∩ cbDeriv S β := by
  induction β using Ordinal.limitRecOn with
  | zero =>
    rw [cbDeriv_zero, cbDeriv_zero, inter_eq_left.mpr hTS]
  | add_one δ ih =>
    rw [cbDeriv_add_one, cbDeriv_add_one, ih]
    ext x
    simp only [mem_ofPred_eq, mem_inter_iff]
    constructor
    · rintro ⟨⟨hxT, hxS⟩, hacc⟩
      exact ⟨hxT, hxS, hacc.mono (principal_mono.mpr inter_subset_right)⟩
    · rintro ⟨hxT, hxS, hacc⟩
      refine ⟨⟨hxT, hxS⟩, ?_⟩
      rw [accPt_iff_nhds] at hacc ⊢
      intro U hU
      obtain ⟨y, ⟨⟨hyU, hyT⟩, hyS⟩, hyne⟩ := hacc (U ∩ T) (inter_mem hU (hT.mem_nhds hxT))
      exact ⟨y, ⟨hyU, hyT, hyS⟩, hyne⟩
  | limit α hα ih =>
    rw [cbDeriv_limit T hα, cbDeriv_limit S hα]
    ext x
    simp only [mem_iInter, mem_inter_iff]
    have h0 : (0 : Ordinal.{0}) < α := hα.bot_lt
    constructor
    · intro h
      have hx0 := (ih 0 h0) ▸ h ⟨0, h0⟩
      exact ⟨hx0.1, fun γ ↦ ((ih γ.val γ.prop) ▸ h γ).2⟩
    · rintro ⟨hxT, hS⟩ γ
      rw [ih γ.val γ.prop]
      exact ⟨hxT, hS γ⟩

/-- In a scattered space, `cbDeriv S` eventually vanishes. -/
lemma exists_cbDeriv_eq_empty [ScatteredSpace K] (S : Set K) :
    ∃ β : Ordinal.{0}, cbDeriv S β = ∅ := by
  by_contra hne
  push Not at hne
  have hstep : ∀ β : Ordinal.{0}, ∃ x ∈ cbDeriv S β, x ∉ cbDeriv S (β + 1) := by
    intro β
    have hnotpp : ¬ Preperfect (cbDeriv S β) := fun hpp ↦
      (hne β).ne_empty (ScatteredSpace.eq_empty_of_preperfect _ hpp)
    have hex : ∃ x ∈ cbDeriv S β, ¬ AccPt x (𝓟 (cbDeriv S β)) := by
      by_contra hall; push Not at hall; exact hnotpp hall
    obtain ⟨x, hx, hnotacc⟩ := hex
    exact ⟨x, hx, by rw [cbDeriv_add_one]; exact fun h ↦ hnotacc h.2⟩
  choose f hf_in hf_not using hstep
  let κ : Cardinal.{0} := Order.succ (#K)
  let g : κ.out → K := fun a ↦ f (Ordinal.typein WellOrderingRel a)
  have hginj : Function.Injective g := by
    intro a₁ a₂ heq
    dsimp only [g] at heq
    by_contra hne_a
    rcases trichotomous_of WellOrderingRel a₁ a₂ with hlt | h | hlt
    · have holt : Ordinal.typein WellOrderingRel a₁ < Ordinal.typein WellOrderingRel a₂ :=
        (Ordinal.typein_lt_typein WellOrderingRel).mpr hlt
      have hsub : cbDeriv S (Ordinal.typein WellOrderingRel a₂) ⊆
          cbDeriv S (Ordinal.typein WellOrderingRel a₁ + 1) :=
        cbDeriv_antitone S (by simpa [Order.succ_eq_add_one] using Order.succ_le_of_lt holt)
      exact hf_not _ (heq ▸ hsub (hf_in _))
    · exact hne_a h
    · have holt : Ordinal.typein WellOrderingRel a₂ < Ordinal.typein WellOrderingRel a₁ :=
        (Ordinal.typein_lt_typein WellOrderingRel).mpr hlt
      have hsub : cbDeriv S (Ordinal.typein WellOrderingRel a₁) ⊆
          cbDeriv S (Ordinal.typein WellOrderingRel a₂ + 1) :=
        cbDeriv_antitone S (by simpa [Order.succ_eq_add_one] using Order.succ_le_of_lt holt)
      exact hf_not _ (heq.symm ▸ hsub (hf_in _))
  have hcard : #(κ.out) ≤ #K := Cardinal.mk_le_of_injective hginj
  rw [Cardinal.mk_out] at hcard
  exact not_lt_of_ge hcard (Order.lt_succ (#K))

/-- Cantor–Bendixson rank of `S ⊆ K`: least ordinal `β` with `cbDeriv S β = ∅`. -/
noncomputable def cbRank (S : Set K) : Ordinal.{0} :=
  sInf {β : Ordinal.{0} | cbDeriv S β = ∅}

lemma cbDeriv_cbRank_eq_empty [ScatteredSpace K] (S : Set K) :
    cbDeriv S (cbRank S) = ∅ :=
  csInf_mem (show {β : Ordinal.{0} | cbDeriv S β = ∅}.Nonempty from exists_cbDeriv_eq_empty S)

lemma cbRank_le_of_cbDeriv_eq_empty {S : Set K} {β : Ordinal.{0}} (h : cbDeriv S β = ∅) :
    cbRank S ≤ β :=
  csInf_le (OrderBot.bddBelow _) h

lemma cbDeriv_nonempty_of_lt_cbRank {S : Set K} {β : Ordinal.{0}} (h : β < cbRank S) :
    (cbDeriv S β).Nonempty := by
  by_contra hempty
  rw [Set.not_nonempty_iff_eq_empty] at hempty
  exact not_le_of_gt h (cbRank_le_of_cbDeriv_eq_empty hempty)

/-- For a nonempty closed subset `S` of a compact scattered space, `cbRank S = α + 1`
where `cbDeriv S α` is nonempty and finite. -/
lemma cbRank_eq_succ_and_finite [CompactSpace K] [ScatteredSpace K]
    {S : Set K} (hSclosed : IsClosed S) (hSne : S.Nonempty) :
    ∃ α : Ordinal.{0}, cbRank S = α + 1 ∧
      (cbDeriv S α).Nonempty ∧ (cbDeriv S α).Finite := by
  have hne0 : cbRank S ≠ 0 := by
    intro h0
    have := cbDeriv_cbRank_eq_empty S
    rw [h0, cbDeriv_zero] at this
    exact hSne.ne_empty this
  have hnotlim : ¬ Order.IsSuccLimit (cbRank S) := by
    intro hlim
    have hdir : Directed (· ⊇ ·) (fun β : Set.Iio (cbRank S) ↦ cbDeriv S β.val) := by
      intro β₁ β₂
      refine ⟨⟨max β₁.val β₂.val, Set.mem_Iio.mpr (max_lt β₁.prop β₂.prop)⟩,
        cbDeriv_antitone S (le_max_left _ _), cbDeriv_antitone S (le_max_right _ _)⟩
    have : Nonempty (Set.Iio (cbRank S)) := ⟨⟨0, hlim.bot_lt⟩⟩
    have hne_inter : (⋂ β : Set.Iio (cbRank S), cbDeriv S β.val).Nonempty :=
      IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        (fun β : Set.Iio (cbRank S) ↦ cbDeriv S β.val) hdir
        (fun β : Set.Iio (cbRank S) ↦ cbDeriv_nonempty_of_lt_cbRank β.prop)
        (fun β : Set.Iio (cbRank S) ↦ (isClosed_cbDeriv hSclosed β.val).isCompact)
        (fun β : Set.Iio (cbRank S) ↦ isClosed_cbDeriv hSclosed β.val)
    rw [← cbDeriv_limit S hlim, cbDeriv_cbRank_eq_empty S] at hne_inter
    exact hne_inter.ne_empty rfl
  rcases Ordinal.zero_or_succ_or_isSuccLimit (cbRank S) with h0 | ⟨α, hα⟩ | hlim
  · exact absurd h0 hne0
  · have hαeq : cbRank S = α + 1 := by
      rw [← hα, Order.succ_eq_add_one]
    have hαlt : α < cbRank S := by
      rw [hαeq, ← Order.succ_eq_add_one]
      exact Order.lt_succ α
    have hαne : (cbDeriv S α).Nonempty := cbDeriv_nonempty_of_lt_cbRank hαlt
    have hαfin : (cbDeriv S α).Finite := by
      have hsucc_empty : cbDeriv S (α + 1) = ∅ := hαeq ▸ cbDeriv_cbRank_eq_empty S
      have hiso : ∀ x ∈ cbDeriv S α,
          ∃ U : Set K, IsOpen U ∧ x ∈ U ∧ U ∩ cbDeriv S α = {x} := by
        intro x hx
        have hnotacc : ¬ AccPt x (𝓟 (cbDeriv S α)) := by
          intro hacc
          have : x ∈ cbDeriv S (α + 1) := by rw [cbDeriv_add_one]; exact ⟨hx, hacc⟩
          rw [hsucc_empty] at this
          exact this
        rw [accPt_iff_nhds] at hnotacc
        push Not at hnotacc
        obtain ⟨V, hVnhds, hVonly⟩ := hnotacc
        obtain ⟨U, hUV, hUo, hxU⟩ := mem_nhds_iff.mp hVnhds
        refine ⟨U, hUo, hxU, ?_⟩
        ext y
        exact ⟨fun ⟨hyU, hyA⟩ ↦ hVonly y ⟨hUV hyU, hyA⟩, fun hy ↦ hy ▸ ⟨hxU, hx⟩⟩
      choose U hUo hxU hUint using hiso
      have hcov : cbDeriv S α ⊆ ⋃ x : cbDeriv S α, U x.val x.prop :=
        fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxU x hx⟩
      obtain ⟨F, hFcov⟩ := (isClosed_cbDeriv hSclosed α).isCompact.elim_finite_subcover
        (fun x : cbDeriv S α ↦ U x.val x.prop) (fun x ↦ hUo x.val x.prop) hcov
      have hsub : cbDeriv S α ⊆ (Subtype.val '' (F : Set (cbDeriv S α))) := by
        intro x hx
        obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hFcov hx)
        have heq : x = y.val := by
          have : x ∈ U y.val y.prop ∩ cbDeriv S α := ⟨hxy, hx⟩
          rw [hUint y.val y.prop] at this
          exact this
        exact ⟨y, hyF, heq.symm⟩
      exact (F.finite_toSet.image Subtype.val).subset hsub
    exact ⟨α, hαeq, hαne, hαfin⟩
  · exact absurd hlim hnotlim

lemma cbRank_lt_of_clopen_disjoint_top {T S : Set K} {α : Ordinal.{0}}
    (hT : IsOpen T) (hTS : T ⊆ S) (hSrank : cbRank S = α + 1)
    (hdisj : Disjoint T (cbDeriv S α)) : cbRank T < cbRank S := by
  have hTα : cbDeriv T α = ∅ := by
    rw [cbDeriv_inter_of_isOpen hT hTS α]
    exact Set.disjoint_iff_inter_eq_empty.mp hdisj
  have hlt : α < cbRank S := by
    rw [hSrank, ← Order.succ_eq_add_one]
    exact Order.lt_succ α
  exact lt_of_le_of_lt (cbRank_le_of_cbDeriv_eq_empty hTα) hlt

end CantorBendixson

section MonotoneSokolovInduction

variable {K : Type} [tK : TopologicalSpace K]

/-- Ambient monotone Sokolov retraction and range-superset data on a subset `S ⊆ K`,
operating on countable `omegaModTopology K`-closed families. -/
def HasMonoSokolovData (S : Set K) : Prop :=
  ∃ (r : Set (Set K) → K → K) (D : Set (Set K) → Set K),
    (∀ ℱ : Set (Set K), ℱ.Countable → (∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) →
      (∀ x ∈ S, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) (r ℱ) x) ∧
      (∀ x ∈ S, r ℱ x ∈ S) ∧
      (∀ x ∈ S, r ℱ (r ℱ x) = r ℱ x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ S, r ℱ x ∈ F) ∧
      (D ℱ).Countable ∧ (∀ x ∈ S, r ℱ x ∈ D ℱ)) ∧
    (∀ ℱ₁ ℱ₂ : Set (Set K), ℱ₁.Countable → ℱ₂.Countable →
      (∀ F ∈ ℱ₁, @IsClosed K (omegaModTopology K) F) →
      (∀ F ∈ ℱ₂, @IsClosed K (omegaModTopology K) F) →
      ℱ₁ ⊆ ℱ₂ → D ℱ₁ ⊆ D ℱ₂) ∧
    (∀ ℱ : ℕ → Set (Set K), Monotone ℱ →
      (∀ n, (ℱ n).Countable ∧ ∀ F ∈ ℱ n, @IsClosed K (omegaModTopology K) F) →
      D (⋃ n, ℱ n) = ⋃ n, D (ℱ n))

/-- Finite `K`-clopen partition isolating each point of a finite subset `A ⊆ S`. -/
lemma exists_clopen_partition_of_finite [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {S A : Set K} (hS : IsClopen S) (hAS : A ⊆ S) (hAfin : A.Finite) (hAne : A.Nonempty) :
    ∃ (n : ℕ) (P : Fin (n + 1) → Set K) (p : Fin (n + 1) → K),
      (∀ i, IsClopen (P i) ∧ P i ⊆ S ∧ p i ∈ P i ∧ P i ∩ A = {p i}) ∧
      Pairwise (fun i j ↦ Disjoint (P i) (P j)) ∧
      ⋃ i, P i = S := by
  classical
  have hAne_fin : hAfin.toFinset.Nonempty := by
    obtain ⟨a, ha⟩ := hAne
    exact ⟨a, hAfin.mem_toFinset.mpr ha⟩
  let F : Finset K := hAfin.toFinset
  have hFcard : 0 < F.card := Finset.card_pos.mpr hAne_fin
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hFcard)
  let e : Fin (n + 1) ≃ F := (Fintype.equivFinOfCardEq (by simp [hn])).symm
  let p : Fin (n + 1) → K := fun i ↦ (e i).val
  have hpA : ∀ i, p i ∈ A := fun i ↦ hAfin.mem_toFinset.mp (e i).prop
  have hpinj : Function.Injective p := fun i j h ↦ e.injective (Subtype.ext h)
  have hpsurj : ∀ a ∈ A, ∃ i, p i = a := fun a ha ↦
    ⟨e.symm ⟨a, hAfin.mem_toFinset.mpr ha⟩, by simp [p]⟩
  have hchoose : ∀ i : Fin (n + 1), ∃ U : Set K, IsClopen U ∧ p i ∈ U ∧ U ⊆ S ∧
      ∀ j : Fin (n + 1), j ≠ i → p j ∉ U := by
    intro i
    let O : Set K := S \ (A \ {p i})
    have hOopen : IsOpen O := hS.isOpen.sdiff (hAfin.subset sdiff_subset).isClosed
    have hpO : p i ∈ O := ⟨hAS (hpA i), fun h ↦ h.2 rfl⟩
    obtain ⟨U, hUcl, hpU, hUO⟩ := exists_isClopen_mem_subset hOopen hpO
    refine ⟨U, hUcl, hpU, subset_trans hUO sdiff_subset, fun j hji hpjU ↦ ?_⟩
    exact (hUO hpjU).2 ⟨hpA j, fun h ↦ hji (hpinj h)⟩
  choose U hUcl hpU hUS hUavoid using hchoose
  let Q : Fin (n + 1) → Set K := fun i ↦ U i \ ⋃ j : Fin (n + 1), if j < i then U j else ∅
  have hQcl : ∀ i, IsClopen (Q i) := fun i ↦
    (hUcl i).diff (isClopen_iUnion_of_finite fun j ↦ by
      split_ifs
      · exact hUcl j
      · exact isClopen_empty)
  have hQsub : ∀ i, Q i ⊆ S := fun i ↦ subset_trans sdiff_subset (hUS i)
  have hpQ : ∀ i, p i ∈ Q i := fun i ↦ by
    refine ⟨hpU i, ?_⟩
    simp only [mem_iUnion, not_exists]
    intro j
    split_ifs with hji
    · exact hUavoid j i (ne_of_gt hji)
    · exact notMem_empty _
  have hQdisj : Pairwise fun i j ↦ Disjoint (Q i) (Q j) := by
    intro i j hij
    rw [Set.disjoint_left]
    intro x hxi hxj
    rcases lt_or_gt_of_ne hij with hlt | hgt
    · exact hxj.2 (mem_iUnion.mpr ⟨i, by simp [hlt, hxi.1]⟩)
    · exact hxi.2 (mem_iUnion.mpr ⟨j, by simp [hgt, hxj.1]⟩)
  let R : Set K := S \ ⋃ i : Fin (n + 1), Q i
  have hRcl : IsClopen R := hS.diff (isClopen_iUnion_of_finite hQcl)
  let P : Fin (n + 1) → Set K := fun i ↦ if i = 0 then Q 0 ∪ R else Q i
  refine ⟨n, P, p, ?_, ?_, ?_⟩
  · intro i
    refine ⟨?_, ?_, ?_, ?_⟩
    · dsimp only [P]; split_ifs
      · exact (hQcl 0).union hRcl
      · exact hQcl i
    · dsimp only [P]; split_ifs
      · exact union_subset (hQsub 0) sdiff_subset
      · exact hQsub i
    · dsimp only [P]; split_ifs with hi0
      · exact Or.inl (hi0 ▸ hpQ i)
      · exact hpQ i
    · ext x
      simp only [mem_inter_iff, mem_singleton_iff]
      constructor
      · rintro ⟨hxP, hxA⟩
        obtain ⟨j, rfl⟩ := hpsurj x hxA
        by_cases hji : j = i
        · exact congrArg p hji
        · exfalso
          dsimp only [P] at hxP
          split_ifs at hxP with hi0
          · rcases hxP with hxQ0 | hxR
            · exact Set.disjoint_left.mp (hQdisj (hi0 ▸ hji)) (hpQ j) hxQ0
            · exact hxR.2 (mem_iUnion.mpr ⟨j, hpQ j⟩)
          · exact Set.disjoint_left.mp (hQdisj hji) (hpQ j) hxP
      · rintro rfl
        refine ⟨?_, hpA i⟩
        dsimp only [P]; split_ifs with hi0
        · exact Or.inl (hi0 ▸ hpQ i)
        · exact hpQ i
  · intro i j hij
    rw [Set.disjoint_left]
    intro x hxi hxj
    dsimp only [P] at hxi hxj
    by_cases hi0 : i = 0 <;> by_cases hj0 : j = 0 <;> simp only [hi0, hj0, ↓reduceIte] at hxi hxj
    · exact hij (hi0.trans hj0.symm)
    · rcases hxi with hxQ0 | hxR
      · exact Set.disjoint_left.mp (hQdisj (hi0 ▸ hij)) hxQ0 hxj
      · exact hxR.2 (mem_iUnion.mpr ⟨j, hxj⟩)
    · rcases hxj with hxQ0 | hxR
      · exact Set.disjoint_left.mp (hQdisj (hj0 ▸ hij)) hxi hxQ0
      · exact hxR.2 (mem_iUnion.mpr ⟨i, hxi⟩)
    · exact Set.disjoint_left.mp (hQdisj hij) hxi hxj
  · ext x
    simp only [mem_iUnion]
    constructor
    · rintro ⟨i, hxi⟩
      dsimp only [P] at hxi
      split_ifs at hxi
      · exact union_subset (hQsub 0) sdiff_subset hxi
      · exact hQsub i hxi
    · intro hxS
      by_cases hmem : x ∈ ⋃ i : Fin (n + 1), Q i
      · obtain ⟨i, hxi⟩ := mem_iUnion.mp hmem
        refine ⟨i, ?_⟩
        dsimp only [P]; split_ifs with hi0
        · exact Or.inl (hi0 ▸ hxi)
        · exact hxi
      · exact ⟨0, by simp [P, R, hxS, hmem]⟩

/-- Gluing `HasMonoSokolovData` across a finite pairwise disjoint `K`-clopen partition. -/
lemma hasMonoSokolovData_of_finite_clopen_partition
    {S : Set K} {n : ℕ} {P : Fin (n + 1) → Set K}
    (hPcl : ∀ i, IsClopen (P i))
    (hPdisj : Pairwise fun i j ↦ Disjoint (P i) (P j))
    (hPcov : ⋃ i, P i = S)
    (hPdata : ∀ i, HasMonoSokolovData (P i)) :
    HasMonoSokolovData S := by
  classical
  choose rP DP hPmain hPmono hPcont using hPdata
  let r : Set (Set K) → K → K := fun ℱ x ↦
    if hx : ∃ i, x ∈ P i then rP hx.choose ℱ x else x
  let D : Set (Set K) → Set K := fun ℱ ↦ ⋃ i, DP i ℱ
  have hr_eq : ∀ (ℱ : Set (Set K)) (i : Fin (n + 1)) {x : K},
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
      have hPi_om : @IsOpen K (omegaModTopology K) (P i) :=
        omegaModTopology_le _ (hPcl i).isOpen
      have heq_ev : r ℱ =ᶠ[@nhds K (omegaModTopology K) x] rP i ℱ :=
        Filter.eventually_of_mem (@IsOpen.mem_nhds K (omegaModTopology K) _ _ hPi_om hxi)
          fun y hy ↦ hr_eq ℱ i hy
      exact @ContinuousAt.congr K K (omegaModTopology K) (omegaModTopology K) _ _ _
        ((hPmain i ℱ hℱcnt hℱcl).1 x hxi) heq_ev.symm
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

/-- Finite-difference slice `(S \ W F k) \ ⋃ q ∈ L, (S \ W q.1 q.2)`. -/
def sliceOf (S : Set K) (W : Set K → ℕ → Set K)
    (F : Set K) (k : ℕ) (L : List (Set K × ℕ)) : Set K :=
  (S \ W F k) \ ⋃ q ∈ L, (S \ W q.1 q.2)

/-- Monotone `ω`-continuous family of finite-difference `K`-clopen slices inside `S \ {p}`. -/
def sliceFamily (S : Set K) (p : K) (W : Set K → ℕ → Set K)
    (ℱ : Set (Set K)) : Set (Set K) :=
  {T | ∃ (F : Set K) (k : ℕ) (L : List (Set K × ℕ)),
    (F ∈ ℱ ∧ p ∉ F) ∧ (∀ q ∈ L, q.1 ∈ ℱ ∧ p ∉ q.1) ∧ T = sliceOf S W F k L}

lemma sliceFamily_prop {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    (hScl : IsClopen S) (hWcl : ∀ F k, IsClopen (W F k) ∧ p ∈ W F k)
    (ℱ : Set (Set K)) {T : Set K} (hT : T ∈ sliceFamily S p W ℱ) :
    IsClopen T ∧ T ⊆ S ∧ p ∉ T := by
  rcases hT with ⟨F, k, L, _, _, rfl⟩
  refine ⟨(hScl.diff (hWcl F k).1).diff ?_,
    subset_trans sdiff_subset sdiff_subset,
    fun hp ↦ hp.1.2 (hWcl F k).2⟩
  have heq : (⋃ q ∈ L, S \ W q.1 q.2) =
      ⋃ i : Fin L.length, S \ W (L[i]).1 (L[i]).2 := by
    ext x
    simp only [mem_iUnion, List.mem_iff_getElem]
    exact ⟨fun ⟨q, ⟨i, hi, hqi⟩, hx⟩ ↦ ⟨⟨i, hi⟩, hqi ▸ hx⟩,
      fun ⟨⟨i, hi⟩, hx⟩ ↦ ⟨L[i], ⟨i, hi, rfl⟩, hx⟩⟩
  rw [heq]
  exact isClopen_iUnion_of_finite fun i ↦ hScl.diff (hWcl (L[i]).1 (L[i]).2).1

omit tK in
lemma sliceFamily_countable {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    {ℱ : Set (Set K)} (hℱcnt : ℱ.Countable) : (sliceFamily S p W ℱ).Countable := by
  have : Countable ℱ := hℱcnt.to_subtype
  let g : (ℱ × ℕ) × List (ℱ × ℕ) → Set K :=
    fun ⟨⟨F, k⟩, L⟩ ↦ sliceOf S W F.val k (L.map fun q ↦ (q.1.val, q.2))
  refine (Set.countable_range g).mono ?_
  rintro T ⟨F, k, L, ⟨hFℱ, _⟩, hL, rfl⟩
  have hL_ex : ∃ L' : List (ℱ × ℕ), L'.map (fun q ↦ (q.1.val, q.2)) = L := by
    induction L with
    | nil => exact ⟨[], rfl⟩
    | cons q qs ih =>
      obtain ⟨L', hL'⟩ := ih fun r hr ↦ hL r (List.mem_cons_of_mem q hr)
      exact ⟨(⟨q.1, (hL q List.mem_cons_self).1⟩, q.2) :: L', by simp [hL']⟩
  obtain ⟨L', hL'⟩ := hL_ex
  exact ⟨((⟨F, hFℱ⟩, k), L'), by simp [g, hL']⟩

omit tK in
lemma sliceFamily_mono {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    {ℱ₁ ℱ₂ : Set (Set K)} (h12 : ℱ₁ ⊆ ℱ₂) :
    sliceFamily S p W ℱ₁ ⊆ sliceFamily S p W ℱ₂ := by
  rintro T ⟨F, k, L, ⟨hF, hpF⟩, hL, rfl⟩
  exact ⟨F, k, L, ⟨h12 hF, hpF⟩, fun q hq ↦ ⟨h12 (hL q hq).1, (hL q hq).2⟩, rfl⟩

omit tK in
lemma sliceFamily_iUnion {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    {ℱ : ℕ → Set (Set K)} (hmono : Monotone ℱ) :
    sliceFamily S p W (⋃ n, ℱ n) = ⋃ n, sliceFamily S p W (ℱ n) := by
  ext T
  constructor
  · rintro ⟨F, k, L, ⟨hF, hpF⟩, hL, rfl⟩
    obtain ⟨n₀, hn₀⟩ := mem_iUnion.mp hF
    have hL_bound : ∃ N : ℕ, ∀ q ∈ L, q.1 ∈ ℱ N := by
      induction L with
      | nil => exact ⟨0, by simp⟩
      | cons q qs ih =>
        obtain ⟨N₁, hN₁⟩ := mem_iUnion.mp (hL q List.mem_cons_self).1
        obtain ⟨N₂, hN₂⟩ := ih fun r hr ↦ hL r (List.mem_cons_of_mem q hr)
        refine ⟨max N₁ N₂, fun r hr ↦ ?_⟩
        rcases List.mem_cons.mp hr with rfl | hr'
        · exact hmono (le_max_left _ _) hN₁
        · exact hmono (le_max_right _ _) (hN₂ r hr')
    obtain ⟨N, hN⟩ := hL_bound
    exact mem_iUnion.mpr ⟨max n₀ N, F, k, L, ⟨hmono (le_max_left _ _) hn₀, hpF⟩,
      fun q hq ↦ ⟨hmono (le_max_right _ _) (hN q hq), (hL q hq).2⟩, rfl⟩
  · intro hT
    obtain ⟨n, hn⟩ := mem_iUnion.mp hT
    exact sliceFamily_mono (subset_iUnion ℱ n) hn

/-- Construction of a single retraction `f : K → K` on `S` for a countable `τ_ω`-closed family
`ℱ`, given fixed neighborhood sequences `W` around `p` and recursive retractions `rT` on slices. -/
lemma exists_retraction_singleton_top
    {S : Set K} {p : K} {W : Set K → ℕ → Set K}
    {rT : Set K → Set (Set K) → K → K} {DT : Set K → Set (Set K) → Set K}
    (hScl : IsClopen S) (hpS : p ∈ S)
    (hWcl : ∀ F k, IsClopen (W F k) ∧ p ∈ W F k)
    (hWsub : ∀ F, (@IsClosed K (omegaModTopology K) F ∧ p ∉ F) → (⋂ k, W F k) ⊆ Fᶜ)
    (hTspec : ∀ T, IsClopen T → T ⊆ S → p ∉ T →
      ∀ ℱ : Set (Set K), ℱ.Countable → (∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) →
        (∀ x ∈ T, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) (rT T ℱ) x) ∧
        (∀ x ∈ T, rT T ℱ x ∈ T) ∧
        (∀ x ∈ T, rT T ℱ (rT T ℱ x) = rT T ℱ x) ∧
        (∀ F ∈ ℱ, ∀ x ∈ F ∩ T, rT T ℱ x ∈ F) ∧
        (∀ x ∈ T, rT T ℱ x ∈ DT T ℱ))
    {ℱ : Set (Set K)} (hℱcnt : ℱ.Countable)
    (hℱcl : ∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) :
    ∃ f : K → K,
      (∀ x ∈ S, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) f x) ∧
      (∀ x ∈ S, f x ∈ S) ∧
      (∀ x ∈ S, f (f x) = f x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ S, f x ∈ F) ∧
      (∀ x ∈ S, f x ∈ ({p} ∪ ⋃ T ∈ sliceFamily S p W ℱ, DT T ℱ)) := by
  classical
  let A : Set (Set K × ℕ) := {q | q.1 ∈ ℱ ∧ p ∉ q.1}
  by_cases hAne : A.Nonempty
  · have hAcnt : A.Countable :=
      (hℱcnt.prod countable_univ).mono fun q hq ↦ Set.mem_prod.mpr ⟨hq.1, Set.mem_univ _⟩
    obtain ⟨e, he⟩ := hAcnt.exists_eq_range hAne
    have he_mem : ∀ j, (e j).1 ∈ ℱ ∧ p ∉ (e j).1 := fun j ↦ by
      have h1 : e j ∈ A := by rw [he]; exact mem_range_self j
      exact h1
    let V : ℕ → Set K := fun j ↦ W (e j).1 (e j).2
    let G : Set K := S ∩ ⋂ j : ℕ, V j
    let Sl : ℕ → Set K := fun j ↦ sliceOf S W (e j).1 (e j).2 ((List.range j).map e)
    have hSl_mem : ∀ j, Sl j ∈ sliceFamily S p W ℱ := fun j ↦ by
      refine ⟨(e j).1, (e j).2, (List.range j).map e, he_mem j, ?_, rfl⟩
      intro q hq
      obtain ⟨i, _, rfl⟩ := List.mem_map.mp hq
      exact he_mem i
    have hSl_eq : ∀ j x, x ∈ Sl j ↔ x ∈ S ∧ x ∉ V j ∧ ∀ i < j, x ∈ V i := by
      intro j x
      simp only [Sl, sliceOf, V, Set.mem_sdiff, Set.mem_iUnion₂, List.mem_map, List.mem_range]
      constructor
      · rintro ⟨⟨hxS, hxVj⟩, hnot⟩
        refine ⟨hxS, hxVj, fun i hij ↦ ?_⟩
        by_contra hxi
        exact hnot ⟨e i, ⟨i, hij, rfl⟩, hxS, hxi⟩
      · rintro ⟨hxS, hxVj, hprev⟩
        refine ⟨⟨hxS, hxVj⟩, ?_⟩
        rintro ⟨_, ⟨i, hij, rfl⟩, _, hxi⟩
        exact hxi (hprev i hij)
    have hG_om : @IsOpen K (omegaModTopology K) G :=
      @IsOpen.inter K (omegaModTopology K) _ _ (omegaModTopology_le _ hScl.isOpen)
        (isClopen_omega_iInter_isClopen fun j ↦ (hWcl (e j).1 (e j).2).1).2
    have hSl_om : ∀ j, @IsOpen K (omegaModTopology K) (Sl j) := fun j ↦
      omegaModTopology_le _ (sliceFamily_prop hScl hWcl ℱ (hSl_mem j)).1.isOpen
    have hG_disj : ∀ j, Disjoint G (Sl j) := fun j ↦ by
      rw [Set.disjoint_left]
      intro x hxG hxSl
      exact ((hSl_eq j x).mp hxSl).2.1 (mem_iInter.mp hxG.2 j)
    have hSl_disj : Pairwise fun j₁ j₂ ↦ Disjoint (Sl j₁) (Sl j₂) := by
      intro j₁ j₂ hne
      rw [Set.disjoint_left]
      intro x hx1 hx2
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact ((hSl_eq j₁ x).mp hx1).2.1 (((hSl_eq j₂ x).mp hx2).2.2 j₁ hlt)
      · exact ((hSl_eq j₂ x).mp hx2).2.1 (((hSl_eq j₁ x).mp hx1).2.2 j₂ hgt)
    have hpG : p ∈ G := ⟨hpS, mem_iInter.mpr fun j ↦ (hWcl (e j).1 (e j).2).2⟩
    have hcov : ∀ x ∈ S, x ∈ G ∨ ∃ j, x ∈ Sl j := by
      intro x hxS
      by_cases hxG : x ∈ G
      · exact Or.inl hxG
      · refine Or.inr ?_
        have hex : ∃ j, x ∉ V j := by
          by_contra hall
          push Not at hall
          exact hxG ⟨hxS, mem_iInter.mpr hall⟩
        let j := Nat.find hex
        refine ⟨j, (hSl_eq j x).mpr ⟨hxS, Nat.find_spec hex, fun i hij ↦ ?_⟩⟩
        by_contra hxi
        exact Nat.find_min hex hij hxi
    let f : K → K := fun x ↦ if hx : ∃ j, x ∈ Sl j then rT (Sl hx.choose) ℱ x else p
    have hf_G : ∀ x ∈ G, f x = p := fun x hxG ↦ by
      have hnot : ¬ ∃ j, x ∈ Sl j := fun ⟨j, hxj⟩ ↦ Set.disjoint_left.mp (hG_disj j) hxG hxj
      dsimp only [f]
      simp only [hnot, ↓reduceDIte]
    have hf_Sl : ∀ j {x}, x ∈ Sl j → f x = rT (Sl j) ℱ x := fun j x hxj ↦ by
      have hex : ∃ i, x ∈ Sl i := ⟨j, hxj⟩
      dsimp only [f]
      simp only [hex, ↓reduceDIte]
      have heq : hex.choose = j := by
        by_contra hne
        exact Set.disjoint_left.mp (hSl_disj hne) hex.choose_spec hxj
      rw [heq]
    refine ⟨f, ?_, ?_, ?_, ?_, ?_⟩
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · have hev : f =ᶠ[@nhds K (omegaModTopology K) x] fun _ ↦ p :=
          Filter.eventually_of_mem (@IsOpen.mem_nhds K (omegaModTopology K) _ _ hG_om hxG) hf_G
        exact @ContinuousAt.congr K K (omegaModTopology K) (omegaModTopology K) _ _ _
          (@continuousAt_const K K (omegaModTopology K) (omegaModTopology K) x p) hev.symm
      · have hev : f =ᶠ[@nhds K (omegaModTopology K) x] rT (Sl j) ℱ :=
          Filter.eventually_of_mem
            (@IsOpen.mem_nhds K (omegaModTopology K) _ _ (hSl_om j) hxj) fun y hy ↦ hf_Sl j hy
        have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        exact @ContinuousAt.congr K K (omegaModTopology K) (omegaModTopology K) _ _ _
          ((hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl).1 x hxj) hev.symm
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]; exact hpS
      · rw [hf_Sl j hxj]
        have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        exact hpr.2.1 ((hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl).2.1 x hxj)
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG, hf_G p hpG]
      · have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        have hsp := hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl
        rw [hf_Sl j hxj, hf_Sl j (hsp.2.1 x hxj)]
        exact hsp.2.2.1 x hxj
    · intro F hFℱ x ⟨hxF, hxS⟩
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]
        by_contra hpF
        have hxW : x ∈ ⋂ k, W F k := mem_iInter.mpr fun k ↦ by
          have hmemA : (F, k) ∈ A := ⟨hFℱ, hpF⟩
          rw [he] at hmemA
          obtain ⟨j, hj⟩ := hmemA
          have hxj := mem_iInter.mp hxG.2 j
          simpa [V, hj] using hxj
        exact hWsub F ⟨hℱcl F hFℱ, hpF⟩ hxW hxF
      · rw [hf_Sl j hxj]
        have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        exact (hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl).2.2.2.1 F hFℱ x ⟨hxF, hxj⟩
    · intro x hxS
      rcases hcov x hxS with hxG | ⟨j, hxj⟩
      · rw [hf_G x hxG]; exact Or.inl rfl
      · rw [hf_Sl j hxj]
        have hpr := sliceFamily_prop hScl hWcl ℱ (hSl_mem j)
        have hmem := (hTspec (Sl j) hpr.1 hpr.2.1 hpr.2.2 ℱ hℱcnt hℱcl).2.2.2.2 x hxj
        exact Or.inr (mem_iUnion₂.mpr ⟨Sl j, hSl_mem j, hmem⟩)
  · refine ⟨fun _ ↦ p, fun _ _ ↦ @continuousAt_const K K (omegaModTopology K)
      (omegaModTopology K) _ _, fun _ _ ↦ hpS, fun _ _ ↦ rfl, ?_, fun _ _ ↦ Or.inl rfl⟩
    intro F hFℱ _ _
    by_contra hpF
    exact hAne ⟨(F, 0), hFℱ, hpF⟩

/-- Single-top-point induction step: if `S` is `K`-clopen with `p ∈ S` and every `K`-clopen
`T ⊆ S` avoiding `p` has `HasMonoSokolovData T`, then `HasMonoSokolovData S`. -/
lemma hasMonoSokolovData_of_singleton_top [CompactSpace K] [T2Space K] [ScatteredSpace K]
    {S : Set K} {p : K} (hScl : IsClopen S) (hpS : p ∈ S)
    (hIH : ∀ T : Set K, IsClopen T → T ⊆ S → p ∉ T → HasMonoSokolovData T) :
    HasMonoSokolovData S := by
  classical
  have hW_ex : ∀ F : Set K, ∃ W : ℕ → Set K,
      (∀ k, IsClopen (W k) ∧ p ∈ W k) ∧
      ((@IsClosed K (omegaModTopology K) F ∧ p ∉ F) → (⋂ k, W k) ⊆ Fᶜ) := by
    intro F
    by_cases h : @IsClosed K (omegaModTopology K) F ∧ p ∉ F
    · obtain ⟨W, hW, hsub⟩ := exists_iInter_isClopen_subset_omegaOpen
        ((@isOpen_compl_iff K F (omegaModTopology K)).mpr h.1) h.2
      exact ⟨W, hW, fun _ ↦ hsub⟩
    · exact ⟨fun _ ↦ univ, fun _ ↦ ⟨isClopen_univ, trivial⟩, fun h' ↦ absurd h' h⟩
  choose W hWcl hWsub using hW_ex
  have hSub_ex : ∀ T : Set K, ∃ (rT : Set (Set K) → K → K) (DT : Set (Set K) → Set K),
      (IsClopen T ∧ T ⊆ S ∧ p ∉ T) →
      (∀ ℱ : Set (Set K), ℱ.Countable → (∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) →
        (∀ x ∈ T, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) (rT ℱ) x) ∧
        (∀ x ∈ T, rT ℱ x ∈ T) ∧
        (∀ x ∈ T, rT ℱ (rT ℱ x) = rT ℱ x) ∧
        (∀ F ∈ ℱ, ∀ x ∈ F ∩ T, rT ℱ x ∈ F) ∧
        (DT ℱ).Countable ∧ (∀ x ∈ T, rT ℱ x ∈ DT ℱ)) ∧
      (∀ ℱ₁ ℱ₂ : Set (Set K), ℱ₁.Countable → ℱ₂.Countable →
        (∀ F ∈ ℱ₁, @IsClosed K (omegaModTopology K) F) →
        (∀ F ∈ ℱ₂, @IsClosed K (omegaModTopology K) F) →
        ℱ₁ ⊆ ℱ₂ → DT ℱ₁ ⊆ DT ℱ₂) ∧
      (∀ ℱ : ℕ → Set (Set K), Monotone ℱ →
        (∀ n, (ℱ n).Countable ∧ ∀ F ∈ ℱ n, @IsClosed K (omegaModTopology K) F) →
        DT (⋃ n, ℱ n) = ⋃ n, DT (ℱ n)) := by
    intro T
    by_cases h : IsClopen T ∧ T ⊆ S ∧ p ∉ T
    · obtain ⟨rT, DT, h1, h2, h3⟩ := hIH T h.1 h.2.1 h.2.2
      exact ⟨rT, DT, fun _ ↦ ⟨h1, h2, h3⟩⟩
    · exact ⟨fun _ x ↦ x, fun _ ↦ ∅, fun h' ↦ absurd h' h⟩
  choose rT DT hTspec using hSub_ex
  let D : Set (Set K) → Set K := fun ℱ ↦ {p} ∪ ⋃ T ∈ sliceFamily S p W ℱ, DT T ℱ
  have hr_ex : ∀ ℱ : Set (Set K), ∃ f : K → K,
      (ℱ.Countable ∧ ∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F) →
      (∀ x ∈ S, @ContinuousAt K K (omegaModTopology K) (omegaModTopology K) f x) ∧
      (∀ x ∈ S, f x ∈ S) ∧
      (∀ x ∈ S, f (f x) = f x) ∧
      (∀ F ∈ ℱ, ∀ x ∈ F ∩ S, f x ∈ F) ∧
      (∀ x ∈ S, f x ∈ D ℱ) := by
    intro ℱ
    by_cases hℱ : ℱ.Countable ∧ ∀ F ∈ ℱ, @IsClosed K (omegaModTopology K) F
    · obtain ⟨f, hf⟩ := exists_retraction_singleton_top hScl hpS hWcl hWsub
        (fun T hTcl hTS hpT ℱ' hℱ'c hℱ'cl ↦ by
          have h1 := (hTspec T ⟨hTcl, hTS, hpT⟩).1 ℱ' hℱ'c hℱ'cl
          exact ⟨h1.1, h1.2.1, h1.2.2.1, h1.2.2.2.1, h1.2.2.2.2.2⟩) hℱ.1 hℱ.2
      exact ⟨f, fun _ ↦ hf⟩
    · exact ⟨fun x ↦ x, fun h' ↦ absurd h' hℱ⟩
  choose r hr_spec using hr_ex
  refine ⟨r, D, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    have hmain := hr_spec ℱ ⟨hℱcnt, hℱcl⟩
    refine ⟨hmain.1, hmain.2.1, hmain.2.2.1, hmain.2.2.2.1, ?_, hmain.2.2.2.2⟩
    refine (countable_singleton p).union ((sliceFamily_countable hℱcnt).biUnion fun T hT ↦ ?_)
    exact ((hTspec T (sliceFamily_prop hScl hWcl ℱ hT)).1 ℱ hℱcnt hℱcl).2.2.2.2.1
  · intro ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12
    refine union_subset_union_right {p} ?_
    rintro x hx
    obtain ⟨T, hT1, hxT⟩ := mem_iUnion₂.mp hx
    refine mem_iUnion₂.mpr ⟨T, sliceFamily_mono h12 hT1, ?_⟩
    exact (hTspec T (sliceFamily_prop hScl hWcl ℱ₁ hT1)).2.1 ℱ₁ ℱ₂ h1c h2c h1cl h2cl h12 hxT
  · intro ℱ hmono hℱ
    have hUcnt : (⋃ n, ℱ n).Countable := countable_iUnion fun n ↦ (hℱ n).1
    have hUcl : ∀ F ∈ ⋃ n, ℱ n, @IsClosed K (omegaModTopology K) F := by
      rintro F hF
      obtain ⟨n, hn⟩ := mem_iUnion.mp hF
      exact (hℱ n).2 F hn
    ext x
    constructor
    · rintro (rfl | hx)
      · exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
      · obtain ⟨T, hT, hxT⟩ := mem_iUnion₂.mp hx
        rw [sliceFamily_iUnion hmono] at hT
        obtain ⟨n₀, hn₀⟩ := mem_iUnion.mp hT
        have hTpr := sliceFamily_prop hScl hWcl (ℱ n₀) hn₀
        rw [(hTspec T hTpr).2.2 ℱ hmono hℱ] at hxT
        obtain ⟨n₁, hn₁⟩ := mem_iUnion.mp hxT
        let n := max n₀ n₁
        refine mem_iUnion.mpr ⟨n, Or.inr (mem_iUnion₂.mpr ⟨T,
          sliceFamily_mono (hmono (le_max_left _ _)) hn₀, ?_⟩)⟩
        exact (hTspec T hTpr).2.1 (ℱ n₁) (ℱ n) (hℱ n₁).1 (hℱ n).1 (hℱ n₁).2 (hℱ n).2
          (hmono (le_max_right _ _)) hn₁
    · intro hx
      obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      rcases hn with rfl | hxT
      · exact Or.inl rfl
      · obtain ⟨T, hTn, hxDT⟩ := mem_iUnion₂.mp hxT
        refine Or.inr (mem_iUnion₂.mpr ⟨T, sliceFamily_mono (subset_iUnion ℱ n) hTn, ?_⟩)
        exact (hTspec T (sliceFamily_prop hScl hWcl (ℱ n) hTn)).2.1 (ℱ n) (⋃ m, ℱ m)
          (hℱ n).1 hUcnt (hℱ n).2 hUcl (subset_iUnion ℱ n) hxDT

/-- Well-founded induction on `cbRank S` proving `HasMonoSokolovData S` for every `K`-clopen `S`. -/
lemma hasMonoSokolovData_of_isClopen [CompactSpace K] [T2Space K] [ScatteredSpace K] :
    ∀ (θ : Ordinal.{0}) (S : Set K), IsClopen S → cbRank S = θ → HasMonoSokolovData S := by
  intro θ
  induction θ using WellFoundedLT.induction with
  | ind θ ih =>
    intro S hScl hSrank
    by_cases hSne : S.Nonempty
    · obtain ⟨α, hαeq, hαne, hαfin⟩ := cbRank_eq_succ_and_finite hScl.isClosed hSne
      have hαsub : cbDeriv S α ⊆ S := by
        have h0 : (0 : Ordinal.{0}) ≤ α := bot_le
        have h1 := cbDeriv_antitone S h0
        rwa [cbDeriv_zero] at h1
      obtain ⟨n, P, p, hPinfo, hPdisj, hPcov⟩ :=
        exists_clopen_partition_of_finite hScl hαsub hαfin hαne
      refine hasMonoSokolovData_of_finite_clopen_partition (fun i ↦ (hPinfo i).1) hPdisj hPcov ?_
      intro i
      refine hasMonoSokolovData_of_singleton_top (hPinfo i).1 (hPinfo i).2.2.1 ?_
      intro T hTcl hTP hpT
      have hdisj : Disjoint T (cbDeriv S α) := by
        rw [Set.disjoint_left]
        intro x hxT hxα
        have hxp : x = p i := by
          have : x ∈ P i ∩ cbDeriv S α := ⟨hTP hxT, hxα⟩
          rw [(hPinfo i).2.2.2] at this
          exact this
        exact hpT (hxp ▸ hxT)
      have hTrank : cbRank T < θ :=
        hSrank ▸ cbRank_lt_of_clopen_disjoint_top hTcl.isOpen
          (subset_trans hTP (hPinfo i).2.1) hαeq hdisj
      exact ih (cbRank T) hTrank T hTcl rfl
    · rw [Set.not_nonempty_iff_eq_empty] at hSne
      subst hSne
      refine ⟨fun _ x ↦ x, fun _ ↦ ∅, ?_, fun _ _ _ _ _ _ _ ↦ subset_rfl,
        fun _ _ _ ↦ by simp⟩
      intro _ _ _
      exact ⟨fun _ h ↦ h.elim, fun _ h ↦ h.elim, fun _ h ↦ h.elim,
        fun _ _ _ h ↦ h.2.elim, countable_empty, fun _ h ↦ h.elim⟩

end MonotoneSokolovInduction

/-- **TBE-OP-2737** is true: the `ω`-modification of every scattered compact Hausdorff space
is monotonically Sokolov. -/
theorem proved : QagtPartQ2.TkachukScatteredCompactOmegaModMonotonicallySokolov := by
  intro K tK hcomp hT2 hscat
  refine ⟨t35Space_omegaMod, ?_⟩
  obtain ⟨r, D, hmain, hmono, hcont⟩ :=
    hasMonoSokolovData_of_isClopen (cbRank (univ : Set K)) univ isClopen_univ rfl
  let N : Set (Set K) → Set (Set K) := fun ℱ ↦ (fun c : K ↦ ({c} : Set K)) '' D ℱ
  refine ⟨r, N, ?_, ?_, ?_⟩
  · intro ℱ hℱcnt hℱcl
    obtain ⟨hrc, _, hrid, hrF, hDcnt, hrD⟩ := hmain ℱ hℱcnt hℱcl
    refine ⟨?_, fun x ↦ hrid x trivial, ?_, hDcnt.image _, ?_⟩
    · rw [@continuous_iff_continuousAt K K (omegaModTopology K) (omegaModTopology K)]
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

end TopologyByExample.OpenProblems.Solutions.TbeOp2737
