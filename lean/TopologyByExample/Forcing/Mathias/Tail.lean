/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.ExtractTable
public import TopologyByExample.Forcing.Laver.TailValues
public import TopologyByExample.Forcing.TreeIteration.Extract
public import TopologyByExample.Forcing.TreeIteration.Local
public import TopologyByExample.Forcing.TreeIteration.Prefix
public import TopologyByExample.Forcing.TreeIteration.Schedule
import TopologyByExample.Forcing.Proper.LaverSlalomFinite

/-!
# The Laver property of tree iterations over their initial segments

Every real of the final extension which is bounded by a real of an intermediate extension is
captured by a slalom of the intermediate extension. The widths of the slalom are given by a real of
the ground model. The argument is that for the iteration of Laver forcing, and uses only the
fusion orders of the iterands.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreeLocalization

open TransitiveModel TreeIterLocal TailLocalization

variable [TreeIteration.{u}]

/-- The full iteration. -/
abbrev treeIterPoset (N : CTM.{u}) : ForcingPoset N.carrier :=
  csIterPoset N (TreeIteration.spec N) (ZFSet.mem_insert _ _)

/-- The restriction of a filter to an initial segment of the iteration. -/
abbrev stageGeneric (N : CTM.{u}) {δ : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In N.carrier) (aleph2In N.carrier)) (G : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  {p | p ∈ (csIterPoset N (TreeIteration.spec N) hδ).P ∧ p ∈ G}

/-- The restriction of a generic filter to an initial segment is generic. -/
theorem stageGeneric_isGeneric (N : CTM.{u}) {δ : ZFSet.{u}}
    (hδ : δ ∈ insert (aleph2In N.carrier) (aleph2In N.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (treeIterPoset N) G) :
    IsGeneric (csIterPoset N (TreeIteration.spec N) hδ) (stageGeneric N hδ G) :=
  csIter_generic_restrict (TreeIteration.spec N) hδ (ZFSet.mem_insert _ _)
    (csIter_subset_kappa (TreeIteration.spec N) hδ) hG

section
open TreeIterLocal

/-- A finite list in the ground model suffices at one coordinate. Its length
bound is independent of the bound on the value of the name. -/
theorem narrow (N : CTM.{u}) {p τ m : ZFSet.{u}} (hp : p ∈ (treeIterPoset N).P)
    (ht : τ ∈ N.carrier) (n : ℕ) (hm : m ∈ ZFSet.omega)
    (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p) :
    ∃ q, (treeIterPoset N).Le q p ∧
      (∀ ξ (hξ : ξ ∈ aleph2In N.carrier), ξ ∈ F → TreeIterKeep N hξ (zfNat n) q p) ∧
      ∃ A ∈ N.carrier, A ⊆ insert m m ∧
        HasInjectionIn N.carrier A (zfNat (TreeIteration.width n ^ F.card)) ∧
        Small (treeIterPoset N) τ (zfNat n) m A q := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hm
  let P := treeIterPoset N
  let c (i : Fin (j + 1)) := zfNat.{u} i.val
  let D (i : Fin (j + 1)) := ZFSet.sep (Colour P τ (zfNat n) (zfNat j) (c i)) P.P
  have hw : ZFSet.omega.{u} ∈ N.carrier := TransitiveModel.omega_mem
  have hnat (k) := TransitiveModel.trans hw (zfNat_mem_omega k)
  have hD (i) : D i ∈ N.carrier :=
    TransitiveModel.sep_mem_of_definable (P := Colour P τ (zfNat n) (zfNat j) (c i))
      ((((colour_def P ht).spec (hnat n)).spec
      (hnat j)).spec (hnat i.val)) P.P_mem
  have hd : IsPredenseBelow P (colours D) p := by
    intro u hu
    by_cases h : Excludes P τ (zfNat n) (zfNat j) u
    · exact ⟨u, mem_colours.mpr ⟨0, ZFSet.mem_sep.mpr ⟨hu.mem_left, Or.inr h⟩⟩,
        .of_le (.refl hu.mem_left)⟩
    unfold Excludes at h
    obtain ⟨v, hv, hvu, a, ha, haj, ha'⟩ := not_not.mp h
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp ha
    let k : Fin (j + 1) := ⟨i, Nat.lt_succ_of_le (zfNat_subset_iff.mp haj)⟩
    exact ⟨v, mem_colours.mpr ⟨k, ZFSet.mem_sep.mpr ⟨hv, Or.inl ha'⟩⟩,
      v, hv, hvu, .refl hv⟩
  obtain ⟨q, hq, hk, f, hf⟩ := treeIter_keep_predense N (ZFSet.mem_insert _ _) hp n F hF D hD hd
  have hcf (i) : (c ∘ f) i ∈ N.carrier := hnat (f i).val
  refine ⟨q, hq, hk, ZFSet.range (c ∘ f), TransitiveModel.finite_range_mem hcf,
    ?_, hasInjectionIn_fin_range hcf, ?_⟩
  · intro a ha
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp ha
    exact zfNat_mem_iff.mpr (f i).isLt
  intro u _ hu
  obtain ⟨v, hv, r, hr, hru, hrv⟩ := hf u hu
  obtain ⟨i, hi⟩ := mem_colours.mp hv
  exact ⟨r, hr, hru, _, ZFSet.mem_range_self (f := c ∘ f) i,
    Colour.mono (ZFSet.mem_sep.mp hi).2 hrv⟩

end

section
variable (N : CTM.{u}) {δ : ZFSet.{u}}
  (hδ : δ ∈ insert (aleph2In N.carrier) (aleph2In N.carrier))
  (σ τ : ZFSet.{u})

/-- No extension can give a natural number as the value of the earlier name. -/
def Silent (n s : ZFSet.{u}) : Prop :=
  let Q := csIterPoset N (TreeIteration.spec N) hδ
  ¬ ∃ r ∈ Q.P, Q.Le r s ∧ ∃ m ∈ ZFSet.omega, Value Q σ n m r

/-- The earlier condition decides a bound, and the later condition restricts
the possible values within that bound to a small set in the ground model. -/
def ListAt (n b s u A : ZFSet.{u}) : Prop :=
  ∃ m ∈ ZFSet.omega, Value (csIterPoset N (TreeIteration.spec N) hδ) σ n m s ∧
    A ⊆ insert m m ∧ HasInjectionIn N.carrier A b ∧ Small (treeIterPoset N) τ n m A u

/-- A successful condition for a single coordinate and prescribed width. -/
def Success (n b u : ZFSet.{u}) : Prop :=
  Silent N hδ σ n (restrict u δ) ∨ ∃ A ∈ N.carrier,
    ListAt N hδ σ τ n b (restrict u δ) u A

variable {σ τ}

/-- The property `Silent` is definable. -/
theorem silent_def (hs : σ ∈ N.carrier) : Definable2 N.carrier (Silent N hδ σ) := by
  let Q := csIterPoset N (TreeIteration.spec N) hδ
  have h := N.model.trans
  have hw : ZFSet.omega.{u} ∈ N.carrier := TransitiveModel.omega_mem
  exact (DefinablePred.bex_const h Q.P_mem ((Q.delta0_le 0 2).toDefinable.and
    (DefinablePred.bex_const h hw
      ((value_def Q hs).reindex fun | 0 => 2 | 1 => 0 | _ => 1)))).not

/-- The relation `ListAt` is definable. -/
theorem listAt_def (hs : σ ∈ N.carrier) (ht : τ ∈ N.carrier) : DefinablePred N.carrier
    (fun ρ ↦ ListAt N hδ σ τ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have h := N.model.trans
  have he := TransitiveModel.nonempty (M := N.carrier)
  have hw : ZFSet.omega.{u} ∈ N.carrier := TransitiveModel.omega_mem
  have hsub : DefinablePred N.carrier (fun ρ ↦ ρ 5 ⊆ insert (ρ 0) (ρ 0)) := by
    refine (DefinablePred.ball h 5 ((Delta0Pred.eq he 0 1).toDefinable.or
      (Delta0Pred.mem he 0 1).toDefinable)).of_iff fun ρ _ ↦ ?_
    exact ⟨fun hh _ ha ↦ ZFSet.mem_insert_iff.mpr (hh _ ha),
      fun hh _ ha ↦ ZFSet.mem_insert_iff.mp (hh ha)⟩
  exact DefinablePred.bex_const h hw
    (((value_def (csIterPoset N (TreeIteration.spec N) hδ) hs).reindex
      fun | 0 => 1 | 1 => 0 | _ => 3).and (hsub.and
        ((DefinablePred.ex (Delta0Pred.isInjection h he 6 3 0).toDefinable).and
          ((small_def (treeIterPoset N) ht).reindex
            fun | 0 => 1 | 1 => 0 | 2 => 5 | _ => 4))))

/-- The property `Success` is definable. -/
theorem success_def (hs : σ ∈ N.carrier) (ht : τ ∈ N.carrier) :
    Definable3 N.carrier (Success N hδ σ τ) := by
  have hδM := csIter_mem_M (TreeIteration.spec N) hδ
  have h := (DefinablePred.ex
    ((Delta0Pred.isRestrict N.model.trans TransitiveModel.nonempty 4 1 0).toDefinable.and
      (((silent_def N hδ hs).reindex fun | 0 => 2 | _ => 0).or
        (DefinablePred.ex ((listAt_def N hδ hs ht).reindex
          fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 5 | _ => 0))))).spec hδM
  refine h.of_iff fun ρ hρ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine ⟨?_, fun h ↦ ⟨_, restrict_mem (hρ 2) hδM, rfl, h⟩⟩
  rintro ⟨_, _, rfl, h⟩
  exact h

variable {N hδ} {n b u v : ZFSet.{u}}

/-- Stronger conditions remain successful. -/
theorem Success.mono (h : Success N hδ σ τ n b u) (hle : (treeIterPoset N).Le v u) :
    Success N hδ σ τ n b v := by
  have hr := csIter_le_restrict (TreeIteration.spec N) hδ (ZFSet.mem_insert _ _) hle
  rcases h with h | ⟨A, ha, m, hm, hv, hs, hi, hl⟩
  · left
    rintro ⟨s, hs, hsq, hsm⟩
    exact h ⟨s, hs, hsq.trans hr, hsm⟩
  exact Or.inr ⟨A, ha, m, hm, hv.mono hr, hs, hi, hl.mono hle⟩

end

section
variable (N : CTM.{u}) {δ : ZFSet.{u}}
  (hδ : δ ∈ insert (aleph2In N.carrier) (aleph2In N.carrier))
  {σ τ p : ZFSet.{u}}

private theorem step (σ : ZFSet.{u}) (ht : τ ∈ N.carrier) (n : ℕ)
    (hp : p ∈ (treeIterPoset N).P) (L : Finset ZFSet.{u})
    (hL : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ δ)
    (r : ZFSet.{u}) (hr : (csIterPoset N (TreeIteration.spec N) hδ).Le r (restrict p δ)) :
    ∃ u, (treeIterPoset N).Le u p ∧
      (csIterPoset N (TreeIteration.spec N) hδ).Le (restrict u δ) r ∧
      Success N hδ σ τ (zfNat n) (zfNat (TreeIteration.width n ^ L.card)) u ∧
      ∀ ξ (hξ : ξ ∈ aleph2In N.carrier), ξ ∈ L → TreeIterKeep N hξ (zfNat n) u p := by
  let S := TreeIteration.spec N
  let Q := csIterPoset N S hδ
  have hβ : aleph2In N.carrier ∈ insert (aleph2In N.carrier) (aleph2In N.carrier) :=
    ZFSet.mem_insert _ _
  have he : ∃ s, Q.Le s r ∧ ∃ m ∈ ZFSet.omega,
      Silent N hδ σ (zfNat n) r ∨ Value Q σ (zfNat n) m s := by
    by_cases h : Silent N hδ σ (zfNat n) r
    · exact ⟨r, .refl hr.mem_left, _, zfNat_mem_omega 0, Or.inl h⟩
    unfold Silent at h
    dsimp only at h
    obtain ⟨s, -, hs, m, hm, hd⟩ := not_not.mp h
    exact ⟨s, hs, m, hm, Or.inr hd⟩
  obtain ⟨s, hs, m, hm, hdec⟩ := he
  obtain ⟨hv, hres, hvp, _⟩ := csIterConcat_props S hδ hβ (csIter_subset_kappa S hδ)
    hs.mem_left hp (hs.trans hr)
  have hdom := ((csIterPoset_le_iff S hβ).mp hvp).2.2.1
  obtain ⟨u, hu, hk, A, ha, hsub, hi, hl⟩ :=
    narrow N hv ht n hm L fun ξ hξ ↦ hdom (hL ξ hξ).1
  have hur := csIter_le_restrict S hδ hβ hu
  rw [hres] at hur
  refine ⟨u, hu.trans hvp, hur.trans hs, ?_, (TreeIterPrefix.protect_concat
    ((mem_csIterP S hβ).mp hp).2.1 ((mem_csIterP S hβ).mp hv).2.1 hL).mp hk⟩
  rcases hdec with hd | hd
  · left
    rintro ⟨v, hv', hvu, hx⟩
    exact hd ⟨v, hv', hvu.trans (hur.trans hs), hx⟩
  exact Or.inr ⟨A, ha, m, hm, hd.mono hur, hsub, hi, hl⟩

/-- At one coordinate the finite list can depend on the initial generic, with a
width fixed before that generic is chosen. -/
theorem dense (hs : σ ∈ N.carrier) (ht : τ ∈ N.carrier) (n : ℕ)
    (hp : p ∈ (treeIterPoset N).P) (F : Finset ZFSet.{u}) (hF : ∀ ξ ∈ F, ξ ∈ dom p) :
    ∃ q, (treeIterPoset N).Le q p ∧
      (∀ ξ (hξ : ξ ∈ aleph2In N.carrier), ξ ∈ F → TreeIterKeep N hξ (zfNat n) q p) ∧
      ∃ b ∈ ZFSet.omega, TreePrefixDense N hδ (Success N hδ σ τ) (zfNat n) b q := by
  classical
  let E := F.filter fun ξ ↦ ξ ∈ δ
  let L := F.filter fun ξ ↦ ξ ∉ δ
  have hE : ∀ ξ ∈ E, ξ ∈ dom p ∧ ξ ∈ δ :=
    fun ξ h ↦ (Finset.mem_filter.mp h).imp_left (hF ξ)
  have hL : ∀ ξ ∈ L, ξ ∈ dom p ∧ ξ ∉ δ :=
    fun ξ h ↦ (Finset.mem_filter.mp h).imp_left (hF ξ)
  let b := zfNat.{u} (TreeIteration.width n ^ L.card)
  let D := ZFSet.sep (Success N hδ σ τ (zfNat n) b) (treeIterPoset N).P
  have hw : ZFSet.omega.{u} ∈ N.carrier := TransitiveModel.omega_mem
  have hD : D ∈ N.carrier := TransitiveModel.sep_mem_of_definable
    (P := Success N hδ σ τ (zfNat n) b) (((success_def N hδ hs ht).spec
      (N.model.trans hw (zfNat_mem_omega n))).spec (N.model.trans hw (zfNat_mem_omega _)))
    (treeIterPoset N).P_mem
  obtain ⟨q, hq, hk, hd⟩ := treeIter_prefix N hδ (ZFSet.mem_insert _ _)
    (csIter_subset_kappa (TreeIteration.spec N) hδ) n E L hE hL hp hD (by
      intro r hr
      obtain ⟨u, hu, hur, hsu, hk⟩ := step N hδ σ ht n hp L hL r hr
      exact ⟨u, hu, hur, ZFSet.mem_sep.mpr ⟨hu.mem_left, hsu⟩, hk⟩) (by
      intro u _ hu v hv
      exact ZFSet.mem_sep.mpr ⟨hv.mem_left, Success.mono (ZFSet.mem_sep.mp hu).2 hv⟩)
  refine ⟨q, hq, fun ξ hξ hx ↦ hk ξ hξ ?_, b, zfNat_mem_omega _, fun r _ hr ↦ ?_⟩
  · exact Finset.mem_union.mpr ((Classical.em (ξ ∈ δ)).imp
      (fun h ↦ Finset.mem_filter.mpr ⟨hx, h⟩) fun h ↦ Finset.mem_filter.mpr ⟨hx, h⟩)
  obtain ⟨s, hs, hd⟩ := hd r hr
  exact ⟨s, hs.mem_left, hs, (ZFSet.mem_sep.mp hd).2⟩

end

section
variable (N : CTM.{u}) {δ : ZFSet.{u}}
  (hδ : δ ∈ insert (aleph2In N.carrier) (aleph2In N.carrier))
  {G : Set ZFSet.{u}} {σ τ q w : ZFSet.{u}}

private def Table (σ τ q w n s A : ZFSet.{u}) : Prop :=
  (csIterPoset N (TreeIteration.spec N) hδ).Le s (restrict q δ) ∧
    ∃ b ∈ ZFSet.omega, ZFSet.pair n b ∈ w ∧
      ListAt N hδ σ τ n b s (csIterConcat s δ q) A

private theorem table_def (hq : q ∈ N.carrier) (hw : w ∈ N.carrier)
    (hL : DefinablePred N.carrier (fun ρ =>
      ListAt N hδ σ τ (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4))) :
    Definable3 N.carrier (Table N hδ σ τ q w) := by
  let S := TreeIteration.spec N
  let Q := csIterPoset N S hδ
  have ht := N.model.trans
  have hn := TransitiveModel.nonempty (M := N.carrier)
  have hδM := csIter_mem_M S hδ
  have hω : ZFSet.omega ∈ N.carrier := TransitiveModel.omega_mem
  have hprefix := ((Q.delta0_le 2 0).spec (restrict_mem hq hδM)).toDefinable
  have hlist := hL.reindex (fun | 0 => 4 | 1 => 1 | 2 => 5 | 3 => 0 | _ => 6)
  have h := ((DefinablePred.bex_const ht hω
    ((Delta0Pred.pair_mem_const ht hn hw 3 0).toDefinable.and
      (DefinablePred.ex ((TreeIterPrefix.concat_formula 5 2 3 0).toPureFormula.toDefinablePred.and
        hlist)))).spec hδM).spec hq
  refine (hprefix.and h).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, Table]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨b, hb, hbw, _, _, rfl, he⟩
    exact ⟨b, hb, hbw, he⟩
  · rintro ⟨b, hb, hbw, he⟩
    exact ⟨b, hb, hbw, _, csIterConcat_mem_M (hρ 1) hδM hq, rfl, he⟩

private theorem not_silent (hG : IsGeneric (treeIterPoset N) G)
    (hs : σ ∈ N.carrier) (hsn : IsName (csIterPoset N (TreeIteration.spec N) hδ).P σ)
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega (val (stageGeneric N hδ G) σ))
    {n s : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hsK : s ∈ stageGeneric N hδ G) :
    ¬ Silent N hδ σ n s := by
  have hK := stageGeneric_isGeneric N hδ hG
  have hval := apply_mem_codomain hf hn
  have hpr := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)
  obtain ⟨t, htK, he⟩ := (value_iff hK hs hsn hn hval).mp hpr
  obtain ⟨r, hr, hrs, hrt⟩ := hK.directed hsK htK
  exact fun h => h ⟨r, hK.subset hr, hrs, _, hval, he.mono hrt⟩

private theorem table_total (hG : IsGeneric (treeIterPoset N) G)
    (hs : σ ∈ N.carrier) (hsn : IsName (csIterPoset N (TreeIteration.spec N) hδ).P σ)
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega (val (stageGeneric N hδ G) σ))
    (hq : q ∈ G) (hw : w ∈ omegaFunsIn N.carrier)
    (hd : ∀ n ∈ ZFSet.omega, TreePrefixDense N hδ (Success N hδ σ τ) n (apply w n) q)
    (hD : Definable3 N.carrier (Success N hδ σ τ)) (n) (hn : n ∈ ZFSet.omega) :
    ∃ s ∈ stageGeneric N hδ G, ∃ A ∈ TransitiveModel.powersetIn N.carrier ZFSet.omega,
      Table N hδ σ τ q w n s A := by
  let S := TreeIteration.spec N
  have hβ : aleph2In N.carrier ∈ insert (aleph2In N.carrier) (aleph2In N.carrier) :=
    ZFSet.mem_insert _ _
  have hω : ZFSet.omega ∈ N.carrier := TransitiveModel.omega_mem
  have hwF := (mem_omegaFunsIn.mp hw).2
  have hb := apply_mem_codomain hwF hn
  obtain ⟨s, hsK, hsq, _, hsucc⟩ := (hd n hn).meet hD (N.model.trans hω hn)
    (N.model.trans hω hb) hG hq
  have hres := (csIterConcat_props S hδ hβ (csIter_subset_kappa S hδ)
    hsK.1 (hG.subset hq) hsq).2.1
  unfold Success at hsucc
  rw [hres] at hsucc
  rcases hsucc with hsilent | ⟨A, ha, hlist⟩
  · exact (not_silent N hδ hG hs hsn hf hn hsK hsilent).elim
  have hsub : A ⊆ ZFSet.omega := by
    obtain ⟨m, hm, _, hsm, _⟩ := hlist
    intro a h
    rcases ZFSet.mem_insert_iff.mp (hsm h) with rfl | h'
    · exact hm
    exact isOrdinal_omega.isTransitive.mem_trans h' hm
  exact ⟨s, hsK, A, (TransitiveModel.mem_powersetIn hω).mpr ⟨ha, hsub⟩, hsq,
    _, hb, pair_apply_mem (isFunction_of_isFunc hwF) ((dom_eq_of_isFunc hwF).symm ▸ hn), hlist⟩

/-- Read a slalom in the initial extension from a condition witnessing prefix density
for each coordinate. A name need only be a function in the actual generic extension. -/
theorem read (hG : IsGeneric (treeIterPoset N) G) {σ τ q w : ZFSet.{u}}
    (hs : σ ∈ N.carrier) (ht : τ ∈ N.carrier)
    (hsn : IsName (csIterPoset N (TreeIteration.spec N) hδ).P σ)
    (htn : IsName (treeIterPoset N).P τ)
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega (val (stageGeneric N hδ G) σ))
    (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega (val G τ))
    (hq : q ∈ G) (hw : w ∈ omegaFunsIn N.carrier)
    (hd : ∀ n ∈ ZFSet.omega, TreePrefixDense N hδ (Success N hδ σ τ) n (apply w n) q) :
    let Nδ := N.extend (csIterPoset N (TreeIteration.spec N) hδ) (stageGeneric_isGeneric N hδ hG)
    let f := val (stageGeneric N hδ G) σ
    let g := val G τ
    ∃ A ∈ Nδ.carrier, IsFunction A ∧ dom A = ZFSet.omega ∧
      ∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply f n) (apply f n) ∧
        HasInjectionIn Nδ.carrier (apply A n) (apply w n) ∧
        (apply g n ⊆ apply f n → apply g n ∈ apply A n) := by
  let Q := csIterPoset N (TreeIteration.spec N) hδ
  have hK := stageGeneric_isGeneric N hδ hG
  have hqM := N.model.trans (treeIterPoset N).P_mem (hG.subset hq)
  have hR := table_def N hδ hqM (mem_omegaFunsIn.mp hw).1 (listAt_def N hδ hs ht)
  obtain ⟨A, hAN, hAF, hdom, hall⟩ := initial_slalom N Q hK hR
    (table_total N hδ hG hs hsn hf hq hw hd (success_def N hδ hs ht))
  refine ⟨A, hAN, hAF, hdom, fun n hn => ?_⟩
  obtain ⟨s, hsK, ha, hsq, b, _, hbw, m, hm, hsv, hsub, ⟨i, hi, hι⟩, hsmall⟩ := hall n hn
  have haM := ((TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp ha).1
  have huG := treeIter_concat_mem N hδ hG hq hsK hsq
  have hval := (value_iff hK hs hsn hn hm).mpr ⟨_, hsK, hsv⟩
  have heq := apply_eq_of_mem (isFunction_of_isFunc hf) hval
  have hbeq := apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hw).2) hbw
  rw [heq, hbeq]
  exact ⟨hsub, ⟨i, subset_genericExtension Q hK.one_mem hi, hι⟩,
    Small.read hG ht htn hg huG hn hm haM hsub hsmall⟩

end

/-- Every real added by the iteration can be localised wherever it is bounded by
an earlier real. The list of candidates belongs to the earlier extension, while
the sequence of list sizes is bounded by a real of the original ground model. -/
theorem localization (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (treeIterPoset M) G)
    {δ : ZFSet.{u}} (hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {f g : ZFSet.{u}}
    (hf : f ∈ omegaFunsIn (M.extend _ (stageGeneric_isGeneric M hδ hG)).carrier)
    (hg : g ∈ omegaFunsIn (M.extend _ hG).carrier) :
    ∃ w ∈ omegaFunsIn M.carrier, ∃ A ∈ (M.extend _ (stageGeneric_isGeneric M hδ hG)).carrier,
      IsFunction A ∧ dom A = ZFSet.omega ∧
        ∀ n ∈ ZFSet.omega, apply A n ⊆ insert (apply f n) (apply f n) ∧
          HasInjectionIn (M.extend _ (stageGeneric_isGeneric M hδ hG)).carrier
            (apply A n) (apply w n) ∧
          (apply g n ⊆ apply f n → apply g n ∈ apply A n) := by
  obtain ⟨⟨σ, hs, hsn, rfl⟩, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨⟨τ, ht, htn, rfl⟩, hgg⟩ := mem_omegaFunsIn.mp hg
  have hd := TreePrefixDense.definable M hδ (success_def M hδ hs ht)
  obtain ⟨q, hq, _, w, hw, hall⟩ :=
    treeIter_schedule_generic M (ZFSet.mem_insert _ _) hG hG.one_mem hd
      (fun _ _ _ _ _ _ hle h ↦ h.mono hle fun _ _ h' a ↦ a.mono h')
      (fun n _ hu ↦ dense M hδ hs ht n hu.mem_left)
  exact ⟨w, hw, read M hδ hG hs ht hsn htn hff hgg hq hw hall⟩

end TopologyByExample.Forcing.TreeLocalization
