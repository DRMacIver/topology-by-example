/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3105.Space
import TopologyByExample.OpenProblems.Solutions.TbeOp1852.Bridge
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.OnePointWithTop

/-!
# TBE-OP-3105: upper Vietoris and Scott topologies differ for a first-countable sober space

We prove `disproved : ¬ XuZhaoFirstCountableWellFilteredUpperVietorisEqualsScott`, a negative
answer to Question 6.13 of Xu and Zhao, *Some open problems on well-filtered spaces and sober
spaces*: there is a first-countable well-filtered space `X` (in fact Hausdorff) for which the
upper Vietoris topology on the nonempty compact saturated subsets `K(X)` is strictly coarser than
the Scott topology of `K(X)` ordered by reverse inclusion.

`X` is the product of the Alexandroff duplicate `Y` of the Cantor space with the convergent
sequence `ℕ ∪ {∞}`, minus the points `(outer b, ∞)` (see `TbeOp3105.Space`). A compact set meets
each outer column `{outer b} × ℕ` in a bounded set, and hence (since there are uncountably many
columns) fails only finitely many of the conditions "at height `n` it misses more than `n` outer
columns". The family of compact sets satisfying all of them is Scott open and contains the roof
`range inner × {∞}`; but by the tube lemma every open set around the roof contains a whole slice
`V × {n}` with `V ⊇ range inner` cofinite in `Y` and `n` as large as wanted, so no upper Vietoris
neighbourhood of the roof is contained in the family.

The example and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology Filter
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3105

open SpmAndArxivSurveys

private abbrev KSpace := SmythCarrier Space

/-- Reverse inclusion on `K(X)`, the same order the catalogue statement installs with `letI`. -/
local instance (priority := 10000) : PartialOrder (SmythCarrier Space) where
  le A B := B.val ⊆ A.val
  lt A B := B.val ⊆ A.val ∧ ¬ A.val ⊆ B.val
  lt_iff_le_not_ge _ _ := Iff.rfl
  le_refl _ := Subset.rfl
  le_trans _ _ _ h₁ h₂ := h₂.trans h₁
  le_antisymm _ _ h₁ h₂ := Subtype.ext (Subset.antisymm h₂ h₁)

private def good (K : KSpace) (n : ℕ) : Prop :=
  ∃ F : Finset B, n < F.card ∧ ∀ b ∈ F, dot b n ∉ K.val

private theorem good_mono {K L : KSpace} (h : L.val ⊆ K.val) {n} (hg : good K n) : good L n := by
  obtain ⟨F, hf, hF⟩ := hg
  exact ⟨F, hf, fun b hb he => hF b hb (h he)⟩

private theorem finite_failures (K : KSpace) : {n | ¬ good K n}.Finite := by
  let A := {n | ¬ good K n}
  have hf (n : A) : {b | dot b n.val ∉ K.val}.Finite := by
    by_contra h
    obtain ⟨F, hF, hc⟩ := Set.Infinite.exists_subset_card_eq h (n.val+1)
    exact n.property ⟨F, by omega, fun b hb => hF hb⟩
  let C := ⋃ n : A, {b | dot b n.val ∉ K.val}
  have hc : C.Countable := countable_iUnion fun n => (hf n).countable
  obtain ⟨b, hb⟩ : ∃ b, b ∉ C := by
    by_contra! h
    exact not_countable_columns (hc.mono fun b _ => h b)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_misses K b)
  refine (finite_Iio N).subset ?_
  intro n hn
  by_contra h
  exact hb (mem_iUnion.mpr ⟨⟨n, hn⟩, hN n (le_of_not_gt h)⟩)

private theorem collect {J : Type} {D : Set KSpace} (hd : DirectedOn (fun a b => b.val ⊆ a.val) D)
    (d : KSpace) (hD : d ∈ D) (P : J → KSpace → Prop)
    (hm : ∀ j (a b : KSpace), b.val ⊆ a.val → P j a → P j b) (F : Finset J)
    (hw : ∀ j ∈ F, ∃ a ∈ D, P j a) : ∃ a ∈ D, a.val ⊆ d.val ∧ ∀ j ∈ F, P j a := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨d, hD, Subset.rfl, by simp⟩
  | insert j F _ ih =>
    obtain ⟨a, ha, hda, hF⟩ := ih fun k hk => hw k (Finset.mem_insert_of_mem hk)
    obtain ⟨b, hb, hj⟩ := hw j (Finset.mem_insert_self ..)
    obtain ⟨c, hc, hac, hbc⟩ := hd _ ha _ hb
    refine ⟨c, hc, hac.trans hda, ?_⟩
    intro k hk
    rcases Finset.mem_insert.mp hk with rfl | h
    · exact hm _ _ _ hbc hj
    · exact hm _ _ _ hac (hF _ h)

private theorem scott : IsScottOpen {K : KSpace | ∀ n, good K n} := by
  refine ⟨fun _ h _ hle n => good_mono hle (h n), ?_⟩
  rintro D ⟨d, hd⟩ hdir k hk hg
  have missing (z : Space) (hz : z ∉ k.val) : ∃ a ∈ D, z ∉ a.val := by
    by_contra! h
    let pt : KSpace := ⟨{z}, singleton_nonempty _, isCompact_singleton, saturated _⟩
    have hub : ∀ a ∈ D, pt.val ⊆ a.val := fun a ha => singleton_subset_iff.mpr (h a ha)
    have hs : pt.val ⊆ k.val := hk.2 hub
    exact hz (hs (mem_singleton z))
  have hg' (n : ℕ) : ∃ a ∈ D, good a n := by
    obtain ⟨F, hF, h₁⟩ := hg n
    obtain ⟨a, ha, _, h₂⟩ := collect hdir d hd (fun b a => dot b n ∉ a.val)
      (fun _ _ _ hle hnot he => hnot (hle he)) F (fun b hb => missing _ (h₁ b hb))
    exact ⟨a, ha, F, hF, h₂⟩
  let F := (finite_failures d).toFinset
  obtain ⟨a, ha, hda, hF⟩ := collect hdir d hd (fun n a => good a n)
    (fun _ _ _ hle hgood => good_mono hle hgood) F (fun n _ => hg' n)
  refine ⟨a, ha, fun n => ?_⟩
  by_cases hn : good d n
  · exact good_mono hda hn
  · exact hF n (by simpa [F] using hn)

private theorem basic {G : Set KSpace} (hg : @IsOpen _ (smythTopology Space) G)
    (hr : roof ∈ G) :
    ∃ U : Set Space, IsOpen U ∧ roof.val ⊆ U ∧ ∀ L : KSpace, L.val ⊆ U → L ∈ G := by
  change TopologicalSpace.GenerateOpen _ G at hg
  induction hg with
  | basic _ h =>
    obtain ⟨U, hu, rfl⟩ := h
    exact ⟨U, hu, hr, fun _ h => h⟩
  | univ => exact ⟨univ, isOpen_univ, subset_univ _, fun _ _ => trivial⟩
  | inter _ _ _ _ ih₁ ih₂ =>
    obtain ⟨U, hu, hU, h₁⟩ := ih₁ hr.1
    obtain ⟨V, hv, hV, h₂⟩ := ih₂ hr.2
    exact ⟨U ∩ V, hu.inter hv, subset_inter hU hV, fun L h =>
      ⟨h₁ L (h.trans inter_subset_left), h₂ L (h.trans inter_subset_right)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨V, hv, hV⟩ := hr
    obtain ⟨U, hu, hU, h⟩ := ih V hv hV
    exact ⟨U, hu, hU, fun L hL => mem_sUnion_of_mem (h L hL) hv⟩

/-- The first-countable Hausdorff space obtained by puncturing the outer columns separates the
Scott topology from the upper Vietoris topology on its nonempty compact subsets. -/
theorem disproved : ¬ XuZhaoFirstCountableWellFilteredUpperVietorisEqualsScott := by
  classical
  intro H
  let : SoberSpace Space := soberSpace_of_t2Space
  have hw := TbeOp1852.isWellFilteredSpace_iff_wellFilteredSpace.mpr
    (wellFilteredSpace_of_soberSpace (X := Space))
  have : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  have : FirstCountableTopology Space :=
    (Topology.IsEmbedding.subtypeVal).firstCountableTopology
  have ho := (H Space hw _).mpr scott
  have hr (n : ℕ) : good roof n := by
    obtain ⟨F, hF⟩ := Infinite.exists_subset_card_eq B (n+1)
    refine ⟨F, by omega, ?_⟩
    rintro b _ ⟨c, he⟩
    have hz : (∞ : OnePoint ℕ) = (n : OnePoint ℕ) :=
      congrArg (fun t : Space => t.val.2) he
    simp at hz
  obtain ⟨U, hu, hU, h⟩ := basic ho hr
  obtain ⟨L, n, F, hL, hcard, hp⟩ := slice_in_open U hu hU
  obtain ⟨E, hE, he⟩ := h L hL n
  have hsub : E ⊆ F := fun b hb => by
    by_contra hn
    exact he b hb (hp b hn)
  exact (hE.trans_le (Finset.card_le_card hsub)).not_ge hcard

end TopologyByExample.OpenProblems.Solutions.TbeOp3105
