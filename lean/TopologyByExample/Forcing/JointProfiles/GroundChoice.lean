/-
Copyright (c) 2026 David R. MacIver, 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Definability.ClassChoice
public import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.Cohen.ChainCondition
import TopologyByExample.Forcing.Cohen.ClubGuessing
import TopologyByExample.Forcing.Cohen.NSVTower
import TopologyByExample.Forcing.CountablyClosed.Diamond
import TopologyByExample.Forcing.CountablyClosed.DiamondNames
import TopologyByExample.Forcing.CountablyClosed.Models
import TopologyByExample.Forcing.Proper.AlephTwoChain

/-!
# Ground models with a definable choice

In a model `V` of the axiom of constructibility there is a definable choice of a member for each
nonempty definable class which depends on a parameter: take the first level of the constructible
hierarchy which contains a member of the class, and the first member in the canonical order of this
level. In a generic extension of such a model we choose in this way a name in the ground model. So
the extension has a definable choice too, with the generic filter as a parameter.

* `HasDefinableChoice`: the property.
* `hasDefinableChoice_extend`: it holds in the generic extensions of models of `V = L`.
* `exists_isGround_choice`: there is a model with this property in which the diamond principle and
  `2^ℵ₁ > ℵ₂` hold.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
The extension was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-! ### Levels of the constructible hierarchy -/

/-- The set `X` is the level with the number `δ`, and `Y` is its canonical order. -/
private def IsLevel (V : Set ZFSet.{u}) (δ X Y : ZFSet.{u}) : Prop :=
  ∃ L ∈ V, IsLOrderSeq V ZFSet.omega codedFormulas formOrder δ L ∧
    ZFSet.pair δ (ZFSet.pair X Y) ∈ L

private theorem isLOrderSeq_mono {V W : Set ZFSet.{u}} (h : V ⊆ W) {w C O α L : ZFSet.{u}}
    (hL : IsLOrderSeq V w C O α L) : IsLOrderSeq W w C O α L := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hL
  exact ⟨h1, h2, h3, h4, fun β hβ X Y hXY X' Y' hXY' ↦
    let ⟨F, hF, S, hS, h'⟩ := h5 β hβ X Y hXY X' Y' hXY'
    ⟨F, h hF, S, h hS, h'⟩, h6⟩

section Levels

variable {V : Set ZFSet.{u}} [TransitiveModel V]

omit [TransitiveModel V] in
private theorem IsLevel.eq {δ X Y : ZFSet.{u}} (h : IsLevel V δ X Y) :
    ∃ α : Ordinal.{u}, δ = α.toZFSet ∧ X = lStage α ∧ Y = lOrder α := by
  obtain ⟨L, -, hL, hXY⟩ := h
  have hδ := hL.1
  refine ⟨δ.rank, hδ.toZFSet_rank_eq.symm, ?_⟩
  rw [← hδ.toZFSet_rank_eq] at hL hXY
  rw [isLOrderSeq_eq hL] at hXY
  exact ZFSet.pair_inj.mp ((pair_mem_lOrderSeq le_rfl).mp hXY)

/-- The model contains all sets which belong to the levels below its height. -/
private structure HasLevels (V : Set ZFSet.{u}) (M : Set ZFSet.{u}) : Prop where
  codes : codedFormulas.{u} ∈ V
  order : formOrder.{u} ∈ V
  level : ∀ α : Ordinal.{u}, α.toZFSet ∈ V → IsLevel V α.toZFSet (lStage α) (lOrder α)
  mem : ∀ α : Ordinal.{u}, α.toZFSet ∈ V → lStage α ∈ V ∧ lOrder α ∈ V
  sub : ∀ α : Ordinal.{u}, α.toZFSet ∈ V → ∀ x ∈ lStage α, x ∈ M
  cover : ∀ x ∈ M, ∃ α : Ordinal.{u}, α.toZFSet ∈ V ∧ x ∈ lStage α

omit [TransitiveModel V] in
private theorem hasLevels_of_axL {M : Set ZFSet.{u}} [TransitiveModel M]
    (h : Satisfies M axL.{u}) (hMV : M ⊆ V)
    (ho : ∀ δ ∈ V, ZFSet.IsOrdinal δ → δ ∈ M) : HasLevels V M := by
  have hs := (satisfies_axL_iff trans (empty_mem M)).mp h
  obtain ⟨-, hC, -, hO, hl, hm⟩ := condensation_class trans hs
  have hoM {α : Ordinal.{u}} (hα : α.toZFSet ∈ V) : α.toZFSet ∈ M :=
    ho _ hα (ZFSet.isOrdinal_toZFSet α)
  obtain ⟨hPair, hUn, w, hw, rfl, C, -, hIsC, D, -, hIsD, O, -, hIsO, -, -, -, -, hSeq, -⟩ := hs
  have hPair' : ∀ a ∈ M, ∀ b ∈ M, ({a, b} : ZFSet.{u}) ∈ M := fun a ha b hb ↦
    let ⟨u, hu, he⟩ := hPair a ha b hb; he ▸ hu
  have hUn' : ∀ a ∈ M, ZFSet.sUnion a ∈ M := fun a ha ↦ let ⟨u, hu, he⟩ := hUn a ha; he ▸ hu
  obtain rfl : C = codedFormulas := (isCodedFormulas_iff trans hw hPair' hUn').mp hIsC
  obtain rfl : D = formDepth := isFormDepth_iff.mp hIsD
  obtain rfl : O = formOrder := isFormOrder_iff.mp hIsO
  refine ⟨hMV hC, hMV hO, fun α hα ↦ ?_, fun α hα ↦ ⟨hMV (hl α (hoM hα)).2.1,
    hMV (hl α (hoM hα)).2.2⟩, fun α hα x hx ↦ (hm x).mpr ⟨α, hoM hα, hx⟩, fun x hx ↦
      let ⟨α, hα, h⟩ := (hm x).mp hx; ⟨α, hMV hα, h⟩⟩
  obtain ⟨L, hL, hIsL⟩ := hSeq _ (hoM hα) (ZFSet.isOrdinal_toZFSet α)
  refine ⟨L, hMV hL, isLOrderSeq_mono hMV hIsL, ?_⟩
  rw [isLOrderSeq_eq hIsL]
  exact (pair_mem_lOrderSeq le_rfl).mpr rfl

private theorem HasLevels.level_def {M : Set ZFSet.{u}} (h : HasLevels V M) :
    Definable3 V (IsLevel V) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hC := h.codes
  have hO := h.order
  have he (c : ZFSet.{u}) (hc : c ∈ V) : Definable1 V (· = c) := by zfdef
  have h5 := (pureFormula_isLOrderSeq.{u} 2 1 0 3 4).toDefinablePred (M := V)
  have hd : Definable2 V fun δ L ↦ ∃ w ∈ V, w = ZFSet.omega ∧ ∃ C ∈ V, C = codedFormulas ∧
      ∃ O ∈ V, O = formOrder ∧ IsLOrderSeq V w C O δ L :=
    .ex (.and (he _ hw) (.ex (.and (he _ hC) (.ex (.and (he _ hO) h5)))))
  have hd' : Definable2 V fun δ L ↦ IsLOrderSeq V ZFSet.omega codedFormulas formOrder δ L :=
    hd.of_iff fun ρ _ ↦ ⟨fun ⟨_, _, h1, _, _, h2, _, _, h3, h⟩ ↦ h1 ▸ h2 ▸ h3 ▸ h,
      fun h ↦ ⟨_, hw, rfl, _, hC, rfl, _, hO, rfl, h⟩⟩
  unfold IsLevel
  zfdef [hd']

/-- **Choice in the levels.** If each parameter `p` has some `x` in the levels with `W p x`, then
the first one is a definable function of `p`. -/
private theorem HasLevels.choice {M : Set ZFSet.{u}} (h : HasLevels V M)
    {W : ZFSet.{u} → ZFSet.{u} → Prop} (hW : Definable2 V W) (hex : ∀ p ∈ V, ∃ x ∈ M, W p x) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V R ∧ (∀ p ∈ V, ∃! x, R p x) ∧
      ∀ p x, R p x → x ∈ M ∧ x ∈ V ∧ W p x := by
  have hl := h.level_def
  let R (p x : ZFSet.{u}) : Prop := ∃ δ ∈ V, ∃ X ∈ V, ∃ Y ∈ V, IsLevel V δ X Y ∧ x ∈ X ∧ W p x ∧
    (∀ δ' ∈ δ, ∀ X' ∈ V, ∀ Y' ∈ V, IsLevel V δ' X' Y' → ∀ x' ∈ X', ¬ W p x') ∧
    ∀ x' ∈ X, W p x' → ZFSet.pair x' x ∉ Y
  refine ⟨R, by unfold R; zfdef [hl, hW], fun p hp ↦ ?_, ?_⟩
  · -- The first level with a witness, and the first witness in this level.
    let A : Set Ordinal.{u} := {α | α.toZFSet ∈ V ∧ ∃ x ∈ lStage α, W p x}
    have hA : A.Nonempty := by
      obtain ⟨x, hx, hpx⟩ := hex p hp
      obtain ⟨α, hα, hxα⟩ := h.cover x hx
      exact ⟨α, hα, x, hxα, hpx⟩
    obtain ⟨hα, x₀, hx₀, hpx₀⟩ := csInf_mem hA
    let α := sInf A
    obtain ⟨-, -, -, htri, hwf⟩ := isStrictWellOrder_lOrder α
    let B : Set {z : ZFSet.{u} // z ∈ lStage α} := {z | W p z.val}
    have hB : B.Nonempty := ⟨⟨x₀, hx₀⟩, hpx₀⟩
    have hBm := hwf.min_mem B hB
    have hBl := fun z hz ↦ hwf.not_lt_min B (x := z) hz
    have hlow {δ' X' Y' : ZFSet.{u}} (hδ' : δ' ∈ α.toZFSet) (hX' : IsLevel V δ' X' Y') :
        ∀ x' ∈ X', ¬ W p x' := by
      obtain ⟨β, rfl, rfl, rfl⟩ := hX'.eq
      intro x' hx' hpx'
      exact notMem_of_lt_csInf' (Ordinal.toZFSet_mem_toZFSet_iff.mp hδ')
        ⟨trans hα hδ', x', hx', hpx'⟩
    refine ⟨(hwf.min B hB).val, ⟨α.toZFSet, hα, _, (h.mem α hα).1, _, (h.mem α hα).2, h.level α hα,
      (hwf.min B hB).property, hBm, fun δ' hδ' X' _ Y' _ hX' ↦ hlow hδ' hX', fun x' hx' hpx' ↦
        hBl ⟨x', hx'⟩ hpx'⟩, ?_⟩
    rintro y ⟨δ, hδ, X, hX, Y, hY, hlev, hyX, hpy, hlo, hmin⟩
    obtain ⟨β, rfl, rfl, rfl⟩ := hlev.eq
    have hαβ : α ≤ β := csInf_le' ⟨hδ, y, hyX, hpy⟩
    obtain rfl : α = β := by
      refine hαβ.antisymm (not_lt.mp fun hlt ↦ ?_)
      exact hlo _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr hlt) _ (h.mem α hα).1 _ (h.mem α hα).2
        (h.level α hα) _ hx₀ hpx₀
    rcases htri y hyX _ (hwf.min B hB).property with h' | h' | h'
    · exact (hBl ⟨y, hyX⟩ hpy h').elim
    · exact h'
    · exact (hmin _ (hwf.min B hB).property hBm h').elim
  · rintro p x ⟨δ, hδ, X, hX, Y, -, hlev, hx, hpx, -⟩
    obtain ⟨β, rfl, rfl, rfl⟩ := hlev.eq
    exact ⟨h.sub β hδ x hx, trans hX hx, hpx⟩

end Levels

/-! ### Values of names -/

/-- The set `e` consists of pairs of names and their values. -/
private def IsEval (g e : ZFSet.{u}) : Prop :=
  ∀ s ∈ e, ∀ σ v, s = ZFSet.pair σ v →
    (∀ y ∈ v, ∃ ρ q, q ∈ g ∧ ZFSet.pair ρ q ∈ σ ∧ ZFSet.pair ρ y ∈ e) ∧
    ∀ ρ q, q ∈ g → ZFSet.pair ρ q ∈ σ → ∃ y ∈ v, ZFSet.pair ρ y ∈ e

private theorem IsEval.eq {G : Set ZFSet.{u}} {g e : ZFSet.{u}} (hg : ∀ x, x ∈ g ↔ x ∈ G)
    (he : IsEval g e) (σ : ZFSet.{u}) : ∀ v, ZFSet.pair σ v ∈ e → v = val G σ := by
  suffices h : ∀ r : Ordinal.{u}, ∀ σ, σ.rank = r → ∀ v, ZFSet.pair σ v ∈ e → v = val G σ from
    h _ σ rfl
  intro r
  induction r using WellFoundedLT.induction with
  | ind r ih =>
    rintro σ rfl v hv
    obtain ⟨h1, h2⟩ := he _ hv σ v rfl
    ext y
    rw [mem_val]
    constructor
    · intro hy
      obtain ⟨ρ, q, hq, hρ, hρy⟩ := h1 y hy
      exact ⟨ρ, q, hρ, (hg q).mp hq, (ih _ (rank_lt_of_pair_mem_left hρ) ρ rfl y hρy).symm⟩
    · rintro ⟨ρ, q, hρ, hq, rfl⟩
      obtain ⟨y, hy, hρy⟩ := h2 ρ q ((hg q).mpr hq) hρ
      rwa [ih _ (rank_lt_of_pair_mem_left hρ) ρ rfl y hρy] at hy

section Extension

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- The value of a name of the ground model is given by a definable relation. -/
private theorem exists_eval_def : ∃ R : ZFSet.{u} → ZFSet.{u} → Prop,
    Definable2 (M.extend P hG).carrier R ∧ (∀ τ x, R τ x → x = val G τ) ∧
      ∀ τ ∈ M.carrier, IsName P.P τ → R τ (val G τ) := by
  let N := M.extend P hG
  have hΓ : genericSet P G ∈ N.carrier := genericSet_mem_genericExtension P hG.toIsFilter
  have hg (x : ZFSet.{u}) : x ∈ genericSet P G ↔ x ∈ G := mem_genericSet hG.toIsFilter.subset
  have hd : Definable1 N.carrier (IsEval (genericSet P G)) := by
    let E' (e : ZFSet.{u}) : Prop := ∀ σ ∈ N.carrier, ∀ v ∈ N.carrier, ZFSet.pair σ v ∈ e →
      (∀ y ∈ v, ∃ ρ ∈ N.carrier, ∃ q ∈ genericSet P G, ZFSet.pair ρ q ∈ σ ∧
        ZFSet.pair ρ y ∈ e) ∧
      ∀ ρ ∈ N.carrier, ∀ q ∈ genericSet P G, ZFSet.pair ρ q ∈ σ → ∃ y ∈ v, ZFSet.pair ρ y ∈ e
    have hE' : Definable1 N.carrier E' := by unfold E'; zfdef
    refine hE'.of_iff fun ρ hρ ↦ ?_
    have hl {a b c : ZFSet.{u}} (h : ZFSet.pair a b ∈ c) (hc : c ∈ N.carrier) :
        a ∈ N.carrier ∧ b ∈ N.carrier := by
      have h' : ({a, b} : ZFSet.{u}) ∈ N.carrier :=
        TransitiveModel.trans (TransitiveModel.trans hc h) (by
          rw [ZFSet.pair]
          exact ZFSet.mem_pair.mpr (.inr rfl))
      exact ⟨TransitiveModel.trans h' (ZFSet.mem_pair.mpr (.inl rfl)),
        TransitiveModel.trans h' (ZFSet.mem_pair.mpr (.inr rfl))⟩
    constructor
    · rintro h _ hs σ v rfl
      obtain ⟨hσ, hv⟩ := hl hs (hρ 0)
      obtain ⟨h1, h2⟩ := h σ hσ v hv hs
      exact ⟨fun y hy ↦ let ⟨r, _, q, hq, h'⟩ := h1 y hy; ⟨r, q, hq, h'⟩,
        fun r q hq h' ↦ h2 r (hl h' hσ).1 q hq h'⟩
    · intro h σ hσ v hv hs
      obtain ⟨h1, h2⟩ := h _ hs σ v rfl
      exact ⟨fun y hy ↦ let ⟨r, q, hq, h', h''⟩ := h1 y hy; ⟨r, (hl h' hσ).1, q, hq, h', h''⟩,
        fun r _ q hq h' ↦ h2 r q hq h'⟩
  refine ⟨fun τ x ↦ ∃ e ∈ N.carrier, IsEval (genericSet P G) e ∧ ZFSet.pair τ x ∈ e,
    by zfdef [hd], fun τ x ⟨e, _, he, h⟩ ↦ he.eq hg τ x h, fun τ hτ hτn ↦ ?_⟩
  obtain ⟨E, hE, hEn, hv⟩ := exists_evalGraph_name P (tc_mem (singleton_mem hτ))
  have hv := @hv G hG.one_mem
  have htr := isTransitive_tc ({τ} : ZFSet.{u})
  refine ⟨val G E, ⟨E, hE, hEn, rfl⟩, ?_, (hv _).mpr ⟨τ, subset_tc _
    (ZFSet.mem_singleton.mpr rfl), hτn, rfl⟩⟩
  rintro s hs σ v rfl
  obtain ⟨σ', hσ, hσn, he⟩ := (hv _).mp hs
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have key {ρ q : ZFSet.{u}} (h : ZFSet.pair ρ q ∈ σ) : ZFSet.pair ρ (val G ρ) ∈ val G E := by
    refine (hv _).mpr ⟨ρ, ?_, ?_, rfl⟩
    · exact htr _ (htr _ (htr _ hσ h) (by rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
    · obtain ⟨ρ', q', he, -, hn⟩ := isName_iff.mp hσn _ h
      exact (ZFSet.pair_inj.mp he).1 ▸ hn
  refine ⟨fun y hy ↦ ?_, fun ρ q hq h ↦ ⟨val G ρ, mem_val.mpr ⟨ρ, q, h, (hg q).mp hq, rfl⟩, key h⟩⟩
  obtain ⟨ρ, q, h, hq, rfl⟩ := mem_val.mp hy
  exact ⟨ρ, q, (hg q).mpr hq, h, key h⟩

/-- **Definable choice in generic extensions of models of `V = L`.** -/
theorem hasDefinableChoice_extend (hL : Satisfies M.carrier axL.{u}) :
    HasDefinableChoice (M.extend P hG).carrier := by
  intro Φ hΦ hex
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have h : HasLevels N.carrier M.carrier := hasLevels_of_axL hL hMN fun δ hδ ho ↦
    (isOrdinal_mem_genericExtension_iff hG ho).mp hδ
  obtain ⟨R, hR, hRe, hRv⟩ := exists_eval_def M P hG
  obtain ⟨C, hC, hCu, hCW⟩ := h.choice (W := fun p τ ↦ ∃ x ∈ N.carrier, R τ x ∧ Φ p x)
    (by zfdef [hR, hΦ]) fun p hp ↦ by
      obtain ⟨x, hx, hpx⟩ := hex p hp
      obtain ⟨τ, hτ, hτn, rfl⟩ := id hx
      exact ⟨τ, hτ, _, hx, hRv τ hτ hτn, hpx⟩
  classical
  let c (p : ZFSet.{u}) : ZFSet.{u} := if hp : p ∈ N.carrier then (hCu p hp).choose else ∅
  have hc {p : ZFSet.{u}} (hp : p ∈ N.carrier) : C p (c p) ∧ ∀ y, C p y → y = c p := by
    simp only [c, dite_eq_left hp]
    exact (hCu p hp).choose_spec
  have hf {p : ZFSet.{u}} (hp : p ∈ N.carrier) : val G (c p) ∈ N.carrier ∧ R (c p) (val G (c p)) ∧
      Φ p (val G (c p)) := by
    obtain ⟨-, -, x, hx, hRx, hpx⟩ := hCW p _ (hc hp).1
    obtain rfl := hRe _ _ hRx
    exact ⟨hx, hRx, hpx⟩
  refine ⟨fun p ↦ val G (c p), fun p hp ↦ ⟨(hf hp).1, (hf hp).2.2⟩, ?_⟩
  have hd : Definable2 N.carrier fun p x ↦ ∃ τ ∈ N.carrier, C p τ ∧ R τ x := by zfdef [hC, hR]
  refine hd.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨τ, -, hτ, hx⟩
    rw [(hc (hρ 0)).2 τ hτ] at hx
    exact hRe _ _ hx
  · exact ⟨_, (hCW _ _ (hc (hρ 0)).1).2.1, (hc (hρ 0)).1, h ▸ (hf (hρ 0)).2.1⟩

end Extension

/-- Add the power gap and diamond over a specified ground model of CH. -/
theorem exists_isGround_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ (Q : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hg : IsGeneric Q G),
      IsCountablyClosedIn M.carrier Q ∧ IsGround (M.extend _ hg).carrier true := by
  have h3 := aleph3In_mem (M := M.carrier)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph3In M.carrier := omega_subset_alephNatIn 3 ZFSet.omega_zero
  let Q := addOmega1Poset M.carrier (aleph3In M.carrier) h3
  have hc : IsCountablyClosedIn M.carrier Q := addOmega1Poset_isCountablyClosed h3
  have hcc : HasAleph2CC M.carrier Q := addOmega1Poset_aleph2_cc_of_ch hCH h3
  obtain ⟨G, hG, -⟩ := exists_generic M Q Q.one_mem_P
  have e3 : aleph3In (M.extend _ hG).carrier = aleph3In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M Q (isProperIn_of_isCountablyClosed Q hc) hcc hG 3
  refine ⟨Q, G, hG, hc, addOmega1Poset_forces_diamondIn M h3 h0 hG,
    fun h ↦ (Bool.false_ne_true h.symm).elim, fun _ h ↦ ?_⟩
  refine not_hasInjectionIn_cardSuccIn (aleph2In_mem (M := (M.extend _ hG).carrier)) ?_
  refine hasInjectionIn_trans aleph3In_mem (powersetIn_mem aleph1In_mem) aleph2In_mem ?_ h
  change HasInjectionIn _ (aleph3In (M.extend _ hG).carrier) _
  rw [e3]
  exact addOmega1Poset_adds_kappa_subsets M h3 hG

/-- **The ground model.** There is a model with definable choice in which the diamond principle and
`2^ℵ₁ > ℵ₂` hold. -/
theorem exists_isGround_choice :
    ∃ M : CTM.{u}, IsGround M.carrier true ∧ HasDefinableChoice M.carrier := by
  obtain ⟨L, hV, hGCH, -, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨Q, G, hG, -, h⟩ := exists_isGround_of_ch L (gchIn_implies_chIn hGCH)
  exact ⟨_, h, hasDefinableChoice_extend L Q hG hV⟩

end TopologyByExample.Forcing
