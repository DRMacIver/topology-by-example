/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Quotient
import all TopologyByExample.Forcing.PartitionTight.Tail
import TopologyByExample.Forcing.PPoint.LimitOrder
import TopologyByExample.Forcing.NoNewReals.NameChain

/-!
# Generic sets at a successor stage

A generic set for an initial stage and a generic set for the next iterand give a generic set for the
successor stage. If the submodel stays good after both extensions, then the names of sequences for
the successor stage are avoided and caught in the generic set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight
open LaverHitting.Successor (stage steps insert_le)

variable {M : CTM.{u}} {κ γ r r' x y Y θ : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K H : Set ZFSet.{u}}

/-- The conditions whose restriction lies in `K` and whose last value, if there is one, lies in
`H`. -/
@[expose] def join (S : CSIterSpec M κ) (hs : insert γ γ ∈ insert κ κ) (K H : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  {r | r ∈ (P S hs).P ∧ restrict r γ ∈ K ∧ (γ ∈ dom r → val K (apply r γ) ∈ H)}

/-- Every condition of the iterand is the last value of a condition with restriction below a given
condition of the generic set. -/
theorem exists_realize (hs : insert γ γ ∈ insert κ κ) (hK : IsGeneric (stage S hγ) K) (hx : x ∈ K)
    (hy : y ∈ ((csIterStageQ M S hγ).eval hK).P) : ∃ r ∈ (P S hs).P, γ ∈ dom r ∧
      restrict r γ ∈ K ∧ (stage S hγ).Le (restrict r γ) x ∧ val K (apply r γ) = y := by
  obtain ⟨b, hb, hbx, σ, hσ, h⟩ := realize hK hx hy
  obtain ⟨h1, h2, h3⟩ := csIter_succ_insert S hγ hs hσ
  exact ⟨_, h1, mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩, h2.symm ▸ hb, h2.symm ▸ hbx, by rw [h3, h]⟩

variable (hK : IsGeneric (stage S hγ) K) (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H)

include hH

/-- Below each condition in the joint set there is one with a last value. -/
theorem exists_active (hr : r ∈ join S hs K H) :
    ∃ v ∈ join S hs K H, (P S hs).Le v r ∧ γ ∈ dom v := by
  by_cases hd : γ ∈ dom r
  · exact ⟨r, hr, (P S hs).le_refl r hr.1, hd⟩
  · obtain ⟨v, hv, hdv, hvK, hle, he⟩ := exists_realize hs hK hr.2.1 (hH.subset hH.one_mem)
    refine ⟨v, ⟨hv, hvK, fun _ ↦ he ▸ hH.one_mem⟩,
      le_of_tail (hk := ZFSet.mem_insert_of_mem κ hγ) hv hr.1 hle ?_, hdv⟩
    intro δ hδ hn hδd
    obtain rfl := (ZFSet.mem_insert_iff.mp hδ).resolve_right hn
    exact (hd hδd).elim

/-- **The joint set is generic.** -/
theorem join_isGeneric (hY : IsLast S hγ hs Y) (hYM : Y ∈ M.carrier) :
    IsGeneric (P S hs) (join S hs K H) := by
  have hi := ZFSet.mem_insert_of_mem κ hγ
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  refine ⟨⟨fun r hr ↦ hr.1, ⟨(P S hs).one_mem_P, ?_, fun h ↦ ?_⟩, fun r r' hr hr' hle ↦ ?_,
    fun r r' hr hr' ↦ ?_⟩, fun D hD hd ↦ ?_⟩
  · have h : restrict (P S hs).one γ = (stage S hγ).one :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
    exact (congrArg (· ∈ K) h).mpr hK.one_mem
  · obtain ⟨v, hv⟩ := mem_dom.mp h
    exact (ZFSet.notMem_empty _ hv).elim
  · have h1 := csIter_le_restrict S hi hs hle
    refine ⟨hr', hK.upward hr.2.1 h1.mem_right h1, fun hd ↦ ?_⟩
    obtain ⟨h2, h3⟩ := last_le hK hle hd hr.2.1
    exact hH.upward (hr.2.2 h2) h3.mem_right h3
  · obtain ⟨r₁, h1, h2, hd₁⟩ := exists_active hK hH hr
    obtain ⟨r₂, h3, h4, hd₂⟩ := exists_active hK hH hr'
    obtain ⟨y, hy, hy₁, hy₂⟩ := hH.directed (h1.2.2 hd₁) (h3.2.2 hd₂)
    obtain ⟨r₃, h5, hd₃, h6, -, rfl⟩ := exists_realize hs hK hK.one_mem (hH.subset hy)
    obtain ⟨v, h7, -, hdv, hvK, -, hv⟩ := exists_common hK h1.1 hd₁ h1.2.1 h5 hd₃ h6 hK.one_mem hy₁
    obtain ⟨v', h8, h9, hdv', hvK', -, hv'⟩ := exists_common hK h3.1 hd₂ h3.2.1 h7.mem_left hdv hvK
      hK.one_mem (by rw [hv]; exact hy₂)
    exact ⟨v', ⟨h8.mem_left, hvK', fun _ ↦ by rw [hv', hv]; exact hy⟩, (h9.trans h7).trans h2,
      h8.trans h4⟩
  · have hP := (P S hs).P_mem
    have hγM := csIter_mem_M S hi
    have hYK : val K Y ∈ (M.extend _ hK).carrier := ⟨Y, hYM, hY.name, rfl⟩
    have hDK : D ∈ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem hD
    have hQK := ((csIterStageQ M S hγ).eval hK).P_mem
    let E := ZFSet.sep (fun y ↦ ∃ r ∈ D, ZFSet.pair y r ∈ val K Y)
      ((csIterStageQ M S hγ).eval hK).P
    have hE : E ∈ (M.extend _ hK).carrier := sep_mem_of_definable (by zfdef) hQK
    obtain ⟨y, hy, hyE⟩ := hH.meets_dense E hE fun y hy ↦ by
      obtain ⟨r₁, h1, hd₁, h2, -, rfl⟩ := exists_realize hs hK hK.one_mem hy
      have hle := definable_le (P S hs)
      have hrM := trans hP h1
      obtain ⟨_, hu, ⟨r, hrD, hr, rfl⟩, -⟩ := hK.meets_definable_denseBelow h2
        (Q := fun u ↦ ∃ r ∈ D, (P S hs).Le r r₁ ∧ u = restrict r γ) (by zfdef [hle])
        fun c _ hc ↦ by
          obtain ⟨r₂, h3, rfl⟩ := (proj_stage S hi hs hγs).glue h1 hc
          obtain ⟨r, hr, h4⟩ := hd r₂ h3.mem_left
          have h5 := csIter_le_restrict S hi hs h4
          exact ⟨_, h5.mem_left, h5, r, hr, h4.trans h3, rfl⟩
      obtain ⟨h3, h4⟩ := last_le hK hr hd₁ hu
      exact ⟨_, ZFSet.mem_sep.mpr ⟨h4.mem_left, r, hrD,
        (hY.mem_iff hK).mpr ⟨hr.mem_left, h3, hu, rfl⟩⟩, h4⟩
    obtain ⟨-, r, hrD, hr⟩ := ZFSet.mem_sep.mp hyE
    obtain ⟨h1, h2, h3, rfl⟩ := (hY.mem_iff hK).mp hr
    exact ⟨r, ⟨h1, h3, fun _ ↦ hy⟩, hrD⟩

end TopologyByExample.Forcing.RandomGuess
