/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalSystem
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalLower
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.EmbedRounds
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LowerAction
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxFlipSupport
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Colours in the iteration at an index

We compare the full iteration with the iteration which only uses the indices and labels at an index
k, at a stage where the second one is a complete suborder of the first. The two colouring functions
agree on the reals of the smaller extension. Such a real which is not read in the memory of k has
the colour k.

We also consider the automorphisms of the smaller iteration which change one bit of a column of k.
The colouring does not change along the orbits, its values belong to the ground model, and every
real without one of the labels of k has a name with constant value along the orbit.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.System

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms SplitModel.Lower
open FormulaMeta Supported SplitOrder.Embed

variable {M : CTM.{u}} {D : Memory M.carrier} (J : MainSystem D) {k : ZFSet.{u}} {hk : k ∈ D.I}
  (K : SmallSystem hk) {β x a ν C C₀ : ZFSet.{u}} {G : Set ZFSet.{u}}
  (hβ : β ∈ aleph1In M.carrier) (hF : Iter.FullAt (iter K) (iter J) β)

include hF in
/-- Completeness at a stage, for the prefixes of the two iterations. -/
theorem full_cut : Full (K.cut hβ) (J.cut hβ) :=
  hF (ZFSet.mem_insert_of_mem _ hβ) (ZFSet.mem_insert_of_mem _ hβ)

/-- The conditions of the smaller prefix. -/
theorem cut_eq_on : (K.cut hβ).P =
    (supported J (ZFSet.mem_insert_of_mem _ hβ)).on (own D k) (D.active k) :=
  small_eq_on J hk K (ZFSet.mem_insert_of_mem _ hβ)

include J hF in
/-- The colouring function of the smaller extension gives the colours of the full iteration. -/
theorem small_isColoring (hG : IsGeneric (J.cut hβ) G)
    (hG₀ : IsGeneric (K.cut hβ) ((cutFrame hk).res G β))
    (h₀ : Formula.θ (M.extend _ hG₀).carrier (envCons C₀ (envCons
      (genericSet (K.cut hβ) ((cutFrame hk).res G β)) (envCons β (Formula.ξ D (master D)))))) :
    (supported J (ZFSet.mem_insert_of_mem _ hβ)).IsColoring Formula.X G
      (cantorRealsIn (M.extend _ hG₀).carrier) C₀ :=
  (canonical J (ZFSet.mem_insert_of_mem _ hβ)).isColoring_cut M.countable (J.ccc β hβ) hG hk
    (full_cut J K hβ hF) (cut_eq_on J K hβ) (N₀ := (M.extend _ hG₀).carrier) rfl (master_mem D)
    (main_sub J hβ) h₀

include hF in
/-- **The colours in the smaller extension are the colours in the full one.** This is the first
condition linking the two iterations at a stage. -/
theorem colors_agree (hG : IsGeneric (J.cut hβ) G)
    (hG₀ : IsGeneric (K.cut hβ) ((cutFrame hk).res G β)) :
    ∀ C₀ ∈ (M.extend _ hG₀).carrier, Formula.θ (M.extend _ hG₀).carrier (envCons C₀ (envCons
      (genericSet (K.cut hβ) ((cutFrame hk).res G β)) (envCons β (Formula.ξ D (master D))))) →
    ∀ C ∈ (M.extend _ hG).carrier, Formula.θ (M.extend _ hG).carrier (envCons C (envCons
      (genericSet (J.cut hβ) G) (envCons β (Formula.ξ D (master D))))) →
    ∀ x ∈ cantorRealsIn (M.extend _ hG₀).carrier, apply C₀ x = apply C x := by
  intro C₀ _ h₀ C _ h x hx
  refine (small_isColoring J K hβ hF hG hG₀ h₀).apply_eq
    ((canonical J (ZFSet.mem_insert_of_mem _ hβ)).isColoring (master_mem D) (main_sub J hβ)
      hG.subset h) hx ?_
  obtain ⟨hxN, hx'⟩ := mem_cantorRealsIn.1 hx
  exact mem_cantorRealsIn.2 ⟨(full_cut J K hβ hF).extension_subset hG hxN, hx'⟩

include hF in
/-- **A real of the smaller extension which is not read in the memory of k has the colour k.** -/
theorem small_color (hG : IsGeneric (J.cut hβ) G)
    (hG₀ : IsGeneric (K.cut hβ) ((cutFrame hk).res G β))
    (h₀ : Formula.θ (M.extend _ hG₀).carrier (envCons C₀ (envCons
      (genericSet (K.cut hβ) ((cutFrame hk).res G β)) (envCons β (Formula.ξ D (master D))))))
    (hx : x ∈ cantorRealsIn (M.extend _ hG₀).carrier)
    (hn : x ∉ (supported J (ZFSet.mem_insert_of_mem _ hβ)).past Formula.X G k) :
    apply C₀ x = D.active k :=
  (small_isColoring J K hβ hF hG hG₀ h₀).apply_cut M.countable (J.ccc β hβ) Formula.X_mem
    (isCountableIn_prod omega_mem (zfNat_mem 2) isCountableIn_omega (isCountableIn_zfNat 2)) hG hk
    (full_cut J K hβ hF) (cut_eq_on J K hβ) hx (mem_cantorRealsIn.1 hx).2.1
    (mem_cantorRealsIn.1 hx).1 hn

/-- The codes of the smaller iteration have their indices and labels at k. -/
theorem small_inCut : InCut D (K.cut hβ) k := fun p hp ↦ by
  have h := (mem_cutFrame_conds hk (ZFSet.mem_insert_of_mem _ hβ)).1 hp
  exact (support_subset_iff isOrdinal_aleph1In).1 h.2

include J hF in
/-- **The hypotheses on colours for the lower bound at a stage of the smaller iteration.** The
automorphisms change one bit in the column ν of k. -/
theorem lower_colors (hν : ν ∈ M.carrier) {A : Symmetries (K.cut hβ)}
    (hA : ∀ n, ∀ p ∈ (K.cut hβ).P, apply (A.move n).fn p =
      (Flip.motion (own_mem hk) (D.active_mem hk) (singleton_mem (pair_mem
        (pair_mem (trans D.memI hk) hν) (trans omega_mem (zfNat_mem_omega n))))).fn p)
    (hG₀ : IsGeneric (K.cut hβ) G) (hC₀ : C₀ ∈ (M.extend _ hG₀).carrier)
    (h₀ : Defines D (master D) β hG₀ C₀) :
    SameColor A hG₀ C₀ ∧
    (∀ x ∈ cantorRealsIn (M.extend _ hG₀).carrier, apply C₀ x ∈ M.carrier) ∧
    ∀ a ∈ D.active k, ∀ x ∈ cantorRealsIn (M.extend _ hG₀).carrier, a ∉ apply C₀ x →
      Stays A G x := by
  have hsub := (small_sub J K hβ).trans (main_sub J hβ)
  have hW : (K.cut hβ).P ⊆ (cutFrame hk).W := Rounds.conds_codes _ _ hβ
  have hs := own_subset hk
  have ht := active_subset (D := D) (k := k)
  refine ⟨sameColor (fun n p hp ↦ ?_) (master_mem D) hsub (trans aleph1In_mem hβ) hG₀ hC₀ h₀,
    fun x hx ↦ apply_mem_ground (canonical J (ZFSet.mem_insert_of_mem _ hβ)) (J.ccc β hβ) hk
      (full_cut J K hβ hF) (cut_eq_on J K hβ) (master_mem D) (main_sub J hβ) hG₀ h₀ hx,
    fun a ha x hx hax ↦ stays_of_notMem hk (small_inCut K hβ) (K.ccc β hβ) (fun n p hp hpk ↦ ?_)
      (master_mem D) hsub hG₀ h₀ hx ha hax⟩
  · rw [hA n p hp]
    exact ⟨Flip.idx_eq _ _ _ hs ht (hW hp), Flip.lab_eq _ _ _ hs ht (hW hp)⟩
  · rw [hA n p hp]
    exact Flip.fixed_single _ _ (trans D.memI hk) hν (trans omega_mem (zfNat_mem_omega n)) hs ht
      (hW hp) fun hm ↦ D.irrefl _ (D.mem_memIndices.1 (hpk hm)).2

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.System

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

assert_standard_axioms System.colors_agree
assert_standard_axioms System.small_color
assert_standard_axioms System.lower_colors

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
