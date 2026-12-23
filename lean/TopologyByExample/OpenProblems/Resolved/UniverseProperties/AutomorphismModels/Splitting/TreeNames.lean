/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.GluingNames
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Splitting.TreeTail
import TopologyByExample.Forcing.DiamondModels.Flip
import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.Unpredictable.Relation
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.LocallyInduced
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.GluingNames

/-!
# Candidates for the functions inducing an automorphism, for a catching iterand

This is the theorem `exists_candidates_of_name` with a weaker hypothesis: the iterand at the stage
`ξ` adds a real which catches the partial functions copying it. Separable iterands have this
property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
open Forcing.Unpredictable Forcing.TrivialInPowerRows Forcing.PPointLimit
open Forcing.LaverHitting.Successor (stage)

variable {M : CTM.{u}} {κ ξ α p f : ZFSet.{u}} {S : CSIterSpec M κ} {hα : α ∈ insert κ κ}
  {G K : Set ZFSet.{u}} {hξ : ξ ∈ κ}

/-- **Candidates for the functions inducing an automorphism.** Let `W` be the model of the stage
`ξ`, given by the filter `K`, and let the iterand at `ξ` add a real which catches the partial
functions copying it. Let `f` be a name over a later stage and `p` a condition such that, in all
extensions of `W` by generic filters containing `p`, the value of `f` lifts an automorphism and is
induced by each member `X` of a family of partial functions in `W`, on the subsets of the domain of
`X`. Then there is a sequence in `W` of one-to-one partial functions such that each member of the
family is contained in one of them up to a finite set. -/
theorem exists_candidates_of_name_of_catching (hproper : CSIterAllProper M S)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      KeepsEscape (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hξα : insert ξ ξ ⊆ α) (hK : IsGeneric (stage S hξ) K)
    (hS : Catching (M.extend _ hK) ((csIterStageQ M S hξ).eval hK))
    (hG : IsGeneric (P S hα) G) (hGK : Unpredictable.upTo S (ZFSet.mem_insert_of_mem κ hξ) G = K)
    (hp : p ∈ G) (hf : f ∈ M.carrier) (hfn : IsName (P S hα).P f) {F : Set (Set (ℕ × ℕ))}
    (hF : ∀ X ∈ F, Real (M.extend _ hK).carrier X)
    (hforce : ∀ H (hH : IsGeneric (P S hα) H), p ∈ H →
      Unpredictable.upTo S (ZFSet.mem_insert_of_mem κ hξ) H = K →
        ZFSet.IsFunc (powersetIn (M.extend _ hH).carrier ZFSet.omega)
          (powersetIn (M.extend _ hH).carrier ZFSet.omega) (val H f) ∧
        LiftsAut (powersetIn (M.extend _ hH).carrier ZFSet.omega) ZFSet.omega (val H f) ∧
        ∀ X ∈ F, InducesOn (M.extend _ hH).carrier (val H f) X) :
    ∃ h : ℕ → Set (ℕ × ℕ), Real (M.extend _ hK).carrier {q : ℕ × ℕ × ℕ | q.2 ∈ h q.1} ∧
      (∀ k, PartialInj (h k)) ∧ ∀ X ∈ F, ∃ k, (X \ h k).Finite := by
  obtain ⟨x, hS⟩ := hS
  have hξi := ZFSet.mem_insert_of_mem κ hξ
  have hs : insert ξ ξ ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (hlim ξ hξ)
  have hξmem : ξ ∈ α := hξα (ZFSet.mem_insert ξ ξ)
  have hξs : ξ ⊆ α := (csIter_isOrdinal S hα).isTransitive ξ hξmem
  have hWH {H : Set ZFSet.{u}} (hH : IsGeneric (P S hα) H)
      (hHK : Unpredictable.upTo S hξi H = K) :
      (M.extend _ hK).carrier ⊆ (M.extend _ hH).carrier := by
    subst hHK
    exact carrier_upTo hξs hH
  -- the generic filter of the iterand, for all of the filters
  have hC {H : Set ZFSet.{u}} (hH : IsGeneric (P S hα) H)
      (hHK : Unpredictable.upTo S hξi H = K) :
      IsGeneric ((csIterStageQ M S hξ).eval hK) (Unpredictable.coord H ξ) := by
    have h1 := upTo_generic hs hξα hH
    have h2 := coord_generic hξ h1
    have h3 := (upTo_upTo (hc := hξi) (hb := hs) (G := H)
      fun _ h ↦ ZFSet.mem_insert_of_mem ξ h).trans hHK
    subst h3
    rwa [coord_upTo hξα hH (ZFSet.mem_insert ξ ξ)] at h2
  have hxH {H : Set ZFSet.{u}} (hH : IsGeneric (P S hα) H)
      (hHK : Unpredictable.upTo S hξi H = K) :
      Real (M.extend _ hH).carrier (rd ℕ (val (Unpredictable.coord H ξ) x)) := by
    refine real_rd (?_ : _ ∈ (M.extend _ hH).carrier)
    have h1 := upTo_generic hs hξα hH
    have h2 := carrier_succ hξ h1
    have h3 := (upTo_upTo (hc := hξi) (hb := hs) (G := H)
      fun _ h ↦ ZFSet.mem_insert_of_mem ξ h).trans hHK
    refine carrier_upTo (hc := hs) hξα hH ?_
    subst h3
    rw [h2, coord_upTo hξα hH (ZFSet.mem_insert ξ ξ)]
    exact ⟨x, hS.name_mem, hS.isName, rfl⟩
  -- the names
  obtain ⟨E, hE⟩ := exists_memRel hS.name_mem hS.isName
  obtain ⟨E', hE'm, hE'n, hE'v⟩ := hE.mem
  obtain ⟨c, hcm, hcn, hcv⟩ := exists_coord_name (S := S) (hα := hα) hξ hξmem
  have hEv {H : Set ZFSet.{u}} (hHK : Unpredictable.upTo S hξi H = K) : val H E' = E := by
    rw [← hE'v, ← hHK, val_upTo H hE'n]
  have := (M.extend _ hG).model
  obtain ⟨hΦ, hΦL, -⟩ := hforce G hG hp hGK
  let A := rd ℕ (val (Unpredictable.coord G ξ) x)
  have hA : Real (M.extend _ hG).carrier A := hxH hG hGK
  obtain ⟨-, -, -, h4⟩ := mapOf_spec hΦ hΦL
  obtain ⟨C, hCr, hCA⟩ := h4 A hA
  obtain ⟨σ, hσ, hσn, hσv⟩ := hA
  obtain ⟨y, hy, hyn, hyv⟩ := ((mem_powersetIn omega_mem).mp (apply_mem hΦ (hxH hG hGK))).1
  obtain ⟨z, hz, hzn, hzv⟩ := id hCr
  obtain ⟨w, hw, hwn, hwv⟩ := ((mem_powersetIn omega_mem).mp (apply_mem hΦ hCr)).1
  have ho1 := (P S hα).one_mem
  have ho2 := (P S hα).one_mem_P
  let ρ : ℕ → ZFSet.{u}
    | 0 => σ
    | 1 => c
    | 2 => E'
    | 3 => check (P S hα).one ZFSet.omega
    | 4 => y
    | 5 => f
    | 6 => z
    | _ => w
  have hωv {H : Set ZFSet.{u}} (hH : IsGeneric (P S hα) H) :
      val H (check (P S hα).one ZFSet.omega) = ZFSet.omega := val_check hH.one_mem _
  obtain ⟨p', hp', hR⟩ := Forcing.RowHitting.exists_forces hG names_def.toPureFormula (ρ := ρ)
    (by rintro (_ | _ | _ | _ | _ | _ | _ | _) <;>
      first | assumption | exact check_mem ho1 omega_mem)
    (by rintro (_ | _ | _ | _ | _ | _ | _ | _) <;>
      first | assumption | exact isName_check ho2 _
            | exact Forcing.DiamondModels.isName_up (fun _ h ↦ mem_mono hα hξs h) hE'n) (by
      simp only [Function.comp_apply, ρ, hωv hG, hσv, hyv, hzv, hwv, hEv hGK]
      refine ⟨⟨fun n hn ↦ ?_, pair_mem hΦ (hxH hG hGK)⟩, pair_mem hΦ hCr,
        (eventually_iff_almostEq (A := mapOf (val G f) C) (B := A) fun n ↦ ?_).mpr hCA⟩
      · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        refine (en_mem_st (a := n)).trans ⟨fun h ↦ ?_, fun ⟨T, hT, h⟩ ↦ ?_⟩
        · obtain ⟨T, hT, h⟩ := hE.truth _ (hC hG hGK) _ hn h
          exact ⟨T, (hcv G hG T).mpr hT, h⟩
        · exact ((hE.iff _ _).mp h).2.2 _ (hC hG hGK) ((hcv G hG T).mp hT)
      · exact iff_congr Iff.rfl (en_mem_st (a := n)))
  obtain ⟨r, hr, hrp, hrp'⟩ := hG.directed hp hp'
  refine exists_candidates_of_catches hproper hlim hrow hξα hK hS hG hGK hr hy hyn hz hzn
    (fun X hX ↦ ⟨hF X hX, ((hforce G hG hp hGK).2.2 X hX).1⟩) fun H hH hrH hHK X hX ↦ ?_
  have hpH := hH.upward hrH (hG.subset hp) hrp
  have hpH' := hH.upward hrH (hG.subset hp') hrp'
  have := (M.extend _ hH).model
  obtain ⟨hΨ, hΨL, hi⟩ := hforce H hH hpH hHK
  have hi := hi X hX
  have hXH : Real (M.extend _ hH).carrier X := hWH hH hHK (hF X hX)
  have h5 := hR H hH hpH'
  simp only [Function.comp_apply, ρ, hωv hH, hEv hHK] at h5
  obtain ⟨⟨h5, h6⟩, h7, h8⟩ := h5
  have hσH : rd ℕ (val H σ) = rd ℕ (val (Unpredictable.coord H ξ) x) := by
    ext n
    refine (h5 _ (zfNat_mem_omega n)).trans ⟨fun ⟨T, hT, h⟩ ↦ ?_, fun h ↦ ?_⟩
    · exact ((hE.iff _ _).mp h).2.2 _ (hC hH hHK) ((hcv H hH T).mp hT)
    · obtain ⟨T, hT, h⟩ := hE.truth _ (hC hH hHK) _ (zfNat_mem_omega n) h
      exact ⟨T, (hcv H hH T).mpr hT, h⟩
  have h9 := ZFSet.pair_mem_prod.mp (hΨ.1 h6)
  have h10 := ZFSet.pair_mem_prod.mp (hΨ.1 h7)
  have h11 := (mem_powersetIn omega_mem).mp h9.1
  have h12 := (mem_powersetIn omega_mem).mp h10.1
  rw [← hσH, rd_eq_mapOf hΨ h11.2 h6]
  refine ⟨finite_iff_of_inducesOn hΨ hΨL hXH hi (real_rd h11.1),
    finite_iff_of_inducesOn' hΨ hΨL hXH hi (real_rd h12.1) ?_⟩
  rw [← rd_eq_mapOf hΨ h12.2 h7]
  exact (eventually_iff_almostEq fun n ↦ Iff.rfl).mp h8

end TopologyByExample.TrivialGluing
