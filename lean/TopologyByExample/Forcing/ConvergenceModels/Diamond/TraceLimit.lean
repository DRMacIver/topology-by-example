/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Diamond.TraceSuccessor
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# One step towards a good condition of a limit stage

At a limit stage a good condition is the limit of conditions which consist of a good condition of an
earlier stage in the submodel, followed by the rest of a condition of the submodel. We prove that
such a condition can be extended so that it satisfies one more demand and is good on a longer
initial segment.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TraceIteration

open TransitiveModel PPointLimit PartitionTight RandomGuess

variable {M : CTM.{u}} {κ β η : ZFSet.{u}} {S : CSIterSpec M κ}
  {F N θ x q p s l c v w w' i a : ZFSet.{u}}

/-- The ordinal `η` is the supremum of the elements of the limit ordinal `β` in the submodel. -/
structure Cut (κ β η N : ZFSet.{u}) : Prop where
  index : η ∈ insert κ κ
  sub : η ⊆ β
  mem : ∀ z ∈ N, z ∈ β → z ∈ η
  cof : ∀ w ∈ η, ∃ z ∈ N, z ∈ β ∧ w ⊆ z

/-- The condition `s` settles the demand `i` for the condition `a`. -/
@[expose] def Settled (S : CSIterSpec M κ) (F η i a s : ZFSet.{u}) : Prop :=
  (∀ y ∈ (top S).P, (top S).Le y s → ¬ (top S).Le y (restrict a η)) ∨
    ∃ t ∈ (top S).P, ∃ u ∈ (top S).P, ZFSet.pair i (ZFSet.pair t u) ∈ F ∧ (top S).Le t a ∧
      (top S).Le s (restrict t η) ∧ (top S).Le s (restrict u η)

/-- The condition `s` of the stage `η` consists of a good condition of a stage `l` of the submodel
which contains `w`, and of the rest of a condition `c` of the submodel. -/
@[expose] def Shape (S : CSIterSpec M κ) (F N β η x w s : ZFSet.{u}) : Prop :=
  s ∈ (top S).P ∧ restrict s η = s ∧ ∃ l ∈ N, l ∈ β ∧ (∀ z ∈ w, z ∈ l) ∧ (∀ z ∈ x, z ∈ l) ∧
    Good S F N l (restrict s l) ∧ ∃ c ∈ N, c ∈ (top S).P ∧ (top S).Le s (restrict c η) ∧
      ∀ y ∈ (top S).P, restrict y η = y → (top S).Le (restrict y l) (restrict s l) →
        (top S).Le y (restrict c η) → (top S).Le y s

theorem definable_settled (hF : F ∈ M.carrier) (hη : η ∈ M.carrier) :
    Definable3 M.carrier (Settled S F η) := by
  have hL := definable_le (top S)
  have hP := (top S).P_mem
  unfold Settled
  zfdef [hL]

theorem definable_shape (hF : F ∈ M.carrier) (hN : N ∈ M.carrier) (hβ : β ∈ M.carrier)
    (hη : η ∈ M.carrier) (hx : x ∈ M.carrier) : Definable2 M.carrier (Shape S F N β η x) := by
  have hL := definable_le (top S)
  have hP := (top S).P_mem
  have hG := definable_good (S := S) hF hN
  unfold Shape
  zfdef [hL, hG]

/-- Extensions of settled conditions are settled. -/
theorem Settled.mono (h : Settled S F η i a s) (hv : (top S).Le v s) : Settled S F η i a v := by
  obtain h | ⟨t, ht, u, hu, h1, h2, h3, h4⟩ := h
  · exact .inl fun y hy hyv ↦ h y hy (hyv.trans hv)
  · exact .inr ⟨t, ht, u, hu, h1, h2, hv.trans h3, hv.trans h4⟩

/-- Restrictions of conditions of the submodel to `β` and to `η` agree. -/
theorem Cut.restrict_eq (hc : Cut κ β η N) (hm : Model M.carrier θ N) {t : ZFSet.{u}}
    (htN : t ∈ N) (ht : t ∈ (top S).P) : restrict t η = restrict t β := by
  have hd : dom t ⊆ N := elemSubmodel_dom_subset hm.mem hm.regular hm.omega hm.elem htN
    (hm.trans htN) ((mem_csIterP S (ZFSet.mem_insert κ κ)).mp ht).2.2.2.1
  ext z
  rw [mem_restrict, mem_restrict]
  refine and_congr_right fun hz ↦ ⟨fun ⟨a, h, b, he⟩ ↦ ⟨a, hc.sub h, b, he⟩, fun ⟨a, h, b, he⟩ ↦
    ⟨a, hc.mem a (hd (mem_dom.mpr ⟨b, he ▸ hz⟩)) h, b, he⟩⟩

/-- Conditions of the stage `x` agree with their restrictions to later stages. -/
theorem restrict_eq_self {u : ZFSet.{u}} (h : restrict u x = u) (hx : x ⊆ l) :
    restrict u l = u := by
  ext z
  refine ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
  obtain ⟨h1, a, h2, h3⟩ := mem_restrict.mp (h.symm ▸ hz)
  exact mem_restrict.mpr ⟨h1, a, hx h2, h3⟩

/-- A demand can be decided by a condition of the submodel together with a condition of the generic
filter at the stage `l`. -/
theorem exists_decided {K : Set ZFSet.{u}} (hB : Base S θ N) (hF : Demands S x N F)
    (hβ : β ∈ insert κ κ) (hβN : β ∈ N) (hc : Cut κ β η N) (hl : l ∈ insert κ κ) (hlβ : l ⊆ β)
    (hlη : l ⊆ η) (hxl : x ⊆ l) (hK : IsGeneric (P S hl) K) (hq : Good S F N l q)
    (hqK : q ∈ K) (hcN : c ∈ N) (hcP : c ∈ (top S).P) (hcK : restrict c l ∈ K)
    (hi : i ∈ ZFSet.omega) (haN : a ∈ N) (haP : a ∈ (top S).P) :
    ∃ c' ∈ N, c' ∈ (top S).P ∧ (P S hβ).Le (restrict c' β) (restrict c β) ∧ restrict c' l ∈ K ∧
      ∃ e ∈ K, ∀ s ∈ (P S hc.index).P, (top S).Le s (restrict c' η) → (top S).Le s e →
        Settled S F η i a s := by
  have hm := hB.model
  have htop := ZFSet.mem_insert κ κ
  have hβκ := sub_top S hβ
  obtain ⟨hPβ, hLβ, -⟩ := csIter_reflect_stage S hm.mem hm.regular htop hB.power
    hm.elem hB.has.carrier hB.has.order hβ hβκ hβN
  have hpr : Proj (P S hβ) (top S) β := proj_stage S hβ htop hβκ
  have hRS := resSet_in (P := P S hβ) hm ⟨hPβ, hLβ⟩ hB.has hβN
  have hne : ∃ a, a ∈ N := ⟨_, hcN⟩
  have hTP := hB.has.carrier
  have hTL := hB.has.order
  have hPβ : (P S hβ).P ∈ N := hPβ
  have hLβ : (P S hβ).le ∈ N := hLβ
  let D := ZFSet.sep (fun t ↦ ∃ b ∈ (P S hβ).P, ZFSet.pair t b ∈ resSet (P S hβ) (top S) β ∧
    ∃ d ∈ (P S hβ).P, ZFSet.pair a d ∈ resSet (P S hβ) (top S) β ∧
      (ZFSet.pair b d ∈ (P S hβ).le ∨ ∀ y ∈ (P S hβ).P, ZFSet.pair y b ∈ (P S hβ).le →
        ZFSet.pair y d ∉ (P S hβ).le)) (top S).P
  have hD : D ∈ N := sep_mem_model hm hTP (by bdef hne)
  have mD {t : ZFSet.{u}} : t ∈ D ↔ t ∈ (top S).P ∧ ((P S hβ).Le (restrict t β) (restrict a β) ∨
      ∀ y, (P S hβ).Le y (restrict t β) → ¬ (P S hβ).Le y (restrict a β)) := by
    constructor
    · intro h
      obtain ⟨h1, b, -, hb, d, -, hd, h⟩ := ZFSet.mem_sep.mp h
      obtain rfl := ((mem_resSet hpr).mp hb).2
      obtain rfl := ((mem_resSet hpr).mp hd).2
      exact ⟨h1, h.imp id fun h y hy ↦ h y hy.mem_left hy⟩
    · rintro ⟨h1, h⟩
      exact ZFSet.mem_sep.mpr ⟨h1, _, res_mem hβ h1, (mem_resSet hpr).mpr ⟨h1, rfl⟩, _,
        res_mem hβ haP, (mem_resSet hpr).mpr ⟨haP, rfl⟩, h.imp id fun h y _ hy ↦ h y hy⟩
  have hDd : (top S).IsDense D := fun t ht ↦ by
    by_cases h : ∃ y, (P S hβ).Le y (restrict t β) ∧ (P S hβ).Le y (restrict a β)
    · obtain ⟨y, h1, h2⟩ := h
      obtain ⟨g1, g2, g3, -⟩ := csIterConcat_props S hβ htop hβκ h1.mem_left ht h1
      exact ⟨_, mD.mpr ⟨g1, .inl (g2.symm ▸ h2)⟩, g3⟩
    · push Not at h
      exact ⟨t, mD.mpr ⟨ht, .inr h⟩, .refl ht⟩
  obtain ⟨t, htN, htD, htc, htK⟩ := hq.exists_dense hl hF hK hqK hD ZFSet.sep_subset hDd hcN hcP hcK
  obtain ⟨htP, ht⟩ := mD.mp htD
  have hηκ := sub_top S hc.index
  obtain ht | ht := ht
  · obtain ⟨a', ha'N, ha'a, ha't⟩ : ∃ a' ∈ N, (top S).Le a' a ∧ restrict a' β = restrict t β := by
      have htβ := hm.restrict_mem htN hβN
      obtain ⟨h1, h2, h3, -⟩ := csIterConcat_props S hβ htop hβκ ht.mem_left haP ht
      obtain ⟨b, hb, h⟩ := hm.pick (sep_mem_model hm hTP (R := fun b ↦
        ZFSet.pair b a ∈ (top S).le ∧
          ZFSet.pair b (restrict t β) ∈ resSet (P S hβ) (top S) β)
            (by generalize restrict t β = z at htβ; bdef hne))
        ⟨_, ZFSet.mem_sep.mpr ⟨h1, h3, (mem_resSet hpr).mpr ⟨h1, h2.symm⟩⟩⟩
      obtain ⟨-, h4, h5⟩ := ZFSet.mem_sep.mp h
      exact ⟨b, hb, h4, ((mem_resSet hpr).mp h5).2.symm⟩
    have ha'K : restrict a' l ∈ K := by
      rw [← restrict_restrict_of_subset hlβ, ha't, restrict_restrict_of_subset hlβ]
      exact htK
    obtain ⟨b, hb, u, hu, hbu, hba, hbK, huK⟩ := hq.exists_hit hl hF.mem hK hqK hi ha'N
      ha'a.mem_left ha'K
    refine ⟨b, (hF.entry i b u hbu).2.1, hb, ?_, hbK, _, huK, fun s hs h1 h2 ↦ .inr
      ⟨b, hb, u, hu, hbu, hba.trans ha'a, h1, ?_⟩⟩
    · have h1 := csIter_le_restrict S hβ htop hba
      rw [ha't] at h1
      exact h1.trans (csIter_le_restrict S hβ htop htc)
    · have h := (hF.entry i b u hbu).2.2.2.2
      rwa [restrict_eq_self h (hxl.trans hlη), ← restrict_eq_self h hxl]
  · refine ⟨t, htN, htP, csIter_le_restrict S hβ htop htc, htK, _, htK, fun s hs h1 _ ↦ .inl
      fun y hy hys hya ↦ ht (restrict y β) ?_ ?_⟩
    · have h2 := csIter_le_restrict S hβ htop (hys.trans h1)
      rwa [hc.restrict_eq hm htN htP, restrict_restrict_of_subset subset_rfl] at h2
    · have h2 := csIter_le_restrict S hβ htop hya
      rwa [hc.restrict_eq hm haN haP, restrict_restrict_of_subset subset_rfl] at h2

/-- The extension property of the stages below `β`. -/
@[expose] def Extendible (S : CSIterSpec M κ) (F N x k : ZFSet.{u}) (hk : k ∈ insert κ κ) : Prop :=
  k ∈ N → ∀ l (hl : l ∈ insert κ κ), l ∈ N → x ⊆ l → l ⊆ k → ∀ q p, Good S F N l q → p ∈ N →
    p ∈ (top S).P → (P S hl).Le q (restrict p l) → ∃ r, Good S F N k r ∧
      (P S hk).Le r (restrict p k) ∧ (P S hl).Le (restrict r l) q

/-- Glueing a good condition and the rest of a condition of the submodel. -/
theorem exists_shape (hc : Cut κ β η N) (hl : l ∈ insert κ κ) (hlN : l ∈ N) (hlβ : l ∈ β)
    (hxl : x ⊆ l) (hwl : w ⊆ l) (hq : Good S F N l q)
    (hcN : c ∈ N) (hcP : c ∈ (top S).P) (hqc : (P S hl).Le q (restrict c l)) :
    ∃ s, Shape S F N β η x w s ∧ restrict s l = q ∧ (P S hc.index).Le s (restrict c η) := by
  have hη := hc.index
  have hηo := csIter_isOrdinal S hη
  have hlη : l ⊆ η := hηo.isTransitive _ (hc.mem l hlN hlβ)
  have hq' : (P S hl).Le q (restrict (restrict c η) l) := by
    rwa [restrict_restrict_of_subset hlη]
  obtain ⟨h1, h2, h3, h4⟩ := csIterConcat_props S hl hη hlη hqc.mem_left (res_mem hη hcP) hq'
  obtain ⟨h5, h6⟩ := (mem_stage_iff hη).mp h1
  have hs := sub_top S hη
  refine ⟨_, ⟨h5, h6, l, hlN, hlβ, fun _ h ↦ hwl h, fun _ h ↦ hxl h, h2.symm ▸ hq, c, hcN, hcP,
    lift_le _ hs h3, fun y hy hyη hyl hyc ↦ ?_⟩, h2, h3⟩
  have hyP := (mem_stage_iff hη).mpr ⟨hy, hyη⟩
  rw [h2] at hyl
  exact lift_le _ hs (CSIter.le_concat S hl hη hlη hq'
    ((le_stage_iff hη hyP (res_mem hη hcP)).mp hyc)
    ((le_stage_iff hl (res_mem hl hy) hqc.mem_left).mp hyl))

/-- **One more demand.** -/
theorem exists_shape_step (hB : Base S θ N) (hF : Demands S x N F)
    (hβ : β ∈ insert κ κ) (hβN : β ∈ N) (hc : Cut κ β η N)
    (ih : ∀ k ∈ β, ∀ hk : k ∈ insert κ κ, Extendible S F N x k hk)
    (hw : w ∈ insert κ κ) (hs : Shape S F N β η x w s) (hv : (P S hw).Le v (restrict s w))
    (hw' : w' ∈ η) (hi : i ∈ ZFSet.omega) (haN : a ∈ N) (haP : a ∈ (top S).P) :
    ∃ s', (P S hc.index).Le s' s ∧ (P S hw).Le (restrict s' w) v ∧ Shape S F N β η x w' s' ∧
      Settled S F η i a s' := by
  have htop := ZFSet.mem_insert κ κ
  have hη := hc.index
  have hηκ := sub_top S hη
  have hβo := csIter_isOrdinal S hβ
  obtain ⟨hsP, hsη, l, hlN, hlβ, hwl, hxl, hgood, c, hcN, hcP, hsc, htail⟩ := hs
  have hwl : w ⊆ l := fun z hz ↦ hwl z hz
  have hxl : x ⊆ l := fun z hz ↦ hxl z hz
  have hsηP := (mem_stage_iff hη).mpr ⟨hsP, hsη⟩
  have hl : l ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ hlβ)
  have hlβ' : l ⊆ β := hβo.isTransitive _ hlβ
  have hlη : l ⊆ η := (csIter_isOrdinal S hη).isTransitive _ (hc.mem l hlN hlβ)
  obtain ⟨h1, h2, h3, h4⟩ := csIterConcat_props S hw hl hwl hv.mem_left (res_mem hl hsP)
    (by rwa [restrict_restrict_of_subset hwl])
  have hg := hgood.mono hl h3
  obtain ⟨K, hK, hgK⟩ := exists_generic M _ h1
  have hcl := csIter_le_restrict S hl htop hsc
  rw [restrict_restrict_of_subset hlη] at hcl
  have hcK := hK.upward hgK hcl.mem_right (h3.trans hcl)
  obtain ⟨c', hc'N, hc'P, hc'c, hc'K, e, he, hset⟩ := exists_decided hB hF hβ hβN hc hl hlβ' hlη
    hxl hK hg hgK hcN hcP hcK hi haN haP
  obtain ⟨g₁, hg₁, h5, h6⟩ := hK.directed hgK hc'K
  obtain ⟨g, hgK', h7, h8⟩ := hK.directed hg₁ he
  -- A longer initial segment.
  obtain ⟨z, hzN, hzβ, hwz⟩ := hc.cof w' hw'
  obtain ⟨l', hl'N, hl'β, hll', hwl'⟩ : ∃ l' ∈ N, l' ∈ β ∧ l ⊆ l' ∧ w' ⊆ l' := by
    rcases ZFSet.IsOrdinal.subset_total (hβo.mem hlβ) (hβo.mem hzβ) with h | h
    · exact ⟨z, hzN, hzβ, h, hwz⟩
    · exact ⟨l, hlN, hlβ, subset_rfl, hwz.trans h⟩
  have hl' : l' ∈ insert κ κ := ZFSet.mem_insert_of_mem κ (csIter_subset_kappa S hβ hl'β)
  have hl'η : l' ⊆ η := (csIter_isOrdinal S hη).isTransitive _ (hc.mem l' hl'N hl'β)
  obtain ⟨r, hr, hrc, hrg⟩ := ih l' hl'β hl' hl'N l hl hlN hxl hll' g c'
    (hg.mono hl (h7.trans h5)) hc'N hc'P (h7.trans h6)
  obtain ⟨s', hs', hs'l, hs'c⟩ := exists_shape (w := w') hc hl' hl'N hl'β (hxl.trans hll')
    hwl' hr hc'N hc'P hrc
  have hs'g : (P S hl).Le (restrict s' l) g := by
    rwa [← restrict_restrict_of_subset hll', hs'l]
  have hcc : (P S hη).Le (restrict c' η) (restrict c η) := by
    have := csIter_le_restrict S hη hβ hc'c
    rwa [restrict_restrict_of_subset hc.sub, restrict_restrict_of_subset hc.sub] at this
  have hs'P := hs'c.mem_left
  obtain ⟨h9, h10⟩ := (mem_stage_iff hη).mp hs'P
  refine ⟨s', (le_stage_iff hη hs'P hsηP).mp (htail s' h9 h10 (lift_le _ (sub_top S hl)
    (hs'g.trans (h7.trans (h5.trans h3)))) (lift_le _ hηκ (hs'c.trans hcc))), ?_, hs',
      hset s' hs'P (lift_le _ hηκ hs'c) ?_⟩
  · have := csIter_le_restrict S hw hl (hs'g.trans (h7.trans h5))
    rwa [restrict_restrict_of_subset hwl, h2] at this
  · exact (csIter_le_restrict_self S hl htop (sub_top S hl) h9).trans
      (lift_le _ (sub_top S hl) (hs'g.trans h8))

end TopologyByExample.Forcing.TraceIteration
