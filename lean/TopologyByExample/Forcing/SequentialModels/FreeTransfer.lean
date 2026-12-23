/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.Homogeneous
public import TopologyByExample.Forcing.SequentialModels.TreeStep
import all TopologyByExample.Forcing.SequentialModels.FarRelationIn
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Free sequences in different extensions by a Souslin tree

A free sequence of pairs for a relation is also one in every larger model. If a Souslin tree is
closed under merging and one of its branches gives an extension in which a relation of the ground
model has a free sequence, then this holds for each of its branches.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

private theorem finitePart_descend {K L : Set ZFSet.{u}} [TransitiveModel K] {o s : ZFSet.{u}}
    (ho : o ∈ K) (h : s ⊆ o ∧ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn L s n) :
    s ∈ K ∧ s ⊆ o ∧ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn K s n := by
  obtain ⟨hso, n, hn, f, -, hf, hi⟩ := h
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hfin : Set.Finite {x | x ∈ s} := by
    refine CohenSymmetry.finite_relation ((Set.finite_lt_nat n).image zfNat.{u})
      (fun y x ↦ x ∈ s ∧ ZFSet.pair x y ∈ f) (fun y _ x x' h h' ↦ ?_) fun x hx ↦ ?_
    · exact hi x h.1 x' h'.1 y (ZFSet.pair_mem_prod.mp (hf.1 h.2)).2 h.2 h'.2
    · obtain ⟨y, hy, -⟩ := hf.2 x hx
      have hyn := (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hyn)
      exact ⟨_, ⟨k, zfNat_mem_iff.mp hyn, rfl⟩, hx, hy⟩
  obtain ⟨F, hF, ⟨m, hm⟩, hFm⟩ := CohenSymmetry.realise_finite (M := K) hfin
    fun x hx ↦ trans ho (hso hx)
  obtain rfl : F = s := ZFSet.ext hFm
  obtain ⟨g, hg, hgi, -⟩ := hasBijectionIn_symm (trans omega_mem (zfNat_mem_omega m)) hF hm
  exact ⟨hF, hso, _, zfNat_mem_omega m, g, hg, hgi⟩

/-- **A free sequence of pairs remains one in every larger model.** -/
theorem IsFreeSequenceOn.of_model_subset {K L : Set ZFSet.{u}} [TransitiveModel K]
    {o p R A B : ZFSet.{u}} (h : IsFreeSequenceOn K o p ZFSet.omega R A B) (ho : o ∈ K) :
    IsFreeSequenceOn L o p ZFSet.omega R A B := by
  refine ⟨h.1, h.2.1, h.2.2.1, fun η hη s _ t _ hs ht ↦ ?_⟩
  obtain ⟨hsK, hs⟩ := finitePart_descend ho hs
  obtain ⟨htK, ht⟩ := finitePart_descend ho ht
  exact h.2.2.2 η hη s hsK t htK hs ht

/-- The relation `R` between sets of naturals of the model `K` has a free sequence of length `ω₁`
in the model `L`. -/
@[expose] def HasFreeSequenceOver (K L : Set ZFSet.{u}) [TransitiveModel K] (R : ZFSet.{u}) :
    Prop :=
  ∃ A ∈ L, ∃ B ∈ L,
    IsFreeSequenceOn L (aleph1In K) (powersetIn K ZFSet.omega) ZFSet.omega R A B

/-- Free sequences pass to larger models. -/
theorem HasFreeSequenceOver.mono {K L L' : Set ZFSet.{u}} [TransitiveModel K] [TransitiveModel L]
    {R R' : ZFSet.{u}} (h : HasFreeSequenceOver K L R) (hKL : K ⊆ L) (hL : L ⊆ L')
    (hR : R ⊆ R') : HasFreeSequenceOver K L' R' :=
  let ⟨A, hA, B, hB, h⟩ := h
  ⟨A, hL hA, B, hL hB, (h.of_model_subset (hKL aleph1In_mem)).mono hR⟩

/-- **Free sequences do not depend on the branch.** If the Souslin tree is closed under merging and
a relation of the model has a free sequence in one extension by a branch, then it has one in
each extension by a branch. -/
theorem HasFreeSequenceOver.all_branches (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hm : ClosedUnderMerging N.carrier S) {R : ZFSet.{u}}
    (hR : R ∈ N.carrier) {b G : Set ZFSet.{u}} (hb : IsGeneric (b3SouslinTreePoset S hS hT) b)
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)
    (h : HasFreeSequenceOver N.carrier (N.extend _ hb).carrier R) :
    HasFreeSequenceOver N.carrier (N.extend _ hG).carrier R := by
  let c := check (b3SouslinTreePoset S hS hT).one
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => c (aleph1In N.carrier)
    | 1 => c (powersetIn N.carrier ZFSet.omega)
    | 2 => c ZFSet.omega
    | _ => c R
  have hc {x : ZFSet.{u}} (hx : x ∈ N.carrier) : c x ∈ N.carrier :=
    check_mem (ForcingPoset.one_mem _) hx
  have hn (x : ZFSet.{u}) : IsName (b3SouslinTreePoset S hS hT).P (c x) :=
    isName_check (ForcingPoset.one_mem_P _) _
  have hv {H : Set ZFSet.{u}} (hH : IsGeneric (b3SouslinTreePoset S hS hT) H) (x : ZFSet.{u}) :
      val H (c x) = x := val_check hH.one_mem x
  have hd : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ ∃ A ∈ T, ∃ B ∈ T,
      IsFreeSequenceOn T (ρ 0) (ρ 1) (ρ 2) (ρ 3) A B) :=
    .ex (.ex (isFreeSequenceOn_def 2 3 4 5 1 0))
  obtain ⟨s, hs, h'⟩ := hd.exists_forcing N _ hb (ρ := ρ)
    (fun i ↦ by
      rcases i with _ | _ | _ | i
      exacts [hc aleph1In_mem, hc (powersetIn_mem omega_mem), hc omega_mem, hc hR])
    (fun i ↦ by rcases i with _ | _ | _ | i <;> exact hn _)
    (by
      change ∃ A ∈ _, ∃ B ∈ _,
        IsFreeSequenceOn _ (val b (c _)) (val b (c _)) (val b (c _)) (val b (c _)) A B
      rw [hv hb, hv hb, hv hb, hv hb]
      exact h)
  obtain ⟨b', hb', hsb', hsub⟩ := hm.exists_branch N hS hT hG (hb.subset hs)
  have h2 := h' b' hb' hsb'
  change ∃ A ∈ _, ∃ B ∈ _,
    IsFreeSequenceOn _ (val b' (c _)) (val b' (c _)) (val b' (c _)) (val b' (c _)) A B at h2
  rw [hv hb', hv hb', hv hb', hv hb'] at h2
  exact HasFreeSequenceOver.mono h2 (subset_genericExtension _ hb'.one_mem) hsub fun _ h ↦ h

end TopologyByExample.Forcing
