/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Principle
public import TopologyByExample.Forcing.RandomTrees.TreeOrthogonal
public import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.RandomSouslin.Bounding.Tree
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.HechlerIteration.Poset

/-!
# No Souslin tree after adding random reals to a model of the ideal principle

Let `M` be a countable transitive model of the principle for directed ideals on `ω₁`. Then no
extension of `M` by a ccc poset represented by sets of positive measure has a Souslin tree. In
particular this holds after adding any infinite number of random reals.

Otherwise a condition `p₀` forces a relation on `ω₁` to be a transitive Souslin relation. The
principle, applied to the ideal of this relation, gives an uncountable set `X` such that each point
of `X` is forced to have only finitely many predecessors in `X`. In a generic extension uncountably
many points of `X` have the same finite number of predecessors in `X`. Two of them are related, but
then the larger one has more predecessors in `X` than the smaller one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel
open Hechler (mem_iff_apply)

/-- `HasBijectionIn N a b` is definable in `(a, b)`. -/
private theorem definable_hasBijectionIn {N : Set ZFSet.{u}} [TransitiveModel N] :
    Definable2 N (HasBijectionIn N) :=
  DefinablePred.ex (((PureDelta0.isInjection 1 2 0).and
    (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2)))).of_iff fun _ ↦
      ⟨fun ⟨h, hs⟩ ↦ ⟨h, h.1, hs⟩, fun ⟨h, _, hs⟩ ↦ ⟨h, hs⟩⟩).toDefinablePred

/-- **A transitive Souslin relation has no uncountable set of points with finitely many
predecessors in the set.** -/
theorem not_forall_finite {N : Set ZFSet.{u}} [TransitiveModel N]
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : IsSouslinRelation N R) (hRd : Definable2 N R)
    (htr : ∀ a b c, R a b → R b c → R a c) {X : ZFSet.{u}} (hX : X ∈ N) (hXW : X ⊆ aleph1In N)
    (hXu : IsCofinalAleph1In N X) (hfin : ∀ b ∈ X, {a | a ∈ X ∧ R a b}.Finite) : False := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hpX := powersetIn_mem hX
  have hbd := definable_hasBijectionIn (N := N)
  let K (b n : ZFSet.{u}) := ∃ F ∈ powersetIn N X, (∀ a ∈ X, a ∈ F ↔ R a b) ∧ HasBijectionIn N n F
  have hK : Definable2 N K := by
    unfold K
    zfdef [hRd, hbd]
  have hcard {n : ℕ} {F : ZFSet.{u}} (h : HasBijectionIn N (zfNat n) F) :
      {a | a ∈ F}.Finite ∧ {a | a ∈ F}.ncard = n := by
    obtain ⟨f, -, ⟨hf, hinj⟩, -, hsurj⟩ := h
    have he : {a | a ∈ F} = (fun i : ℕ ↦ apply f (zfNat i)) '' (Finset.range n : Set ℕ) := by
      ext a
      constructor
      · intro ha
        obtain ⟨i, hi, hia⟩ := hsurj a ha
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
        exact ⟨i, by simpa using zfNat_mem_iff.mp hi, ((mem_iff_apply hf hi).mp hia).symm⟩
      · rintro ⟨i, hi, rfl⟩
        exact apply_mem_codomain hf (zfNat_mem_iff.mpr (by simpa using hi))
    refine ⟨he ▸ (Finset.finite_toSet _).image _, ?_⟩
    rw [he, Set.InjOn.ncard_image, Set.ncard_coe_finset, Finset.card_range]
    intro i hi j hj hij
    have hi := zfNat_mem_iff.{u}.mpr (by simpa using hi : i < n)
    have hj := zfNat_mem_iff.{u}.mpr (by simpa using hj : j < n)
    exact zfNat_injective (IsInjection.apply_inj ⟨hf, hinj⟩ hi hj hij)
  obtain ⟨n, hn, hnu⟩ := hXu.exists_fibre hX hXW hω (hasInjectionIn_refl hω) hK fun b hb ↦ by
    have hbN := trans hX hb
    have hFN : ZFSet.sep (fun a ↦ R a b) X ∈ N := sep_mem_of_definable (by zfdef [hRd]) hX
    obtain ⟨n, hn⟩ := CohenSymmetry.finite_in hFN
      ((hfin b hb).subset fun a ha ↦ ZFSet.mem_sep.mp ha)
    exact ⟨zfNat n, zfNat_mem_omega n, _, (mem_powersetIn hX).mpr ⟨hFN, ZFSet.sep_subset⟩,
      fun a ha ↦ by rw [ZFSet.mem_sep, and_iff_right ha], hn⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hY : ZFSet.sep (fun b ↦ K b (zfNat n)) X ∈ N := by
    have hnN := trans hω hn
    exact sep_mem_of_definable (by zfdef [hK]) hX
  obtain ⟨a, ha, b, hb, hab⟩ := hR.exists_rel _ hY (fun _ h ↦ hXW (ZFSet.mem_sep.mp h).1) hnu
  obtain ⟨haX, F, hF, hFa, hFn⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨hbX, F', hF', hFb, hFn'⟩ := ZFSet.mem_sep.mp hb
  obtain ⟨-, h1⟩ := hcard hFn
  obtain ⟨h2, h3⟩ := hcard hFn'
  have hlt : {c | c ∈ F} ⊂ {c | c ∈ F'} := by
    refine (Set.ssubset_iff_of_subset fun c hc ↦ ?_).mpr ⟨a, (hFb a haX).mpr hab, fun h ↦ ?_⟩
    · have hcX := ((mem_powersetIn hX).mp hF).2 hc
      exact (hFb c hcX).mpr (htr c a b ((hFa c hcX).mp hc) hab)
    · exact ZFSet.mem_irrefl _ (hR.lt a a ((hFa a haX).mp h))
  exact (Set.ncard_lt_ncard hlt h2).ne (h1.trans h3.symm)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {p₀ E : ZFSet.{u}}

/-- Under the ideal principle no condition of a ccc poset represented by sets of positive measure
forces a relation to be a transitive Souslin relation. -/
theorem false_of_idealPrincipleIn (m : MeasureRep.{u, v} M.carrier P)
    (h₀ : IsForcedTransitive M P p₀ E) (hP : HasCCC M.carrier P)
    (hI : IdealPrincipleIn M.carrier) : False := by
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨X, hX, hXW, hXu, hXI⟩ := hI _ (isDirectedIdeal_treeIdeal m h₀ hP)
    fun S hS hSW hSu ↦ exists_infinite_mem_treeIdeal m h₀ hP hS hSW hSu
  obtain ⟨G, hG, hpG⟩ := exists_generic M P h₀.mem_P
  let N := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hgen : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  have hw : aleph1In N = aleph1In M.carrier := ccc_aleph1In_eq M P hP hG
  have hs := h₀.souslin G hG hpG
  have hd : Definable2 N (fun a b ↦ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair a b) ∈ E) := by
    have hEN := hsub h₀.mem
    have h : Definable2 N (fun a b ↦ ∃ p ∈ genericSet P G, ZFSet.pair p (ZFSet.pair a b) ∈ E) := by
      zfdef
    exact h.of_iff fun _ _ ↦ exists_congr fun p ↦ and_congr_left fun _ ↦
      mem_genericSet hG.subset
  refine not_forall_finite hs hd (h₀.transitive G hG hpG) (hsub hX) (hw.symm ▸ hXW)
    (fun γ hγ ↦ hXu γ (hw ▸ hγ)) fun b hb ↦ ?_
  -- the predecessors lie in a finite set decided by a condition in the generic filter
  have hbW := hXW hb
  have hbM := trans hW hbW
  have hXb : X ∩ b ∈ treeIdeal P p₀ E := hXI _ (inter_mem hX hbM)
    (fun a ha ↦ (ZFSet.mem_inter.mp ha).1) (isCountableIn_of_subset (inter_mem hX hbM) hbM
      (fun a ha ↦ (ZFSet.mem_inter.mp ha).2) (isCountableIn_of_mem_aleph1In hbW))
  obtain ⟨hXbM, -, -, hf⟩ := mem_treeIdeal.mp hXb
  have hPM := P.P_mem
  have hle := definable_le P
  have hEM := h₀.mem
  have hF := b3FinSubsetsIn_mem hW
  obtain ⟨r, hr, ⟨e, he, h⟩, -⟩ := hG.meets_definable_denseBelow hpG
    (Q := fun r ↦ ∃ e ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
      ∀ β ∈ X ∩ b, β ∉ e → ∀ t ∈ P.P, P.Le t r → ZFSet.pair t (ZFSet.pair β b) ∉ E)
    (by
      generalize X ∩ b = Y at *
      generalize b3FinSubsetsIn M.carrier (aleph1In M.carrier) = F at *
      zfdef [hle]) (hf b hbW)
  refine ((mem_finSubsetsIn_iff hW).mp he).2.subset ?_
  rintro a ⟨haX, hab⟩
  have hab' := hs.lt a b hab
  obtain ⟨p, hp, hpE⟩ := hab
  by_contra hae
  obtain ⟨s, hsG, hsr, hsp⟩ := hG.directed hr hp
  exact h a (ZFSet.mem_inter.mpr ⟨haX, hab'⟩) hae s (hG.subset hsG) hsr
    ((h₀.regular _).down _ _ hsp hpE)

/-- **No Souslin tree after measure forcing.** A generic extension of a countable transitive model
of the ideal principle by a ccc poset represented by sets of positive measure has no Souslin
tree. -/
theorem not_existsBinarySouslinTreeIn_of_idealPrincipleIn (m : MeasureRep.{u, v} M.carrier P)
    (hP : HasCCC M.carrier P) (hI : IdealPrincipleIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) : ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier := fun h ↦ by
  obtain ⟨p₀, hp₀, E, hE, hreg, hsou⟩ := exists_forced_transitive_relation M P hP hG h
  exact false_of_idealPrincipleIn m (p₀ := p₀) (E := E)
    { mem_P := hp₀, mem := hE, regular := hreg, souslin := fun G hG h ↦ (hsou G hG h).1
      transitive := fun G hG h ↦ (hsou G hG h).2 } hP hI

/-- **No Souslin tree after random reals.** Adding any infinite number of random reals to a model
of the ideal principle gives a model without Souslin trees. -/
theorem randomPoset_not_existsBinarySouslinTreeIn_of_idealPrincipleIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hω : ZFSet.omega ⊆ κ) (hI : IdealPrincipleIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκ hω) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend (randomPoset M.carrier κ hκ hω) hG).carrier :=
  not_existsBinarySouslinTreeIn_of_idealPrincipleIn (randomMeasureRep hκ hω)
    (randomPoset_hasCCC hκ hω) hI hG

end TopologyByExample.Forcing.RandomTrees
