/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.Limit
public import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PPoint.LimitMaster
import TopologyByExample.Forcing.Unpredictable.Relation
import TopologyByExample.Forcing.Unpredictable.Translate
import TopologyByExample.Forcing.Unpredictable.Trace
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Conditions which make the twin follow a generic filter on a submodel

Let `K` be a countable elementary submodel and `c` a stage of a countable support iteration. We
study the conditions `q` of the stage `c` such that the twin of a generic filter containing `q`
contains all the conditions of `K` which the filter contains. If `q` is also generic for `K`, then
the filter and its twin contain the same conditions of `K`.

The pairs `(c, q)` of this kind form a set of the ground model. At a limit stage `c ∈ K` a
condition has the property if its restrictions to cofinally many stages of `K` below `c` have it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b c e d x γ θ K q p : ZFSet.{u}}
  {hb : b ∈ insert κ κ} {hc : c ∈ insert κ κ} {hx : x ∈ insert κ κ} {F : Flip (P S hx)}
  {A A' : Set ZFSet.{u}}

/-- The twin of a generic filter which contains `q` contains the conditions of `K` in the
filter. -/
@[expose] def Follows (S : CSIterSpec M κ) (hx : x ∈ insert κ κ) (F : Flip (P S hx))
    (hc : c ∈ insert κ κ) (K q : ZFSet.{u}) : Prop :=
  ∀ A A', Twin S hx F hc A A' → q ∈ A → ∀ p ∈ K, p ∈ A → p ∈ A'

/-- If the condition is generic for the submodel, the filter and its twin contain the same
conditions of the submodel. -/
theorem Follows.iff (h : Follows S hx F hc K q) (H : Model M.carrier θ K) (hP : (P S hc).P ∈ K)
    (hL : (P S hc).le ∈ K) (hg : IsNGenericIn M.carrier (P S hc) K q) (hA : Twin S hx F hc A A')
    (hq : q ∈ A) (hp : p ∈ K) (hpP : p ∈ (P S hc).P) : p ∈ A ↔ p ∈ A' := by
  have := M.model
  refine ⟨h A A' hA hq p hp, fun hpA ↦ ?_⟩
  let D := ZFSet.sep (fun b ↦ ZFSet.pair b p ∈ (P S hc).le ∨ ∀ c' ∈ (P S hc).P,
    ZFSet.pair c' b ∈ (P S hc).le → ZFSet.pair c' p ∉ (P S hc).le) (P S hc).P
  have hD : D ∈ K := by
    refine elemSubmodel_sep_mem_of_pureDelta0 H.mem H.regular H.omega H.elem hP
      ((PureDelta0.pair_mem 0 1 2).or (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 3).imp
        (PureDelta0.pair_mem 0 2 3).not))) [p, (P S hc).le, (P S hc).P] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl) <;> assumption
  have hd : (P S hc).IsDense D := by
    intro b hb
    by_cases he : ∃ c' ∈ (P S hc).P, (P S hc).Le c' b ∧ (P S hc).Le c' p
    · obtain ⟨c', hc', hcb, hca⟩ := he
      exact ⟨c', ZFSet.mem_sep.mpr ⟨hc', .inl hca⟩, hcb⟩
    · exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, .inr fun c' hc' h₁ h₂ ↦ he ⟨c', hc', h₁, h₂⟩⟩, .refl hb⟩
  obtain ⟨d, hdD, hdK, hdA⟩ := meets_of_condition H hA.left hq hg hD ZFSet.sep_subset hd
  rcases (ZFSet.mem_sep.mp hdD).2 with hdp | hdp
  · exact hA.left.upward hdA hpP hdp
  · obtain ⟨r, hr, h1, h2⟩ := hA.right.directed (h A A' hA hq d hdK hdA) hpA
    exact (hdp r (hA.right.subset hr) h1 h2).elim

/-- **The set of conditions which the twins follow.** -/
theorem exists_follows_set (hI : Invariant S x) (hx : x ∈ insert κ κ) (F : Flip (P S hx))
    (hb : b ∈ insert κ κ) (hxb : x ⊆ b) (hK : K ∈ M.carrier) :
    ∃ W ∈ M.carrier, ∀ c (hc : c ∈ insert κ κ) q, ZFSet.pair c q ∈ W ↔
      c ∈ b ∧ x ⊆ c ∧ q ∈ (P S hc).P ∧ Follows S hx F hc K q := by
  obtain ⟨E, hE, hEs⟩ := exists_twin_relation (S := S) (hx := hx) (F := F) (hb := hb) hxb
    fun c hc _ hxc ↦ exists_twin hI hx F c hc hxc
  have hPb := (P S hb).P_mem
  have hle := (P S hb).le_mem
  have hbM := csIter_mem_M S hb
  have hxM := csIter_mem_M S hx
  have h0 := empty_mem_namesOf (S := S) (hb := hb)
  let R (c q : ZFSet.{u}) : Prop := x ⊆ c ∧ restrict q c = q ∧ ∀ v ∈ K, v ∈ (P S hb).P →
    restrict v c = v → ∀ p ∈ (P S hb).P, ZFSet.pair p q ∈ (P S hb).le →
      ZFSet.pair p v ∈ (P S hb).le →
        ZFSet.pair p (ZFSet.pair (ZFSet.pair c v) (ZFSet.pair ∅ ∅)) ∈ E
  have hR : Definable2 M.carrier R := by zfdef
  refine ⟨ZFSet.pairSep R b (P S hb).P, pairSep_mem hR hbM hPb, fun c hc q ↦ ?_⟩
  have hiff (hcb : c ∈ b) : ZFSet.pair c q ∈ ZFSet.pairSep R b (P S hb).P ↔
      q ∈ (P S hb).P ∧ R c q := by
    constructor
    · intro h
      obtain ⟨c', -, q', hq, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hq, h⟩
    · exact fun ⟨hq, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨c, hcb, q, hq, rfl, h⟩
  by_cases hcb : c ∈ b
  swap
  · refine ⟨fun h ↦ ?_, fun h ↦ (hcb h.1).elim⟩
    obtain ⟨c', hc', q', -, he, -⟩ := ZFSet.mem_pairSep.mp h
    exact (hcb ((ZFSet.pair_inj.mp he).1 ▸ hc')).elim
  have hcb' := (csIter_isOrdinal S hb).isTransitive c hcb
  rw [hiff hcb]
  constructor
  · rintro ⟨hq, hxc, hqc, h⟩
    have hqP : q ∈ (P S hc).P := hqc ▸ res_mem hc hq
    refine ⟨hcb, hxc, hqP, fun A A' hA hqA v hvK hvA ↦ ?_⟩
    obtain ⟨L, hL, hqL, rfl⟩ := exists_generic_extending hcb' hA.left hq (hqc.symm ▸ hqA)
    obtain ⟨p, hp, hpq, hpv⟩ := hL.directed hqL hvA.2
    have hpE := h v hvK (hL.subset hvA.2) (res_self hvA.1) p (hL.subset hp) hpq hpv
    exact (inTwin_iff hxc hA).mp
      (((hEs c hc hcb hxc v hvA.1 ∅ h0 ∅ h0).1 p).mp hpE |>.2 L hL hp)
  · rintro ⟨-, hxc, hqP, h⟩
    refine ⟨mem_mono hb hcb' hqP, hxc, res_self hqP, fun v hvK hv hvc p hp hpq hpv ↦ ?_⟩
    have hvP : v ∈ (P S hc).P := hvc ▸ res_mem hc hv
    refine ((hEs c hc hcb hxc v hvP ∅ h0 ∅ h0).1 p).mpr ⟨hp, fun L hL hpL ↦ ?_⟩
    obtain ⟨A', hA'⟩ := exists_twin hI hx F c hc hxc _ (upTo_generic hc hcb' hL)
    refine (inTwin_iff hxc hA').mpr (h _ _ hA' ⟨hqP, ?_⟩ v hvK ⟨hvP, ?_⟩)
    · exact hL.upward hpL (mem_mono hb hcb' hqP) hpq
    · exact hL.upward hpL hv hpv

/-- **The limit step.** -/
theorem follows_limit (H : Model M.carrier θ K)
    (hI : Invariant S x)
    {r : ZFSet.{u}} (hr : ∀ γ ∈ K, γ ∈ b → ∃ β ∈ K, β ∈ b ∧ γ ∈ β ∧ x ⊆ β ∧
      ∀ hβ : β ∈ insert κ κ, Follows S hx F hβ K (restrict r β)) :
    Follows S hx F hb K r := by
  have := M.model
  intro A A' hA hrA p hpK hpA
  have hbo := csIter_isOrdinal S hb
  have hpP := hA.left.subset hpA
  have hpS := (mem_csIterP S hb).mp hpP
  have hpM := H.trans hpK
  let δ := ZFSet.sUnion (K ∩ b)
  have hbi {c : ZFSet.{u}} (hc : c ∈ b) : c ∈ insert κ κ :=
    ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hb hc)
  have hδb : δ ⊆ b := fun z hz ↦ by
    obtain ⟨c, hc, hzc⟩ := ZFSet.mem_sUnion.mp hz
    exact hbo.isTransitive c (ZFSet.mem_inter.mp hc).2 hzc
  have hδo : δ.IsOrdinal := isOrdinal_sUnion fun c hc ↦ hbo.mem (ZFSet.mem_inter.mp hc).2
  have hδi : δ ∈ insert κ κ := by
    have hi : (insert κ κ : ZFSet.{u}).IsOrdinal := ZFSet.isOrdinal_succ S.κ_ord
    rcases ZFSet.IsOrdinal.mem_trichotomous hδo hbo with h | h | h
    · exact hbi h
    · exact h ▸ hb
    · exact (ZFSet.mem_irrefl b (hδb h)).elim
  -- Each stage below `δ` lies below a good stage of the submodel.
  have hgood {c : ZFSet.{u}} (hc : c ∈ δ) : ∃ β ∈ K, β ∈ b ∧ c ∈ β ∧ β ∈ δ ∧ x ⊆ β ∧
      ∀ hβ : β ∈ insert κ κ, Follows S hx F hβ K (restrict r β) := by
    obtain ⟨ξ, hξ, hcξ⟩ := ZFSet.mem_sUnion.mp hc
    obtain ⟨hξK, hξb⟩ := ZFSet.mem_inter.mp hξ
    obtain ⟨β, hβK, hβb, hξβ, hxβ, h⟩ := hr ξ hξK hξb
    obtain ⟨β', hβ'K, hβ'b, hββ', -⟩ := hr β hβK hβb
    exact ⟨β, hβK, hβb, (hbo.mem hβb).isTransitive ξ hξβ hcξ,
      ZFSet.mem_sUnion.mpr ⟨β', ZFSet.mem_inter.mpr ⟨hβ'K, hβ'b⟩, hββ'⟩, hxβ, h⟩
  have hδl : ∀ c ∈ δ, insert c c ∈ δ := fun c hc ↦ by
    obtain ⟨β, hβK, hβb, hcβ, hβδ, -⟩ := hgood hc
    have hco := hδo.mem hc
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ hco) (hδo.mem hβδ)
      with h | h | h
    · exact hδo.isTransitive β hβδ h
    · exact h ▸ hβδ
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact (ZFSet.mem_irrefl _ hcβ).elim
      · exact (ZFSet.mem_irrefl _ (hco.isTransitive β h hcβ)).elim
  have hdom : dom p ⊆ δ := fun z hz ↦ by
    have hs := elemSubmodel_dom_subset H.mem H.regular H.omega H.elem hpK hpM hpS.2.2.2.1
    obtain ⟨β, hβK, hβb, hzβ, -⟩ := hr z (hs hz) (hpS.2.2.1 hz)
    exact ZFSet.mem_sUnion.mpr ⟨β, ZFSet.mem_inter.mpr ⟨hβK, hβb⟩, hzβ⟩
  have hpδ : restrict p δ = p := CSIter.restrict_self hpS.2.1 hdom
  have hpPδ : p ∈ (P S hδi).P := hpδ ▸ res_mem hδi hpP
  refine (mem_of_restrict hδi hδl (upTo_generic hδi hδb hA.right) hpPδ fun c hc ↦ ?_).2
  obtain ⟨β, hβK, hβb, hcβ, hβδ, hxβ, h⟩ := hgood hc
  have hβi := hbi hβb
  have hβb' := hbo.isTransitive β hβb
  have hcβ' := (hbo.mem hβb).isTransitive c hcβ
  have hci := hbi (hδb hc)
  obtain ⟨B, hB⟩ := exists_twin hI hx F β hβi hxβ _ (upTo_generic hβi hβb' hA.left)
  obtain rfl := hA.restrict_eq hxβ hβb' hB
  have hpβK : restrict p β ∈ K := H.restrict_mem hpK hβK
  have h1 := h hβi _ _ hB (restrict_mem_generic hβi hβb' hA.left hrA) _ hpβK
    (restrict_mem_generic hβi hβb' hA.left hpA)
  have h2 := restrict_mem_generic hci (hcβ'.trans hβb') hA.right h1.2
  rw [restrict_restrict_of_subset hcβ'] at h2
  exact ⟨mem_mono hδi (hδo.isTransitive c hc) h2.1, h2.2⟩

end TopologyByExample.Forcing.Unpredictable
