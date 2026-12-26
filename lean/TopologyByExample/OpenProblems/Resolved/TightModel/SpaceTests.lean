/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.ConvergenceName

/-!
# Closed stages for names of converging subsequences

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open SmallCompact CohenSymmetry

namespace SpaceCase

variable {U U' D' F Z m n w k s v : ZFSet.{u}} {K : Set ZFSet.{u}}

open IncidenceTable

namespace Recipe

variable {D : Reading V} (d : Recipe D)

/-- A sequence y encodes a witness to convergence for f at t. -/
def test (m f t y : ZFSet.{u}) :=
  ∃ a ∈ D.X, ∃ r ∈ funsIn V ZFSet.omega ZFSet.omega, Packed m D.X y a r ∧
    IncreasingAt ZFSet.omega r ∧ d.confirms f t a r

/-- The forcing relation with these specific parameters is first order. -/
theorem confirms_def : DefinablePred V fun ρ ↦ d.confirms (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have hd : DefinablePred V fun ρ ↦ Forces D.poset d.φ (ρ 0)
      (five (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
    refine ((definable_forces D.poset d.φ).reindex (fun
      | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 5)).of_iff fun ρ _ ↦ ?_
    apply Iff.of_eq
    apply congrArg
    funext i
    rcases i with _ | _ | _ | _ | i <;> rfl
  have hX := D.points
  have hx := check_mem (empty_mem _) D.points
  have hs := d.mem
  have h : DefinablePred V fun ρ ↦
      ∃ X ∈ V, ∃ σ ∈ V, ∃ f ∈ V, ∃ x ∈ V, ∃ r ∈ V,
        X = check ∅ D.X ∧ σ = d.σ ∧ f = check ∅ (ρ 0) ∧ x = check ∅ (ρ 2) ∧
          r = check ∅ (ρ 3) ∧ Forces D.poset d.φ (ρ 1) (five X σ f x r) := by
    zfdef [definable2_check (empty_mem V)]
    exact hd.reindex fun | 0 => 6 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 1 | _ => 0
  refine h.of_iff fun ρ hm ↦ ⟨?_, fun h ↦ ⟨_, hx, _, hs, _, check_mem (empty_mem _) (hm 0),
    _, check_mem (empty_mem _) (hm 2), _, check_mem (empty_mem _) (hm 3),
    rfl, rfl, rfl, rfl, rfl, h⟩⟩
  rintro ⟨_, _, _, _, _, _, _, _, _, _, rfl, rfl, rfl, rfl, rfl, hf⟩
  exact hf

/-- The test can be used with the sequence reflection lemma. -/
theorem test_def (hm : m ∈ V) : Definable3 V (d.test m) := by
  have hx := D.points
  have hr : funsIn V ZFSet.omega ZFSet.omega ∈ V := funsIn_mem omega_mem omega_mem
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  unfold test IncreasingAt
  zfdef [def_packed hm hx]
  exact d.confirms_def.reindex fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0

end Recipe

/-- At the cut every earlier sequence has its required witnesses
on each branch generic over the full iteration model. -/
def Converges (E : Reading M.carrier) (N : CTM.{u}) (δ : ZFSet.{u}) :=
  ∀ K, IsGeneric E.poset K → ∀ f ∈ N.carrier, ZFSet.IsFunc ZFSet.omega δ f →
    ∃ a ∈ δ, ∃ r ∈ N.carrier, ZFSet.IsFunc ZFSet.omega ZFSet.omega r ∧
      IncreasingAt ZFSet.omega r ∧ ConvergesAt ZFSet.omega E.X (E.basis K) f a r

/-- The convergence requirement is reflectable. -/
theorem convergence (c : Campaign hg T) (E : Reading (M.extend _ hg).carrier)
    (hT : E.T = T) (hx : E.X = aleph2In M.carrier) (hall : OnAll E) :
    Reflectable hg (fun δ ↦ ∀ hd : δ ∈ aleph2In M.carrier, Converges E (stage hg hd) δ) := by
  let W := (M.extend _ hg).carrier
  have hs : M.carrier ⊆ W := subset_genericExtension _ hg.one_mem
  have ht : Sized W 1 E.T := hT.symm ▸ c.small
  obtain ⟨d⟩ := recipe E
  obtain ⟨m, hm, hslots⟩ := hasInjectionIn_omega_prod_omega (M := M.carrier)
  refine (c.answers ht (d.test_def (hs hm))).imp ?_
  intro δ hd hδ K hk f hf hfn
  have hdX : δ ⊆ E.X := by rw [hx]; exact isOrdinal_aleph2In.isTransitive _ hδ
  have hω : ZFSet.omega ⊆ E.X := by rw [hx]; exact omega_subset_alephNatIn 2
  have hsub : W ⊆ ((M.extend _ hg).extend _ hk).carrier := subset_genericExtension _ hk.one_mem
  have hfm := upTo_subset hg hδ hf
  obtain ⟨a, ha, r, hr, hr', hi, hc⟩ := (hall K hk).2.1 _ (hsub hfm) (widen hfn hdX)
  have hrm := souslinTree_sequence_mem _ _ _ hk omega_mem hr hr'
  obtain ⟨t, ht, hforce⟩ := (d.realizes hk hfm (trans E.points ha) hrm).mp hc
  obtain ⟨y, hy, hyf, hpack⟩ := encode (hs hm) hslots E.points ha hω omega_mem
    isCountableIn_omega (fun h ↦ ZFSet.notMem_empty _ (h ▸ ZFSet.omega_zero)) hrm (widen hr' hω)
  have hy' : y ∈ sequences hg := (mem_funsIn omega_mem (hs aleph2In_mem)).mpr
    ⟨hy, hx ▸ hyf⟩
  obtain ⟨z, ⟨_, hz, hzf⟩, b, hb, s, hs', hpack', hi', hforce'⟩ :=
    hd f ⟨hδ, hf, hfn⟩ t (hk.subset ht) ⟨_, hy', a, ha, r,
      (mem_funsIn omega_mem omega_mem).mpr ⟨hrm, hr'⟩, hpack, hi, hforce⟩
  have hn := ground_subset hg hδ
  obtain ⟨hb', hsm⟩ := hpack'.mem (hn hm) (hn (trans aleph2In_mem hδ)) hz hzf hdX
  obtain ⟨hsm', hsf⟩ := (mem_funsIn omega_mem omega_mem).mp hs'
  exact ⟨_, hb', _, hsm, hsf, hi', (d.realizes hk hfm (trans E.points hb) hsm').mpr
    ⟨t, ht, hforce'⟩⟩

end SpaceCase

end TopologyByExample.Forcing.TightIteration
