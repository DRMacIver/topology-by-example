/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic
public import TopologyByExample.Forcing.LaverHitting.Witness
public import TopologyByExample.Forcing.SouslinFree.Countable.Successor
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.Iteration.CS.ExtendGeneric
import TopologyByExample.Forcing.Iteration.Splice
import TopologyByExample.Forcing.Names.MixTwo
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# Families which catch the rows of a relation with many rows

Let `J` be a set in the ground model and let `e` be a relation between `J` and the natural numbers
in a model of an intermediate stage of a countable support iteration. A family `F` of sets of
naturals catches the rows of `e` if for each sequence of sets, each meeting all rows of `e`, some
member of `F` meets every set of the sequence. We show that proper iterations with row preserving
iterands keep this property. It suffices that the iterands preserve the rows of the relation in
question.

The hypothesis on an iterand can use a first-order relation between the rows
and each member of the family. A name for the hitting set, restricted to the
cone on which it witnesses the property, is empty outside it. Whenever a step
of the iteration really has to preserve this name the relation therefore holds.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RowHitting

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The set B meets every set in the sequence D. -/
def MeetsAll (w D B : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∃ i ∈ w, ZFSet.pair n i ∈ D ∧ i ∈ B

/-- A property of names given by one formula which holds in a generic extension is forced by a
condition in the generic filter. -/
theorem exists_forces (hG : IsGeneric P G) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hr : PureFormula R) {ρ : ℕ → ZFSet.{u}} (hm : ∀ i, ρ i ∈ M.carrier)
    (hn : ∀ i, IsName P.P (ρ i)) (h : R (M.extend P hG).carrier (val G ∘ ρ)) :
    ∃ p ∈ G, ∀ K, ∀ hK : IsGeneric P K, p ∈ K → R (M.extend P hK).carrier (val K ∘ ρ) := by
  obtain ⟨φ, hφ⟩ := hr.exists_formula
  have tr {K} (hK : IsGeneric P K) : R (M.extend P hK).carrier (val K ∘ ρ) ↔
      ∃ p ∈ K, Forces P φ p ρ :=
    (hφ _ (M.extend P hK).model.trans (val K ∘ ρ)
      (fun j ↦ ⟨_, hm j, hn j, rfl⟩)).symm.trans (truth_lemma hK φ hm hn)
  obtain ⟨p, hp, hf⟩ := (tr hG).mp h
  exact ⟨p, hp, fun _ hK hp' ↦ (tr hK).mpr ⟨p, hp', hf⟩⟩

end TopologyByExample.Forcing.RowHitting

namespace TopologyByExample.Forcing.IndexedRows

open TransitiveModel PPointLimit
open LaverHitting (Parameters exists_parameters name_later)
open LaverHitting.Successor (stage)
open RowHitting (MeetsAll exists_forces)

/-- Each set in the sequence `D` meets every row of `e`. -/
def Sequence (w J e D : ZFSet.{u}) : Prop :=
  ∀ n ∈ w, ∀ m ∈ J, ∃ i ∈ w, ZFSet.pair m i ∈ e ∧ ZFSet.pair n i ∈ D

/-- For each sequence in `V` of sets meeting all rows of `e`, some member of `F` meets every set of
the sequence. -/
def CatchesRows (V : Set ZFSet.{u}) (w J e F : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, Sequence w J e D → ∃ B ∈ F, MeetsAll w D B

/-- The rows of `e` with indices in `J` are nonempty. -/
def NonemptyRows (w J e : ZFSet.{u}) : Prop :=
  e ⊆ ZFSet.prod J w ∧ ∀ m ∈ J, ∃ i ∈ w, ZFSet.pair m i ∈ e

theorem def_sequence (w J e D : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Sequence (ρ w) (ρ J) (ρ e) (ρ D)) :=
  .ball w (.ball (J + 1) (.bex (w + 2)
    ((PureDelta0.pair_mem 1 0 (e + 3)).and (PureDelta0.pair_mem 2 0 (D + 3)))))

theorem def_meetsAll (w D B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ MeetsAll (ρ w) (ρ D) (ρ B)) :=
  .ball w (.bex (w + 1) ((PureDelta0.pair_mem 1 0 (D + 2)).and (PureDelta0.mem 0 (B + 2))))

private theorem def_catchesRows (w J e F : ℕ) :
    PureFormula (fun V ρ ↦ CatchesRows V (ρ w) (ρ J) (ρ e) (ρ F)) :=
  PureFormula.all ((def_sequence (w + 1) (J + 1) (e + 1) 0).toPureFormula.imp
    (PureDelta0.bex (F + 1) (def_meetsAll (w + 2) 1 0)).toPureFormula)

private theorem def_nonemptyRows (w J e : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (∀ z ∈ ρ e, ∃ m ∈ ρ J, ∃ i ∈ ρ w, z = ZFSet.pair m i) ∧
      ∀ m ∈ ρ J, ∃ i ∈ ρ w, ZFSet.pair m i ∈ ρ e) :=
  (PureDelta0.ball e (.bex (J + 1) (.bex (w + 2) (.isPair 1 0 2)))).and
    (.ball J (.bex (w + 1) (.pair_mem 1 0 (e + 2))))

private theorem nonemptyRows_iff {w J e : ZFSet.{u}} : NonemptyRows w J e ↔
    (∀ z ∈ e, ∃ m ∈ J, ∃ i ∈ w, z = ZFSet.pair m i) ∧ ∀ m ∈ J, ∃ i ∈ w, ZFSet.pair m i ∈ e :=
  and_congr (forall₂_congr fun _ _ ↦ ZFSet.mem_prod) Iff.rfl

/-- One member of the family meets all suitable sets in a given countable set. -/
theorem CatchesRows.countable {V : Set ZFSet.{u}} [TransitiveModel V] {J e F N : ZFSet.{u}}
    (h : CatchesRows V ZFSet.omega J e F) (hj : J ∈ V) (he : e ∈ V)
    (hne : NonemptyRows ZFSet.omega J e) (hn : N ∈ V) (hc : IsCountableIn V N) :
    ∃ B ∈ F, ∀ W ∈ N, MeetsSet J e W → ∃ i ∈ W, i ∈ B := by
  obtain ⟨g, hg, hi⟩ := hc
  have hf := isFunction_of_isFunc hi.1
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  let R (n i : ZFSet.{u}) := ∀ X ∈ N, ZFSet.pair X n ∈ g → MeetsSet J e X → i ∈ X
  have hd : Definable2 V R := by
    unfold R MeetsSet
    zfdef
  let D := ZFSet.pairSep R ZFSet.omega ZFSet.omega
  have hab {n i : ZFSet.{u}} : ZFSet.pair n i ∈ D ↔ n ∈ ZFSet.omega ∧ i ∈ ZFSet.omega ∧ R n i := by
    unfold D
    rw [ZFSet.mem_pairSep]
    refine ⟨?_, fun ⟨hn, hi, hr⟩ ↦ ⟨n, hn, i, hi, rfl, hr⟩⟩
    rintro ⟨x, hx, y, hy, heq, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hx, hy, hr⟩
  obtain ⟨B, hb, hB⟩ := h D (pairSep_mem hd hω hω) fun n hn m hm ↦ by
    by_cases hx : ∃ X ∈ N, ZFSet.pair X n ∈ g ∧ MeetsSet J e X
    · obtain ⟨X, hX, hgX, hmX⟩ := hx
      obtain ⟨i, hi', hie⟩ := hmX.2 m hm
      refine ⟨i, hmX.1 hi', hie, hab.mpr ⟨hn, hmX.1 hi', fun Y hY hgY _ ↦ ?_⟩⟩
      exact hi.apply_inj hX hY ((apply_eq_of_mem hf hgX).trans (apply_eq_of_mem hf hgY).symm) ▸ hi'
    obtain ⟨i, hi', hie⟩ := hne.2 m hm
    exact ⟨i, hi', hie, hab.mpr ⟨hn, hi', fun X hX hgX hmX ↦ (hx ⟨X, hX, hgX, hmX⟩).elim⟩⟩
  refine ⟨B, hb, fun X hX hmX ↦ ?_⟩
  obtain ⟨i, -, hiD, hiB⟩ := hB _ (apply_mem_codomain hi.1 hX)
  exact ⟨i, (hab.mp hiD).2.2 X hX
    (pair_apply_mem hf ((dom_eq_of_isFunc hi.1).symm ▸ hX)) hmX, hiB⟩

section Table

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {J ε m i : ZFSet.{u}}

/-- The table with the rows of the relation named by `ε`. A condition which excludes all elements
of a row enters all numbers into this row. -/
noncomputable def nameTable (P : ForcingPoset M.carrier) (J ε : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ P.P, ∃ m ∈ J, ∃ i ∈ ZFSet.omega, z = ZFSet.pair p (ZFSet.pair m i) ∧
    (ForcesMem P p (check P.one (ZFSet.pair m i)) ε ∨ ∀ j ∈ ZFSet.omega, ∀ r ∈ P.P, P.Le r p →
      ¬ ForcesMem P r (check P.one (ZFSet.pair m j)) ε))
    (ZFSet.prod P.P (ZFSet.prod J ZFSet.omega))

private theorem forces_def (hε : ε ∈ M.carrier) :
    Definable2 M.carrier (fun p σ ↦ ForcesMem P p σ ε) :=
  ((definable3_forcesMem P).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hε

private theorem nameTable_mem (hj : J ∈ M.carrier) (hε : ε ∈ M.carrier) :
    nameTable P J ε ∈ M.carrier := by
  have hP := P.P_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hf := forces_def (P := P) hε
  refine sep_mem_of_definable ?_ (prod_mem hP (prod_mem hj hω))
  zfdef [hf.app (.var _) (FormulaMeta.defTerm_check P.one_mem (.pair (.var _) (.var _))),
    definable_le P]

private theorem pair_nameTable {p : ZFSet.{u}} :
    ZFSet.pair p (ZFSet.pair m i) ∈ nameTable P J ε ↔ p ∈ P.P ∧ m ∈ J ∧ i ∈ ZFSet.omega ∧
      (ForcesMem P p (check P.one (ZFSet.pair m i)) ε ∨ ∀ j ∈ ZFSet.omega, ∀ r ∈ P.P, P.Le r p →
        ¬ ForcesMem P r (check P.one (ZFSet.pair m j)) ε) := by
  rw [nameTable, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, p', hp, m', hm, i', hi, he, h⟩
    obtain ⟨hpp, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    subst hpp
    exact ⟨hp, hm, hi, h⟩
  · rintro ⟨hp, hm, hi, h⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩⟩,
      p, hp, m, hm, i, hi, rfl, h⟩

/-- The value of the table contains the relation, and all numbers in the empty rows. -/
private theorem nameTable_iff (hG : IsGeneric P G) (hj : J ∈ M.carrier) (hε : ε ∈ M.carrier)
    (hn : IsName P.P ε) (hm : m ∈ J) (hi : i ∈ ZFSet.omega) :
    (∃ c ∈ G, ZFSet.pair c (ZFSet.pair m i) ∈ nameTable P J ε) ↔
      ZFSet.pair m i ∈ val G ε ∨ ∀ j ∈ ZFSet.omega, ZFSet.pair m j ∉ val G ε := by
  have hP := P.P_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hmM := trans hj hm
  have ht {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) : ZFSet.pair m j ∈ val G ε ↔
      ∃ p ∈ G, ForcesMem P p (check P.one (ZFSet.pair m j)) ε := by
    have := truth_mem hG (check_mem P.one_mem (pair_mem hmM (trans hω hj))) hε
      (isName_check P.one_mem_P _) hn
    rwa [val_check hG.one_mem] at this
  constructor
  · rintro ⟨c, hc, h⟩
    obtain ⟨-, -, -, h | h⟩ := pair_nameTable.mp h
    · exact .inl ((ht hi).mpr ⟨c, hc, h⟩)
    · refine .inr fun j hj hjG ↦ ?_
      obtain ⟨p, hp, hf⟩ := (ht hj).mp hjG
      obtain ⟨r, hr, hrc, hrp⟩ := hG.directed hc hp
      exact h j hj r (hG.subset hr) hrc (ForcesMem.mono hf hrp)
  · intro h
    by_cases hm' : ZFSet.pair m i ∈ val G ε
    · obtain ⟨p, hp, hf⟩ := (ht hi).mp hm'
      exact ⟨p, hp, pair_nameTable.mpr ⟨hG.subset hp, hm, hi, .inl hf⟩⟩
    replace h := h.resolve_left hm'
    have hf := forces_def (P := P) hε
    obtain ⟨p, hp, hp' | ⟨j, hj, hp'⟩⟩ := IsGeneric.meets_of_refinements hG
      (F := fun p ↦ (∀ j ∈ ZFSet.omega, ∀ r ∈ P.P, P.Le r p →
        ¬ ForcesMem P r (check P.one (ZFSet.pair m j)) ε) ∨
          ∃ j ∈ ZFSet.omega, ForcesMem P p (check P.one (ZFSet.pair m j)) ε)
      (by
        zfdef [hf.app (.var _) (FormulaMeta.defTerm_check P.one_mem (.pair (.const hmM) (.var _))),
          definable_le P])
      (fun p hp ↦ by
        by_cases hq : ∃ j ∈ ZFSet.omega, ∃ r ∈ P.P, P.Le r p ∧
            ForcesMem P r (check P.one (ZFSet.pair m j)) ε
        · obtain ⟨j, hj, r, hr, hrp, h⟩ := hq
          exact ⟨r, hr, hrp, .inr ⟨j, hj, h⟩⟩
        · exact ⟨p, hG.subset hp, .refl (hG.subset hp), .inl fun j hj r hr hrp h ↦
            hq ⟨j, hj, r, hr, hrp, h⟩⟩)
    swap
    · exact (h j hj ((ht hj).mpr ⟨p, hp, hp'⟩)).elim
    exact ⟨p, hp, pair_nameTable.mpr ⟨hG.subset hp, hm, hi, .inr hp'⟩⟩

/-- If the named relation has no empty rows then the table has the same rows. -/
private theorem meetsRows_nameTable (hG : IsGeneric P G) (hj : J ∈ M.carrier) (hε : ε ∈ M.carrier)
    (hn : IsName P.P ε) (hne : NonemptyRows ZFSet.omega J (val G ε)) {W : ZFSet.{u}} :
    MeetsRows J G (nameTable P J ε) W ↔ MeetsSet J (val G ε) W := by
  refine and_congr_right fun hW ↦ forall₂_congr fun m hm ↦ exists_congr fun i ↦
    and_congr_right fun hi ↦ (nameTable_iff hG hj hε hn hm (hW hi)).trans (or_iff_left ?_)
  obtain ⟨j, hj, h⟩ := hne.2 m hm
  exact fun h' ↦ h' j hj h

private theorem nameTable_full (hj : J ∈ M.carrier) (hε : ε ∈ M.carrier) (hn : IsName P.P ε) :
    Full J P (nameTable P J ε) := by
  intro R hR m hm
  obtain ⟨K, hK, hRK⟩ := exists_generic M P hR
  obtain ⟨i, hi, h⟩ : ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ val K ε ∨
      ∀ j ∈ ZFSet.omega, ZFSet.pair m j ∉ val K ε := by
    by_cases h : ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ val K ε
    · obtain ⟨i, hi, h⟩ := h
      exact ⟨i, hi, .inl h⟩
    · exact ⟨∅, ZFSet.omega_zero, .inr fun j hj h' ↦ h ⟨j, hj, h'⟩⟩
  obtain ⟨c, hc, h⟩ := (nameTable_iff hK hj hε hn hm hi).mpr h
  obtain ⟨a, -, haR, hac⟩ := hK.directed hRK hc
  exact ⟨i, hi, a, haR, c, hK.subset hc, hac, h⟩

/-- If a relation of the ground model has no empty rows then the table of its canonical name gives
this relation in each extension. -/
theorem eq_of_evaluates_nameTable_check {e e' : ZFSet.{u}} {K : Set ZFSet.{u}} (hj : J ∈ M.carrier)
    (he : e ∈ M.carrier) (hne : NonemptyRows ZFSet.omega J e) (h1 : P.one ∈ K)
    (hev : Evaluates J K (nameTable P J (check P.one e)) e') : e' = e := by
  have hf {p a : ZFSet.{u}} (hp : p ∈ P.P) (ha : a ∈ M.carrier) :
      ForcesMem P p (check P.one a) (check P.one e) ↔ a ∈ e := by
    rw [forcesMem_iff_forall_generic M P hp (check_mem P.one_mem ha) (check_mem P.one_mem he)
      (isName_check P.one_mem_P _) (isName_check P.one_mem_P _)]
    have hv {G} (hG : IsGeneric P G) (x : ZFSet.{u}) : val G (check P.one x) = x :=
      val_check hG.one_mem x
    refine ⟨fun h ↦ ?_, fun h G hG _ ↦ by rwa [hv hG, hv hG]⟩
    obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    have := h G hG hpG
    rwa [hv hG, hv hG] at this
  have key (m) (hm : m ∈ J) (i) (hi : i ∈ ZFSet.omega) :
      ZFSet.pair m i ∈ e' ↔ ZFSet.pair m i ∈ e := by
    have hM {j : ZFSet.{u}} (hj' : j ∈ ZFSet.omega) : ZFSet.pair m j ∈ M.carrier :=
      pair_mem (trans hj hm) (trans omega_mem hj')
    rw [hev.2 m hm i hi]
    constructor
    · rintro ⟨c, -, hc⟩
      obtain ⟨hc, -, -, h | h⟩ := pair_nameTable.mp hc
      · exact (hf hc (hM hi)).mp h
      · obtain ⟨j, hj', hje⟩ := hne.2 m hm
        exact (h j hj' c hc (.refl hc) ((hf hc (hM hj')).mpr hje)).elim
    · exact fun h ↦ ⟨_, h1, pair_nameTable.mpr
        ⟨P.one_mem_P, hm, hi, .inl ((hf P.one_mem_P (hM hi)).mpr h)⟩⟩
  refine ZFSet.ext fun x ↦ ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
  · obtain ⟨m, hm, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hev.1 hx)
    exact (key m hm i hi).mp hx
  · obtain ⟨m, hm, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hne.1 hx)
    exact (key m hm i hi).mpr hx

end Table

section Truth

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The assignment of four names and names for `ω` and `J`. -/
private noncomputable def names (P : ForcingPoset M.carrier) (J a b c d : ZFSet.{u}) :
    ℕ → ZFSet.{u}
  | 0 => a
  | 1 => b
  | 2 => c
  | 3 => d
  | 4 => check P.one ZFSet.omega
  | _ => check P.one J

variable {J ε a b c σ N : ZFSet.{u}}

theorem localize (hG : IsGeneric P G) (hj : J ∈ M.carrier)
    (he : ε ∈ M.carrier) (hne : IsName P.P ε)
    (ha : a ∈ M.carrier) (hna : IsName P.P a) (hb : b ∈ M.carrier) (hnb : IsName P.P b)
    (hc : c ∈ M.carrier) (hnc : IsName P.P c)
    {R : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} →
      Prop}
    (hr : PureFormula fun V ρ ↦ R V (ρ 4) (ρ 5) (ρ 3) (ρ 0) (ρ 1) (ρ 2))
    (h : R (M.extend P hG).carrier ZFSet.omega J (val G ε) (val G a) (val G b) (val G c)) :
    ∃ p ∈ G, ∀ K, ∀ hK : IsGeneric P K, p ∈ K →
      R (M.extend P hK).carrier ZFSet.omega J (val K ε) (val K a) (val K b) (val K c) := by
  have hv {K} (hK : IsGeneric P K) (x : ZFSet.{u}) : val K (check P.one x) = x :=
    val_check hK.one_mem x
  obtain ⟨p, hp, hf⟩ := exists_forces hG hr (ρ := names P J a b c ε)
    (by rintro (_ | _ | _ | _ | _ | _) <;>
      first | assumption | exact check_mem P.one_mem omega_mem | exact check_mem P.one_mem hj)
    (by rintro (_ | _ | _ | _ | _ | _) <;>
      first | assumption | exact isName_check P.one_mem_P _)
    (by simpa only [Function.comp_apply, names, hv hG] using h)
  exact ⟨p, hp, fun K hK h ↦ by
    simpa only [Function.comp_apply, names, hv hK] using hf K hK h⟩

/-- One name meets on a cone all suitable sets of the generic submodel. -/
private theorem local_witness (hG : IsGeneric P G) (hj : J ∈ M.carrier)
    (he : ε ∈ M.carrier) (hnε : IsName P.P ε)
    (hne : ∀ K, IsGeneric P K → b ∈ K → NonemptyRows ZFSet.omega J (val K ε))
    (hbG : b ∈ G) (hs : σ ∈ M.carrier) (hns : IsName P.P σ)
    (hn : N ∈ M.carrier) (hc : IsCountableIn M.carrier N)
    (hh : CatchesRows (M.extend P hG).carrier ZFSet.omega J (val G ε) (val G σ)) :
    ∃ τ ∈ M.carrier, IsName P.P τ ∧ ∃ q ∈ G, (∀ K, IsGeneric P K → q ∈ K → val K τ ∈ val K σ) ∧
      HitAt J M P N (nameTable P J ε) τ q := by
  obtain ⟨B, hb, hit⟩ := hh.countable (subset_genericExtension P hG.one_mem hj) ⟨_, he, hnε, rfl⟩
    (hne G hG hbG) (genericSubmodel_mem P hn hG) (genericSubmodel_isCountableIn P hn hc hG)
  have hm : val G σ ∈ (M.extend P hG).carrier := ⟨_, hs, hns, rfl⟩
  obtain ⟨τ, ht, hnt, h⟩ := (M.extend P hG).model.trans hm hb
  subst B
  obtain ⟨q, hq, hx⟩ := localize hG hj he hnε hs hns ht hnt (genericSubmodelName_mem P hn)
    (isName_genericSubmodelName P N)
    (R := fun _ w J e F B A ↦ B ∈ F ∧ ∀ X ∈ A,
      (X ⊆ w ∧ ∀ m ∈ J, ∃ i ∈ X, ZFSet.pair m i ∈ e) → ∃ i ∈ X, i ∈ B)
    ((PureDelta0.mem 1 0).and (.ball 2 (((PureDelta0.subset 0 5).and
      (.ball 6 (.bex 1 (PureDelta0.pair_mem 1 0 6)))).imp
        (.bex 0 (PureDelta0.mem 0 3))))).toPureFormula ⟨hb, hit⟩
  obtain ⟨r, hr, hrq, hrb⟩ := hG.directed hq hbG
  refine ⟨τ, ht, hnt, r, hr, fun K hK h ↦ (hx K hK (hK.upward h (hG.subset hq) hrq)).1,
    fun K hK h W hW hWm ↦ ?_⟩
  have hb' := hne K hK (hK.upward h (hG.subset hbG) hrb)
  exact (hx K hK (hK.upward h (hG.subset hq) hrq)).2 W hW
    ((meetsRows_nameTable hK hj he hnε hb').mp hWm)

end Truth

variable {M : CTM.{u}} {κ α β J F e : ZFSet.{u}} {S : CSIterSpec M κ}

theorem prefix_val {P σ : ZFSet.{u}} {G : Set ZFSet.{u}} (hs : IsName P σ) :
    val {p | p ∈ P ∧ p ∈ G} σ = val G σ := by
  refine (val_eq_of_inter_eq ?_ hs).symm
  ext p
  exact and_comm

/-- The row of a sequence in a submodel belongs to the submodel. -/
theorem row_mem {V : Set ZFSet.{u}} [TransitiveModel V] {θ N D n : ZFSet.{u}}
    (hθ : θ ∈ V) (hr : IsRegularCardinalIn V θ) (hw : ZFSet.omega ∈ θ)
    (hn : IsCountableElemSubmodel V N (heredCardLtIn V θ)) (hD : D ∈ N) (hnω : n ∈ ZFSet.omega) :
    ZFSet.sep (fun i ↦ ZFSet.pair n i ∈ D) ZFSet.omega ∈ N := by
  refine elemSubmodel_sep_mem_of_pureDelta0 hθ hr hw hn
    (elemSubmodel_omega_mem hθ hr hw hn.2.2 ⟨_, hD⟩) (PureDelta0.pair_mem 1 0 2)
    [n, D] ?_ fun _ _ ↦ Iff.rfl
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl)
  exacts [elemSubmodel_omega_subset hθ hr hw hn.2.2 ⟨_, hD⟩ hnω, hD]

/-- Two readings of a name and a table in a common generic agree. -/
private theorem same_reading {γ E τ : ZFSet.{u}} {hγ : γ ∈ κ} {hb : β ∈ insert κ κ}
    {K : Set ZFSet.{u}} (hK : IsGeneric (stage S hγ) K)
    (hn : IsName (stage S hγ).P τ) (hn' : IsName (csIterPoset M S hb).P τ)
    (hs : ∀ a m i, ZFSet.pair a (ZFSet.pair m i) ∈ E → a ∈ (stage S hγ).P)
    (hs' : ∀ a m i, ZFSet.pair a (ZFSet.pair m i) ∈ E → a ∈ (csIterPoset M S hb).P)
    (hev : Evaluates J K E e) :
    ∃ L, IsGeneric (csIterPoset M S hb) L ∧ val K τ = val L τ ∧ Evaluates J L E e := by
  obtain ⟨G, hG, hsub, href⟩ := csIter_extend_tail_generic S _ hK
  have hβκ : β ⊆ κ := by
    rcases ZFSet.mem_insert_iff.mp hb with rfl | hh
    exacts [fun _ h ↦ h, S.κ_ord.isTransitive _ hh]
  have he : K = {p | p ∈ (stage S hγ).P ∧ p ∈ G} :=
    Set.ext fun p ↦ ⟨fun h ↦ ⟨hK.subset h, hsub _ h⟩, fun h ↦ href _ h.1 h.2⟩
  refine ⟨_, csIter_generic_restrict S hb _ hβκ hG, ?_, hev.1, fun m hm i hi ↦ ?_⟩
  · rw [he, prefix_val hn, prefix_val hn']
  rw [hev.2 _ hm _ hi]
  exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨a, ⟨hs' a m i h, hsub _ ha⟩, h⟩,
    fun ⟨a, ha, h⟩ ↦ ⟨a, href _ (hs a m i h) ha.2, h⟩⟩

/-- An evaluation of a name table is the value of its name for nonempty rows. -/
private theorem Evaluates.nameTable_eq {P : ForcingPoset M.carrier} {L : Set ZFSet.{u}}
    {ε : ZFSet.{u}} (h : Evaluates J L (nameTable P J ε) e) (hL : IsGeneric P L)
    (hj : J ∈ M.carrier) (hε : ε ∈ M.carrier) (hnε : IsName P.P ε)
    (hne : NonemptyRows ZFSet.omega J (val L ε)) : e = val L ε := by
  have hh {m i} (hm : m ∈ J) (hi : i ∈ ZFSet.omega) :
      ZFSet.pair m i ∈ e ↔ ZFSet.pair m i ∈ val L ε := by
    obtain ⟨j, hj', hjε⟩ := hne.2 _ hm
    exact (h.2 m hm i hi).trans ((nameTable_iff hL hj hε hnε hm hi).trans
      (or_iff_left fun hbad ↦ hbad j hj' hjε))
  ext z
  constructor
  · intro hz
    obtain ⟨m, hm, i, hi, rfl⟩ := ZFSet.mem_prod.mp (h.1 hz)
    exact (hh hm hi).mp hz
  · intro hz
    obtain ⟨m, hm, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hne.1 hz)
    exact (hh hm hi).mpr hz

/-- If a name is empty, the hitting hypothesis cannot hold. -/
private theorem retains_of_ne {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {c H : ZFSet.{u}} (h : H ≠ ∅ → Retains J V Q e c H) :
    Retains J V Q e c H := by
  intro θ N T hθ hr h1 hp hel hP hl hj he hc hrows hH hit
  have hw := hr.1.1.isTransitive.mem_trans omega_mem_aleph1In h1
  obtain ⟨i, -, hi⟩ := hit _ (elemSubmodel_omega_mem hθ hr hw hel.2.2 ⟨_, hj⟩) hrows
  exact h (fun heq ↦ ZFSet.notMem_empty _ (heq ▸ hi)) hθ hr h1 hp hel hP hl hj he hc hrows hH hit

/-- Preservation for a family at an intermediate stage. It suffices to retain each
member assuming a first-order relation `R` between that member and the rows. -/
theorem CatchesRows.preserved_if (hproper : CSIterAllProper M S)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ) (hb : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hba : β ⊆ α)
    (hj : J ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    {ε : ZFSet.{u}} (hε : ε ∈ M.carrier) (hnε : IsName (csIterPoset M S hb).P ε)
    {c r : ZFSet.{u}} (hc : c ∈ M.carrier) (hr : r ∈ M.carrier)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : PureFormula fun _ ρ ↦ ∀ H ∈ ρ 0, R (ρ 4) (ρ 5) (ρ 3) (ρ 1) H)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K) e',
      Evaluates J K (nameTable (csIterPoset M S hb) J ε) e' →
      ∀ H, R ZFSet.omega J e' r H →
        Retains J (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e' c H)
    (he : val G ε = e) (hne : NonemptyRows ZFSet.omega J e)
    (hf : F ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (hF : ∀ H ∈ F, R ZFSet.omega J e r H)
    (hh : CatchesRows (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier
      ZFSet.omega J e F) :
    CatchesRows (M.extend _ hG).carrier ZFSet.omega J e F := by
  let P := csIterPoset M S hb
  let Q := csIterPoset M S hα
  have hpre := csIter_generic_restrict S hb hα hba hG
  obtain ⟨σ, hs, hn, rfl⟩ := hf
  subst he
  rw [← prefix_val hnε] at hne hh hF
  have hE : nameTable P J ε ∈ M.carrier := nameTable_mem hj hε
  obtain ⟨a, ha, hgood⟩ := localize (R := fun V w J e F r _ ↦ CatchesRows V w J e F ∧
    ((∀ z ∈ e, ∃ m ∈ J, ∃ i ∈ w, z = ZFSet.pair m i) ∧ ∀ m ∈ J, ∃ i ∈ w, ZFSet.pair m i ∈ e) ∧
      ∀ H ∈ F, R w J e r H)
    hpre hj hε hnε hs hn (check_mem P.one_mem hr) (isName_check P.one_mem_P _) hs hn
    ((def_catchesRows 4 5 3 0).and ((def_nonemptyRows 4 5 3).toPureFormula.and hR))
    ⟨hh, nonemptyRows_iff.mp hne, by rwa [val_check hpre.one_mem]⟩
  rw [prefix_val hn]
  intro D hD htests
  obtain ⟨δ, hd, hnd, rfl⟩ := hD
  by_contra hfail
  have hn' : IsName Q.P σ := name_later (S := S) (hk := hb) (hl := hα) hba hn
  have hnε' : IsName Q.P ε := name_later (S := S) (hk := hb) (hl := hα) hba hnε
  obtain ⟨b, hbG, hbad⟩ := localize
    (R := fun _ w J e F D _ ↦ Sequence w J e D ∧ ¬ ∃ B ∈ F, MeetsAll w D B) hG hj hε hnε'
    hs hn' hd hnd hs hn' ((def_sequence 4 5 3 1).and
      (PureDelta0.bex 0 (def_meetsAll 5 2 0)).not).toPureFormula ⟨htests, hfail⟩
  obtain ⟨p, hpg, hpa, hpb⟩ := hG.directed ha.2 hbG
  have hres : P.Le (restrict p β) a := by
    have ha' := (mem_csIterP S hb).mp ha.1
    have h := csIter_le_restrict S hb hα hpa
    rwa [CSIter.restrict_self ha'.2.1 ha'.2.2.1] at h
  -- Put the relation into the submodel together with the name for the sequence.
  obtain ⟨θ, N, h⟩ := exists_parameters M P Q (csIter_mem_M S hb) (hG.subset hpg)
    (pair_mem hd (pair_mem hj (pair_mem hE hc)))
  have hw := h.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In h.large
  obtain ⟨hdN, hEN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 h.name
  obtain ⟨hjN, hEN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 hEN
  obtain ⟨hEN, hcN⟩ := elemSubmodel_pair_proj_mem h.mem h.regular h.elem.2.2 hEN
  have hP := csIter_isProper_of_shelahIH S hb (csIter_shelah_extension S hproper hb)
  obtain ⟨t, ht, htp, hg⟩ := hP θ h.mem h.regular h.large h.prefixPower N h.elem
    h.prefixSet h.prefixOrder _ hres.mem_left h.restriction
  obtain ⟨L, hL, htL⟩ := exists_generic M P ht
  obtain ⟨τ, hτ, hnt, s, hsL, hval, hit⟩ := local_witness hL hj hε hnε
    (fun K hK h ↦ nonemptyRows_iff.mpr (hgood K hK h).2.1) (hL.upward htL ha.1 (htp.trans hres))
    hs hn h.elem.1 h.elem.2.1 (hgood L hL (hL.upward htL ha.1 (htp.trans hres))).1
  obtain ⟨q, hq, hqt, hqs⟩ := hL.directed htL hsL
  have hgen : IsNGenericIn M.carrier P N q :=
    ⟨hL.subset hq, fun D hD hd he s hsq ↦ hg.2 D hD hd he s (hsq.trans hqt)⟩
  have hrows : Rows J S hb N (nameTable P J ε) :=
    ⟨hjN, hEN, fun c m i hc ↦ (pair_nameTable.mp hc).1, nameTable_full hj hε hnε⟩
  let ν := mixTwo P q τ ∅
  have hν : ν ∈ M.carrier := mixTwo_mem P (trans P.P_mem hgen.1) hτ (empty_mem _)
  have hnν : IsName P.P ν := isName_mixTwo P hnt (isName_empty _)
  have hext : ExtendsAt J M S (nameTable P J ε) c ν hα := by
    refine extendsAt_of_rows S hproper hlim ?_ hα
    intro γ hγ hname hsub K hK e' hev
    refine retains_of_ne fun hne ↦ hrow γ hγ K hK e' hev _ ?_
    obtain ⟨Y, hY, hνY, heY⟩ := same_reading hK hname hnν hsub hrows.sub hev
    have hqY : q ∈ Y := by
      by_contra hnq
      exact hne (hνY.trans ((val_mixTwo_of_notMem P hgen.1 hY hnq).trans (val_empty _)))
    have hY' := hgood Y hY (hY.upward hqY ha.1 (hqt.trans (htp.trans hres)))
    rw [hνY, show val Y ν = val Y τ from val_mixTwo_of_mem P hY hqY,
      heY.nameTable_eq hY hj hε hnε (nonemptyRows_iff.mpr hY'.2.1)]
    have hvalY := hY'.2.2 _ (hval Y hY (hY.upward hqY (hL.subset hsL) hqs))
    rwa [val_check hY.one_mem] at hvalY
  obtain ⟨r, ⟨hrq, hng, hr⟩, hkeep⟩ := hext h.mem h.regular h.large h.power h.elem
    h.fullSet h.fullOrder hcN hb hba h.index hrows hgen.1 hgen hν hnν
    (fun K hK hk ↦ by
      rw [show val K ν = val K τ from val_mixTwo_of_mem P hK hk]
      exact hit K hK (hK.upward hk (hL.subset hsL) hqs)) h.cond (hG.subset hpg)
  have hrr := csIter_le_restrict_self S hb hα hba hng.1
  rw [hrq] at hrr
  have hrp := hr r hng.1 (.refl hng.1) (hrr.trans (lift_le hα hba (hqt.trans htp)))
  obtain ⟨K, hK, hrK⟩ := exists_generic M Q hng.1
  have hv := hval _ (csIter_generic_restrict S hb hα hba hK)
    ⟨hL.subset hsL, hK.upward hrK (lift_le hα hba hqs).mem_right
      (hrr.trans (lift_le hα hba hqs))⟩
  rw [prefix_val hnt, prefix_val hn] at hv
  obtain ⟨htests', hnone⟩ := hbad _ hK (hK.upward hrK (hG.subset hbG) (hrp.trans hpb))
  refine hnone ⟨_, hv, fun n hn ↦ ?_⟩
  -- The rows of the sequence belong to the generic submodel.
  have hel := elemSubmodel_generic_extension M Q h.mem h.regular hw h.power h.elem
    h.fullSet h.fullOrder hng hK hrK
  have hreg := isRegularCardinalIn_of_mem_heredCardLtIn M Q h.mem h.regular hw
    (h.elem.2.2.1 h.fullSet) hK
  obtain ⟨i, hi, hiB⟩ := hkeep K hK hrK _ (row_mem (V := (M.extend Q hK).carrier)
    (subset_genericExtension Q hK.one_mem h.mem) hreg hw hel
    ((mem_genericSubmodel_iff Q hK.one_mem).mpr ⟨_, hdN, hnd, rfl⟩) hn)
    ⟨ZFSet.sep_subset, fun m hm ↦ by
      obtain ⟨i, hi, hie, hiD⟩ := htests' n hn m hm
      have hpK := csIter_generic_restrict S hb hα hba hK
      obtain ⟨c, hc, hcE⟩ := (nameTable_iff hpK hj hε hnε hm hi).mpr
        (.inl (by rwa [prefix_val hnε]))
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, hiD⟩, c, hc.2, hcE⟩⟩
  obtain ⟨hi, hiD⟩ := ZFSet.mem_sep.mp hi
  have hqK := hK.upward hrK hrr.mem_right hrr
  rw [← prefix_val hnν, val_mixTwo_of_mem P (csIter_generic_restrict S hb hα hba hK)
    (show q ∈ {p | p ∈ P.P ∧ p ∈ K} from ⟨hgen.1, hqK⟩), prefix_val hnt] at hiB
  exact ⟨i, hi, hiD, hiB⟩

/-- A countable support iteration of proper posets which preserve the rows of a relation named at
an intermediate stage keeps every family in the intermediate model which catches the rows of this
relation. The indices of the rows form a set of the ground model. -/
theorem CatchesRows.preserved_of_rows (hproper : CSIterAllProper M S)
    (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ) (hb : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hba : β ⊆ α)
    (hj : J ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    {ε : ZFSet.{u}} (hε : ε ∈ M.carrier) (hnε : IsName (csIterPoset M S hb).P ε)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K) e',
      Evaluates J K (nameTable (csIterPoset M S hb) J ε) e' →
        RowPreservingFor J (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK) e')
    (he : val G ε = e) (hne : NonemptyRows ZFSet.omega J e)
    (hf : F ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (hh : CatchesRows (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier
      ZFSet.omega J e F) :
    CatchesRows (M.extend _ hG).carrier ZFSet.omega J e F :=
  .preserved_if (R := fun _ _ _ _ H ↦ H = H) hproper hlim hb hα hba hj hG hε hnε
    (empty_mem _) (empty_mem _) (PureDelta0.ball 0 (.eq 0 0)).toPureFormula
    (fun γ hγ K hK e' hev _ _ ↦ RowPreservingFor.retains (hrow γ hγ K hK e' hev))
    he hne hf (fun _ _ ↦ rfl) hh

/-- A countable support iteration of proper posets which are row preserving keeps every family in
an intermediate model which catches the rows of a relation of this model. The indices of the rows
form a set of the ground model. -/
theorem CatchesRows.preserved (hproper : CSIterAllProper M S) (hlim : ∀ γ ∈ κ, insert γ γ ∈ κ)
    (hrow : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (stage S hγ) K),
      RowPreserving (M.extend _ hK).carrier ((csIterStageQ M S hγ).eval hK))
    (hb : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hba : β ⊆ α) (hj : J ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S hα) G)
    (he : e ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (hne : NonemptyRows ZFSet.omega J e)
    (hf : F ∈ (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier)
    (hh : CatchesRows (M.extend _ (csIter_generic_restrict S hb hα hba hG)).carrier
      ZFSet.omega J e F) :
    CatchesRows (M.extend _ hG).carrier ZFSet.omega J e F := by
  obtain ⟨ε, hε, hnε, rfl⟩ := he
  exact .preserved_of_rows hproper hlim hb hα hba hj hG hε hnε
    (fun γ hγ K hK e' _ ↦ hrow γ hγ K hK J e') (prefix_val hnε).symm hne hf hh

end TopologyByExample.Forcing.IndexedRows
