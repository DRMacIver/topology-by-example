/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Miller.Convergence
public import TopologyByExample.Forcing.Miller.PruneCone
public import TopologyByExample.Forcing.Miller.Tree
public import TopologyByExample.Forcing.Proper.CountableWitnesses
public import TopologyByExample.Forcing.Proper.LaverSlalomFinite
public import TopologyByExample.Forcing.Sequence.Finite

/-!
# Approximating a coherent name above one Miller node

At each available child select one continuation which leaves boundedly many possible initial
segments of the named real. Thin the possible rows to a common finite family of limits and graft
their trees above the cutoff required for the current fusion level. Coherence then gives
approximation at every lower precision.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Definability of a uniform finite bound on rows of reals

Pad an external list with empty sets where its entries lie outside the model.
The resulting finite function is internal. This lets internal selectors use
an external finite bound on the number of possible prefixes. -/

section

open TransitiveModel

namespace MillerApprox

variable {N : Set ZFSet.{u}} [TransitiveModel N]

variable {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {W : ℕ}

/-- Turn an external finite list of internal objects into an internal function. -/
theorem list_function {X : ZFSet.{u}} (hX : X ∈ N)
    (f : Fin W → ZFSet.{u}) (hf : ∀ i, f i ∈ X) :
    ∃ g ∈ funsIn N (zfNat W) X, ∀ i : Fin W, ZFSet.pair (zfNat i.val) (f i) ∈ g := by
  let G (i : Fin W) := ZFSet.pair (zfNat i.val) (f i)
  have hw : ZFSet.omega ∈ N := omega_mem
  have hg : ZFSet.range G ∈ N := finite_range_mem fun i ↦
    pair_mem (trans hw (zfNat_mem_omega _)) (trans hX (hf i))
  refine ⟨_, (mem_funsIn (trans hw (zfNat_mem_omega _)) hX).mpr ⟨hg, ?_, ?_⟩,
    fun i ↦ ZFSet.mem_range_self (f := G) i⟩
  · intro p hp
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, hf i⟩
  intro j hj
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
  let i : Fin W := ⟨a, zfNat_mem_iff.mp hj⟩
  refine ⟨f i, ZFSet.mem_range_self (f := G) i, fun y hy ↦ ?_⟩
  obtain ⟨l, he⟩ := ZFSet.mem_range.mp hy
  obtain ⟨hl, rfl⟩ := ZFSet.pair_inj.mp he
  exact congrArg f (Fin.ext (zfNat_injective hl))

/-- The existence of a finite covering list of fixed length is a
definable condition even when the list is quantified externally. -/
theorem definable_width (W : ℕ) (hp : Definable3 N P) :
    Definable2 N (fun i c ↦ ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N ZFSet.omega,
      y ⊆ i → P i y c → ∃ j, f j = y) := by
  classical
  let X := powersetIn N ZFSet.omega
  have hX : X ∈ N := powersetIn_mem omega_mem
  have hw : zfNat W ∈ N := trans omega_mem (zfNat_mem_omega W)
  let Q (i c) := ∃ g ∈ funsIn N (zfNat W) X, ∀ y ∈ X,
    y ⊆ i → P i y c → ∃ j ∈ zfNat W, ZFSet.pair j y ∈ g
  have hq : Definable2 N Q := DefinablePred.bex_const trans (funsIn_mem hw hX)
    (DefinablePred.ball_const trans hX ((PureDelta0.subset 0 2).toDefinablePred.imp
      ((hp.reindex (fun | 0 => 2 | 1 => 0 | _ => 3)).imp
        (DefinablePred.bex_const trans hw
          (Delta0Pred.pair_mem trans nonempty 0 1 2).toDefinable))))
  refine hq.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨g, hg, hh⟩
    have hG := (mem_funsIn hw hX).mp hg
    refine ⟨fun j ↦ apply g (zfNat j.val), fun y hy hsub h ↦ ?_⟩
    obtain ⟨j, hj, hp'⟩ := hh y hy hsub h
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
    exact ⟨⟨a, zfNat_mem_iff.mp hj⟩, apply_eq_of_mem (isFunction_of_isFunc hG.2) hp'⟩
  rintro ⟨f, hf⟩
  let g (i : Fin W) := if f i ∈ X then f i else ∅
  have hg (i) : g i ∈ X := by
    unfold g
    split
    · assumption
    exact (mem_powersetIn omega_mem).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩
  obtain ⟨G, hG, hpair⟩ := list_function hX g hg
  refine ⟨G, hG, fun y hy hsub h ↦ ?_⟩
  obtain ⟨j, rfl⟩ := hf y hy hsub h
  have he : g j = f j := ite_eq_left hy
  exact ⟨_, zfNat_mem_iff.mpr j.isLt, he ▸ hpair j⟩

end MillerApprox

end

/-! ### Choosing bounded width refinements at the children of a split

The index can be selected inside the model by testing both cone inclusion
and the bound on possible patterns at the corresponding child index. -/

section

open TransitiveModel

namespace MillerApprox

variable {N : Set ZFSet.{u}} [TransitiveModel N]

variable {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {T s I E X D : ZFSet.{u}} {W : ℕ}

/-- A refinement of the specified child, named by an entry of E. -/
def RefinesChild (N : Set ZFSet.{u}) [TransitiveModel N] (E T s i c : ZFSet.{u}) : Prop :=
  ∃ V ∈ millerP N, ZFSet.pair c V ∈ E ∧ V ⊆ T ∧ ∃ v ∈ T,
    v = snoc s i ∧ ∀ t ∈ V, t ⊆ v ∨ v ⊆ t

theorem definable_refinesChild (he : E ∈ N) (ht : T ∈ N) (hs : s ∈ N) :
    Definable2 N (RefinesChild N E T s) :=
  DefinablePred.bex_const trans millerP_mem
    ((Delta0Pred.pair_mem_const trans nonempty he 2 0).toDefinable.and
      (((PureDelta0.subset 1 0).toDefinablePred.spec ht).and
        (DefinablePred.bex_const trans ht
          (((PureDelta0.isSnoc 0 3 1).toDefinablePred.spec hs).and
            (DefinablePred.ball trans 1 ((PureDelta0.subset 0 1).toDefinablePred.or
              (PureDelta0.subset 1 0).toDefinablePred))))))

/-- An internal choice of one index per child keeps the bound on
the width of the corresponding row. -/
theorem select_children (hT : IsMillerTree N T) (hs : s ∈ N) (hI : I ∈ N)
    (he : E ∈ N) (hE : ZFSet.IsFunc I X E) (hp : Definable3 N P)
    (hd : D ∈ N) (hdom : ∀ i ∈ D, i ∈ ZFSet.omega ∧ snoc s i ∈ T)
    (hw : ∀ i ∈ ZFSet.omega, snoc s i ∈ T → ∃ c ∈ I,
      (millerPoset N).Le (apply E c) (millerSubtree T (snoc s i)) ∧
      ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N i, P i y c → ∃ j, f j = y) :
    ∃ H ∈ N, ZFSet.IsFunc D I H ∧ ∀ i ∈ D,
      (millerPoset N).Le (apply E (apply H i)) (millerSubtree T (snoc s i)) ∧
      ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N ZFSet.omega,
        y ⊆ i → P i y (apply H i) → ∃ j, f j = y := by
  let Q (i c) := RefinesChild N E T s i c ∧ ∃ f : Fin W → ZFSet.{u},
    ∀ y ∈ powersetIn N ZFSet.omega, y ⊆ i → P i y c → ∃ j, f j = y
  have hq : Definable2 N Q := (definable_refinesChild he hT.1 hs).and (definable_width W hp)
  have hex : ∀ i ∈ D, ∃ c ∈ I, Q i c := by
    intro i hi
    obtain ⟨hiw, hchild⟩ := hdom i hi
    obtain ⟨c, hc, hl, f, hf⟩ := hw i hiw hchild
    obtain ⟨hv, -, hsub⟩ := millerPoset_le_iff.mp hl
    refine ⟨c, hc, ⟨_, mem_millerP.mpr hv,
      pair_apply_mem (isFunction_of_isFunc hE) ((dom_eq_of_isFunc hE).symm ▸ hc),
      fun _ hx ↦ (ZFSet.mem_sep.mp (hsub hx)).1, _, hchild, rfl,
      fun _ hx ↦ (ZFSet.mem_sep.mp (hsub hx)).2⟩, f, fun y hy hsi ↦ ?_⟩
    exact hf y ((mem_powersetIn (trans omega_mem hiw)).mpr
      ⟨((mem_powersetIn omega_mem).mp hy).1, hsi⟩)
  obtain ⟨H, hh, hH, hsel⟩ := exists_selector_of_definable hd hI hq hex
  refine ⟨H, hh, hH, fun i hi ↦ ?_⟩
  obtain ⟨⟨V, hv, hpair, hsub, _, -, rfl, hcmp⟩, hcov⟩ := hsel i hi
  refine ⟨?_, hcov⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hE) hpair]
  exact millerPoset_le_iff.mpr ⟨mem_millerP.mp hv, hT.subtree (hdom _ hi).2,
    fun t ht ↦ ZFSet.mem_sep.mpr ⟨hsub ht, hcmp _ ht⟩⟩

/-- Compose the selected indices with E on a smaller domain. -/
theorem child_trees {H J : ZFSet.{u}} (he : E ∈ N) (hE : ZFSet.IsFunc I X E)
    (hh : H ∈ N) (hH : ZFSet.IsFunc D I H) (hj : J ∈ N) (hsub : J ⊆ D) :
    ∃ F ∈ N, ZFSet.IsFunc J (ran E) F ∧ ∀ i ∈ J, apply F i = apply E (apply H i) := by
  let Q (i V) := ∃ c ∈ ran H, ZFSet.pair i c ∈ H ∧ ZFSet.pair c V ∈ E
  have hq : Definable2 N Q := DefinablePred.bex_const trans (ran_mem hh)
    ((Delta0Pred.pair_mem_const trans nonempty hh 1 0).toDefinable.and
      (Delta0Pred.pair_mem_const trans nonempty he 0 2).toDefinable)
  have hex : ∀ i ∈ J, ∃ V ∈ ran E, Q i V := by
    intro i hi
    have hc := apply_mem_codomain hH (hsub hi)
    have ph := pair_apply_mem (isFunction_of_isFunc hH) ((dom_eq_of_isFunc hH).symm ▸ hsub hi)
    have pe := pair_apply_mem (isFunction_of_isFunc hE) ((dom_eq_of_isFunc hE).symm ▸ hc)
    exact ⟨_, mem_ran.mpr ⟨_, pe⟩, _, mem_ran.mpr ⟨_, ph⟩, ph, pe⟩
  obtain ⟨F, hf, hF, hsel⟩ := exists_selector_of_definable hj (ran_mem he) hq hex
  refine ⟨F, hf, hF, fun i hi ↦ ?_⟩
  obtain ⟨c, -, ph, pe⟩ := hsel i hi
  rw [apply_eq_of_mem (isFunction_of_isFunc hH) ph, apply_eq_of_mem (isFunction_of_isFunc hE) pe]

end MillerApprox

end

/-! ### Possible initial segments of a name for a real -/

namespace MillerApprox

/-- Agreement of the membership bits strictly below k. -/
def Match (k z x : ZFSet.{u}) : Prop := ∀ j ∈ k, (j ∈ x ↔ j ∈ z)

/-- A generic through c can realize the prescribed finite pattern. -/
def Possible {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M)
    (x i z c : ZFSet.{u}) : Prop :=
  ∃ G, IsGeneric P G ∧ c ∈ G ∧ Match i z (val G x)

end MillerApprox

/-! ### Uniform internal thresholds for a finite family of approximations

The convergence bound can be selected inside the model, increasing it
as needed to dominate both the precision and a fixed pruning cutoff. -/

section

open TransitiveModel

namespace MillerApprox

variable {N : Set ZFSet.{u}} [TransitiveModel N]

variable {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {R : ZFSet.{u} → ZFSet.{u} → Prop} {D J B H I L : ZFSet.{u}} {W : ℕ}

/-- Select a threshold for every precision, above L and the precision itself. -/
theorem padded_threshold (hr : Definable2 N R)
    (ht : ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, m ∈ i → R k i)
    (hl : L ∈ ZFSet.omega) :
    ∃ m ∈ omegaFunsIn N, (∀ k ∈ ZFSet.omega, L ⊆ apply m k ∧ k ⊆ apply m k) ∧
      ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, apply m k ∈ i → R k i := by
  have hw : ZFSet.omega ∈ N := omega_mem
  let Q (k p) := (L ⊆ p ∧ k ⊆ p) ∧ ∀ i ∈ ZFSet.omega, p ∈ i → R k i
  have hq : Definable2 N Q :=
    ((((PureDelta0.subset 0 2).toDefinablePred.spec (trans hw hl)).and
      (PureDelta0.subset 0 1).toDefinablePred).and
      (DefinablePred.ball_const trans hw ((DefinablePred.mem nonempty 2 0).imp
        (hr.reindex (fun | 0 => 1 | _ => 0)))))
  have hx : ∀ k ∈ ZFSet.omega, ∃ p ∈ ZFSet.omega, Q k p := by
    intro k hk
    obtain ⟨p, hp, h⟩ := ht k hk
    refine ⟨_, union_mem_of_isOrdinal isOrdinal_omega
      (union_mem_of_isOrdinal isOrdinal_omega hl hk) hp, ⟨?_, ?_⟩, fun i hi hpi ↦ ?_⟩
    · exact fun _ h' ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h')))
    · exact fun _ h' ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h')))
    exact h _ hi ((isOrdinal_omega.mem hp).mem_of_subset_of_mem (isOrdinal_omega.mem hi)
      (fun _ h' ↦ ZFSet.mem_union.mpr (.inr h')) hpi)
  obtain ⟨m, hm, hF, hsel⟩ := exists_selector_of_definable hw hw hq hx
  exact ⟨m, mem_omegaFunsIn.mpr ⟨hm, hF⟩, fun k hk ↦ (hsel k hk).1,
    fun k hk ↦ (hsel k hk).2⟩

theorem exists_padding (hl : L ∈ ZFSet.omega) :
    ∃ m ∈ omegaFunsIn N, ∀ k ∈ ZFSet.omega, L ⊆ apply m k ∧ k ⊆ apply m k := by
  have hd : Definable2 N (fun k _ ↦ k = k) := (PureDelta0.eq 0 0).toDefinablePred
  obtain ⟨m, hm, h, -⟩ := padded_threshold hd
    (fun _ _ ↦ ⟨_, ZFSet.omega_zero, fun _ _ _ ↦ rfl⟩) hl
  exact ⟨m, hm, h⟩

/-- Thin the selected rows and choose internal thresholds after any
prescribed finite cutoff. -/
theorem thin_selected (hd : D ∈ N) (hi : IsInfiniteSubOmega D) (hh : H ∈ N)
    (hH : ZFSet.IsFunc D I H) (hp : Definable3 N P)
    (hw : ∀ i ∈ D, ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N ZFSet.omega,
      y ⊆ i → P i y (apply H i) → ∃ j, f j = y) :
    ∃ J ∈ N, J ⊆ D ∧ IsInfiniteSubOmega J ∧ ∃ B ∈ N, B ⊆ powersetIn N ZFSet.omega ∧
      B ≠ ∅ ∧ IsFiniteIn N B ∧ ∀ L ∈ ZFSet.omega, ∃ m ∈ omegaFunsIn N,
        (∀ k ∈ ZFSet.omega, L ⊆ apply m k ∧ k ⊆ apply m k) ∧
        ∀ i ∈ J, ∀ k ∈ ZFSet.omega, apply m k ∈ i → ∀ y ∈ powersetIn N i,
          P i y (apply H i) → ∃ w ∈ B, Match k y w := by
  have hω : ZFSet.omega ∈ N := omega_mem
  let X := powersetIn N ZFSet.omega
  let A (i y) := y ⊆ i ∧ ∃ c ∈ ran H, ZFSet.pair i c ∈ H ∧ P i y c
  have ha : Definable2 N A := (PureDelta0.subset 1 0).toDefinablePred.and
    (DefinablePred.bex_const trans (ran_mem hh)
      ((Delta0Pred.pair_mem_const trans nonempty hh 1 0).toDefinable.and
        (hp.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))))
  have hw' : ∀ i ∈ D, ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ X, A i y → ∃ j, f j = y := by
    intro i hii
    obtain ⟨f, hf⟩ := hw i hii
    refine ⟨f, fun y hy h ↦ ?_⟩
    obtain ⟨hyi, c, -, hpair, hpy⟩ := h
    rw [← apply_eq_of_mem (isFunction_of_isFunc hH) hpair] at hpy
    exact hf _ hy hyi hpy
  obtain ⟨J, hj, hjd, hjinf, B, hb, hsub, hne, hfin, he⟩ :=
    MillerConvergence.thin hd hi ha hw'
  let Q (k i) := i ∈ J → ∀ y ∈ X, A i y → ∃ w ∈ B, Match k y w
  have hq : Definable2 N Q := (DefinablePred.mem_const hj 1).imp
    (DefinablePred.ball_const trans (powersetIn_mem hω)
      ((ha.reindex (fun | 0 => 2 | _ => 0)).imp
        (DefinablePred.bex_const trans hb (DefinablePred.ball trans 2
          ((DefinablePred.mem nonempty 0 1).iff (DefinablePred.mem nonempty 0 2))))))
  have ht : ∀ k ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, m ∈ i → Q k i := by
    intro k hk
    obtain ⟨m, hm, h⟩ := he k hk
    refine ⟨m, hm, fun i _ hmi hij y hy hay ↦ ?_⟩
    obtain ⟨w, hw, hm'⟩ := h _ hij hmi y hy hay
    exact ⟨w, hw, fun _ hz ↦ (hm' _ hz).symm⟩
  refine ⟨J, hj, hjd, hjinf, B, hb, hsub, hne, hfin, fun L hl ↦ ?_⟩
  obtain ⟨m, hm, hpad, htest⟩ := padded_threshold hq ht hl
  refine ⟨m, hm, hpad, fun i hij k hk hmi y hy hpy ↦ ?_⟩
  have hiw := hjinf.1 hij
  obtain ⟨hym, hyi⟩ := (mem_powersetIn (trans hω hiw)).mp hy
  have hy' : y ∈ X := (mem_powersetIn hω).mpr
    ⟨hym, fun _ hz ↦ isOrdinal_omega.isTransitive _ hiw (hyi hz)⟩
  have hpair := pair_apply_mem (isFunction_of_isFunc hH) ((dom_eq_of_isFunc hH).symm ▸ hjd hij)
  exact htest _ hk _ hiw hmi hij y hy' ⟨hyi, _, mem_ran.mpr ⟨_, hpair⟩, hpair, hpy⟩

end MillerApprox

end

/-! ### Approximating a coherent name above one Miller node

At each available child select one continuation of bounded width. Thin
the possible rows to a common finite family of limits and graft their
trees above the cutoff required for the current fusion level. Coherence
then gives approximation at every lower precision. -/

section

open TransitiveModel

namespace MillerApprox

variable {N : Set ZFSet.{u}} [TransitiveModel N]

variable {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {T n s I E X : ZFSet.{u}} {W : ℕ}

/-- At one node, preserve the fusion level while arranging a finite family of
approximations with internal thresholds and only countably many continuations.
The node need not be present or splitting. -/
theorem one_cone (hT : IsMillerTree N T) (hn : n ∈ ZFSet.omega)
    (hs : s ∈ finSeqs ZFSet.omega) (hI : I ∈ N) (he : E ∈ N) (hE : ZFSet.IsFunc I X E)
    (hp : Definable3 N P)
    (hcoh : ∀ c ∈ I, ∀ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ⊆ i →
      ∀ z ∈ powersetIn N k, P k z c → ∃ y ∈ powersetIn N i, P i y c ∧ Match k z y)
    (hw : ∀ i ∈ ZFSet.omega, snoc s i ∈ T → ∃ c ∈ I,
      (millerPoset N).Le (apply E c) (millerSubtree T (snoc s i)) ∧
      ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N i, P i y c → ∃ j, f j = y) :
    ∃ S, MillerLeAt N n S T ∧ ∃ B ∈ N, B ⊆ powersetIn N ZFSet.omega ∧
      B ≠ ∅ ∧ IsFiniteIn N B ∧ ∃ m ∈ omegaFunsIn N, ∃ C ∈ N,
        C ⊆ I ∧ IsCountableIn N C ∧ ∃ M0 ∈ ZFSet.omega,
          (∀ k ∈ ZFSet.omega, M0 ⊆ apply m k ∧ k ⊆ apply m k) ∧
          ∀ i ∈ ZFSet.omega, M0 ∈ i → snoc s i ∈ S → ∃ c ∈ C,
            millerSubtree S (snoc s i) ⊆ apply E c ∧ ∀ k ∈ ZFSet.omega,
              apply m k ∈ i → ∀ z ∈ powersetIn N k, P k z c → ∃ y ∈ B, Match k z y := by
  have hω : ZFSet.omega ∈ N := omega_mem
  by_cases hsp : MillerSplit T s
  case neg =>
    obtain ⟨L, h⟩ := not_forall.mp hsp
    obtain ⟨hl, hnone⟩ := not_imp.mp h
    obtain ⟨m, hm, hpad⟩ := exists_padding (N := N) hl
    have h0 := empty_mem N
    refine ⟨T, MillerLeAt.refl hT, insert ∅ ∅, insert_mem h0 h0, ?_, ?_,
      isFiniteIn_insert h0 h0 isFiniteIn_empty, m, hm, ∅, h0, ZFSet.empty_subset _,
      isCountableIn_empty, L, hl, hpad, fun i hi hli hchild ↦
        (hnone ⟨i, hi, hli, hchild⟩).elim⟩
    · intro y hy
      rcases ZFSet.mem_insert_iff.mp hy with rfl | h
      · exact (mem_powersetIn hω).mpr ⟨h0, ZFSet.empty_subset _⟩
      exact (ZFSet.notMem_empty _ h).elim
    intro heq
    have h := ZFSet.mem_insert (∅ : ZFSet.{u}) ∅
    rw [heq] at h
    exact ZFSet.notMem_empty _ h
  have hst := hsp.mem hT hs
  have hsm := trans hT.1 hst
  let D := ZFSet.sep (fun i ↦ snoc s i ∈ T) ZFSet.omega
  have hd : D ∈ N := by
    refine sep_mem_of_definable ?_ hω
    exact (((PureDelta0.snoc_mem 0 1 2).toDefinablePred.spec hT.1).spec hsm)
  have hi : IsInfiniteSubOmega D := by
    refine ⟨ZFSet.sep_subset, fun j hj ↦ ?_⟩
    obtain ⟨i, hi, hji, hc⟩ := hsp _ hj
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hc⟩, hji⟩
  obtain ⟨H, hh, hH, hsel⟩ := select_children hT hsm hI he hE hp hd
    (fun _ h ↦ ZFSet.mem_sep.mp h) hw
  obtain ⟨J, hj, hjd, hiJ, B, hb, hsub, hne, hfin, hlim⟩ :=
    thin_selected hd hi hh hH hp (fun i h ↦ (hsel i h).2)
  obtain ⟨F, hf, hF, heq⟩ := child_trees he hE hh hH hj hjd
  have hle : ∀ i ∈ J, (millerPoset N).Le (apply F i) (millerSubtree T (snoc s i)) := by
    intro i hij
    rw [heq i hij]
    exact (hsel i (hjd hij)).1
  obtain ⟨S, hST, L, hl, hprune⟩ := miller_prune_cone hT hn hst hsp hj hiJ
    (fun _ hij ↦ (ZFSet.mem_sep.mp (hjd hij)).2) hf hF hle
  obtain ⟨m, hm, hpad, htest⟩ := hlim L hl
  have hcnt := countable_ran_of_isFunction hh (isFunction_of_isFunc hH)
    ((dom_eq_of_isFunc hH).symm ▸ isCountableIn_of_subset hd hω hi.1 isCountableIn_omega)
  refine ⟨S, hST, B, hb, hsub, hne, hfin, m, hm, ran H, ran_mem hh, ?_, hcnt,
    L, hl, hpad, fun i hiw hli hchild ↦ ?_⟩
  · intro c hc
    obtain ⟨i, hp⟩ := mem_ran.mp hc
    exact (ZFSet.pair_mem_prod.mp (hH.1 hp)).2
  obtain ⟨hij, hcone⟩ := hprune i hiw hli hchild
  rw [heq i hij] at hcone
  have hpair := pair_apply_mem (isFunction_of_isFunc hH) ((dom_eq_of_isFunc hH).symm ▸ hjd hij)
  refine ⟨apply H i, mem_ran.mpr ⟨i, hpair⟩, hcone, fun k hk hmi z hz hposs ↦ ?_⟩
  have hki : k ⊆ i := fun _ hx ↦
    (isOrdinal_omega.mem hiw).isTransitive _ hmi ((hpad k hk).2 hx)
  obtain ⟨y, hy, hpy, hmatch⟩ :=
    hcoh _ (apply_mem_codomain hH (hjd hij)) _ hk _ hiw hki z hz hposs
  obtain ⟨w, hw, hmatch'⟩ := htest i hij k hk hmi y hy hpy
  exact ⟨w, hw, fun j hj ↦ (hmatch' j hj).trans (hmatch j hj)⟩

end MillerApprox

end

end TopologyByExample.Forcing
