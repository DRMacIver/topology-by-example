/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.RingTheory.Finiteness.Finsupp
import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle04
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CWComplexes.Bundle02
public import TopologyByExample.Theorems.CWComplexes.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle12
public import TopologyByExample.Theorems.Connectedness.Bundle13
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle18
import all TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Separation.Bundle05
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# `TopologyByExample.Theorems.General.Bundle27`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AlphaPairs
section _Consolidated_001

/-!
# Sequence selection on ordered spaces and extensions

Traces of convex neighbourhoods on a countable subset have countable bases.
A P-space has a least neighbourhood on each such trace. Both conditions
suffice for the strongest diagonal selection property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem small_go [h : GeneralizedOrderedSpace X] (x : X)
    (s : Set X) (hs : s.Countable) : (𝓝[s] x).IsCountablyGenerated := by
  classical
  obtain ⟨o, ho⟩ := h.out
  let S := insert x s
  have : Countable S := hs.insert x
  let interval := fun a : S × S ↦ Icc a.1.val a.2.val ∩ s
  have hb : (𝓝[s] x).HasBasis (fun a ↦ interval a ∈ 𝓝[s] x) interval := by
    apply hasBasis_iff.mpr
    intro V
    refine ⟨?_, fun ⟨a, ha, h⟩ ↦ mem_of_superset ha h⟩
    intro hV
    obtain ⟨W, hw, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hV
    obtain ⟨U, hu, hc, hwu⟩ := ho x W hw
    have lower : ∃ a : S, a.val ∈ U ∧ Ici a.val ∈ 𝓝[s] x := by
      by_cases hy : ∃ y ∈ s, y ∈ U ∧ y < x
      · obtain ⟨y, hys, hyu, hyx⟩ := hy
        obtain ⟨A, ha, hca, hya⟩ := ho x {y}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hyx.ne')
        refine ⟨⟨y, mem_insert_of_mem _ hys⟩, hyu, mem_nhdsWithin_of_mem_nhds ?_⟩
        exact mem_of_superset ha fun z hz ↦ le_of_not_gt fun hzy ↦
          hya (hca.out hz (mem_of_mem_nhds ha) ⟨hzy.le, hyx.le⟩) rfl
      · exact ⟨⟨x, mem_insert _ _⟩, mem_of_mem_nhds hu,
          mem_of_superset (inter_mem_nhdsWithin s hu) fun z hz ↦
            le_of_not_gt fun hzx ↦ hy ⟨z, hz.1, hz.2, hzx⟩⟩
    have upper : ∃ b : S, b.val ∈ U ∧ Iic b.val ∈ 𝓝[s] x := by
      by_cases hy : ∃ y ∈ s, y ∈ U ∧ x < y
      · obtain ⟨y, hys, hyu, hxy⟩ := hy
        obtain ⟨A, ha, hca, hya⟩ := ho x {y}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds hxy.ne)
        refine ⟨⟨y, mem_insert_of_mem _ hys⟩, hyu, mem_nhdsWithin_of_mem_nhds ?_⟩
        exact mem_of_superset ha fun z hz ↦ le_of_not_gt fun hyz ↦
          hya (hca.out (mem_of_mem_nhds ha) hz ⟨hxy.le, hyz.le⟩) rfl
      · exact ⟨⟨x, mem_insert _ _⟩, mem_of_mem_nhds hu,
          mem_of_superset (inter_mem_nhdsWithin s hu) fun z hz ↦
            le_of_not_gt fun hxz ↦ hy ⟨z, hz.1, hz.2, hxz⟩⟩
    obtain ⟨a, ha, hl⟩ := lower
    obtain ⟨b, hb, hr⟩ := upper
    exact ⟨(a, b), inter_mem (inter_mem hl hr) self_mem_nhdsWithin,
      fun _ hz ↦ hsub ⟨hwu (hc.out ha hb hz.1), hz.2⟩⟩
  exact hb.isCountablyGenerated

/-- Generalized ordered spaces have the strongest diagonal selection property. -/
theorem of_go [GeneralizedOrderedSpace X] : Space .one X :=
  of_countably_generated small_go

/-- On an orderable neighbourhood, take a countable basis on the trace. -/
theorem of_local_order [h : LocallyOrderableSpace X] : Space .one X := by
  apply of_countably_generated
  intro x s hs
  obtain ⟨U, hu, o, ho⟩ := h.out x
  have := generalizedOrdered_of_orderable (X := U) ⟨o, ho⟩
  let a : U := ⟨x, mem_of_mem_nhds hu⟩
  let t : Set U := Subtype.val ⁻¹' s
  have ht : t.Countable := hs.preimage Subtype.val_injective
  have : (𝓝[t] a).IsCountablyGenerated := small_go a t ht
  have he : map Subtype.val (𝓝[t] a) = 𝓝[s] x := by
    rw [nhdsWithin_subtype, map_comap_of_mem]
    · rw [image_preimage_eq_inter_range, Subtype.range_val]
      exact nhdsWithin_inter_of_mem' (mem_nhdsWithin_of_mem_nhds hu)
    · exact mem_of_superset self_mem_nhdsWithin (image_subset_range _ _)
  rw [← he]
  infer_instance

/-- Countable intersections give a least neighbourhood on a countable trace. -/
theorem of_p_space [PSpace X] : Space .one X := by
  classical
  apply of_countably_generated
  intro x s hs
  have chooseU (y : s) : ∃ U, IsOpen U ∧ x ∈ U ∧ ∀ V ∈ 𝓝 x, y.val ∈ U → y.val ∈ V := by
    by_cases hy : ∀ V ∈ 𝓝 x, y.val ∈ V
    · exact ⟨univ, isOpen_univ, trivial, fun V hv _ ↦ hy V hv⟩
    push Not at hy
    obtain ⟨V, hv, hy⟩ := hy
    obtain ⟨W, hwv, hw, hx⟩ := mem_nhds_iff.mp hv
    exact ⟨W, hw, hx, fun _ _ h ↦ (hy (hwv h)).elim⟩
  choose U ho hx hu using chooseU
  have : Countable s := hs
  have hi := (PSpace.isOpen_iInter U ho).mem_nhds (mem_iInter.mpr hx)
  have hb : (𝓝[s] x).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ s ∩ ⋂ y, U y) := by
    apply hasBasis_iff.mpr
    intro V
    refine ⟨?_, fun ⟨_, _, h⟩ ↦ mem_of_superset (inter_mem_nhdsWithin s hi) h⟩
    intro hv
    obtain ⟨W, hw, h⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hv
    exact ⟨(), trivial, fun y hy ↦ h ⟨hu ⟨y, hy.1⟩ W hw (mem_iInter.mp hy.2 _), hy.1⟩⟩
  exact hb.isCountablyGenerated

/-- The original space embeds in its closed extension. -/
theorem closed_ext [Space .four (ClosedExtension X)] : Space .four X :=
  of_embedding ClosedExtension.isEmbedding_some

/-- The original space embeds in its open extension. -/
theorem open_ext [Space .four (OpenExtension X)] : Space .four X :=
  of_embedding OpenExtension.isEmbedding_some

/-- Both summands inherit the selection property. -/
theorem summands [Space .four (X ⊕ Y)] : Space .four X ∧ Space .four Y :=
  ⟨of_embedding (Y := X ⊕ Y) IsEmbedding.inl, of_embedding (Y := X ⊕ Y) IsEmbedding.inr⟩

/-- The zero section embeds in the space with attached lines. -/
theorem lines [Space .four (AttachedLines X)] : Space .four X :=
  of_embedding AttachedLines.closedEmbedding.isEmbedding

end TopologyByExample.Alpha

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The image of a cozero set in the real line is compact and omits zero. -/
theorem basicallyDisconnected_noetherian [NoetherianSpace X] : BasicallyDisconnectedSpace X := by
  constructor
  intro U hu
  have hop := hu.isOpen
  obtain ⟨f, hf, he⟩ := hu
  have hh (x : X) : f x = 0 ↔ x ∉ U := Set.ext_iff.mp he x
  have hu' : IsClosed U := by
    have h : U = f ⁻¹' (f '' U) := by
      refine Subset.antisymm (subset_preimage_image _ _) ?_
      rintro x ⟨y, hy, hyx⟩
      by_contra hx
      exact (hh y).mp (hyx.trans ((hh x).mpr hx)) hy
    rw [h]
    exact ((NoetherianSpace.isCompact U).image hf).isClosed.preimage hf
  rwa [hu'.closure_eq]

/-- The closure of the region where the first function is smaller separates the zero sets. -/
theorem stronglyZeroDimensional_of_basicallyDisconnected [BasicallyDisconnectedSpace X] :
    StronglyZeroDimensionalSpace X := by
  constructor
  rintro A B ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  let U := {x | |f x| < |g x|}
  have hu : IsCozero U := by
    refine ⟨fun x ↦ max (|g x| - |f x|) 0, (hg.abs.sub hf.abs).max continuous_const, ?_⟩
    ext x
    change max (|g x| - |f x|) 0 = 0 ↔ ¬ |f x| < |g x|
    rw [not_lt, ← sub_nonpos]
    exact ⟨fun h ↦ (le_max_left _ _).trans h.le, max_eq_right⟩
  refine ⟨closure U, hu.isClopen_closure, ?_, ?_⟩
  · intro x hx
    apply subset_closure
    change f x = 0 at hx
    change |f x| < |g x|
    rw [hx, abs_zero]
    exact abs_pos.mpr (fun h ↦ disjoint_left.mp hd hx h)
  · intro x hx h
    have hm : |f x| ≤ |g x| := closure_minimal
      (show U ⊆ {y | |f y| ≤ |g y|} from
        fun y hy ↦ (show |f y| < |g y| from hy).le)
      (isClosed_le hf.abs hg.abs) h
    change g x = 0 at hx
    rw [hx, abs_zero] at hm
    exact disjoint_left.mp hd (abs_nonpos_iff.mp hm) hx

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.FiniteCovers
section _Consolidated_002

/-!
# Homology and fundamental groups of finite topologies

Mayer–Vietoris and induction on the open sets give bounded finitely generated
homology. A generating set for the fundamental group comes from the
specialization relation. We compute the first homology and fundamental
group of the pseudocircle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample
namespace FiniteOpens

variable {X : Type*} [TopologicalSpace X]

section MayerVietoris

attribute [-instance] AddCommGroup.toIntModule

private theorem fg_exact {M N P : Type*} [AddCommGroup M] [AddCommGroup N] [AddCommGroup P]
    [Module ℤ M] [Module ℤ N] [Module ℤ P] [Module.Finite ℤ M] [Module.Finite ℤ P]
    {f : M →ₗ[ℤ] N} {g : N →ₗ[ℤ] P} (he : Exact f g) : Module.Finite ℤ N := by
  have hx : Exact f g.rangeRestrict := by
    intro x
    rw [← he x]
    exact ⟨fun h ↦ congrArg Subtype.val h, fun h ↦ Subtype.ext h⟩
  exact Module.Finite.of_exact hx g.surjective_rangeRestrict

/-- Finite generation and eventual vanishing pass through a two-set open cover
with the same properties on both members and the intersection. -/
theorem fgHomology_union {U V : Set X} (hu : IsOpen U) (hv : IsOpen V) (he : U ∪ V = univ)
    (h₁ : FinitelyGeneratedHomologySpace U) (h₂ : FinitelyGeneratedHomologySpace V)
    (h₃ : FinitelyGeneratedHomologySpace (U ∩ V : Set X)) : FinitelyGeneratedHomologySpace X := by
  constructor
  · obtain ⟨i, hi⟩ := h₁.bounded
    obtain ⟨j, hj⟩ := h₂.bounded
    obtain ⟨k, hk⟩ := h₃.bounded
    refine ⟨i + j + k + 1, ?_⟩
    rintro (_ | n) hn
    · omega
    have := hi (n + 1) (by omega)
    have := hj (n + 1) (by omega)
    have := hk n (by omega)
    refine ⟨fun x y ↦ sub_eq_zero.mp ?_⟩
    obtain ⟨z, hz⟩ := (mayerVietoris_exact_right ℤ hu hv he n (x - y)).mp
      (Subsingleton.elim _ _)
    rw [← hz, Subsingleton.elim z 0, map_zero]
  intro n
  have := h₁.fg n
  have := h₂.fg n
  cases n with
  | zero => exact Module.Finite.of_surjective _ (mayerVietoris_surjective_zero ℤ hu hv he)
  | succ n =>
    have := h₃.fg n
    exact fg_exact (mayerVietoris_exact_right ℤ hu hv he n)

end MayerVietoris

private theorem fewer [Finite (Opens X)] {U : Set X} (hu : IsOpen U) (hne : U ≠ univ) :
    Finite (Opens U) ∧ Nat.card (Opens U) < Nat.card (Opens X) := by
  let f : Opens U → Opens X := fun V ↦
    ⟨Subtype.val '' (V : Set U), hu.isOpenMap_subtypeVal _ V.isOpen⟩
  have hi : Injective f := fun _ _ h ↦ SetLike.ext'
    (image_injective.mpr Subtype.val_injective (congrArg (fun W : Opens X ↦ (W : Set X)) h))
  have hf := Finite.of_injective _ hi
  let := Fintype.ofFinite (Opens U)
  let := Fintype.ofFinite (Opens X)
  refine ⟨hf, ?_⟩
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  apply Fintype.card_lt_of_injective_of_notMem f hi (b := ⊤)
  rintro ⟨V, he⟩
  apply hne
  have hs : (f V : Set X) ⊆ U := by rintro x ⟨y, _, rfl⟩; exact y.property
  rw [he] at hs
  exact eq_univ_of_univ_subset hs

private theorem fg_aux (n : ℕ) [Finite (Opens X)] (hn : Nat.card (Opens X) = n) :
    FinitelyGeneratedHomologySpace X := by
  induction n using Nat.strong_induction_on generalizing X with
  | ind n ih =>
    cases isEmpty_or_nonempty X with
    | inl he => exact TotallyPathDisconnectedSpace.finitelyGeneratedHomologySpace
    | inr hne =>
      obtain ⟨U, hu, hm⟩ := (Set.toFinite {U : Opens X | (U : Set X) ≠ univ}).exists_maximal
        ⟨⊥, by simp⟩
      obtain ⟨p, hp⟩ := (ne_univ_iff_exists_notMem (U : Set X)).mp hu
      by_cases h : ∀ y : X, y ⤳ p
      · have : HasFocalPoint X := ⟨p, h⟩
        have : ContractibleSpace X := HasFocalPoint.contractible
        have : AcyclicSpace X := CWComplexes.contractible_acyclic
        exact CWComplexes.acyclic_finitelyGeneratedHomology
      push Not at h
      obtain ⟨y, hy⟩ := h
      rw [specializes_iff_forall_open] at hy
      push Not at hy
      obtain ⟨V, hv, hvp, hyv⟩ := hy
      have he : (U : Set X) ∪ V = univ := by
        by_contra h
        have hs := hm (y := ⟨_, U.isOpen.union hv⟩) h (show (U : Set X) ⊆ _ from subset_union_left)
        exact hp (hs (Or.inr hvp))
      have aux (S : Set X) (hs : IsOpen S) (hS : S ≠ univ) :
          FinitelyGeneratedHomologySpace S := by
        obtain ⟨hf, hlt⟩ := fewer hs hS
        exact ih _ (hlt.trans_eq hn) rfl
      exact fgHomology_union U.isOpen hv he (aux _ U.isOpen hu)
        (aux _ hv (fun h ↦ hyv (h.symm ▸ mem_univ y)))
        (aux _ (U.isOpen.inter hv) (fun h ↦ hp ((h.symm ▸ mem_univ p : p ∈ (U : Set X) ∩ V).1)))

/-- Finitely many opens imply bounded, finitely generated integral homology. -/
theorem fgHomology (h : Finite (Opens X)) : FinitelyGeneratedHomologySpace X :=
  fg_aux _ rfl

end FiniteOpens

namespace AlexandrovLoops

open Path.Homotopic.Quotient CWComplexes
variable {X : Type*} [TopologicalSpace X] {x y z : X}

/-- The upward step from y to z when z specializes to y. -/
def step (h : z ⤳ y) : Path.Homotopic.Quotient y z :=
  .mk ((h.joinedIn (F := {v | v ⤳ y}) h specializes_rfl).symm.somePath)

private theorem unique (h : z ⤳ y) (p : Path y z) (hp : ∀ t, p t ⤳ y) :
    Path.Homotopic.Quotient.mk p = step h := by
  let U := {v | v ⤳ y}
  let u : U := ⟨y, specializes_rfl⟩
  let v : U := ⟨z, h⟩
  have : HasFocalPoint U := by
    refine ⟨u, fun w ↦ specializes_iff_forall_open.mpr ?_⟩
    intro W hw hu
    obtain ⟨T, ht, rfl⟩ := isOpen_induced_iff.mp hw
    exact w.property.mem_open ht hu
  have : ContractibleSpace U := HasFocalPoint.contractible
  have : SimplyConnectedSpace U := CWComplexes.contractible_simplyConnected
  let lift (q : Path y z) (hq : ∀ t, q t ⤳ y) : Path u v :=
    ⟨⟨fun t ↦ ⟨q t, hq t⟩, q.continuous.subtype_mk _⟩,
      Subtype.ext q.source, Subtype.ext q.target⟩
  have hj := (h.joinedIn (F := U) h specializes_rfl).symm
  apply Path.Homotopic.Quotient.eq.mpr
  exact (SimplyConnectedSpace.paths_homotopic (lift p hp)
    (lift hj.somePath hj.somePath_mem)).map ⟨Subtype.val, continuous_subtypeVal⟩

private theorem step_self (y : X) :
    step (show y ⤳ y from specializes_rfl) = Path.Homotopic.Quotient.refl y :=
  (unique specializes_rfl (Path.refl y) (fun _ ↦ specializes_rfl)).symm

/-- The based loop contributed by an upward step after choosing a path from the
basepoint to every accessible point. -/
def edge (s : ∀ y : X, Nonempty (Path.Homotopic.Quotient x y) → Path.Homotopic.Quotient x y)
    (hy : Nonempty (Path.Homotopic.Quotient x y)) (h : z ⤳ y) : FundamentalGroup X x :=
  FundamentalGroup.fromPath (((s y hy).trans (step h)).trans
    (s z ⟨(s y hy).trans (step h)⟩).symm)

/-- For any choice of access paths the upward steps generate the fundamental group. -/
theorem generate [AlexandrovDiscrete X]
    (s : ∀ y : X, Nonempty (Path.Homotopic.Quotient x y) → Path.Homotopic.Quotient x y)
    (K : Subgroup (FundamentalGroup X x))
    (he : ∀ y z (hy : Nonempty (Path.Homotopic.Quotient x y)) (h : z ⤳ y), edge s hy h ∈ K) :
    K = ⊤ := by
  let close (e : PathCover x) : FundamentalGroup X x :=
    FundamentalGroup.fromPath (e.path.trans (s e.proj ⟨e.path⟩).symm)
  let S := {e : PathCover x | close e ∈ K}
  have test (e : PathCover x) {z : X} (p : Path e.proj z) (hp : ∀ t, p t ⤳ e.proj) :
      e.append p ∈ S ↔ e ∈ S := by
    have hz : z ⤳ e.proj := p.target ▸ hp 1
    have hh := he e.proj z ⟨e.path⟩ hz
    have eq : close (e.append p) = edge s ⟨e.path⟩ hz * close e := by
      change FundamentalGroup.fromPath ((e.path.trans (.mk p)).trans (s z _).symm) =
        FundamentalGroup.fromPath ((e.path.trans (s e.proj _).symm).trans
          (((s e.proj _).trans (step hz)).trans (s z _).symm))
      rw [unique hz p hp]
      simp only [trans_assoc]
      rw [← trans_assoc (s e.proj ⟨e.path⟩).symm, symm_trans, refl_trans]
    exact show close (e.append p) ∈ K ↔ close e ∈ K by rw [eq, K.mul_mem_cancel_left hh]
  have hop (e : PathCover x) : IsOpen {z | z ⤳ e.proj} :=
    isOpen_iff_forall_specializes.mpr fun _ _ h h' ↦ h.trans h'
  have hc : IsClopen S :=
    ⟨isOpen_compl_iff.mp (fun e h ↦ ⟨_, hop e, specializes_rfl,
      fun p hp hm ↦ h ((test e p hp).mp hm)⟩),
      fun e h ↦ ⟨_, hop e, specializes_rfl, fun p hp ↦ (test e p hp).mpr h⟩⟩
  let q := s x ⟨.refl x⟩
  have hn : (⟨x, q⟩ : PathCover x) ∈ S := by
    change FundamentalGroup.fromPath (q.trans q.symm) ∈ K
    rw [trans_symm]
    exact K.one_mem
  have hall : S = univ := (isClopen_iff.mp hc).resolve_left fun h ↦ (h ▸ hn : _ ∈ (∅ : Set _))
  apply top_unique
  intro g _
  have hm : (⟨x, g.toPath.trans q⟩ : PathCover x) ∈ S := hall.symm ▸ mem_univ _
  change FundamentalGroup.fromPath ((g.toPath.trans q).trans q.symm) ∈ K at hm
  rw [trans_assoc, trans_symm, trans_refl] at hm
  exact hm

/-- For a finite space there are only finitely many upward steps. -/
theorem finiteFG [Finite X] : FinitelyGeneratedFundamentalGroupSpace X := by
  constructor
  intro x
  let s (y : X) (h : Nonempty (Path.Homotopic.Quotient x y)) := Classical.choice h
  let D := {p : X × X // Nonempty (Path.Homotopic.Quotient x p.1) ∧ p.2 ⤳ p.1}
  let f (p : D) := edge s p.property.1 p.property.2
  exact Group.fg_iff.mpr ⟨range f, generate s _ (fun y z hy h ↦
    Subgroup.subset_closure ⟨⟨(y, z), hy, h⟩, rfl⟩), finite_range f⟩

end AlexandrovLoops

namespace FiniteOpens

variable {X : Type*} [TopologicalSpace X]

/-- With finitely many opens the Kolmogorov quotient is finite. -/
theorem finite_separation (h : Finite (Opens X)) : Finite (SeparationQuotient X) := by
  let g := surjInv (SeparationQuotient.surjective_mk (X := X))
  let f (x : SeparationQuotient X) := {U : Opens X | g x ∈ U}
  apply Finite.of_injective f
  intro x y he
  have hi : Inseparable (g x) (g y) := inseparable_iff_forall_isOpen.mpr fun U hu ↦
    show (⟨U, hu⟩ : Opens X) ∈ f x ↔ ⟨U, hu⟩ ∈ f y by rw [he]
  have hh := SeparationQuotient.mk_eq_mk.mpr hi
  simpa [g, surjInv_eq] using hh

/-- The fundamental groups of a space with finitely many opens are finitely generated. -/
theorem fgFundamentalGroup (h : Finite (Opens X)) : FinitelyGeneratedFundamentalGroupSpace X := by
  have := finite_separation h
  obtain ⟨e⟩ := LocalHomotopy.separationEquiv X
  constructor
  intro x
  have := AlexandrovLoops.finiteFG.out (e x)
  let f := CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x
  exact Group.fg_of_surjective (f := f.symm.toMonoidHom) f.symm.surjective

end FiniteOpens

namespace Pseudocircle

private def U : Set Pseudocircle := Ici a₀
private def V : Set Pseudocircle := Ici a₁

private theorem hu : IsOpen U := isOpen_iff.mpr (IsUpperSet.Ici _)
private theorem hv : IsOpen V := isOpen_iff.mpr (IsUpperSet.Ici _)
private theorem he : U ∪ V = univ := by
  apply eq_univ_of_forall
  rintro (_ | _ | _ | _) <;> simp [U, V, le_def, IsLow]

private theorem cone (x : Pseudocircle) : ContractibleSpace (Ici x) := by
  have : HasFocalPoint (Ici x) := by
    refine ⟨⟨x, self_mem_Ici⟩, fun y ↦ specializes_iff_forall_open.mpr ?_⟩
    intro W hw hx
    obtain ⟨S, hs, rfl⟩ := isOpen_induced_iff.mp hw
    exact isOpen_iff.mp hs y.property hx
  exact HasFocalPoint.contractible

private instance : ContractibleSpace U := cone _
private instance : ContractibleSpace V := cone _

private theorem pair : Nonempty ((U ∩ V : Set Pseudocircle) ≃ₜ Bool) := by
  let f : Bool → (U ∩ V : Set Pseudocircle)
    | false => ⟨b₀, by simp [U, V, le_def, IsLow]⟩
    | true => ⟨b₁, by simp [U, V, le_def, IsLow]⟩
  have hf : Bijective f := by
    constructor
    · rintro (_ | _) (_ | _) h <;> simp_all [f, Subtype.ext_iff]
    · rintro ⟨(_ | _ | _ | _), h⟩ <;> simp [U, V, le_def, IsLow] at h
      · exact ⟨false, rfl⟩
      · exact ⟨true, rfl⟩
  have ho : IsOpenMap f := by
    intro W _
    have (x : Bool) : IsOpen {f x} := by
      have hs : IsOpen ({(f x).val} : Set Pseudocircle) := by
        apply isOpen_iff.mpr
        rintro y z h rfl
        cases x <;> simp [f, le_def, IsLow] at h <;> exact h.symm
      exact (show {f x} = Subtype.val ⁻¹' ({(f x).val} : Set Pseudocircle) by
        ext; simp [Subtype.ext_iff]) ▸ hs.preimage continuous_subtypeVal
    rw [← biUnion_of_singleton W, image_iUnion₂]
    simpa using isOpen_biUnion fun x (_ : x ∈ W) ↦ this x
  exact ⟨((Equiv.ofBijective f hf).toHomeomorphOfContinuousOpen
    continuous_of_discreteTopology ho).symm⟩

/-- In degree one the pseudocircle has homology free of rank one. -/
theorem h1 (R : Type) [CommRing R] : Nonempty (SingularHomology R Pseudocircle 1 ≃ₗ[R] R) :=
  ⟨mayerVietorisH1OfBoolInter R hu hv he pair.some.toHomotopyEquiv⟩

/-- All higher homology groups of the pseudocircle vanish. -/
theorem higher (R : Type) [CommRing R] (n : ℕ) (hn : 2 ≤ n) :
    Subsingleton (SingularHomology R Pseudocircle n) := by
  cases n with
  | zero => omega
  | succ n =>
    have : DiscreteTopology (U ∩ V : Set Pseudocircle) := pair.some.symm.discreteTopology
    have : Subsingleton (SingularHomology R (U ∩ V : Set Pseudocircle) n) :=
      TotallyPathDisconnectedSpace.singularHomology_subsingleton R (by omega)
    exact (mayerVietorisIsoOfContractibleCover R hu hv he
      (show 1 ≤ n by omega)).injective.subsingleton

open AlexandrovLoops Path.Homotopic.Quotient

private theorem spec {x y : Pseudocircle} (h : x ≤ y) : y ⤳ x :=
  specializes_iff_forall_open.mpr fun _ ho hx ↦ isOpen_iff.mp ho h hx

private noncomputable def tree (x : Pseudocircle) : Path.Homotopic.Quotient a₀ x :=
  match x with
  | a₀ => .refl _
  | b₀ => step (spec (by decide))
  | b₁ => step (spec (by decide))
  | a₁ => (step (spec (show a₀ ≤ b₀ by decide))).trans (step (spec (by decide))).symm

private theorem pathConnected : PathConnectedSpace Pseudocircle := by
  have hj (x : Pseudocircle) : Joined a₀ x := by
    obtain ⟨p, _⟩ := Path.Homotopic.Quotient.mk_surjective (tree x)
    exact ⟨p⟩
  exact ⟨inferInstance, fun x y ↦ (hj x).symm.trans (hj y)⟩

private theorem cyclic : ∃ g : FundamentalGroup Pseudocircle a₀, Subgroup.zpowers g = ⊤ := by
  let s (y : Pseudocircle) (_ : Nonempty (Path.Homotopic.Quotient a₀ y)) := tree y
  let g := edge s ⟨tree a₁⟩ (spec (show a₁ ≤ b₁ by decide))
  refine ⟨g, generate s _ ?_⟩
  intro y z hy h
  have hz : y ≤ z := h.mem_open (isOpen_iff.mpr (IsUpperSet.Ici y)) self_mem_Ici
  rcases le_def.mp hz with rfl | hlow
  · unfold edge
    rw [AlexandrovLoops.step_self, trans_refl, trans_symm]
    exact (Subgroup.zpowers g).one_mem
  cases y <;> cases z <;> simp [IsLow] at hlow
  · change FundamentalGroup.fromPath
      (((Path.Homotopic.Quotient.refl a₀).trans (step h)).trans (step h).symm) ∈ _
    rw [refl_trans, trans_symm]
    exact (Subgroup.zpowers g).one_mem
  · change FundamentalGroup.fromPath
      (((Path.Homotopic.Quotient.refl a₀).trans (step h)).trans (step h).symm) ∈ _
    rw [refl_trans, trans_symm]
    exact (Subgroup.zpowers g).one_mem
  · let q := step (spec (show a₀ ≤ b₀ by decide))
    change FundamentalGroup.fromPath (((q.trans (step h).symm).trans (step h)).trans q.symm) ∈ _
    rw [trans_assoc q, symm_trans, trans_refl, trans_symm]
    exact (Subgroup.zpowers g).one_mem
  exact Subgroup.mem_zpowers g

private theorem infinite : Infinite (FundamentalGroup Pseudocircle a₀) := by
  have := pathConnected
  apply not_finite_iff_infinite.mp
  intro h
  have := Finite.of_surjective _ (Group.Abelianization.surjective_of
    (G := FundamentalGroup Pseudocircle a₀))
  have := Finite.of_equiv _ (hurewiczH1 a₀).toEquiv
  have : Finite (SingularHomology ℤ Pseudocircle 1) :=
    Finite.of_equiv _ Multiplicative.toAdd
  have := Finite.of_equiv _ (h1 ℤ).some.toEquiv
  exact not_finite ℤ

/-- The fundamental group at any basepoint is infinite cyclic. -/
theorem fundamentalGroup (x : Pseudocircle) :
    Nonempty (FundamentalGroup Pseudocircle x ≃* Multiplicative ℤ) := by
  have := pathConnected
  have := infinite
  obtain ⟨g, hg⟩ := cyclic
  exact ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x a₀).trans
    (intEquivOfZPowersEqTop g hg).symm⟩

/-- The pseudocircle has infinite fundamental group. -/
theorem not_finite : ¬ FiniteFundamentalGroupSpace Pseudocircle :=
  fun h ↦ not_finite_iff_infinite.mpr infinite (h.out _)

/-- The pseudocircle has abelian fundamental group. -/
theorem abelian : AbelianFundamentalGroupSpace Pseudocircle := by
  refine ⟨fun x a b ↦ ?_⟩
  obtain ⟨e⟩ := fundamentalGroup x
  exact e.injective (by rw [map_mul, map_mul, mul_comm])

/-- The pseudocircle has torsion-free fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Pseudocircle := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  obtain ⟨e⟩ := fundamentalGroup x
  apply e.injective
  rw [map_one]
  apply Multiplicative.toAdd.injective
  have h := congrArg (fun u ↦ Multiplicative.toAdd (e u)) hg
  simp only [map_pow, map_one, toAdd_pow, toAdd_one, nsmul_eq_mul] at h
  exact (mul_eq_zero.mp h).resolve_left (Nat.cast_ne_zero.mpr hn)

/-- The first integral homology group is nonzero. -/
theorem not_trivialFirst : ¬ TrivialFirstHomologySpace Pseudocircle := by
  intro h
  have := h.out
  have : Subsingleton ℤ := (h1 ℤ).some.symm.injective.subsingleton
  exact zero_ne_one (Subsingleton.elim (0 : ℤ) 1)

/-- The integer homology of the pseudocircle has no torsion. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace Pseudocircle := by
  have := pathConnected
  refine ⟨fun n x k hk hx ↦ ?_⟩
  have aux (e : SingularHomology ℤ Pseudocircle n ≃ₗ[ℤ] ℤ) : x = 0 := by
    apply e.injective
    rw [map_zero]
    have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    simpa [hk] using h
  rcases n with _ | _ | n
  · exact aux (pathConnectedSingularHomologyZeroEquiv ℤ)
  · exact aux (h1 ℤ).some
  exact (higher ℤ (n + 2) (by omega)).elim _ _

/-- The pseudocircle has Euler characteristic zero. -/
theorem eulerZero : EulerCharacteristicZeroSpace Pseudocircle := by
  have := pathConnected
  let e₀ := pathConnectedSingularHomologyZeroEquiv (X := Pseudocircle) ℚ
  let e₁ := (h1 ℚ).some
  refine ⟨2, higher ℚ, ?_, ?_⟩
  · rintro (_ | _ | n)
    · exact Module.Finite.equiv e₀.symm
    · exact Module.Finite.equiv e₁.symm
    have := higher ℚ (n + 2) (by omega)
    exact Module.Finite.of_finite
  simp [Finset.sum_range_succ, e₀.finrank_eq, e₁.finrank_eq]

end Pseudocircle
end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.FiniteNeighbourhoods
section _Consolidated_003

/-!
# Small neighbourhoods and the action of homeomorphisms

In an Alexandrov space the compact-open topology makes the homeomorphisms
a topological group whenever comparable points on one orbit are
indistinguishable. This applies to locally finite and Artinian spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The particular point and an ordinary point form an open set. -/
theorem ClosedExtension.locallyFinite_of_discrete [DiscreteTopology X] :
    LocallyFiniteSpace (ClosedExtension X) := by
  constructor
  intro z
  cases z with
  | point => exact ⟨_, isOpen_singleton_point.mem_nhds rfl, finite_singleton _⟩
  | coe x =>
    have ho : IsOpen (insert point (some '' {x}) : Set (ClosedExtension X)) :=
      isOpen_insert_point_image (isOpen_discrete _)
    exact ⟨_, ho.mem_nhds (mem_insert_of_mem _ ⟨x, rfl, rfl⟩),
      ((finite_singleton x).image some).insert point⟩

/-- Singletons are a locally finite k-network in a locally finite space. -/
theorem LocallyFiniteSpace.sigmaK [h : LocallyFiniteSpace X] : SigmaLocallyFiniteKNetwork X := by
  let N := range (fun x : X ↦ ({x} : Set X))
  have : AnticompactSpace X := anticompact
  refine ⟨fun _ ↦ N, IsKNetwork.of_anticompact ?_, fun n x ↦ ?_⟩
  · exact fun x U _ hx ↦ ⟨{x}, mem_iUnion.mpr ⟨0, mem_range_self _⟩, rfl,
      singleton_subset_iff.mpr hx⟩
  obtain ⟨s, hs, hf⟩ := h.out x
  refine ⟨s, hs, Set.Finite.of_injOn (f := Subtype.val) ?_ Subtype.val_injective.injOn
    (hf.image fun y ↦ {y})⟩
  rintro ⟨_, y, rfl⟩ ⟨z, hz, hz'⟩
  exact ⟨y, (show z = y from hz) ▸ hz', rfl⟩

/-- A closed discrete subspace cannot contain even one point in the absence of closed points. -/
theorem limitPointCompact_of_no_closedPoint (h : ¬HasClosedPoint X) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨x, hx⟩ := hs.nonempty
  by_contra! hn
  apply h
  refine ⟨x, (isClosed_and_isDiscrete_iff_forall_not_accPt.mpr fun y hy ↦ ?_).1⟩
  exact hn y (hy.mono (principal_mono.mpr (singleton_subset_iff.mpr hx)))

/-- Every real-valued continuous function on an Artinian space has finite range. -/
theorem ArtinianSpace.pseudocompact [ArtinianSpace X] : PseudocompactSpace X := by
  constructor
  intro f
  obtain ⟨F, _, hf, hd⟩ := finite_dense (univ : Set X)
  have he : (range f).Finite := by
    apply (hf.image f).subset
    rintro _ ⟨x, rfl⟩
    have h := f.continuous.closure_preimage_subset (t := f '' F)
    have hm := h (closure_mono (subset_preimage_image (f := f) (s := F)) (hd (mem_univ x)))
    simpa only [mem_preimage, (hf.image f).isClosed.closure_eq] using hm
  exact ⟨he.bddAbove, he.bddBelow⟩

/-- The compact-open group criterion for Alexandrov spaces with no strict specializations
within an orbit. -/
theorem compactOpen_of_comparable_orbits [AlexandrovDiscrete X]
    (h : ∀ (e : X ≃ₜ X) (x : X), e x ⤳ x → x ⤳ e x) : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2)
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f, x⟩ hx
  let V := nhdsKer ({x} : Set X)
  have ho : IsOpen V := isOpen_nhdsKer
  have hm : x ∈ V := mem_nhdsKer_singleton.mpr specializes_rfl
  have hc : Continuous fun e : X ≃ₜ X ↦ e (f.symm x) :=
    (continuous_eval_const (f.symm x) (F := C(X, X))).comp
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  refine ⟨{e : X ≃ₜ X | e (f.symm x) ∈ V} ×ˢ V, ?_, (ho.preimage hc).prod ho,
    by exact ⟨by simpa using hm, hm⟩⟩
  rintro ⟨g, y⟩ ⟨hg, hy⟩
  have hs := h (f.symm.trans g) x (mem_nhdsKer_singleton.mp hg)
  have ht := ((mem_nhdsKer_singleton.mp hy).trans hs).map g.symm.continuous
  simp only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] at ht
  exact ht.mem_open hu hx

/-- A point cannot move strictly up inside its finite least neighbourhood. -/
theorem LocallyFiniteSpace.compactOpen [h : LocallyFiniteSpace X] : CompactOpenHomeoGroup X := by
  have : AlexandrovDiscrete X := alexandrov
  apply compactOpen_of_comparable_orbits
  intro e x hx
  let A := nhdsKer ({x} : Set X)
  obtain ⟨s, hs, hf⟩ := h.out x
  have ha : A.Finite := hf.subset (nhdsKer_singleton_subset_iff_mem_nhds.mpr hs)
  have hs : e '' A ⊆ A := by
    rintro _ ⟨y, hy, rfl⟩
    exact mem_nhdsKer_singleton.mpr (((mem_nhdsKer_singleton.mp hy).map e.continuous).trans hx)
  have he := eq_of_subset_of_ncard_le hs (ncard_image_of_injective A e.injective).symm.le ha
  obtain ⟨y, hy, he⟩ := show x ∈ e '' A by rw [he]; exact mem_nhdsKer_singleton.mpr specializes_rfl
  exact he ▸ (mem_nhdsKer_singleton.mp hy).map e.continuous

/-- An automorphism of an Artinian space cannot strictly shrink a least neighbourhood. -/
theorem ArtinianSpace.compactOpen [h : ArtinianSpace X] : CompactOpenHomeoGroup X := by
  have : AlexandrovDiscrete X := alexandrov
  apply compactOpen_of_comparable_orbits
  intro e x hx
  have mono (U : Opens X) : e.opensCongr U ≤ U → U ≤ e.opensCongr U := by
    induction U using h.induction with
    | ind U ih =>
      intro he
      by_contra hn
      have hl : e.opensCongr U < U := lt_of_le_not_ge he hn
      exact (e.opensCongr.strictMono hl).not_ge (ih _ hl (e.opensCongr.monotone he))
  let U : Opens X := ⟨nhdsKer {x}, isOpen_nhdsKer⟩
  have hU : e.opensCongr U ≤ U := by
    intro y hy
    have ht := ((mem_nhdsKer_singleton.mp (show e.symm y ∈ nhdsKer {x} from hy)).map
      e.continuous).trans hx
    rw [e.apply_symm_apply] at ht
    exact mem_nhdsKer_singleton.mpr ht
  have hm : e.symm x ⤳ x := mem_nhdsKer_singleton.mp
    (show e.symm x ∈ nhdsKer {x} from mono U hU (mem_nhdsKer_singleton.mpr specializes_rfl))
  simpa using hm.map e.continuous

/-- A partition space admits no strict specialization. -/
theorem PartitionTopologySpace.compactOpen [PartitionTopologySpace X] :
    CompactOpenHomeoGroup X := by
  have : AlexandrovDiscrete X := alexandrov
  apply compactOpen_of_comparable_orbits
  intro e x hx
  rw [specializes_iff_forall_open]
  exact fun U hu he ↦ by_contra fun hn ↦ hx.mem_open (closed U hu).isOpen_compl hn he

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.HalfLineCharts
section _Consolidated_004

/-!
# Charts on the half-line

Small intervals in a chart give the local order and the local path components.
A common model is preserved and reflected by disjoint sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y M : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace M]

/-- The arc argument needs Hausdorffness only in a neighbourhood of the point. -/
theorem EmbeddedArcs.of_local_hausdorff_path [LocallyHausdorffSpace X]
    [LocallyPathConnectedSpace X] : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨W, hw, ht⟩ := LocallyHausdorffSpace.out x
  let V := pathComponentIn (U ∩ interior W) x
  have h : x ∈ U ∩ interior W := ⟨hx, mem_interior_iff_mem_nhds.mpr hw⟩
  have hv : V ⊆ W := pathComponentIn_subset.trans (inter_subset_right.trans interior_subset)
  have : T2Space V := (IsEmbedding.inclusion hv).t2Space
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp
    (isPathConnected_pathComponentIn h)
  have : InjectivelyPathConnectedSpace V := injectivelyPathConnectedSpace_of_t2_pathPreconnected
  exact ⟨V, (hu.inter isOpen_interior).pathComponentIn x, mem_pathComponentIn_self h,
    pathComponentIn_subset.trans inter_subset_left, EmbeddedArcs.of_arc⟩

namespace LocalModels

/-- The chart condition is vacuous on an empty domain. -/
theorem charts_empty [IsEmpty X] : Charts X M :=
  ⟨fun x ↦ isEmptyElim x⟩

/-- The two summands are open subspaces. -/
theorem charts_sum_iff : Charts (X ⊕ Y) M ↔ Charts X M ∧ Charts Y M := by
  constructor
  · intro h
    exact ⟨⟨fun x ↦ At.pull .inl (h.out (.inl x))⟩, ⟨fun y ↦ At.pull .inr (h.out (.inr y))⟩⟩
  · rintro ⟨hx, hy⟩
    constructor
    rintro (x | y)
    · exact (hx.out x).push .inl
    · exact (hy.out y).push .inr

/-- Compact neighbourhoods can be taken inside a chart. -/
theorem Charts.locally_compact (h : Charts X M) [LocallyCompactSpace M] :
    LocallyCompactSpace X := by
  constructor
  intro x U hu
  obtain ⟨e, hx⟩ := h.out x
  have hy := e.map_source hx
  have hh : e.symm ⁻¹' U ∈ 𝓝 (e x) := by
    rw [← mem_map, e.symm.map_nhds_eq hy, e.left_inv hx]
    exact hu
  obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds _ _
    (inter_mem (e.open_target.mem_nhds hy) hh)
  refine ⟨e.symm '' K, ?_, image_subset_iff.mpr (hs.trans inter_subset_right),
    hc.image_of_continuousOn (e.continuousOn_symm.mono (hs.trans inter_subset_left))⟩
  have hm := image_mem_map (m := e.symm) hk
  rwa [e.symm.map_nhds_eq hy, e.left_inv hx] at hm

/-- Pull back path-connected neighbourhoods of the model point. -/
theorem Charts.locally_path_connected (h : Charts X M) [LocallyPathConnectedSpace M] :
    LocallyPathConnectedSpace X := by
  constructor
  intro x
  obtain ⟨e, hx⟩ := h.out x
  have hy := e.map_source hx
  rw [hasBasis_self]
  intro U hu
  have hh : e.symm ⁻¹' U ∈ 𝓝 (e x) := by
    rw [← mem_map, e.symm.map_nhds_eq hy, e.left_inv hx]
    exact hu
  obtain ⟨K, ⟨hk, hc⟩, hs⟩ := (path_connected_basis _).mem_iff.mp
    (inter_mem (e.open_target.mem_nhds hy) hh)
  change K ⊆ _ at hs
  refine ⟨e.symm '' K, ?_, hc.image' (e.continuousOn_symm.mono
    (hs.trans inter_subset_left)), image_subset_iff.mpr (hs.trans inter_subset_right)⟩
  have hm := image_mem_map (m := e.symm) hk
  rwa [e.symm.map_nhds_eq hy, e.left_inv hx] at hm

/-- Local compactness includes points on the boundary. -/
theorem half_compact (h : Charts X (Ici (0 : ℝ))) : LocallyCompactSpace X := by
  have : LocallyCompactSpace (Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
  exact h.locally_compact

/-- The half-line is convex. -/
theorem half_path (h : Charts X (Ici (0 : ℝ))) : LocallyPathConnectedSpace X := by
  have : LocallyPathConnectedSpace (Ici (0 : ℝ)) := (convex_Ici (0 : ℝ)).locallyPathConnectedSpace
  exact h.locally_path_connected

/-- Pull the order back from a connected neighbourhood in the chart. -/
theorem half_order (h : Charts X (Ici (0 : ℝ))) : LocallyOrderableSpace X := by
  have : LocallyPathConnectedSpace (Ici (0 : ℝ)) := (convex_Ici (0 : ℝ)).locallyPathConnectedSpace
  constructor
  intro x
  obtain ⟨e, hx⟩ := h.out x
  have hy := e.map_source hx
  let V := pathComponentIn e.target (e x)
  have hv : V ⊆ e.target := pathComponentIn_subset
  have : OrdConnected V :=
    (isPathConnected_pathComponentIn hy).isConnected.isPreconnected.ordConnected
  have hv' : V ∈ 𝓝 (e x) := (e.open_target.pathComponentIn _).mem_nhds
    (mem_pathComponentIn_self hy)
  have hm := image_mem_map (m := e.symm) hv'
  rw [e.symm.map_nhds_eq hy, e.left_inv hx] at hm
  exact ⟨e.symm '' V, hm, (Homeomorph.linearlyOrderable_iff
    (e.symm.homeomorphOfImageSubsetSource hv rfl)).mp ⟨inferInstance, inferInstance⟩⟩

/-- The half-line has no isolated points, including its endpoint. -/
theorem half_no_isolated (h : Charts X (Ici (0 : ℝ))) : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  obtain ⟨e, he⟩ := h.out x
  have ho := e.isOpen_image_of_subset_source hx (singleton_subset_iff.mpr he)
  rw [image_singleton] at ho
  exact not_isOpen_singleton _ ho

end LocalModels

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.SumKSpaceReflections
section _Consolidated_005

/-!
# Properties reflected to the summands of a disjoint sum

A summand of a disjoint sum is clopen. Several properties pass to a clopen summand:

* being a `k₁`-space (`CompactlyCoherentSpace`), and being a `k_{ω,1}`-space;
* having a σ-locally finite `k`-network;
* being locally orderable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Compact coherence -/

/-- If the trace of `A` on the preimage of a set `K'` of the sum is closed, then the trace of the
image of `A` on `K'` is closed. -/
theorem isClosed_trace_inl {K' : Set (X ⊕ Y)} {A : Set X}
    (hA : IsClosed ((Subtype.val : (Sum.inl ⁻¹' K' : Set X) → X) ⁻¹' A)) :
    IsClosed ((Subtype.val : K' → X ⊕ Y) ⁻¹' (Sum.inl '' A)) := by
  set C : Set K' := (Subtype.val : K' → X ⊕ Y) ⁻¹' range Sum.inl with hC
  have hCc : IsClosed C := isClosed_preimage_range_inl continuous_subtypeVal
  obtain ⟨fX, hfX, hfe⟩ := exists_lift_left (X := X) (Y := Y)
    (continuous_subtypeVal : Continuous (Subtype.val : K' → X ⊕ Y)) C
    (fun k hk ↦ by obtain ⟨x, hx⟩ := hk; exact ⟨x, hx.symm⟩)
  let θ : C → (Sum.inl ⁻¹' K' : Set X) := fun c ↦ ⟨fX c, by
    change Sum.inl (fX c) ∈ K'
    rw [← hfe c]; exact c.val.property⟩
  have hθ : Continuous θ := hfX.subtype_mk _
  have : (Subtype.val : K' → X ⊕ Y) ⁻¹' (Sum.inl '' A) =
      Subtype.val '' (θ ⁻¹' ((Subtype.val : (Sum.inl ⁻¹' K' : Set X) → X) ⁻¹' A)) := by
    ext z
    constructor
    · rintro ⟨a, ha, haz⟩
      have hzC : z ∈ C := ⟨a, haz⟩
      refine ⟨⟨z, hzC⟩, ?_, rfl⟩
      have h1 := hfe ⟨z, hzC⟩
      have h2 : fX ⟨z, hzC⟩ = a := Sum.inl_injective (h1.symm.trans haz.symm)
      change fX ⟨z, hzC⟩ ∈ A
      rw [h2]; exact ha
    · rintro ⟨c, hc, rfl⟩
      refine ⟨fX c, hc, ?_⟩
      exact (hfe c).symm
  rw [this]
  exact hCc.isClosedEmbedding_subtypeVal.isClosedMap _ (hA.preimage hθ)

/-- A summand of a `k₁`-space sum is a `k₁`-space. -/
theorem compactlyCoherent_left_of_sum [CompactlyCoherentSpace (X ⊕ Y)] :
    CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_
  have : IsClosed (Sum.inl '' A : Set (X ⊕ Y)) := by
    rw [CompactlyCoherentSpace.isClosed_iff]
    intro K' hK'
    exact isClosed_trace_inl
      (hA _ ((IsClosedEmbedding.inl (X := X) (Y := Y)).isCompact_preimage hK'))
  have h2 := this.preimage (continuous_inl (X := X) (Y := Y))
  rwa [Sum.inl_injective.preimage_image] at h2

/-- A summand of a `k_{ω,1}`-space sum is a `k_{ω,1}`-space. -/
theorem kOmega_left_of_sum [CompactTests.KOmega false (X ⊕ Y)] :
    CompactTests.KOmega false X := by
  obtain ⟨K, hmono, hcomp, -, hcover, hcoh⟩ := CompactTests.KOmega.out (haus := false) (X := X ⊕ Y)
  refine ⟨fun n ↦ Sum.inl ⁻¹' K n, fun m n hmn ↦ preimage_mono (hmono hmn),
    fun n ↦ (IsClosedEmbedding.inl (X := X) (Y := Y)).isCompact_preimage (hcomp n),
    fun h ↦ by simp at h, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    have : (Sum.inl x : X ⊕ Y) ∈ ⋃ n, K n := by rw [hcover]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp this
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro A hA
    have : IsClosed (Sum.inl '' A : Set (X ⊕ Y)) :=
      hcoh _ fun n ↦ isClosed_trace_inl (hA n)
    have h2 := this.preimage (continuous_inl (X := X) (Y := Y))
    rwa [Sum.inl_injective.preimage_image] at h2

/-- A summand of a `k₁`-space sum is a `k₁`-space. -/
theorem compactlyCoherent_right_of_sum [CompactlyCoherentSpace (X ⊕ Y)] :
    CompactlyCoherentSpace Y := by
  have : CompactlyCoherentSpace (Y ⊕ X) :=
    (CompactTests.coherent_iff (Homeomorph.sumComm X Y)).mp ‹_›
  exact compactlyCoherent_left_of_sum (X := Y) (Y := X)

/-- A summand of a `k_{ω,1}`-space sum is a `k_{ω,1}`-space. -/
theorem kOmega_right_of_sum [CompactTests.KOmega false (X ⊕ Y)] :
    CompactTests.KOmega false Y := by
  have : CompactTests.KOmega false (Y ⊕ X) :=
    (CompactTests.omega_iff (Homeomorph.sumComm X Y)).mp ‹_›
  exact kOmega_left_of_sum (X := Y) (Y := X)

/-! ### Local orderability -/

/-- A summand of a locally orderable sum is locally orderable. -/
theorem locallyOrderable_left_of_sum [h : LocallyOrderableSpace (X ⊕ Y)] :
    LocallyOrderableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU, o, ho⟩ := h.out (Sum.inl x)
  let : LinearOrder U := o
  have : OrderTopology U := ho
  let p : U := ⟨Sum.inl x, mem_of_mem_nhds hU⟩
  let W : Set U := Subtype.val ⁻¹' range Sum.inl
  have hW : IsOpen W := isOpen_range_inl.preimage continuous_subtypeVal
  have hpW : p ∈ W := ⟨x, rfl⟩
  let C : Set U := ordConnectedComponent W p
  have hCp : C ∈ 𝓝 p := ordConnectedComponent_mem_nhds.2 (hW.mem_nhds hpW)
  have hCW : C ⊆ W := ordConnectedComponent_subset
  let S : Set (X ⊕ Y) := Subtype.val '' C
  have hS : S ∈ 𝓝 (Sum.inl x) := by
    obtain ⟨u, hu, huC⟩ := (mem_nhds_subtype _ p C).mp hCp
    refine mem_of_superset (inter_mem hu hU) ?_
    rintro z ⟨hz1, hz2⟩
    exact ⟨⟨z, hz2⟩, huC hz1, rfl⟩
  have hSr : S ⊆ range Sum.inl := by
    rintro _ ⟨c, hc, rfl⟩
    exact hCW hc
  refine ⟨Sum.inl ⁻¹' S, continuous_inl.continuousAt.preimage_mem_nhds hS, ?_⟩
  have himg : Sum.inl '' (Sum.inl ⁻¹' S) = S := image_preimage_eq_of_subset hSr
  let e : ↥(Sum.inl ⁻¹' S : Set X) ≃ₜ ↥C :=
    (((IsEmbedding.inl (X := X) (Y := Y)).homeomorphImage _).trans
      (Homeomorph.setCongr himg)).trans
      ((IsEmbedding.subtypeVal (p := fun u : (X ⊕ Y) ↦ u ∈ U)).homeomorphImage C).symm
  exact (Homeomorph.linearlyOrderable_iff e).mpr ⟨inferInstance, inferInstance⟩

/-- A summand of a locally orderable sum is locally orderable. -/
theorem locallyOrderable_right_of_sum [LocallyOrderableSpace (X ⊕ Y)] :
    LocallyOrderableSpace Y := by
  have : LocallyOrderableSpace (Y ⊕ X) :=
    (Homeomorph.locallyOrderableSpace_iff (Homeomorph.sumComm X Y)).mp ‹_›
  exact locallyOrderable_left_of_sum (X := Y) (Y := X)

/-! ### σ-locally finite `k`-networks -/

/-- A summand of a sum with a σ-locally finite `k`-network has one. -/
theorem sigmaLocallyFiniteKNetwork_left_of_sum [SigmaLocallyFiniteKNetwork (X ⊕ Y)] :
    SigmaLocallyFiniteKNetwork X :=
  SigmaLocallyFiniteKNetwork.of_isInducing (IsEmbedding.inl (X := X) (Y := Y)).isInducing

/-- A summand of a sum with a σ-locally finite `k`-network has one. -/
theorem sigmaLocallyFiniteKNetwork_right_of_sum [SigmaLocallyFiniteKNetwork (X ⊕ Y)] :
    SigmaLocallyFiniteKNetwork Y :=
  SigmaLocallyFiniteKNetwork.of_isInducing (IsEmbedding.inr (X := X) (Y := Y)).isInducing

end TopologyByExample.SatX2

end

end _Consolidated_005
