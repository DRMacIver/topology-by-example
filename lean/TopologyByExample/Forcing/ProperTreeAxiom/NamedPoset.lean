/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
import TopologyByExample.Forcing.ProperTreeAxiom.Cardinals
import TopologyByExample.Forcing.Examples.CountablyClosedForcing
public import TopologyByExample.Forcing.ProperTreeAxiom.ChooseName
public import TopologyByExample.Forcing.ProperTreeAxiom.ThinKeeps

/-!
# Names for posets for open colourings which keep a Souslin tree

Collapse the continuum to `ω₁` by countable conditions. In the extension the continuum hypothesis
holds, and an open colouring of the old set `X` of reals which is not `σ`-homogeneous has a proper
poset of finite homogeneous sets which keeps a given Souslin tree `W`. We choose names for these
posets, together with names for injections of `X` into `ω₁`, for all generic filters at once.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- The variables `3`, `2`, `1` give a poset for the open colouring which keeps the tree given by
variable `8`; the variable `0` is a function into `ω₁`. The other variables are parameters. -/
private def Good (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Realize T ocaGoodPosetNamedF (envCons (ρ 3) (envCons (ρ 2) (envCons (ρ 1) (envCons (ρ 4)
    (envCons (ρ 5) (envCons (ρ 0) (envCons (ρ 6) (envCons (ρ 7) fun _ ↦ ρ 12)))))))) ∧
  ForcesAt souslinF T (ρ 3) (ρ 2) (ρ 1) (ρ 8) (ρ 12)

private theorem good_def : PureFormula Good.{u} := by
  refine ((PureFormula.realize ocaGoodPosetNamedF
    (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 4 | 4 => 5 | 5 => 0 | 6 => 6 | 7 => 7 | _ => 12)).and
    ((forcesAt_def souslinF).reindex
      (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 8 | _ => 12))).of_iff fun T _ ρ _ ↦ ?_
  refine and_congr (iff_of_eq (congrArg _ (funext fun i ↦ ?_))) Iff.rfl
  rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i <;> rfl

/-- Some subset of the set given by variable `i` has the property. -/
private def Some (i : ℕ) (R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) (T : Set ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ x ∈ T, x ⊆ ρ i ∧ R T (envCons x ρ)

private theorem some_def (i : ℕ) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hR : PureFormula R) : PureFormula (Some i R) :=
  ((PureDelta0.subset 0 (i + 1)).toPureFormula.and hR).ex.of_iff fun _ _ _ _ ↦ Iff.rfl

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

private theorem name_step {i : ℕ} {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hR : PureFormula R) {c : ℕ → ZFSet.{u}} (hc : ∀ i, c i ∈ M.carrier)
    (hcn : ∀ i, IsName P.P (c i)) {S : ZFSet.{u}} (hS : S ∈ M.carrier) (hi : c i = check P.one S)
    (h : ∀ G (hG : IsGeneric P G), Some i R (M.extend P hG).carrier (val G ∘ c)) :
    ∃ A, (∀ j, envCons A c j ∈ M.carrier) ∧ (∀ j, IsName P.P (envCons A c j)) ∧
      ∀ G (hG : IsGeneric P G), R (M.extend P hG).carrier (val G ∘ envCons A c) := by
  obtain ⟨A, hA, hAn, h⟩ := hR.exists_name P hS hc hcn fun G hG ↦ by
    obtain ⟨x, hx, hs, h⟩ := h G hG
    refine ⟨x, hx, ?_, h⟩
    rwa [Function.comp_apply, hi, val_check hG.one_mem] at hs
  refine ⟨A, fun j ↦ ?_, fun j ↦ ?_, fun G hG ↦ ?_⟩
  · cases j <;> [exact hA; exact hc _]
  · cases j <;> [exact hAn; exact hcn _]
  · convert h G hG using 1
    funext j
    cases j <;> rfl

/-- A poset given by names, with all names of its conditions. -/
private theorem exists_data {A L o : ZFSet.{u}} (hA : A ∈ M.carrier) (hL : L ∈ M.carrier)
    (ho : o ∈ M.carrier) (hAn : IsName P.P A) (hLn : IsName P.P L) (hon : IsName P.P o)
    (h : ∀ G (_ : IsGeneric P G), IsRawForcingPoset (val G A) (val G L) (val G o)) :
    ∃ Q : ForcedPosetData M P, Q.qP = A ∧ Q.qLe = L ∧ Q.qOne = o :=
  ⟨{ B := insert o (niceNamePool M.carrier P.P A)
     qP := A
     qLe := L
     qOne := o
     B_mem := insert_mem ho (niceNamePool_mem P.P_mem hA)
     Q_P_mem := hA
     Q_le_mem := hL
     Q_one_mem := ho
     B_names := fun _ hτ ↦ (ZFSet.mem_insert_iff.mp hτ).elim (fun h ↦ h ▸ hon)
      (fun h ↦ ((mem_niceNamePool P.P_mem hA).mp h).2.2)
     Q_P_name := hAn
     Q_le_name := hLn
     Q_one_name := hon
     Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
     evalPoset := fun {G} hG ↦ ⟨mkForcingPosetOfRaw (M := (M.extend P hG).carrier)
      ⟨A, hA, hAn, rfl⟩ ⟨L, hL, hLn, rfl⟩ ⟨o, ho, hon, rfl⟩ (h G hG), rfl, rfl, rfl⟩
     B_full := fun r hr σ hσ hσn hm ↦
      let ⟨τ, hτ, he⟩ := niceNamePool_full M P hA hAn r hr σ hσ hσn hm
      ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτ), he⟩ }, rfl, rfl, rfl⟩

/-- The parameters: the finite subsets of `X`, the colouring, `ω₁`, the finite sequences of numbers,
the tree, and bounds for the names. -/
private noncomputable def params (T : Set ZFSet.{u}) [TransitiveModel T] (X B W : ZFSet.{u}) :
    ℕ → ZFSet.{u}
  | 0 => ocaFinSubsetsIn T X
  | 1 => B
  | 2 => aleph1In T
  | 3 => finSeqs ZFSet.omega
  | 4 => W
  | 5 => ZFSet.prod (ocaFinSubsetsIn T X) (ocaFinSubsetsIn T X)
  | 6 => X
  | 7 => ZFSet.prod X (aleph1In T)
  | _ => ∅

private theorem Good.spec {T : Set ZFSet.{u}} [TransitiveModel T] {X B W A L o E : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hs : M.carrier ⊆ T) (hB : B ∈ T) (hA : A ∈ T) (hL : L ∈ T) (ho : o ∈ T)
    (hE : E ∈ T)
    (h : Good T (envCons E (envCons o (envCons L (envCons A (params M.carrier X B W)))))) :
    (((∃ hraw : IsRawForcingPoset A L o, IsProperIn T (mkForcingPosetOfRaw hA hL ho hraw)) ∧
      A ⊆ ocaFinSubsetsIn M.carrier X ∧ (∀ q ∈ A, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ A, ∀ q₂ ∈ A, ZFSet.pair q₁ q₂ ∈ L ↔ q₂ ⊆ q₁) ∧
      (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ A, ∃ q ∈ A, ZFSet.pair q p ∈ L ∧
        ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ E)) ∧
      (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q,
        ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ E) ∧
      (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q, ∀ δ₁ ∈ aleph1In M.carrier,
        ∀ δ₂ ∈ aleph1In M.carrier, ZFSet.pair x δ₁ ∈ E → ZFSet.pair x δ₂ ∈ E → δ₁ = δ₂)) ∧
      ForcesAt souslinF T A L o W ∅ := by
  obtain ⟨h, hk⟩ := h
  refine ⟨?_, hk⟩
  change Realize T ocaGoodPosetNamedF (envCons A (envCons L (envCons o
    (envCons (ocaFinSubsetsIn M.carrier X) (envCons B (envCons E (envCons (aleph1In M.carrier)
      (envCons (finSeqs ZFSet.omega) fun _ ↦ ∅)))))))) at h
  rwa [ocaGoodPosetNamedF, realize_and, realize_ocaGoodPosetF hA hL ho hB hE (hs aleph1In_mem),
    realize_ocaInjF (M := T) (hs (ocaFinSubsetsIn_mem hX)) hE (hs aleph1In_mem)] at h

/-- In the extension by the collapse there is a poset for the colouring which keeps `W`. -/
private theorem exists_good {X B W : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hXs : X ⊆ funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u}) (hB : B ∈ M.carrier)
    (hBs : OCABasisSymm B) (hn : ¬ OCASigmaK1HomIn M.carrier X B) (hW : W ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier W) {G : Set ZFSet.{u}}
    (hG : IsGeneric (collapsePoset M.carrier) G) {ρ : ℕ → ZFSet.{u}}
    (hρ : ρ = params M.carrier X B W) :
    Some 0 (Some 6 (Some 8 (Some 10 Good))) (M.extend _ hG).carrier ρ := by
  let P := collapsePoset M.carrier
  let N := M.extend P hG
  have hs : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hCH : CHIn N.carrier := collapsePoset_CH M hG
  have h1 : aleph1In N.carrier = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M P collapsePoset_isSigmaClosed hG
  have hn' : ¬ OCASigmaK1HomIn N.carrier X B :=
    sigmaClosed_preserves_not_ocaSigmaK1HomIn M P collapsePoset_isSigmaClosed hG hX hXs hn
  have hSE : ocaFinSubsetsIn N.carrier X = ocaFinSubsetsIn M.carrier X :=
    ocaFinSubsetsIn_eq_of_extension M P hG hX
  have hXs' : X ⊆ funsIn N.carrier ZFSet.omega.{u} ZFSet.omega.{u} := fun x hx ↦
    (mem_funsIn omega_mem omega_mem).mpr
      ⟨hs (trans hX hx), ((mem_funsIn omega_mem omega_mem).mp (hXs hx)).2⟩
  have hTN : IsBinarySouslinTreeIn N.carrier W :=
    (holds_souslinF_iff (N := N.carrier) (hs hW)).mp
      (keeps_souslinF_of_isCountablyClosedIn M P W hW ((holds_souslinF_iff hW).mpr hT)
        ((isCountablyClosedIn_iff_isSigmaClosed _).mpr collapsePoset_isSigmaClosed) G hG)
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1In_of_chIn hCH (hs hX) hXs'
  obtain ⟨Q, hQt, hQs, hQo, hQl, hQd⟩ :=
    exists_thinOver_poset_of_ch hCH (hs hX) hXs' he hei (hs hB) hBs hn'
  have hQp : IsProperIn N.carrier Q := isProperIn_of_hasCCC Q hQt.hasCCC
  have hk : Keeps souslinF W N Q := fun H hH ↦
    (holds_souslinF_iff (N := (N.extend Q hH).carrier)
      (subset_genericExtension Q hH.one_mem (hs hW))).mpr
      (hQt.isBinarySouslinTreeIn (hs hX) (hs hW) hTN hH)
  have hraw : IsRawForcingPoset Q.P Q.le Q.one := ⟨Q.one_mem_P, Q.le_subset, Q.le_refl,
    fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h', Q.le_one⟩
  rw [h1] at hei hQd
  rw [hSE] at hQs
  have hSM : ocaFinSubsetsIn M.carrier X ∈ M.carrier := ocaFinSubsetsIn_mem hX
  subst hρ
  refine ⟨Q.P, Q.P_mem, hQs, Q.le, Q.le_mem, fun z hz ↦ ?_, Q.one, Q.one_mem, ?_, e, he,
    hei.1.1, ?_, (forcesAt_iff N Q (hs hW)).mpr hk⟩
  · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hQs hp, hQs hq⟩
  · exact ((mem_ocaFinSubsetsIn hX).mp (hQs Q.one_mem_P)).2.1
  change Realize N.carrier ocaGoodPosetNamedF (envCons Q.P (envCons Q.le (envCons Q.one
    (envCons (ocaFinSubsetsIn M.carrier X) (envCons B (envCons e (envCons (aleph1In M.carrier)
      (envCons (finSeqs ZFSet.omega) fun _ ↦ ∅))))))))
  rw [ocaGoodPosetNamedF, realize_and,
    realize_ocaGoodPosetF Q.P_mem Q.le_mem Q.one_mem (hs hB) he (hs aleph1In_mem),
    realize_ocaInjF (M := N.carrier) (hs hSM) he (hs aleph1In_mem)]
  refine ⟨⟨⟨hraw, ?_⟩, hQs, hQo, hQl, hQd⟩, fun q hq x hx ↦ ?_, fun q hq x hx δ₁ _ δ₂ _ h₁ h₂ ↦ ?_⟩
  · rwa [show mkForcingPosetOfRaw Q.P_mem Q.le_mem Q.one_mem hraw = Q by cases Q; rfl]
  · obtain ⟨δ, h, -⟩ := hei.1.2 x (((mem_ocaFinSubsetsIn hX).mp hq).2.1 hx)
    exact ⟨δ, (ZFSet.pair_mem_prod.mp (hei.1.1 h)).2, h⟩
  · obtain ⟨δ, -, hu⟩ := hei.1.2 x (((mem_ocaFinSubsetsIn hX).mp hq).2.1 hx)
    exact (hu δ₁ h₁).trans (hu δ₂ h₂).symm

/-- **Names for posets for open colourings which keep a tree.** After the collapse of the continuum
an open colouring of `X` which is not `σ`-homogeneous has a proper poset of finite homogeneous sets
which keeps the Souslin tree `W`, given by names. The name `E` gives a function from `X` to `ω₁`
which is not bounded on the generic homogeneous set. -/
theorem collapsePoset_exists_keeping_poset (M : CTM.{u}) {X B W : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hXs : X ⊆ funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u}) (hB : B ∈ M.carrier)
    (hBs : OCABasisSymm B) (hn : ¬ OCASigmaK1HomIn M.carrier X B) (hW : W ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier W) :
    ∃ Q : ForcedPosetData M (collapsePoset M.carrier), ∃ E ∈ M.carrier,
      IsName (collapsePoset M.carrier).P E ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
        (IsProperIn (M.extend (collapsePoset M.carrier) hG).carrier (Q.eval hG) ∧
        (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
        (∀ q ∈ (Q.eval hG).P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
        (∀ q₁ ∈ (Q.eval hG).P, ∀ q₂ ∈ (Q.eval hG).P, (Q.eval hG).Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
        (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
          ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧
            ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q,
          ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q, ∀ δ₁ ∈ aleph1In M.carrier,
          ∀ δ₂ ∈ aleph1In M.carrier,
            ZFSet.pair x δ₁ ∈ val G E → ZFSet.pair x δ₂ ∈ val G E → δ₁ = δ₂)) ∧
        ∀ H (hH : IsGeneric (Q.eval hG) H),
          IsBinarySouslinTreeIn ((M.extend _ hG).extend _ hH).carrier W := by
  let P := collapsePoset M.carrier
  have hS : ocaFinSubsetsIn M.carrier X ∈ M.carrier := ocaFinSubsetsIn_mem hX
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  let c₀ := params M.carrier X B W
  have hc₀ (i) : c₀ i ∈ M.carrier := by
    rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
    exacts [hS, hB, h1, hF, hW, prod_mem hS hS, hX, prod_mem hX h1, empty_mem _]
  let c (i : ℕ) : ZFSet.{u} := check P.one (c₀ i)
  have hc (i) : c i ∈ M.carrier := check_mem P.one_mem (hc₀ i)
  have hcn (i) : IsName P.P (c i) := isName_check P.one_mem_P _
  have hv {G} (hG : IsGeneric P G) : val G ∘ c = c₀ := funext fun i ↦ val_check hG.one_mem _
  have hg : PureFormula Good.{u} := good_def
  obtain ⟨A, hcA, hnA, hA⟩ := name_step (some_def 6 (some_def 8 (some_def 10 hg))) hc hcn hS rfl
    fun G hG ↦ exists_good hX hXs hB hBs hn hW hT hG (hv hG)
  obtain ⟨L, hcL, hnL, hL⟩ := name_step (some_def 8 (some_def 10 hg)) hcA hnA (prod_mem hS hS)
    rfl hA
  obtain ⟨o, hco, hno, ho⟩ := name_step (some_def 10 hg) hcL hnL hX rfl hL
  obtain ⟨E, hcE, hnE, hE⟩ := name_step hg hco hno (prod_mem hX h1) rfl ho
  have hs {G} (hG : IsGeneric P G) : M.carrier ⊆ (M.extend P hG).carrier :=
    subset_genericExtension P hG.one_mem
  have hm {G} (hG : IsGeneric P G) (i) : val G (envCons E (envCons o (envCons L
      (envCons A c))) i) ∈ (M.extend P hG).carrier := ⟨_, hcE i, hnE i, rfl⟩
  have key {G} (hG : IsGeneric P G) : Good (M.extend P hG).carrier (envCons (val G E)
      (envCons (val G o) (envCons (val G L) (envCons (val G A) c₀)))) := by
    convert hE G hG using 1
    funext i
    rcases i with _ | _ | _ | _ | i
    exacts [rfl, rfl, rfl, rfl, (congrFun (hv hG) i).symm]
  obtain ⟨Q, hQ₁, hQ₂, hQ₃⟩ := exists_data (hcE 3) (hcE 2) (hcE 1) (hnE 3) (hnE 2) (hnE 1)
    fun G hG ↦ ((key hG).spec (T := (M.extend P hG).carrier) hX (hs hG) (hs hG hB) (hm hG 3)
      (hm hG 2) (hm hG 1) (hm hG 0)).1.1.1.choose
  refine ⟨Q, E, hcE 0, hnE 0, fun G hG ↦ ?_⟩
  obtain ⟨⟨⟨⟨hraw, hp⟩, hsub, ho, hl, hd⟩, ht, hf⟩, hk⟩ := (key hG).spec
    (T := (M.extend P hG).carrier) hX (hs hG) (hs hG hB) (hm hG 3) (hm hG 2) (hm hG 1) (hm hG 0)
  have e₁ : (Q.eval hG).P = val G A := by rw [Q.eval_P, hQ₁]; rfl
  have e₂ : (Q.eval hG).le = val G L := by rw [Q.eval_le, hQ₂]; rfl
  have e₃ : (Q.eval hG).one = val G o := by rw [Q.eval_one, hQ₃]; rfl
  have hWG : W ∈ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem hW
  refine ⟨⟨?_, e₁ ▸ hsub, e₁ ▸ ho, ?_, ?_, ht, hf⟩, fun H hH ↦ ?_⟩
  · convert hp using 1
    exact forcingPoset_ext e₁ e₂ e₃
  · unfold ForcingPoset.Le
    rw [e₁, e₂]
    exact hl
  · unfold ForcingPoset.Le
    rw [e₁, e₂]
    exact hd
  · exact (holds_souslinF_iff (N := ((M.extend P hG).extend _ hH).carrier)
      (subset_genericExtension _ hH.one_mem hWG)).mp
      ((keeps_of_forcesAt (Q.eval hG) hWG e₁ e₂ e₃).mp hk H hH)

end TopologyByExample.Forcing
