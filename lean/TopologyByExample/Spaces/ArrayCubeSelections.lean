/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ArrayCube
import Mathlib.Topology.Sequences
import Mathlib.Topology.Metrizable.Basic

/-!
# Sequential pseudocompactness of the array compactum

A sequence of basic open sets mentions only countably many blocks.
On these blocks thin to convergence of the prescribed bits and all
exceptional coordinates. In every other block, finitely many entries
of a late level can be chosen arbitrarily, since any fixed finite
set is eventually permitted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.ArrayCube

variable {R : Rules}

theorem cylinder {U : Set (Space R)} {x : Space R} (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x.val.1, ∃ F : Finset (Bits × Bits),
      ∀ y : Space R, y.val.1 ∈ V → (∀ p ∈ F, y.val.2 p = x.val.2 p) → y ∈ U := by
  obtain ⟨W, hs, hw, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨A, ha, rfl⟩ := isOpen_induced_iff.mp hw
  obtain ⟨V, B, hv, hb, hxv, hxb, ht⟩ := isOpen_prod_iff.mp ha x.val.1 x.val.2 hx
  obtain ⟨F, J, hj, hJ⟩ := isOpen_pi_iff.mp hb _ hxb
  refine ⟨V, hv.mem_nhds hxv, F, fun y hy he ↦ hs (ht ⟨hy, hJ ?_⟩)⟩
  exact fun p hp ↦ (he p hp).symm ▸ (hj p hp).2

private noncomputable def clip (n : ℕ) (x : Grid) (T : Set Bits) : Grid :=
  open Classical in fun p ↦ if p.2 ∈ T then x p else p.1 n

private theorem clip_subset {T : Set Bits} (n : ℕ) (x : Grid) (b : Bits) :
    exceptions n (clip n x T) b ⊆ T ∩ exceptions n x b := by
  classical
  intro a ha
  have ht : a ∈ T := by_contra fun hn ↦ ha (by simp [clip, hn])
  exact ⟨ht, by simpa [clip, exceptions, ht] using ha⟩

private theorem valid_clip {T : Set Bits} {n : ℕ} (ht : R.allows n T) (x : Grid) :
    Valid R n (clip n x T) :=
  fun b ↦ R.mono ht ((clip_subset _ _ b).trans inter_subset_left)

theorem finite_cylinder {U : Set (Space R)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ (n : ℕ) (x : Grid), Valid R n x ∧ ∃ F : Finset (Bits × Bits),
      ∀ (y : Grid) (h : Valid R n y), (∀ p ∈ F, y p = x p) → point n y h ∈ U := by
  classical
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hv, F, hF⟩ := cylinder (ho.mem_nhds hx)
  have chooseLevel : ∃ (n : ℕ) (z : Grid), Valid R n z ∧ (n : OnePoint ℕ) ∈ V ∧
      ∀ p ∈ F, z p = x.val.2 p := by
    cases e : x.val.1 with
    | coe n => exact ⟨n, x.val.2, x.property n e, e ▸ mem_of_mem_nhds hv, fun _ _ ↦ rfl⟩
    | infty =>
      rw [e] at hv
      obtain ⟨n, hm, ht⟩ := ((level_tendsto.eventually hv).and
        (R.eventual (F.finite_toSet.image Prod.snd))).exists
      exact ⟨n, _, valid_clip ht x.val.2, hm, fun p hp ↦ by
        simp [clip, mem_image_of_mem Prod.snd (show p ∈ (F : Set _) from hp)]⟩
  obtain ⟨n, z, hz, hm, he⟩ := chooseLevel
  exact ⟨n, z, hz, F, fun y hy h ↦ hF (point n y hy) hm fun p hp ↦
    (h p hp).trans (he p hp)⟩

private theorem extract_blocks (level : ℕ → ℕ) (x : ℕ → Grid)
    (hv : ∀ n b, (exceptions (level n) (x n) b).Finite) {C : Set Bits} (hc : C.Countable) :
    ∃ (φ : ℕ → ℕ) (z : Grid), StrictMono φ ∧
      ∀ p : Bits × Bits, p.1 ∈ C → ∀ᶠ k in atTop, x (φ k) p = z p := by
  classical
  let D := ⋃ n, ⋃ b ∈ C, {b} ×ˢ exceptions (level n) (x n) b
  have hd : D.Countable := countable_iUnion fun n ↦ hc.biUnion fun b _ ↦
    (countable_singleton b).prod (hv n b).countable
  have : Countable C := hc.to_subtype
  have : Countable D := hd.to_subtype
  let f (n : ℕ) : (C ⊕ D) → Bool := Sum.elim (fun b ↦ b.val (level n)) (fun p ↦ x n p.val)
  obtain ⟨g, φ, hφ, hg⟩ := SeqCompactSpace.tendsto_subseq f
  have ht (i) : ∀ᶠ k in atTop, f (φ k) i = g i :=
    (tendsto_pi_nhds.mp hg i).eventually ((isOpen_discrete _).mem_nhds (mem_singleton _))
  let z : Grid := fun p ↦ if h : p ∈ D then g (.inr ⟨p, h⟩)
    else if h : p.1 ∈ C then g (.inl ⟨p.1, h⟩) else false
  refine ⟨φ, z, hφ, fun p hp ↦ ?_⟩
  by_cases he : p ∈ D
  · simp only [z, dite_eq_left he]
    exact ht (.inr ⟨p, he⟩)
  simp only [z, dite_eq_right he, dite_eq_left hp]
  refine (ht (.inl ⟨p.1, hp⟩)).mono fun k hk ↦ Eq.trans ?_ hk
  exact by_contra fun h ↦ he (mem_iUnion.mpr
    ⟨φ k, mem_iUnion₂.mpr ⟨p.1, hp, rfl, h⟩⟩)

/-- Use the first array on the indicated blocks, and the second elsewhere. -/
@[expose] noncomputable def mix (C : Set Bits) (x y : Grid) : Grid :=
  open Classical in fun p ↦ if p.1 ∈ C then x p else y p

theorem valid_mix {n : ℕ} (C : Set Bits) {x y : Grid} (h : Valid R n x)
    (k : Valid R n y) : Valid R n (mix C x y) := by
  classical
  intro b
  by_cases hb : b ∈ C
  · simpa [exceptions, mix, hb] using h b
  simpa [exceptions, mix, hb] using k b

private theorem same_level {U : ℕ → Set (Space R)} {l φ : ℕ → ℕ} {x : ℕ → Grid}
    (hv : ∀ n, Valid R (l n) (x n)) {C : Set Bits}
    (hs : ∀ n y (h : Valid R (l n) y),
      (∀ p : Bits × Bits, p.1 ∈ C → y p = x n p) → point (l n) y h ∈ U n)
    {z : Grid} (he : ∀ p : Bits × Bits, p.1 ∈ C → ∀ᶠ k in atTop, x (φ k) p = z p)
    {m : ℕ} (hm : ∀ k, l (φ k) = m) :
    ∃ w : Space R, ∀ V ∈ 𝓝 w, ∀ᶠ k in atTop, (V ∩ U (φ k)).Nonempty := by
  classical
  let y (n : ℕ) := mix C (x n) (fun p ↦ p.1 (l n))
  have hy (n) : Valid R (l n) (y n) :=
    valid_mix C (hv n) (valid_default R _)
  let u (n : ℕ) := point (l n) (y n) (hy n)
  have hu (n) : u n ∈ U n := hs n _ _ fun p hp ↦ by simp [y, mix, hp]
  let w := mix C z (fun p ↦ p.1 m)
  have heq (p : Bits × Bits) : ∀ᶠ k in atTop, y (φ k) p = w p := by
    by_cases hp : p.1 ∈ C
    · simpa only [y, w, mix, ite_eq_left hp] using he p hp
    exact Eventually.of_forall fun k ↦ by simp [y, w, mix, hp, hm]
  have ht : Tendsto (fun k ↦ (u (φ k)).val) atTop (𝓝 (↑m, w)) := by
    refine Tendsto.prodMk_nhds ?_ (tendsto_pi_nhds.mpr fun p ↦
      tendsto_const_nhds.congr' ((heq p).mono fun _ h ↦ h.symm))
    exact tendsto_const_nhds.congr' (Eventually.of_forall fun k ↦ congrArg _ (hm k).symm)
  have hw := (isClosed_carrier R).mem_of_tendsto ht
    (Eventually.of_forall fun k ↦ (u (φ k)).property)
  have hl : Tendsto (u ∘ φ) atTop (𝓝 (⟨(↑m, w), hw⟩ : Space R)) :=
    tendsto_subtype_rng.mpr ht
  exact ⟨_, fun V hV ↦ (hl.eventually hV).mono fun k hk ↦ ⟨_, hk, hu _⟩⟩

private theorem escaping {U : ℕ → Set (Space R)} {l φ : ℕ → ℕ} {x : ℕ → Grid}
    (hv : ∀ n, Valid R (l n) (x n)) {C : Set Bits}
    (hs : ∀ n y (h : Valid R (l n) y),
      (∀ p : Bits × Bits, p.1 ∈ C → y p = x n p) → point (l n) y h ∈ U n)
    {z : Grid} (he : ∀ p : Bits × Bits, p.1 ∈ C → ∀ᶠ k in atTop, x (φ k) p = z p)
    (hl : Tendsto (l ∘ φ) atTop atTop) :
    ∃ w : Space R, ∀ V ∈ 𝓝 w, ∀ᶠ k in atTop, (V ∩ U (φ k)).Nonempty := by
  classical
  let w : Space R := ⟨(∞, z), fun n h ↦ (OnePoint.infty_ne_coe n h).elim⟩
  refine ⟨w, fun V hV ↦ ?_⟩
  obtain ⟨W, hw, F, hF⟩ := cylinder hV
  have hfix : ∀ᶠ k in atTop, ∀ p ∈ F, p.1 ∈ C → x (φ k) p = z p :=
    (eventually_all_finset F).mpr fun p _ ↦ by
      by_cases hp : p.1 ∈ C
      · exact (he p hp).mono fun _ h _ ↦ h
      exact Eventually.of_forall fun _ h ↦ (hp h).elim
  let T := Prod.snd '' (F : Set (Bits × Bits))
  have ht : T.Finite := F.finite_toSet.image _
  filter_upwards [(level_tendsto.comp hl).eventually hw, hl.eventually (R.eventual ht),
    hfix] with k hk hv' hf
  let y := mix C (x (φ k)) (clip (l (φ k)) z T)
  have hy : Valid R (l (φ k)) y := valid_mix C (hv _) (valid_clip hv' _)
  refine ⟨point _ _ hy, hF _ hk ?_, hs _ _ _ (fun p hp ↦ by simp [y, mix, hp])⟩
  intro p hp
  change y p = z p
  by_cases hb : p.1 ∈ C
  · exact (show y p = x (φ k) p by simp [y, mix, hb]).trans (hf p hp hb)
  have hp' : p.2 ∈ T := mem_image_of_mem _ hp
  simp [y, mix, hb, clip, hp']

/-- A countable set of blocks can be controlled even when the tested sets
are not open. Each test must admit a finite-level witness with finitely many
exceptions per block, and allow free choice on the other blocks. -/
theorem extract_supported {U : ℕ → Set (Space R)} {l : ℕ → ℕ} {x : ℕ → Grid}
    (hv : ∀ n, Valid R (l n) (x n))
    (hfin : ∀ n b, (exceptions (l n) (x n) b).Finite) {C : Set Bits} (hc : C.Countable)
    (hs : ∀ n y (h : Valid R (l n) y),
      (∀ p : Bits × Bits, p.1 ∈ C → y p = x n p) → point (l n) y h ∈ U n) :
    ∃ (w : Space R) (φ : ℕ → ℕ), StrictMono φ ∧
      ∀ V ∈ 𝓝 w, ∀ᶠ k in atTop, (V ∩ U (φ k)).Nonempty := by
  obtain ⟨φ, z, hφ, he⟩ := extract_blocks l x hfin hc
  by_cases hr : ∃ m, ∃ᶠ k in atTop, l (φ k) = m
  · obtain ⟨m, hm⟩ := hr
    obtain ⟨ψ, hψ, hp⟩ := extraction_of_frequently_atTop hm
    have hz (p : Bits × Bits) (h : p.1 ∈ C) : ∀ᶠ k in atTop, x ((φ ∘ ψ) k) p = z p :=
      hψ.tendsto_atTop.eventually (he p h)
    obtain ⟨w, hw⟩ := same_level hv hs hz hp
    exact ⟨w, φ ∘ ψ, hφ.comp hψ, hw⟩
  have hl : Tendsto (l ∘ φ) atTop atTop := by
    refine tendsto_atTop.mpr fun m ↦ ?_
    have hev : ∀ᶠ k in atTop, ∀ i ∈ Iio m, l (φ k) ≠ i :=
      (finite_Iio m).eventually_all.mpr fun i _ ↦ not_frequently.mp (fun h ↦ hr ⟨i, h⟩)
    exact hev.mono fun k hk ↦ le_of_not_gt fun h ↦ hk _ h rfl
  obtain ⟨w, hw⟩ := escaping hv hs he hl
  exact ⟨w, φ, hφ, hw⟩

/-- Every sequence of nonempty open sets has a subsequence converging to a point
in the sense of eventual intersections with every neighbourhood. -/
theorem sequentiallyPseudocompact (R : Rules) : SequentiallyPseudocompactSpace (Space R) := by
  intro U ho hn
  classical
  choose l w hw F hF using fun n ↦ finite_cylinder (ho n) (hn n)
  let T (n) := Prod.snd '' (F n : Set (Bits × Bits))
  let x (n) := clip (l n) (w n) (T n)
  have hv (n) : Valid R (l n) (x n) :=
    fun b ↦ R.mono (hw n b) ((clip_subset _ _ b).trans inter_subset_right)
  have hfin (n b) : (exceptions (l n) (x n) b).Finite :=
    ((F n).finite_toSet.image Prod.snd).subset ((clip_subset _ _ b).trans inter_subset_left)
  let C := ⋃ n, Prod.fst '' (F n : Set (Bits × Bits))
  have hc : C.Countable := countable_iUnion fun n ↦ (F n).countable_toSet.image _
  have hs (n) (y : Grid) (h : Valid R (l n) y)
      (he : ∀ p : Bits × Bits, p.1 ∈ C → y p = x n p) : point (l n) y h ∈ U n := by
    apply hF n y h
    intro p hp
    have ht : p.2 ∈ T n := mem_image_of_mem _ hp
    rw [he p (mem_iUnion.mpr ⟨n, mem_image_of_mem _ hp⟩)]
    simp [x, clip, ht]
  exact extract_supported hv hfin hc hs

end TopologyByExample.ArrayCube
