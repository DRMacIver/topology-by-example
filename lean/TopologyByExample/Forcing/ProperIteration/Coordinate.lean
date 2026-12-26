/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperIteration.Names
import all TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.LaverHitting.Successor

/-!
# A name for a generic condition moving the filter of the iterand

Let `q` be a `(K₁, P)`-generic condition moving the generic filter along `h : K₁ ≅ K₂`, and
let the iterand `Q` satisfy the isomorphism condition in the extensions by filters containing
`q`. Then there is a name for a generic condition of `Q` below a given one which moves the
generic filter of `Q` along the lifted isomorphism.

The mixing argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

/-- A generic condition below `T` which moves the filter along the relation `g`. -/
private def Good {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (N S T g : ZFSet.{u}) : Prop :=
  IsNGenericIn V Q N S ∧ Q.Le S T ∧ ∀ a b, ZFSet.pair a b ∈ g → a ∈ Q.P →
    ∀ v ∈ Q.P, Q.Le v S → Q.Le v a → Q.Le v b

private def Raw (A L N S T g : ZFSet.{u}) : Prop :=
  (S ∈ A ∧ ∀ D ∈ N, (D ⊆ A ∧ ∀ u ∈ A, ∃ d ∈ D, ZFSet.pair d u ∈ L) →
    ∀ v ∈ A, ZFSet.pair v S ∈ L →
      ∃ a ∈ D, a ∈ N ∧ ∃ w ∈ A, ZFSet.pair w v ∈ L ∧ ZFSet.pair w a ∈ L) ∧
  ZFSet.pair S T ∈ L ∧ ∀ a b, ZFSet.pair a b ∈ g → a ∈ A →
    ∀ v ∈ A, ZFSet.pair v S ∈ L → ZFSet.pair v a ∈ L → ZFSet.pair v b ∈ L

private theorem raw_iff {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (N S T g : ZFSet.{u}) : Raw Q.P Q.le N S T g ↔ Good Q N S T g := by
  refine and_congr ⟨?_, ?_⟩ Iff.rfl
  · rintro ⟨hs, hg⟩
    refine ⟨hs, fun D hd hsub hden v hv ↦ ?_⟩
    obtain ⟨a, ha, hn, hw⟩ := hg D hd ⟨hsub, hden⟩ v hv.mem_left hv
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, hn⟩, hw⟩
  · rintro ⟨hs, hg⟩
    refine ⟨hs, fun D hd h v _ hv ↦ ?_⟩
    obtain ⟨a, ha, hw⟩ := hg D hd h.1 h.2 v hv
    exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hw⟩

private theorem raw_formula : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Raw (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  open PureDelta0 in
    exact pureDelta0_isNGeneric.and ((pair_mem 3 4 1).and (ball_pair_mem 5 ((mem 1 2).imp
      (ball 2 ((pair_mem 0 6 4).imp ((pair_mem 0 2 4).imp (pair_mem 0 1 4)))))))

variable (M : CTM.{u}) (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P)
  {q N T g : ZFSet.{u}}

private def args (N S T g : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => Q.qP
  | 1 => Q.qLe
  | 2 => genericSubmodelName P N
  | 3 => S
  | 4 => T
  | _ => g

private theorem args_def (φ : ZFFormula) (hn : N ∈ M.carrier) (ht : T ∈ M.carrier)
    (hg : g ∈ M.carrier) :
    Definable2 M.carrier (fun r S ↦ Forces P φ r (args M P Q N S T g)) := by
  let f : ℕ → ℕ := fun
    | 0 => 5 | 1 => 0 | 2 => 1 | 3 => 2 | 4 => 6 | 5 => 3 | _ => 4
  have h := ((((((definable_forces P φ).reindex f).spec Q.Q_P_mem).spec Q.Q_le_mem).spec
    (genericSubmodelName_mem P hn)).spec ht).spec hg
  refine h.of_iff fun ρ _ ↦ ?_
  apply iff_of_eq
  congr 1
  funext i
  rcases i with _ | _ | _ | _ | _ | _ <;> rfl

private theorem args_mem (hn : N ∈ M.carrier) (ht : T ∈ M.carrier) (hg : g ∈ M.carrier)
    {S : ZFSet.{u}} (hs : S ∈ Q.B) (i : ℕ) : args M P Q N S T g i ∈ M.carrier := by
  rcases i with _ | _ | _ | _ | _ | _
  exacts [Q.Q_P_mem, Q.Q_le_mem, genericSubmodelName_mem P hn, trans Q.B_mem hs, ht, hg]

private theorem args_name (N : ZFSet.{u}) (ht : IsName P.P T) (hg : IsName P.P g)
    {S : ZFSet.{u}} (hs : S ∈ Q.B) (i : ℕ) : IsName P.P (args M P Q N S T g i) := by
  rcases i with _ | _ | _ | _ | _ | _
  exacts [Q.Q_P_name, Q.Q_le_name, isName_genericSubmodelName P N, Q.B_names _ hs, ht, hg]

private theorem mix (hn : N ∈ M.carrier) (ht : T ∈ M.carrier) (htn : IsName P.P T)
    (hgm : g ∈ M.carrier) (hgn : IsName P.P g) (hq : q ∈ P.P)
    (h : ∀ G (hg : IsGeneric P G), q ∈ G → ∃ y,
      Good (Q.eval hg) (genericSubmodel P N G) y (val G T) (val G g)) :
    ∃ S ∈ Q.B, ForcesMem P q S Q.qP ∧ ∀ G (hg : IsGeneric P G), q ∈ G →
      Good (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G g) := by
  obtain ⟨φ, -, hφ⟩ := raw_formula.{u}
  let Φ r S := Forces P φ r (args M P Q N S T g)
  have hm {S} (hs : S ∈ Q.B) := args_mem M P Q hn ht hgm hs
  have he {S} (hs : S ∈ Q.B) := args_name M P Q N htn hgn hs
  have hi {S G} (hs : S ∈ Q.B) (hg : IsGeneric P G) :
      Good (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G g) ↔
      ∃ r ∈ G, Φ r S := by
    rw [← truth_lemma hg φ (hm hs) (he hs),
      hφ (genericExtension M.carrier P.P G) (M.extend P hg).model.trans
        (val G ∘ args M P Q N S T g)
        (fun i ↦ ⟨_, hm hs i, he hs i, rfl⟩), ← raw_iff]
    simp only [Function.comp_apply, args, genericSubmodel, Q.eval_P, Q.eval_le]
  have hd (r) (hr : r ∈ P.P) (hrq : P.Le r q) :
      ∃ v ∈ P.P, P.Le v r ∧ ∃ S ∈ Q.B, Φ v S := by
    obtain ⟨G, hg, hrg⟩ := exists_generic M P hr
    obtain ⟨y, hy⟩ := h G hg (hg.upward hrg hq hrq)
    have hym : y ∈ (M.extend P hg).carrier :=
      (M.extend P hg).model.trans (Q.eval hg).P_mem hy.1.1
    obtain ⟨σ, hσ, hσn, hv⟩ := hym
    obtain ⟨a, ha, haf⟩ := (truth_mem hg hσ Q.Q_P_mem hσn Q.Q_P_name).mp
      (by rw [hv, ← Q.eval_P hg]; exact hy.1.1)
    obtain ⟨S, hs, hse⟩ := Q.B_full a (hg.subset ha) σ hσ hσn haf
    have heq : val G S = y := ((truth_eq hg (trans Q.B_mem hs) hσ (Q.B_names _ hs) hσn).mpr
      ⟨a, ha, hse⟩).trans hv
    obtain ⟨b, hb, hf⟩ := (hi hs hg).mp (heq.symm ▸ hy)
    obtain ⟨v, hv, hvr, hvb⟩ := hg.directed hrg hb
    exact ⟨v, hg.subset hv, hvr, S, hs, Forces.mono hf hvb⟩
  obtain ⟨A, μ, ha, haa, hspec, hpred, hμ, hμn⟩ :=
    mixName_exists M P hq Q.B_mem Q.B_names (args_def M P Q φ hn ht hgm) hd
  have hall {G} (hg : IsGeneric P G) (hqg : q ∈ G) :
      Good (Q.eval hg) (genericSubmodel P N G) (val G μ) (val G T) (val G g) := by
    obtain ⟨a, hag, ham⟩ := LaverHitting.generic_meets hg hqg ha haa.1 hpred
    obtain ⟨-, S, hs, hf, heq⟩ := hspec a ham
    rw [(truth_eq hg hμ (trans Q.B_mem hs) hμn (Q.B_names _ hs)).mpr ⟨a, hag, heq⟩]
    exact (hi hs hg).mpr ⟨a, hag, hf⟩
  have hmem : ForcesMem P q μ Q.qP :=
    (forcesMem_iff_forall_generic M P hq hμ Q.Q_P_mem hμn Q.Q_P_name).mpr fun G hg hqg ↦ by
      rw [← Q.eval_P hg]
      exact (hall hg hqg).1.1
  obtain ⟨S, hs, heq⟩ := Q.B_full q hq μ hμ hμn hmem
  have hfinal (G) (hg : IsGeneric P G) (hqg : q ∈ G) :
      Good (Q.eval hg) (genericSubmodel P N G) (val G S) (val G T) (val G g) := by
    rw [(truth_eq hg (trans Q.B_mem hs) hμ (Q.B_names _ hs) hμn).mpr ⟨q, hqg, heq⟩]
    exact hall hg hqg
  refine ⟨S, hs, ?_, hfinal⟩
  refine (forcesMem_iff_forall_generic M P hq (trans Q.B_mem hs) Q.Q_P_mem
    (Q.B_names _ hs) Q.Q_P_name).mpr fun G hg hqg ↦ ?_
  rw [← Q.eval_P hg]
  exact (hfinal G hg hqg).1.1

/-- A name for the relation between the values of a name in `K₁` and of its image. -/
private theorem lift_name {θ K₁ K₂ h : ZFSet.{u}} (H : IsoPair M.carrier θ K₁ K₂ h)
    (hP : P.P ∈ K₁) (hhP : apply h P.P = P.P) :
    ∃ g ∈ M.carrier, IsName P.P g ∧ ∀ G, IsGeneric P G → ∀ x y, ZFSet.pair x y ∈ val G g ↔
      ∃ σ ∈ K₁, IsName P.P σ ∧ x = val G σ ∧ y = val G (apply h σ) := by
  have := M.model
  have hne := nonempty (M := M.carrier)
  have hhf := isFunction_of_isFunc H.iso.1.1.1
  have hoM : P.one ∈ M.carrier := P.one_mem
  let U := ZFSet.sep (fun σ ↦ IsName P.P σ) K₁
  have hU : U ∈ M.carrier := sep_mem_of_definable (definable1_isName P.P_mem) H.left.1
  let F (σ z : ZFSet.{u}) := ∃ τ, ZFSet.pair σ τ ∈ h ∧
    z = ZFSet.pair (opairName P.one σ τ) P.one
  have hF : Definable2 M.carrier F := by
    have ho₁ : ({P.one} : ZFSet.{u}) ∈ M.carrier := singleton_mem hoM
    refine (DefinablePred.ex
      ((Delta0Pred.pair_mem_const trans hne H.map_mem 1 0).toDefinable.and (DefinablePred.ex
        (((definable3_opairName (M := M.carrier) hoM).reindex
          (fun | 0 => 2 | 1 => 1 | _ => 0)).and (DefinablePred.bex_const trans ho₁
            (Delta0Pred.isPair trans hne 1 0 4).toDefinable))))).of_iff fun ρ hρ ↦ ?_
    constructor
    · rintro ⟨τ, -, hτ, w, -, hw, o, ho, hz⟩
      obtain rfl := ZFSet.mem_singleton.mp ho
      change w = opairName P.one (ρ 0) τ at hw
      subst hw
      exact ⟨τ, hτ, hz⟩
    · rintro ⟨τ, hτ, hz⟩
      have hτM := trans H.right.1 (ZFSet.pair_mem_prod.mp (H.iso.1.1.1.1 hτ)).2
      exact ⟨τ, hτM, hτ, _, opairName_mem hoM (hρ 0) hτM, rfl, P.one,
        ZFSet.mem_singleton.mpr rfl, hz⟩
  obtain ⟨g, hg, hgi⟩ := replacement_of_definable hF hU fun σ hσ ↦ by
    have hσK := (ZFSet.mem_sep.mp hσ).1
    have hp := pair_apply_mem hhf ((dom_eq_of_isFunc H.iso.1.1.1).symm ▸ hσK)
    refine ⟨_, ⟨pair_mem (opairName_mem hoM (trans H.left.1 hσK)
      (trans H.right.1 (H.image hσK))) hoM, _, hp, rfl⟩, ?_⟩
    rintro z ⟨-, τ, hτ, rfl⟩
    rw [apply_eq_of_mem hhf hτ]
  have hgi' (z) : z ∈ g ↔ ∃ σ ∈ K₁, IsName P.P σ ∧
      z = ZFSet.pair (opairName P.one σ (apply h σ)) P.one := by
    rw [hgi]
    constructor
    · rintro ⟨-, σ, hσ, τ, hτ, rfl⟩
      obtain ⟨hσK, hn⟩ := ZFSet.mem_sep.mp hσ
      exact ⟨σ, hσK, hn, by rw [apply_eq_of_mem hhf hτ]⟩
    · rintro ⟨σ, hσK, hn, rfl⟩
      exact ⟨pair_mem (opairName_mem hoM (trans H.left.1 hσK)
        (trans H.right.1 (H.image hσK))) hoM, σ, ZFSet.mem_sep.mpr ⟨hσK, hn⟩, _,
        pair_apply_mem hhf ((dom_eq_of_isFunc H.iso.1.1.1).symm ▸ hσK), rfl⟩
  refine ⟨g, hg, isName_iff.mpr fun z hz ↦ ?_, fun G hG x y ↦ ?_⟩
  · obtain ⟨σ, hσ, hn, rfl⟩ := (hgi' z).mp hz
    exact ⟨_, _, rfl, P.one_mem_P, isName_opairName P.one_mem_P hn
      ((H.isName_iff hP hhP hσ).mp hn)⟩
  · rw [mem_val]
    constructor
    · rintro ⟨n, p, hnp, -, he⟩
      obtain ⟨σ, hσ, hn, hp⟩ := (hgi' _).mp hnp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [val_opairName hG.one_mem] at he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨σ, hσ, hn, rfl, rfl⟩
    · rintro ⟨σ, hσ, hn, rfl, rfl⟩
      exact ⟨_, _, (hgi' _).mpr ⟨σ, hσ, hn, rfl⟩, hG.one_mem, val_opairName hG.one_mem⟩

/-- The conclusion of the isomorphism condition for a single isomorphism `h` with domain `K`. -/
def PicFor {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (θ K h : ZFSet.{u}) :
    Prop :=
  powersetIn V Q.P ∈ heredCardLtIn V θ → Q.P ∈ K → Q.le ∈ K → apply h Q.P = Q.P →
    apply h Q.le = Q.le → ∀ p ∈ Q.P, p ∈ K → ∃ q, Q.Le q p ∧ IsNGenericIn V Q K q ∧ Moves Q K h q

/-- **The coordinate theorem.** Below a generic condition moving the generic filter, there is a
name for a generic condition of the iterand moving its generic filter. It suffices that the
iterand satisfies the isomorphism condition for the lifted isomorphisms. -/
theorem exists_coord {q θ K₁ K₂ h τ₀ : ZFSet.{u}} (H : IsoPair M.carrier θ K₁ K₂ h)
    (ho : P.one = ∅)
    (hpow : powersetIn M.carrier (twoStepP M P Q) ∈ heredCardLtIn M.carrier θ)
    (hP : P.P ∈ K₁) (hL : P.le ∈ K₁) (hhP : apply h P.P = P.P) (hhL : apply h P.le = P.le)
    (h2 : twoStepP M P Q ∈ K₁) (h2L : twoStepLe M P Q ∈ K₁)
    (hh2 : apply h (twoStepP M P Q) = twoStepP M P Q)
    (hh2L : apply h (twoStepLe M P Q) = twoStepLe M P Q)
    (hpr : IsProperIn M.carrier P) (hg : IsNGenericIn M.carrier P K₁ q) (hm : Moves P K₁ h q)
    (hτ₀ : τ₀ ∈ Q.B)
    (hτ₀N : ∀ G, IsGeneric P G → q ∈ G → val G τ₀ ∈ genericSubmodel P K₁ G)
    (hqτ₀ : ForcesMem P q τ₀ Q.qP)
    (hQ : ∀ G (hG : IsGeneric P G), q ∈ G → ∀ g', IsoPair (M.extend P hG).carrier θ
      (genericSubmodel P K₁ G) (genericSubmodel P K₂ G) g' →
      (∀ σ ∈ K₁, IsName P.P σ → apply g' (val G σ) = val G (apply h σ)) →
      PicFor (Q.eval hG) θ (genericSubmodel P K₁ G) g') :
    ∃ τ ∈ Q.B, ForcesMem P q τ Q.qP ∧
      ForcesMem P q (opairName P.one τ τ₀) Q.qLe ∧
      IsNGenericIn M.carrier (twoStepPoset M P Q) K₁ (ZFSet.pair q τ) ∧
      ∀ G (hG : IsGeneric P G), q ∈ G → ∀ σ ∈ K₁, IsName P.P σ →
        val G σ ∈ (Q.eval hG).P → ∀ v, (Q.eval hG).Le v (val G τ) →
          (Q.eval hG).Le v (val G σ) → (Q.eval hG).Le v (val G (apply h σ)) := by
  have := M.model
  have hθM := H.mem
  have hqP := hg.1
  have hpowP := twoStep_powerset_P_mem_heredCardLtIn M P Q H.mem H.regular H.omega
    (H.left.2.2.1 hP) hpow
  obtain ⟨⟨A, hAK, hAn, hAi, hhA, hAm, hAv⟩, L, hLK, hLn, hhL', hLv⟩ :=
    iterand_names M P Q H ho h2 h2L hh2 hh2L
  obtain ⟨g, hgM, hgn, hgv⟩ := lift_name M P H hP hhP
  have hτ₀M : τ₀ ∈ M.carrier := trans Q.B_mem hτ₀
  have hAM := ((mem_heredCardLtIn H.mem H.regular.1).mp (H.left.2.2.1 hAK)).1
  obtain ⟨τ, hτ, hτF, hall⟩ := mix M P Q H.left.1 hτ₀M (Q.B_names _ hτ₀) hgM hgn hqP
    fun G hG hqG ↦ by
      let N := (M.extend P hG).carrier
      have : TransitiveModel N := (M.extend P hG).model
      have h1 : aleph1In N ∈ θ := by
        rw [proper_preserves_aleph1 M P hpr hG]; exact H.large
      obtain ⟨g', H', hg'⟩ := H.lift M P hpowP hP hL hhP hhL hg hm hG hqG h1
      have hAN : (Q.eval hG).P ∈ genericSubmodel P K₁ G :=
        (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨A, hAK, hAn, hAv G hG⟩
      have hLN : (Q.eval hG).le ∈ genericSubmodel P K₁ G :=
        (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨L, hLK, hLn, hLv G hG⟩
      have hpowQ := twoStep_powerset_Q_mem_heredCardLtIn M P Q H.mem H.regular H.omega hpow
        hAM hAn hAi hAm hG H'.regular (H'.left.2.2.1 hAN) (hAv G hG)
      have hτ₀P : val G τ₀ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG hτ₀M Q.Q_P_mem (Q.B_names τ₀ hτ₀) Q.Q_P_name).mpr ⟨q, hqG, hqτ₀⟩
      obtain ⟨y, hy, hyg, hym⟩ := hQ G hG hqG g' H' hg' hpowQ hAN hLN
        (by rw [← hAv G hG, hg' A hAK hAn, hhA]) (by rw [← hLv G hG, hg' L hLK hLn, hhL'])
        _ hτ₀P (hτ₀N G hG hqG)
      refine ⟨y, hyg, hy, fun a b hab haP v _ hvy hva ↦ ?_⟩
      obtain ⟨σ, hσ, hσn, rfl, rfl⟩ := (hgv G hG _ _).mp hab
      rw [← hg' σ hσ hσn]
      exact hym _ ((mem_genericSubmodel_iff P hG.one_mem).mpr ⟨σ, hσ, hσn, rfl⟩) haP v hvy hva
  refine ⟨τ, hτ, hτF, ?_, ?_, fun G hG hqG σ hσ hσn hσP v hvτ hvσ ↦
    (hall G hG hqG).2.2 _ _ ((hgv G hG _ _).mpr ⟨σ, hσ, hσn, rfl, rfl⟩) hσP v hvτ.mem_left
      hvτ hvσ⟩
  · refine (forcesMem_iff_forall_generic M P hqP (opairName_mem P.one_mem (trans Q.B_mem hτ) hτ₀M)
      Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names τ hτ) (Q.B_names τ₀ hτ₀))
      Q.Q_le_name).mpr fun G hG hqG ↦ ?_
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    exact (hall G hG hqG).2.1
  · exact twoStep_isNGeneric_of_forced M P Q H.mem H.regular H.omega hpow H.left hP hL
      (mem_twoStepP.mpr ⟨hqP, hτ, hτF⟩) hg fun G hG hqG ↦ (hall G hG hqG).1

end TopologyByExample.Forcing.ProperIteration
