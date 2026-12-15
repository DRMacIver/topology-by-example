/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.BranchCubeSize

/-!
# Density of the cube of labelled branches

Every finite set of branches separates at a proper level, so the proper
levels already meet every nonempty open cylinder. Conversely, a dense set
must hit every label, and each point has finite support in the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.Cardinals.BranchCube

variable {K I : Type} [LinearOrder I]

private theorem exists_injOn_proj [NoMaxOrder I] [Nonempty I] (F : Finset (Branch K I)) :
    ∃ i : I, InjOn (proj (K := K) (i : WithTop I)) F := by
  classical
  have sep (x y : Branch K I) :
      ∃ i : I, proj (i : WithTop I) x = proj (i : WithTop I) y → x = y := by
    by_contra! h
    obtain ⟨i⟩ := ‹Nonempty I›
    have hfst := congrArg Prod.fst (h i).1
    refine (h i).2 (Prod.ext hfst (funext fun j ↦ ?_))
    obtain ⟨k, hj⟩ := exists_gt j
    exact congrFun (congrArg Prod.snd (h k).1) ⟨j, WithTop.coe_lt_coe.mpr hj⟩
  choose f hf using fun p : F × F ↦ sep p.1 p.2
  obtain ⟨i, hi⟩ := (finite_range f).bddAbove
  refine ⟨i, fun x hx y hy h ↦ ?_⟩
  let p : F × F := (⟨x, hx⟩, ⟨y, hy⟩)
  exact hf p (proj_eq_of_le (WithTop.coe_le_coe.mpr (hi (mem_range_self p))) h)

/-- Every finite pattern in the full cube is realized at some proper level. -/
theorem dense_proper_levels (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I] :
    Dense (⋃ i : I, level K (i : WithTop I)) := by
  classical
  rw [dense_iff_inter_open]
  intro U hU ⟨x, hx⟩
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp hU x hx
  obtain ⟨i, hi⟩ := exists_injOn_proj F
  let p := proj (K := K) (i : WithTop I)
  let s := {y ∈ (F : Set (Branch K I)) | x y = true}
  let g := fun z ↦ decide (z ∈ p '' s)
  have hfin : s.Finite := F.finite_toSet.subset fun _ h ↦ h.1
  have hg : g ∈ finSupp (Node K (i : WithTop I)) := by
    simpa only [finSupp, g, mem_ofPred_eq, decide_eq_true_eq, ofPred_mem_eq] using hfin.image p
  refine ⟨g ∘ p, hsub fun y hy ↦ ?_, mem_iUnion.mpr ⟨i, g, hg, rfl⟩⟩
  have he : g (p y) = x y := by
    rw [Bool.eq_iff_iff, show g (p y) = decide (p y ∈ p '' s) from rfl, decide_eq_true_eq]
    refine ⟨?_, fun h ↦ ⟨y, ⟨hy, h⟩, rfl⟩⟩
    rintro ⟨z, ⟨hz, hzx⟩, heq⟩
    exact hi hz hy heq ▸ hzx
  rw [Function.comp_apply, he]
  exact (hV y hy).2

/-- The cardinality of the label set bounds the density from below. -/
theorem mk_le_density (K I : Type) [LinearOrder I] : #K ≤ density (carrier K I) := by
  classical
  obtain ⟨D, hd, hD⟩ := exists_dense_mk_le_density (carrier K I)
  let b : K → Branch K I := fun k ↦ (k, fun _ ↦ false)
  let labels : D → Set K := fun d ↦ {k | d.val.val (b k) = true}
  have hfin (d : D) : (labels d).Finite := by
    rcases d with ⟨⟨f, hf⟩, hd⟩
    obtain ⟨a, ha⟩ := mem_iUnion.mp hf
    obtain ⟨g, hg, rfl⟩ := ha
    have hinj : Function.Injective (proj a ∘ b) := fun _ _ h ↦ congrArg Prod.fst h
    exact (show {y | g y = true}.Finite from hg).preimage hinj.injOn
  have hcov : ⋃ d : D, labels d = univ := by
    refine iUnion_eq_univ_iff.mpr fun k ↦ ?_
    let U : Set (carrier K I) := {f | f.val (b k) = true}
    have hc : Continuous (fun f : carrier K I ↦ f.val (b k)) :=
      (continuous_apply (b k)).comp continuous_subtypeVal
    have ho : IsOpen U := (isOpen_discrete ({true} : Set Bool)).preimage hc
    let z : Branch K I → Bool := fun y ↦ decide (y = b k)
    have hz : z ∈ finSupp (Branch K I) := by
      simpa only [finSupp, z, mem_ofPred_eq, decide_eq_true_eq, ofPred_eq_eq_singleton]
        using finite_singleton (b k)
    have hn : U.Nonempty := ⟨⟨z, finSupp_subset hz⟩, by simp [U, z]⟩
    obtain ⟨y, hy, hyD⟩ := hd.inter_open_nonempty U ho hn
    exact ⟨⟨y, hyD⟩, hy⟩
  have hle (d : D) : #(labels d) ≤ density (carrier K I) :=
    (le_aleph0_iff_set_countable.mpr (hfin d).countable).trans (aleph0_le_density _)
  calc
    #K = #(⋃ d : D, labels d) := by rw [hcov, mk_univ]
    _ ≤ #D * ⨆ d, #(labels d) := mk_iUnion_le _
    _ ≤ density (carrier K I) * density (carrier K I) := mul_le_mul' hD (ciSup_le' hle)
    _ = _ := Cardinal.mul_eq_self (aleph0_le_density _)

/-- A uniform bound on the sizes of the proper levels gives a density bound. -/
private theorem density_le_of_levels (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K)
    (hs : ∀ i : I, #(level K (i : WithTop I)) ≤ #K) :
    density (carrier K I) ≤ #K := by
  let T := ⋃ i : I, level K (i : WithTop I)
  have hT : T ⊆ carrier K I := iUnion_subset fun i ↦ subset_iUnion (level K) (i : WithTop I)
  rw [density_le_iff hk]
  refine ⟨Subtype.val ⁻¹' T, ?_, (mk_preimage_of_injective _ _ Subtype.val_injective).trans ?_⟩
  · rw [Subtype.dense_iff, image_preimage_eq_of_subset, (dense_proper_levels K I).closure_eq]
    · exact subset_univ _
    · rwa [Subtype.range_coe]
  · calc
      #T ≤ #I * ⨆ i : I, #(level K (i : WithTop I)) := mk_iUnion_le _
      _ ≤ #K * #K := mul_le_mul' hi (ciSup_le' hs)
      _ = #K := Cardinal.mul_eq_self hk

/-- With at most as many proper levels and nodes per proper level as labels,
the density equals the cardinality of the infinite label set. -/
theorem density_eq (K I : Type) [LinearOrder I] [NoMaxOrder I] [Nonempty I]
    (hk : ℵ₀ ≤ #K) (hi : #I ≤ #K)
    (hs : ∀ i : I, #(Node K (i : WithTop I)) ≤ #K) :
    density (carrier K I) = #K :=
  le_antisymm (density_le_of_levels K I hk hi fun i ↦
    (mk_level_le K (i : WithTop I) hk).trans (hs i)) (mk_le_density K I)

end TopologyByExample.Cardinals.BranchCube
