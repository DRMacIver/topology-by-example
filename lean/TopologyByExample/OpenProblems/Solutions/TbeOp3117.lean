/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# TBE-OP-3117: Finite spaces need not have trivial `Z`-concordance

We disprove `Opit2Ch01To17.GeorgiouIliadisMynardFiniteSpaceConcordanceTrivial`
(Georgiou–Iliadis–Mynard, Open Problems in Topology II, Ch. 3, Problem 9 (finite case), p. 18):
there exist a topological space `Y` and a finite space `Z` (`Fin 3` with the 3-point Alexandroff
chain topology) such that `isbellTopology Y Z ≠ greatestSplittingTopology Y Z`.

## Counterexample

- `Z := Fin 3` with the upper-set topology `chain3Top` (open sets `∅, {2}, {1, 2}, univ`).
- `Y₁ := ℕ → ℕ` (Baire space, product of discrete `ℕ`), `Y₂ := {U : Set Y₁ // IsOpen U}` with the
  Scott topology `scottTop`, and `Y := Y₁ ⊕ Y₂`.
- Define `𝒲 := {f ∈ C(Y, Z) | U(f) ∈ ℋ(f)}` where `U(f) = {y₁ | f (inl y₁) = 2} ∈ Y₂` and
  `ℋ(f) = {u : Y₂ | 1 ≤ f (inr u)} ∈ 𝒪(Y₂)`.
- `𝒲` is open in `greatestSplittingTopology Y Z` because `{(t, y₁) | g(t, inl y₁) = 2}` has
  slices captured by finite subcovers of the Scott-open set `B_{t₀}`.
- `𝒲` is not open in `isbellTopology Y Z`: any finite Isbell neighborhood of `f₀` (mapping `Y₁`
  to `2` and `ℋ₀ = {u | 0 ∈ u}` to `1`, rest `0`) yields Scott-open `𝒜 ⊆ Y₂` (`univ ∈ 𝒜`) and
  `ℬ ⊆ 𝒪(Y₂)` (`ℋ₀ ∈ ℬ`) with `u ∈ 𝒜 → ℋ ∈ ℬ → u ∈ ℋ`. Recursively choosing bounds `g : ℕ → ℕ`
  with `C_n = {s | ∀ j < n, s j ≤ g j} ∈ 𝒜` and covering `ℋ₀ = ⋃_k {u | 0 ∈ u ∧ z_k ∈ u}` (where
  `z_k(k) = g(k) + 1`, `0` elsewhere) extracts a finite subcover `⋃_{k ∈ K} ℒ_k ∈ ℬ`; choosing
  `n > max K` forces `C_n ∈ ℒ_k` for some `k ∈ K`, contradicting `z_k ∉ C_n`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3117

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open Set Topology

/-- The 3-point Alexandroff chain topology on `Fin 3`: open sets are upward-closed subsets
(`∅`, `{2}`, `{1, 2}`, `univ`). -/
@[instance_reducible]
def chain3Top : TopologicalSpace (Fin 3) where
  IsOpen W := ∀ a b : Fin 3, a ∈ W → a ≤ b → b ∈ W
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter U V hU hV a b hab hle := ⟨hU a b hab.1 hle, hV a b hab.2 hle⟩
  isOpen_sUnion S hS a b ha hle := by
    obtain ⟨U, hUS, haU⟩ := mem_sUnion.mp ha
    exact mem_sUnion.mpr ⟨U, hUS, hS U hUS a b haU hle⟩

lemma isOpen_chain3_eq2 : @IsOpen (Fin 3) chain3Top ({(2 : Fin 3)}) := by
  intro a b ha hle
  rw [mem_singleton_iff] at ha ⊢
  subst ha
  exact le_antisymm (by omega) hle

lemma isOpen_chain3_ge1 : @IsOpen (Fin 3) chain3Top {z : Fin 3 | (1 : Fin 3) ≤ z} :=
  fun _ _ ha hle ↦ le_trans ha hle

lemma chain3_open_cases {W : Set (Fin 3)} (hW : @IsOpen (Fin 3) chain3Top W) :
    W = ∅ ∨ W = {(2 : Fin 3)} ∨ W = {z : Fin 3 | (1 : Fin 3) ≤ z} ∨ W = univ := by
  by_cases h0 : (0 : Fin 3) ∈ W
  · right; right; right
    ext z; simp only [mem_univ, iff_true]
    exact hW 0 z h0 (Fin.zero_le z)
  · by_cases h1 : (1 : Fin 3) ∈ W
    · right; right; left
      ext z
      fin_cases z
      · exact iff_of_false h0 (by decide)
      · exact iff_of_true h1 (by decide)
      · exact iff_of_true (hW 1 2 h1 (by decide)) (by decide)
    · by_cases h2 : (2 : Fin 3) ∈ W
      · right; left
        ext z
        fin_cases z
        · exact iff_of_false h0 (by decide)
        · exact iff_of_false h1 (by decide)
        · exact iff_of_true h2 rfl
      · left
        ext z
        fin_cases z
        · exact iff_of_false h0 id
        · exact iff_of_false h1 id
        · exact iff_of_false h2 id

/-- The Baire space `ℕ → ℕ` (product topology of discrete `ℕ`). -/
abbrev BaireSpace := ℕ → ℕ

/-- The poset of open subsets of `BaireSpace`. -/
abbrev OpenBaire := {U : Set BaireSpace // IsOpen U}

/-- Union of a family of open subsets of `BaireSpace`, packaged as an `OpenBaire`. -/
def openBiUnion {ι : Type*} (S : Set ι) (f : ι → OpenBaire) : OpenBaire :=
  ⟨⋃ i ∈ S, (f i).val, isOpen_biUnion fun i _ ↦ (f i).property⟩

/-- The Scott topology on `OpenBaire`. -/
@[instance_reducible]
def scottTop : TopologicalSpace OpenBaire where
  IsOpen ℋ :=
    (∀ u ∈ ℋ, ∀ v : OpenBaire, u.val ⊆ v.val → v ∈ ℋ) ∧
    (∀ 𝒰 : Set OpenBaire, openBiUnion 𝒰 id ∈ ℋ →
      ∃ F : Finset OpenBaire, (∀ u ∈ F, u ∈ 𝒰) ∧ openBiUnion (F : Set OpenBaire) id ∈ ℋ)
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ _ ↦ ⟨∅, by simp, trivial⟩⟩
  isOpen_inter ℋ₁ ℋ₂ h₁ h₂ := by
    refine ⟨fun u hu v huv ↦ ⟨h₁.1 u hu.1 v huv, h₂.1 u hu.2 v huv⟩, fun 𝒰 hU ↦ ?_⟩
    obtain ⟨F₁, hF₁sub, hF₁mem⟩ := h₁.2 𝒰 hU.1
    obtain ⟨F₂, hF₂sub, hF₂mem⟩ := h₂.2 𝒰 hU.2
    classical
    refine ⟨F₁ ∪ F₂, fun u hu ↦ ?_, ?_, ?_⟩
    · rcases Finset.mem_union.mp hu with h | h
      · exact hF₁sub u h
      · exact hF₂sub u h
    · refine h₁.1 _ hF₁mem _ ?_
      exact biUnion_subset_biUnion_left fun u hu ↦ Finset.mem_coe.mpr (Finset.mem_union_left F₂ hu)
    · refine h₂.1 _ hF₂mem _ ?_
      exact biUnion_subset_biUnion_left fun u hu ↦ Finset.mem_coe.mpr (Finset.mem_union_right F₁ hu)
  isOpen_sUnion S hS := by
    refine ⟨fun u hu v huv ↦ ?_, fun 𝒰 hU ↦ ?_⟩
    · obtain ⟨ℋ, hℋS, huℋ⟩ := mem_sUnion.mp hu
      exact mem_sUnion.mpr ⟨ℋ, hℋS, (hS ℋ hℋS).1 u huℋ v huv⟩
    · obtain ⟨ℋ, hℋS, hUℋ⟩ := mem_sUnion.mp hU
      obtain ⟨F, hFsub, hFmem⟩ := (hS ℋ hℋS).2 𝒰 hUℋ
      exact ⟨F, hFsub, mem_sUnion.mpr ⟨ℋ, hℋS, hFmem⟩⟩

/-- The counterexample domain `Y = BaireSpace ⊕ OpenBaire`. -/
abbrev SumY := BaireSpace ⊕ OpenBaire

/-- The disjoint union topology on `SumY`. -/
@[instance_reducible]
def sumYTop : TopologicalSpace SumY :=
  @instTopologicalSpaceSum BaireSpace OpenBaire inferInstance scottTop

/-- For `f ∈ C(SumY, Fin 3)`, the open subset `{y₁ | f (inl y₁) = 2}` of `BaireSpace`. -/
def leftOpen (f : @ContinuousMap SumY (Fin 3) sumYTop chain3Top) : OpenBaire :=
  ⟨{y₁ : BaireSpace | f (Sum.inl y₁) = 2}, by
    let : TopologicalSpace OpenBaire := scottTop
    let : TopologicalSpace SumY := sumYTop
    let : TopologicalSpace (Fin 3) := chain3Top
    have hc : Continuous (fun y₁ : BaireSpace ↦ f (Sum.inl y₁)) :=
      f.continuous.comp continuous_inl
    exact isOpen_chain3_eq2.preimage hc⟩

/-- The evaluation-membership set `𝒲 = {f ∈ C(SumY, Fin 3) | 1 ≤ f (inr (leftOpen f))}`. -/
def evalSet : Set (@ContinuousMap SumY (Fin 3) sumYTop chain3Top) :=
  {f | (1 : Fin 3) ≤ f (Sum.inr (leftOpen f))}

/-- Part 1: `evalSet` is open in `greatestSplittingTopology SumY (Fin 3)`. -/
lemma isOpen_greatestSplitting_evalSet :
    @IsOpen (@ContinuousMap SumY (Fin 3) sumYTop chain3Top)
      (@greatestSplittingTopology SumY (Fin 3) sumYTop chain3Top) evalSet := by
  let : TopologicalSpace OpenBaire := scottTop
  let tY : TopologicalSpace SumY := sumYTop
  let tZ : TopologicalSpace (Fin 3) := chain3Top
  let τW : TopologicalSpace (@ContinuousMap SumY (Fin 3) tY tZ) :=
    TopologicalSpace.generateFrom {evalSet}
  have hle : @greatestSplittingTopology SumY (Fin 3) tY tZ ≤ τW := by
    refine sInf_le ?_
    intro T tT g hg
    let : TopologicalSpace T := tT
    let : TopologicalSpace (@ContinuousMap SumY (Fin 3) tY tZ) := τW
    rw [continuous_generateFrom_iff]
    rintro S hS
    rw [mem_singleton_iff.mp hS]
    rw [isOpen_iff_forall_mem_open]
    intro t₀ ht₀
    let A : Set (T × BaireSpace) := {p | g (p.1, Sum.inl p.2) = 2}
    let B : Set (T × OpenBaire) := {p | (1 : Fin 3) ≤ g (p.1, Sum.inr p.2)}
    have hAo : IsOpen A :=
      isOpen_chain3_eq2.preimage
        (hg.comp (continuous_fst.prodMk (continuous_inl.comp continuous_snd)))
    have hBo : IsOpen B :=
      isOpen_chain3_ge1.preimage
        (hg.comp (continuous_fst.prodMk (continuous_inr.comp continuous_snd)))
    let Bt₀ : Set OpenBaire := {u | (t₀, u) ∈ B}
    have hBt₀_open : @IsOpen OpenBaire scottTop Bt₀ :=
      hBo.preimage (continuous_const.prodMk continuous_id)
    let At₀ : OpenBaire :=
      ⟨{y₁ : BaireSpace | (t₀, y₁) ∈ A}, hAo.preimage (continuous_const.prodMk continuous_id)⟩
    have hAt₀_mem : At₀ ∈ Bt₀ := ht₀
    let 𝒰 : Set OpenBaire := {u | ∃ N : Set T, IsOpen N ∧ t₀ ∈ N ∧ N ×ˢ u.val ⊆ A}
    have hunion : openBiUnion 𝒰 id = At₀ := by
      apply Subtype.ext
      ext y₁
      simp only [openBiUnion, id_eq, mem_iUnion, exists_prop]
      constructor
      · rintro ⟨u, ⟨N, _, ht₀N, hNA⟩, hy₁u⟩
        exact hNA ⟨ht₀N, hy₁u⟩
      · intro hy₁A
        obtain ⟨N, V, hNo, hVo, ht₀N, hy₁V, hNVsub⟩ := isOpen_prod_iff.mp hAo t₀ y₁ hy₁A
        exact ⟨⟨V, hVo⟩, ⟨N, hNo, ht₀N, hNVsub⟩, hy₁V⟩
    have hUmem : openBiUnion 𝒰 id ∈ Bt₀ := hunion.symm ▸ hAt₀_mem
    obtain ⟨F, hFsub, hFmem⟩ := hBt₀_open.2 𝒰 hUmem
    let uStar : OpenBaire := openBiUnion (F : Set OpenBaire) id
    have hchoose : ∀ u : OpenBaire, u ∈ F → ∃ N : Set T, IsOpen N ∧ t₀ ∈ N ∧ N ×ˢ u.val ⊆ A :=
      fun u hu ↦ hFsub u hu
    choose N hNo ht₀N hNA using hchoose
    let N₁ : Set T := ⋂ u ∈ F.attach, N u.val u.property
    have hN₁o : IsOpen N₁ := isOpen_biInter_finset fun u _ ↦ hNo u.val u.property
    have ht₀N₁ : t₀ ∈ N₁ := by
      simp only [N₁, mem_iInter]
      exact fun u _ ↦ ht₀N u.val u.property
    have hN₁A : N₁ ×ˢ uStar.val ⊆ A := by
      rintro ⟨t, y₁⟩ ⟨htN₁, hy₁⟩
      simp only [uStar, openBiUnion, id_eq, mem_iUnion, Finset.mem_coe] at hy₁
      obtain ⟨u, huF, hy₁u⟩ := hy₁
      have htNu : t ∈ N u huF := by
        simp only [N₁, mem_iInter] at htN₁
        exact htN₁ ⟨u, huF⟩ (Finset.mem_attach F ⟨u, huF⟩)
      exact hNA u huF ⟨htNu, hy₁u⟩
    obtain ⟨N₂, ℋ', hN₂o, hℋ'o, ht₀N₂, huStarℋ', hN₂B⟩ :=
      isOpen_prod_iff.mp hBo t₀ uStar hFmem
    refine ⟨N₁ ∩ N₂, ?_, hN₁o.inter hN₂o, ⟨ht₀N₁, ht₀N₂⟩⟩
    intro t ⟨htN₁, htN₂⟩
    let At : OpenBaire :=
      ⟨{y₁ : BaireSpace | (t, y₁) ∈ A}, hAo.preimage (continuous_const.prodMk continuous_id)⟩
    have hsub : uStar.val ⊆ At.val := fun y₁ hy₁ ↦ hN₁A ⟨htN₁, hy₁⟩
    have hAtℋ' : At ∈ ℋ' := hℋ'o.1 uStar huStarℋ' At hsub
    exact hN₂B (show (t, At) ∈ N₂ ×ˢ ℋ' from ⟨htN₂, hAtℋ'⟩)
  exact hle evalSet (TopologicalSpace.isOpen_generateFrom_of_mem (mem_singleton evalSet))

/-- Build a continuous map `SumY → Fin 3` from `u : OpenBaire` and Scott-open
`ℋ : Set OpenBaire`. -/
noncomputable def mkMap (u : OpenBaire) (ℋ : Set OpenBaire)
    (hℋ : @IsOpen OpenBaire scottTop ℋ) :
    @ContinuousMap SumY (Fin 3) sumYTop chain3Top := by
  classical
  let : TopologicalSpace OpenBaire := scottTop
  let : TopologicalSpace SumY := sumYTop
  let : TopologicalSpace (Fin 3) := chain3Top
  let f : SumY → Fin 3 := fun y ↦ match y with
    | Sum.inl y₁ => if y₁ ∈ u.val then 2 else 1
    | Sum.inr v => if v ∈ ℋ then 1 else 0
  have hf : Continuous f := by
    rw [continuous_def]
    intro W hWo
    rcases chain3_open_cases hWo with rfl | rfl | rfl | rfl
    · exact isOpen_empty
    · have heq : f ⁻¹' ({(2 : Fin 3)}) = Sum.inl '' u.val := by
        ext y
        cases y with
        | inl y₁ =>
          by_cases h : y₁ ∈ u.val <;> simp [f, h]
        | inr v =>
          by_cases h : v ∈ ℋ <;> simp [f, h]
      rw [heq]
      exact isOpenMap_inl u.val u.property
    · have heq : f ⁻¹' {z : Fin 3 | (1 : Fin 3) ≤ z} =
          (Sum.inl '' (univ : Set BaireSpace)) ∪ (Sum.inr '' ℋ) := by
        ext y
        cases y with
        | inl y₁ =>
          by_cases h : y₁ ∈ u.val <;> simp [f, h]
        | inr v =>
          by_cases h : v ∈ ℋ <;> simp [f, h]
      rw [heq]
      exact (isOpenMap_inl univ isOpen_univ).union (isOpenMap_inr ℋ hℋ)
    · exact isOpen_univ
  exact ⟨f, hf⟩

lemma mkMap_preimage_eq2 (u : OpenBaire) (ℋ : Set OpenBaire)
    (hℋ : @IsOpen OpenBaire scottTop ℋ) :
    {y : SumY | mkMap u ℋ hℋ y = 2} = Sum.inl '' u.val := by
  classical
  ext y
  cases y with
  | inl y₁ => by_cases h : y₁ ∈ u.val <;> simp [mkMap, h]
  | inr v => by_cases h : v ∈ ℋ <;> simp [mkMap, h]

lemma mkMap_preimage_ge1 (u : OpenBaire) (ℋ : Set OpenBaire)
    (hℋ : @IsOpen OpenBaire scottTop ℋ) :
    {y : SumY | (1 : Fin 3) ≤ mkMap u ℋ hℋ y} =
      (Sum.inl '' (univ : Set BaireSpace)) ∪ (Sum.inr '' ℋ) := by
  classical
  ext y
  cases y with
  | inl y₁ => by_cases h : y₁ ∈ u.val <;> simp [mkMap, h]
  | inr v => by_cases h : v ∈ ℋ <;> simp [mkMap, h]

lemma mkMap_mem_evalSet_iff (u : OpenBaire) (ℋ : Set OpenBaire)
    (hℋ : @IsOpen OpenBaire scottTop ℋ) :
    mkMap u ℋ hℋ ∈ evalSet ↔ u ∈ ℋ := by
  classical
  have hleft : leftOpen (mkMap u ℋ hℋ) = u := by
    apply Subtype.ext
    ext y₁
    by_cases h : y₁ ∈ u.val <;> simp [leftOpen, mkMap, h]
  change (1 : Fin 3) ≤ mkMap u ℋ hℋ (Sum.inr (leftOpen (mkMap u ℋ hℋ))) ↔ u ∈ ℋ
  rw [hleft]
  by_cases h : u ∈ ℋ <;> simp [mkMap, h]

/-- The open cylinder `{s : BaireSpace | ∀ j < n, s j ≤ g j}` packaged as an `OpenBaire`. -/
def cylOpen (n : ℕ) (g : ℕ → ℕ) : OpenBaire :=
  ⟨{s : BaireSpace | ∀ j < n, s j ≤ g j}, by
    have heq : {s : BaireSpace | ∀ j < n, s j ≤ g j} =
        ⋂ j ∈ (Finset.range n : Set ℕ), {s : BaireSpace | s j ≤ g j} := by
      ext s; simp
    rw [heq]
    refine isOpen_biInter_finset fun j _ ↦ ?_
    exact (isOpen_discrete {k : ℕ | k ≤ g j}).preimage (continuous_apply (A := fun _ ↦ ℕ) j)⟩

/-- From a Scott-open `𝒜 ⊆ OpenBaire` containing `univ`, recursively build `g : ℕ → ℕ` such that
`cylOpen n g ∈ 𝒜` for every `n : ℕ`. -/
lemma exists_bound_cylOpen {𝒜 : Set OpenBaire} (h𝒜 : @IsOpen OpenBaire scottTop 𝒜)
    (huniv : (⟨univ, isOpen_univ⟩ : OpenBaire) ∈ 𝒜) :
    ∃ g : ℕ → ℕ, ∀ n : ℕ, cylOpen n g ∈ 𝒜 := by
  have hstep : ∀ (n : ℕ) (f : ℕ → ℕ), cylOpen n f ∈ 𝒜 →
      ∃ m : ℕ, cylOpen (n + 1) (fun j ↦ if j = n then m else f j) ∈ 𝒜 := by
    intro n f hf
    let 𝒰 : Set OpenBaire :=
      range fun m : ℕ ↦ cylOpen (n + 1) (fun j ↦ if j = n then m else f j)
    have hunion : openBiUnion 𝒰 id = cylOpen n f := by
      apply Subtype.ext
      ext s
      simp only [openBiUnion, id_eq, mem_iUnion, exists_prop, 𝒰, mem_range]
      constructor
      · rintro ⟨_, ⟨m, rfl⟩, hs⟩
        intro j hj
        have hjm := hs j (Nat.lt_succ_of_lt hj)
        simpa [Nat.ne_of_lt hj] using hjm
      · intro hs
        refine ⟨_, ⟨s n, rfl⟩, fun j hj ↦ ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
        · simpa [Nat.ne_of_lt hlt] using hs j hlt
        · simp
    obtain ⟨F, hFsub, hFmem⟩ := h𝒜.2 𝒰 (hunion.symm ▸ hf)
    have hchoose : ∀ u : OpenBaire, u ∈ F →
        ∃ m : ℕ, cylOpen (n + 1) (fun j ↦ if j = n then m else f j) = u :=
      fun u hu ↦ hFsub u hu
    choose idx hidx using hchoose
    let M : ℕ := F.attach.sup fun u ↦ idx u.val u.property
    refine ⟨M, h𝒜.1 _ hFmem _ ?_⟩
    intro s hs
    simp only [openBiUnion, id_eq, mem_iUnion, Finset.mem_coe] at hs
    obtain ⟨u, huF, hsu⟩ := hs
    rw [← hidx u huF] at hsu
    intro j hj
    rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
    · have h1 := hsu j hj
      simpa [Nat.ne_of_lt hlt] using h1
    · have h1 : s j ≤ idx u huF := by simpa using hsu j hj
      have h2 : idx u huF ≤ M := Finset.le_sup (f := fun x : {x // x ∈ F} ↦ idx x.val x.property)
        (Finset.mem_attach F ⟨u, huF⟩)
      simpa using le_trans h1 h2
  let State (n : ℕ) := {f : ℕ → ℕ // cylOpen n f ∈ 𝒜}
  let base : State 0 := ⟨fun _ ↦ 0, by
    have : cylOpen 0 (fun _ ↦ 0) = ⟨univ, isOpen_univ⟩ := by
      apply Subtype.ext; ext s; simp [cylOpen]
    rw [this]; exact huniv⟩
  let next : ∀ n : ℕ, State n → State (n + 1) := fun n st ↦
    let m := Classical.choose (hstep n st.val st.property)
    ⟨fun j ↦ if j = n then m else st.val j, Classical.choose_spec (hstep n st.val st.property)⟩
  let seq : ∀ n : ℕ, State n := fun n ↦ Nat.rec base next n
  have hagree : ∀ (n m j : ℕ), j < n → n ≤ m → (seq m).val j = (seq n).val j := by
    intro n m j hjn hnm
    induction hnm with
    | refl => rfl
    | @step k hnk ih =>
      have hne : j ≠ k := Nat.ne_of_lt (lt_of_lt_of_le hjn hnk)
      have hval : (seq (k + 1)).val j = (seq k).val j := by
        change (if j = k then _ else (seq k).val j) = (seq k).val j
        simp [hne]
      exact hval.trans ih
  refine ⟨fun j ↦ (seq (j + 1)).val j, fun n ↦ ?_⟩
  have heq : cylOpen n (fun j ↦ (seq (j + 1)).val j) = cylOpen n (seq n).val := by
    apply Subtype.ext
    ext s
    change (∀ j < n, s j ≤ (seq (j + 1)).val j) ↔ ∀ j < n, s j ≤ (seq n).val j
    constructor <;> intro hs j hj
    · rw [hagree (j + 1) n j (Nat.lt_succ_self j) hj]; exact hs j hj
    · rw [← hagree (j + 1) n j (Nat.lt_succ_self j) hj]; exact hs j hj
  rw [heq]
  exact (seq n).property

/-- Any point in an open set of `TopologicalSpace.generateFrom g` lies in a finite intersection
of subbasic sets from `g` contained in `U`. -/
lemma generateOpen_mem_fin_inter {α : Type*} {g : Set (Set α)} {U : Set α}
    (hU : TopologicalSpace.GenerateOpen g U) {x : α} (hx : x ∈ U) :
    ∃ 𝒯 : Set (Set α), 𝒯 ⊆ g ∧ 𝒯.Finite ∧ x ∈ ⋂₀ 𝒯 ∧ ⋂₀ 𝒯 ⊆ U := by
  induction hU with
  | basic s hs =>
    exact ⟨{s}, singleton_subset_iff.mpr hs, finite_singleton s, by simpa using hx, by simp⟩
  | univ => exact ⟨∅, empty_subset _, finite_empty, by simp, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨𝒯₁, h1sub, h1fin, hx1, h1s⟩ := ihs hx.1
    obtain ⟨𝒯₂, h2sub, h2fin, hx2, h2t⟩ := iht hx.2
    refine ⟨𝒯₁ ∪ 𝒯₂, union_subset h1sub h2sub, h1fin.union h2fin, ?_, ?_⟩
    · simp only [sInter_union, mem_inter_iff]; exact ⟨hx1, hx2⟩
    · simp only [sInter_union]; exact inter_subset_inter h1s h2t
  | sUnion S _ ih =>
    obtain ⟨s, hsS, hxs⟩ := mem_sUnion.mp hx
    obtain ⟨𝒯, hsub, hfin, hx𝒯, h𝒯s⟩ := ih s hsS hxs
    exact ⟨𝒯, hsub, hfin, hx𝒯, h𝒯s.trans (subset_sUnion_of_mem hsS)⟩

/-- Principal Scott-open filter `{u : OpenBaire | x ∈ u.val}`. -/
lemma isOpen_scott_evalPoint (x : BaireSpace) :
    @IsOpen OpenBaire scottTop {u | x ∈ u.val} := by
  refine ⟨fun u hu v huv ↦ huv hu, fun 𝒰 hU ↦ ?_⟩
  simp only [openBiUnion, id_eq, mem_ofPred_eq, mem_iUnion] at hU
  obtain ⟨u, hu𝒰, hxu⟩ := hU
  exact ⟨{u}, fun v hv ↦ (Finset.mem_singleton.mp hv) ▸ hu𝒰,
    mem_iUnion₂.mpr ⟨u, Finset.mem_coe.mpr (Finset.mem_singleton_self u), hxu⟩⟩

/-- Scott-open set `{u : OpenBaire | x ∈ u.val ∧ y ∈ u.val}`. -/
lemma isOpen_scott_evalPair (x y : BaireSpace) :
    @IsOpen OpenBaire scottTop {u | x ∈ u.val ∧ y ∈ u.val} := by
  let : TopologicalSpace OpenBaire := scottTop
  exact (isOpen_scott_evalPoint x).inter (isOpen_scott_evalPoint y)

/-- Covering `{u | 0 ∈ u}` by `{u | 0 ∈ u ∧ z_k ∈ u}` where `z_k` is `g k + 1` at `k` and `0`
elsewhere. -/
lemma iUnion_evalPair_eq (g : ℕ → ℕ) :
    (⋃ k : ℕ, {u : OpenBaire | (fun _ ↦ 0) ∈ u.val ∧
      (fun j ↦ if j = k then g k + 1 else 0) ∈ u.val}) =
    {u : OpenBaire | (fun _ ↦ 0) ∈ u.val} := by
  ext u
  simp only [mem_iUnion, mem_ofPred_eq]
  constructor
  · rintro ⟨_, hx₀, _⟩; exact hx₀
  · intro hx₀
    have hnhds : u.val ∈ 𝓝 (fun _ : ℕ ↦ (0 : ℕ)) := u.property.mem_nhds hx₀
    rw [nhds_pi, Filter.mem_pi'] at hnhds
    obtain ⟨I, t, ht, hIsub⟩ := hnhds
    let k : ℕ := I.sup id + 1
    have hkI : k ∉ I := by
      intro hk
      have hle : k ≤ I.sup id := Finset.le_sup (f := id) hk
      omega
    refine ⟨k, hx₀, hIsub ?_⟩
    intro j hj
    have hjk : j ≠ k := fun heq ↦ hkI (heq ▸ hj)
    have hz0 : (if j = k then g k + 1 else 0) = (0 : ℕ) := by simp [hjk]
    dsimp only
    rw [hz0]
    exact mem_of_mem_nhds (ht j)

/-- Pulling back a Scott-open family `H` of open sets in `SumY` along `u ↦ Sum.inl '' u` gives a
Scott-open set in `OpenBaire`. -/
lemma isOpen_scott_inl_pullback (H : Set (Set SumY))
    (hHup : ∀ U ∈ H, ∀ V : Set SumY, @IsOpen SumY sumYTop V → U ⊆ V → V ∈ H)
    (hHscott : ∀ 𝒰 : Set (Set SumY), (∀ U ∈ 𝒰, @IsOpen SumY sumYTop U) → ⋃₀ 𝒰 ∈ H →
      ∃ F : Finset (Set SumY), (∀ U ∈ F, U ∈ 𝒰) ∧ (⋃ U ∈ F, U) ∈ H) :
    @IsOpen OpenBaire scottTop {u : OpenBaire | Sum.inl '' u.val ∈ H} := by
  let : TopologicalSpace OpenBaire := scottTop
  let : TopologicalSpace SumY := sumYTop
  refine ⟨fun u hu v huv ↦ hHup _ hu _ (isOpenMap_inl v.val v.property) (image_mono huv),
    fun 𝒰 hU ↦ ?_⟩
  let 𝒱 : Set (Set SumY) := (fun u : OpenBaire ↦ Sum.inl '' u.val) '' 𝒰
  have h𝒱open : ∀ V ∈ 𝒱, IsOpen V := by
    rintro _ ⟨u, _, rfl⟩; exact isOpenMap_inl u.val u.property
  have h𝒱union : ⋃₀ 𝒱 = Sum.inl '' (openBiUnion 𝒰 id).val := by
    ext y
    constructor
    · rintro ⟨_, ⟨u, hu, rfl⟩, x, hx, rfl⟩
      exact ⟨x, mem_iUnion₂.mpr ⟨u, hu, hx⟩, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp hx
      exact ⟨Sum.inl '' u.val, ⟨u, hu, rfl⟩, x, hxu, rfl⟩
  obtain ⟨G, hGsub, hGmem⟩ := hHscott 𝒱 h𝒱open (h𝒱union.symm ▸ hU)
  have hch : ∀ V : Set SumY, V ∈ G → ∃ u ∈ 𝒰, Sum.inl '' u.val = V := fun V hV ↦ hGsub V hV
  choose pre hpre𝒰 hpreEq using hch
  classical
  let F : Finset OpenBaire := G.attach.image fun V ↦ pre V.val V.property
  refine ⟨F, ?_, ?_⟩
  · intro u hu
    obtain ⟨V, _, rfl⟩ := Finset.mem_image.mp hu
    exact hpre𝒰 V.val V.property
  · refine hHup _ hGmem _ (isOpenMap_inl _ (openBiUnion _ id).property) ?_
    intro y hy
    obtain ⟨V, hVG, hyV⟩ := mem_iUnion₂.mp hy
    rw [← hpreEq V hVG] at hyV
    obtain ⟨y₁, hy₁, rfl⟩ := hyV
    refine ⟨y₁, mem_iUnion₂.mpr ⟨pre V hVG, Finset.mem_coe.mpr ?_, hy₁⟩, rfl⟩
    exact Finset.mem_image.mpr ⟨⟨V, hVG⟩, Finset.mem_attach G ⟨V, hVG⟩, rfl⟩

/-- Extracting a finite subcover `K : Finset ℕ` of `{u | 0 ∈ u}` from a Scott-open family `H` on
`SumY` containing `(inl '' univ) ∪ (inr '' {u | 0 ∈ u})`. -/
lemma exists_finset_scott_inr_subcover (g : ℕ → ℕ) (H : Set (Set SumY))
    (hHup : ∀ U ∈ H, ∀ V : Set SumY, @IsOpen SumY sumYTop V → U ⊆ V → V ∈ H)
    (hHscott : ∀ 𝒰 : Set (Set SumY), (∀ U ∈ 𝒰, @IsOpen SumY sumYTop U) → ⋃₀ 𝒰 ∈ H →
      ∃ F : Finset (Set SumY), (∀ U ∈ F, U ∈ 𝒰) ∧ (⋃ U ∈ F, U) ∈ H)
    (hmem : (Sum.inl '' (univ : Set BaireSpace)) ∪
      (Sum.inr '' {u : OpenBaire | (fun _ ↦ 0) ∈ u.val}) ∈ H) :
    ∃ K : Finset ℕ,
      (Sum.inl '' (univ : Set BaireSpace)) ∪
        (Sum.inr '' (⋃ k ∈ K, {u : OpenBaire | (fun _ ↦ 0) ∈ u.val ∧
          (fun j ↦ if j = k then g k + 1 else 0) ∈ u.val})) ∈ H := by
  let : TopologicalSpace OpenBaire := scottTop
  let : TopologicalSpace SumY := sumYTop
  let ℒ : ℕ → Set OpenBaire := fun k ↦
    {u | (fun _ ↦ 0) ∈ u.val ∧ (fun j ↦ if j = k then g k + 1 else 0) ∈ u.val}
  have hℒo : ∀ k : ℕ, IsOpen (ℒ k) := fun k ↦ isOpen_scott_evalPair _ _
  let 𝒱 : Set (Set SumY) :=
    insert (Sum.inl '' (univ : Set BaireSpace)) (range fun k : ℕ ↦ Sum.inr '' ℒ k)
  have h𝒱open : ∀ V ∈ 𝒱, IsOpen V := by
    rintro V (rfl | ⟨k, rfl⟩)
    · exact isOpenMap_inl univ isOpen_univ
    · exact isOpenMap_inr (ℒ k) (hℒo k)
  have h𝒱union : ⋃₀ 𝒱 = (Sum.inl '' (univ : Set BaireSpace)) ∪
      (Sum.inr '' {u : OpenBaire | (fun _ ↦ 0) ∈ u.val}) := by
    rw [← iUnion_evalPair_eq g]
    ext y
    cases y with
    | inl y₁ => simp [𝒱]
    | inr v => simp [𝒱, ℒ]
  obtain ⟨G, hGsub, hGmem⟩ := hHscott 𝒱 h𝒱open (h𝒱union.symm ▸ hmem)
  classical
  let G' : Finset (Set SumY) := G.filter fun V ↦ ∃ k : ℕ, Sum.inr '' ℒ k = V
  have hG' : ∀ V ∈ G', ∃ k : ℕ, Sum.inr '' ℒ k = V := fun V hV ↦ (Finset.mem_filter.mp hV).2
  let K : Finset ℕ := G'.attach.image fun V ↦ Classical.choose (hG' V.val V.property)
  refine ⟨K, hHup _ hGmem _ ?_ ?_⟩
  · exact (isOpenMap_inl univ isOpen_univ).union
      (isOpenMap_inr _ (isOpen_biUnion fun k _ ↦ hℒo k))
  · intro y hy
    obtain ⟨V, hVG, hyV⟩ := mem_iUnion₂.mp hy
    rcases hGsub V hVG with rfl | ⟨k, rfl⟩
    · exact Or.inl hyV
    · right
      obtain ⟨v, hv, rfl⟩ := hyV
      have hVG' : Sum.inr '' ℒ k ∈ G' := Finset.mem_filter.mpr ⟨hVG, ⟨k, rfl⟩⟩
      let k' := Classical.choose (hG' _ hVG')
      have hk'eq : Sum.inr '' ℒ k' = Sum.inr '' ℒ k := Classical.choose_spec (hG' _ hVG')
      have hvk' : v ∈ ℒ k' := by
        have hmem' : (Sum.inr v : SumY) ∈ Sum.inr '' ℒ k := ⟨v, hv, rfl⟩
        rw [← hk'eq] at hmem'
        obtain ⟨v', hv', heq⟩ := hmem'
        exact (Sum.inr.inj heq) ▸ hv'
      refine ⟨v, mem_iUnion₂.mpr ⟨k', ?_, hvk'⟩, rfl⟩
      exact Finset.mem_image.mpr ⟨⟨Sum.inr '' ℒ k, hVG'⟩, Finset.mem_attach G' _, rfl⟩

/-- Part 2: `evalSet` is NOT open in `isbellTopology SumY (Fin 3)`. -/
lemma not_isOpen_isbell_evalSet :
    ¬ @IsOpen (@ContinuousMap SumY (Fin 3) sumYTop chain3Top)
        (@isbellTopology SumY (Fin 3) sumYTop chain3Top) evalSet := by
  intro hOpen
  let : TopologicalSpace OpenBaire := scottTop
  let tY : TopologicalSpace SumY := sumYTop
  let tZ : TopologicalSpace (Fin 3) := chain3Top
  let x₀ : BaireSpace := fun _ ↦ 0
  let ℋ₀ : Set OpenBaire := {u | x₀ ∈ u.val}
  have hℋ₀_open : @IsOpen OpenBaire scottTop ℋ₀ := isOpen_scott_evalPoint x₀
  let uUniv : OpenBaire := ⟨univ, isOpen_univ⟩
  let f₀ := mkMap uUniv ℋ₀ hℋ₀_open
  have hf₀_mem : f₀ ∈ evalSet := (mkMap_mem_evalSet_iff uUniv ℋ₀ hℋ₀_open).mpr trivial
  obtain ⟨𝒯, h𝒯sub, h𝒯fin, hf₀𝒯, h𝒯eval⟩ := generateOpen_mem_fin_inter hOpen hf₀_mem
  have hgen : ∀ S ∈ 𝒯, ∃ (H : Set (Set SumY)) (W : Set (Fin 3)),
      (∀ U ∈ H, @IsOpen SumY tY U) ∧
      (∀ U ∈ H, ∀ V : Set SumY, @IsOpen SumY tY V → U ⊆ V → V ∈ H) ∧
      (∀ 𝒰 : Set (Set SumY), (∀ U ∈ 𝒰, @IsOpen SumY tY U) → ⋃₀ 𝒰 ∈ H →
        ∃ F : Finset (Set SumY), (∀ U ∈ F, U ∈ 𝒰) ∧ (⋃ U ∈ F, U) ∈ H) ∧
      @IsOpen (Fin 3) tZ W ∧ S = {f | {y : SumY | f y ∈ W} ∈ H} :=
    fun S hS ↦ h𝒯sub hS
  choose H W hHopen hHup hHscott hWopen hSeq using hgen
  let 𝒜 : Set OpenBaire :=
    ⋂ S ∈ h𝒯fin.toFinset.attach,
      if W S.val (h𝒯fin.mem_toFinset.mp S.property) = {(2 : Fin 3)} then
        {u : OpenBaire | Sum.inl '' u.val ∈ H S.val (h𝒯fin.mem_toFinset.mp S.property)}
      else univ
  have h𝒜_open : @IsOpen OpenBaire scottTop 𝒜 := by
    refine isOpen_biInter_finset fun S _ ↦ ?_
    by_cases hW2 : W S.val (h𝒯fin.mem_toFinset.mp S.property) = {(2 : Fin 3)}
    · simp only [hW2, ↓reduceIte]
      have hS := h𝒯fin.mem_toFinset.mp S.property
      exact isOpen_scott_inl_pullback (H S.val hS) (hHup S.val hS) (hHscott S.val hS)
    · simp only [hW2, ↓reduceIte]; exact isOpen_univ
  have huUniv_𝒜 : uUniv ∈ 𝒜 := by
    simp only [𝒜, mem_iInter]
    intro S _
    have hS := h𝒯fin.mem_toFinset.mp S.property
    by_cases hW2 : W S.val hS = {(2 : Fin 3)}
    · simp only [hW2, ↓reduceIte, mem_ofPred_eq]
      have hfS : f₀ ∈ S.val := hf₀𝒯 S.val hS
      rw [hSeq S.val hS, hW2] at hfS
      simpa [f₀, mkMap_preimage_eq2] using hfS
    · simp only [hW2, ↓reduceIte, mem_univ]
  let ℬ : Set (Set OpenBaire) :=
    {ℋ | @IsOpen OpenBaire scottTop ℋ ∧
      ∀ S : {S // S ∈ h𝒯fin.toFinset},
        W S.val (h𝒯fin.mem_toFinset.mp S.property) = {z : Fin 3 | (1 : Fin 3) ≤ z} →
        (Sum.inl '' (univ : Set BaireSpace)) ∪ (Sum.inr '' ℋ) ∈
          H S.val (h𝒯fin.mem_toFinset.mp S.property)}
  have hℋ₀_ℬ : ℋ₀ ∈ ℬ := by
    refine ⟨hℋ₀_open, fun S hW1 ↦ ?_⟩
    have hS := h𝒯fin.mem_toFinset.mp S.property
    have hfS : f₀ ∈ S.val := hf₀𝒯 S.val hS
    rw [hSeq S.val hS, hW1] at hfS
    simpa [f₀, mkMap_preimage_ge1] using hfS
  have hkey : ∀ u ∈ 𝒜, ∀ ℋ ∈ ℬ, u ∈ ℋ := by
    intro u hu𝒜 ℋ ⟨hℋo, hℋmem⟩
    let f := mkMap u ℋ hℋo
    have hf𝒯 : f ∈ ⋂₀ 𝒯 := by
      intro S hS
      have hSmem : S ∈ h𝒯fin.toFinset := h𝒯fin.mem_toFinset.mpr hS
      rw [hSeq S hS]
      rcases chain3_open_cases (hWopen S hS) with hW0 | hW2 | hW1 | hWuniv
      · have hf₀S : f₀ ∈ S := hf₀𝒯 S hS
        rw [hSeq S hS, hW0] at hf₀S
        have hempty : (∅ : Set SumY) ∈ H S hS := by simpa using hf₀S
        simpa [hW0] using hempty
      · have hS𝒜 := mem_iInter₂.mp hu𝒜 ⟨S, hSmem⟩ (Finset.mem_attach _ _)
        simp only [hW2, ↓reduceIte, mem_ofPred_eq] at hS𝒜
        simpa [f, hW2, mkMap_preimage_eq2] using hS𝒜
      · have hSℬ := hℋmem ⟨S, hSmem⟩ hW1
        simpa [f, hW1, mkMap_preimage_ge1] using hSℬ
      · have hf₀S : f₀ ∈ S := hf₀𝒯 S hS
        rw [hSeq S hS, hWuniv] at hf₀S
        have hunivH : (univ : Set SumY) ∈ H S hS := by simpa using hf₀S
        simpa [hWuniv] using hunivH
    exact (mkMap_mem_evalSet_iff u ℋ hℋo).mp (h𝒯eval hf𝒯)
  obtain ⟨g, hg𝒜⟩ := exists_bound_cylOpen h𝒜_open huUniv_𝒜
  let z : ℕ → BaireSpace := fun k j ↦ if j = k then g k + 1 else 0
  let ℒ : ℕ → Set OpenBaire := fun k ↦ {u | x₀ ∈ u.val ∧ z k ∈ u.val}
  have hfin_per_S : ∀ S : {S // S ∈ h𝒯fin.toFinset},
      W S.val (h𝒯fin.mem_toFinset.mp S.property) = {z : Fin 3 | (1 : Fin 3) ≤ z} →
      ∃ K : Finset ℕ,
        (Sum.inl '' (univ : Set BaireSpace)) ∪ (Sum.inr '' (⋃ k ∈ K, ℒ k)) ∈
          H S.val (h𝒯fin.mem_toFinset.mp S.property) := fun S hW1 ↦
    exists_finset_scott_inr_subcover g (H S.val (h𝒯fin.mem_toFinset.mp S.property))
      (hHup S.val _) (hHscott S.val _) (hℋ₀_ℬ.2 S hW1)
  classical
  let K : Finset ℕ := h𝒯fin.toFinset.attach.biUnion fun S ↦
    if hW1 : W S.val (h𝒯fin.mem_toFinset.mp S.property) = {z : Fin 3 | (1 : Fin 3) ≤ z} then
      Classical.choose (hfin_per_S S hW1)
    else ∅
  let ℋStar : Set OpenBaire := ⋃ k ∈ K, ℒ k
  have hℋStar_open : @IsOpen OpenBaire scottTop ℋStar :=
    isOpen_biUnion fun k _ ↦ isOpen_scott_evalPair x₀ (z k)
  have hℋStar_ℬ : ℋStar ∈ ℬ := by
    refine ⟨hℋStar_open, fun S hW1 ↦ ?_⟩
    have hS := h𝒯fin.mem_toFinset.mp S.property
    let KS := Classical.choose (hfin_per_S S hW1)
    have hKS_mem := Classical.choose_spec (hfin_per_S S hW1)
    have hKS_sub : KS ⊆ K := by
      intro k hk
      refine Finset.mem_biUnion.mpr ⟨S, Finset.mem_attach _ S, ?_⟩
      simp only [hW1, ↓reduceDIte]
      exact hk
    refine hHup S.val hS _ hKS_mem _
      ((isOpenMap_inl univ isOpen_univ).union (isOpenMap_inr ℋStar hℋStar_open)) ?_
    refine union_subset_union_right _ (image_mono ?_)
    exact biUnion_subset_biUnion_left fun k hk ↦ hKS_sub hk
  let n : ℕ := K.sup id + 1
  have hmem : cylOpen n g ∈ ℋStar := hkey (cylOpen n g) (hg𝒜 n) ℋStar hℋStar_ℬ
  obtain ⟨k, hkK, _, hzk⟩ := mem_iUnion₂.mp hmem
  have hkn : k < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hkK)
  have hle : z k k ≤ g k := hzk k hkn
  simp only [z, ↓reduceIte] at hle
  omega

/-- The shared non-concordance result for `(SumY, Fin 3)`. -/
lemma not_isZConcordant_sumY_chain3 :
    ¬ @IsZConcordant SumY (Fin 3) sumYTop chain3Top := by
  intro heq
  exact not_isOpen_isbell_evalSet (heq.symm ▸ isOpen_greatestSplitting_evalSet)

/-- **TBE-OP-3117** is false: `Fin 3` with the 3-point Alexandroff chain topology is finite, yet
`SumY = (ℕ → ℕ) ⊕ (𝒪(ℕ → ℕ), Scott)` is not `Fin 3`-concordant. -/
theorem disproved : ¬ Opit2Ch01To17.GeorgiouIliadisMynardFiniteSpaceConcordanceTrivial := by
  intro h
  exact not_isZConcordant_sumY_chain3 (@h SumY (Fin 3) sumYTop chain3Top inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp3117
