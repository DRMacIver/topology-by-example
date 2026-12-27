/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Collapse.CH
public import TopologyByExample.Forcing.OpenColouring.PointPoset
public import TopologyByExample.Forcing.ProperTreeAxiom.Kept
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Internal.FiniteSubsets
import TopologyByExample.Forcing.Iteration.NamedPoset
import TopologyByExample.Forcing.OpenColouring.SigmaClosed

/-!
# Names for posets for open colourings

Collapse the continuum to `ω₁` by countable conditions. In the extension the continuum hypothesis
holds, and an open colouring of the old set `X` of reals which is not `σ`-homogeneous has a ccc
poset of finite homogeneous sets. We choose one name for these posets, together with a name for an
injection of `X` into `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- The poset `Q` of the model `N` is proper. Its conditions are finite subsets of `X` in `S` whose
pairs have the first colour, ordered by reverse inclusion. The function `E` from `X` to `w` is not
bounded on the generic set. -/
structure IsPointPoset (N : Set ZFSet.{u}) [TransitiveModel N] (S B X w E : ZFSet.{u})
    (Q : ForcingPoset N) : Prop where
  proper : IsProperIn N Q
  subset : Q.P ⊆ S
  openPair : ∀ q ∈ Q.P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y
  le_iff : ∀ p ∈ Q.P, ∀ q ∈ Q.P, Q.Le p q ↔ q ⊆ p
  unbounded : ∀ γ ∈ w, ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧ ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ E
  isFunc : ZFSet.IsFunc X w E

/-- Under `CH`, a set of reals has at most `ℵ₁` elements. -/
theorem hasInjectionIn_aleph1In_of_chIn {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M)
    {X : ZFSet.{u}} (hX : X ∈ M) (hXs : X ⊆ funsIn M ZFSet.omega.{u} ZFSet.omega.{u}) :
    HasInjectionIn M X (aleph1In M) := by
  have hω := omega_mem (M := M)
  have h1 := aleph1In_mem (M := M)
  refine hasInjectionIn_trans hX (funsIn_mem hω h1) h1 (hasInjectionIn_of_subset hX fun f hf ↦ ?_)
    (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)
  obtain ⟨hfM, hf⟩ := (mem_funsIn hω hω).mp (hXs hf)
  refine (mem_funsIn hω h1).mpr ⟨hfM, fun z hz ↦ ?_, hf.2⟩
  obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hn, omega_subset_aleph1In hm⟩

/-- The variables `3`, `2`, `1` give a poset for the open colouring which keeps `φ` at the variable
`9`, and the variable `0` is a function into `ω₁`. The other variables are parameters. -/
private def Good (φ : ZFFormula) (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (Realize T (isProperPosetF 0 1 2) (ρ ∘ fun | 0 => 3 | 1 => 2 | _ => 1) ∧
    ForcesAt φ T (ρ 3) (ρ 2) (ρ 1) (ρ 9) (ρ 10)) ∧ ρ 3 ⊆ ρ 4 ∧
  (∀ q ∈ ρ 3, ∀ x ∈ q, ∀ y ∈ q, x ≠ y →
    ∃ s ∈ ρ 8, ∃ t ∈ ρ 8, ZFSet.pair s t ∈ ρ 5 ∧ s ⊆ x ∧ t ⊆ y) ∧
  (∀ p ∈ ρ 3, ∀ q ∈ ρ 3, ZFSet.pair p q ∈ ρ 2 ↔ q ⊆ p) ∧
  (∀ γ ∈ ρ 7, ∀ p ∈ ρ 3, ∃ q ∈ ρ 3, ZFSet.pair q p ∈ ρ 2 ∧
    ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ ρ 0) ∧ ZFSet.IsFunc (ρ 6) (ρ 7) (ρ 0)

private theorem good_def (φ : ZFFormula) : PureFormula (Good.{u} φ) := by
  refine ((PureFormula.realize (isProperPosetF 0 1 2) _).and ((forcesAt_def φ).reindex
    (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 9 | _ => 10))).and (PureDelta0.toPureFormula ?_)
  exact (PureDelta0.subset 3 4).and (((PureDelta0.ball 3 (.ball 0 (.ball 1
    ((PureDelta0.eq 1 0).not.imp (.bex 11 (.bex 12 ((PureDelta0.pair_mem 1 0 10).and
      ((PureDelta0.subset 1 3).and (.subset 0 2)))))))))).and
    ((PureDelta0.ball 3 (.ball 4 ((PureDelta0.pair_mem 1 0 4).iff (.subset 0 1)))).and
      ((PureDelta0.ball 7 (.ball 4 (.bex 5 ((PureDelta0.pair_mem 0 1 5).and
        (.bex 0 (.ball 3 (PureDelta0.pair_mem 1 0 5).not)))))).and (.isFunc 6 7 0))))

variable {M : CTM.{u}}

/-- The parameters: the finite subsets of `X`, the colouring, `X`, `ω₁`, the finite sequences of
numbers and `W`. -/
private noncomputable def params (T : Set ZFSet.{u}) [TransitiveModel T] (X B W : ZFSet.{u}) :
    ℕ → ZFSet.{u}
  | 0 => nsvFinSubsetsIn T X
  | 1 => B
  | 2 => X
  | 3 => aleph1In T
  | 4 => finSeqs ZFSet.omega
  | 5 => W
  | _ => ∅

private theorem good_iff {φ : ZFFormula} {N : CTM.{u}} {X B W A L o E : ZFSet.{u}}
    (hA : A ∈ N.carrier) (hL : L ∈ N.carrier) (ho : o ∈ N.carrier) (hW : W ∈ N.carrier) :
    Good φ N.carrier (envCons E (envCons o (envCons L (envCons A (params M.carrier X B W))))) ↔
      ∃ hraw : IsRawForcingPoset A L o, IsPointPoset N.carrier (nsvFinSubsetsIn M.carrier X) B X
        (aleph1In M.carrier) E (mkForcingPosetOfRaw hA hL ho hraw) ∧
        Keeps φ W N (mkForcingPosetOfRaw hA hL ho hraw) := by
  unfold Good
  rw [realize_isProperPosetF (M := N.carrier) (iP := 0) (ile := 1) (ione := 2) hA hL ho]
  constructor
  · rintro ⟨⟨⟨hraw, hp⟩, hk⟩, h₁, h₂, h₃, h₄, h₅⟩
    exact ⟨hraw, ⟨hp, h₁, h₂, h₃, h₄, h₅⟩, (forcesAt_iff N _ hW).mp hk⟩
  · rintro ⟨hraw, h, hk⟩
    exact ⟨⟨⟨hraw, h.proper⟩, (forcesAt_iff N _ hW).mpr hk⟩, h.subset, h.openPair, h.le_iff,
      h.unbounded, h.isFunc⟩

/-- **Names for posets for open colourings.** After the collapse of the continuum an open colouring
of `X` which is not `σ`-homogeneous has a proper poset of finite homogeneous sets, given by a name.
The name `E` gives a function from `X` to `ω₁` which is not bounded on the generic homogeneous set.
The poset keeps the property `φ` of `W` if all posets do which have no uncountable antichains in
larger models. -/
theorem collapsePoset_exists_pointPoset {X B W : ZFSet.{u}} {φ : ZFFormula} (hX : X ∈ M.carrier)
    (hXs : X ⊆ funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u}) (hB : B ∈ M.carrier)
    (hBs : OCABasisSymm B) (hn : ¬ OCASigmaK1HomIn M.carrier X B) (hW : W ∈ M.carrier)
    (hk : ∀ G (hG : IsGeneric (collapsePoset M.carrier) G)
      (Q : ForcingPoset (M.extend _ hG).carrier), ThinOver X Q → Keeps φ W (M.extend _ hG) Q) :
    ∃ Q : ForcedPosetData M (collapsePoset M.carrier), ∃ E ∈ M.carrier,
      IsName (collapsePoset M.carrier).P E ∧
      ∀ G (hG : IsGeneric (collapsePoset M.carrier) G),
        IsPointPoset (M.extend _ hG).carrier (nsvFinSubsetsIn M.carrier X) B X
          (aleph1In M.carrier) (val G E) (Q.eval hG) ∧ Keeps φ W (M.extend _ hG) (Q.eval hG) := by
  let P := collapsePoset M.carrier
  let c₀ := params M.carrier X B W
  have hc₀ (i) : c₀ i ∈ M.carrier := by
    rcases i with _ | _ | _ | _ | _ | _ | i
    exacts [nsvFinSubsetsIn_mem hX, hB, hX, aleph1In_mem, finSeqs_mem_of_mem omega_mem, hW,
      empty_mem _]
  let c (i : ℕ) : ZFSet.{u} := check P.one (c₀ i)
  have hc (i) : c i ∈ M.carrier := check_mem P.one_mem (hc₀ i)
  have hcn (i) : IsName P.P (c i) := isName_check P.one_mem_P _
  have hv {G} (hG : IsGeneric P G) : val G ∘ c = c₀ := funext fun i ↦ val_check hG.one_mem _
  have hs {G} (hG : IsGeneric P G) : M.carrier ⊆ (M.extend P hG).carrier :=
    subset_genericExtension P hG.one_mem
  have h₀ := good_def.{u} φ
  have h₁ : PureFormula (SomeSet (Good.{u} φ)) := h₀.ex.of_iff fun _ _ _ _ ↦ Iff.rfl
  have h₂ : PureFormula (SomeSet (SomeSet (Good.{u} φ))) := h₁.ex.of_iff fun _ _ _ _ ↦ Iff.rfl
  have h₃ : PureFormula (SomeSet (SomeSet (SomeSet (Good.{u} φ)))) :=
    h₂.ex.of_iff fun _ _ _ _ ↦ Iff.rfl
  obtain ⟨A, hcA, hnA, hA⟩ := PureFormula.exists_name_cons (P := P) h₃ hc hcn fun G hG ↦ by
    -- the poset in one extension
    let N := M.extend P hG
    have h1 : aleph1In N.carrier = aleph1In M.carrier :=
      sigmaClosed_aleph1In_eq M P collapsePoset_isSigmaClosed hG
    have hXs' : X ⊆ funsIn N.carrier ZFSet.omega.{u} ZFSet.omega.{u} := fun x hx ↦
      (mem_funsIn omega_mem omega_mem).mpr
        ⟨hs hG (trans hX hx), ((mem_funsIn omega_mem omega_mem).mp (hXs hx)).2⟩
    have hCH : CHIn N.carrier := collapsePoset_CH M hG
    obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1In_of_chIn hCH (hs hG hX) hXs'
    obtain ⟨Q, hQt, hQs, hQo, hQl, hQd⟩ := exists_thinOver_poset_of_ch hCH (hs hG hX) hXs' he hei
      (hs hG hB) hBs (sigmaClosed_preserves_not_ocaSigmaK1HomIn M P collapsePoset_isSigmaClosed hG
        hX hXs hn)
    rw [h1] at hei hQd
    rw [nsvFinSubsetsIn_eq_of_subset (hs hG) hX] at hQs
    have hraw : IsRawForcingPoset Q.P Q.le Q.one := ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
      fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h', Q.le_one⟩
    have he' : mkForcingPosetOfRaw Q.P_mem Q.le_mem Q.one_mem hraw = Q :=
      ForcingPoset.ext_fields rfl rfl rfl
    rw [hv hG]
    exact ⟨Q.P, Q.P_mem, Q.le, Q.le_mem, Q.one, Q.one_mem, e, he,
      (good_iff Q.P_mem Q.le_mem Q.one_mem (hs hG hW)).mpr ⟨hraw, he'.symm ▸
        ⟨isProperIn_of_hasCCC Q hQt.hasCCC, hQs, hQo, hQl, hQd, hei.1⟩, he'.symm ▸ hk G hG Q hQt⟩⟩
  obtain ⟨L, hcL, hnL, hL⟩ := PureFormula.exists_name_cons h₂ hcA hnA hA
  obtain ⟨o, hco, hno, ho⟩ := PureFormula.exists_name_cons h₁ hcL hnL hL
  obtain ⟨E, hcE, hnE, hE⟩ := PureFormula.exists_name_cons h₀ hco hno ho
  have hm {G} (hG : IsGeneric P G) (i) : val G (envCons E (envCons o (envCons L
      (envCons A c))) i) ∈ (M.extend P hG).carrier := ⟨_, hcE i, hnE i, rfl⟩
  have key {G} (hG : IsGeneric P G) := (good_iff (φ := φ) (M := M) (N := M.extend P hG) (X := X)
      (B := B) (E := val G E) (hm hG 3) (hm hG 2) (hm hG 1) (hs hG hW)).mp (by
    convert hE G hG using 1
    funext i
    rcases i with _ | _ | _ | _ | i
    exacts [rfl, rfl, rfl, rfl, (congrFun (hv hG) i).symm])
  obtain ⟨Q, hQ₁, hQ₂, hQ₃, -⟩ := ForcedPosetData.exists_of_names
    (hcE 3) (hcE 2) (hcE 1) (hnE 3) (hnE 2) (hnE 1) fun G hG ↦ (key hG).choose
  refine ⟨Q, E, hcE 0, hnE 0, fun G hG ↦ ?_⟩
  have he : Q.eval hG = mkForcingPosetOfRaw (hm hG 3) (hm hG 2) (hm hG 1) (key hG).choose :=
    ForcingPoset.ext_fields (by rw [Q.eval_P, hQ₁]; rfl) (by rw [Q.eval_le, hQ₂]; rfl)
      (by rw [Q.eval_one, hQ₃]; rfl)
  exact he ▸ (key hG).choose_spec

end TopologyByExample.Forcing
