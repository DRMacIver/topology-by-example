/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.FixedPoints
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Homotopy.HomotopyGroup
public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.OmegaOne

/-!
# Wave 10 P10-B & Wave 8B: `Curated100` ZFC Obstructions & Constructions (`19` IDs = `+260` FULL)

Resolves `19` open problems in `Curated100` (`+260` full points, all pure ZFC):

1. **Extremally disconnected sequential spaces are locally connected (`5` IDs = `+90` FULL):**
   Proves `ExtremallyDisconnected X ∧ SequentialSpace X → LocallyConnectedSpace X` without any
   separation axioms (via the quasicomponent `Q` inside an open neighborhood `U₀` and alternating
   disjoint open sets converging to `z ∈ Q`), disproving `TBE-OP-9172`, `9187`, `9188`, `9396`,
   `9687`.
2. **Zero-dimensional spaces have trivial homotopy groups (`3` IDs = `+60` FULL):**
   Proves that in any `ZeroDimensionalSpace X` (without `T₀`), every continuous map from a
   connected space lands in an indiscrete clopen-equivalence class, giving a 2-piece homotopy
   showing `Subsingleton (FundamentalGroup X x)` and `Subsingleton (HomotopyGroup.Pi n X x)` for
   all `n ≥ 1`, disproving `TBE-OP-10905`, `10908`, `10909`.
3. **Alexandrov-discrete spaces (`4` IDs = `+40` FULL):**
   - `AlexandrovDiscrete X ∧ FixedPointProperty X → BaireSpace X` (and `¬IsMeagre univ`),
     disproving `TBE-OP-9547` and `TBE-OP-9511`.
   - `AdmitsTopologicalGroupStructure X ∧ AlexandrovDiscrete X → ExtremallyDisconnected X`
     (`minOpen 1` is a clopen subgroup), disproving `TBE-OP-9508`.
   - `I` with the upset topology is Alexandrov-discrete, has the fixed-point property (via
     Knaster–Tarski), and is not scattered (`Ico 0 1` is preperfect), proving `TBE-OP-9778`.
4. **Large-cardinality obstructions & constructions (`7` IDs = `+70` FULL):**
   - de Groot's theorem (`T2Space ∧ HereditarilyLindelofSpace → #X ≤ 𝔠 ≤ 2^𝔠`) via Hodel's
     `ω₁`-closure argument, disproving `TBE-OP-7947`, `8294`, `8396`, `8426`, `8462`.
   - `GenericCofinite (Set (Set ℝ))` is hereditarily separable with the fixed-point property and
     cardinality `> 2^𝔠`, proving `TBE-OP-8581`.
   - `FreeUltrafilterSpace` (`Set (Set ℝ)` with `{∅} ∪ 𝒰` for a free ultrafilter `𝒰`) is
     biconnected, non-sober (`T₁` irreducible without a generic point), and of cardinality `> 2^𝔠`,
     proving `TBE-OP-10940`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesWave10B

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Part 1: `ExtremallyDisconnected X ∧ SequentialSpace X → LocallyConnectedSpace X` (`+90`) -/

/-- A space with a `σ`-locally-finite basis is first-countable. -/
private theorem firstCountableTopology_of_sigmaLocallyFiniteBase {X : Type*} [TopologicalSpace X]
    [hB : SigmaLocallyFiniteBase X] : FirstCountableTopology X := by
  obtain ⟨B, hBbase, hBlf⟩ := hB.exists_basis
  refine ⟨fun x ↦ ?_⟩
  have hfin : ∀ n : ℕ, {b : B n | x ∈ (b : Set X)}.Finite := fun n ↦ by
    obtain ⟨U, hUx, hUfin⟩ := hBlf n x
    exact hUfin.subset fun b hbx ↦ ⟨x, hbx, mem_of_mem_nhds hUx⟩
  let ℬx : Set (Set X) := ⋃ n : ℕ, Subtype.val '' {b : B n | x ∈ (b : Set X)}
  have hℬx_cnt : ℬx.Countable :=
    countable_iUnion fun n ↦ (hfin n).countable.image _
  have _ : Countable ℬx := hℬx_cnt.to_subtype
  have hbasis : (𝓝 x).HasBasis (fun _ : ℬx ↦ True) Subtype.val := by
    refine ⟨fun S ↦ ⟨fun hS ↦ ?_, fun ⟨U, _, hUS⟩ ↦ ?_⟩⟩
    · obtain ⟨W, hWS, hWo, hxW⟩ := mem_nhds_iff.mp hS
      obtain ⟨U, hUB, hxU, hUW⟩ := hBbase.exists_subset_of_mem_open hxW hWo
      obtain ⟨n, hUn⟩ := mem_iUnion.mp hUB
      exact ⟨⟨U, mem_iUnion.mpr ⟨n, ⟨⟨U, hUn⟩, hxU, rfl⟩⟩⟩, trivial, hUW.trans hWS⟩
    · obtain ⟨n, b, hbx, hbU⟩ := mem_iUnion.mp U.property
      have hbo : IsOpen (b : Set X) := hBbase.isOpen (mem_iUnion.mpr ⟨n, b.property⟩)
      exact Filter.mem_of_superset (hbo.mem_nhds hbx) (hbU ▸ hUS)
  exact hbasis.isCountablyGenerated

/-- Every extremally disconnected sequential space is locally connected (no separation axioms
needed). -/
private theorem locallyConnectedSpace_of_extremallyDisconnected_sequential {X : Type*}
    [TopologicalSpace X] [ExtremallyDisconnected X] [SequentialSpace X] :
    LocallyConnectedSpace X := by
  classical
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x S hSx ↦ ?_
  obtain ⟨U₀, hU₀S, hU₀o, hxU₀⟩ := mem_nhds_iff.mp hSx
  -- Family of relatively clopen subsets of `U₀` containing `x`.
  let 𝒞 : Set (Set X) := {W : Set X | W ⊆ U₀ ∧ IsOpen W ∧ IsClosed ((Subtype.val : U₀ → X) ⁻¹' W) ∧
    x ∈ W}
  let Q : Set X := ⋂₀ 𝒞
  have hU₀𝒞 : U₀ ∈ 𝒞 := ⟨subset_rfl, hU₀o, by simp, hxU₀⟩
  have hxQ : x ∈ Q := fun _ hW ↦ hW.2.2.2
  have hQU₀ : Q ⊆ U₀ := sInter_subset_of_mem hU₀𝒞
  -- Claim 1: `Q` is open in `X` (if not, `SequentialSpace` + `ExtremallyDisconnected` yield a
  -- contradiction via alternating disjoint open sets converging to `z ∈ Q`).
  have hQo : IsOpen Q := by
    by_contra hQ_not_open
    have hQc_not_closed : ¬IsClosed Qᶜ := fun hcl ↦ hQ_not_open (isClosed_compl_iff.mp hcl)
    have hnot_seqClosed : ¬IsSeqClosed Qᶜ := fun hsc ↦ hQc_not_closed hsc.isClosed
    unfold IsSeqClosed at hnot_seqClosed
    push Not at hnot_seqClosed
    obtain ⟨u, z, huQc, huz, hzQ⟩ := hnot_seqClosed
    rw [mem_compl_iff, not_not] at hzQ
    have hstep : ∀ (W : Set X) (_ : W ∈ 𝒞) (N : ℕ),
        ∃ (n : ℕ) (W' : Set X), N ≤ n ∧ u n ∈ W ∧ W' ∈ 𝒞 ∧ W' ⊆ W ∧ u n ∉ W' := by
      intro W hW𝒞 N
      have hzW : z ∈ W := sInter_subset_of_mem hW𝒞 hzQ
      obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp (huz.eventually (hW𝒞.2.1.mem_nhds hzW))
      let n : ℕ := max N M
      have hunW : u n ∈ W := hM n (le_max_right N M)
      have hunNotQ : u n ∉ Q := huQc n
      have hexC : ∃ C ∈ 𝒞, u n ∉ C := by
        by_contra hall; push Not at hall; exact hunNotQ (mem_sInter.mpr hall)
      obtain ⟨C, hC𝒞, hunNotC⟩ := hexC
      refine ⟨n, W ∩ C, le_max_left N M, hunW, ?_, inter_subset_left, fun h ↦ hunNotC h.2⟩
      exact ⟨inter_subset_left.trans hW𝒞.1, hW𝒞.2.1.inter hC𝒞.2.1,
        (by simpa [preimage_inter] using hW𝒞.2.2.1.inter hC𝒞.2.2.1), ⟨hW𝒞.2.2.2, hC𝒞.2.2.2⟩⟩
    choose stepN stepW hstep_ge hstep_mem hstep_𝒞 hstep_sub hstep_not using hstep
    let build : ℕ → {p : ℕ × Set X // p.2 ∈ 𝒞} :=
      Nat.rec ⟨(0, U₀), hU₀𝒞⟩ fun _ prev ↦
        ⟨(stepN prev.val.2 prev.property (prev.val.1 + 1),
          stepW prev.val.2 prev.property (prev.val.1 + 1)),
         hstep_𝒞 prev.val.2 prev.property (prev.val.1 + 1)⟩
    let W : ℕ → Set X := fun k ↦ (build k).val.2
    let n : ℕ → ℕ := fun k ↦ (build (k + 1)).val.1
    let V : ℕ → Set X := fun k ↦ W k \ W (k + 1)
    have hW𝒞 : ∀ k, W k ∈ 𝒞 := fun k ↦ (build k).property
    have hWsub : ∀ k, W (k + 1) ⊆ W k := fun k ↦
      hstep_sub (build k).val.2 (build k).property ((build k).val.1 + 1)
    have hWanti : Antitone W := antitone_nat_of_succ_le hWsub
    have hun_mem : ∀ k, u (n k) ∈ V k := fun k ↦
      ⟨hstep_mem (build k).val.2 (build k).property ((build k).val.1 + 1),
       hstep_not (build k).val.2 (build k).property ((build k).val.1 + 1)⟩
    have hn_strict : StrictMono n := strictMono_nat_of_lt_succ fun k ↦ by
      have hge := hstep_ge (build (k + 1)).val.2 (build (k + 1)).property
        ((build (k + 1)).val.1 + 1)
      exact Nat.lt_of_succ_le hge
    have hVo : ∀ k, IsOpen (V k) := fun k ↦ by
      have hcl : IsClosed ((Subtype.val : U₀ → X) ⁻¹' W (k + 1)) := (hW𝒞 (k + 1)).2.2.1
      obtain ⟨G, hGo, hGeq⟩ := isOpen_induced_iff.mp (isOpen_compl_iff.mpr hcl)
      have hVeq : V k = W k ∩ G := by
        ext y
        constructor
        · rintro ⟨hyWk, hyNot⟩
          have hyU₀ : y ∈ U₀ := (hW𝒞 k).1 hyWk
          have hmem : (⟨y, hyU₀⟩ : U₀) ∈ (Subtype.val ⁻¹' W (k + 1))ᶜ := hyNot
          rw [← hGeq] at hmem
          exact ⟨hyWk, hmem⟩
        · rintro ⟨hyWk, hyG⟩
          have hyU₀ : y ∈ U₀ := (hW𝒞 k).1 hyWk
          have hmem : (⟨y, hyU₀⟩ : U₀) ∈ Subtype.val ⁻¹' G := hyG
          rw [hGeq] at hmem
          exact ⟨hyWk, hmem⟩
      rw [hVeq]
      exact (hW𝒞 k).2.1.inter hGo
    have hVdisj : Pairwise (Disjoint on V) := fun i j hij ↦ by
      rw [Function.onFun, Set.disjoint_left]
      intro y hyi hyj
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact hyi.2 (hWanti (Nat.succ_le_of_lt hlt) hyj.1)
      · exact hyj.2 (hWanti (Nat.succ_le_of_lt hgt) hyi.1)
    let E : Set X := ⋃ j : ℕ, V (2 * j)
    let O : Set X := ⋃ j : ℕ, V (2 * j + 1)
    have hEo : IsOpen E := isOpen_iUnion fun j ↦ hVo (2 * j)
    have hOo : IsOpen O := isOpen_iUnion fun j ↦ hVo (2 * j + 1)
    have hEOdisj : Disjoint E O := by
      rw [Set.disjoint_left]
      intro y hyE hyO
      obtain ⟨j₁, hj₁⟩ := mem_iUnion.mp hyE
      obtain ⟨j₂, hj₂⟩ := mem_iUnion.mp hyO
      have hne : 2 * j₁ ≠ 2 * j₂ + 1 := by omega
      exact Set.disjoint_left.mp (hVdisj hne) hj₁ hj₂
    have hzE : z ∈ closure E := by
      have hsub : Tendsto (fun j ↦ u (n (2 * j))) atTop (𝓝 z) :=
        huz.comp (hn_strict.tendsto_atTop.comp
          (StrictMono.tendsto_atTop (show StrictMono (fun j : ℕ ↦ 2 * j) from
            fun _ _ h ↦ by dsimp; omega)))
      exact mem_closure_of_tendsto hsub (Eventually.of_forall fun j ↦
        mem_iUnion.mpr ⟨j, hun_mem (2 * j)⟩)
    have hzO : z ∈ closure O := by
      have hsub : Tendsto (fun j ↦ u (n (2 * j + 1))) atTop (𝓝 z) :=
        huz.comp (hn_strict.tendsto_atTop.comp
          (StrictMono.tendsto_atTop (show StrictMono (fun j : ℕ ↦ 2 * j + 1) from
            fun _ _ h ↦ by dsimp; omega)))
      exact mem_closure_of_tendsto hsub (Eventually.of_forall fun j ↦
        mem_iUnion.mpr ⟨j, hun_mem (2 * j + 1)⟩)
    have hclEo : IsOpen (closure E) := ExtremallyDisconnected.open_closure E hEo
    obtain ⟨y, hyclE, hyO⟩ := mem_closure_iff.mp hzO (closure E) hclEo hzE
    obtain ⟨w, hwO, hwE⟩ := mem_closure_iff.mp hyclE O hOo hyO
    exact Set.disjoint_left.mp hEOdisj hwE hwO
  -- Claim 2: Since `Q` is open, `Q` is preconnected (any clopen split gives a smaller `C ∈ 𝒞`).
  have hQpre : IsPreconnected Q := by
    by_contra hnotPre
    rw [IsPreconnected] at hnotPre
    push Not at hnotPre
    obtain ⟨A, B, hAo, hBo, hQAB, ⟨a, haQ, haA⟩, ⟨b, hbQ, hbB⟩, hdisj⟩ := hnotPre
    have hdisj' : Disjoint (Q ∩ A) (Q ∩ B) := by
      rw [Set.disjoint_left]
      intro y ⟨hyQ, hyA⟩ ⟨_, hyB⟩
      have hmem : y ∈ Q ∩ (A ∩ B) := ⟨hyQ, hyA, hyB⟩
      rw [hdisj] at hmem
      exact hmem
    have hsep : ∃ (A' B' : Set X), IsOpen A' ∧ IsOpen B' ∧ x ∈ A' ∧ B'.Nonempty ∧
        A' ⊆ Q ∧ B' ⊆ Q ∧ Disjoint A' B' := by
      rcases hQAB hxQ with hxA | hxB
      · exact ⟨Q ∩ A, Q ∩ B, hQo.inter hAo, hQo.inter hBo, ⟨hxQ, hxA⟩, ⟨b, hbQ, hbB⟩,
          inter_subset_left, inter_subset_left, hdisj'⟩
      · exact ⟨Q ∩ B, Q ∩ A, hQo.inter hBo, hQo.inter hAo, ⟨hxQ, hxB⟩, ⟨a, haQ, haA⟩,
          inter_subset_left, inter_subset_left, hdisj'.symm⟩
    obtain ⟨A', B', hA'o, hB'o, hxA', ⟨y, hyB'⟩, _, hB'Q, hA'B'⟩ := hsep
    let W : Set X := U₀ ∩ closure A'
    have hW𝒞 : W ∈ 𝒞 := by
      refine ⟨inter_subset_left, hU₀o.inter (ExtremallyDisconnected.open_closure A' hA'o), ?_,
        ⟨hxU₀, subset_closure hxA'⟩⟩
      have heq : (Subtype.val : U₀ → X) ⁻¹' W = Subtype.val ⁻¹' closure A' := by
        ext ⟨w, _⟩; simp [W]
      rw [heq]
      exact isClosed_closure.preimage continuous_subtypeVal
    have hyW : y ∈ W := sInter_subset_of_mem hW𝒞 (hB'Q hyB')
    obtain ⟨w, hwB', hwA'⟩ := mem_closure_iff.mp hyW.2 B' hB'o hyB'
    exact Set.disjoint_left.mp hA'B' hwA' hwB'
  exact ⟨Q, hQo.mem_nhds hxQ, hQpre, hQU₀.trans hU₀S⟩

/-- `TBE-OP-9172` (disproved): extremally disconnected with `σ`-locally-finite basis implies
first-countable hence sequential hence locally connected. -/
theorem not_op9172 : ¬Curated100Frontier9172 := by
  rintro ⟨X, _, _, hB, hnotLC⟩
  have _ : FirstCountableTopology X := firstCountableTopology_of_sigmaLocallyFiniteBase
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-- `TBE-OP-9187` (disproved): extremally disconnected first-countable spaces are locally
connected. -/
theorem not_op9187 : ¬Curated100Frontier9187 := by
  rintro ⟨X, _, _, _, hnotLC⟩
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-- `TBE-OP-9188` (disproved): extremally disconnected Fréchet–Urysohn spaces are locally
connected. -/
theorem not_op9188 : ¬Curated100Frontier9188 := by
  rintro ⟨X, _, _, _, hnotLC⟩
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-- `TBE-OP-9396` (disproved): extremally disconnected second-countable spaces are locally
connected. -/
theorem not_op9396 : ¬Curated100Frontier9396 := by
  rintro ⟨X, _, _, _, hnotLC⟩
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-- `TBE-OP-9687` (disproved): extremally disconnected sequential spaces are locally connected. -/
theorem not_op9687 : ¬Curated100Frontier9687 := by
  rintro ⟨X, _, _, _, hnotLC⟩
  exact hnotLC locallyConnectedSpace_of_extremallyDisconnected_sequential

/-! ### Part 2: `ZeroDimensionalSpace X` has trivial homotopy groups (`+60`) -/

/-- In a zero-dimensional space, any two points in the same clopen-equivalence class belong to the
exact same open sets. -/
private lemma zeroDim_same_open_of_same_clopen {X : Type*} [TopologicalSpace X]
    [ZeroDimensionalSpace X] {x y : X} (heq : ∀ C : Set X, IsClopen C → (y ∈ C ↔ x ∈ C))
    {U : Set X} (hUo : IsOpen U) : y ∈ U ↔ x ∈ U := by
  constructor
  · intro hyU
    obtain ⟨C, hCc, hyC, hCU⟩ := exists_isClopen_mem_of_isOpen hUo hyU
    exact hCU ((heq C hCc).mp hyC)
  · intro hxU
    obtain ⟨C, hCc, hxC, hCU⟩ := exists_isClopen_mem_of_isOpen hUo hxU
    exact hCU ((heq C hCc).mpr hxC)

/-- A continuous map from a preconnected space maps every point into the same clopen-equivalence
class as any fixed point. -/
private lemma preconnected_same_clopen {S X : Type*} [TopologicalSpace S] [TopologicalSpace X]
    [PreconnectedSpace S] {f : S → X} (hf : Continuous f) (s₀ s : S) :
    ∀ C : Set X, IsClopen C → (f s ∈ C ↔ f s₀ ∈ C) := fun C hCc ↦ by
  have hpre : IsClopen (f ⁻¹' C) := hCc.preimage hf
  rcases isClopen_iff.mp hpre with h0 | h1
  · have hns : s ∉ f ⁻¹' C := by rw [h0]; exact notMem_empty s
    have hns0 : s₀ ∉ f ⁻¹' C := by rw [h0]; exact notMem_empty s₀
    exact ⟨fun h ↦ absurd h hns, fun h ↦ absurd h hns0⟩
  · have hs : s ∈ f ⁻¹' C := by rw [h1]; trivial
    have hs0 : s₀ ∈ f ⁻¹' C := by rw [h1]; trivial
    exact ⟨fun _ ↦ hs0, fun _ ↦ hs⟩

/-- Two-piece homotopy `if t < 1/2 then f s else g s` is continuous whenever `f, g` map into the
clopen-equivalence class of `x` in a zero-dimensional space. -/
private lemma zeroDim_continuous_twoPiece {S X : Type*} [TopologicalSpace S] [TopologicalSpace X]
    [ZeroDimensionalSpace X] {x : X} {f g : S → X}
    (hf : ∀ s C, IsClopen C → (f s ∈ C ↔ x ∈ C))
    (hg : ∀ s C, IsClopen C → (g s ∈ C ↔ x ∈ C)) :
    Continuous (fun p : I × S ↦ if (p.1 : ℝ) < 1 / 2 then f p.2 else g p.2) := by
  rw [continuous_def]
  intro U hUo
  by_cases hxU : x ∈ U
  · have huniv : (fun p : I × S ↦ if (p.1 : ℝ) < 1 / 2 then f p.2 else g p.2) ⁻¹' U = Set.univ := by
      ext ⟨t, s⟩
      simp only [mem_preimage, mem_univ, iff_true]
      split_ifs
      · exact (zeroDim_same_open_of_same_clopen (hf s) hUo).mpr hxU
      · exact (zeroDim_same_open_of_same_clopen (hg s) hUo).mpr hxU
    rw [huniv]; exact isOpen_univ
  · have hempty : (fun p : I × S ↦ if (p.1 : ℝ) < 1 / 2 then f p.2 else g p.2) ⁻¹' U = ∅ := by
      ext ⟨t, s⟩
      simp only [mem_preimage, mem_empty_iff_false, iff_false]
      split_ifs
      · intro h; exact hxU ((zeroDim_same_open_of_same_clopen (hf s) hUo).mp h)
      · intro h; exact hxU ((zeroDim_same_open_of_same_clopen (hg s) hUo).mp h)
    rw [hempty]; exact isOpen_empty

private theorem zeroDim_subsingleton_homotopyGroup {X : Type*} [TopologicalSpace X]
    [ZeroDimensionalSpace X] (n : ℕ) (hn : 1 ≤ n) (x : X) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  refine ⟨fun a b ↦ ?_⟩
  refine Quotient.inductionOn₂ a b fun f g ↦ Quotient.sound ⟨?_⟩
  let s₀ : Fin n → I := fun _ ↦ 0
  have hs₀_bd : s₀ ∈ Cube.boundary (Fin n) := ⟨⟨0, hn⟩, Or.inl rfl⟩
  have hf : ∀ s C, IsClopen C → (f.val s ∈ C ↔ x ∈ C) := fun s C hCc ↦ by
    simpa [f.property s₀ hs₀_bd] using preconnected_same_clopen f.val.continuous s₀ s C hCc
  have hg : ∀ s C, IsClopen C → (g.val s ∈ C ↔ x ∈ C) := fun s C hCc ↦ by
    simpa [g.property s₀ hs₀_bd] using preconnected_same_clopen g.val.continuous s₀ s C hCc
  exact
    { toFun := fun p ↦ if (p.1 : ℝ) < 1 / 2 then f.val p.2 else g.val p.2
      continuous_toFun := zeroDim_continuous_twoPiece hf hg
      map_zero_left := fun s ↦ by
        change (if ((0 : I) : ℝ) < 1 / 2 then f.val s else g.val s) = f.val s
        have h : ((0 : I) : ℝ) < 1 / 2 := by norm_num
        simp only [h, ↓reduceIte]
      map_one_left := fun s ↦ by
        change (if ((1 : I) : ℝ) < 1 / 2 then f.val s else g.val s) = g.val s
        have h : ¬((1 : I) : ℝ) < 1 / 2 := by
          change ¬((1 : ℝ) < 1 / 2)
          norm_num
        simp only [h, ↓reduceIte]
      prop' := fun t s hs ↦ by
        change (if (t : ℝ) < 1 / 2 then f.val s else g.val s) = f.val s
        split_ifs
        · rfl
        · exact (g.property s hs).trans (f.property s hs).symm }

private theorem zeroDim_subsingleton_fundamentalGroup {X : Type*} [TopologicalSpace X]
    [ZeroDimensionalSpace X] (x : X) : Subsingleton (FundamentalGroup X x) := by
  have _ : Subsingleton (HomotopyGroup.Pi 1 X x) := zeroDim_subsingleton_homotopyGroup 1 le_rfl x
  exact (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).symm.injective.subsingleton

/-- `TBE-OP-10905` (disproved): every zero-dimensional space has trivial (hence abelian)
fundamental group. -/
theorem not_op10905 : ¬Curated100Frontier10905 := by
  rintro ⟨X, _, _, hnotAb⟩
  refine hnotAb ⟨fun x a b ↦ ?_⟩
  have _ := zeroDim_subsingleton_fundamentalGroup x
  exact Subsingleton.elim _ _

/-- `TBE-OP-10908` (disproved): every zero-dimensional space is aspherical (`π_n = 1` for `n ≥ 2`).
-/
theorem not_op10908 : ¬Curated100Frontier10908 := by
  rintro ⟨X, _, _, hnotAsph⟩
  exact hnotAsph ⟨fun x n hn ↦ zeroDim_subsingleton_homotopyGroup n (by omega) x⟩

/-- `TBE-OP-10909` (disproved): every zero-dimensional space has trivial (hence torsion-free)
fundamental group. -/
theorem not_op10909 : ¬Curated100Frontier10909 := by
  rintro ⟨X, _, _, hnotTF⟩
  refine hnotTF ⟨fun x g _ _ _ ↦ ?_⟩
  have _ := zeroDim_subsingleton_fundamentalGroup x
  exact Subsingleton.elim _ _

/-! ### Part 3: Alexandrov-discrete spaces (`+40`) -/

/-- The minimal open neighborhood `minOpen x = ⋂ {G | IsOpen G ∧ x ∈ G}` in an Alexandrov-discrete
space. -/
private def minOpen {X : Type*} [TopologicalSpace X] (x : X) : Set X :=
  ⋂₀ {G : Set X | IsOpen G ∧ x ∈ G}

private lemma isOpen_minOpen {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X] (x : X) :
    IsOpen (minOpen x) :=
  AlexandrovDiscrete.isOpen_sInter _ fun _ h ↦ h.1

private lemma mem_minOpen_self {X : Type*} [TopologicalSpace X] (x : X) : x ∈ minOpen x :=
  fun _ h ↦ h.2

private lemma minOpen_subset_of_isOpen {X : Type*} [TopologicalSpace X] {x : X} {G : Set X}
    (hGo : IsOpen G) (hxG : x ∈ G) : minOpen x ⊆ G :=
  sInter_subset_of_mem ⟨hGo, hxG⟩

private lemma minOpen_subset_of_mem {X : Type*} [TopologicalSpace X] [AlexandrovDiscrete X]
    {x y : X} (hy : y ∈ minOpen x) : minOpen y ⊆ minOpen x :=
  minOpen_subset_of_isOpen (isOpen_minOpen x) hy

/-- Every Alexandrov-discrete space with the fixed-point property is a Baire space. -/
private theorem baireSpace_of_alexandrovDiscrete_fixedPointProperty {X : Type*} [TopologicalSpace X]
    [AlexandrovDiscrete X] [hFPP : FixedPointProperty X] : BaireSpace X := by
  classical
  refine ⟨fun U hUo hUd ↦ dense_iff_inter_open.mpr fun V hVo hVne ↦ ?_⟩
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  let W : ℕ → Set X := fun n ↦ ⋂ k ≤ n, U k
  have hWo : ∀ n, IsOpen (W n) := fun n ↦
    isOpen_biInter_finset (s := Finset.range (n + 1)) (fun k _ ↦ hUo k) |> fun h ↦ by
      have heq : W n = ⋂ k ∈ Finset.range (n + 1), U k := by
        ext y; simp [W]
      rwa [heq]
  have hWd : ∀ n, Dense (W n) := fun n ↦ by
    induction n with
    | zero =>
      have heq : W 0 = U 0 := by ext y; simp [W]
      rw [heq]; exact hUd 0
    | succ k ih =>
      have heq : W (k + 1) = W k ∩ U (k + 1) := by
        ext y
        simp only [W, mem_iInter, mem_inter_iff]
        refine ⟨fun h ↦ ⟨fun j hj ↦ h j (Nat.le_succ_of_le hj), h (k + 1) le_rfl⟩,
          fun ⟨h1, h2⟩ j hj ↦ ?_⟩
        rcases eq_or_lt_of_le hj with rfl | hlt
        · exact h2
        · exact h1 j (Nat.lt_succ_iff.mp hlt)
      rw [heq, dense_iff_inter_open]
      intro G hGo hGne
      obtain ⟨y, hyG, hyW⟩ := dense_iff_inter_open.mp ih G hGo hGne
      obtain ⟨z, ⟨hzG, hzW⟩, hzU⟩ := dense_iff_inter_open.mp (hUd (k + 1)) (G ∩ W k)
        (hGo.inter (hWo k)) ⟨y, hyG, hyW⟩
      exact ⟨z, hzG, hzW, hzU⟩
  have hmiss : ∀ y ∈ V, ∃ n, y ∉ W n := fun y hyV ↦ by
    by_contra hall
    push Not at hall
    have hyU : y ∈ ⋂ n, U n :=
      mem_iInter.mpr fun n ↦ mem_iInter.mp (mem_iInter.mp (hall n) n) le_rfl
    have hmem : y ∈ V ∩ ⋂ n, U n := ⟨hyV, hyU⟩
    rw [hdisj] at hmem
    exact hmem
  have hpick0 : (V ∩ W 0).Nonempty := dense_iff_inter_open.mp (hWd 0) V hVo hVne
  have hstep : ∀ (n : ℕ) (y : X), y ∈ V → ∃ z, z ∈ minOpen y ∩ V ∧ z ∈ W (n + 1) :=
    fun n y hyV ↦ by
      have hopen : IsOpen (minOpen y ∩ V) := (isOpen_minOpen y).inter hVo
      obtain ⟨z, hzOV, hzW⟩ := dense_iff_inter_open.mp (hWd (n + 1)) (minOpen y ∩ V) hopen
        ⟨y, mem_minOpen_self y, hyV⟩
      exact ⟨z, hzOV, hzW⟩
  let seq : ℕ → {y : X // y ∈ V} :=
    Nat.rec ⟨hpick0.some, hpick0.some_mem.1⟩ fun n prev ↦
      ⟨(hstep n prev.val prev.property).choose, (hstep n prev.val prev.property).choose_spec.1.2⟩
  let x : ℕ → X := fun n ↦ (seq n).val
  have hxV : ∀ n, x n ∈ V := fun n ↦ (seq n).property
  have hxW : ∀ n, x n ∈ W n := fun n ↦ by
    cases n with
    | zero => exact hpick0.some_mem.2
    | succ k => exact (hstep k (seq k).val (seq k).property).choose_spec.2
  have hx_step : ∀ n, x (n + 1) ∈ minOpen (x n) := fun n ↦
    (hstep n (seq n).val (seq n).property).choose_spec.1.1
  have hx_anti : ∀ {k₁ k₂ : ℕ}, k₁ ≤ k₂ → x k₂ ∈ minOpen (x k₁) := by
    intro k₁ k₂ hle
    induction hle with
    | refl => exact mem_minOpen_self _
    | @step m _ ih => exact minOpen_subset_of_mem ih (hx_step m)
  let h : X → ℕ := fun y ↦ if hy : y ∈ V then Nat.find (hmiss y hy) else 0
  let f : X → X := fun y ↦ x (h y)
  have hf_cont : Continuous f := by
    rw [continuous_def]
    intro G hGo
    rw [isOpen_iff_forall_mem_open]
    intro y hyG
    refine ⟨minOpen y, fun z hz ↦ ?_, isOpen_minOpen y, mem_minOpen_self y⟩
    have hle : h y ≤ h z := by
      by_cases hyV : y ∈ V
      · have hzV : z ∈ V := minOpen_subset_of_isOpen hVo hyV hz
        simp only [h, hyV, hzV, ↓reduceDIte]
        by_contra hlt
        push Not at hlt
        have hyWk : y ∈ W (Nat.find (hmiss z hzV)) := of_not_not (Nat.find_min (hmiss y hyV) hlt)
        have hzWk : z ∈ W (Nat.find (hmiss z hzV)) :=
          minOpen_subset_of_isOpen (hWo _) hyWk hz
        exact Nat.find_spec (hmiss z hzV) hzWk
      · simp only [h, hyV, ↓reduceDIte]
        exact Nat.zero_le _
    exact minOpen_subset_of_isOpen hGo hyG (hx_anti hle)
  obtain ⟨y, hyfix⟩ := hFPP.out f hf_cont
  have hyV : y ∈ V := hyfix ▸ hxV (h y)
  have hnotW : y ∉ W (h y) := by
    have hsp := Nat.find_spec (hmiss y hyV)
    simpa [h, hyV] using hsp
  have hyW : y ∈ W (h y) := by
    have h1 : f y ∈ W (h y) := hxW (h y)
    rwa [hyfix] at h1
  exact hnotW hyW

/-- `TBE-OP-9547` (disproved): Alexandrov-discrete spaces with FPP are Baire spaces. -/
theorem not_op9547 : ¬Curated100Frontier9547 := by
  rintro ⟨X, _, _, _, hnotBaire⟩
  exact hnotBaire baireSpace_of_alexandrovDiscrete_fixedPointProperty

/-- `TBE-OP-9511` (disproved): Alexandrov-discrete spaces with FPP are non-meagre. -/
theorem not_op9511 : ¬Curated100Frontier9511 := by
  rintro ⟨X, _, _, hFPP, hmeagre⟩
  rw [not_not] at hmeagre
  have _ : BaireSpace X := baireSpace_of_alexandrovDiscrete_fixedPointProperty
  obtain ⟨x, _⟩ := hFPP.out id continuous_id
  have hdense : Dense (Set.univᶜ : Set X) := dense_of_mem_residual hmeagre
  obtain ⟨y, hy⟩ := hdense.nonempty_iff.mpr ⟨x⟩
  exact hy trivial

/-- `TBE-OP-9508` (disproved): every Alexandrov-discrete topological group is extremally
disconnected (every open set is closed). -/
theorem not_op9508 : ¬Curated100Frontier9508 := by
  rintro ⟨X, _, hGrp, _, hnotED⟩
  obtain ⟨hG, htg⟩ := hGrp.out
  let H : Set X := minOpen (1 : X)
  have hHo : IsOpen H := isOpen_minOpen 1
  have h1H : (1 : X) ∈ H := mem_minOpen_self 1
  have hHinv : ∀ h ∈ H, h⁻¹ ∈ H := by
    have hinv_o : IsOpen (Inv.inv ⁻¹' H) := hHo.preimage continuous_inv
    have h1inv : (1 : X) ∈ Inv.inv ⁻¹' H := by simpa using h1H
    exact fun h hh ↦ minOpen_subset_of_isOpen hinv_o h1inv hh
  have hmin_eq : ∀ x : X, minOpen x = (fun y ↦ x * y) '' H := fun x ↦ by
    refine Subset.antisymm ?_ ?_
    · have ho : IsOpen ((fun y ↦ x * y) '' H) := by
        have heq : (fun y ↦ x * y) '' H = (fun y ↦ x⁻¹ * y) ⁻¹' H := by
          ext y
          exact ⟨fun ⟨h, hh, hxy⟩ ↦ by simpa [← hxy] using hh,
            fun hy ↦ ⟨x⁻¹ * y, hy, mul_inv_cancel_left x y⟩⟩
        rw [heq]
        exact hHo.preimage (continuous_const_mul x⁻¹)
      exact minOpen_subset_of_isOpen ho ⟨1, h1H, mul_one x⟩
    · rintro _ ⟨h, hhH, rfl⟩
      have ho : IsOpen ((fun y ↦ x * y) ⁻¹' minOpen x) :=
        (isOpen_minOpen x).preimage (continuous_const_mul x)
      have h1 : (1 : X) ∈ (fun y ↦ x * y) ⁻¹' minOpen x := by simpa using mem_minOpen_self x
      exact minOpen_subset_of_isOpen ho h1 hhH
  refine hnotED ⟨fun U hUo ↦ ?_⟩
  have hcl_eq : closure U = U := by
    refine Subset.antisymm (fun x hxcl ↦ ?_) subset_closure
    obtain ⟨u, huMin, huU⟩ := mem_closure_iff.mp hxcl (minOpen x) (isOpen_minOpen x)
      (mem_minOpen_self x)
    rw [hmin_eq x] at huMin
    obtain ⟨h, hhH, rfl⟩ := huMin
    have hxMinU : x ∈ minOpen (x * h) := by
      rw [hmin_eq (x * h)]
      exact ⟨h⁻¹, hHinv h hhH, by simp⟩
    exact minOpen_subset_of_isOpen hUo huU hxMinU
  rw [hcl_eq]
  exact hUo

/-- `TBE-OP-9778` (proved): `I` with the Alexandrov upset topology is Alexandrov-discrete, has the
fixed-point property (via Knaster–Tarski), and is not scattered (`Ico 0 1` is preperfect). -/
theorem op9778 : Curated100Frontier9778 := by
  let t : TopologicalSpace I :=
    { IsOpen := fun U ↦ ∀ x ∈ U, ∀ y : I, x ≤ y → y ∈ U
      isOpen_univ := fun _ _ _ _ ↦ trivial
      isOpen_inter := fun _ _ hU hV x hx y hxy ↦ ⟨hU x hx.1 y hxy, hV x hx.2 y hxy⟩
      isOpen_sUnion := fun _ hS x ⟨U, hUS, hxU⟩ y hxy ↦ ⟨U, hUS, hS U hUS x hxU y hxy⟩ }
  refine ⟨I, t, ?_, ?_, ?_⟩
  · exact ⟨fun S hS x hx y hxy U hUS ↦ hS U hUS x (hx U hUS) y hxy⟩
  · refine ⟨fun f hf ↦ ?_⟩
    have hmono : Monotone f := fun x y hxy ↦ by
      have ho : @IsOpen I t (Ici (f x)) := fun a ha b hab ↦ le_trans ha hab
      have hpre : @IsOpen I t (f ⁻¹' Ici (f x)) := ho.preimage hf
      exact hpre x le_rfl y hxy
    let F : I →o I := ⟨f, hmono⟩
    exact ⟨OrderHom.lfp F, OrderHom.isFixedPt_lfp F⟩
  · intro hSc
    let S : Set I := {x : I | x < 1}
    have hpre : @Preperfect I t S := fun x hxS ↦ by
      rw [@accPt_iff_nhds I t]
      intro U hU
      obtain ⟨V, hVU, hVo, hxV⟩ := (@mem_nhds_iff I t _ _).mp hU
      let mid : I := ⟨((x : ℝ) + 1) / 2, by
        have hx0 := x.property.1; have hx1 := x.property.2
        constructor <;> linarith⟩
      have hx_lt_mid : x < mid := by
        change (x : ℝ) < ((x : ℝ) + 1) / 2
        have hlt : (x : ℝ) < 1 := hxS
        linarith
      have hmid_lt_one : mid < (1 : I) := by
        change ((x : ℝ) + 1) / 2 < 1
        have hlt : (x : ℝ) < 1 := hxS
        linarith
      exact ⟨mid, ⟨hVU (hVo x hxV mid (le_of_lt hx_lt_mid)), hmid_lt_one⟩, ne_of_gt hx_lt_mid⟩
    have hempty := hSc.eq_empty_of_preperfect S hpre
    have h0S : (0 : I) ∈ S := show (0 : ℝ) < 1 by norm_num
    rw [hempty] at h0S
    exact h0S

/-! ### Part 4: Large-cardinality obstructions & constructions (`+70`) -/

/-- A type of cardinality strictly greater than `2 ^ 𝔠`. -/
private abbrev SuperCont : Type := Set (Set ℝ)

private theorem not_superCont_le_two_pow_continuum : ¬(#SuperCont ≤ 2 ^ 𝔠) := by
  intro hle
  have hcard : #SuperCont = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
    simp only [SuperCont, Cardinal.mk_set, Cardinal.mk_real]
  rw [hcard] at hle
  exact not_le_of_gt (Cardinal.cantor ((2 : Cardinal) ^ 𝔠)) hle

/-- de Groot's theorem: every Hausdorff hereditarily Lindelöf space has cardinality `≤ 𝔠`
(proved via Hodel's `ω₁`-closure construction). -/
private theorem card_le_continuum_of_t2_hereditarilyLindelof {X : Type} [TopologicalSpace X]
    [T2Space X] [hHL : HereditarilyLindelofSpace X] : #X ≤ 𝔠 := by
  classical
  by_cases hneX : Nonempty X
  · obtain ⟨x₀⟩ := hneX
    -- Step 1: Every point `x : X` is a countable intersection of open neighborhoods.
    have hgdelta : ∀ x : X, ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ x ∈ V n) ∧ ⋂ n, V n = {x} := by
      intro x
      by_cases hne : ({x}ᶜ : Set X).Nonempty
      · have hsep : ∀ y : ({x}ᶜ : Set X), ∃ U V : Set X,
            IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y.val ∈ V ∧ Disjoint U V := fun y ↦
          t2_separation (Ne.symm y.property)
        choose U V hUo hVo hxU hyV hUV using hsep
        have hL : IsLindelof ({x}ᶜ : Set X) := hHL.isLindelof _
        have hcov : ({x}ᶜ : Set X) ⊆ ⋃ y : ({x}ᶜ : Set X), V y := fun y hy ↦
          mem_iUnion.mpr ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩
        obtain ⟨t, htcnt, htcov⟩ := hL.elim_countable_subcover V hVo hcov
        have htne : t.Nonempty := by
          obtain ⟨y, hy⟩ := hne
          obtain ⟨z, hzt, _⟩ := mem_iUnion₂.mp (htcov hy)
          exact ⟨z, hzt⟩
        obtain ⟨e, hesurj⟩ := htcnt.exists_eq_range htne
        refine ⟨fun n ↦ U (e n), fun n ↦ ⟨hUo (e n), hxU (e n)⟩, ?_⟩
        ext y
        simp only [mem_iInter, mem_singleton_iff]
        constructor
        · intro hyU
          by_contra hne'
          obtain ⟨z, hzt, hyVz⟩ := mem_iUnion₂.mp (htcov hne')
          rw [hesurj] at hzt
          obtain ⟨n, rfl⟩ := hzt
          exact Set.disjoint_left.mp (hUV (e n)) (hyU n) hyVz
        · rintro rfl n; exact hxU (e n)
      · rw [Set.not_nonempty_iff_eq_empty, compl_empty_iff] at hne
        exact ⟨fun _ ↦ Set.univ, fun _ ↦ ⟨isOpen_univ, trivial⟩, by simp [hne]⟩
    choose V hVo hVeq using hgdelta
    -- Step 2: Hodel's `ω₁`-closure `A : OmegaOne → Set X` seeded with `x₀` and `#(A α) ≤ 𝔠`.
    let step : Set X → Set X := fun S ↦
      insert x₀ S ∪ range (fun f : ℕ → S × ℕ ↦
        if h : (Set.univ \ ⋃ n, V (f n).1.val (f n).2).Nonempty then h.choose else x₀)
    have hstep_card : ∀ S : Set X, #S ≤ 𝔠 → #(step S) ≤ 𝔠 := fun S hS ↦ by
      have hins : #(insert x₀ S : Set X) ≤ 𝔠 := by
        refine (Cardinal.mk_union_le ({x₀} : Set X) S).trans ?_
        exact Cardinal.add_le_of_le Cardinal.aleph0_le_continuum
          ((Cardinal.mk_singleton x₀).le.trans (Cardinal.one_lt_aleph0.le.trans
            Cardinal.aleph0_le_continuum)) hS
      refine (Cardinal.mk_union_le _ _).trans
        (Cardinal.add_le_of_le Cardinal.aleph0_le_continuum hins ?_)
      refine Cardinal.mk_range_le.trans ?_
      have hprod : #(S × ℕ) ≤ 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
        exact (mul_le_mul' hS le_rfl).trans (by
          rw [Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
            Cardinal.aleph0_ne_zero])
      calc #(ℕ → S × ℕ) = #(S × ℕ) ^ Cardinal.aleph0 := by
              rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ 𝔠 ^ Cardinal.aleph0 := Cardinal.power_le_power_right hprod
        _ = 𝔠 := by
            rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]
    let A : OmegaOne → Set X := WellFounded.fix wellFounded_lt fun α f ↦
      step (⋃ (β : {β : OmegaOne // β < α}), f β.val β.property)
    have hA_eq : ∀ α : OmegaOne, A α = step (⋃ (β : {β : OmegaOne // β < α}), A β.val) :=
      fun α ↦ WellFounded.fix_eq wellFounded_lt _ α
    have hA_card : ∀ α : OmegaOne, #(A α) ≤ 𝔠 := by
      intro α
      induction α using WellFoundedLT.induction with
      | ind α ih =>
        rw [hA_eq α]
        apply hstep_card
        have h1 : #(⋃ (β : {β : OmegaOne // β < α}), A β.val) ≤
            Cardinal.sum fun β : {β : OmegaOne // β < α} ↦ #(A β.val) :=
          Cardinal.mk_iUnion_le_sum_mk
        have h2 : (Cardinal.sum fun β : {β : OmegaOne // β < α} ↦ #(A β.val)) ≤
            Cardinal.sum fun _ : {β : OmegaOne // β < α} ↦ 𝔠 :=
          Cardinal.sum_le_sum _ _ fun β ↦ ih β.val β.property
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id] at h2
        have hcnt : #{β : OmegaOne // β < α} ≤ Cardinal.aleph0 :=
          (OmegaOne.countable_Iio α).le_aleph0
        exact (h1.trans h2).trans ((mul_le_mul' hcnt le_rfl).trans (by
          rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
            Cardinal.aleph0_ne_zero]))
    let Aall : Set X := ⋃ α : OmegaOne, A α
    have hx₀_Aall : x₀ ∈ Aall := by
      refine mem_iUnion.mpr ⟨⊥, ?_⟩
      rw [hA_eq ⊥]
      exact Or.inl (mem_insert x₀ _)
    have hAall_card : #Aall ≤ 𝔠 := by
      have hO_card : #OmegaOne = Cardinal.aleph 1 := by
        change #(Ordinal.omega 1).ToType = Cardinal.aleph 1
        rw [Cardinal.mk_toType, Ordinal.card_omega]
      have h1 : #Aall ≤ Cardinal.sum fun α : OmegaOne ↦ #(A α) := Cardinal.mk_iUnion_le_sum_mk
      have h2 : (Cardinal.sum fun α : OmegaOne ↦ #(A α)) ≤ Cardinal.sum fun _ : OmegaOne ↦ 𝔠 :=
        Cardinal.sum_le_sum _ _ hA_card
      rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, hO_card] at h2
      exact (h1.trans h2).trans (by
        rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph_one_le_continuum
          (Cardinal.aleph_pos 1).ne'])
    -- Step 3: Show `Aall = univ`.
    have hAall_univ : Aall = Set.univ := by
      by_contra hne
      have hex : ∃ z : X, z ∉ Aall := by
        by_contra hall; push Not at hall; exact hne (eq_univ_iff_forall.mpr hall)
      obtain ⟨z, hz⟩ := hex
      have hpick : ∀ y : Aall, ∃ k : ℕ, z ∉ V y.val k := fun y ↦ by
        by_contra hall; push Not at hall
        have hzV : z ∈ ⋂ k, V y.val k := mem_iInter.mpr hall
        rw [hVeq y.val] at hzV
        exact hz (mem_singleton_iff.mp hzV ▸ y.property)
      choose k hk using hpick
      have hL : IsLindelof Aall := hHL.isLindelof Aall
      have hcov : Aall ⊆ ⋃ y : Aall, V y.val (k y) := fun y hy ↦
        mem_iUnion.mpr ⟨⟨y, hy⟩, (hVo y (k ⟨y, hy⟩)).2⟩
      obtain ⟨t, htcnt, htcov⟩ := hL.elim_countable_subcover (fun y : Aall ↦ V y.val (k y))
        (fun y ↦ (hVo y.val (k y)).1) hcov
      have htne : t.Nonempty := by
        obtain ⟨y, hyt, _⟩ := mem_iUnion₂.mp (htcov hx₀_Aall)
        exact ⟨y, hyt⟩
      obtain ⟨e, hesurj⟩ := htcnt.exists_eq_range htne
      have hα_ex : ∀ n : ℕ, ∃ α : OmegaOne, (e n).val ∈ A α := fun n ↦ mem_iUnion.mp (e n).property
      choose α hα using hα_ex
      obtain ⟨μ, hμ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
      obtain ⟨μ', hμ'⟩ := exists_gt μ
      have hμ_lt : ∀ n : ℕ, α n < μ' := fun n ↦ lt_of_le_of_lt (hμ ⟨n, rfl⟩) hμ'
      have he_mem : ∀ n : ℕ, (e n).val ∈ ⋃ (β : {β : OmegaOne // β < μ'}), A β.val := fun n ↦
        mem_iUnion.mpr ⟨⟨α n, hμ_lt n⟩, hα n⟩
      let S' : Set X := ⋃ (β : {β : OmegaOne // β < μ'}), A β.val
      let f : ℕ → S' × ℕ := fun n ↦ (⟨(e n).val, he_mem n⟩, k (e n))
      have hmiss : (Set.univ \ ⋃ n, V (f n).1.val (f n).2).Nonempty := by
        refine ⟨z, trivial, ?_⟩
        intro hzU
        obtain ⟨n, hzn⟩ := mem_iUnion.mp hzU
        exact hk (e n) hzn
      have hp_mem : hmiss.choose ∈ A μ' := by
        rw [hA_eq μ']
        refine Or.inr ⟨f, ?_⟩
        simp only [hmiss, ↓reduceDIte]
      have hp_in_Aall : hmiss.choose ∈ Aall := mem_iUnion.mpr ⟨μ', hp_mem⟩
      obtain ⟨y, hyt, hpy⟩ := mem_iUnion₂.mp (htcov hp_in_Aall)
      rw [hesurj] at hyt
      obtain ⟨n, rfl⟩ := hyt
      exact hmiss.choose_spec.2 (mem_iUnion.mpr ⟨n, hpy⟩)
    have hXeq : #X = #Aall := by rw [hAall_univ, Cardinal.mk_univ]
    exact hXeq ▸ hAall_card
  · have _ : IsEmpty X := not_nonempty_iff.mp hneX
    simp

private theorem t2Space_of_fullyT4_t1 {X : Type*} [TopologicalSpace X]
    [hF : FullyT4Space X] [T1Space X] : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  let U : Set (Set X) := {{x}ᶜ, {y}ᶜ}
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro u (rfl | rfl) <;> exact isClosed_singleton.isOpen_compl
  have hUcov : ⋃₀ U = Set.univ := by
    ext z
    simp only [mem_sUnion, mem_insert_iff, mem_singleton_iff, mem_univ, iff_true, U]
    by_cases hzx : z = x
    · exact ⟨{y}ᶜ, Or.inr rfl, hzx ▸ hxy⟩
    · exact ⟨{x}ᶜ, Or.inl rfl, hzx⟩
  obtain ⟨V, hVo, hVcov, hVstar⟩ := hF.pointStar_refinement U hUo hUcov
  obtain ⟨vx, hvxV, hxvx⟩ := mem_sUnion.mp (hVcov ▸ mem_univ x)
  obtain ⟨vy, hvyV, hyvy⟩ := mem_sUnion.mp (hVcov ▸ mem_univ y)
  refine ⟨vx, vy, hVo vx hvxV, hVo vy hvyV, hxvx, hyvy, ?_⟩
  rw [Set.disjoint_left]
  intro z hzvx hzvy
  obtain ⟨u, huU, hstar⟩ := hVstar z
  rcases huU with rfl | rfl
  · exact hstar vx hvxV hzvx hxvx rfl
  · exact hstar vy hvyV hzvy hyvy rfl

/-- `TBE-OP-7947` (disproved): fully normal (`FullyT4 ∧ T1`) hereditarily Lindelöf implies
`#X ≤ 𝔠 ≤ 2^𝔠`. -/
theorem not_op7947 : ¬Curated100Frontier7947 := by
  rintro ⟨X, _, ⟨_, _⟩, _, hnotCard⟩
  have _ : T2Space X := t2Space_of_fullyT4_t1
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `TBE-OP-8294` (disproved): totally separated (`⇒ T2`) hereditarily Lindelöf implies `#X ≤ 2^𝔠`.
-/
theorem not_op8294 : ¬Curated100Frontier8294 := by
  rintro ⟨X, _, _, _, hnotCard⟩
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `TBE-OP-8396` (disproved): functionally Hausdorff (`⇒ T2`) hereditarily Lindelöf implies
`#X ≤ 2^𝔠`. -/
theorem not_op8396 : ¬Curated100Frontier8396 := by
  rintro ⟨X, _, hFH, _, hnotCard⟩
  have _ : T2Space X := ⟨fun x y hxy ↦ by
    obtain ⟨f, hfx, hfy⟩ := hFH.exists_continuousMap x y hxy
    have hfxy : f x ≠ f y := by rw [hfx, hfy]; exact zero_ne_one
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hfxy
    exact ⟨f ⁻¹' U, f ⁻¹' V, hUo.preimage f.continuous, hVo.preimage f.continuous, hxU, hyV,
      hUV.preimage f⟩⟩
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `TBE-OP-8426` (disproved): `T_{2.5}` (`⇒ T2`) hereditarily Lindelöf implies `#X ≤ 2^𝔠`. -/
theorem not_op8426 : ¬Curated100Frontier8426 := by
  rintro ⟨X, _, _, _, hnotCard⟩
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `TBE-OP-8462` (disproved): Hausdorff hereditarily Lindelöf implies `#X ≤ 2^𝔠`. -/
theorem not_op8462 : ¬Curated100Frontier8462 := by
  rintro ⟨X, _, _, _, hnotCard⟩
  exact hnotCard (card_le_continuum_of_t2_hereditarilyLindelof.trans (le_of_lt (Cardinal.cantor 𝔠)))

/-- `GenericCofinite`: `Option SuperCont` with opens `∅` and `{none} ∪ (some '' Fᶜ)` for finite `F`.
-/
private def GenericCofinite : Type := Option SuperCont

private instance : TopologicalSpace GenericCofinite where
  IsOpen U := U = ∅ ∨ (none ∈ U ∧ Uᶜ.Finite)
  isOpen_univ := Or.inr ⟨trivial, by simp⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hU0, hUf⟩
    · exact Or.inl (empty_inter _)
    · rcases hV with rfl | ⟨hV0, hVf⟩
      · exact Or.inl (inter_empty _)
      · exact Or.inr ⟨⟨hU0, hV0⟩, by rw [compl_inter]; exact hUf.union hVf⟩
  isOpen_sUnion S hS := by
    by_cases hempty : ⋃₀ S = ∅
    · exact Or.inl hempty
    · obtain ⟨_, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hempty
      rcases hS U hUS with rfl | ⟨hU0, hUf⟩
      · exact False.elim hxU
      · refine Or.inr ⟨⟨U, hUS, hU0⟩, hUf.subset ?_⟩
        exact compl_subset_compl.mpr (subset_sUnion_of_mem hUS)

/-- `TBE-OP-8581` (proved): `GenericCofinite` has the fixed-point property, is hereditarily
separable, and has cardinality `> 2^𝔠`. -/
theorem op8581 : Curated100Frontier8581 := by
  refine ⟨GenericCofinite, inferInstance, ?_, ?_, ?_⟩
  · -- Fixed-point property: if `f none = some x₀`, then `f` must be constant `= some x₀`.
    refine ⟨fun f hf ↦ ?_⟩
    cases h0 : f none with
    | none => exact ⟨none, h0⟩
    | some x₀ =>
      have hUo : @IsOpen GenericCofinite _ (({Option.some x₀} : Set GenericCofinite)ᶜ) :=
        Or.inr ⟨fun h ↦ Option.some_ne_none x₀ (mem_singleton_iff.mp h).symm,
          by rw [compl_compl]; exact finite_singleton _⟩
      have hpre : @IsOpen GenericCofinite _ (f ⁻¹' ({Option.some x₀} : Set GenericCofinite)ᶜ) :=
        hUo.preimage hf
      rcases hpre with hempty | ⟨hnone, _⟩
      · refine ⟨Option.some x₀, ?_⟩
        by_contra hne
        have hmem : Option.some x₀ ∈ f ⁻¹' ({Option.some x₀} : Set GenericCofinite)ᶜ := hne
        rw [hempty] at hmem
        exact hmem
      · exact False.elim (hnone h0)
  · -- Hereditarily separable: if `none ∈ S`, `{none}` is dense; else `S` has cofinite topology.
    refine ⟨fun S ↦ ?_⟩
    by_cases h0 : (none : GenericCofinite) ∈ S
    · refine ⟨{⟨none, h0⟩}, countable_singleton _, dense_iff_inter_open.mpr fun U hUo hUne ↦ ?_⟩
      obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
      rcases hWo with rfl | ⟨hW0, _⟩
      · obtain ⟨y, hy⟩ := hUne; exact False.elim hy
      · exact ⟨⟨none, h0⟩, hW0, mem_singleton _⟩
    · by_cases hfin : S.Finite
      · exact ⟨Set.univ, (Set.countable_univ_iff.mpr hfin.countable.to_subtype), dense_univ⟩
      · have hinf : Infinite S := Set.infinite_coe_iff.mpr hfin
        let emb : ℕ ↪ S := Infinite.natEmbedding S
        refine ⟨range emb, countable_range emb, dense_iff_inter_open.mpr fun U hUo hUne ↦ ?_⟩
        obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
        rcases hWo with rfl | ⟨_, hWf⟩
        · obtain ⟨y, hy⟩ := hUne; exact False.elim hy
        · have hpre_fin : (Subtype.val ⁻¹' Wᶜ : Set S).Finite :=
            hWf.preimage Subtype.val_injective.injOn
          have hnat_fin : {n : ℕ | emb n ∉ Subtype.val ⁻¹' W}.Finite :=
            hpre_fin.preimage emb.injective.injOn
          obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hnat_fin).nonempty
          exact ⟨emb n, of_not_not hn.2, ⟨n, rfl⟩⟩
  · intro hle
    exact not_superCont_le_two_pow_continuum
      ((Cardinal.mk_le_of_injective (f := (Option.some : SuperCont → GenericCofinite))
        (Option.some_injective _)).trans hle)

/-- `FreeUltrafilterSpace`: `SuperCont` equipped with the free ultrafilter topology `{∅} ∪ 𝒰`
for a nonprincipal ultrafilter `𝒰` on `SuperCont`. -/
private def FreeUltrafilterSpace : Type := SuperCont

private lemma superCont_infinite : Infinite SuperCont := by
  by_contra hfin
  have _ : Finite SuperCont := not_infinite_iff_finite.mp hfin
  exact not_superCont_le_two_pow_continuum
    (Cardinal.mk_le_aleph0.trans (Cardinal.aleph0_le_continuum.trans
      (le_of_lt (Cardinal.cantor 𝔠))))

private def freeUltra : Ultrafilter SuperCont :=
  have _ : Infinite SuperCont := superCont_infinite
  Ultrafilter.of (Filter.cofinite : Filter SuperCont)

private lemma freeUltra_compl_singleton (x : SuperCont) : ({x}ᶜ : Set SuperCont) ∈ freeUltra :=
  Ultrafilter.of_le Filter.cofinite (by simp [Filter.mem_cofinite])

private instance : TopologicalSpace FreeUltrafilterSpace where
  IsOpen U := U = ∅ ∨ U ∈ freeUltra
  isOpen_univ := Or.inr freeUltra.univ_mem
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter _)
    · rcases hV with rfl | hV
      · exact Or.inl (inter_empty _)
      · exact Or.inr (freeUltra.inter_mem hU hV)
  isOpen_sUnion S hS := by
    by_cases hempty : ⋃₀ S = ∅
    · exact Or.inl hempty
    · obtain ⟨_, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hempty
      rcases hS U hUS with rfl | hU
      · exact False.elim hxU
      · exact Or.inr (freeUltra.sets_of_superset hU (subset_sUnion_of_mem hUS))

/-- `TBE-OP-10940` (proved): `FreeUltrafilterSpace` is biconnected, non-sober (`T₁` irreducible
without a generic point), and has cardinality `> 2^𝔠`. -/
theorem op10940 : Curated100Frontier10940 := by
  have hpre : PreconnectedSpace FreeUltrafilterSpace := by
    refine ⟨isPreconnected_iff_subset_of_disjoint_closed.mpr fun A B hAc hBc hAB _ ↦ ?_⟩
    by_contra hnot
    push Not at hnot
    obtain ⟨a, _, haA⟩ := Set.not_subset.mp hnot.1
    obtain ⟨b, _, hbB⟩ := Set.not_subset.mp hnot.2
    rcases hAc.isOpen_compl with h0 | hA'
    · exact (Set.eq_empty_iff_forall_notMem.mp h0 a) haA
    · rcases hBc.isOpen_compl with h0' | hB'
      · exact (Set.eq_empty_iff_forall_notMem.mp h0' b) hbB
      · have hinter : (Aᶜ ∩ Bᶜ : Set FreeUltrafilterSpace) ∈ freeUltra :=
          freeUltra.inter_mem hA' hB'
        obtain ⟨z, hzA, hzB⟩ := freeUltra.nonempty_of_mem hinter
        rcases hAB (mem_univ z) with h | h
        · exact hzA h
        · exact hzB h
  have hT1 : T1Space FreeUltrafilterSpace :=
    ⟨fun x ↦ isOpen_compl_iff.mp (Or.inr (freeUltra_compl_singleton x))⟩
  refine ⟨FreeUltrafilterSpace, inferInstance, ?_, not_superCont_le_two_pow_continuum, ?_⟩
  · -- Biconnected: for any partition `univ = s ∪ t`, one side lies in `freeUltra`, making the
    -- other side discrete (hence preconnected ⇒ subsingleton).
    refine ⟨fun s t hs ht hdisj huniv ↦ ?_⟩
    have hdisc_of_compl_mem : ∀ {A B : Set FreeUltrafilterSpace},
        Disjoint A B → A ∪ B = Set.univ → A ∈ freeUltra → IsPreconnected B → B.Subsingleton := by
      intro A B hAB hABu hAU hB x hxB y hyB
      by_contra hne
      let U : Set FreeUltrafilterSpace := insert x A
      let V : Set FreeUltrafilterSpace := A ∪ (B \ {x})
      have hUo : IsOpen U := Or.inr (freeUltra.sets_of_superset hAU (subset_insert x A))
      have hVo : IsOpen V := Or.inr (freeUltra.sets_of_superset hAU subset_union_left)
      have hBcov : B ⊆ U ∪ V := fun z hzB ↦ by
        by_cases hzx : z = x
        · exact Or.inl (hzx ▸ mem_insert x A)
        · exact Or.inr (Or.inr ⟨hzB, hzx⟩)
      have hBU : (B ∩ U).Nonempty := ⟨x, hxB, mem_insert x A⟩
      have hBV : (B ∩ V).Nonempty := ⟨y, hyB, Or.inr ⟨hyB, Ne.symm hne⟩⟩
      obtain ⟨z, hzB, hzU, hzV⟩ := hB U V hUo hVo hBcov hBU hBV
      rcases hzU with rfl | hzA
      · rcases hzV with hzA' | ⟨_, hne'⟩
        · exact Set.disjoint_left.mp hAB hzA' hzB
        · exact hne' rfl
      · exact Set.disjoint_left.mp hAB hzA hzB
    rcases Ultrafilter.mem_or_compl_mem freeUltra s with hsU | hscU
    · exact Or.inr (hdisc_of_compl_mem hdisj huniv hsU ht)
    · have htU : t ∈ freeUltra := freeUltra.sets_of_superset hscU fun z hz ↦ by
        rcases huniv ▸ mem_univ z with h | h
        · exact False.elim (hz h)
        · exact h
      exact Or.inl (hdisc_of_compl_mem hdisj.symm (union_comm s t ▸ huniv) htU hs)
  · -- Not sober: `univ` is irreducible closed with no generic point (since `T₁` and nontrivial).
    intro hSober
    have hirr : IsIrreducible (Set.univ : Set FreeUltrafilterSpace) := by
      have _ : Infinite FreeUltrafilterSpace := superCont_infinite
      refine ⟨univ_nonempty, fun U V hUo hVo ⟨_, _, haU⟩ ⟨_, _, hbV⟩ ↦ ?_⟩
      rcases hUo with rfl | hU'
      · exact False.elim haU
      · rcases hVo with rfl | hV'
        · exact False.elim hbV
        · obtain ⟨z, hzU, hzV⟩ := freeUltra.nonempty_of_mem (freeUltra.inter_mem hU' hV')
          exact ⟨z, trivial, hzU, hzV⟩
    obtain ⟨g, hg⟩ := hSober.sober hirr isClosed_univ
    have _ : Infinite FreeUltrafilterSpace := superCont_infinite
    obtain ⟨y, hy⟩ := exists_ne g
    have hmem : y ∈ closure ({g} : Set FreeUltrafilterSpace) := hg.symm ▸ mem_univ y
    rw [isClosed_singleton.closure_eq] at hmem
    exact hy (mem_singleton_iff.mp hmem)

end TopologyByExample.OpenProblems.Solutions.AgyProfilesWave10B
