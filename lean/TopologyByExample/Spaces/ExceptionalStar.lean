/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactPieceSelection
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.LeafBundle027
import all TopologyByExample.Theorems.CoverGames

/-!
# A star with a distinguished arm

An open set contains copies of its trace on the distinguished arm on all
but countably many arms. Thus the distinguished arm and the ordinary arms
give a strategy for the compact Rothberger game. An infinite collection of
ordinary arms admits a countably infinite closed discrete transversal, so
a relatively compact piece can meet only finitely many punctured arms.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.ExceptionalStar

open CoverGames

/-- The main interval and the other intervals, joined at zero. -/
inductive Star
  /-- A point of the main arm, including the common endpoint. -/
  | main (t : I)
  /-- An ordinary arm away from the centre. -/
  | pt (i : ℝ) (t : {t : I // t ≠ 0})

open TopologyByExample.ExceptionalStar.Star

open Classical in
/-- The parametrisation of an ordinary arm. -/
def arm (i : ℝ) (t : I) : Star := if h : t = 0 then main 0 else pt i ⟨t, h⟩

private theorem at_zero (i) : arm i 0 = main 0 := by simp [arm]

private theorem at_pt (i) (t : {t : I // t ≠ 0}) : arm i t.val = pt i t := by
  simp [arm, t.prop]

instance : TopologicalSpace Star where
  IsOpen U := IsOpen (main ⁻¹' U) ∧ (∀ i, IsOpen (arm i ⁻¹' U)) ∧
    {i | ¬ main ⁻¹' U ⊆ arm i ⁻¹' U}.Countable
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun i ↦ (hu.2.1 i).inter (hv.2.1 i), ?_⟩
    apply (hu.2.2.union hv.2.2).mono
    intro i hi
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hi fun _ hx ↦ ⟨h.1 hx.1, h.2 hx.2⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, fun i ↦ ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).2.1 i
    obtain ⟨T, ht, hc, hcov⟩ :=
      (HereditarilyLindelofSpace.isLindelof (main ⁻¹' ⋃₀ S)).elim_countable_subcover_image
        (c := fun U ↦ main ⁻¹' U) (fun U hu ↦ (hs U hu).1) (by rw [preimage_sUnion])
    apply (hc.biUnion fun U hu ↦ (hs U (ht hu)).2.2).mono
    intro i hi
    by_contra hn
    apply hi
    intro t hx
    obtain ⟨U, hu, hm⟩ := mem_iUnion₂.mp (hcov hx)
    have H : main ⁻¹' U ⊆ arm i ⁻¹' U := by_contra fun h ↦ hn (mem_iUnion₂.mpr ⟨U, hu, h⟩)
    exact mem_sUnion_of_mem (H hm) (ht hu)

private theorem main_cont : Continuous main := continuous_def.mpr fun _ h ↦ h.1

private theorem arm_cont (i) : Continuous (arm i) := continuous_def.mpr fun _ h ↦ h.2.1 i

private def height : Star → I
  | main t => t
  | pt _ t => t.val

open Classical in
private def coord (i : ℝ) : Star → I
  | main _ => 0
  | pt j t => if i = j then t.val else 0

private theorem continuous_of_traces {f : Star → I} {s : Set ℝ} (hs : s.Countable)
    (hm : Continuous (f ∘ main)) (ha : ∀ i, Continuous (f ∘ arm i))
    (he : ∀ i ∉ s, f ∘ main = f ∘ arm i) : Continuous f := by
  refine continuous_def.mpr fun U hu ↦ ⟨hu.preimage hm, fun i ↦ hu.preimage (ha i), ?_⟩
  apply hs.mono
  intro i hi
  by_contra hn
  exact hi (show (f ∘ main) ⁻¹' U ⊆ (f ∘ arm i) ⁻¹' U by rw [he i hn])

private theorem continuous_coord (i) : Continuous (coord i) := by
  have he (j : ℝ) (hj : j ≠ i) : coord i ∘ main = coord i ∘ arm j := by
    ext t
    by_cases h : t = 0 <;> simp [arm, coord, h, hj.symm]
  refine continuous_of_traces (countable_singleton i) (continuous_const (y := 0)) ?_ he
  intro j
  by_cases h : j = i
  · subst j
    have : coord i ∘ arm i = id := by
      funext t
      by_cases h : t = 0 <;> simp [arm, coord, h]
    rw [this]
    exact continuous_id
  rw [← he j h]
  exact continuous_const

instance : T2Space Star := by
  have he (i) : height ∘ main = height ∘ arm i := by
    funext t
    by_cases h : t = 0 <;> simp [arm, height, h]
  have hh : Continuous height := continuous_of_traces countable_empty continuous_id
    (fun i ↦ (he i) ▸ (show Continuous (height ∘ main) from continuous_id)) (fun i _ ↦ he i)
  refine T2Space.of_injective_continuous (f := fun z ↦ (height z, fun i ↦ coord i z))
    ?_ (hh.prodMk (continuous_pi continuous_coord))
  rintro (t | ⟨i, t⟩) (u | ⟨j, u⟩) h
  · exact congrArg main (congrArg Prod.fst h)
  · exact (u.prop (by simpa [coord] using (congrFun (congrArg Prod.snd h) j).symm)).elim
  · exact (t.prop (by simpa [coord] using congrFun (congrArg Prod.snd h) i)).elim
  have hi : i = j := by
    by_contra hn
    exact t.prop (by simpa [coord, hn] using congrFun (congrArg Prod.snd h) i)
  exact congrArg₂ pt hi (Subtype.ext (congrArg Prod.fst h))

instance : ArcConnectedSpace Star := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
  have joined (z : Star) : Joined (main 0) z := by
    cases z with
    | main t => exact (PathConnectedSpace.joined 0 t).map main_cont
    | pt i t => simpa only [at_zero, at_pt] using
        (PathConnectedSpace.joined 0 t.val).map (arm_cont i)
  have : PathPreconnectedSpace Star := ⟨fun x y ↦ (joined x).symm.trans (joined y)⟩
  exact arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected

private def support (A : Set Star) := {i | ∃ t, pt i t ∈ A}

private theorem finite_support {A : Set Star}
    (ha : ∀ U : Set (Set Star), Legal .point U → ∃ V ⊆ U, V.Finite ∧ A ⊆ ⋃₀ V) :
    (support A).Finite := by
  by_contra hinf
  obtain ⟨D, hd, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  have : Nonempty {t : I // t ≠ 0} := ⟨⟨1, one_ne_zero⟩⟩
  choose! t ht using fun i (h : i ∈ D) ↦ hd h
  let p i := pt i (t i)
  let V := (p '' D)ᶜ
  have hv : IsOpen V := by
    have hm : main ⁻¹' V = univ := eq_univ_of_forall fun a ↦ by
      rintro ⟨_, _, hh⟩
      contradiction
    have he (i) (hi : i ∉ D) : arm i ⁻¹' V = univ := by
      apply eq_univ_of_forall
      intro a
      by_cases h : a = 0
      · rw [mem_preimage, h, at_zero]
        exact show (0 : I) ∈ main ⁻¹' V by rw [hm]; trivial
      rintro ⟨j, hj, hh⟩
      rw [show arm i a = pt i ⟨a, h⟩ by simp [arm, h]] at hh
      exact hi ((pt.inj hh).1 ▸ hj)
    refine ⟨by rw [hm]; exact isOpen_univ, fun i ↦ ?_, hc.mono fun i h ↦ by_contra
      fun hn ↦ h (by rw [he i hn]; exact subset_univ _)⟩
    by_cases h : i ∈ D
    · have hs : arm i ⁻¹' V = (arm i) ⁻¹' {p i}ᶜ := by
        ext a
        refine ⟨fun ha heq ↦ ha ⟨_, h, heq.symm⟩, ?_⟩
        rintro ha ⟨j, hj, hh⟩
        by_cases hz : a = 0
        · rw [hz, at_zero] at hh; contradiction
        rw [show arm i a = pt i ⟨a, hz⟩ by simp [arm, hz]] at hh
        obtain rfl := (pt.inj hh).1
        exact ha ((at_pt j ⟨a, hz⟩).trans hh.symm)
      rw [hs]
      exact isOpen_compl_singleton.preimage (arm_cont _)
    rw [he i h]
    exact isOpen_univ
  let W i := coord i ⁻¹' {(0 : I)}ᶜ
  have hl : Legal .point (insert V (range W)) := by
    refine ⟨⟨_, Or.inl rfl⟩, ?_, fun hn ↦ (hn rfl).elim, ?_⟩
    · rintro _ (rfl | ⟨i, rfl⟩)
      · exact hv
      exact isOpen_compl_singleton.preimage (continuous_coord _)
    rintro _ ⟨z, rfl⟩
    by_cases hz : z ∈ V
    · exact ⟨_, Or.inl rfl, singleton_subset_iff.mpr hz⟩
    obtain ⟨i, _, rfl⟩ := not_not.mp hz
    exact ⟨W i, Or.inr (mem_range_self i),
      singleton_subset_iff.mpr (by simp [W, p, coord, (t i).prop])⟩
  obtain ⟨F, hf, hfin, hcov⟩ := ha _ hl
  have hinj : Function.Injective W := by
    intro i j he
    have hh : p i ∈ W j := he ▸ (show p i ∈ W i by simp [W, p, coord, (t i).prop])
    by_contra hn
    simp [W, p, coord, Ne.symm hn] at hh
  apply hi
  apply (hfin.preimage hinj.injOn).subset
  intro i h
  obtain ⟨w, hw, hp⟩ := hcov (ht i h)
  rcases hf hw with rfl | ⟨j, rfl⟩
  · exact (hp (mem_image_of_mem p h)).elim
  have he : j = i := by
    by_contra hn
    simp [W, coord, hn] at hp
  exact he ▸ hw

/-- The main arm is a compact set whose neighbourhoods contain almost every arm. -/
theorem strategic : Wins .compact .one .history Star := by
  apply strategicK_of_compactPieces (isCompact_range main_cont) (fun i ↦ range (arm i))
    (fun i ↦ isCompact_range (arm_cont i))
  · intro A ha
    have hf : (support A).Finite := by
      apply finite_support
      intro U hu
      have hs : A ⊆ ⋃ u ∈ U, u := by
        intro x _
        obtain ⟨u, hm, hx⟩ := hu.2.2.2 {x} ⟨x, rfl⟩
        exact mem_iUnion₂.mpr ⟨u, hm, hx rfl⟩
      obtain ⟨V, hv, hfin, hs'⟩ := ha.elim_finite_subcover_image (c := id) hu.2.1 hs
      exact ⟨V, hv, hfin, by simpa only [id_eq, sUnion_eq_biUnion] using hs'⟩
    refine ⟨hf.toFinset, ?_⟩
    rintro (t | ⟨i, t⟩) h
    · exact Or.inl (mem_range_self _)
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hf.mem_toFinset.mpr ⟨t, h⟩, t.val, at_pt i t⟩)
  intro U ho hm
  apply ho.2.2.mono
  intro i hi he
  exact hi (range_subset_iff.mpr fun t ↦ he (hm (mem_range_self t)))

/-- Countably many relatively compact pieces miss an ordinary arm. -/
theorem not_markov : ¬ Wins .compact .fin .current Star := by
  intro h
  obtain ⟨A, he, hs⟩ := (sigmaRelative_of_markov (markovMenger_of_markovK h)).out
  apply not_countable_univ (α := ℝ)
  apply (countable_iUnion fun n ↦ (finite_support (hs n)).countable).mono
  intro i _
  obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp he (pt i ⟨1, one_ne_zero⟩)
  exact mem_iUnion.mpr ⟨n, _, hn⟩

end TopologyByExample.ExceptionalStar
