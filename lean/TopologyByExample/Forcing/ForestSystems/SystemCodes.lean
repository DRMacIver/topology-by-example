/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.Grow
public import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Systems of nodes in a model

The notions for systems of nodes are definable over a transitive model of set theory. Hence the
systems which belong to the model form a set of the model, which is ordered by strength.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver. It was adapted by Codex (OpenAI's AI model) under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q E E' a a' b x y Y : ZFSet.{u}}
  {i j k n : ℕ}

/-! ### Definability -/

section Definability

variable {t s e a₁ e₁ : (ℕ → ZFSet.{u}) → ZFSet.{u}} {f g : (ℕ → ZFSet.{u}) → ℕ}

/-- Numerals are definable terms. -/
theorem defTerm_num (hf : FilterMiller.Term V f) : DefTerm V (fun ρ ↦ zfNat (f ρ)) := by
  refine ⟨fun ρ _ ↦ TransitiveModel.trans omega_mem (zfNat_mem_omega _), ?_⟩
  have h : DefinablePred V (fun ρ ↦
      ρ 0 ∈ ZFSet.omega.{u} ∧ de ℕ (ρ 0) = f (fun n ↦ ρ (n + 1))) := by
    refine .and (by zfdef) hf
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h, h'⟩ ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_omega_iff.mp h
    rw [hn] at h' ⊢
    exact congrArg zfNat ((nt_zfNat n).symm.trans h')
  · rw [h]
    exact ⟨zfNat_mem_omega _, nt_zfNat _⟩

theorem def_nd (ht : DefTerm V t) (hf : FilterMiller.Term V f) (he : DefTerm V e)
    (ha : DefTerm V s) : DefinablePred V (fun ρ ↦ Nd (t ρ) (f ρ) (e ρ) (s ρ)) :=
  .mem' (.pair (defTerm_num hf) (.pair he ha)) ht

theorem def_above (he : DefTerm V e) (ha : DefTerm V s) (he' : DefTerm V e₁)
    (ha' : DefTerm V a₁) : DefinablePred V (fun ρ ↦ Above (e ρ) (s ρ) (e₁ ρ) (a₁ ρ)) :=
  .and (.subset' he he') (.ball' he (.iff (.mem' (.var 0) ha'.shift) (.mem' (.var 0) ha.shift)))

theorem def_off {t₁ : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hR : R ∈ V) (ha : DefTerm V s)
    (he : DefTerm V e) (ht : DefTerm V t₁) :
    DefinablePred V (fun ρ ↦ Off R (s ρ) (e ρ) {y | y ∈ t₁ ρ}) :=
  .ball' ha (.imp (.not (.mem' (.var 0) he.shift)) (.ball' ht.shift
    (.not (.mem' (.pair (.var 1) (.var 0)) (.const hR)))))

theorem mem_of_pair (h : ZFSet.pair x y ∈ V) : x ∈ V ∧ y ∈ V := by
  have h1 := TransitiveModel.trans h (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨TransitiveModel.trans h1 (ZFSet.mem_pair.mpr (.inl rfl)),
    TransitiveModel.trans h1 (ZFSet.mem_pair.mpr (.inr rfl))⟩

theorem Nd.mem_model (hp : p ∈ V) (h : Nd p j E a) : E ∈ V ∧ a ∈ V :=
  mem_of_pair (mem_of_pair (TransitiveModel.trans hp h)).2

/-- The finite set `Y` has at most `n` elements. -/
def Sm (V : Set ZFSet.{u}) (Y : ZFSet.{u}) (n : ℕ) : Prop :=
  ¬ HasInjectionIn V (zfNat (n + 1)) Y

theorem sm_iff (hY : Y ∈ V) (hf : {x | x ∈ Y}.Finite) :
    Sm V Y n ↔ {x | x ∈ Y}.encard ≤ n := by
  rw [Sm, hasInjectionIn_zfNat_iff hY hf, not_le, Nat.lt_succ_iff]
  have h : {x | x ∈ Y} = (fset Y : Set ZFSet.{u}) := Set.ext fun x ↦ (mem_fset hf).symm
  rw [h, Set.encard_coe_eq_coe_finsetCard]
  exact_mod_cast Iff.rfl

theorem def_sm (ht : DefTerm V t) (hf : FilterMiller.Term V f) :
    DefinablePred V (fun ρ ↦ Sm V (t ρ) (f ρ)) :=
  .not (Definable2.app definable_hasInjectionIn (defTerm_num hf.succ) ht)

/-- The finite subsets of `T`. -/
noncomputable abbrev fin (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : ZFSet.{u} :=
  finSubsetsIn V T

theorem mem_fin (hT : T ∈ V) : x ∈ fin V T ↔ x ⊆ T ∧ {y | y ∈ x}.Finite := mem_finSubsetsIn_iff hT

theorem fin_mem (hT : T ∈ V) : fin V T ∈ V := finSubsetsIn_mem hT

/-- The norm can be computed in the model. -/
theorem norm_iff (hT : T ∈ V) (hp : p ∈ V) : Norm T R p n j E a ↔
    ∀ Y ∈ fin V T, Sm V Y n → ∃ E' ∈ V, ∃ a' ∈ V, Nd p (j + 1) E' a' ∧ Above E a E' a' ∧
      Off R a' E {y | y ∈ Y} := by
  constructor
  · intro h Y hY hs
    obtain ⟨hY, hf⟩ := (mem_fin hT).mp hY
    obtain ⟨E', a', hn, h⟩ := h {y | y ∈ Y} (fun y hy ↦ hY hy)
      ((sm_iff (((mem_finSubsetsIn hT).mp ((mem_fin hT).mpr ⟨hY, hf⟩)).1) hf).mp hs)
    exact ⟨E', (hn.mem_model hp).1, a', (hn.mem_model hp).2, hn, h⟩
  · intro h Y hY hc
    have hf : Y.Finite := Set.finite_of_encard_le_coe hc
    obtain ⟨F, hF, -, he⟩ := exists_isFiniteIn_of_finite (M := V) hf
      fun y hy ↦ TransitiveModel.trans hT (hY y hy)
    have he' : {y | y ∈ F} = Y := Set.ext he
    obtain ⟨E', -, a', -, h⟩ := h F ((mem_fin hT).mpr ⟨fun y hy ↦ hY y ((he y).mp hy),
      he'.symm ▸ hf⟩) ((sm_iff hF (he'.symm ▸ hf)).mpr (he'.symm ▸ hc))
    exact ⟨E', a', he' ▸ h⟩

theorem def_norm (hT : T ∈ V) (hR : R ∈ V) (ht : DefTerm V t) (hf : FilterMiller.Term V f)
    (hg : FilterMiller.Term V g) (he : DefTerm V e) (ha : DefTerm V s) :
    DefinablePred V (fun ρ ↦ Norm T R (t ρ) (f ρ) (g ρ) (e ρ) (s ρ)) := by
  have h : DefinablePred V (fun ρ ↦ ∀ Y ∈ fin V T, Sm V Y (f ρ) → ∃ E' ∈ V, ∃ a' ∈ V,
      Nd (t ρ) (g ρ + 1) E' a' ∧ Above (e ρ) (s ρ) E' a' ∧ Off R a' (e ρ) {y | y ∈ Y}) :=
    .ball' (.const (fin_mem hT)) (.imp (def_sm (.var 0) hf.shift) (.ex' (.ex' (.and
      (def_nd ht.shift.shift.shift hg.shift.shift.shift.succ (.var 1) (.var 0)) (.and
        (def_above he.shift.shift.shift ha.shift.shift.shift (.var 1) (.var 0))
        (def_off hR (.var 0) he.shift.shift.shift (.var 2)))))))
  exact h.of_iff fun ρ hρ ↦ (norm_iff hT (ht.mem ρ hρ)).symm

theorem def_inDom (ht : DefTerm V t) (hs : DefTerm V s) :
    DefinablePred V (fun ρ ↦ InDom (t ρ) (s ρ)) := by
  have h : DefinablePred V (fun ρ ↦ ∃ j : ℕ, ∃ E ∈ V, ∃ a ∈ V, Nd (t ρ) j E a ∧ s ρ ∈ E) :=
    ex_coded (.ex' (.ex' (.and (def_nd ht.shift.shift.shift (.ofDef (.var 2)) (.var 1) (.var 0))
      (.mem' hs.shift.shift.shift (.var 1)))))
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨j, E, _, a, _, h⟩ ↦ ⟨j, E, a, h⟩, fun ⟨j, E, a, h, hx⟩ ↦
    ⟨j, E, (h.mem_model (ht.mem ρ hρ)).1, a, (h.mem_model (ht.mem ρ hρ)).2, h, hx⟩⟩

end Definability

/-- Derive definability from the shape of a formula about systems of nodes. The optional list gives
definability results for further relations. -/
syntax "nddef" ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| nddef) => `(tactic| nddef [])
| `(tactic| nddef [$hs,*]) => do
  let alts ← hs.getElems.mapM fun h ↦ `(tactic| with_reducible apply $h)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| (
    repeat' ((try beta_reduce); first
      | with_reducible exact DefTerm.var _
      | with_reducible exact DefTerm.const (by assumption)
      | with_reducible exact DefTerm.const TransitiveModel.omega_mem
      | with_reducible exact Term.ofDef (.var _)
      | with_reducible exact FilterMiller.Term.const _
      | with_reducible exact DefinablePred.prop' _
      | with_reducible apply def_nd
      | with_reducible apply def_above
      | with_reducible apply def_inDom
      | ($user:tactic)
      | with_reducible refine DefinablePred.not ?_
      | with_reducible refine DefinablePred.and ?_ ?_
      | with_reducible refine DefinablePred.or ?_ ?_
      | with_reducible refine DefinablePred.iff ?_ ?_
      | with_reducible refine DefinablePred.mem' ?_ ?_
      | with_reducible refine DefinablePred.eq' ?_ ?_
      | with_reducible refine DefinablePred.subset' ?_ ?_
      | with_reducible refine FilterMiller.Term.lt ?_ ?_
      | with_reducible refine FilterMiller.Term.le ?_ ?_
      | with_reducible refine FilterMiller.Term.eq ?_ ?_
      | with_reducible refine FilterMiller.Term.succ ?_
      | with_reducible refine FilterMiller.Term.add ?_ ?_
      | with_reducible refine DefTerm.pair ?_ ?_
      | with_reducible refine defTerm_num ?_
      | with_reducible refine DefTerm.union ?_ ?_
      | with_reducible refine DefinablePred.ex' ?_
      | with_reducible refine DefinablePred.all' ?_
      | with_reducible refine DefinablePred.bex' ?_ ?_
      | with_reducible refine DefinablePred.ball' ?_ ?_
      | with_reducible refine ex_coded ?_
      | with_reducible refine all_coded ?_
      | with_reducible refine DefinablePred.imp ?_ ?_)))

/-- The set of all possible nodes with their levels. -/
noncomputable abbrev amb (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (ZFSet.prod (fin V T) (fin V T))

theorem amb_mem (hT : T ∈ V) : amb V T ∈ V :=
  prod_mem omega_mem (prod_mem (fin_mem hT) (fin_mem hT))

theorem pair_mem_amb (hT : T ∈ V) : ZFSet.pair (zfNat j) (ZFSet.pair E a) ∈ amb V T ↔
    (E ⊆ T ∧ {x | x ∈ E}.Finite) ∧ a ⊆ T ∧ {x | x ∈ a}.Finite := by
  rw [ZFSet.pair_mem_prod, and_iff_right (zfNat_mem_omega j), ZFSet.pair_mem_prod, mem_fin hT,
    mem_fin hT]

/-- Systems of nodes in the model are sets of possible nodes. -/
theorem IsSys.subset_amb (hT : T ∈ V) (hp : IsSys T R p) : p ⊆ amb V T := fun z hz ↦ by
  obtain ⟨j, E, a, rfl⟩ := hp.shape z hz
  have h : Nd p j E a := hz
  exact (pair_mem_amb hT).mpr ⟨⟨hp.sub h, hp.fin h⟩, fun x hx ↦ hp.sub h (hp.mem h hx),
    (hp.fin h).subset fun x hx ↦ hp.mem h hx⟩

/-- Characterise a system by clauses with all quantifiers relativised to the model. -/
theorem isSys_iff (hT : T ∈ V) (hp : p ∈ V) : IsSys T R p ↔ p ⊆ amb V T ∧
    (∀ j : ℕ, ∀ E ∈ V, ∀ a ∈ V, Nd p j E a → a ⊆ E ∧
      (∀ x ∈ a, ∀ y ∈ a, ZFSet.pair x y ∈ R → x = y) ∧ Norm T R p 0 j E a) ∧
    (∃ E ∈ V, ∃ a ∈ V, Nd p 0 E a ∧ ∀ E' ∈ V, ∀ a' ∈ V, Nd p 0 E' a' → E' = E ∧ a' = a) ∧
    (∀ j : ℕ, ∃ L ∈ fin V (ZFSet.prod (fin V T) (fin V T)), ∀ E ∈ V, ∀ a ∈ V, Nd p j E a →
      ZFSet.pair E a ∈ L) ∧
    (∀ j : ℕ, ∀ E' ∈ V, ∀ a' ∈ V, Nd p (j + 1) E' a' →
      ∃ E ∈ V, ∃ a ∈ V, Nd p j E a ∧ Above E a E' a') ∧
    (∀ j : ℕ, ∀ E ∈ V, ∀ a ∈ V, ∀ E' ∈ V, ∀ a' ∈ V, Nd p j E a → Nd p j E' a' →
      (∀ x ∈ E, x ∈ E' → (x ∈ a ↔ x ∈ a')) → E = E' ∧ a = a') ∧
    (∀ n : ℕ, ∃ i : ℕ, ∀ j : ℕ, i ≤ j → ∀ E ∈ V, ∀ a ∈ V, Nd p j E a → Norm T R p n j E a) ∧
    (∀ x ∈ T, InDom p x → ∃ i : ℕ, ∀ E ∈ V, ∀ a ∈ V, Nd p i E a → x ∈ E) ∧
    ∀ x ∈ T, ∀ y ∈ T, InDom p x → ZFSet.pair y x ∈ R → InDom p y := by
  have hF := fin_mem hT
  have hFF := prod_mem hF hF
  constructor
  · intro h
    refine ⟨h.subset_amb hT, fun j E _ a _ hn ↦ ⟨h.mem hn, h.anti hn, h.succ hn⟩, ?_, fun j ↦ ?_,
      fun j E' _ a' _ hn ↦ ?_, fun j E _ a _ E' _ a' _ ↦ h.sep, fun n ↦ ?_, fun x _ hx ↦ ?_,
      fun x _ y hy hx hxy ↦ h.down hx hy hxy⟩
    · obtain ⟨E, a, hn, hu⟩ := h.root
      exact ⟨E, (hn.mem_model hp).1, a, (hn.mem_model hp).2, hn, fun E' _ a' _ ↦ hu E' a'⟩
    · obtain ⟨L, hL, -, he⟩ := exists_isFiniteIn_of_finite (M := V) (h.level j) (by
        rintro _ ⟨E, a, rfl, hn⟩
        exact pair_mem (hn.mem_model hp).1 (hn.mem_model hp).2)
      refine ⟨L, (mem_fin hFF).mpr ⟨fun z hz ↦ ?_, (h.level j).subset fun z hz ↦ (he z).mp hz⟩,
        fun E _ a _ hn ↦ (he _).mpr ⟨E, a, rfl, hn⟩⟩
      obtain ⟨E, a, rfl, hn⟩ := (he z).mp hz
      exact (ZFSet.pair_mem_prod.mp (h.subset_amb hT hn)).2
    · obtain ⟨E, a, hn, ha⟩ := h.pred hn
      exact ⟨E, (hn.mem_model hp).1, a, (hn.mem_model hp).2, hn, ha⟩
    · obtain ⟨i, hi⟩ := h.norm n
      exact ⟨i, fun j hj E _ a _ ↦ hi j hj⟩
    · obtain ⟨i, hi⟩ := h.full hx
      exact ⟨i, fun E _ a _ ↦ hi⟩
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    have hV {j E a} (h : Nd p j E a) := h.mem_model hp
    have hx {x} (h : InDom p x) : x ∈ T := by
      obtain ⟨j, E, a, hn, hx⟩ := h
      exact ((pair_mem_amb hT).mp (h0 hn)).1.1 hx
    refine ⟨fun z hz ↦ ?_, fun h ↦ ((pair_mem_amb hT).mp (h0 h)).1.1,
      fun h ↦ ((pair_mem_amb hT).mp (h0 h)).1.2, fun h ↦ (h1 _ _ (hV h).1 _ (hV h).2 h).1,
      fun h ↦ (h1 _ _ (hV h).1 _ (hV h).2 h).2.1, ?_, fun j ↦ ?_, fun h ↦ ?_,
      fun h h' ↦ h5 _ _ (hV h).1 _ (hV h).2 _ (hV h').1 _ (hV h').2 h h', fun n ↦ ?_,
      fun h ↦ (h1 _ _ (hV h).1 _ (hV h).2 h).2.2, fun h ↦ ?_,
      fun h hy hxy ↦ h8 _ (hx h) _ hy h hxy⟩
    · obtain ⟨j, hj, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h0 hz)
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨E, -, a, -, rfl⟩ := ZFSet.mem_prod.mp hy
      exact ⟨j, E, a, rfl⟩
    · obtain ⟨E, -, a, -, hn, hu⟩ := h2
      exact ⟨E, a, hn, fun E' a' h ↦ hu E' (hV h).1 a' (hV h).2 h⟩
    · obtain ⟨L, hL, h⟩ := h3 j
      refine ((mem_fin hFF).mp hL).2.subset ?_
      rintro _ ⟨E, a, rfl, hn⟩
      exact h E (hV hn).1 a (hV hn).2 hn
    · obtain ⟨E, -, a, -, h⟩ := h4 _ _ (hV h).1 _ (hV h).2 h
      exact ⟨E, a, h⟩
    · obtain ⟨i, hi⟩ := h6 n
      exact ⟨i, fun j hj E a h ↦ hi j hj E (hV h).1 a (hV h).2 h⟩
    · obtain ⟨i, hi⟩ := h7 _ (hx h) h
      exact ⟨i, fun h ↦ hi _ (hV h).1 _ (hV h).2 h⟩

/-- Being a system of nodes is definable. -/
theorem definable_isSys (hT : T ∈ V) (hR : R ∈ V) : Definable1 V (IsSys T R) := by
  have hA := amb_mem hT
  have hF := fin_mem hT
  have hL := fin_mem (prod_mem hF hF)
  refine DefinablePred.of_iff ?_ fun ρ hρ ↦ (isSys_iff hT (hρ 0)).symm
  generalize amb V T = A at hA ⊢
  generalize fin V (ZFSet.prod (fin V T) (fin V T)) = L at hL ⊢
  nddef [def_norm hT hR]

/-- The strength order is definable. -/
theorem definable_below : Definable2 V (Below : ZFSet.{u} → ZFSet.{u} → Prop) := by
  have h : DefinablePred V (fun ρ ↦ (∀ x ∈ V, InDom (ρ 1) x → InDom (ρ 0) x) ∧
      ∀ j : ℕ, ∀ E ∈ V, ∀ a ∈ V, Nd (ρ 0) j E a → ∃ i : ℕ, ∃ F ∈ V, ∃ b ∈ V, Nd (ρ 1) i F b ∧
        F ⊆ E ∧ (∀ x ∈ E, InDom (ρ 1) x → x ∈ F) ∧
          ∀ x ∈ V, InDom (ρ 1) x → (x ∈ a ↔ x ∈ b)) := by
    nddef
  have hd {p x} (hp : p ∈ V) (h : InDom p x) : x ∈ V := by
    obtain ⟨j, E, a, hn, hx⟩ := h
    exact TransitiveModel.trans (hn.mem_model hp).1 hx
  refine h.of_iff fun ρ hρ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun x hx ↦ h1 x (hd (hρ 1) hx) hx,
    fun j E a hn ↦ ?_⟩, fun h ↦ ⟨fun x _ ↦ h.1 x, fun j E _ a _ hn ↦ ?_⟩⟩
  · obtain ⟨i, F, -, b, -, hF, h3, h4, h5⟩ :=
      h2 j E (hn.mem_model (hρ 0)).1 a (hn.mem_model (hρ 0)).2 hn
    exact ⟨i, F, b, hF, h3, h4, fun x hx ↦ h5 x (hd (hρ 1) hx) hx⟩
  · obtain ⟨i, F, b, hF, h3, h4, h5⟩ := h.2 j E a hn
    exact ⟨i, F, (hF.mem_model (hρ 1)).1, b, (hF.mem_model (hρ 1)).2, hF, h3, h4,
      fun x _ ↦ h5 x⟩

end TopologyByExample.Forcing.CompactLSpaces
