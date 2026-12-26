/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Admissible
public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.OpenColouringRow.ColourPair
import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Hit
import all TopologyByExample.Forcing.CoherentTree.Iteration
import all TopologyByExample.Forcing.CoherentTree.Poset
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerSouslin.Stages
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Iterations which keep two colouring posets ccc

A relation on `ω₁` is allowed if it is a preorder with greatest element `∅` which is linked to the
sets of conditions of the two colouring posets of a colour pair, so that it has ccc products with
both. If all iterands of a finite support iteration of length `ω₂` are allowed then the colour
pair is a colour pair in all extensions (`isColourPair_stage`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree HechlerSouslin

section Linked

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}}

/-- The order on `ω₁` induced by a map onto a poset with a ccc product with `T` is linked to the
set of conditions of `T`. -/
theorem linked_of_prod {Q T : ForcingPoset N} (hQ : HasCCC N (b3ProdPoset Q T)) (hTP : T.P = S)
    (hTc : ∀ s ∈ S, ∀ s' ∈ S, T.Compat s s' → ∃ t ∈ S, s ⊆ t ∧ s' ⊆ t)
    {π l : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Linked N S (aleph1In N) l := by
  intro W hW hu
  by_contra hno
  subst hTP
  have hS := T.P_mem
  have h1 := aleph1In_mem (M := N)
  have hπi := isFunction_of_isFunc hπf
  let P := b3ProdPoset Q T
  let Z := ZFSet.prod (aleph1In N) T.P
  have hZ : Z ∈ N := prod_mem h1 hS
  let U := ZFSet.sep (fun ξ ↦ ∃ z ∈ Z, ZFSet.pair ξ z ∈ W) (aleph1In N)
  have hU : U ∈ N := sep_mem_of_definable ((Delta0Pred.bex_const TransitiveModel.trans hZ
    (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hW 1 0)).toDefinable
      |>.of_iff fun _ _ ↦ Iff.rfl) h1
  let R (ξ a : ZFSet.{u}) := ∃ η ∈ aleph1In N, ∃ s ∈ T.P, ∃ z ∈ Z, z = ZFSet.pair η s ∧
    ZFSet.pair ξ z ∈ W ∧ ∃ p ∈ Q.P, ZFSet.pair η p ∈ π ∧ a = ZFSet.pair p s
  have hR : Definable2 N R := ((PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6
    ((PureDelta0.isPair 2 1 0).and ((PureDelta0.pair_mem 3 0 8).and (PureDelta0.bex 9
      ((PureDelta0.pair_mem 3 0 11).and (PureDelta0.isPair 0 2 5)))))))).toDefinable2 (M := N)
        [aleph1In N, T.P, Z, W, Q.P, π] (by simp [h1, hS, hZ, hW, Q.P_mem, hπ])).of_iff
          fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hU P.P_mem hR fun ξ hξ ↦ by
    obtain ⟨hξ, z, hz, h⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨η, hη, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
    have hp := apply_mem_codomain hπf hη
    exact ⟨ZFSet.pair (apply π η) s, ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩, η, hη, s, hs, _, hz, rfl, h,
      _, hp, pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hη), rfl⟩
  have hfi := isFunction_of_isFunc hff
  have hfa {ξ : ZFSet.{u}} (hξ : ξ ∈ U) : ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hξ)
  -- values with different indices are incompatible
  have hinc {ξ ξ' : ZFSet.{u}} (hξ : ξ ∈ U) (hξ' : ξ' ∈ U) (hne : ξ ≠ ξ') :
      ¬ P.Compat (apply f ξ) (apply f ξ') := by
    rintro ⟨w, hw, h2, h3⟩
    obtain ⟨η, hη, s, hs, _, -, rfl, hWη, p, hp, hηp, he⟩ := hfs ξ hξ
    obtain ⟨η', hη', s', hs', _, -, rfl, hWη', p', hp', hηp', he'⟩ := hfs ξ' hξ'
    obtain ⟨r, hr, t, ht, rfl⟩ := ZFSet.mem_prod.mp (show w ∈ ZFSet.prod Q.P T.P from hw)
    rw [he] at h2
    rw [he'] at h3
    obtain ⟨-, -, -, -, h4, h5⟩ := b3ProdPoset_le_iff.mp h2
    obtain ⟨-, -, -, -, h6, h7⟩ := b3ProdPoset_le_iff.mp h3
    obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
    refine hno ⟨ξ, (ZFSet.mem_sep.mp hξ).1, ξ', (ZFSet.mem_sep.mp hξ').1, hne, η, hη, η', hη',
      s, hs, s', hs', hWη, hWη', ⟨ρ, hρ, (hl ρ hρ η hη).mpr ?_, (hl ρ hρ η' hη').mpr ?_⟩,
        hTc s hs s' hs' ⟨t, ht, h5, h7⟩⟩
    · rwa [apply_eq_of_mem hπi hηp]
    · rwa [apply_eq_of_mem hπi hηp']
  have hA : ran f ∈ N := ran_mem hf
  have hUc : ¬ IsCountableIn N U := fun hc ↦ by
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hU ZFSet.sep_subset hc
    obtain ⟨ξ, hξ, hβξ, η, hη, s, hs, h⟩ := hu β hβ
    exact ZFSet.mem_asymm hβξ (hb ξ (ZFSet.mem_sep.mpr
      ⟨hξ, _, ZFSet.pair_mem_prod.mpr ⟨hη, hs⟩, h⟩))
  refine hUc (isCountableIn_of_hasInjectionIn hU hA ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩,
    fun ξ hξ ξ' hξ' a _ h h' ↦ ?_⟩ (hQ (ran f) hA ⟨fun a ha ↦ ?_, fun a ha a' ha' hne hcomp ↦ ?_⟩))
  · obtain ⟨x, hx, a, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
  · by_contra hne
    have haP : apply f ξ ∈ P.P := apply_mem_codomain hff hξ
    refine hinc hξ hξ' hne ⟨apply f ξ, haP, P.le_refl _ haP, ?_⟩
    rw [apply_eq_of_mem hfi h', apply_eq_of_mem hfi h]
    exact P.le_refl _ (apply_eq_of_mem hfi h ▸ haP)
  · obtain ⟨x, hx⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
  · obtain ⟨x, hx⟩ := mem_ran.mp ha
    obtain ⟨x', hx'⟩ := mem_ran.mp ha'
    have hxU := (ZFSet.pair_mem_prod.mp (hff.1 hx)).1
    have hxU' := (ZFSet.pair_mem_prod.mp (hff.1 hx')).1
    refine hinc hxU hxU' (fun he ↦ hne ?_) ?_
    · subst he
      exact hfi.2 _ _ _ hx hx'
    · rwa [apply_eq_of_mem hfi hx, apply_eq_of_mem hfi hx']

/-- The full relation is linked to the set of conditions of each ccc poset. -/
theorem linked_full {T : ForcingPoset N} (hT : HasCCC N T)
    (hTc : ∀ s ∈ T.P, ∀ s' ∈ T.P, T.Compat s s' → ∃ t ∈ T.P, s ⊆ t ∧ s' ⊆ t) :
    Linked N T.P (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) := by
  have h1 := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let w := aleph1In N
  let Q : ForcingPoset N := {
    P := w
    le := ZFSet.prod w w
    one := ∅
    P_mem := h1
    le_mem := prod_mem h1 h1
    one_mem := empty_mem N
    one_mem_P := h0
    le_subset := fun _ h ↦ h
    le_refl := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h⟩
    le_trans := fun _ _ _ h h' ↦ ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩
    le_one := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h0⟩ }
  have hQ : IsSigmaCentredIn N Q := by
    refine ⟨{w}, singleton_mem h1, isCountableIn_singleton h1, fun C hC ↦ ?_, fun p hp ↦
      ⟨w, ZFSet.mem_singleton.mpr rfl, hp⟩⟩
    rw [ZFSet.mem_singleton.mp hC]
    exact ⟨fun _ h ↦ h, fun F _ hF _ ↦ ⟨∅, h0, fun p hp ↦ ZFSet.pair_mem_prod.mpr ⟨h0, hF hp⟩⟩⟩
  let e := ZFSet.pairSep (fun x y ↦ y = x) w w
  have he : e ∈ N := pairSep_mem ((PureDelta0.eq 1 0).toDefinablePred.of_iff
    fun _ _ ↦ Iff.rfl) h1 h1
  have hef : ZFSet.IsFunc w w e := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨ξ, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, ξ, hξ, rfl, rfl⟩,
      fun y hy ↦ ?_⟩⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨a, -, b, -, he, rfl⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
  have hea (ξ) (hξ : ξ ∈ w) : apply e ξ = ξ :=
    apply_eq_of_mem (isFunction_of_isFunc hef) (ZFSet.mem_pairSep.mpr ⟨ξ, hξ, ξ, hξ, rfl, rfl⟩)
  exact linked_of_prod (Q := Q) (b3_prod_hasCCC_of_sigmaCentred Q _ hQ hT) rfl hTc he hef
    (fun ξ hξ ↦ ⟨ξ, hξ, hea ξ hξ⟩) fun ξ hξ η hη ↦ by rw [hea ξ hξ, hea η hη]; exact Iff.rfl

end Linked

/-! ### Allowed relations -/

/-- The set of conditions of the colouring poset of `D`. -/
noncomputable abbrev conds (N : Set ZFSet.{u}) [TransitiveModel N] (D : ZFSet.{u}) : ZFSet.{u} :=
  colourConditions N (aleph1In N) D

/-- The set of conditions is the same in a larger model with the same `ω₁`. -/
theorem conds_eq {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] {D : ZFSet.{u}}
    (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) : conds N D = conds M D := by
  unfold conds
  rw [h1, colourConditions_eq hMN aleph1In_mem]

/-- Two conditions of a colouring poset are compatible if they are contained in one condition. -/
theorem colPoset_compat {N : Set ZFSet.{u}} [TransitiveModel N] {D : ZFSet.{u}} {hD : D ∈ N}
    {s s' : ZFSet.{u}} (hs : s ∈ conds N D) (hs' : s' ∈ conds N D) :
    (colPoset N D hD).Compat s s' ↔ ∃ t ∈ conds N D, s ⊆ t ∧ s' ⊆ t :=
  ⟨fun ⟨t, _, h, h'⟩ ↦ ⟨t, (colourPoset_le_iff.mp h).1, (colourPoset_le_iff.mp h).2.2,
    (colourPoset_le_iff.mp h').2.2⟩, fun ⟨t, ht, h, h'⟩ ↦ ⟨t, ht,
      colourPoset_le_iff.mpr ⟨ht, hs, h⟩, colourPoset_le_iff.mpr ⟨ht, hs', h'⟩⟩⟩

/-- A preorder on `O` with greatest element `∅` which is linked to `S₀` and `S₁`. -/
structure Allowed (N : Set ZFSet.{u}) (S₀ S₁ X O : ZFSet.{u}) : Prop where
  sub : X ⊆ ZFSet.prod O O
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ X
  top : ∀ ξ ∈ O, ZFSet.pair ξ ∅ ∈ X
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ X → ZFSet.pair η ζ ∈ X → ZFSet.pair ξ ζ ∈ X
  linked₀ : Linked N S₀ O X
  linked₁ : Linked N S₁ O X

/-- Allowed relations are allowed in smaller models. -/
theorem Allowed.anti {N N' : Set ZFSet.{u}} {S₀ S₁ X O : ZFSet.{u}} (h : Allowed N' S₀ S₁ X O)
    (hs : N ⊆ N') : Allowed N S₀ S₁ X O :=
  ⟨h.sub, h.refl, h.top, h.trans, fun W hW ↦ h.linked₀ W (hs hW), fun W hW ↦ h.linked₁ W (hs hW)⟩

section

variable {N : Set ZFSet.{u}} [TransitiveModel N] {D : Bool → ZFSet.{u}}

/-- The full relation is allowed for a colour pair. -/
theorem IsColourPair.allowed_full (h : IsColourPair N D) :
    Allowed N (conds N (D true)) (conds N (D false)) (ZFSet.prod (aleph1In N) (aleph1In N))
      (aleph1In N) := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hl (i : Bool) := linked_full (h.ccc i) fun s hs s' hs' ↦ (colPoset_compat hs hs').mp
  exact ⟨fun _ h ↦ h, fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
    fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, h0⟩, fun ξ hξ _ _ ζ hζ _ _ ↦
      ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩, hl true, hl false⟩

/-- The order on `ω₁` induced by a map onto a poset with ccc products with both colouring posets is
allowed. -/
theorem IsColourPair.allowed_of_prod (h : IsColourPair N D) {Q : ForcingPoset N}
    (hQ : ∀ i, HasCCC N (b3ProdPoset Q (colPoset N (D i) (h.mem i)))) {π l : ZFSet.{u}}
    (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hls : l ⊆ ZFSet.prod (aleph1In N) (aleph1In N))
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Allowed N (conds N (D true)) (conds N (D false)) l (aleph1In N) := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hk (i : Bool) := linked_of_prod (hQ i) rfl (fun s hs s' hs' ↦ (colPoset_compat hs hs').mp)
    hπ hπf hπs hl
  exact ⟨hls, fun ξ hξ ↦ (hl ξ hξ ξ hξ).mpr (Q.le_refl _ (apply_mem_codomain hπf hξ)),
    fun ξ hξ ↦ (hl ξ hξ ∅ h0).mpr (hπ0.symm ▸ Q.le_one _ (apply_mem_codomain hπf hξ)),
    fun ξ hξ η hη ζ hζ h₁ h₂ ↦ (hl ξ hξ ζ hζ).mpr
      (Q.le_trans ((hl ξ hξ η hη).mp h₁) ((hl η hη ζ hζ).mp h₂)), hk true, hk false⟩

/-- A poset with an allowed order has a ccc product with each colouring poset. -/
theorem Allowed.prod_hasCCC {Q T : ForcingPoset N} {D : Bool → ZFSet.{u}}
    (h : Allowed N (conds N (D true)) (conds N (D false)) Q.le (aleph1In N))
    (hQ : Q.P = aleph1In N) (i : Bool) (hTP : T.P = conds N (D i))
    (hTc : ∀ s ∈ T.P, ∀ s' ∈ T.P, (∃ t ∈ T.P, s ⊆ t ∧ s' ⊆ t) → T.Compat s s') :
    HasCCC N (b3ProdPoset Q T) := by
  refine Linked.prod_hasCCC hQ hTP (hTP ▸ hTc) ?_
  cases i
  exacts [h.linked₁, h.linked₀]

end

/-! ### The iteration -/

/-- Suppose that for each stage which has ccc products with all the posets `T i` the next iterand
has ccc products with them in the extension. Then all stages have ccc products with them. -/
theorem prod_hasCCC_of_step {M : CTM.{u}} (B : Book M) {T : Bool → ForcingPoset M.carrier}
    (hT : ∀ i, HasCCC M.carrier (T i))
    (h : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      (∀ i, HasCCC M.carrier (b3ProdPoset (B.poset (B.index_lt hβ)) (T i))) →
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (B.poset (B.index_lt hβ)) K)
        (Q : ForcingPoset (M.extend _ hK).carrier), Q.P = aleph1In M.carrier → Q.le = B.rel hβ K →
          ∀ i, HasCCC (M.extend _ hK).carrier
            (b3ProdPoset Q ((T i).lift (subset_genericExtension _ hK.one_mem))))
    (α : ZFSet.{u}) (hα : B.Index α) (i : Bool) :
    HasCCC M.carrier (b3ProdPoset (B.poset hα) (T i)) := by
  have hb := B.mem
  have hbf := B.func
  induction α using ZFSet.inductionOn generalizing i with
  | _ α ih =>
  have hαM := B.index_mem hα
  have hαo := B.index_ordinal hα
  have hst : StagesProdCCC (trunc_mem hb hαM) (trunc_func (α := α) hbf) (T i) := by
    intro β hβ hg K hK
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    by_cases hβα : β ∈ α
    · have h : ProdAt (T i) (B.poset (B.index_lt hβ)) (apply B.f β) := fun K hK Q hQ hQ' ↦
        h β hβ (fun i ↦ ih β hβα hβ' i) K hK Q hQ hQ' i
      have h' : ProdAt (T i) (fsIterPoset M.carrier
          (trunc M.carrier B.f α) (trunc_mem hb hαM) (trunc_func hbf) β hβ')
            (apply (trunc M.carrier B.f α) β) := by
        rw [poset_trunc hb hαM hbf β hβ' (hαo.isTransitive _ hβα), apply_trunc hbf hβ hβα]
        exact h
      exact h' K hK _ rfl rfl
    · let P := fsIterPoset M.carrier (trunc M.carrier B.f α) (trunc_mem hb hαM)
        (trunc_func hbf) β hβ'
      have hp := hg.1
      rw [apply_trunc_of_notMem hbf hβ hβα] at hp
      exact (b3_not_fsIsPreorder_fBad P.one_mem_P (P.le_refl ∅ P.one_mem_P) hp).elim
  have h := fsIter_prod_hasCCC _ _ (hT i) hst α hα
  rwa [poset_trunc hb hαM hbf α hα fun _ h ↦ h] at h

variable {M : CTM.{u}} {B : Book M} {D : Bool → ZFSet.{u}}

/-- A ccc extension in which the colouring posets remain ccc has the same colour pair. -/
theorem IsColourPair.extend (hD : IsColourPair M.carrier D) {P : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P)
    (h : ∀ i, HasCCC M.carrier (b3ProdPoset P (colPoset M.carrier (D i) (hD.mem i))))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : IsColourPair (M.extend P hG).carrier D := by
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier := ccc_aleph1In_eq M P hP hG
  have hc (i : Bool) : conds (M.extend P hG).carrier (D i) = conds M.carrier (D i) := by
    unfold conds
    rw [h1, colourConditions_eq hs aleph1In_mem]
  refine ⟨fun i ↦ hs (hD.mem i), hD.irrefl, by rw [h1]; exact hD.joined, by rw [h1]; exact hD.rows,
    fun i A hA hanti ↦ ?_⟩
  have hAs : A ⊆ conds M.carrier (D i) := hc i ▸ hanti.1
  refine thinIn_of_prod_hasCCC hP (prod_hasCCC_comm (h i)) hG A hA hAs fun p hp q hq hne hcomp ↦
    hanti.2 p hp q hq hne ?_
  have h2 := (colPoset_compat (hAs hp) (hAs hq)).mp hcomp
  exact (colPoset_compat (hanti.1 hp) (hanti.1 hq)).mpr (hc i ▸ h2)

/-- **Allowed iterands keep the colour pair.** -/
theorem isColourPair_stage (hD : IsColourPair M.carrier D)
    (h : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (K : Set ZFSet.{u})
      (hK : IsGeneric (B.poset (B.index_lt hβ)) K), IsColourPair (M.extend _ hK).carrier D →
        Allowed (M.extend _ hK).carrier (conds M.carrier (D true)) (conds M.carrier (D false))
          (B.rel hβ K) (aleph1In M.carrier))
    {α : ZFSet.{u}} (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G) :
    IsColourPair (M.extend _ hG).carrier D := by
  have hccc {β : ZFSet.{u}} (hβ : B.Index β) : HasCCC M.carrier (B.poset hβ) :=
    fsIter_hasCCC M B.mem B.func _ hβ
  let T (i : Bool) := colPoset M.carrier (D i) (hD.mem i)
  refine hD.extend (hccc hα) (prod_hasCCC_of_step B (T := T) hD.ccc
    (fun β hβ hp K hK Q hQ hQl i ↦ ?_) α hα) hG
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (hccc (B.index_lt hβ)) hK
  have hc (i : Bool) : conds (M.extend _ hK).carrier (D i) = conds M.carrier (D i) := by
    unfold conds
    rw [h1, colourConditions_eq hs aleph1In_mem]
  have hA := h β hβ K hK (hD.extend (hccc (B.index_lt hβ)) hp hK)
  refine Allowed.prod_hasCCC (D := D) ?_ (hQ.trans h1.symm) i (hc i).symm fun s hs s' hs' ht ↦
    (colPoset_compat (hD := hD.mem i) hs hs').mpr ht
  rwa [hQl, h1, hc, hc]

end TopologyByExample.Forcing.KeptPair
